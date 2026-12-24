"""CePrUgna LINK v1 host-side reference implementation.

Standalone implementation for CePrUgna LINK Protocol v1.1 RC1 (2026-09-26).
Wire major VERSION remains 0x01. No CePrUgna suite component is modified or required at runtime.
"""
from __future__ import annotations
from dataclasses import dataclass
from typing import Iterable, List, Optional, Tuple

SYNC0 = 0xCE
SYNC1 = 0x50
VERSION = 0x01
CONTROL_V1 = 0x00
MAX_PAYLOAD = 255

EP_SYSTEM = 0x00
EP_INPUT = 0x01
EP_TEXT = 0x02

SYS_CLOSE = 0x01
SYS_CLOSE_ACK = 0x02
SYS_ERROR = 0x03

ERR_UNSUPPORTED_ENDPOINT = 0x01
ERR_UNSUPPORTED_OPCODE = 0x02
ERR_INVALID_PAYLOAD = 0x03
ERR_INVALID_STATE = 0x04
ERR_RESOURCE_LIMIT = 0x05

INPUT_KEY_DOWN = 0x01
INPUT_KEY_UP = 0x02
INPUT_ALL_KEYS_UP = 0x03

TEXT_UTF8 = 0x01


class LinkError(ValueError):
    pass


class SemanticError(LinkError):
    pass


@dataclass(frozen=True)
class Frame:
    endpoint: int
    opcode: int
    payload: bytes = b""
    control: int = CONTROL_V1
    version: int = VERSION

    def encode(self) -> bytes:
        return encode_frame(self.endpoint, self.opcode, self.payload, self.control, self.version)


@dataclass(frozen=True)
class ErrorDiagnostic:
    source_endpoint: int
    source_opcode: int
    error_code: int
    detail: int = 0
    info: int = 0


def _u8(name: str, value: int) -> int:
    if not isinstance(value, int) or not (0 <= value <= 0xFF):
        raise LinkError(f"{name} must be 0..255")
    return value


def _u16(name: str, value: int) -> int:
    if not isinstance(value, int) or not (0 <= value <= 0xFFFF):
        raise LinkError(f"{name} must be 0..65535")
    return value


def sum16_body(version: int, endpoint: int, opcode: int, control: int,
               length: int, length_inv: int, payload: bytes) -> int:
    return (version + endpoint + opcode + control + length + length_inv + sum(payload)) & 0xFFFF


def encode_frame(endpoint: int, opcode: int, payload: bytes = b"",
                 control: int = CONTROL_V1, version: int = VERSION) -> bytes:
    endpoint = _u8("endpoint", endpoint)
    opcode = _u8("opcode", opcode)
    control = _u8("control", control)
    version = _u8("version", version)
    payload = bytes(payload)
    if len(payload) > MAX_PAYLOAD:
        raise LinkError("LINK v1 payload exceeds 255 bytes; segment at the endpoint profile")
    if version == VERSION and control != CONTROL_V1:
        raise LinkError("LINK v1 CONTROL must be 0x00")
    length = len(payload)
    length_inv = length ^ 0xFF
    s = sum16_body(version, endpoint, opcode, control, length, length_inv, payload)
    return bytes((SYNC0, SYNC1, version, endpoint, opcode, control, length, length_inv)) + payload + s.to_bytes(2, "little")


def system_close() -> bytes:
    return encode_frame(EP_SYSTEM, SYS_CLOSE)


def system_close_ack() -> bytes:
    return encode_frame(EP_SYSTEM, SYS_CLOSE_ACK)


def system_error(source_endpoint: int, source_opcode: int, error_code: int,
                 detail: int = 0, info: int = 0) -> bytes:
    source_endpoint = _u8("source_endpoint", source_endpoint)
    source_opcode = _u8("source_opcode", source_opcode)
    error_code = _u8("error_code", error_code)
    detail = _u8("detail", detail)
    info = _u16("info", info)
    if error_code == 0:
        raise LinkError("SYSTEM/ERROR ERROR_CODE 0x00 is reserved")
    payload = bytes((source_endpoint, source_opcode, error_code, detail)) + info.to_bytes(2, "little")
    return encode_frame(EP_SYSTEM, SYS_ERROR, payload)


def decode_system_error(frame: Frame) -> ErrorDiagnostic:
    if frame.endpoint != EP_SYSTEM or frame.opcode != SYS_ERROR:
        raise SemanticError("frame is not SYSTEM/ERROR")
    if len(frame.payload) != 6:
        raise SemanticError("SYSTEM/ERROR payload must be exactly 6 bytes")
    source_endpoint, source_opcode, error_code, detail = frame.payload[:4]
    if error_code == 0:
        raise SemanticError("SYSTEM/ERROR ERROR_CODE 0x00 is reserved")
    info = int.from_bytes(frame.payload[4:6], "little")
    return ErrorDiagnostic(source_endpoint, source_opcode, error_code, detail, info)


def key_down(key_code: int) -> bytes:
    if not isinstance(key_code, int) or not (0 <= key_code <= 0xFFFF):
        raise LinkError("KEY_CODE must be U16")
    return encode_frame(EP_INPUT, INPUT_KEY_DOWN, key_code.to_bytes(2, "little"))


def key_up(key_code: int) -> bytes:
    if not isinstance(key_code, int) or not (0 <= key_code <= 0xFFFF):
        raise LinkError("KEY_CODE must be U16")
    return encode_frame(EP_INPUT, INPUT_KEY_UP, key_code.to_bytes(2, "little"))


def all_keys_up() -> bytes:
    return encode_frame(EP_INPUT, INPUT_ALL_KEYS_UP)


def utf8_fragment(payload: bytes) -> bytes:
    payload = bytes(payload)
    if len(payload) > MAX_PAYLOAD:
        raise LinkError("TEXT/UTF8 fragment exceeds 255 bytes")
    payload.decode("utf-8", "strict")
    return encode_frame(EP_TEXT, TEXT_UTF8, payload)


def segment_utf8(text: str, max_payload: int = MAX_PAYLOAD) -> List[bytes]:
    if not (1 <= max_payload <= MAX_PAYLOAD):
        raise LinkError("max_payload must be 1..255")
    out: List[bytes] = []
    cur = bytearray()
    for ch in text:
        enc = ch.encode("utf-8", "strict")
        if len(enc) > max_payload:
            raise LinkError("max_payload is too small for one UTF-8 scalar value")
        if cur and len(cur) + len(enc) > max_payload:
            out.append(bytes(cur))
            cur.clear()
        cur.extend(enc)
    if cur or not out:
        out.append(bytes(cur))
    return out


def text_frames(text: str, max_payload: int = MAX_PAYLOAD) -> List[bytes]:
    return [utf8_fragment(p) for p in segment_utf8(text, max_payload)]


class LinkParser:
    """Incremental LINK v1 parser with resynchronization inside LINK ownership."""
    def __init__(self) -> None:
        self._buf = bytearray()
        self.rejected_headers = 0
        self.rejected_checksums = 0

    def reset(self) -> None:
        self._buf.clear()
        self.rejected_headers = 0
        self.rejected_checksums = 0

    def feed(self, data: bytes | bytearray | memoryview) -> List[Frame]:
        self._buf.extend(bytes(data))
        frames: List[Frame] = []
        while True:
            # Seek CE while preserving an incomplete CE at end of buffer.
            try:
                i = self._buf.index(SYNC0)
            except ValueError:
                self._buf.clear()
                break
            if i:
                del self._buf[:i]
            if len(self._buf) < 2:
                break
            if self._buf[1] != SYNC1:
                self.rejected_headers += 1
                del self._buf[0]
                continue
            if len(self._buf) < 8:
                break
            version, endpoint, opcode, control, length, length_inv = self._buf[2:8]
            if version != VERSION or control != CONTROL_V1 or (length ^ length_inv) != 0xFF:
                self.rejected_headers += 1
                del self._buf[0]
                continue
            total = 10 + length
            if len(self._buf) < total:
                break
            payload = bytes(self._buf[8:8 + length])
            wire_sum = int.from_bytes(self._buf[8 + length:10 + length], "little")
            calc = sum16_body(version, endpoint, opcode, control, length, length_inv, payload)
            if wire_sum != calc:
                self.rejected_checksums += 1
                del self._buf[0]
                continue
            frames.append(Frame(endpoint, opcode, payload, control, version))
            del self._buf[:total]
        return frames

    @property
    def buffered_bytes(self) -> int:
        return len(self._buf)


class KeyboardState:
    """Reference semantics for INPUT/Keyboard v1 logical key state."""
    def __init__(self) -> None:
        self.down: set[int] = set()

    def reset_session(self) -> None:
        self.down.clear()

    def apply(self, frame: Frame) -> Optional[Tuple[str, Optional[int]]]:
        if frame.endpoint != EP_INPUT:
            return None
        if frame.opcode in (INPUT_KEY_DOWN, INPUT_KEY_UP):
            if len(frame.payload) != 2:
                raise SemanticError("KEY_DOWN/KEY_UP payload must be exactly U16 LE")
            code = int.from_bytes(frame.payload, "little")
            if frame.opcode == INPUT_KEY_DOWN:
                self.down.add(code)  # idempotent assignment
                return ("KEY_DOWN", code)
            self.down.discard(code)  # idempotent assignment
            return ("KEY_UP", code)
        if frame.opcode == INPUT_ALL_KEYS_UP:
            if frame.payload:
                raise SemanticError("ALL_KEYS_UP payload must be empty")
            self.down.clear()
            return ("ALL_KEYS_UP", None)
        return None


def classify_core(frame: Frame):
    """Validate/describe operations defined by the LINK v1.1 RC1 core profiles.

    Unknown endpoints/opcodes return ('UNSUPPORTED', frame) because they are
    valid frame boundaries, not framing errors. SYSTEM/ERROR is parsed as an
    advisory semantic diagnostic, never as a transport NAK.
    """
    if frame.endpoint == EP_SYSTEM:
        if frame.opcode == SYS_CLOSE:
            if frame.payload:
                raise SemanticError("SYSTEM/CLOSE payload must be empty")
            return ("SYSTEM/CLOSE", None)
        if frame.opcode == SYS_CLOSE_ACK:
            if frame.payload:
                raise SemanticError("SYSTEM/CLOSE_ACK payload must be empty")
            return ("SYSTEM/CLOSE_ACK", None)
        if frame.opcode == SYS_ERROR:
            return ("SYSTEM/ERROR", decode_system_error(frame))
        return ("UNSUPPORTED", frame)
    if frame.endpoint == EP_INPUT:
        if frame.opcode in (INPUT_KEY_DOWN, INPUT_KEY_UP):
            if len(frame.payload) != 2:
                raise SemanticError("KEY_DOWN/KEY_UP payload must be exactly 2 bytes")
            return (("INPUT/KEY_DOWN" if frame.opcode == INPUT_KEY_DOWN else "INPUT/KEY_UP"), int.from_bytes(frame.payload, "little"))
        if frame.opcode == INPUT_ALL_KEYS_UP:
            if frame.payload:
                raise SemanticError("ALL_KEYS_UP payload must be empty")
            return ("INPUT/ALL_KEYS_UP", None)
        return ("UNSUPPORTED", frame)
    if frame.endpoint == EP_TEXT:
        if frame.opcode == TEXT_UTF8:
            return ("TEXT/UTF8", frame.payload.decode("utf-8", "strict"))
        return ("UNSUPPORTED", frame)
    return ("UNSUPPORTED", frame)
