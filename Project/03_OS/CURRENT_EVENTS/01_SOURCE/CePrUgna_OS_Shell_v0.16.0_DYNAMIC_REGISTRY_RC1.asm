; OS 0.16.0 DYNAMIC REGISTRY RC1 - private growable registry, ABI unchanged.
; OS 0.15.4 OPEN RC1 - based on 0.15.3 STABLE.
; ABI gateway addresses and version unchanged. For emulator and Tang acceptance testing only.
; CePrUgna 0.14.1 RC1 - isolate module stack in reserved SDRAM; Shell stack stays BRAM
; CePrUgna OS Shell v0.13.3 DATA U16 OFFSET RC1 + Dynamic Memory v0.3.0 STABLE
; Ordered events based on OS v0.12.0 ENDPOINT RC1.
; Base ABI 0.9 adds ordered events, DATA TX and explicit input interest.
; ABI 0.8 gateways retained; Module Format 5 / LINK framing v1 unchanged.
; Legacy STREAM handoff and normal RET restoration remain supported.
; Publishes Dynamic Memory Extension ABI v0.1 over the validated arena + pool core.
; Input ownership fix validated on real Tang Nano 20K by user, 2026-10-31.
; Target: CePrUgna R4A32 ISA 3.0 / Reference Platform 0.4
;
; Design goals:
; - no RUN command: the shell is the resident environment
; - named command registry with arity + signature metadata
; - position-independent internal references (PC-relative code/data)
; - stable binary Core Primitive ABI for deliberate ISA gaps
; - shell wrappers call the same primitive gateways used by machine-code programs
; - simple, deterministic, single-task execution
; - relocatable Module Format 5 and CPM6 loaders with namespace-local commands
; - one active runtime module per global namespace; local command names may repeat across namespaces
; - arbitrary namespace UNLOAD with stable PIC addresses and reusable module holes
; - PHASE 2 EXPERIMENT: CPM6 PIC U32 loader and absolute internal registry
; - 32-bit runtime absolute command registry; module files remain PIC
; - platform-described module and stack regions with legacy-profile fallback
;
; Shell command ABI (experimental):
;   R0 = parameter count (command name excluded)
;   A0 = pointer to argv[] table (32-bit pointers to NUL-terminated byte strings)
;   A2 = return link
;   A3 = stack pointer
; Text model: canonical internal UTF-8 bytes; external CONSOLE profile may transcode.
; Newline is logical LF (0x0A); the console backend performs physical translation.
;
; Shell grammar v0.6:
;   root-command [argument ...]
;   namespace local-command [argument ...]
;   SPACE and TAB separate unquoted arguments; repeated separators collapse.
;   Double quotes group one argument; doubled quotes inside a quoted argument produce one literal quote.
;   Arguments preserve case/content after quote removal. Commas and parentheses have no shell meaning.
; Numeric syntax for ordinary arithmetic commands: base autodetect (decimal by default;
; 0x/0X hexadecimal, 0b/0B binary, 0o/0O octal). Arithmetic wraps modulo 2^16.
; PARSE16/PRINT16 accept an explicit base parameter (0 only for PARSE16 autodetect).
;
; Core Primitive ABI v0.2 (fixed absolute gateway addresses):
;   Binary: R0=a, R1=b -> R0=result. Unary: R0=a -> R0=result.
;   R1-R3 are caller-saved. A0/A1/A3 are preserved by current primitives.
;   A2 is the return link. DIV/MOD return R2=0 on success, R2=1 on divide by zero.
;   Applications may call a fixed gateway from relocatable code with:
;       MOV A1,#ABI_xxx ; LEA A2,return_label ; JMP A1
;

.equ UART_BASE,       0xFFFFFF00
.equ TRANSPORT_CTX_RELEASE, 0x0004 ; write CTRL bit2: release current raw-command context
.equ TRANSPORT_CTX_ACTIVE,  0x0008 ; STATUS bit3: context currently selected
.equ TRANSPORT_CTX_TCP,     0x0010 ; STATUS bit4: selected context is TCP
.equ TIMER_BASE,      0xFFFFFF10
.equ LINE_MAX,        80
.equ MAX_ARGS,        8
.equ DESC_SIZE,       10
.equ DYN_DESC_SIZE,   16 ; absolute name/handler/signature pointers
.equ MAX_DYN_COMMANDS, 2048 ; representation bound: 16-byte descriptor, signed offset
.equ INIT_DYN_COMMANDS, 32
.equ MAX_MODULES,      1024 ; representation bound of coupled registry
.equ INIT_MODULES, 16
.equ INIT_HOLES,        16
.equ ARENA_MAX_MARKS,   16
.equ POOL_MAX_POOLS,      8
.equ POOL_MAX_BLOCKS,    64
.equ POOL_REC_SIZE,      16
.equ POOL_STATE_WORDS,  512
.equ MAX_NAME_CHARS,   31
.equ MODULE_REC_SIZE,  14 ; namespace U32, index, count, base U32, features
.equ MODULE_TABLE_WORDS, 119 ; 17 * 14 / 2
.equ PLATFORM_INFO_ADDR, 0x00000060
.equ PLATFORM_MAGIC0,   0x5043       ; bytes "CP"
.equ PLATFORM_MAGIC1,   0x314D       ; bytes "M1"
.equ PLATFORM_MEM_VER,  1
.equ PLATFORM_DESC_SIZE, 12
.equ PLATFORM_MAX_REGIONS, 8
.equ MEMF_MODULE,       0x0001
.equ MEMF_STACK,        0x0002
; Compatibility profile used only when the platform does not publish CPM1.
.equ LEGACY_MODULE_BASE,  0x00010000
.equ LEGACY_MODULE_LIMIT, 0x0001F000
.equ LEGACY_STACK_TOP,    0x00020000
; Tang Nano 20K CPM1 profile: 128 KiB module stack plus 4 KiB quiet gap.
; This is a software reservation, NOT a hardware memory-protection page.
.equ SDRAM_BASE_EXPECTED,  0x01000000
.equ SDRAM_LIMIT_EXPECTED, 0x01800000
.equ SDRAM_MODULE_LIMIT,   0x017DF000
.equ SDRAM_STACK_FLOOR,    0x017E0000
.equ SDRAM_STACK_TOP,      0x01800000
.equ SDRAM_GUARD_WORD,     0x017DFFFC
.equ SDRAM_GUARD_VALUE,    0x5A39
.equ MODULE_FMT_VER,   5
.equ ABI_MAJOR,        0
.equ ABI_MINOR,        12
.equ ABI_FEATURES,     0x0FFF ; bit 11: native TIMER event service
.equ MODULE_NEEDS_ENDPOINT, 0x0200
.equ ABI_EP_SEND, 0x00010100
.equ ABI_EP_RECV, 0x00010104
.equ MODULE_NEEDS_STREAM, 0x0010 ; Module Format 5 required-features word, offset +18
; Timer high word advances every 65536 us on the reference 1 MHz timer.
.equ LOAD_TIMEOUT_HI_TICKS, 458   ; ~30.0 s silence timeout
.equ DRAIN_IDLE_HI_TICKS,   2     ; ~131 ms idle resynchronization
.equ ANSI_TIMEOUT_HI_TICKS,  2     ; ~131 ms max gap inside terminal escape sequence

; CePrUgna LINK v1 / TERMINAL profile constants (wire VERSION remains 0x01).
.equ LINK_SYNC0,        0x00CE
.equ LINK_SYNC1,        0x0050
.equ LINK_VERSION,      0x0001
.equ LINK_EP_SYSTEM,    0x0000
.equ LINK_EP_INPUT,     0x0001
.equ LINK_EP_TEXT,      0x0002
.equ LINK_EP_TERMINAL,  0x0003
.equ LINK_EP_DATA,      0x0004
.equ LINK_SYS_CLOSE,    0x0001
.equ LINK_SYS_CLOSE_ACK,0x0002
.equ LINK_TEXT_UTF8,    0x0001
.equ DATA_BEGIN,        0x0001
.equ DATA_CHUNK,        0x0002
.equ DATA_COMMIT,       0x0003
.equ DATA_ABORT,        0x0004
.equ DATA_STATUS,       0x0005
.equ DATA_ST_READY,     0x0000
.equ DATA_ST_COMPLETE,  0x0001
.equ DATA_ST_RESUME,    0x0002
.equ DATA_ST_REJECTED,  0x0003
.equ DATA_ST_BUSY,      0x0004
.equ DATA_ST_CRC,       0x0005
.equ DATA_ST_UNKNOWN,   0x0006
.equ DATA_ST_FAILED,    0x0007
.equ LINK_BATCH_MAX,    240
.equ TERM_WRITE_UTF8,   0x0001
.equ TERM_SET_CURSOR,   0x0002
.equ TERM_CURSOR_LEFT,  0x0005
.equ TERM_CLEAR_SCREEN, 0x0008
.equ TERM_GET_CAPS,     0x000A
.equ TERM_CAPS,         0x000B

; Stable Core Primitive ABI gateway addresses.
.equ ABI_AND,          0x00010080
.equ ABI_OR,           0x00010084
.equ ABI_XOR,          0x00010088
.equ ABI_NOT,          0x0001008C
.equ ABI_SHL,          0x00010090
.equ ABI_MUL,          0x00010094
.equ ABI_DIV,          0x00010098
.equ ABI_MOD,          0x0001009C
; Base ABI v0.7 keeps all v0.6 gateway addresses fixed. CONSOLE/text services are backend-independent;
; raw STREAM SEND/RECV may return R2=4 when the active backend has no stream binding.
.equ ABI_PUTC,         0x000100A0
.equ ABI_WRITE,        0x000100A4
.equ ABI_PARSE16,      0x000100A8
.equ ABI_PRINT16,      0x000100AC
.equ ABI_GETC,         0x000100B0
.equ ABI_GET_ABI_INFO, 0x000100B4
.equ ABI_PARSE32,      0x000100B8
.equ ABI_PRINT32,      0x000100BC
.equ ABI_SEND,         0x000100C0
.equ ABI_RECV,         0x000100C4
.equ ABI_GETKEY,       0x000100C8
.equ ABI_READLINE,     0x000100CC

; Dynamic Memory Extension ABI v0.1. Presence is discovered by reading
; the 4-byte ASCII magic "DMA1" at MEMABI_MAGIC_ADDR before calling a gateway.
; Dynamic Memory remains a separate extension; Base ABI 0.7 only extends PRINT16 semantics.
.equ MEMABI_MAGIC_ADDR,    0x000100D4
.equ ABI_MEM_ALLOC,        0x000100D8
.equ ABI_MEM_MARK,         0x000100DC
.equ ABI_MEM_RELEASE,      0x000100E4
.equ ABI_MEM_RESET,        0x000100E8
.equ ABI_POOL_CREATE,      0x000100EC
.equ ABI_POOL_GET,         0x000100F0
.equ ABI_POOL_FREE,        0x000100F4
.equ ABI_POOL_DESTROY,     0x000100F8
.equ ABI_MEM_GET_INFO,     0x000100FC
.equ MEMABI_MAJOR,         0
.equ MEMABI_MINOR,         1
.equ MEMABI_FEATURES,      0x001F

.org 0x00010000
os_base:
os_entry_vector:
    JMP os_start

.org 0x00010020
os_ill_vector:
    JMP os_ill_halt

.org 0x00010040
os_irq_vector:
    IRET

; ---------------------------------------------------------------------------
; Stable Core Primitive ABI gateway page. Each slot is exactly 4 bytes.
; The address of each slot is part of the CePrUgna OS binary ABI.
; ---------------------------------------------------------------------------

.org 0x00010080
abi_and:
    JMP prim_and
    .byte 0x00
abi_or:
    JMP prim_or
    .byte 0x00
abi_xor:
    JMP prim_xor
    .byte 0x00
abi_not:
    JMP prim_not
    .byte 0x00
abi_shl:
    JMP prim_shl
    .byte 0x00
abi_mul:
    JMP prim_mul
    .byte 0x00
abi_div:
    JMP prim_div
    .byte 0x00
abi_mod:
    JMP prim_mod
    .byte 0x00

.org 0x000100A0
abi_putc:
    JMP console_putc
    .byte 0x00
abi_write:
    JMP puts
    .byte 0x00
abi_parse16:
    JMP parse16
    .byte 0x00
abi_print16:
    JMP print16
    .byte 0x00
abi_getc:
    JMP console_getc
    .byte 0x00
abi_get_abi_info:
    JMP get_abi_info
    .byte 0x00
abi_parse32:
    JMP parse32
    .byte 0x00
abi_print32:
    JMP print32
    .byte 0x00
abi_send:
    JMP stream_send
    .byte 0x00
abi_recv:
    JMP stream_recv
    .byte 0x00
abi_getkey:
    JMP console_getkey
    .byte 0x00
abi_readline:
    JMP console_readline
    .byte 0x00

; Standalone UART BREAK + Dynamic Memory Extension ABI area.
; Base ABI 0.7 uses the same gateway range through 0x000100CC; all addresses remain unchanged.
.org 0x000100D0
os_break_magic:
    .word 0x5242,0x314B             ; little-endian bytes: "BRK1"

.org 0x000100D4
memory_abi_magic:
    .word 0x4D44,0x3141             ; little-endian bytes: "DMA1"

.org 0x000100D8
abi_mem_alloc:
    JMP arena_alloc
    .byte 0x00
abi_mem_mark:
    JMP arena_mark_push
    .byte 0x00

.org 0x000100E0
os_break_vector:
    JMP os_break_resume

.org 0x000100E4
abi_mem_release:
    JMP arena_release_last
    .byte 0x00
abi_mem_reset:
    JMP arena_reset
    .byte 0x00
abi_pool_create:
    JMP pool_create
    .byte 0x00
abi_pool_get:
    JMP pool_get
    .byte 0x00
abi_pool_free:
    JMP pool_free
    .byte 0x00
abi_pool_destroy:
    JMP pool_destroy
    .byte 0x00
abi_mem_get_info:
    JMP memabi_get_info
    .byte 0x00

.org 0x00010100
abi_ep_send:
    JMP endpoint_send
    .byte 0
abi_ep_recv:
    JMP endpoint_receive
    .byte 0
abi_event_next:
    JMP event_next
    .byte 0
abi_event_send:
    JMP event_send
    .byte 0
abi_event_interest:
    JMP event_interest
    .byte 0
; ABI 0.10: non-returning abort for compiler-checked stack overflow.
; Old gateway slots remain byte-for-byte in place.
abi_stack_abort:
    JMP os_module_stack_abort
    .byte 0
; APP2: OS-owned descriptor binding; no Shell-token resume strings.
; A0 -> {target_ns(U32), target_command(U32), resource_id(U32)}
; R0=1 : resume invoking zero-argument module command
; R2=0 accepted; 1 busy; 2 invalid/unavailable.
; Both names are resolved immediately; only registry descriptors and U32 ID are retained.
.org 0x00010118
abi_app2_request:
    JMP app2_request
    .byte 0
os_start:
    ; Platform discovery is deliberately stackless so the OS does not need to
    ; know the hardware stack address before reading the memory profile.
    LEA A2,os_platform_ready
    JMP init_platform_memory
os_platform_ready:
    LEA A0,platform_stack_top
    MOV A3,[A0]
    CALL A2,console_session_reset
    CALL A2,init_dynamic_registry
    ; A fresh OS start has now established a coherent dynamic registry.
    LEA A0,break_resume_cookie
    MOV R0,#0xB17E
    MOV [A0],R0
    LEA A0,msg_banner
    CALL A2,puts
    JMP shell_loop

; Hardware BREAK resumes here after the resident firmware has validated BRK1.
; Re-discover only the platform stack; do NOT call init_dynamic_registry, so
; already loaded modules remain registered and executable.
os_break_resume:
    LEA A2,os_break_platform_ready
    JMP init_platform_memory
os_break_platform_ready:
    LEA A0,platform_stack_top
    MOV A3,[A0]
    ; Preserve a detected stack-gap violation across hardware BREAK.
    LEA A0,module_stack_enabled
    MOV R0,[A0]
    JZ R0,os_break_stack_checked
    MOV A0,#SDRAM_GUARD_WORD
    MOV R0,[A0]
    ADD R0,#-SDRAM_GUARD_VALUE
    JZ R0,os_break_stack_checked
    MOV R0,#1
    LEA A0,module_stack_fault
    MOV [A0],R0
os_break_stack_checked:
    LEA A0,break_resume_cookie
    MOV R0,[A0]
    MOV R1,#0xB17E
    SUB R0,R1
    JZ R0,os_break_registry_ready
    ; BREAK arrived before normal startup completed: use the safe full path.
    JMP os_start
os_break_registry_ready:
    MOV R0,#0
    LEA A0,app2_active
    MOV [A0],R0
    MOV R0,#0
    LEA A0,app2_stage
    MOV [A0],R0
    CALL A2,console_session_reset
    SUB R0,R0
    LEA A0,current_argc
    MOV [A0],R0
    LEA A0,dispatch_module_base
    MOV [A0],R0
    MOV [A0+2],R0
    LEA A0,help_module_base
    MOV [A0],R0
    MOV [A0+2],R0
    LEA A0,msg_break
    CALL A2,puts
    JMP shell_loop

shell_loop:
    ; Raw shell commands are context-scoped.  Publish the prompt while the
    ; completed command still owns its transport, then request an asynchronous
    ; safe release.  Hardware drains response+prompt completely before switching
    ; context and blocks further RX from the releasing owner meanwhile.
    ; If no transport context is active at entry, the prompt is atomically fanned out.
    ; LINK sessions stay sticky until CLOSE and therefore skip this release.
    ; The Shell owns the cursor while waiting for the next LINK command.
    ; MODULE applications may leave the persistent TERMINAL cursor hidden.
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,shell_prompt_ready
    CALL A2,link_flush_output
    CALL A2,link_shell_show_cursor
shell_prompt_ready:
    LEA A0,msg_prompt
    CALL A2,puts
    CALL A2,transport_context_boundary
    LEA A0,line_buffer
    CALL A2,read_line
    LEA A0,line_buffer
    CALL A2,tokenize
    ; tokenize returns R1=0 on success; 1=unterminated quote, 2=syntax, 3=too many args.
    MOV R2,R1
    JZ R2,shell_tokens_ok
    MOV R2,R1
    ADD R2,#-1
    JZ R2,shell_err_unterminated
    MOV R2,R1
    ADD R2,#-2
    JZ R2,shell_err_syntax
    LEA A0,msg_too_many_args
    CALL A2,puts
    JMP shell_loop
shell_err_unterminated:
    LEA A0,msg_unterminated_quote
    CALL A2,puts
    JMP shell_loop
shell_err_syntax:
    LEA A0,msg_shell_syntax
    CALL A2,puts
    JMP shell_loop
shell_tokens_ok:
    JZ R0,shell_loop
    ; Save argc for dispatcher validation.
    LEA A0,current_argc
    MOV [A0],R0
    ; Uppercase command token only; arguments remain untouched.
    LEA A0,argv_table
    MOV A0,[A0]
    CALL A2,uppercase_ascii
    CALL A2,dispatch_command
app2_deferred_loop:
    LEA A0,app2_stage
    MOV R0,[A0]
    JZ R0,shell_loop
    CALL A2,app2_dispatch_next
    JMP app2_deferred_loop

; ---------------------------------------------------------------------------
; Dual transport context boundary (v0.13.0 EVENTS RC1)
; ---------------------------------------------------------------------------
; The v0.2 runtime extends legacy STREAM CTRL without changing its address:
; CTRL bit2 requests release.  RC2 deliberately does NOT poll STATUS bit3 waiting
; for a transient no-context level: a queued peer can acquire immediately after
; release, making that level too short for software to observe reliably.
;
; The prompt is queued before this call.  Hardware blocks RX from the releasing
; owner and changes context only after the common TX FIFO is fully drained.
; Raw Shell therefore requests release and immediately waits for the next line;
; LINKTERM remains sticky because console_backend_link != 0 suppresses release.
transport_context_boundary:
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-2
    MOV [A3],R0
    ADD A3,#-2
    MOV [A3],R1
    ADD A3,#-2
    MOV [A3],R2

    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,transport_context_release
    JMP transport_context_boundary_done

transport_context_release:
    MOV A1,#UART_BASE
    MOV R0,#TRANSPORT_CTX_RELEASE
    MOV [A1+4],R0
    ; Non-blocking by design.  The router owns the drain/release handshake.
    ; read_line may wait immediately: RX is held off until the old context is
    ; safely released and the next pending transport has been selected.

transport_context_boundary_done:
    MOV R2,[A3]
    ADD A3,#2
    MOV R1,[A3]
    ADD A3,#2
    MOV R0,[A3]
    ADD A3,#2
    MOV A1,[A3]
    ADD A3,#4
    MOV A0,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; Console backend and canonical byte text
; ---------------------------------------------------------------------------
;
; The public CONSOLE API is backend-independent. UART/ANSI and LINK/TERMINAL
; implement the same canonical line/text behavior. Canonical newline is LF;
; UART output maps LF -> CR LF while LINK uses TERMINAL semantics.
;
; Strings are NUL-terminated byte sequences. Canonical internal console text is UTF-8.
; External terminal profiles may transcode at the CONSOLE boundary. The Base OS transports UTF-8
; bytes transparently and does not decode Unicode code points.

timer_hi16:
    ; Reference monotonic timer bits 31:16. Preserve A1.
    ADD A3,#-4
    MOV [A3],A1
    MOV A1,#TIMER_BASE
    MOV R0,[A1+2]
    MOV A1,[A3]
    ADD A3,#4
    RET A2

uart_try_getc_raw:
    ; Non-blocking physical input.
    ; R1=0 byte returned in R0; R1=1 no byte; R1=2 RX overrun detected.
    ; RX overrun is cleared before returning status 2. Preserve A1.
    ADD A3,#-4
    MOV [A3],A1
    MOV A1,#UART_BASE
    MOV R0,[A1+2]
    ; Overrun has priority because stream integrity is already lost.
    MOV R1,R0
    MOV R2,#0x0004
    NAND R1,R2
    NAND R1,R1
    JZ R1,uart_try_check_ready
    MOV R0,#1
    MOV [A1+4],R0
    SUB R0,R0
    MOV R1,#2
    JMP uart_try_done
uart_try_check_ready:
    MOV R1,R0
    MOV R2,#0x0001
    NAND R1,R2
    NAND R1,R1
    JZ R1,uart_try_empty
    MOV R0,[A1]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,#0
    JMP uart_try_done
uart_try_empty:
    SUB R0,R0
    MOV R1,#1
uart_try_done:
    MOV A1,[A3]
    ADD A3,#4
    RET A2

uart_getc_raw:
    ; Blocking physical byte source. R2=0 success, R2=4 RX overrun.
    ADD A3,#-4
    MOV [A3],A2
uart_getc_raw_wait:
    CALL A2,uart_try_getc_raw
    JZ R1,uart_getc_raw_ok
    MOV R2,R1
    ADD R2,#-1
    JZ R2,uart_getc_raw_wait
    SUB R0,R0
    MOV R2,#4
    JMP uart_getc_raw_done
uart_getc_raw_ok:
    MOV R2,#0
uart_getc_raw_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

drain_rx_idle:
    ; Error recovery helper: discard arriving RX bytes until the stream has
    ; been idle for ~131 ms. Overrun indications are cleared by uart_try_getc_raw.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,timer_hi16
    ADD A3,#-2
    MOV [A3],R0
drain_rx_loop:
    CALL A2,uart_try_getc_raw
    MOV R2,R1
    ADD R2,#-1
    JZ R2,drain_rx_no_byte
    ; Byte or overrun = activity: restart idle interval.
    CALL A2,timer_hi16
    MOV [A3],R0
    JMP drain_rx_loop
drain_rx_no_byte:
    CALL A2,timer_hi16
    MOV R1,[A3]
    SUB R0,R1
    MOV R1,R0
    MOV R2,#DRAIN_IDLE_HI_TICKS
    LT R1,R2
    JZ R1,drain_rx_done
    JMP drain_rx_loop
drain_rx_done:
    ADD A3,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

uart_putc_raw:
    ; Input R0 low byte. Preserve A1.
    ADD A3,#-4
    MOV [A3],A1
    MOV A1,#UART_BASE
uart_putc_raw_wait:
    MOV R1,[A1+2]
    MOV R2,#0x0002
    NAND R1,R2
    NAND R1,R1
    JZ R1,uart_putc_raw_wait
    MOV [A1],R0
    MOV A1,[A3]
    ADD A3,#4
    RET A2


; ---------------------------------------------------------------------------
; LINK/TERMINAL/DATA console backend (Shell v0.13.0 EVENTS RC1)
; ---------------------------------------------------------------------------
; LINK owns the selected transport context while console_backend_link != 0.
; No raw bytes may be emitted or consumed outside that context during the LINK
; session. Shell LOAD binds completed DATA objects to module validation; STREAM
; SEND/RECV fail safely while LINK owns the selected transport context.
;
; link_send_frame inputs: R0=endpoint, R1=opcode, R2=payload length, A0=payload.
; The LINK v1 header checksum simplifies because LENGTH + LENGTH_INV == 0x00FF.
link_send_frame:
    ADD A3,#-10
    MOV [A3],A2
    MOV [A3+4],R0
    MOV [A3+6],R1
    MOV [A3+8],R2
    LEA A1,link_tx_payload_ptr
    MOV [A1],A0
    MOV R3,#0x0100
    MOV R0,[A3+4]
    ADD R3,R0
    MOV R0,[A3+6]
    ADD R3,R0
    MOV R0,#LINK_SYNC0
    CALL A2,uart_putc_raw
    MOV R0,#LINK_SYNC1
    CALL A2,uart_putc_raw
    MOV R0,#LINK_VERSION
    CALL A2,uart_putc_raw
    MOV R0,[A3+4]
    CALL A2,uart_putc_raw
    MOV R0,[A3+6]
    CALL A2,uart_putc_raw
    SUB R0,R0
    CALL A2,uart_putc_raw
    MOV R0,[A3+8]
    CALL A2,uart_putc_raw
    MOV R0,#0x00FF
    MOV R1,[A3+8]
    SUB R0,R1
    CALL A2,uart_putc_raw
    LEA A1,link_tx_payload_ptr
    MOV A0,[A1]
    MOV R2,[A3+8]
    LEA A1,link_tx_remaining
    MOV [A1],R2
link_send_payload_loop:
    LEA A1,link_tx_remaining
    MOV R2,[A1]
    JZ R2,link_send_payload_done
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    ADD R3,R0
    CALL A2,uart_putc_raw
    ADD A0,#1
    LEA A1,link_tx_remaining
    MOV R2,[A1]
    ADD R2,#-1
    MOV [A1],R2
    JMP link_send_payload_loop
link_send_payload_done:
    MOV R0,R3
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    CALL A2,uart_putc_raw
    MOV R0,R3
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    CALL A2,uart_putc_raw
    MOV A2,[A3]
    ADD A3,#10
    RET A2

; Receive one complete valid LINK v1 frame with resynchronization. Header/body
; fields are stored in link_rx_*; R2=0 valid frame, R2=4 UART integrity loss.
; The cooperative entry also returns R2=6 when no frame can be published.
; It yields after discarded bytes/frames, including shell-owned ENTER release.
; A started frame remains atomic; this is not an incremental frame parser.
; Private stack: saved A2 (4 bytes), cooperative flag (2 bytes).
link_receive_frame:
    ADD A3,#-6
    MOV [A3],A2
    MOV R0,#0
    MOV [A3+4],R0
    JMP link_recv_seek_ce
link_receive_frame_cooperative:
    ADD A3,#-6
    MOV [A3],A2
    MOV R0,#1
    MOV [A3+4],R0
link_recv_seek_ce:
    MOV R0,[A3+4]
    JZ R0,link_recv_seek_ce_blocking
    CALL A2,uart_try_getc_raw
    JZ R1,link_recv_seek_ce_byte
    ADD R1,#-1
    JZ R1,link_recv_idle
    JMP link_recv_io
link_recv_seek_ce_blocking:
    CALL A2,uart_getc_raw
    JZ R2,link_recv_seek_ce_byte
    JMP link_recv_io
link_recv_seek_ce_byte:
    MOV R1,R0
    ADD R1,#-LINK_SYNC0
    JZ R1,link_recv_seek_50
    JMP link_recv_restart
link_recv_seek_50:
    CALL A2,uart_getc_raw
    JZ R2,link_recv_seek_50_byte
    JMP link_recv_io
link_recv_seek_50_byte:
    MOV R1,R0
    ADD R1,#-LINK_SYNC1
    JZ R1,link_recv_version
    MOV R1,R0
    ADD R1,#-LINK_SYNC0
    JZ R1,link_recv_seek_50
    JMP link_recv_restart
link_recv_version:
    CALL A2,uart_getc_raw
    JZ R2,link_recv_version_okio
    JMP link_recv_io
link_recv_version_okio:
    MOV R1,R0
    ADD R1,#-LINK_VERSION
    JZ R1,link_recv_endpoint
    JMP link_recv_restart
link_recv_endpoint:
    CALL A2,uart_getc_raw
    JZ R2,link_recv_endpoint_okio
    JMP link_recv_io
link_recv_endpoint_okio:
    LEA A0,link_rx_endpoint
    MOV [A0],R0
    CALL A2,uart_getc_raw
    JZ R2,link_recv_opcode_okio
    JMP link_recv_io
link_recv_opcode_okio:
    LEA A0,link_rx_opcode
    MOV [A0],R0
    CALL A2,uart_getc_raw
    JZ R2,link_recv_control_okio
    JMP link_recv_io
link_recv_control_okio:
    JZ R0,link_recv_length
    JMP link_recv_restart
link_recv_length:
    CALL A2,uart_getc_raw
    JZ R2,link_recv_length_okio
    JMP link_recv_io
link_recv_length_okio:
    LEA A0,link_rx_len
    MOV [A0],R0
    CALL A2,uart_getc_raw
    JZ R2,link_recv_linv_okio
    JMP link_recv_io
link_recv_linv_okio:
    MOV R1,#0x00FF
    LEA A0,link_rx_len
    MOV R2,[A0]
    SUB R1,R2
    SUB R0,R1
    JZ R0,link_recv_body
    JMP link_recv_restart
link_recv_body:
    ; RC3: capture PAYLOAD and SUM16 before checksum or endpoint processing.
    ; Each 16-bit store writes the next byte as zero; the next iteration replaces
    ; it. Workspace is 255 payload + 2 checksum + 1 guard = 258 bytes.
    LEA A0,link_rx_payload
    LEA A1,link_rx_len
    MOV R3,[A1]
    ADD R3,#2
    MOV A1,#UART_BASE
link_recv_capture_wait:
    MOV R0,[A1+2]
    MOV R1,R0
    MOV R2,#4
    NAND R1,R2
    NAND R1,R1
    JZ R1,link_recv_capture_ready
    MOV R0,#1
    MOV [A1+4],R0
    JMP link_recv_io
link_recv_capture_ready:
    MOV R1,#1
    NAND R0,R1
    NAND R0,R0
    JZ R0,link_recv_capture_wait
    MOV R0,[A1]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    ADD A0,#1
    ADD R3,#-1
    JZ R3,link_recv_check_sum
    JMP link_recv_capture_wait
link_recv_check_sum:
    MOV R3,#0x0100
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    ADD R3,R0
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R3,R0
    LEA A1,link_rx_len
    MOV R2,[A1]
    LEA A0,link_rx_payload
link_recv_check_loop:
    JZ R2,link_recv_check_done
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    ADD R3,R0
    ADD A0,#1
    ADD R2,#-1
    JMP link_recv_check_loop
link_recv_check_done:
    MOV R0,[A0]                 ; little-endian captured SUM16
    SUB R0,R3
    JZ R0,link_recv_valid
    JMP link_recv_restart
link_recv_valid:
    ; Physical releases belong to the consumer of their DOWN event.  If a
    ; shell ENTER launched a module, its delayed KEY_UP is still shell-owned.
    ; Discard it at the LINK receive boundary, before ENDPOINT or EVENT reads.
    LEA A0,shell_enter_release
    MOV R1,[A0]
    JZ R1,link_recv_publish
    LEA A1,link_rx_endpoint
    MOV R0,[A1]
    ADD R0,#-LINK_EP_INPUT
    JZ R0,link_recv_release_op
    JMP link_recv_publish
link_recv_release_op:
    MOV R0,[A1+2]           ; adjacent opcode word
    ADD R0,#-2
    JZ R0,link_recv_release_code   ; KEY_UP
    ADD R0,#-1
    JZ R0,link_recv_release_all    ; ALL_KEYS_UP
    JMP link_recv_publish
link_recv_release_all:
    LEA A1,link_rx_len
    MOV R0,[A1]
    JZ R0,link_recv_release_all_valid
    JMP link_recv_publish
link_recv_release_all_valid:
    ; ALL_KEYS_UP releases the shell-owned ENTER and resets physical keys.
    ; When shell input is still pending, it belongs to the shell as well.
    MOV [A0],R0
    JMP link_recv_restart
link_recv_release_code:
    MOV R0,[A1+4]          ; LINK endpoint +4 bytes is length
    ADD R0,#-2
    JZ R0,link_recv_release_payload
    JMP link_recv_publish
link_recv_release_payload:
    LEA A1,link_rx_payload
    MOV R0,[A1]
    SUB R0,R1
    JZ R0,link_recv_release_consume
    JMP link_recv_publish
link_recv_release_consume:
    MOV [A0],R0             ; clear pending code (R0 = 0)
    JMP link_recv_restart   ; consume precisely this frame
link_recv_publish:
    LEA A0,link_rx_pos
    SUB R0,R0
    MOV [A0],R0
    MOV R2,R0
    JMP link_recv_done
link_recv_restart:
    MOV R0,[A3+4]
    JZ R0,link_recv_seek_ce
link_recv_idle:
    ; No publishable frame. Never expose partially filled/stale RX metadata
    ; to a later AWAIT after it has delivered a native timer in the meantime.
    LEA A0,link_rx_endpoint
    MOV R0,#0
    MOV [A0],R0
    MOV [A0+2],R0
    MOV [A0+4],R0
    MOV [A0+6],R0
    MOV R2,#6
    JMP link_recv_done
link_recv_io:
    MOV R2,#4
link_recv_done:
    MOV A2,[A3]
    ADD A3,#6
    RET A2

; Strict UTF-8 validator copied from the physically validated LINK v0.1.1
; target algorithm. Input R0 = link_rx_len; payload is link_rx_payload.
link_utf8_cont_byte:
    ADD A3,#-8
    MOV [A3],R0
    SUB R0,R0
    MOV [A3+4],R0
    LEA A0,link_utf8_buffer
    MOV A0,[A0]
    MOV R1,[A3]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+4],R0
    MOV R0,[A3+4]
    MOV R1,#128
    LT R0,R1
    JZ R0,link_utf8_cont_ge80
    SUB R0,R0
    JMP link_utf8_cont_return
link_utf8_cont_ge80:
    MOV R0,[A3+4]
    MOV R1,#192
    LT R0,R1
    JZ R0,link_utf8_cont_bad
    MOV R0,#1
    JMP link_utf8_cont_return
link_utf8_cont_bad:
    SUB R0,R0
link_utf8_cont_return:
    ADD A3,#8
    RET A2

link_utf8_valid:
    LEA A0,link_rx_payload
link_utf8_buffer_valid:
    LEA A1,link_utf8_buffer
    MOV [A1],A0
    ADD A3,#-36
    MOV [A3],A2
    MOV [A3+4],R0
    SUB R0,R0
    MOV [A3+8],R0
    MOV [A3+12],R0
    MOV [A3+16],R0
    MOV [A3+20],R0
    MOV [A3+24],R0
    MOV [A3+28],R0
    MOV [A3+32],R0
link_utf8_loop:
    MOV R0,[A3+8]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,link_utf8_good
    LEA A0,link_utf8_buffer
    MOV A0,[A0]
    MOV R1,[A3+8]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+24],R0
    MOV R0,[A3+24]
    MOV R1,#128
    LT R0,R1
    JZ R0,link_utf8_multibyte
    MOV A0,A3
    ADD A0,#8
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JMP link_utf8_loop
link_utf8_multibyte:
    MOV R0,[A3+24]
    MOV R1,#194
    LT R0,R1
    JZ R0,link_utf8_check2
    JMP link_utf8_bad
link_utf8_check2:
    MOV R0,[A3+24]
    MOV R1,#224
    LT R0,R1
    JZ R0,link_utf8_check3
    MOV R0,[A3+8]
    ADD R0,#1
    MOV [A3+12],R0
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,link_utf8_bad
    MOV R0,[A3+12]
    CALL A2,link_utf8_cont_byte
    JZ R0,link_utf8_bad
    MOV R0,[A3+8]
    ADD R0,#2
    MOV [A3+8],R0
    JMP link_utf8_loop
link_utf8_check3:
    MOV R0,[A3+24]
    MOV R1,#240
    LT R0,R1
    JZ R0,link_utf8_check4
    MOV R0,[A3+8]
    ADD R0,#1
    MOV [A3+12],R0
    MOV R0,[A3+8]
    ADD R0,#2
    MOV [A3+16],R0
    MOV R0,[A3+16]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,link_utf8_bad
    MOV R0,[A3+12]
    CALL A2,link_utf8_cont_byte
    JZ R0,link_utf8_bad
    MOV R0,[A3+16]
    CALL A2,link_utf8_cont_byte
    JZ R0,link_utf8_bad
    LEA A0,link_utf8_buffer
    MOV A0,[A0]
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+24]
    ADD R0,#-224
    JZ R0,link_utf8_e0
    JMP link_utf8_ed_test
link_utf8_e0:
    MOV R0,[A3+28]
    MOV R1,#160
    LT R0,R1
    JZ R0,link_utf8_ed_test
    JMP link_utf8_bad
link_utf8_ed_test:
    MOV R0,[A3+24]
    ADD R0,#-237
    JZ R0,link_utf8_ed
    JMP link_utf8_3_advance
link_utf8_ed:
    MOV R0,[A3+28]
    MOV R1,#160
    LT R0,R1
    JZ R0,link_utf8_bad
link_utf8_3_advance:
    MOV R0,[A3+8]
    ADD R0,#3
    MOV [A3+8],R0
    JMP link_utf8_loop
link_utf8_check4:
    MOV R0,[A3+24]
    MOV R1,#245
    LT R0,R1
    JZ R0,link_utf8_bad
    MOV R0,[A3+8]
    ADD R0,#1
    MOV [A3+12],R0
    MOV R0,[A3+8]
    ADD R0,#2
    MOV [A3+16],R0
    MOV R0,[A3+8]
    ADD R0,#3
    MOV [A3+20],R0
    MOV R0,[A3+20]
    MOV R1,[A3+4]
    LT R0,R1
    JZ R0,link_utf8_bad
    MOV R0,[A3+12]
    CALL A2,link_utf8_cont_byte
    JZ R0,link_utf8_bad
    MOV R0,[A3+16]
    CALL A2,link_utf8_cont_byte
    JZ R0,link_utf8_bad
    MOV R0,[A3+20]
    CALL A2,link_utf8_cont_byte
    JZ R0,link_utf8_bad
    LEA A0,link_utf8_buffer
    MOV A0,[A0]
    MOV R1,[A3+12]
    ADD A0,R1
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV [A3+28],R0
    MOV R0,[A3+24]
    ADD R0,#-240
    JZ R0,link_utf8_f0
    JMP link_utf8_f4_test
link_utf8_f0:
    MOV R0,[A3+28]
    MOV R1,#144
    LT R0,R1
    JZ R0,link_utf8_f4_test
    JMP link_utf8_bad
link_utf8_f4_test:
    MOV R0,[A3+24]
    ADD R0,#-244
    JZ R0,link_utf8_f4
    JMP link_utf8_4_advance
link_utf8_f4:
    MOV R0,[A3+28]
    MOV R1,#144
    LT R0,R1
    JZ R0,link_utf8_bad
link_utf8_4_advance:
    MOV R0,[A3+8]
    ADD R0,#4
    MOV [A3+8],R0
    JMP link_utf8_loop
link_utf8_bad:
    SUB R0,R0
    JMP link_utf8_return
link_utf8_good:
    MOV R0,#1
link_utf8_return:
    MOV A2,[A3]
    ADD A3,#36
    RET A2

link_send_term0:
    ; R1=TERMINAL opcode, no payload.
    LEA A0,link_tx_small
    MOV R0,#LINK_EP_TERMINAL
    MOV R2,#0
    JMP link_send_frame

; Restore cursor visibility when the Shell owns the LINK terminal.
; The 0x01 byte is immutable and has a dedicated 2-byte backing area.
link_shell_show_cursor:
    LEA A0,link_shell_visible_payload
    MOV R0,#LINK_EP_TERMINAL
    MOV R1,#7
    MOV R2,#1
    JMP link_send_frame
link_shell_visible_payload:
    .byte 1,0

link_send_close_ack:
    LEA A0,link_tx_small
    MOV R0,#LINK_EP_SYSTEM
    MOV R1,#LINK_SYS_CLOSE_ACK
    MOV R2,#0
    JMP link_send_frame

link_flush_output:
    ; Flush a pending batched WRITE_UTF8 payload. Used before structured
    ; TERMINAL operations and at WRITE/puts boundaries.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,link_batch_count
    MOV R2,[A0]
    JZ R2,link_flush_done
    LEA A0,link_batch_buf
    MOV R0,#LINK_EP_TERMINAL
    MOV R1,#TERM_WRITE_UTF8
    CALL A2,link_send_frame
    LEA A0,link_batch_count
    SUB R0,R0
    MOV [A0],R0
link_flush_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

console_output_instruction_begin:
    ; Base ABI 0.7 output-instruction boundary. On LINK, flush any stale
    ; payload defensively, then enable batching. Preserve all caller registers.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-4
    MOV [A3],A0
    ADD A3,#-2
    MOV [A3],R0
    ADD A3,#-2
    MOV [A3],R1
    ADD A3,#-2
    MOV [A3],R2
    ADD A3,#-2
    MOV [A3],R3
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,console_output_begin_restore
    CALL A2,link_flush_output
    LEA A0,link_batch_enabled
    MOV R0,#1
    MOV [A0],R0
console_output_begin_restore:
    MOV R3,[A3]
    ADD A3,#2
    MOV R2,[A3]
    ADD A3,#2
    MOV R1,[A3]
    ADD A3,#2
    MOV R0,[A3]
    ADD A3,#2
    MOV A0,[A3]
    ADD A3,#4
    MOV A1,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

console_output_instruction_end:
    ; End one language/runtime output instruction. On LINK, transmit every
    ; pending WRITE_UTF8 payload now and disable batching. No timeout/newline
    ; heuristic is involved. Preserve all caller registers.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-4
    MOV [A3],A0
    ADD A3,#-2
    MOV [A3],R0
    ADD A3,#-2
    MOV [A3],R1
    ADD A3,#-2
    MOV [A3],R2
    ADD A3,#-2
    MOV [A3],R3
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,console_output_end_restore
    CALL A2,link_flush_output
    LEA A0,link_batch_enabled
    SUB R0,R0
    MOV [A0],R0
console_output_end_restore:
    MOV R3,[A3]
    ADD A3,#2
    MOV R2,[A3]
    ADD A3,#2
    MOV R1,[A3]
    ADD A3,#2
    MOV R0,[A3]
    ADD A3,#2
    MOV A0,[A3]
    ADD A3,#4
    MOV A1,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

link_cursor_note_scalar:
    ; Track TERMINAL cursor column so controls that have no LINK encoding (TAB)
    ; can retain canonical console semantics. TERMINAL v0.1 renders one Unicode
    ; scalar per cell and LF moves to column zero.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,link_emit_payload_len
    MOV R2,[A0]
    MOV R1,#1
    SUB R2,R1
    JZ R2,link_cursor_note_one
    JMP link_cursor_note_advance
link_cursor_note_one:
    LEA A0,link_emit_payload_ptr
    MOV A0,[A0]
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,R0
    ADD R1,#-0x000A
    JZ R1,link_cursor_note_lf
link_cursor_note_advance:
    LEA A0,link_cursor_col
    MOV R0,[A0]
    ADD R0,#1
    LEA A1,link_term_cols
    MOV R1,[A1]
    JZ R1,link_cursor_note_store
    MOV R2,R0
    LT R2,R1
    JZ R2,link_cursor_note_wrap
link_cursor_note_store:
    LEA A0,link_cursor_col
    MOV [A0],R0
    JMP link_cursor_note_done
link_cursor_note_wrap:
    SUB R0,R0
    LEA A0,link_cursor_col
    MOV [A0],R0
    JMP link_cursor_note_done
link_cursor_note_lf:
    SUB R0,R0
    LEA A0,link_cursor_col
    MOV [A0],R0
link_cursor_note_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

link_emit_payload:
    ; A0 -> one valid UTF-8 scalar (1..4 bytes), R2=len. When puts/WRITE has
    ; batching enabled, append to a bounded payload; otherwise emit at once.
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,link_emit_payload_ptr
    MOV [A1],A0
    LEA A1,link_emit_payload_len
    MOV [A1],R2
    CALL A2,link_cursor_note_scalar
    LEA A1,link_batch_enabled
    MOV R0,[A1]
    JZ R0,link_emit_direct
    LEA A1,link_batch_count
    MOV R0,[A1]
    LEA A1,link_emit_payload_len
    MOV R1,[A1]
    ADD R0,R1
    MOV R3,#LINK_BATCH_MAX
    LT R3,R0
    JZ R3,link_emit_append
    CALL A2,link_flush_output
link_emit_append:
    LEA A1,link_emit_payload_ptr
    MOV A0,[A1]
    LEA A1,link_emit_payload_len
    MOV R3,[A1]
    LEA A1,link_batch_buf
    LEA A2,link_batch_count
    MOV R0,[A2]
    ADD A1,R0
link_emit_copy_loop:
    JZ R3,link_emit_copy_done
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    ADD R1,R0
    MOV [A1],R1
    ADD A0,#1
    ADD A1,#1
    LEA A2,link_batch_count
    MOV R0,[A2]
    ADD R0,#1
    MOV [A2],R0
    ADD R3,#-1
    JMP link_emit_copy_loop
link_emit_copy_done:
    JMP link_emit_done
link_emit_direct:
    LEA A1,link_emit_payload_ptr
    MOV A0,[A1]
    LEA A1,link_emit_payload_len
    MOV R2,[A1]
    MOV R0,#LINK_EP_TERMINAL
    MOV R1,#TERM_WRITE_UTF8
    CALL A2,link_send_frame
link_emit_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

link_send_replacement:
    LEA A0,link_replacement_utf8
    MOV R2,#3
    JMP link_emit_payload

link_send_cursor_left_one:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,link_flush_output
    LEA A0,link_tx_small
    MOV R0,#1
    MOV [A0],R0
    MOV R0,#LINK_EP_TERMINAL
    MOV R1,#TERM_CURSOR_LEFT
    MOV R2,#2
    CALL A2,link_send_frame
    LEA A0,link_cursor_col
    MOV R0,[A0]
    JZ R0,link_send_cursor_left_done
    ADD R0,#-1
    MOV [A0],R0
link_send_cursor_left_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; One canonical output byte -> TERMINAL. UTF-8 code points are buffered so no
; scalar is ever split across WRITE_UTF8 frames. Invalid byte sequences become
; U+FFFD; BS maps to CURSOR_LEFT; TAB is one canonical blank cell.
link_console_putc:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,link_out_byte
    MOV [A0],R0
link_out_reprocess:
    LEA A0,link_out_byte
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A0,link_out_count
    MOV R1,[A0]
    JZ R1,link_out_lead
    ; Continuation must be 0x80..0xBF.
    MOV R2,R0
    MOV R3,#0x0080
    LT R2,R3
    JZ R2,link_out_cont_ge80
    JMP link_out_invalid_cont
link_out_cont_ge80:
    MOV R2,R0
    MOV R3,#0x00C0
    LT R2,R3
    JZ R2,link_out_invalid_cont
    ; Restrict second byte for E0/ED/F0/F4.
    MOV R2,R1
    ADD R2,#-1
    JZ R2,link_out_second_rules
    JMP link_out_store_cont
link_out_second_rules:
    LEA A0,link_out_buf
    MOV R2,[A0]
    MOV R3,#0x00FF
    NAND R2,R3
    NAND R2,R2
    MOV R3,R2
    ADD R3,#-0x00E0
    JZ R3,link_out_second_e0
    MOV R3,R2
    ADD R3,#-0x00ED
    JZ R3,link_out_second_ed
    MOV R3,R2
    ADD R3,#-0x00F0
    JZ R3,link_out_second_f0
    ADD R2,#-0x00F4
    JZ R2,link_out_second_f4
    JMP link_out_store_cont
link_out_second_e0:
    MOV R2,R0
    MOV R3,#0x00A0
    LT R2,R3
    JZ R2,link_out_store_cont
    JMP link_out_invalid_cont
link_out_second_ed:
    MOV R2,R0
    MOV R3,#0x00A0
    LT R2,R3
    JZ R2,link_out_invalid_cont
    JMP link_out_store_cont
link_out_second_f0:
    MOV R2,R0
    MOV R3,#0x0090
    LT R2,R3
    JZ R2,link_out_store_cont
    JMP link_out_invalid_cont
link_out_second_f4:
    MOV R2,R0
    MOV R3,#0x0090
    LT R2,R3
    JZ R2,link_out_invalid_cont
link_out_store_cont:
    LEA A0,link_out_buf
    LEA A1,link_out_count
    MOV R1,[A1]
    ADD A0,R1
    MOV R2,[A0]
    MOV R3,#0xFF00
    NAND R2,R3
    NAND R2,R2
    ADD R2,R0
    MOV [A0],R2
    LEA A0,link_out_count
    MOV R1,[A0]
    ADD R1,#1
    MOV [A0],R1
    LEA A0,link_out_expected
    MOV R2,[A0]
    SUB R2,R1
    JZ R2,link_out_emit_scalar
    JMP link_out_done
link_out_emit_scalar:
    LEA A0,link_out_buf
    LEA A1,link_out_count
    MOV R2,[A1]
    CALL A2,link_emit_payload
    LEA A0,link_out_count
    SUB R0,R0
    MOV [A0],R0
    JMP link_out_done
link_out_invalid_cont:
    CALL A2,link_send_replacement
    LEA A0,link_out_count
    MOV R1,#0
    MOV [A0],R1
    JMP link_out_reprocess
link_out_lead:
    ; Backspace has structured cursor semantics.
    MOV R1,R0
    ADD R1,#-0x0008
    JZ R1,link_out_bs
    ; Canonical LF is the only C0 emitted through WRITE_UTF8.
    MOV R1,R0
    ADD R1,#-0x000A
    JZ R1,link_out_emit_one
    ; TAB has no TERMINAL control encoding; one cell is the canonical mapping.
    MOV R1,R0
    ADD R1,#-0x0009
    JZ R1,link_out_tab
    ; Drop remaining forbidden C0/C1/DEL controls.
    MOV R1,R0
    MOV R2,#0x0020
    LT R1,R2
    JZ R1,link_out_check_del
    JMP link_out_done
link_out_check_del:
    MOV R1,R0
    ADD R1,#-0x007F
    JZ R1,link_out_done
    MOV R1,R0
    MOV R2,#0x0080
    LT R1,R2
    JZ R1,link_out_multilead
    JMP link_out_emit_one
link_out_multilead:
    MOV R1,R0
    MOV R2,#0x00A0
    LT R1,R2
    JZ R1,link_out_lead_c2
    ; C1 controls 0x80..0x9F are forbidden.
    JMP link_out_done
link_out_lead_c2:
    MOV R1,R0
    MOV R2,#0x00C2
    LT R1,R2
    JZ R1,link_out_lead_2_test
    CALL A2,link_send_replacement
    JMP link_out_done
link_out_lead_2_test:
    MOV R1,R0
    MOV R2,#0x00E0
    LT R1,R2
    JZ R1,link_out_lead_3_test
    MOV R2,#2
    JMP link_out_store_lead
link_out_lead_3_test:
    MOV R1,R0
    MOV R2,#0x00F0
    LT R1,R2
    JZ R1,link_out_lead_4_test
    MOV R2,#3
    JMP link_out_store_lead
link_out_lead_4_test:
    MOV R1,R0
    MOV R2,#0x00F5
    LT R1,R2
    JZ R1,link_out_bad_lead
    MOV R2,#4
link_out_store_lead:
    LEA A0,link_out_buf
    MOV R1,[A0]
    MOV R3,#0xFF00
    NAND R1,R3
    NAND R1,R1
    ADD R1,R0
    MOV [A0],R1
    LEA A0,link_out_count
    MOV R1,#1
    MOV [A0],R1
    LEA A0,link_out_expected
    MOV [A0],R2
    JMP link_out_done
link_out_bad_lead:
    CALL A2,link_send_replacement
    JMP link_out_done
link_out_tab:
    ; Expand TAB to the next 8-column stop. Unlike the RC1 one-space mapping,
    ; this preserves ordinary console semantics without emitting forbidden TAB.
    LEA A0,link_cursor_col
    MOV R0,[A0]
    MOV R1,#7
    CALL A2,prim_and
    MOV R1,#8
    SUB R1,R0
    LEA A0,link_tab_spaces
    MOV [A0],R1
link_out_tab_loop:
    LEA A0,link_tab_spaces
    MOV R3,[A0]
    JZ R3,link_out_done
    LEA A0,link_tx_small
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    ADD R1,#0x0020
    MOV [A0],R1
    MOV R2,#1
    CALL A2,link_emit_payload
    LEA A0,link_tab_spaces
    MOV R3,[A0]
    ADD R3,#-1
    MOV [A0],R3
    JMP link_out_tab_loop
link_out_emit_one:
    LEA A0,link_tx_small
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    ADD R1,R0
    MOV [A0],R1
    MOV R2,#1
    CALL A2,link_emit_payload
    JMP link_out_done
link_out_bs:
    CALL A2,link_send_cursor_left_one
link_out_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Return one shell GETKEY event from LINK TEXT/Keyboard. Printable/layout text
; arrives through TEXT/UTF8; INPUT uses USB-HID usage codes for editing keys.
link_console_getkey:
    ADD A3,#-4
    MOV [A3],A2
link_key_queue_check:
    LEA A0,event_pending
    MOV R0,[A0]
    JZ R0,nt_key_check_pending
    SUB R0,R0
    MOV R2,#5
    JMP link_key_done
nt_key_check_pending:
    LEA A0,nt_pending
    MOV R0,[A0]
    JZ R0,link_key_event_unheld
    MOV R0,#0
    MOV R2,#5
    JMP link_key_done
link_key_event_unheld:
    LEA A0,endpoint_input_pending
    MOV R0,[A0]
    JZ R0,link_key_queue_ready
    SUB R0,R0
    MOV [A0],R0
    JMP link_key_dispatch
link_key_queue_ready:
    ; Only a TEXT frame may expose queued bytes to the console. DATA and
    ; capability/control payloads share storage but are never keyboard input.
    LEA A0,link_rx_endpoint
    MOV R1,[A0]
    ADD R1,#-LINK_EP_TEXT
    JZ R1,link_key_text_queue_check
    JMP link_key_receive
link_key_text_queue_check:
    LEA A0,link_rx_pos
    MOV R1,[A0]
    LEA A1,link_rx_len
    MOV R2,[A1]
    MOV R3,R1
    LT R3,R2
    JZ R3,link_key_receive
    LEA A0,link_rx_payload
    MOV R3,R1
    ADD A0,R3
    MOV R0,[A0]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    ADD R1,#1
    LEA A0,link_rx_pos
    MOV [A0],R1
    MOV R2,#0
    JMP link_key_done
link_key_receive:
    CALL A2,link_receive_frame
    JZ R2,link_key_dispatch
    JMP os_link_io_resume
link_key_dispatch:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    JZ R0,link_key_system
    MOV R1,R0
    ADD R1,#-LINK_EP_TEXT
    JZ R1,link_key_text
    MOV R1,R0
    ADD R1,#-LINK_EP_INPUT
    JZ R1,link_key_input
    JMP link_key_receive
link_key_system:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R0,#-LINK_SYS_CLOSE
    JZ R0,link_key_close
    JMP link_key_receive
link_key_close:
    LEA A0,link_rx_len
    MOV R0,[A0]
    JZ R0,link_key_close_valid
    JMP link_key_receive
link_key_close_valid:
    CALL A2,link_send_close_ack
    JMP os_session_resume
link_key_text:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R0,#-LINK_TEXT_UTF8
    JZ R0,link_key_text_opcode
    JMP link_key_receive
link_key_text_opcode:
    LEA A0,link_rx_len
    MOV R0,[A0]
    JZ R0,link_key_receive
    CALL A2,link_utf8_valid
    JZ R0,link_key_text_invalid
    LEA A0,link_rx_pos
    SUB R0,R0
    MOV [A0],R0
    JMP link_key_queue_check
link_key_text_invalid:
    LEA A0,link_rx_len
    SUB R0,R0
    MOV [A0],R0
    JMP link_key_receive
link_key_input:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R0,#-1
    JZ R0,link_key_down
    JMP link_key_receive
link_key_down:
    LEA A0,link_rx_len
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,link_key_down_len
    JMP link_key_receive
link_key_down_len:
    LEA A0,link_rx_payload
    MOV R0,[A0]
    ; Compare the full U16 HID code: 0x0128 is not ENTER (0x0028).
    MOV R1,R0
    ADD R1,#-0x0052
    JZ R1,link_key_up
    MOV R1,R0
    ADD R1,#-0x0051
    JZ R1,link_key_down_ev
    MOV R1,R0
    ADD R1,#-0x004F
    JZ R1,link_key_right
    MOV R1,R0
    ADD R1,#-0x0050
    JZ R1,link_key_left
    MOV R1,R0
    ADD R1,#-0x004C
    JZ R1,link_key_delete
    MOV R1,R0
    ADD R1,#-0x004A
    JZ R1,link_key_home
    MOV R1,R0
    ADD R1,#-0x004D
    JZ R1,link_key_end
    MOV R1,R0
    ADD R1,#-0x002A
    JZ R1,link_key_backspace
    MOV R1,R0
    ADD R1,#-0x0028
    JZ R1,link_key_enter
    MOV R1,R0
    ADD R1,#-0x0058
    JZ R1,link_key_enter
    MOV R1,R0
    ADD R1,#-0x0029
    JZ R1,link_key_escape
    MOV R1,R0
    ADD R1,#-0x002B
    JZ R1,link_key_tab
    JMP link_key_receive
link_key_up:        MOV R0,#0x0101
    JMP link_key_event_done
link_key_down_ev:   MOV R0,#0x0102
    JMP link_key_event_done
link_key_right:     MOV R0,#0x0103
    JMP link_key_event_done
link_key_left:      MOV R0,#0x0104
    JMP link_key_event_done
link_key_delete:    MOV R0,#0x0105
    JMP link_key_event_done
link_key_home:      MOV R0,#0x0106
    JMP link_key_event_done
link_key_end:       MOV R0,#0x0107
    JMP link_key_event_done
link_key_backspace: MOV R0,#0x0008
    JMP link_key_event_done
link_key_enter:
    ; ABI GETKEY also calls this decoder. Only the private Shell line-editor
    ; may claim physical ENTER ownership, never application GETKEY/READLINE.
    LEA A0,shell_reading
    MOV R1,[A0]
    JZ R1,link_key_enter_done
    LEA A0,shell_enter_release
    MOV [A0],R0              ; save full HID (0x0028 or 0x0058)
link_key_enter_done:
    MOV R0,#0x000A
    JMP link_key_event_done
link_key_escape:    MOV R0,#0x001B
    JMP link_key_event_done
link_key_tab:       MOV R0,#0x0009
link_key_event_done:
    LEA A0,link_rx_len
    MOV R1,#0
    MOV [A0],R1
    LEA A0,link_rx_pos
    MOV [A0],R1
    MOV R2,#0
link_key_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Open LINKTERM on the receiver's persistent TERMINAL screen.
; A LINK close does not reset the endpoint. Never home to (0,0) on reentry:
; that would overwrite an earlier screen with the Shell banner. Instead
; delimit this Shell entry with an ordinary LF at the receiver's own cursor.
; TERMINAL state, glyphs and other endpoints remain untouched; TERMCLEAR is
; the one explicit screen-clear command.
link_terminal_begin:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,link_terminal_negotiate
    CALL A2,print_crlf
    MOV R2,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2

link_terminal_negotiate:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,link_rx_len
    SUB R0,R0
    MOV [A0],R0
    LEA A0,link_rx_pos
    MOV [A0],R0
    LEA A0,link_out_count
    MOV [A0],R0
    MOV R1,#TERM_GET_CAPS
    CALL A2,link_send_term0
link_begin_wait_caps:
    CALL A2,link_receive_frame
    JZ R2,link_begin_frame
    JMP link_begin_fail
link_begin_frame:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    MOV R1,R0
    ADD R1,#-LINK_EP_SYSTEM
    JZ R1,link_begin_system
    ADD R0,#-LINK_EP_TERMINAL
    JZ R0,link_begin_terminal
    JMP link_begin_wait_caps
link_begin_system:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R0,#-LINK_SYS_CLOSE
    JZ R0,link_begin_remote_close
    JMP link_begin_wait_caps
link_begin_remote_close:
    LEA A0,link_rx_len
    MOV R0,[A0]
    JZ R0,link_begin_remote_close_valid
    JMP link_begin_wait_caps
link_begin_remote_close_valid:
    CALL A2,link_send_close_ack
    JMP os_session_resume
link_begin_terminal:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R0,#-TERM_CAPS
    JZ R0,link_begin_caps_opcode
    JMP link_begin_wait_caps
link_begin_caps_opcode:
    LEA A0,link_rx_len
    MOV R0,[A0]
    MOV R1,#12
    LT R0,R1
    JZ R0,link_begin_caps_len_ok
    JMP link_begin_wait_caps
link_begin_caps_len_ok:
    LEA A0,link_rx_payload
    MOV R0,[A0]
    JZ R0,link_begin_wait_caps
    MOV R1,[A0+2]
    JZ R1,link_begin_wait_caps
    LEA A1,link_term_cols
    MOV [A1],R0
    LEA A1,link_term_rows
    MOV [A1],R1
    ; CAPABILITIES is control-plane data, never console input.
    LEA A1,link_rx_len
    MOV R2,#0
    MOV [A1],R2
    LEA A1,link_rx_pos
    MOV [A1],R2
    ; R2 is still zero after resetting the capability state.
    JMP link_begin_done
link_begin_fail:
    JMP os_link_io_resume
link_begin_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; LINK DATA v0.1 receiver + Shell LOAD binding v0.1 RC1
; ---------------------------------------------------------------------------
; DATA remains opaque at endpoint 0x04. The binding exists only while a LINK
; LOAD command is waiting: exactly one accepted incoming object is staged into
; the candidate module area, CRC-32/ISO-HDLC is verified by DATA, then the
; legacy LOAD SUM16/module checks decide application acceptance. Registration
; remains atomic and occurs only after DATA COMPLETE + all module checks pass.

link_crc32_init:
    LEA A0,link_data_crc_lo
    MOV R0,#0xFFFF
    MOV [A0],R0
    LEA A0,link_data_crc_hi
    MOV [A0],R0
    RET A2

link_crc32_update_byte:
    ; CRC32/ISO-HDLC reflected byte-table update. Input R0 low byte.
    ; Mechanically generated 256-entry table removes the former 8-bit loop
    ; and keeps DATA throughput practical on both hardware and emulator.
    ; Preserve A0/A1 for the surrounding CHUNK copy loop.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    ADD A3,#-4
    MOV [A3],A1
    ; idx = (crc_lo XOR byte) & 0xFF
    LEA A0,link_data_crc_lo
    MOV R2,[A0]
    MOV R1,R0
    MOV R0,R2
    CALL A2,prim_xor
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    LEA A0,link_crc_index
    MOV [A0],R0
    ; shifted CRC = old CRC >> 8
    LEA A0,link_data_crc_lo
    MOV R0,[A0]
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    LEA A1,link_data_crc_hi
    MOV R1,[A1]
    MOV R2,R1
    MOV R3,#0x00FF
    NAND R2,R3
    NAND R2,R2
    ADD R2,R2
    ADD R2,R2
    ADD R2,R2
    ADD R2,R2
    ADD R2,R2
    ADD R2,R2
    ADD R2,R2
    ADD R2,R2
    ADD R0,R2
    LEA A0,link_crc_shift_lo
    MOV [A0],R0
    MOV R0,R1
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    LEA A0,link_crc_shift_hi
    MOV [A0],R0
    ; table address = crc32_table + idx*4
    LEA A0,link_crc_index
    MOV R0,[A0]
    ADD R0,R0
    ADD R0,R0
    LEA A1,crc32_table
    ADD A1,R0
    ; low = shifted_low XOR table_low
    LEA A0,link_crc_shift_lo
    MOV R0,[A0]
    MOV R1,[A1]
    CALL A2,prim_xor
    LEA A0,link_data_crc_lo
    MOV [A0],R0
    ; high = shifted_high XOR table_high
    LEA A0,link_crc_shift_hi
    MOV R0,[A0]
    MOV R1,[A1+2]
    CALL A2,prim_xor
    LEA A0,link_data_crc_hi
    MOV [A0],R0
    MOV A1,[A3]
    ADD A3,#4
    MOV A0,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

link_data_send_status:
    ; Inputs: R0=TRANSFER_ID, R1=CODE, R2=NEXT_LO, R3=NEXT_HI.
    ; Preserve STATUS payload format: ID U16, CODE U8, NEXT_OFFSET U32 LE.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,link_status_id
    MOV [A0],R0
    LEA A0,link_status_code
    MOV [A0],R1
    LEA A0,link_status_next
    MOV [A0],R2
    MOV [A0+2],R3
    LEA A0,link_tx_small
    LEA A1,link_status_id
    MOV R0,[A1]
    MOV [A0],R0
    LEA A1,link_status_next
    MOV R0,[A1]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    LEA A1,link_status_code
    MOV R1,[A1]
    ADD R0,R1
    MOV [A0+2],R0
    ; NEXT bytes 8..23, combine low and high words.
    LEA A1,link_status_next
    MOV R0,[A1]
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,[A1+2]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R0,R1
    MOV [A0+4],R0
    ; NEXT byte 24..31, padded word store; TX frame length is seven bytes.
    LEA A1,link_status_next
    MOV R0,[A1+2]
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV [A0+6],R0
    MOV R0,#LINK_EP_DATA
    MOV R1,#DATA_STATUS
    MOV R2,#7
    CALL A2,link_send_frame
    MOV A2,[A3]
    ADD A3,#4
    RET A2

link_data_reset:
    LEA A0,link_data_active
    SUB R0,R0
    MOV [A0],R0
    LEA A0,link_data_transfer_id
    MOV [A0],R0
    LEA A0,link_data_next
    MOV [A0],R0
    MOV [A0+2],R0
    LEA A0,link_data_resume_sent
    MOV [A0],R0
    RET A2

link_load_receive_data:
    ; Called only when LINK owns UART and LOAD has already validated destination
    ; capacity. Returns R0=0 COMPLETE, 1 DATA/application transfer failure,
    ; 2 LINK session/transport failure. Never switches to raw UART.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,link_data_reset
    LEA A0,load_sum
    SUB R0,R0
    MOV [A0],R0
link_load_data_wait:
    CALL A2,link_receive_frame
    JZ R2,link_load_data_dispatch
    JMP os_link_io_resume
link_load_data_dispatch:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    MOV R1,R0
    ADD R1,#-LINK_EP_DATA
    JZ R1,link_load_data_endpoint
    JZ R0,link_load_data_system
    ; Other endpoint traffic may be interleaved and is ignored while LOAD owns
    ; the local DATA consumer.
    JMP link_load_data_wait

link_load_data_system:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R0,#-LINK_SYS_CLOSE
    JZ R0,link_load_data_close
    JMP link_load_data_wait
link_load_data_close:
    LEA A0,link_rx_len
    MOV R0,[A0]
    JZ R0,link_load_data_close_valid
    JMP link_load_data_wait
link_load_data_close_valid:
    CALL A2,link_send_close_ack
    JMP os_session_resume

link_load_data_endpoint:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    MOV R1,R0
    ADD R1,#-DATA_BEGIN
    JZ R1,link_load_data_begin
    MOV R1,R0
    ADD R1,#-DATA_CHUNK
    JZ R1,link_load_data_chunk
    MOV R1,R0
    ADD R1,#-DATA_COMMIT
    JZ R1,link_load_data_commit
    ADD R0,#-DATA_ABORT
    JZ R0,link_load_data_abort
    JMP link_load_data_wait

link_load_data_begin:
    LEA A0,link_rx_len
    MOV R0,[A0]
    ADD R0,#-6
    JZ R0,link_load_data_begin_len
    JMP link_load_data_wait
link_load_data_begin_len:
    LEA A0,link_rx_payload
    MOV R0,[A0]                 ; TRANSFER_ID U16 LE
    JZ R0,link_load_data_wait   ; ID=0: invalid, no STATUS required
    LEA A1,link_data_incoming_id
    MOV [A1],R0
    LEA A1,link_data_active
    MOV R1,[A1]
    JZ R1,link_load_data_begin_capacity
    LEA A1,link_data_transfer_id
    MOV R1,[A1]
    SUB R1,R0
    JZ R1,link_load_data_begin_busy
    MOV R1,#DATA_ST_REJECTED
    MOV R2,#0
    MOV R3,#0
    CALL A2,link_data_send_status
    JMP link_load_data_wait
link_load_data_begin_busy:
    MOV R1,#DATA_ST_BUSY
    MOV R2,#0
    MOV R3,#0
    CALL A2,link_data_send_status
    JMP link_load_data_wait
link_load_data_begin_capacity:
    ; Compare complete U32 declared object length against LOAD U32 size.
    LEA A0,link_rx_payload
    MOV R1,[A0+4]
    LEA A1,load_size
    MOV R2,[A1+2]
    SUB R1,R2
    JZ R1,link_load_data_begin_low
    JMP link_load_data_begin_reject
link_load_data_begin_low:
    MOV R1,[A0+2]
    MOV R2,[A1]
    SUB R1,R2
    JZ R1,link_load_data_begin_accept
link_load_data_begin_reject:
    LEA A1,link_data_incoming_id
    MOV R0,[A1]
    MOV R1,#DATA_ST_REJECTED
    MOV R2,#0
    MOV R3,#0
    CALL A2,link_data_send_status
    JMP link_load_data_wait
link_load_data_begin_accept:
    LEA A1,link_data_incoming_id
    MOV R0,[A1]
    LEA A1,link_data_transfer_id
    MOV [A1],R0
    LEA A1,link_data_active
    MOV R1,#1
    MOV [A1],R1
    LEA A1,link_data_next
    MOV R1,#0
    MOV [A1],R1
    MOV [A1+2],R1
    LEA A1,link_data_resume_sent
    MOV [A1],R1
    CALL A2,link_crc32_init
    LEA A1,link_data_transfer_id
    MOV R0,[A1]
    MOV R1,#DATA_ST_READY
    MOV R2,#0
    MOV R3,#0
    CALL A2,link_data_send_status
    JMP link_load_data_wait

link_load_data_chunk:
    LEA A0,link_rx_len
    MOV R0,[A0]
    MOV R1,#7
    LT R0,R1
    JZ R0,link_load_data_chunk_len_ok
    JMP link_load_data_wait
link_load_data_chunk_len_ok:
    LEA A0,link_rx_payload
    MOV R0,[A0]                 ; incoming ID
    JZ R0,link_load_data_wait
    LEA A1,link_data_incoming_id
    MOV [A1],R0
    LEA A1,link_data_active
    MOV R1,[A1]
    JZ R1,link_load_data_chunk_unknown
    LEA A1,link_data_transfer_id
    MOV R1,[A1]
    SUB R1,R0
    JZ R1,link_load_data_chunk_id_ok
link_load_data_chunk_unknown:
    LEA A1,link_data_incoming_id
    MOV R0,[A1]
    MOV R1,#DATA_ST_UNKNOWN
    MOV R2,#0
    MOV R3,#0
    CALL A2,link_data_send_status
    JMP link_load_data_wait
link_load_data_chunk_id_ok:
    ; Full U32 offset equality, including crossing the 64 KiB boundary.
    LEA A0,link_rx_payload
    MOV R1,[A0+4]
    LEA A1,link_data_next
    MOV R2,[A1+2]
    SUB R1,R2
    JZ R1,link_load_data_chunk_offset_low
    JMP link_load_data_chunk_resume
link_load_data_chunk_offset_low:
    MOV R1,[A0+2]
    MOV R2,[A1]
    SUB R1,R2
    JZ R1,link_load_data_chunk_bounds
link_load_data_chunk_resume:
    ; Suppress repeated identical CHUNK RESUME until NEXT_OFFSET changes.
    LEA A1,link_data_resume_sent
    MOV R1,[A1]
    JZ R1,link_load_data_chunk_resume_send
    JMP link_load_data_wait
link_load_data_chunk_resume_send:
    MOV R1,#1
    MOV [A1],R1
    LEA A1,link_data_transfer_id
    MOV R0,[A1]
    MOV R1,#DATA_ST_RESUME
    LEA A1,link_data_next
    MOV R2,[A1]
    MOV R3,[A1+2]
    CALL A2,link_data_send_status
    JMP link_load_data_wait
link_load_data_chunk_bounds:
    LEA A0,link_rx_len
    MOV R3,[A0]
    ADD R3,#-6                ; bytes: 1..249
    LEA A0,link_data_next
    MOV R0,[A0]
    MOV R1,R0
    ADD R0,R3
    LEA A1,link_chunk_end
    MOV [A1],R0
    LT R0,R1                  ; carry from low word
    MOV R1,[A0+2]
    ADD R1,R0
    MOV [A1+2],R1
    ; Check U32 wraparound explicitly and enforce end <= load_size.
    LEA A0,link_chunk_end
    MOV A0,[A0]
    LEA A1,link_data_next
    MOV A1,[A1]
    CALL A2,addr_lt
    JZ R0,link_load_chunk_not_wrap
    JMP link_load_data_chunk_overrun
link_load_chunk_not_wrap:
    LEA A0,load_size
    MOV A0,[A0]
    LEA A1,link_chunk_end
    MOV A1,[A1]
    CALL A2,addr_lt          ; size < end: reject
    JZ R0,link_load_data_chunk_copy
link_load_data_chunk_overrun:
    LEA A1,link_data_transfer_id
    MOV R0,[A1]
    MOV R1,#DATA_ST_FAILED
    MOV R2,#0
    MOV R3,#0
    CALL A2,link_data_send_status
    CALL A2,link_data_reset
    MOV R0,#1
    JMP link_load_data_return
link_load_data_chunk_copy:
    LEA A0,link_rx_len
    MOV R3,[A0]
    ADD R3,#-6
    LEA A0,link_chunk_len
    MOV [A0],R3
    ; Compute destination = load_base_addr + full U32 NEXT_OFFSET.
    LEA A0,load_base_addr
    MOV A0,[A0]
    LEA A1,link_data_next
    MOV R0,[A1]
    MOV R1,[A1+2]
    CALL A2,addr_add_u32
    MOV A1,A0
    LEA A0,link_rx_payload
    ADD A0,#6
link_load_data_copy_loop:
    LEA A2,link_chunk_len
    MOV R3,[A2]
    JZ R3,link_load_data_copy_done
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    ; destination byte RMW
    MOV R1,[A1]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    ADD R1,R0
    MOV [A1],R1
    ; legacy SUM16 remains an application-level check after DATA COMPLETE
    LEA A2,load_sum
    MOV R1,[A2]
    ADD R1,R0
    MOV [A2],R1
    CALL A2,link_crc32_update_byte
    ADD A0,#1
    ADD A1,#1
    LEA A2,link_chunk_len
    MOV R3,[A2]
    ADD R3,#-1
    MOV [A2],R3
    JMP link_load_data_copy_loop
link_load_data_copy_done:
    LEA A0,link_chunk_end
    MOV A0,[A0]
    LEA A1,link_data_next
    MOV [A1],A0
    LEA A1,link_data_resume_sent
    SUB R0,R0
    MOV [A1],R0
    JMP link_load_data_wait

link_load_data_commit:
    LEA A0,link_rx_len
    MOV R0,[A0]
    ADD R0,#-6
    JZ R0,link_load_data_commit_len
    JMP link_load_data_wait
link_load_data_commit_len:
    LEA A0,link_rx_payload
    MOV R0,[A0]
    JZ R0,link_load_data_wait
    LEA A1,link_data_incoming_id
    MOV [A1],R0
    LEA A1,link_data_active
    MOV R1,[A1]
    JZ R1,link_load_data_commit_unknown
    LEA A1,link_data_transfer_id
    MOV R1,[A1]
    SUB R1,R0
    JZ R1,link_load_data_commit_id_ok
link_load_data_commit_unknown:
    LEA A1,link_data_incoming_id
    MOV R0,[A1]
    MOV R1,#DATA_ST_UNKNOWN
    MOV R2,#0
    MOV R3,#0
    CALL A2,link_data_send_status
    JMP link_load_data_wait
link_load_data_commit_id_ok:
    LEA A1,link_data_next
    MOV R2,[A1]
    LEA A0,load_size
    MOV R1,[A0]
    SUB R1,R2
    JZ R1,link_load_data_commit_check_hi
    JMP link_load_data_commit_resume
link_load_data_commit_check_hi:
    MOV R2,[A1+2]
    MOV R1,[A0+2]
    SUB R1,R2
    JZ R1,link_load_data_commit_crc
link_load_data_commit_resume:
    ; COMMIT RESUME mandatory even after a CHUNK RESUME.
    LEA A1,link_data_transfer_id
    MOV R0,[A1]
    MOV R1,#DATA_ST_RESUME
    LEA A1,link_data_next
    MOV R2,[A1]
    MOV R3,[A1+2]
    CALL A2,link_data_send_status
    JMP link_load_data_wait
link_load_data_commit_crc:
    ; Final CRC = running state XOR 0xFFFFFFFF (bitwise NOT each half).
    LEA A1,link_data_crc_lo
    MOV R0,[A1]
    NAND R0,R0
    LEA A1,link_crc_actual_lo
    MOV [A1],R0
    LEA A1,link_data_crc_hi
    MOV R0,[A1]
    NAND R0,R0
    LEA A1,link_crc_actual_hi
    MOV [A1],R0
    LEA A0,link_rx_payload
    MOV R0,[A0+2]
    LEA A1,link_crc_actual_lo
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,link_load_data_commit_crc_hi
    JMP link_load_data_crc_bad
link_load_data_commit_crc_hi:
    LEA A0,link_rx_payload
    MOV R0,[A0+4]
    LEA A1,link_crc_actual_hi
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,link_load_data_complete
link_load_data_crc_bad:
    LEA A1,link_data_transfer_id
    MOV R0,[A1]
    MOV R1,#DATA_ST_CRC
    LEA A1,load_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    CALL A2,link_data_send_status
    CALL A2,link_data_reset
    MOV R0,#1
    JMP link_load_data_return
link_load_data_complete:
    LEA A1,link_data_transfer_id
    MOV R0,[A1]
    MOV R1,#DATA_ST_COMPLETE
    LEA A1,load_size
    MOV R2,[A1]
    MOV R3,[A1+2]
    CALL A2,link_data_send_status
    CALL A2,link_data_reset
    SUB R0,R0
    JMP link_load_data_return

link_load_data_abort:
    LEA A0,link_rx_len
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,link_load_data_abort_len
    JMP link_load_data_wait
link_load_data_abort_len:
    LEA A0,link_rx_payload
    MOV R0,[A0]
    JZ R0,link_load_data_wait
    LEA A1,link_data_active
    MOV R1,[A1]
    JZ R1,link_load_data_wait
    LEA A1,link_data_transfer_id
    MOV R1,[A1]
    SUB R1,R0
    JZ R1,link_load_data_abort_match
    JMP link_load_data_wait
link_load_data_abort_match:
    CALL A2,link_data_reset
    MOV R0,#1
link_load_data_return:
    ; Consumed DATA/COMMIT, ABORT and error payloads must not survive as text.
    ; Preserve R0, which is the LOAD result.
    MOV R1,#0
    LEA A0,link_rx_len
    MOV [A0],R1
    LEA A0,link_rx_pos
    MOV [A0],R1
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Raw byte-stream services. Unlike CONSOLE, these routines never translate,
; terminate or otherwise interpret byte values. Base ABI addresses stay fixed.
; The selected transport context supplies the current STREAM binding; LINK v1
; has no raw STREAM profile, so SEND/RECV return R2=4 while LINK owns that
; context rather than corrupt framing.
;
; SEND: A0 -> source bytes, R0=count. Returns R0=bytes sent, R2=0.
; RECV: A0 -> destination bytes, R0=count. Blocks for exactly count bytes
;       unless RX integrity is lost. Returns R0=bytes stored, R2=0 or 4.

stream_send:
    LEA A1,console_backend_link
    MOV R2,[A1]
    JZ R2,stream_send_uart
    SUB R0,R0
    MOV R2,#4                   ; STREAM unavailable while LINK owns UART
    RET A2
stream_send_uart:
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R0                 ; original byte count
    MOV R3,R0                   ; remaining
stream_send_loop:
    JZ R3,stream_send_done
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    CALL A2,uart_putc_raw
    ADD A0,#1
    ADD R3,#-1
    JMP stream_send_loop
stream_send_done:
    MOV R0,[A3]
    MOV R2,#0
    ADD A3,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

stream_recv:
    LEA A1,console_backend_link
    MOV R2,[A1]
    JZ R2,stream_recv_uart
    SUB R0,R0
    MOV R2,#4                   ; do not consume LINK framing as raw STREAM
    RET A2
stream_recv_uart:
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R0                 ; original byte count
    MOV R3,R0                   ; remaining
    ; A raw receive starts a new input interpretation boundary. Discard any
    ; pending CONSOLE CRLF-collapse state so STREAM and CONSOLE cannot leak
    ; canonicalization state into one another.
    LEA A1,console_skip_lf
    MOV R1,#0
    MOV [A1],R1
stream_recv_loop:
    JZ R3,stream_recv_success
    CALL A2,uart_getc_raw
    JZ R2,stream_recv_store
    JMP stream_recv_done
stream_recv_store:
    ; RMW one byte because the ISA memory store is 16-bit. Preserve A0+1.
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    ADD R1,R0
    MOV [A0],R1
    ADD A0,#1
    ADD R3,#-1
    JMP stream_recv_loop
stream_recv_success:
    MOV R2,#0
stream_recv_done:
    MOV R0,[A3]
    SUB R0,R3                    ; transferred = requested - remaining
    ADD A3,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

console_source_getc:
    ; Internal source byte. A one-byte pushback keeps a non-ANSI byte that was
    ; tentatively consumed after ESC. R2=0 success or backend error status.
    ; Preserve A0,R1 and the caller link across the UART helper call.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    ADD A3,#-2
    MOV [A3],R1
    LEA A0,console_pending_valid
    MOV R1,[A0]
    JZ R1,console_source_uart
    MOV R1,#0
    MOV [A0],R1
    LEA A0,console_pending_byte
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R2,#0
    JMP console_source_done
console_source_uart:
    CALL A2,uart_getc_raw
console_source_done:
    MOV R1,[A3]
    ADD A3,#2
    MOV A0,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

console_getc_canonical_byte:
    ; Canonical byte source. CR, LF and CRLF normalize to one LF. Unlike
    ; console_getkey this routine does not interpret ESC sequences.
    ; R2=0 success, R2=4 backend RX overrun. Preserve A0,R1,R3.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    ADD A3,#-2
    MOV [A3],R1
    ADD A3,#-2
    MOV [A3],R3
console_canon_again:
    CALL A2,console_source_getc
    JZ R2,console_canon_have_byte
    JMP console_canon_done
console_canon_have_byte:
    LEA A0,console_skip_lf
    MOV R1,[A0]
    JZ R1,console_canon_check_cr
    MOV R1,#0
    MOV [A0],R1
    MOV R1,R0
    MOV R3,#0x000A
    SUB R1,R3
    JZ R1,console_canon_again
console_canon_check_cr:
    MOV R1,R0
    MOV R3,#0x000D
    SUB R1,R3
    JZ R1,console_canon_cr
    JMP console_canon_done
console_canon_cr:
    LEA A0,console_skip_lf
    MOV R1,#1
    MOV [A0],R1
    MOV R0,#0x000A
console_canon_done:
    MOV R3,[A3]
    ADD A3,#2
    MOV R1,[A3]
    ADD A3,#2
    MOV A0,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

console_getc_raw_timeout:
    ; Wait for one physical continuation byte for at most ~131 ms.
    ; R2=0 byte, R2=1 timeout, R2=4 RX overrun. Preserve A0,A1,R3.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-2
    MOV [A3],R3
    CALL A2,timer_hi16
    ADD A3,#-2
    MOV [A3],R0
console_timeout_loop:
    CALL A2,uart_try_getc_raw
    JZ R1,console_timeout_got
    MOV R3,R1
    ADD R3,#-1
    JZ R3,console_timeout_no_byte
    SUB R0,R0
    MOV R2,#4
    JMP console_timeout_done
console_timeout_no_byte:
    CALL A2,timer_hi16
    MOV R1,[A3]
    SUB R0,R1
    MOV R1,R0
    MOV R3,#ANSI_TIMEOUT_HI_TICKS
    LT R1,R3
    JZ R1,console_timeout_expired
    JMP console_timeout_loop
console_timeout_expired:
    SUB R0,R0
    MOV R2,#1
    JMP console_timeout_done
console_timeout_got:
    MOV R2,#0
console_timeout_done:
    ADD A3,#2
    MOV R3,[A3]
    ADD A3,#2
    MOV A1,[A3]
    ADD A3,#4
    MOV A0,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

console_pushback_raw:
    ; Save one already-consumed non-ANSI byte for the next canonical read.
    ; Input R0 low byte. Preserve A0,R1.
    ADD A3,#-4
    MOV [A3],A0
    ADD A3,#-2
    MOV [A3],R1
    LEA A0,console_pending_byte
    MOV R1,R0
    MOV [A0],R1
    LEA A0,console_pending_valid
    MOV R1,#1
    MOV [A0],R1
    MOV R1,[A3]
    ADD A3,#2
    MOV A0,[A3]
    ADD A3,#4
    RET A2

console_getkey:
    ; Decoded terminal key service (Base ABI 0.7; gateway unchanged).
    ; Ordinary canonical bytes are returned as 0x0000..0x00FF.
    ; Special events: 0x0101 UP, 0102 DOWN, 0103 RIGHT, 0104 LEFT,
    ; 0105 DELETE, 0106 HOME, 0107 END, 01FF unknown/ignored ANSI control.
    ; A lone ESC times out and is returned as byte 0x001B for compatibility.
    ; R2=0 success, R2=4 backend RX overrun. Preserve A0,A1,R1,R3.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-2
    MOV [A3],R1
    ADD A3,#-2
    MOV [A3],R3
    LEA A0,console_backend_link
    MOV R1,[A0]
    JZ R1,console_key_uart_start
    CALL A2,link_console_getkey
    JMP console_key_done
console_key_uart_start:
    CALL A2,console_getc_canonical_byte
    JZ R2,console_key_first_ok
    JMP console_key_done
console_key_first_ok:
    MOV R1,R0
    MOV R3,#0x001B
    SUB R1,R3
    JZ R1,console_key_escape
    JMP console_key_done
console_key_escape:
    CALL A2,console_getc_raw_timeout
    MOV R1,R2
    ADD R1,#-1
    JZ R1,console_key_lone_escape
    JZ R2,console_key_second_ok
    JMP console_key_done
console_key_lone_escape:
    MOV R0,#0x001B
    MOV R2,#0
    JMP console_key_done
console_key_second_ok:
    MOV R1,R0
    MOV R3,#0x005B              ; '[' = CSI
    SUB R1,R3
    JZ R1,console_key_csi_start
    MOV R1,R0
    MOV R3,#0x004F              ; 'O' = SS3
    SUB R1,R3
    JZ R1,console_key_ss3
    ; Not a terminal sequence: preserve the byte after ESC for next call.
    CALL A2,console_pushback_raw
    MOV R0,#0x001B
    MOV R2,#0
    JMP console_key_done

console_key_ss3:
    CALL A2,console_getc_raw_timeout
    JZ R2,console_key_ss3_classify
    MOV R1,R2
    ADD R1,#-1
    JZ R1,console_key_unknown
    JMP console_key_done
console_key_ss3_classify:
    MOV R1,R0
    MOV R3,#0x0041
    SUB R1,R3
    JZ R1,console_key_up
    MOV R1,R0
    MOV R3,#0x0042
    SUB R1,R3
    JZ R1,console_key_down
    MOV R1,R0
    MOV R3,#0x0043
    SUB R1,R3
    JZ R1,console_key_right
    MOV R1,R0
    MOV R3,#0x0044
    SUB R1,R3
    JZ R1,console_key_left
    MOV R1,R0
    MOV R3,#0x0048
    SUB R1,R3
    JZ R1,console_key_home
    MOV R1,R0
    MOV R3,#0x0046
    SUB R1,R3
    JZ R1,console_key_end
    JMP console_key_unknown

console_key_csi_start:
    LEA A0,console_csi_first
    MOV R1,#0
    MOV [A0],R1
    MOV R3,#0
console_key_csi_loop:
    ; Bound malformed CSI sequences to 16 continuation bytes.
    MOV R1,R3
    MOV R0,#16
    LT R1,R0
    JZ R1,console_key_unknown
    ADD R3,#1
    CALL A2,console_getc_raw_timeout
    JZ R2,console_key_csi_byte
    MOV R1,R2
    ADD R1,#-1
    JZ R1,console_key_unknown
    JMP console_key_done
console_key_csi_byte:
    ; Capture the first decimal parameter digit; enough for 1~/3~/4~/7~/8~.
    LEA A0,console_csi_first
    MOV R1,[A0]
    JZ R1,console_key_csi_maybe_digit
    JMP console_key_csi_check_final
console_key_csi_maybe_digit:
    MOV R1,R0
    MOV R2,#0x000A
    ADD R1,#-0x0030
    LT R1,R2
    JZ R1,console_key_csi_check_final
    MOV [A0],R0
console_key_csi_check_final:
    ; ANSI final byte range is 0x40..0x7E. Parameter/intermediate bytes continue.
    MOV R1,R0
    MOV R2,#0x0040
    LT R1,R2
    JZ R1,console_key_csi_ge40
    JMP console_key_csi_loop
console_key_csi_ge40:
    MOV R1,R0
    MOV R2,#0x007F
    LT R1,R2
    JZ R1,console_key_csi_loop
    ; Final byte classification. Modifiers are intentionally ignored.
    MOV R1,R0
    MOV R2,#0x0041
    SUB R1,R2
    JZ R1,console_key_up
    MOV R1,R0
    MOV R2,#0x0042
    SUB R1,R2
    JZ R1,console_key_down
    MOV R1,R0
    MOV R2,#0x0043
    SUB R1,R2
    JZ R1,console_key_right
    MOV R1,R0
    MOV R2,#0x0044
    SUB R1,R2
    JZ R1,console_key_left
    MOV R1,R0
    MOV R2,#0x0048
    SUB R1,R2
    JZ R1,console_key_home
    MOV R1,R0
    MOV R2,#0x0046
    SUB R1,R2
    JZ R1,console_key_end
    MOV R1,R0
    MOV R2,#0x007E
    SUB R1,R2
    JZ R1,console_key_csi_tilde
    JMP console_key_unknown
console_key_csi_tilde:
    LEA A0,console_csi_first
    MOV R1,[A0]
    MOV R0,R1
    ADD R1,#-0x0033
    JZ R1,console_key_delete
    MOV R1,R0
    ADD R1,#-0x0031
    JZ R1,console_key_home
    MOV R1,R0
    ADD R1,#-0x0037
    JZ R1,console_key_home
    MOV R1,R0
    ADD R1,#-0x0034
    JZ R1,console_key_end
    MOV R1,R0
    ADD R1,#-0x0038
    JZ R1,console_key_end
    JMP console_key_unknown
console_key_up:
    MOV R0,#0x0101
    MOV R2,#0
    JMP console_key_done
console_key_down:
    MOV R0,#0x0102
    MOV R2,#0
    JMP console_key_done
console_key_right:
    MOV R0,#0x0103
    MOV R2,#0
    JMP console_key_done
console_key_left:
    MOV R0,#0x0104
    MOV R2,#0
    JMP console_key_done
console_key_delete:
    MOV R0,#0x0105
    MOV R2,#0
    JMP console_key_done
console_key_home:
    MOV R0,#0x0106
    MOV R2,#0
    JMP console_key_done
console_key_end:
    MOV R0,#0x0107
    MOV R2,#0
    JMP console_key_done
console_key_unknown:
    MOV R0,#0x01FF
    MOV R2,#0
console_key_done:
    MOV R3,[A3]
    ADD A3,#2
    MOV R1,[A3]
    ADD A3,#2
    MOV A1,[A3]
    ADD A3,#4
    MOV A0,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

console_getc:
    ; Backward-compatible text GETC. Decoded special terminal events are
    ; swallowed, while ordinary bytes (including lone ESC) keep ABI 0.5 form.
    ADD A3,#-4
    MOV [A3],A2
console_getc_again:
    CALL A2,console_getkey
    JZ R2,console_getc_classify
    JMP console_getc_done
console_getc_classify:
    MOV R1,R0
    MOV R3,#0x0100
    LT R1,R3
    JZ R1,console_getc_again
console_getc_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

utf8_scalar_len_at:
    ; A0 -> start of a canonical UTF-8 scalar. Return byte length 1..4.
    ; Invalid lead bytes fall back to one byte so UART recovery remains bounded.
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    MOV R1,R0
    MOV R2,#0x0080
    LT R1,R2
    JZ R1,utf8_len_non_ascii
    MOV R0,#1
    RET A2
utf8_len_non_ascii:
    MOV R1,R0
    MOV R2,#0x00C2
    LT R1,R2
    JZ R1,utf8_len_try2
    MOV R0,#1
    RET A2
utf8_len_try2:
    MOV R1,R0
    MOV R2,#0x00E0
    LT R1,R2
    JZ R1,utf8_len_try3
    MOV R0,#2
    RET A2
utf8_len_try3:
    MOV R1,R0
    MOV R2,#0x00F0
    LT R1,R2
    JZ R1,utf8_len_try4
    MOV R0,#3
    RET A2
utf8_len_try4:
    MOV R1,R0
    MOV R2,#0x00F5
    LT R1,R2
    JZ R1,utf8_len_bad
    MOV R0,#4
    RET A2
utf8_len_bad:
    MOV R0,#1
    RET A2

utf8_prev_index:
    ; A0=buffer, R0=current byte cursor. Return previous scalar start byte index.
    MOV R3,R0
    JZ R3,utf8_prev_done
    ADD R3,#-1
utf8_prev_loop:
    MOV A1,A0
    ADD A1,R3
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,#0x0080
    MOV R0,R1
    LT R0,R2
    JZ R0,utf8_prev_ge80
    JMP utf8_prev_done
utf8_prev_ge80:
    MOV R2,#0x00C0
    MOV R0,R1
    LT R0,R2
    JZ R0,utf8_prev_done
    JZ R3,utf8_prev_done
    ADD R3,#-1
    JMP utf8_prev_loop
utf8_prev_done:
    MOV R0,R3
    RET A2

utf8_count_range:
    ; A0=buffer, R0=start byte index, R1=end byte index. Return scalar count R0.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    LEA A1,readline_range_pos
    MOV [A1],R0
    LEA A1,readline_range_end
    MOV [A1],R1
    LEA A1,readline_range_count
    SUB R0,R0
    MOV [A1],R0
utf8_count_loop:
    LEA A1,readline_range_pos
    MOV R0,[A1]
    LEA A1,readline_range_end
    MOV R1,[A1]
    MOV R2,R0
    LT R2,R1
    JZ R2,utf8_count_done
    MOV A0,[A3]
    ADD A0,R0
    CALL A2,utf8_scalar_len_at
    LEA A1,readline_range_pos
    MOV R1,[A1]
    ADD R1,R0
    MOV [A1],R1
    LEA A1,readline_range_count
    MOV R1,[A1]
    ADD R1,#1
    MOV [A1],R1
    JMP utf8_count_loop
utf8_count_done:
    LEA A1,readline_range_count
    MOV R0,[A1]
    MOV A0,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

console_emit_range:
    ; A0=buffer, R0=start byte, R1=end byte. Emits canonical bytes in order.
    ADD A3,#-4
    MOV [A3],A2
    ADD A0,R0
    MOV R3,R0
    MOV R2,R1
console_emit_range_loop:
    MOV R1,R3
    LT R1,R2
    JZ R1,console_emit_range_done
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    CALL A2,console_putc
    ADD A0,#1
    ADD R3,#1
    JMP console_emit_range_loop
console_emit_range_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

readline_collect_scalar:
    ; R0=first ordinary input byte. Stores one complete scalar in
    ; readline_scalar_buf. Return R0=byte length, R2=0 or 2 I/O.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,readline_scalar_buf
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    MOV R3,#0x00FF
    NAND R2,R3
    NAND R2,R2
    ADD R1,R2
    MOV [A0],R1
    LEA A0,readline_scalar_first
    MOV [A0],R2
    ; expected length from lead byte
    MOV R1,R2
    MOV R3,#0x0080
    LT R1,R3
    JZ R1,readline_collect_non_ascii
    MOV R0,#1
    JMP readline_collect_set_expected
readline_collect_non_ascii:
    MOV R1,R2
    MOV R3,#0x00C2
    LT R1,R3
    JZ R1,readline_collect_try2
    MOV R0,#1
    JMP readline_collect_set_expected
readline_collect_try2:
    MOV R1,R2
    MOV R3,#0x00E0
    LT R1,R3
    JZ R1,readline_collect_try3
    MOV R0,#2
    JMP readline_collect_set_expected
readline_collect_try3:
    MOV R1,R2
    MOV R3,#0x00F0
    LT R1,R3
    JZ R1,readline_collect_try4
    MOV R0,#3
    JMP readline_collect_set_expected
readline_collect_try4:
    MOV R1,R2
    MOV R3,#0x00F5
    LT R1,R3
    JZ R1,readline_collect_bad_lead
    MOV R0,#4
    JMP readline_collect_set_expected
readline_collect_bad_lead:
    MOV R0,#1
readline_collect_set_expected:
    LEA A0,readline_scalar_expected
    MOV [A0],R0
    LEA A0,readline_scalar_count
    MOV R1,#1
    MOV [A0],R1
readline_collect_loop:
    LEA A0,readline_scalar_count
    MOV R1,[A0]
    LEA A0,readline_scalar_expected
    MOV R2,[A0]
    SUB R2,R1
    JZ R2,readline_collect_ok
    CALL A2,console_getkey
    JZ R2,readline_collect_have
    MOV R2,#2
    SUB R0,R0
    JMP readline_collect_return
readline_collect_have:
    ; A decoded special event or non-continuation is deferred to the main loop.
    MOV R1,R0
    MOV R3,#0x0100
    LT R1,R3
    JZ R1,readline_collect_defer
    MOV R1,R0
    MOV R3,#0x0080
    LT R1,R3
    JZ R1,readline_collect_cont_ge80
    JMP readline_collect_defer
readline_collect_cont_ge80:
    MOV R1,R0
    MOV R3,#0x00C0
    LT R1,R3
    JZ R1,readline_collect_defer
    ; Store continuation byte at scalar_count.
    LEA A0,readline_scalar_buf
    LEA A1,readline_scalar_count
    MOV R1,[A1]
    ADD A0,R1
    MOV R2,[A0]
    MOV R3,#0xFF00
    NAND R2,R3
    NAND R2,R2
    ADD R2,R0
    MOV [A0],R2
    LEA A0,readline_scalar_count
    MOV R1,[A0]
    ADD R1,#1
    MOV [A0],R1
    JMP readline_collect_loop
readline_collect_defer:
    LEA A0,readline_pending_event
    MOV [A0],R0
    LEA A0,readline_pending_valid
    MOV R1,#1
    MOV [A0],R1
    ; Replace an incomplete scalar with U+FFFD, preserving UTF-8 validity.
    LEA A0,readline_scalar_buf
    MOV R1,#0xBFEF
    MOV [A0],R1
    MOV R1,#0x00BD
    MOV [A0+2],R1
    MOV R0,#3
    MOV R2,#0
    JMP readline_collect_return
readline_collect_ok:
    LEA A0,readline_scalar_expected
    MOV R0,[A0]
    MOV R2,#0
readline_collect_return:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

console_readline:
    ; Base ABI 0.7 UTF-8-aware interactive line editor (gateway unchanged).
    ; Input: A0=buffer, R0=capacity INCLUDING final NUL.
    ; Output: R0=stored byte count; R2=0 OK, 1 truncated, 2 I/O.
    ; Cursor/length remain byte offsets for ABI compatibility, but every editing
    ; operation preserves scalar boundaries and one TERMINAL cell per scalar.
    ; Stack locals after saved A1:
    ;   +0 A2, +4 buffer ptr, +8 capacity, +10 length, +12 cursor,
    ;   +14 status, +16 current byte/event scratch.
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-18
    MOV [A3],A2
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV [A3+8],R0
    MOV R1,#0
    MOV [A3+10],R1
    MOV [A3+12],R1
    MOV [A3+14],R1
    MOV [A3+16],R1
    LEA A0,readline_pending_valid
    MOV [A0],R1
console_readline_loop:
    LEA A0,readline_pending_valid
    MOV R1,[A0]
    JZ R1,console_readline_getkey
    MOV R1,#0
    MOV [A0],R1
    LEA A0,readline_pending_event
    MOV R0,[A0]
    MOV R2,#0
    JMP console_readline_have
console_readline_getkey:
    CALL A2,console_getkey
    JZ R2,console_readline_have
    MOV R1,#2
    MOV [A3+14],R1
    JMP console_readline_finish
console_readline_have:
    MOV [A3+16],R0
    MOV R1,R0
    ADD R1,#-0x0104
    JZ R1,console_readline_left
    MOV R1,R0
    ADD R1,#-0x0103
    JZ R1,console_readline_right
    MOV R1,R0
    ADD R1,#-0x0105
    JZ R1,console_readline_delete
    MOV R1,R0
    ADD R1,#-0x0106
    JZ R1,console_readline_home
    MOV R1,R0
    ADD R1,#-0x0107
    JZ R1,console_readline_end
    MOV R1,R0
    MOV R3,#0x0100
    LT R1,R3
    JZ R1,console_readline_loop
    MOV R1,R0
    ADD R1,#-0x000A
    JZ R1,console_readline_lineend
    MOV R1,R0
    ADD R1,#-0x0008
    JZ R1,console_readline_backspace
    MOV R1,R0
    ADD R1,#-0x007F
    JZ R1,console_readline_backspace
    MOV R1,R0
    ADD R1,#-0x001B
    JZ R1,console_readline_loop
    ; Collect a complete UTF-8 scalar before mutating the line buffer.
    CALL A2,readline_collect_scalar
    JZ R2,console_readline_insert_scalar
    MOV R1,#2
    MOV [A3+14],R1
    JMP console_readline_finish

console_readline_left:
    MOV R0,[A3+12]
    JZ R0,console_readline_loop
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,utf8_prev_index
    MOV [A3+12],R0
    MOV R0,#0x0008
    CALL A2,console_putc
    JMP console_readline_loop

console_readline_right:
    MOV R1,[A3+12]
    MOV R3,[A3+10]
    MOV R2,R1
    LT R2,R3
    JZ R2,console_readline_loop
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,R1
    CALL A2,utf8_scalar_len_at
    LEA A1,readline_scalar_count
    MOV [A1],R0
    MOV R0,[A3+12]
    LEA A1,readline_scalar_count
    MOV R1,[A1]
    ADD R1,R0
    LEA A2,readline_range_end
    MOV [A2],R1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,readline_range_end
    MOV R1,[A1]
    CALL A2,console_emit_range
    LEA A1,readline_range_end
    MOV R1,[A1]
    MOV [A3+12],R1
    JMP console_readline_loop

console_readline_home:
    MOV R1,[A3+12]
    JZ R1,console_readline_loop
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    SUB R0,R0
    CALL A2,utf8_count_range
    MOV R3,R0
console_readline_home_loop:
    JZ R3,console_readline_home_done
    MOV R0,#0x0008
    CALL A2,console_putc
    ADD R3,#-1
    JMP console_readline_home_loop
console_readline_home_done:
    MOV R1,#0
    MOV [A3+12],R1
    JMP console_readline_loop

console_readline_end:
    MOV R0,[A3+12]
    MOV R1,[A3+10]
    MOV R2,R0
    LT R2,R1
    JZ R2,console_readline_loop
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,console_emit_range
    MOV R1,[A3+10]
    MOV [A3+12],R1
    JMP console_readline_loop

console_readline_insert_scalar:
    LEA A0,readline_scalar_len
    MOV [A0],R0
    ; capacity must leave one byte for NUL: new_length < capacity.
    MOV R1,[A3+10]
    ADD R1,R0
    LEA A0,readline_new_length
    MOV [A0],R1
    MOV R2,[A3+8]
    MOV R3,R1
    LT R3,R2
    JZ R3,console_readline_full
    ; Shift suffix right by scalar byte length, from end toward cursor.
    MOV R3,[A3+10]              ; src exclusive / old length
    LEA A0,readline_scalar_len
    MOV R2,[A0]
    MOV R1,R3
    ADD R1,R2                   ; dst exclusive
    LEA A0,readline_move_dst
    MOV [A0],R1
    LEA A0,readline_move_src
    MOV [A0],R3
console_readline_insert_shift:
    LEA A0,readline_move_src
    MOV R3,[A0]
    MOV R1,[A3+12]
    LT R1,R3
    JZ R1,console_readline_insert_store
    ADD R3,#-1
    MOV [A0],R3
    LEA A0,readline_move_dst
    MOV R2,[A0]
    ADD R2,#-1
    MOV [A0],R2
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,R3
    MOV R1,[A0]
    MOV R0,#0x00FF
    NAND R1,R0
    NAND R1,R1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,readline_move_dst
    MOV R2,[A1]
    ADD A0,R2
    MOV R2,[A0]
    MOV R0,#0xFF00
    NAND R2,R0
    NAND R2,R2
    ADD R2,R1
    MOV [A0],R2
    JMP console_readline_insert_shift
console_readline_insert_store:
    MOV R3,#0
console_readline_insert_store_loop:
    LEA A0,readline_scalar_len
    MOV R1,[A0]
    MOV R2,R3
    LT R2,R1
    JZ R2,console_readline_insert_advance
    LEA A0,readline_scalar_buf
    ADD A0,R3
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,[A3+12]
    ADD R2,R3
    ADD A0,R2
    MOV R2,[A0]
    MOV R0,#0xFF00
    NAND R2,R0
    NAND R2,R2
    ADD R2,R1
    MOV [A0],R2
    ADD R3,#1
    JMP console_readline_insert_store_loop
console_readline_insert_advance:
    LEA A0,readline_new_length
    MOV R1,[A0]
    MOV [A3+10],R1
    MOV R1,[A3+12]
    LEA A0,readline_scalar_len
    MOV R2,[A0]
    ADD R1,R2
    MOV [A3+12],R1
    ; Echo complete scalar atomically, redraw suffix, rewind by scalar count.
    LEA A0,readline_scalar_buf
    SUB R0,R0
    LEA A1,readline_scalar_len
    MOV R1,[A1]
    CALL A2,console_emit_range
    MOV R0,[A3+12]
    MOV R1,[A3+10]
    MOV R2,R0
    LT R2,R1
    JZ R2,console_readline_loop
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,console_emit_range
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A3+12]
    MOV R1,[A3+10]
    CALL A2,utf8_count_range
    MOV R3,R0
console_readline_insert_rewind:
    JZ R3,console_readline_loop
    MOV R0,#0x0008
    CALL A2,console_putc
    ADD R3,#-1
    JMP console_readline_insert_rewind

console_readline_full:
    MOV R1,#1
    MOV [A3+14],R1
    JMP console_readline_loop

console_readline_backspace:
    MOV R0,[A3+12]
    JZ R0,console_readline_loop
    LEA A0,readline_old_cursor
    MOV [A0],R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,readline_old_cursor
    MOV R0,[A1]
    CALL A2,utf8_prev_index
    MOV [A3+12],R0
    LEA A1,readline_old_cursor
    MOV R1,[A1]
    SUB R1,R0
    LEA A0,readline_delete_len
    MOV [A0],R1
    MOV R0,#0x0008
    CALL A2,console_putc
    JMP console_readline_delete_common

console_readline_delete:
    MOV R1,[A3+12]
    MOV R3,[A3+10]
    MOV R2,R1
    LT R2,R3
    JZ R2,console_readline_loop
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,R1
    CALL A2,utf8_scalar_len_at
    LEA A0,readline_delete_len
    MOV [A0],R0
console_readline_delete_common:
    LEA A0,readline_delete_len
    MOV R0,[A0]
    MOV R1,[A3+10]
    SUB R1,R0
    LEA A0,readline_new_length
    MOV [A0],R1
    ; src=cursor+delete_len, dst=cursor, copy through old length.
    MOV R3,[A3+12]
    LEA A0,readline_move_dst
    MOV [A0],R3
    LEA A0,readline_delete_len
    MOV R0,[A0]
    ADD R3,R0
    LEA A0,readline_move_src
    MOV [A0],R3
console_readline_delete_shift:
    LEA A0,readline_move_src
    MOV R3,[A0]
    MOV R1,[A3+10]
    MOV R2,R3
    LT R2,R1
    JZ R2,console_readline_delete_zero
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,R3
    MOV R1,[A0]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,readline_move_dst
    MOV R2,[A1]
    ADD A0,R2
    MOV R2,[A0]
    MOV R0,#0xFF00
    NAND R2,R0
    NAND R2,R2
    ADD R2,R1
    MOV [A0],R2
    LEA A0,readline_move_src
    MOV R3,[A0]
    ADD R3,#1
    MOV [A0],R3
    LEA A0,readline_move_dst
    MOV R3,[A0]
    ADD R3,#1
    MOV [A0],R3
    JMP console_readline_delete_shift
console_readline_delete_zero:
    LEA A0,readline_new_length
    MOV R1,[A0]
    MOV [A3+10],R1
    ; NUL terminate at new length.
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    ADD A0,R1
    MOV R2,[A0]
    MOV R3,#0xFF00
    NAND R2,R3
    NAND R2,R2
    MOV [A0],R2
    ; Redraw suffix, blank exactly one old display cell, rewind by scalar count+1.
    MOV R0,[A3+12]
    MOV R1,[A3+10]
    MOV R2,R0
    LT R2,R1
    JZ R2,console_readline_delete_blank
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    CALL A2,console_emit_range
console_readline_delete_blank:
    MOV R0,#0x0020
    CALL A2,console_putc
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A3+12]
    MOV R1,[A3+10]
    CALL A2,utf8_count_range
    MOV R3,R0
    ADD R3,#1
console_readline_delete_rewind:
    JZ R3,console_readline_loop
    MOV R0,#0x0008
    CALL A2,console_putc
    ADD R3,#-1
    JMP console_readline_delete_rewind

console_readline_lineend:
    MOV R0,#0x000A
    CALL A2,console_putc
console_readline_finish:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R1,[A3+10]
    ADD A0,R1
    MOV R0,#0
    MOV R2,[A0]
    MOV R3,#0xFF00
    NAND R2,R3
    NAND R2,R2
    MOV [A0],R2
    MOV R0,[A3+10]
    MOV R2,[A3+14]
    MOV A2,[A3]
    ADD A3,#18
    MOV A1,[A3]
    ADD A3,#4
    RET A2

console_putc:
    ; Canonical output byte. Logical LF is rendered as CR LF by UART backend.
    ; Preserve R1-R3; this keeps callers independent from backend details.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R1
    ADD A3,#-2
    MOV [A3],R2
    ADD A3,#-2
    MOV [A3],R3
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,console_backend_link
    MOV R1,[A0]
    JZ R1,console_putc_uart
    CALL A2,link_console_putc
    JMP console_putc_done
console_putc_uart:
    MOV R1,R0
    MOV R2,#0x000A
    SUB R1,R2
    JZ R1,console_putc_newline
    CALL A2,uart_putc_raw
    JMP console_putc_done
console_putc_newline:
    MOV R0,#0x000D
    CALL A2,uart_putc_raw
    MOV R0,#0x000A
    CALL A2,uart_putc_raw
console_putc_done:
    MOV A0,[A3]
    ADD A3,#4
    MOV A1,[A3]
    ADD A3,#4
    MOV R3,[A3]
    ADD A3,#2
    MOV R2,[A3]
    ADD A3,#2
    MOV R1,[A3]
    ADD A3,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

puts:
    ; A0 -> NUL-terminated canonical UTF-8 string. Preserve the historical
    ; puts contract: A1/R2/R3 survive the call and A0 returns at the NUL.
    ; LINK batching is internal and must not leak link_send_frame clobbers.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-2
    MOV [A3],R2
    ADD A3,#-2
    MOV [A3],R3
    CALL A2,console_output_instruction_begin
puts_loop:
    MOV R0,[A0]
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    JZ R0,puts_done
    CALL A2,console_putc
    ADD A0,#1
    JMP puts_loop
puts_done:
    ; The complete WRITE/puts call is one output instruction; flush exactly here.
    CALL A2,console_output_instruction_end
    MOV R3,[A3]
    ADD A3,#2
    MOV R2,[A3]
    ADD A3,#2
    MOV A1,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print_crlf:
    ; Private helper: logical newline, despite historical label name.
    MOV R0,#0x000A
    JMP console_putc

read_line:
    ; Shell wrapper over the common ABI 0.7 line editor.
    ; A0 -> LINE_MAX+1 buffer. Truncation keeps historical silent behavior;
    ; backend I/O failure is reported and the RX stream is resynchronized.
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,shell_reading
    MOV R1,#1
    MOV [A1],R1
    MOV R0,#81
    CALL A2,console_readline
    ; This return boundary is authoritative even on input errors.
    LEA A1,shell_reading
    SUB R1,R1
    MOV [A1],R1
    MOV R1,R2
    ADD R1,#-2
    JZ R1,read_line_io_error
    JMP read_line_return
read_line_io_error:
    LEA A0,link_session_closed
    MOV R0,[A0]
    JZ R0,read_line_plain_io_error
    MOV R1,R0
    ADD R1,#-1
    JZ R1,read_line_link_closed
    ; LINK transport integrity was lost: backend already fell back to UART.
    MOV R1,#0
    MOV [A0],R1
    CALL A2,print_crlf
    LEA A0,msg_link_io
    CALL A2,puts
    CALL A2,drain_rx_idle
    JMP read_line_return
read_line_link_closed:
    MOV R1,#0
    MOV [A0],R1
    LEA A0,line_buffer
    MOV R0,[A0]
    MOV R1,#0xFF00
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    JMP read_line_return
read_line_plain_io_error:
    CALL A2,print_crlf
    LEA A0,msg_io
    CALL A2,puts
    CALL A2,drain_rx_idle
read_line_return:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; Shell tokenizer / dispatcher
; ---------------------------------------------------------------------------

tokenize:
    ; Input A0 -> mutable byte line buffer.
    ; Output R0 = argc including command; argv_table contains 32-bit pointers.
    ; Output R1 = status: 0 OK, 1 unterminated quote, 2 syntax, 3 too many args.
    ; Tokens are copied into token_buffer so byte writes never overwrite unread input.
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,second_token_quoted
    MOV R0,#0
    MOV [A1],R0
    LEA A2,token_buffer
    LEA A1,argv_table

tokenize_skip:
    MOV R1,[A0]
    MOV R3,#0x00FF
    NAND R1,R3
    NAND R1,R1
    JZ R1,tokenize_ok
    ; SPACE separator.
    MOV R2,R1
    MOV R3,#0x0020
    SUB R2,R3
    JZ R2,tokenize_skip_one
    ; TAB separator.
    MOV R2,R1
    MOV R3,#0x0009
    SUB R2,R3
    JZ R2,tokenize_skip_one
    ; Reject, rather than silently truncate, arguments beyond MAX_ARGS.
    MOV R2,R0
    MOV R3,#MAX_ARGS
    LT R2,R3
    JZ R2,tokenize_too_many
    MOV [A1],A2
    ADD A1,#4
    ADD R0,#1
    ; A leading double quote selects quoted-argument mode.
    MOV R2,R1
    MOV R3,#0x0022
    SUB R2,R3
    JZ R2,tokenize_quote_candidate
    JMP tokenize_bare

tokenize_quote_candidate:
    ; The first token is always a root command or namespace and cannot be quoted.
    ; Remember whether token #2 was quoted; it is legal as a root argument but
    ; becomes a syntax error if token #1 resolves to a module namespace.
    MOV R2,R0
    ADD R2,#-1
    JZ R2,tokenize_syntax
    MOV R2,R0
    ADD R2,#-2
    JZ R2,tokenize_mark_second_quote
    JMP tokenize_quote_start
tokenize_mark_second_quote:
    ADD A3,#-4
    MOV [A3],A1
    LEA A1,second_token_quoted
    MOV R2,#1
    MOV [A1],R2
    MOV A1,[A3]
    ADD A3,#4
    JMP tokenize_quote_start

tokenize_bare:
    MOV R1,[A0]
    MOV R3,#0x00FF
    NAND R1,R3
    NAND R1,R1
    JZ R1,tokenize_bare_eol
    MOV R2,R1
    MOV R3,#0x0020
    SUB R2,R3
    JZ R2,tokenize_bare_end
    MOV R2,R1
    MOV R3,#0x0009
    SUB R2,R3
    JZ R2,tokenize_bare_end
    MOV [A2],R1
    ADD A0,#1
    ADD A2,#1
    JMP tokenize_bare

tokenize_bare_end:
    ADD A0,#1
    MOV R1,#0
    MOV [A2],R1
    ADD A2,#1
    JMP tokenize_skip

tokenize_bare_eol:
    MOV R1,#0
    MOV [A2],R1
    JMP tokenize_ok

tokenize_quote_start:
    ADD A0,#1

tokenize_quote_loop:
    MOV R1,[A0]
    MOV R3,#0x00FF
    NAND R1,R3
    NAND R1,R1
    JZ R1,tokenize_unterminated
    MOV R2,R1
    MOV R3,#0x0022
    SUB R2,R3
    JZ R2,tokenize_quote_seen
    MOV [A2],R1
    ADD A0,#1
    ADD A2,#1
    JMP tokenize_quote_loop

tokenize_quote_seen:
    ; Two adjacent quotes inside a quoted argument encode one literal quote.
    MOV R2,[A0+1]
    MOV R3,#0x00FF
    NAND R2,R3
    NAND R2,R2
    MOV R3,#0x0022
    SUB R2,R3
    JZ R2,tokenize_quote_literal
    ADD A0,#1
    MOV R1,#0
    MOV [A2],R1
    ADD A2,#1
    ; After a closing quote only EOL, SPACE, or TAB is legal.
    MOV R1,[A0]
    MOV R3,#0x00FF
    NAND R1,R3
    NAND R1,R1
    JZ R1,tokenize_ok
    MOV R2,R1
    MOV R3,#0x0020
    SUB R2,R3
    JZ R2,tokenize_skip_one
    MOV R2,R1
    MOV R3,#0x0009
    SUB R2,R3
    JZ R2,tokenize_skip_one
    JMP tokenize_syntax

tokenize_quote_literal:
    MOV R1,#0x0022
    MOV [A2],R1
    ADD A2,#1
    ADD A0,#2
    JMP tokenize_quote_loop

tokenize_skip_one:
    ADD A0,#1
    JMP tokenize_skip

tokenize_ok:
    MOV R1,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2

tokenize_unterminated:
    MOV R0,#0
    MOV R1,#1
    MOV A2,[A3]
    ADD A3,#4
    RET A2

tokenize_syntax:
    MOV R0,#0
    MOV R1,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

tokenize_too_many:
    MOV R0,#0
    MOV R1,#3
    MOV A2,[A3]
    ADD A3,#4
    RET A2

uppercase_ascii:
    ; Uppercase ASCII a-z in a NUL-terminated byte string at A0.
uppercase_loop:
    MOV R3,[A0]                 ; keep complete word to preserve following byte
    MOV R0,R3
    MOV R1,#0x00FF
    NAND R0,R1
    NAND R0,R0
    JZ R0,uppercase_done
    MOV R1,R0
    MOV R2,#0x0061
    LT R1,R2
    JZ R1,uppercase_check_high
    JMP uppercase_next
uppercase_check_high:
    MOV R1,R0
    MOV R2,#0x007B
    LT R1,R2
    JZ R1,uppercase_next
    ADD R0,#-0x20
    ; RMW low byte so the following byte is preserved.
    MOV R1,#0xFF00
    NAND R3,R1
    NAND R3,R3
    ADD R3,R0
    MOV [A0],R3
uppercase_next:
    ADD A0,#1
    JMP uppercase_loop
uppercase_done:
    RET A2

strcmp_bytes:
    ; A0/A1 NUL-terminated byte strings. R0=0 equal, 1 different.
strcmp_loop:
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A1]
    MOV R2,#0x00FF
    NAND R1,R2
    NAND R1,R1
    MOV R2,R0
    SUB R2,R1
    JZ R2,strcmp_same_char
    MOV R0,#1
    RET A2
strcmp_same_char:
    JZ R0,strcmp_equal
    ADD A0,#1
    ADD A1,#1
    JMP strcmp_loop
strcmp_equal:
    MOV R0,#0
    RET A2

find_root_command:
    ; Find argv[0] in the resident/root command table only.
    ; Return R0=0 and A1=descriptor pointer on success; R0=1 if absent.
    ADD A3,#-4
    MOV [A3],A2
    MOV R3,#0
find_root_scan:
    LEA A1,command_table
    ADD A1,R3
    MOV R1,[A1]
    JZ R1,find_root_not_found
    ; Zero-extend 16-bit os-relative offset (ADDA_R is signed on R4A32).
    ADD A3,#-4
    LEA A0,os_base
    MOV [A3],A0
    MOV [A3],R1
    MOV A0,[A3]
    ADD A3,#4
    LEA A1,argv_table
    MOV A1,[A1]
    CALL A2,strcmp_bytes
    JZ R0,find_root_found
    ADD R3,#DESC_SIZE
    JMP find_root_scan
find_root_found:
    LEA A1,command_table
    ADD A1,R3
    MOV R0,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2
find_root_not_found:
    MOV R0,#1
    MOV A2,[A3]
    ADD A3,#4
    RET A2

find_namespace:
    ; Record: namespace_ptr(U32), first_idx(U16), count(U16), base(U32), features(U16).
    ADD A3,#-4
    MOV [A3],A2
    MOV R3,#0
find_namespace_scan:
    LEA A1,module_table_ptr
    MOV A1,[A1]
    ADD A1,R3
    MOV R0,[A1]
    JZ R0,find_namespace_high_test
    JMP find_namespace_nonzero
find_namespace_high_test:
    MOV R0,[A1+2]
    JZ R0,find_namespace_not_found
find_namespace_nonzero:
    MOV A0,[A1]
    LEA A1,argv_table
    MOV A1,[A1]
    CALL A2,strcmp_bytes
    JZ R0,find_namespace_found
    ADD R3,#MODULE_REC_SIZE
    JMP find_namespace_scan
find_namespace_found:
    LEA A1,module_table_ptr
    MOV A1,[A1]
    ADD A1,R3
    MOV R0,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2
find_namespace_not_found:
    MOV R0,#1
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; APP2 STABLE: OS-owned numeric command descriptors, no Shell re-dispatch.
; Registry is single-task: no LOAD/UNLOAD can occur between request and resume.
; Registry pointers are valid only during this protected serial transaction.
; Pending state is cleared on BREAK and non-local session recovery.
; ---------------------------------------------------------------------------
; Unlike find_namespace_string, return the actual registry record in A1.
; Query A1 -> namespace name, return R0=0 and A1 -> 14-byte record.
app2_find_namespace_record:
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A1
    MOV R3,#0
app2_find_namespace_loop:
    LEA A1,module_table_ptr
    MOV A1,[A1]
    ADD A1,R3
    MOV R0,[A1]
    JZ R0,app2_find_namespace_hi_test
    JMP app2_find_namespace_compare
app2_find_namespace_hi_test:
    MOV R0,[A1+2]
    JZ R0,app2_find_namespace_missing
app2_find_namespace_compare:
    MOV A0,[A1]
    MOV A1,[A3]
    CALL A2,strcmp_bytes
    JZ R0,app2_find_namespace_found
    ADD R3,#MODULE_REC_SIZE
    JMP app2_find_namespace_loop
app2_find_namespace_found:
    LEA A1,module_table_ptr
    MOV A1,[A1]
    ADD A1,R3
    MOV R0,#0
    JMP app2_find_namespace_end
app2_find_namespace_missing:
    MOV R0,#1
app2_find_namespace_end:
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

app2_request:
    ADD A3,#-4
    MOV [A3],A2
    ; Require resume-caller mode and an idle request slot.
    ADD R0,#-1
    JZ R0,app2_request_mode_ok
    MOV R3,#2
    JMP app2_request_invalid
app2_request_mode_ok:
    LEA A1,app2_stage
    MOV R2,[A1]
    JZ R2,app2_request_idle
    MOV R2,#1
    MOV R3,#1
    JMP app2_request_done
app2_request_idle:
    LEA A1,app2_active
    MOV R2,[A1]
    ADD R2,#-1
    JZ R2,app2_request_active
    MOV R3,#3
    JMP app2_request_invalid
app2_request_active:
    ; Source command must have no Shell arguments, as resume uses argc=0.
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,current_argc
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,app2_request_check_caller
    MOV R3,#4
    JMP app2_request_invalid_pop
app2_request_check_caller:
    LEA A0,app2_resume_desc
    MOV A0,[A0]
    MOV R0,[A0]
    JZ R0,app2_request_missing_caller
    ; Resolve the target module only now, using immutable namespace name.
    MOV A0,[A3]
    MOV A1,[A0]
    CALL A2,app2_find_namespace_record
    JZ R0,app2_request_namespace_ok
    MOV R3,#6
    JMP app2_request_invalid_pop
app2_request_namespace_ok:
    LEA A0,app2_scan_module
    MOV [A0],A1
    ; Resolve its command name by scanning only that module's descriptors.
    MOV R3,[A1+4]
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    LEA A0,dynamic_table_ptr
    MOV A0,[A0]
    ADD A0,R3
    LEA A1,app2_scan_desc
    MOV [A1],A0
    LEA A1,app2_scan_module
    MOV A1,[A1]
    MOV R0,[A1+6]
    LEA A1,app2_scan_count
    MOV [A1],R0
app2_request_scan:
    LEA A0,app2_scan_count
    MOV R0,[A0]
    JZ R0,app2_request_missing_command
    LEA A1,app2_scan_desc
    MOV A1,[A1]
    MOV A0,[A1]
    ADD A3,#-4
    MOV [A3],A1
    MOV A1,A3
    ADD A1,#4
    MOV A1,[A1]
    ADD A1,#4
    MOV A1,[A1]
    CALL A2,strcmp_bytes
    MOV A1,[A3]
    ADD A3,#4
    JZ R0,app2_request_command_ok
    LEA A1,app2_scan_desc
    MOV A0,[A1]
    ADD A0,#DYN_DESC_SIZE
    MOV [A1],A0
    LEA A1,app2_scan_count
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    JMP app2_request_scan
app2_request_command_ok:
    ; APP2 supplies one argument. Accept min 0 or 1, max exactly 1.
    MOV R0,[A1+8]
    JZ R0,app2_request_max_ok
    ADD R0,#-1
    JZ R0,app2_request_max_ok
    MOV R3,#8
    JMP app2_request_invalid_pop
app2_request_max_ok:
    MOV R0,[A1+10]
    ADD R0,#-1
    JZ R0,app2_request_bind
    MOV R3,#9
    JMP app2_request_invalid_pop
app2_request_bind:
    LEA A0,app2_target_desc
    MOV [A0],A1
    LEA A0,app2_scan_module
    MOV A1,[A0]
    MOV R0,[A1+12]
    LEA A0,app2_target_features
    MOV [A0],R0
    MOV A0,A1
    ADD A0,#8
    MOV A0,[A0]
    LEA A1,app2_target_base
    MOV [A1],A0
    MOV A1,[A3]
    MOV R0,[A1+8]
    LEA A0,app2_resource_id
    MOV [A0],R0
    MOV R0,[A1+10]
    MOV [A0+2],R0
    MOV R0,#1
    LEA A1,app2_stage
    MOV [A1],R0
    ADD A3,#4
    MOV R2,#0
    JMP app2_request_done
app2_request_missing_caller:
    MOV R3,#5
    JMP app2_request_invalid_pop
app2_request_missing_command:
    MOV R3,#7
    JMP app2_request_invalid_pop
app2_request_invalid_pop:
    ADD A3,#4
app2_request_invalid:
    MOV R2,#2
app2_request_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; APP2 STABLE: encode hexadecimal digits as 16-bit pairs, rather than
; 16-bit writes at successive BYTE addresses. Every store is fully within
; the 12-byte word-backed token. No overlapping stores, no guard dependence.
; Input: R0 U16 value, A0 -> four-byte output area. On exit A0 += 4.
; A2 preserved; R0/R1/R2/R3 scratch. No shell strings are retained.
app2_hex16:
    ADD A3,#-6
    MOV [A3],A2
    MOV R2,#2
app2_hex_pair:
    CALL A2,app2_hex_ascii_digit
    MOV [A3+4],R3               ; first char of word (low byte)
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    CALL A2,app2_hex_ascii_digit
    ; second char in high byte, assembled without byte memory stores.
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    MOV R1,[A3+4]
    ADD R3,R1
    MOV [A0],R3                 ; one nonoverlapping 16-bit store
    ADD A0,#2
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R2,#-1
    JZ R2,app2_hex16_done
    JMP app2_hex_pair
app2_hex16_done:
    MOV A2,[A3]
    ADD A3,#6
    RET A2

; R0 top nibble -> ASCII in R3; R0, R2 and A0 are untouched.
app2_hex_ascii_digit:
    MOV R3,R0
    SHR R3
    SHR R3
    SHR R3
    SHR R3
    SHR R3
    SHR R3
    SHR R3
    SHR R3
    SHR R3
    SHR R3
    SHR R3
    SHR R3
    MOV R1,#9
    LT R1,R3                      ; digit >9 => A-F
    JZ R1,app2_hex_ascii_numeric
    ADD R3,#55
    RET A2
app2_hex_ascii_numeric:
    ADD R3,#48
    RET A2

app2_dispatch_next:
    ; Called on the Shell BRAM stack *after* previous module returned.
    ; Stage 1 launches target, stage 2 restores original descriptor.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,app2_stage
    MOV R0,[A0]
    ADD R0,#-1
    JZ R0,app2_dispatch_target
    JMP app2_dispatch_resume
app2_dispatch_target:
    MOV R0,#2
    MOV [A0],R0
    ; 0x + 8 hex digits + NUL in private OS memory.
    LEA A0,app2_id_text
    ADD A0,#2
    LEA A1,app2_resource_id
    MOV R0,[A1+2]
    CALL A2,app2_hex16
    LEA A0,app2_id_text
    ADD A0,#6
    LEA A1,app2_resource_id
    MOV R0,[A1]
    CALL A2,app2_hex16
    ; Two-byte NUL word: bytes 10-11 belong to our 12-byte token.
    MOV R0,#0
    MOV [A0],R0
    LEA A0,argv_table
    ADD A0,#8
    LEA A1,app2_id_text
    MOV [A0],A1
    LEA A0,current_argc
    MOV R0,#3
    MOV [A0],R0
    LEA A0,app2_target_desc
    MOV A1,[A0]
    LEA A0,app2_target_features
    MOV R0,[A0]
    LEA A0,dispatch_module_features
    MOV [A0],R0
    LEA A0,app2_target_base
    MOV A0,[A0]
    LEA A1,dispatch_module_base
    MOV [A1],A0
    LEA A0,app2_target_desc
    MOV A1,[A0]
    LEA A1,app2_target_desc
    MOV A1,[A1]
    JMP dispatch_module_call
app2_dispatch_resume:
    ; Clear before resume so FILES can immediately queue the next opening.
    MOV R0,#0
    MOV [A0],R0
    LEA A0,current_argc
    MOV R0,#2
    MOV [A0],R0
    LEA A0,app2_resume_features
    MOV R0,[A0]
    LEA A0,dispatch_module_features
    MOV [A0],R0
    LEA A0,app2_resume_base
    MOV A0,[A0]
    LEA A1,dispatch_module_base
    MOV [A1],A0
    LEA A1,app2_resume_desc
    MOV A1,[A1]
    JMP dispatch_module_call

find_local_command:
    ; Dynamic descriptors: name_ptr(U32), handler_ptr(U32), min/max U16, sig_ptr(U32).
    ADD A3,#-4
    MOV [A3],A2
    MOV A0,A1
    ADD A0,#8
    MOV A0,[A0]
    LEA A2,dispatch_module_base
    MOV [A2],A0
    MOV R0,[A1+12]
    LEA A0,dispatch_module_features
    MOV [A0],R0
    MOV R0,[A1+6]
    ADD A3,#-2
    MOV [A3],R0
    MOV R3,[A1+4]
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3 ; index * 16
    LEA A1,dynamic_table_ptr
    MOV A1,[A1]
    ADD A1,R3
find_local_scan:
    MOV R0,[A3]
    JZ R0,find_local_not_found_pop
    ADD A3,#-4
    MOV [A3],A1
    MOV A0,[A1]
    LEA A1,argv_table
    ADD A1,#4
    MOV A1,[A1]
    CALL A2,strcmp_bytes
    MOV A1,[A3]
    ADD A3,#4
    JZ R0,find_local_found_pop
    ADD A1,#DYN_DESC_SIZE
    MOV R0,[A3]
    ADD R0,#-1
    MOV [A3],R0
    JMP find_local_scan
find_local_found_pop:
    ADD A3,#2
    MOV R0,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2
find_local_not_found_pop:
    ADD A3,#2
    MOV R0,#1
    MOV A2,[A3]
    ADD A3,#4
    RET A2

dispatch_command:
    ; First token selects a resident/root command or an active module namespace.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,find_root_command
    JZ R0,dispatch_root_found
    CALL A2,find_namespace
    JZ R0,dispatch_namespace_found
    JMP dispatch_unknown_root

dispatch_root_found:
    ; Resident descriptors store user-parameter min/max, matching handler ABI.
    LEA A0,current_argc
    MOV R0,[A0]
    ADD R0,#-1
    MOV R1,[A1+4]
    MOV R2,[A1+6]
    MOV R3,R0
    LT R3,R1
    JZ R3,dispatch_root_check_max
    JMP dispatch_root_usage

dispatch_root_check_max:
    MOV R3,R2
    LT R3,R0
    JZ R3,dispatch_root_call
    JMP dispatch_root_usage

dispatch_root_call:
    MOV R1,[A1+2]
    ; Zero-extend 16-bit os-relative offset (ADDA_R is signed on R4A32).
    ADD A3,#-4
    LEA A1,os_base
    MOV [A3],A1
    MOV [A3],R1
    MOV A1,[A3]
    ADD A3,#4
    LEA A0,current_argc
    MOV R0,[A0]
    ADD R0,#-1
    LEA A0,argv_table
    ADD A0,#4
    LEA A2,dispatch_handler_return
    JMP A1

dispatch_namespace_found:
    ; A1 = selected module record. A second token is required.
    LEA A0,current_argc
    MOV R0,[A0]
    MOV R3,R0
    MOV R1,#2
    LT R3,R1
    JZ R3,dispatch_namespace_has_command
    JMP dispatch_namespace_usage

dispatch_namespace_has_command:
    ; A local command is an identifier, not a quoted argument.
    LEA A0,second_token_quoted
    MOV R0,[A0]
    JZ R0,dispatch_namespace_command_unquoted
    JMP dispatch_module_syntax
dispatch_namespace_command_unquoted:
    ; The local command token is lookup text; uppercase it only after argv[0]
    ; has been resolved as a namespace, preserving ordinary root arguments.
    ADD A3,#-4
    MOV [A3],A1
    LEA A0,argv_table
    ADD A0,#4
    MOV A0,[A0]
    CALL A2,uppercase_ascii
    MOV A1,[A3]
    ADD A3,#4
    CALL A2,find_local_command
    JZ R0,dispatch_module_found
    JMP dispatch_unknown_local

dispatch_module_found:
    ; Module-v5 descriptors also store user-parameter min/max.
    LEA A0,current_argc
    MOV R0,[A0]
    ADD R0,#-2
    MOV R1,[A1+8]
    MOV R2,[A1+10]
    MOV R3,R0
    LT R3,R1
    JZ R3,dispatch_module_check_max
    JMP dispatch_module_usage

dispatch_module_check_max:
    MOV R3,R2
    LT R3,R0
    JZ R3,dispatch_module_call
    JMP dispatch_module_usage

dispatch_module_call:
    ; Reject further module execution after a detected stack fault.
    LEA A0,module_stack_fault
    MOV R0,[A0]
    JZ R0,dispatch_module_call_safe
    LEA A0,msg_stack_disabled
    CALL A2,puts
    JMP dispatch_handler_return
dispatch_module_call_safe:
    ; The entry descriptor belongs to the OS registry, not to Shell argv.
    ; Never overwrite the caller identity during a pending APP2 target run.
    LEA A0,app2_stage
    MOV R0,[A0]
    JZ R0,app2_capture_caller
    JMP app2_caller_captured
app2_capture_caller:
    LEA A0,app2_resume_desc
    MOV [A0],A1
    LEA A0,dispatch_module_features
    MOV R0,[A0]
    LEA A0,app2_resume_features
    MOV [A0],R0
    LEA A0,dispatch_module_base
    MOV A0,[A0]
    LEA A1,app2_resume_base
    MOV [A1],A0
    ; Restore command descriptor after using A1 for the capture.
    LEA A1,app2_resume_desc
    MOV A1,[A1]
app2_caller_captured:
    ; Namespace, command and arity have already been validated. A module's
    ; required STREAM bit is a whole-module capability requirement, including
    ; its console-only helper commands. Do not infer this from its name.
    ; A stack-local return flag survives session resets, but is discarded by
    ; nonlocal BREAK / I/O / remote shell CLOSE recovery with the command stack.
    ADD A3,#-2
    MOV R0,#0
    MOV [A3],R0
    ADD A3,#-4
    MOV [A3],A1
    LEA A0,dispatch_module_features
    MOV R0,[A0]
    MOV R2,R0
    MOV R1,#MODULE_NEEDS_ENDPOINT
    NAND R2,R1
    NAND R2,R2
    JZ R2,dispatch_module_legacy
    MOV R2,R0
    MOV R1,#MODULE_NEEDS_STREAM
    NAND R2,R1
    NAND R2,R2
    JZ R2,dispatch_module_endpoint
    LEA A0,msg_endpoint_conflict
    JMP dispatch_module_io_error
dispatch_module_endpoint:
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,dispatch_module_endpoint_raw
    JMP dispatch_module_mode_ready
dispatch_module_endpoint_raw:
    LEA A0,msg_endpoint_link
dispatch_module_io_error:
    ADD A3,#6
    CALL A2,puts
    JMP dispatch_handler_return
dispatch_module_legacy:
    MOV R1,#MODULE_NEEDS_STREAM
    NAND R0,R1
    NAND R0,R0
    JZ R0,dispatch_module_mode_ready
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,dispatch_module_mode_ready
    MOV [A3+4],R0
    CALL A2,link_leave_for_raw
    ; Explicit OS control boundary, after ACK and before module-owned bytes.
    LEA A0,msg_link_suspend
    CALL A2,puts
dispatch_module_mode_ready:
    MOV R0,#1
    LEA A0,app2_active
    MOV [A0],R0
    MOV A1,[A3]
    ADD A3,#4
    ADD A1,#4
    MOV A1,[A1]
    ; Save the Shell's BRAM SP, then switch to the dedicated SDRAM stack.
    ; Do this *after* consuming the Shell-local handler descriptor.
    LEA A0,module_stack_enabled
    MOV R0,[A0]
    JZ R0,dispatch_module_stack_ready
    LEA A0,module_saved_shell_sp
    MOV [A0],A3
    LEA A0,module_stack_top
    MOV A3,[A0]
dispatch_module_stack_ready:
    LEA A0,current_argc
    MOV R0,[A0]
    ADD R0,#-2
    LEA A0,argv_table
    ADD A0,#8
    LEA A2,dispatch_module_return
    JMP A1

dispatch_module_return:
    ; The module may have returned with a corrupted SP. Never use that SP
    ; for Shell cleanup. Restore the separately saved BRAM SP immediately.
    LEA A0,module_stack_enabled
    MOV R0,[A0]
    JZ R0,dispatch_module_return_bram
    LEA A0,module_return_sp
    MOV [A0],A3
    LEA A0,module_saved_shell_sp
    MOV A3,[A0]
    ; Check normal LIFO return and the canary in the reserved 4 KiB gap.
    LEA A0,module_return_sp
    MOV R0,[A0]
    LEA A1,module_stack_top
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,dispatch_module_sp_high_check
    JMP dispatch_module_stack_fault
dispatch_module_sp_high_check:
    MOV R0,[A0+2]
    MOV R1,[A1+2]
    SUB R0,R1
    JZ R0,dispatch_module_guard_check
    JMP dispatch_module_stack_fault
dispatch_module_guard_check:
    MOV A0,#SDRAM_GUARD_WORD
    MOV R0,[A0]
    ADD R0,#-SDRAM_GUARD_VALUE
    JZ R0,dispatch_module_return_bram
dispatch_module_stack_fault:
    MOV R0,#1
    LEA A0,module_stack_fault
    MOV [A0],R0
    LEA A0,msg_stack_fault
    CALL A2,puts
; Called by CPM6 checked function prologues before entering an unsafe frame.
; Never read the overflowing module stack. Resume with the saved BRAM SP.
os_module_stack_abort:
    LEA A0,module_stack_enabled
    MOV R0,[A0]
    JZ R0,os_stack_abort_legacy
    LEA A0,module_saved_shell_sp
    MOV A3,[A0]
    MOV R0,#1
    LEA A0,module_stack_fault
    MOV [A0],R0
    LEA A0,msg_stack_abort
    CALL A2,puts
    JMP dispatch_module_return_bram
os_stack_abort_legacy:
    ; Defensive path: should not be reachable because ABI 0.10 modules
    ; are rejected when no SDRAM stack profile exists.
    LEA A0,platform_stack_top
    MOV A3,[A0]
    LEA A0,msg_stack_abort
    CALL A2,puts
    JMP os_session_resume

dispatch_module_return_bram:
    MOV R0,#0
    LEA A0,app2_active
    MOV [A0],R0
    CALL A2,event_release
    MOV R0,[A3]
    ADD A3,#2
    JZ R0,dispatch_handler_return
    CALL A2,link_resume_shell
dispatch_handler_return:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

dispatch_root_usage:
    MOV R0,[A1+8]
    ADD A3,#-2
    MOV [A3],R0
    LEA A0,msg_usage
    CALL A2,puts
    MOV R0,[A3]
    ADD A3,#2
    ; Zero-extend 16-bit os-relative offset (ADDA_R is signed on R4A32).
    ADD A3,#-4
    LEA A0,os_base
    MOV [A3],A0
    MOV [A3],R0
    MOV A0,[A3]
    ADD A3,#4
    CALL A2,puts
    CALL A2,print_crlf
    MOV A2,[A3]
    ADD A3,#4
    RET A2

dispatch_module_usage:
    ; Print namespace + local signature. Signature offset is module-relative;
    ; the module base selected by find_local_command is full U32.
    MOV A0,A1
    ADD A0,#12
    MOV A0,[A0]
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,msg_usage
    CALL A2,puts
    LEA A0,argv_table
    MOV A0,[A0]
    CALL A2,puts
    MOV R0,#0x0020
    CALL A2,console_putc
    MOV A0,[A3]
    ADD A3,#4
    CALL A2,puts
    CALL A2,print_crlf
    MOV A2,[A3]
    ADD A3,#4
    RET A2

dispatch_namespace_usage:
    LEA A0,msg_usage
    CALL A2,puts
    LEA A0,argv_table
    MOV A0,[A0]
    CALL A2,puts
    LEA A0,msg_namespace_usage_tail
    CALL A2,puts
    MOV A2,[A3]
    ADD A3,#4
    RET A2

dispatch_unknown_local:
    LEA A0,msg_unknown
    CALL A2,puts
    LEA A0,argv_table
    MOV A0,[A0]
    CALL A2,puts
    MOV R0,#0x0020
    CALL A2,console_putc
    LEA A0,argv_table
    ADD A0,#4
    MOV A0,[A0]
    CALL A2,puts
    CALL A2,print_crlf
    MOV A2,[A3]
    ADD A3,#4
    RET A2

dispatch_module_syntax:
    LEA A0,msg_shell_syntax
    CALL A2,puts
    MOV A2,[A3]
    ADD A3,#4
    RET A2

dispatch_unknown_root:
    LEA A0,msg_unknown
    CALL A2,puts
    LEA A0,argv_table
    MOV A0,[A0]
    CALL A2,puts
    CALL A2,print_crlf
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; Numeric parser and output helpers
; ---------------------------------------------------------------------------

parse16:
    ; A0 -> NUL-terminated byte string, R1 = base.
    ; base=0 autodetects 0x/0X, 0b/0B, 0o/0O; otherwise decimal.
    ; Explicit bases supported: 2, 8, 10, 16.
    ; Return R0=value, R2=0 success / 1 invalid. Arithmetic wraps modulo 2^16.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R1               ; requested/current base
    ; Empty string is invalid.
    MOV R0,[A0]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    JZ R0,parse16_invalid_pop
    MOV R1,[A3]
    JZ R1,parse16_autodetect
    CALL A2,parse16_validate_base
    JZ R2,parse16_explicit_prefix
    JMP parse16_invalid_pop

parse16_autodetect:
    MOV R1,#10
    MOV [A3],R1
    ; Prefix only if first byte is '0'.
    MOV R1,R0
    MOV R3,#0x0030
    SUB R1,R3
    JZ R1,parse16_autodetect_prefix
    JMP parse16_begin_digits
parse16_autodetect_prefix:
    MOV R0,[A0+1]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    ; x/X
    MOV R1,R0
    MOV R3,#0x0078
    SUB R1,R3
    JZ R1,parse16_set_hex_prefix
    MOV R1,R0
    MOV R3,#0x0058
    SUB R1,R3
    JZ R1,parse16_set_hex_prefix
    ; b/B
    MOV R1,R0
    MOV R3,#0x0062
    SUB R1,R3
    JZ R1,parse16_set_bin_prefix
    MOV R1,R0
    MOV R3,#0x0042
    SUB R1,R3
    JZ R1,parse16_set_bin_prefix
    ; o/O
    MOV R1,R0
    MOV R3,#0x006F
    SUB R1,R3
    JZ R1,parse16_set_oct_prefix
    MOV R1,R0
    MOV R3,#0x004F
    SUB R1,R3
    JZ R1,parse16_set_oct_prefix
    JMP parse16_begin_digits
parse16_set_hex_prefix:
    MOV R1,#16
    MOV [A3],R1
    ADD A0,#2
    JMP parse16_require_digit
parse16_set_bin_prefix:
    MOV R1,#2
    MOV [A3],R1
    ADD A0,#2
    JMP parse16_require_digit
parse16_set_oct_prefix:
    MOV R1,#8
    MOV [A3],R1
    ADD A0,#2
    JMP parse16_require_digit

parse16_explicit_prefix:
    ; For base 2/8/16, accept matching canonical prefix but do not require it.
    MOV R0,[A0]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    MOV R3,#0x0030
    SUB R0,R3
    JZ R0,parse16_explicit_prefix_second
    JMP parse16_begin_digits
parse16_explicit_prefix_second:
    MOV R0,[A0+1]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    MOV R1,[A3]
    MOV R3,#16
    SUB R1,R3
    JZ R1,parse16_explicit_hex
    MOV R1,[A3]
    MOV R3,#2
    SUB R1,R3
    JZ R1,parse16_explicit_bin
    MOV R1,[A3]
    MOV R3,#8
    SUB R1,R3
    JZ R1,parse16_explicit_oct
    JMP parse16_begin_digits
parse16_explicit_hex:
    MOV R1,R0
    MOV R3,#0x0078
    SUB R1,R3
    JZ R1,parse16_skip_prefix
    MOV R1,R0
    MOV R3,#0x0058
    SUB R1,R3
    JZ R1,parse16_skip_prefix
    JMP parse16_begin_digits
parse16_explicit_bin:
    MOV R1,R0
    MOV R3,#0x0062
    SUB R1,R3
    JZ R1,parse16_skip_prefix
    MOV R1,R0
    MOV R3,#0x0042
    SUB R1,R3
    JZ R1,parse16_skip_prefix
    JMP parse16_begin_digits
parse16_explicit_oct:
    MOV R1,R0
    MOV R3,#0x006F
    SUB R1,R3
    JZ R1,parse16_skip_prefix
    MOV R1,R0
    MOV R3,#0x004F
    SUB R1,R3
    JZ R1,parse16_skip_prefix
    JMP parse16_begin_digits
parse16_skip_prefix:
    ADD A0,#2
parse16_require_digit:
    MOV R0,[A0]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    JZ R0,parse16_invalid_pop

parse16_begin_digits:
    MOV R0,#0                   ; accumulator
parse16_loop:
    ; Save accumulator while decoding current character into R3.
    ADD A3,#-2
    MOV [A3],R0
    MOV R3,[A0]
    MOV R2,#0x00FF
    NAND R3,R2
    NAND R3,R3
    JZ R3,parse16_success_digit_pop
    ; Decode ASCII digit 0-9/A-F/a-f into R3.
    MOV R2,R3
    MOV R0,#0x0030
    LT R2,R0
    JZ R2,parse16_digit_09_hi
    JMP parse16_try_A
parse16_digit_09_hi:
    MOV R2,R3
    MOV R0,#0x003A
    LT R2,R0
    JZ R2,parse16_try_A
    ADD R3,#-0x30
    JMP parse16_digit_ready
parse16_try_A:
    MOV R2,R3
    MOV R0,#0x0041
    LT R2,R0
    JZ R2,parse16_A_hi
    JMP parse16_try_a
parse16_A_hi:
    MOV R2,R3
    MOV R0,#0x0047
    LT R2,R0
    JZ R2,parse16_try_a
    ADD R3,#-0x37
    JMP parse16_digit_ready
parse16_try_a:
    MOV R2,R3
    MOV R0,#0x0061
    LT R2,R0
    JZ R2,parse16_a_hi
    JMP parse16_invalid_digit_pop
parse16_a_hi:
    MOV R2,R3
    MOV R0,#0x0067
    LT R2,R0
    JZ R2,parse16_invalid_digit_pop
    ADD R3,#-0x57
parse16_digit_ready:
    ; digit must be < base.
    MOV R2,R3
    MOV R1,[A3+2]               ; base is above saved accumulator
    LT R2,R1
    JZ R2,parse16_invalid_digit_pop
    MOV R0,[A3]                 ; old accumulator
    ADD A3,#2
    ; acc *= base (only 2/8/10/16 supported).
    MOV R2,R1
    MOV R1,#2
    SUB R2,R1
    JZ R2,parse16_mul2
    MOV R2,[A3]                 ; current base
    MOV R1,#8
    SUB R2,R1
    JZ R2,parse16_mul8
    MOV R2,[A3]
    MOV R1,#10
    SUB R2,R1
    JZ R2,parse16_mul10
    ; base16
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    JMP parse16_add_digit
parse16_mul8:
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    JMP parse16_add_digit
parse16_mul10:
    MOV R1,R0
    ADD R1,R1                   ; 2x
    MOV R2,R1
    ADD R2,R2
    ADD R2,R2                   ; 8x
    MOV R0,R2
    ADD R0,R1                   ; 10x
    JMP parse16_add_digit
parse16_mul2:
    ADD R0,R0
parse16_add_digit:
    ADD R0,R3
    ADD A0,#1
    JMP parse16_loop

parse16_success_digit_pop:
    MOV R0,[A3]
    ADD A3,#2
    MOV R2,#0
    ADD A3,#2                   ; discard base
    MOV A2,[A3]
    ADD A3,#4
    RET A2
parse16_invalid_digit_pop:
    ADD A3,#2
parse16_invalid_pop:
    MOV R0,#0
    MOV R2,#1
    ADD A3,#2                   ; discard base
    MOV A2,[A3]
    ADD A3,#4
    RET A2

parse16_validate_base:
    ; R1 base. R2=0 if 2,8,10,16; else 1.
    MOV R2,R1
    MOV R3,#2
    SUB R2,R3
    JZ R2,parse16_base_ok
    MOV R2,R1
    MOV R3,#8
    SUB R2,R3
    JZ R2,parse16_base_ok
    MOV R2,R1
    MOV R3,#10
    SUB R2,R3
    JZ R2,parse16_base_ok
    MOV R2,R1
    MOV R3,#16
    SUB R2,R3
    JZ R2,parse16_base_ok
    MOV R2,#1
    RET A2
parse16_base_ok:
    MOV R2,#0
    RET A2

parse32:
    ; A0 -> NUL byte string, R1=base (0 autodetect or 2/8/10/16).
    ; Return A0=unsigned 32-bit value, R2=0 success / 1 invalid.
    ; Arithmetic wraps modulo 2^32.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R1
    MOV R0,[A0]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    JZ R0,parse32_invalid
    MOV R1,[A3]
    JZ R1,parse32_autodetect
    CALL A2,parse16_validate_base
    JZ R2,parse32_explicit_prefix
    JMP parse32_invalid
parse32_autodetect:
    MOV R1,#10
    MOV [A3],R1
    MOV R1,R0
    MOV R3,#0x0030
    SUB R1,R3
    JZ R1,parse32_autodetect_prefix
    JMP parse32_begin_digits
parse32_autodetect_prefix:
    MOV R0,[A0+1]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    MOV R1,R0
    MOV R3,#0x0078
    SUB R1,R3
    JZ R1,parse32_set_hex
    MOV R1,R0
    MOV R3,#0x0058
    SUB R1,R3
    JZ R1,parse32_set_hex
    MOV R1,R0
    MOV R3,#0x0062
    SUB R1,R3
    JZ R1,parse32_set_bin
    MOV R1,R0
    MOV R3,#0x0042
    SUB R1,R3
    JZ R1,parse32_set_bin
    MOV R1,R0
    MOV R3,#0x006F
    SUB R1,R3
    JZ R1,parse32_set_oct
    MOV R1,R0
    MOV R3,#0x004F
    SUB R1,R3
    JZ R1,parse32_set_oct
    JMP parse32_begin_digits
parse32_set_hex:
    MOV R1,#16
    MOV [A3],R1
    ADD A0,#2
    JMP parse32_require_digit
parse32_set_bin:
    MOV R1,#2
    MOV [A3],R1
    ADD A0,#2
    JMP parse32_require_digit
parse32_set_oct:
    MOV R1,#8
    MOV [A3],R1
    ADD A0,#2
    JMP parse32_require_digit
parse32_explicit_prefix:
    MOV R0,[A0]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    MOV R3,#0x0030
    SUB R0,R3
    JZ R0,parse32_explicit_second
    JMP parse32_begin_digits
parse32_explicit_second:
    MOV R0,[A0+1]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    MOV R1,[A3]
    MOV R3,#16
    SUB R1,R3
    JZ R1,parse32_explicit_hex
    MOV R1,[A3]
    MOV R3,#2
    SUB R1,R3
    JZ R1,parse32_explicit_bin
    MOV R1,[A3]
    MOV R3,#8
    SUB R1,R3
    JZ R1,parse32_explicit_oct
    JMP parse32_begin_digits
parse32_explicit_hex:
    MOV R1,R0
    MOV R3,#0x0078
    SUB R1,R3
    JZ R1,parse32_skip_prefix
    MOV R1,R0
    MOV R3,#0x0058
    SUB R1,R3
    JZ R1,parse32_skip_prefix
    JMP parse32_begin_digits
parse32_explicit_bin:
    MOV R1,R0
    MOV R3,#0x0062
    SUB R1,R3
    JZ R1,parse32_skip_prefix
    MOV R1,R0
    MOV R3,#0x0042
    SUB R1,R3
    JZ R1,parse32_skip_prefix
    JMP parse32_begin_digits
parse32_explicit_oct:
    MOV R1,R0
    MOV R3,#0x006F
    SUB R1,R3
    JZ R1,parse32_skip_prefix
    MOV R1,R0
    MOV R3,#0x004F
    SUB R1,R3
    JZ R1,parse32_skip_prefix
    JMP parse32_begin_digits
parse32_skip_prefix:
    ADD A0,#2
parse32_require_digit:
    MOV R0,[A0]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    JZ R0,parse32_invalid
parse32_begin_digits:
    LEA A1,p32_value
    MOV R0,#0
    MOV [A1],R0
    MOV [A1+2],R0
parse32_loop:
    MOV R0,[A0]
    MOV R3,#0x00FF
    NAND R0,R3
    NAND R0,R0
    JZ R0,parse32_success
    CALL A2,hex_nibble
    JZ R1,parse32_digit_decoded
    JMP parse32_invalid
parse32_digit_decoded:
    MOV R3,R0
    MOV R1,[A3]
    MOV R2,R3
    LT R2,R1
    JZ R2,parse32_invalid
    ADD A3,#-2
    MOV [A3],R3
    MOV R2,R1
    MOV R3,#2
    SUB R2,R3
    JZ R2,parse32_mul2
    MOV R2,R1
    MOV R3,#8
    SUB R2,R3
    JZ R2,parse32_mul8
    MOV R2,R1
    MOV R3,#10
    SUB R2,R3
    JZ R2,parse32_mul10_case
    CALL A2,p32_shift1
    CALL A2,p32_shift1
    CALL A2,p32_shift1
    CALL A2,p32_shift1
    JMP parse32_add_digit
parse32_mul8:
    CALL A2,p32_shift1
    CALL A2,p32_shift1
    CALL A2,p32_shift1
    JMP parse32_add_digit
parse32_mul10_case:
    CALL A2,p32_mul10
    JMP parse32_add_digit
parse32_mul2:
    CALL A2,p32_shift1
parse32_add_digit:
    MOV R3,[A3]
    ADD A3,#2
    LEA A1,p32_value
    MOV R0,[A1]
    MOV R2,R0
    ADD R0,R3
    MOV [A1],R0
    MOV R1,R0
    LT R1,R2
    JZ R1,parse32_advance
    MOV R0,[A1+2]
    ADD R0,#1
    MOV [A1+2],R0
parse32_advance:
    ADD A0,#1
    JMP parse32_loop
parse32_success:
    LEA A1,p32_value
    MOV A0,[A1]
    MOV R2,#0
    ADD A3,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2
parse32_invalid:
    MOV A0,#0
    MOV R2,#1
    ADD A3,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

p32_shift1:
    LEA A1,p32_value
    MOV R0,[A1]
    MOV R1,R0
    MOV R2,#0x8000
    LT R1,R2
    MOV R2,#1
    SUB R2,R1
    ADD R0,R0
    MOV [A1],R0
    MOV R0,[A1+2]
    ADD R0,R0
    ADD R0,R2
    MOV [A1+2],R0
    RET A2

p32_mul10:
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,p32_value
    MOV R0,[A1]
    MOV R1,[A1+2]
    LEA A1,p32_tmp
    MOV [A1],R0
    MOV [A1+2],R1
    CALL A2,p32_shift1
    CALL A2,p32_shift1
    CALL A2,p32_shift1
    LEA A1,p32_tmp
    MOV R0,[A1]
    MOV R1,[A1+2]
    MOV R2,R0
    MOV R3,#0x8000
    LT R2,R3
    MOV R3,#1
    SUB R3,R2
    ADD R0,R0
    ADD R1,R1
    ADD R1,R3
    LEA A1,p32_value
    MOV R2,[A1]
    MOV R3,R2
    ADD R2,R0
    MOV [A1],R2
    MOV R0,R2
    LT R0,R3
    MOV R2,[A1+2]
    ADD R2,R1
    ADD R2,R0
    MOV [A1+2],R2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

get_unary:
    ; A0 -> parameter argv table. Return R0=value, R2=status.
    ADD A3,#-4
    MOV [A3],A2
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse16
    MOV A2,[A3]
    ADD A3,#4
    RET A2

get_load_args:
    ; A0=argv pointer table, return A0=U32 length, R1=U16 checksum,
    ; R2=0 success, 1 invalid. Uses existing PARSE32 and PARSE16.
    ADD A3,#-4
    MOV [A3],A2
    MOV A1,A0
    ADD A1,#4
    MOV A1,[A1]
    ADD A3,#-4
    MOV [A3],A1
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse32
    JZ R2,get_load_first_valid
    ADD A3,#4
    MOV R2,#1
    JMP get_load_args_return
get_load_first_valid:
    ADD A3,#-4
    MOV [A3],A0
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse16
    JZ R2,get_load_both_valid
    ADD A3,#8
    MOV R2,#1
    JMP get_load_args_return
get_load_both_valid:
    MOV R1,R0
    MOV A0,[A3]
    ADD A3,#8
    MOV R2,#0
get_load_args_return:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

get_binary:
    ; A0 -> parameter argv table. Return R0=a, R1=b, R2=status.
    ADD A3,#-4
    MOV [A3],A2
    MOV A1,A0
    ADD A1,#4
    MOV A1,[A1]
    ADD A3,#-4
    MOV [A3],A1
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse16
    JZ R2,get_binary_first_ok
    ADD A3,#4
    MOV R2,#1
    JMP get_binary_return
get_binary_first_ok:
    MOV A0,[A3]
    ADD A3,#4
    ADD A3,#-2
    MOV [A3],R0
    MOV R1,#0
    CALL A2,parse16
    JZ R2,get_binary_second_ok
    ADD A3,#2
    MOV R2,#1
    JMP get_binary_return
get_binary_second_ok:
    MOV R1,R0
    MOV R0,[A3]
    ADD A3,#2
    MOV R2,#0
get_binary_return:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print_hex_digit:
    ; Tail-calls console_putc, so caller link in A2 is preserved.
    MOV R1,R0
    MOV R2,#10
    LT R1,R2
    JZ R1,print_hex_letter
    ADD R0,#0x30
    JMP console_putc
print_hex_letter:
    ADD R0,#0x37
    JMP console_putc

print_hex16:
    ; Private canonical fixed-width hex: 0xNNNN.
    ADD A3,#-4
    MOV [A3],A2
    MOV R1,#0x000F
    NAND R1,R0
    NAND R1,R1
    ADD A3,#-2
    MOV [A3],R1
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#0x000F
    NAND R1,R0
    NAND R1,R1
    ADD A3,#-2
    MOV [A3],R1
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#0x000F
    NAND R1,R0
    NAND R1,R1
    ADD A3,#-2
    MOV [A3],R1
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    MOV R1,#0x000F
    NAND R1,R0
    NAND R1,R1
    ADD A3,#-2
    MOV [A3],R1
    MOV R0,#0x0030
    CALL A2,console_putc
    MOV R0,#0x0078
    CALL A2,console_putc
    MOV R0,[A3]
    ADD A3,#2
    CALL A2,print_hex_digit
    MOV R0,[A3]
    ADD A3,#2
    CALL A2,print_hex_digit
    MOV R0,[A3]
    ADD A3,#2
    CALL A2,print_hex_digit
    MOV R0,[A3]
    ADD A3,#2
    CALL A2,print_hex_digit
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print16:
    ; Base ABI 0.7: R0=value, R1=base. Legacy unsigned bases are 2/8/10/16.
    ; If R1 bit15 is set, R0 is interpreted as signed S16; the low 15 bits
    ; carry the base. The entire sign+prefix+digits result is one output batch.
    ; R2=0 success / 1 invalid base. All Base ABI 0.6 calls remain compatible.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R0
    LEA A0,p16_signed_mode
    MOV R2,R1
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,print16_signed_flag
    MOV R2,#0
    MOV [A0],R2
    JMP print16_base_ready
print16_signed_flag:
    MOV R2,#1
    MOV [A0],R2
    MOV R2,#0x7FFF
    NAND R1,R2
    NAND R1,R1
print16_base_ready:
    CALL A2,parse16_validate_base
    JZ R2,print16_base_ok
    ADD A3,#2
    MOV R2,#1
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print16_base_ok:
    CALL A2,console_output_instruction_begin
    MOV R0,[A3]
    LEA A0,p16_signed_mode
    MOV R2,[A0]
    JZ R2,print16_value_ready
    MOV R2,R0
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,print16_emit_minus
    JMP print16_value_ready
print16_emit_minus:
    MOV R0,#0x002D
    CALL A2,console_putc
    MOV R0,[A3]
    MOV R2,#0
    SUB R2,R0
    MOV R0,R2
print16_value_ready:
    ADD A3,#2
    MOV R2,R1
    MOV R3,#16
    SUB R2,R3
    JZ R2,print16_hex
    MOV R2,R1
    MOV R3,#2
    SUB R2,R3
    JZ R2,print16_bin
    MOV R2,R1
    MOV R3,#8
    SUB R2,R3
    JZ R2,print16_oct
    CALL A2,print16_dec
    JMP print16_success
print16_hex:
    CALL A2,print_hex16
    JMP print16_success
print16_bin:
    CALL A2,print16_bin_fixed
    JMP print16_success
print16_oct:
    CALL A2,print16_oct_fixed
print16_success:
    CALL A2,console_output_instruction_end
    MOV R2,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print16_bin_fixed:
    ; 0b + exactly 16 bits. Input R0.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R0
    MOV R0,#0x0030
    CALL A2,console_putc
    MOV R0,#0x0062
    CALL A2,console_putc
    MOV R3,#16
print16_bin_loop:
    MOV R0,[A3]
    MOV R1,R0
    MOV R2,#0x8000
    LT R1,R2
    JZ R1,print16_bin_one
    MOV R0,#0x0030
    CALL A2,console_putc
    JMP print16_bin_shift
print16_bin_one:
    MOV R0,#0x0031
    CALL A2,console_putc
print16_bin_shift:
    MOV R0,[A3]
    ADD R0,R0
    MOV [A3],R0
    ADD R3,#-1
    JZ R3,print16_bin_done
    JMP print16_bin_loop
print16_bin_done:
    ADD A3,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print16_oct_fixed:
    ; 0o + six octal digits. Uses place values, max 7 subtractions per digit.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R0
    MOV R0,#0x0030
    CALL A2,console_putc
    MOV R0,#0x006F
    CALL A2,console_putc
    LEA A0,oct_place_table
print16_oct_place_loop:
    MOV R1,[A0]
    JZ R1,print16_oct_done
    MOV R0,[A3]
    MOV R2,#0
print16_oct_count:
    MOV R3,R0
    LT R3,R1
    JZ R3,print16_oct_sub
    JMP print16_oct_emit
print16_oct_sub:
    SUB R0,R1
    ADD R2,#1
    JMP print16_oct_count
print16_oct_emit:
    MOV [A3],R0
    ADD A3,#-4
    MOV [A3],A0
    MOV R0,R2
    ADD R0,#0x30
    CALL A2,console_putc
    MOV A0,[A3]
    ADD A3,#4
    ADD A0,#2
    JMP print16_oct_place_loop
print16_oct_done:
    ADD A3,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print16_dec:
    ; Unsigned decimal, no leading zeros. Input R0.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R0                 ; remainder
    ADD A3,#-2
    MOV R0,#0
    MOV [A3],R0                 ; started flag
    LEA A0,dec_place_table
print16_dec_place_loop:
    MOV R1,[A0]
    JZ R1,print16_dec_done
    MOV R0,[A3+2]
    MOV R2,#0
print16_dec_count:
    MOV R3,R0
    LT R3,R1
    JZ R3,print16_dec_sub
    JMP print16_dec_maybe_emit
print16_dec_sub:
    SUB R0,R1
    ADD R2,#1
    JMP print16_dec_count
print16_dec_maybe_emit:
    MOV [A3+2],R0
    MOV R3,[A3]
    JZ R3,print16_dec_not_started
    JMP print16_dec_emit
print16_dec_not_started:
    JZ R2,print16_dec_check_ones
    MOV R3,#1
    MOV [A3],R3
    JMP print16_dec_emit
print16_dec_check_ones:
    MOV R3,R1
    ADD R3,#-1
    JZ R3,print16_dec_emit
    ADD A0,#2
    JMP print16_dec_place_loop
print16_dec_emit:
    ADD A3,#-4
    MOV [A3],A0
    MOV R0,R2
    ADD R0,#0x30
    CALL A2,console_putc
    MOV A0,[A3]
    ADD A3,#4
    ADD A0,#2
    JMP print16_dec_place_loop
print16_dec_done:
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print32:
    ; A0=value, R1=base (2,8,10,16). R2=0 success / 1 invalid base.
    ; Non-decimal forms use canonical fixed widths: 32, 11, 8 digits.
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,p32_value
    MOV [A1],A0
    LEA A1,p32_base
    MOV [A1],R1
    CALL A2,parse16_validate_base
    JZ R2,print32_base_ok
    MOV R2,#1
    MOV A2,[A3]
    ADD A3,#4
    RET A2
print32_base_ok:
    CALL A2,console_output_instruction_begin
    LEA A1,p32_digit_count
    MOV R0,#0
    MOV [A1],R0
    LEA A1,p32_base
    MOV R1,[A1]
    MOV R2,R1
    MOV R3,#2
    SUB R2,R3
    JZ R2,print32_fixed_bin
    MOV R2,R1
    MOV R3,#8
    SUB R2,R3
    JZ R2,print32_fixed_oct
    MOV R2,R1
    MOV R3,#16
    SUB R2,R3
    JZ R2,print32_fixed_hex
    MOV R3,#0                 ; decimal variable mode marker
    JMP print32_collect_decimal
print32_fixed_bin:
    MOV R3,#32
    JMP print32_collect_fixed
print32_fixed_oct:
    MOV R3,#11
    JMP print32_collect_fixed
print32_fixed_hex:
    MOV R3,#8
print32_collect_fixed:
    LEA A1,p32_target_count
    MOV [A1],R3
print32_fixed_loop:
    CALL A2,p32_divmod_base
    CALL A2,p32_store_digit
    LEA A1,p32_digit_count
    MOV R0,[A1]
    LEA A1,p32_target_count
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,print32_emit_prefix
    JMP print32_fixed_loop
print32_collect_decimal:
    CALL A2,p32_divmod_base
    CALL A2,p32_store_digit
    LEA A1,p32_value
    MOV R0,[A1]
    JZ R0,print32_dec_check_hi
    JMP print32_collect_decimal
print32_dec_check_hi:
    MOV R0,[A1+2]
    JZ R0,print32_emit_prefix
    JMP print32_collect_decimal
print32_emit_prefix:
    LEA A1,p32_base
    MOV R1,[A1]
    MOV R2,R1
    MOV R3,#10
    SUB R2,R3
    JZ R2,print32_emit_digits
    MOV R0,#0x0030
    CALL A2,console_putc
    LEA A1,p32_base
    MOV R1,[A1]
    MOV R2,R1
    MOV R3,#2
    SUB R2,R3
    JZ R2,print32_prefix_b
    MOV R2,R1
    MOV R3,#8
    SUB R2,R3
    JZ R2,print32_prefix_o
    MOV R0,#0x0078
    CALL A2,console_putc
    JMP print32_emit_digits
print32_prefix_b:
    MOV R0,#0x0062
    CALL A2,console_putc
    JMP print32_emit_digits
print32_prefix_o:
    MOV R0,#0x006F
    CALL A2,console_putc
print32_emit_digits:
    LEA A1,p32_digit_count
    MOV R3,[A1]
print32_emit_loop:
    ADD R3,#-1
    MOV R0,R3
    ADD R0,R0
    LEA A1,p32_digits
    ADD A1,R0
    MOV R0,[A1]
    CALL A2,print_hex_digit
    JZ R3,print32_success
    JMP print32_emit_loop
print32_success:
    CALL A2,console_output_instruction_end
    MOV R2,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2

p32_store_digit:
    ; R0=digit; append as one 16-bit word to p32_digits.
    ADD A3,#-4
    MOV [A3],A1
    MOV R2,R0
    LEA A1,p32_digit_count
    MOV R0,[A1]
    MOV R1,R0
    ADD R1,R1
    LEA A1,p32_digits
    ADD A1,R1
    MOV [A1],R2
    ADD R0,#1
    LEA A1,p32_digit_count
    MOV [A1],R0
    MOV A1,[A3]
    ADD A3,#4
    RET A2

p32_divmod_base:
    ; Divide p32_value unsigned 32-bit by p32_base (2/8/10/16).
    ; Quotient replaces p32_value; remainder returned in R0.
    LEA A1,p32_quot
    MOV R0,#0
    MOV [A1],R0
    MOV [A1+2],R0
    LEA A1,p32_rem
    MOV [A1],R0
    LEA A1,p32_loop_count
    MOV R0,#32
    MOV [A1],R0
p32_div_loop:
    ; Save current input MSB as bit 0/1.
    LEA A1,p32_value
    MOV R0,[A1+2]
    MOV R1,R0
    MOV R2,#0x8000
    LT R1,R2
    MOV R2,#1
    SUB R2,R1
    LEA A1,p32_bit
    MOV [A1],R2
    ; Shift input value left by one.
    LEA A1,p32_value
    MOV R0,[A1]
    MOV R1,R0
    MOV R2,#0x8000
    LT R1,R2
    MOV R2,#1
    SUB R2,R1
    ADD R0,R0
    MOV [A1],R0
    MOV R0,[A1+2]
    ADD R0,R0
    ADD R0,R2
    MOV [A1+2],R0
    ; remainder = remainder*2 + input bit
    LEA A1,p32_rem
    MOV R0,[A1]
    ADD R0,R0
    LEA A1,p32_bit
    MOV R1,[A1]
    ADD R0,R1
    LEA A1,p32_rem
    MOV [A1],R0
    ; quotient <<= 1
    LEA A1,p32_quot
    MOV R0,[A1]
    MOV R1,R0
    MOV R2,#0x8000
    LT R1,R2
    MOV R2,#1
    SUB R2,R1
    ADD R0,R0
    MOV [A1],R0
    MOV R0,[A1+2]
    ADD R0,R0
    ADD R0,R2
    MOV [A1+2],R0
    ; if remainder >= base: remainder -= base; quotient low bit = 1
    LEA A1,p32_rem
    MOV R0,[A1]
    LEA A1,p32_base
    MOV R1,[A1]
    MOV R2,R0
    LT R2,R1
    JZ R2,p32_div_subtract
    JMP p32_div_next
p32_div_subtract:
    SUB R0,R1
    LEA A1,p32_rem
    MOV [A1],R0
    LEA A1,p32_quot
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
p32_div_next:
    LEA A1,p32_loop_count
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    JZ R0,p32_div_done
    JMP p32_div_loop
p32_div_done:
    LEA A1,p32_quot
    MOV R0,[A1]
    MOV R1,[A1+2]
    LEA A1,p32_value
    MOV [A1],R0
    MOV [A1+2],R1
    LEA A1,p32_rem
    MOV R0,[A1]
    RET A2

print_result32:
    ; A0 contains 32-bit result. Shell diagnostic form is fixed hexadecimal.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,msg_result
    CALL A2,puts
    MOV A0,[A3]
    ADD A3,#4
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print_result:
    ; R0 contains result. Shell keeps its diagnostic result format fixed hex.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-2
    MOV [A3],R0
    LEA A0,msg_result
    CALL A2,puts
    MOV R0,[A3]
    ADD A3,#2
    CALL A2,print_hex16
    CALL A2,print_crlf
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print_number_error:
    LEA A0,msg_bad_number
    JMP puts

get_abi_info:
    ; R0=major, R1=minor, R2=Module Format, R3=feature flags.
    ; bit0 byte text, bit1 abstract console, bit2 parameterized 16-bit conversion,
    ; bit3 parameterized 32-bit conversion, bit4 raw stream, bit5 decoded GETKEY,
    ; bit6 common READLINE, bit7 READLINE cursor editing, bit8 PRINT16 signed-mode/output batching.
    MOV R0,#ABI_MAJOR
    MOV R1,#ABI_MINOR
    MOV R2,#MODULE_FMT_VER
    MOV R3,#ABI_FEATURES
    RET A2

; ---------------------------------------------------------------------------
; Core Primitive ABI implementation.
; These routines contain no shell parsing or printing. The fixed gateway page
; above tail-jumps here, so both shell wrappers and machine-code clients share
; exactly the same implementation.
; ---------------------------------------------------------------------------

prim_and:
    NAND R0,R1
    NAND R0,R0
    MOV R2,#0
    RET A2

prim_or:
    NAND R0,R0
    NAND R1,R1
    NAND R0,R1
    MOV R2,#0
    RET A2

prim_xor:
    MOV R2,R0
    NAND R2,R1
    MOV R3,R0
    NAND R3,R2
    NAND R1,R2
    MOV R0,R3
    NAND R0,R1
    MOV R2,#0
    RET A2

prim_not:
    NAND R0,R0
    MOV R2,#0
    RET A2

prim_shl:
    ADD R0,R0
    MOV R2,#0
    RET A2

prim_mul:
    ; Binary shift-and-add, modulo 2^16. O(log2(multiplier)) iterations.
    ; Common operands 0 and 1 use early returns (no stack usage).
    ; R1/R2/R3 are caller-saved, R2=0 on success. A0/A1/A3 preserved.
    JZ R1,prim_mul_zero
    MOV R2,R1
    ADD R2,#-1
    JZ R2,prim_mul_one
    MOV R3,R0
    MOV R0,#0
prim_mul_binary_loop:
    JZ R1,prim_mul_binary_done
    ; R2 = 0 if R1 even, 0xFFFF if R1 odd (no AND opcode required).
    MOV R2,R1
    SHR R2
    ADD R2,R2
    SUB R2,R1
    JZ R2,prim_mul_binary_skip
    ADD R0,R3
prim_mul_binary_skip:
    ADD R3,R3
    SHR R1
    JMP prim_mul_binary_loop
prim_mul_binary_done:
    MOV R2,#0
    RET A2
prim_mul_zero:
    MOV R0,#0
prim_mul_one:
    MOV R2,#0
    RET A2

prim_div:
    ; Fast paths are important for small operands; no stack needed for them.
    JZ R1,prim_div_fast_zero
    MOV R3,R1
    ADD R3,#-1
    JZ R3,prim_div_fast_one
    MOV R3,R0
    LT R3,R1
    JZ R3,prim_div_slow
    MOV R0,#0
prim_div_fast_one:
    MOV R2,#0
    RET A2
prim_div_fast_zero:
    MOV R2,#1
    RET A2
prim_div_slow:
    ; Preserve return address while calling shared binary divide/modulo core.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,prim_udivmod_binary
    MOV A2,[A3]
    ADD A3,#4
    RET A2

prim_mod:
    ; Exact semantics for zero divisor: R0 unchanged, R2=1.
    JZ R1,prim_mod_fast_zero
    MOV R3,R1
    ADD R3,#-1
    JZ R3,prim_mod_fast_one
    MOV R3,R0
    LT R3,R1
    JZ R3,prim_mod_slow
    MOV R2,#0
    RET A2
prim_mod_fast_one:
    MOV R0,#0
    MOV R2,#0
    RET A2
prim_mod_fast_zero:
    MOV R2,#1
    RET A2
prim_mod_slow:
    ; Shared core returns R3=remainder; all address registers restored.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,prim_udivmod_binary
    MOV R0,R3
    MOV A2,[A3]
    ADD A3,#4
    RET A2

prim_udivmod_binary:
    ; Unsigned U16 long division. R0=dividend, R1=divisor.
    ; Return R0=quotient, R3=remainder, R2=status 0/1.
    ; On zero divisor R0 and R3 both equal the original dividend.
    MOV R3,R0
    JZ R1,prim_udivmod_binary_zero
    ; Find largest multiple (divisor * 2^k) <= dividend, without overflow.
    MOV R2,R1
prim_udivmod_align:
    MOV R3,R0
    SHR R3
    LT R3,R2                 ; floor(dividend/2) < scaled divisor?
    JZ R3,prim_udivmod_double
    JMP prim_udivmod_aligned
prim_udivmod_double:
    ADD R2,R2                ; proven no overflow: scaled <= dividend/2
    JMP prim_udivmod_align
prim_udivmod_aligned:
    MOV R3,#0                ; quotient built most-significant bit first
    ADD A3,#-2              ; one local word, restored before return
    MOV [A3],R3             ; initialize saved quotient (R3 is scratch)
prim_udivmod_bit:
    MOV R3,R0
    LT R3,R2                ; remainder < current scaled divisor?
    JZ R3,prim_udivmod_take
    MOV R3,[A3]
    ADD R3,R3
    JMP prim_udivmod_next
prim_udivmod_take:
    SUB R0,R2
    MOV R3,[A3]
    ADD R3,R3
    ADD R3,#1
prim_udivmod_next:
    SHR R2
    MOV [A3],R3
    MOV R3,R2
    LT R3,R1                ; stop after processing the original divisor
    JZ R3,prim_udivmod_bit
    MOV R3,R0               ; original R0 now holds remainder
    MOV R0,[A3]             ; restore accumulated quotient
    ADD A3,#2
    MOV R2,#0
    RET A2
prim_udivmod_binary_zero:
    MOV R2,#1
    RET A2

; ---------------------------------------------------------------------------
; Shell command handlers
; ---------------------------------------------------------------------------

cmd_help:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,msg_help_head
    CALL A2,puts
    LEA A1,command_table
cmd_help_static_loop:
    MOV R0,[A1]
    JZ R0,cmd_help_module_begin
    MOV R0,[A1+8]
    ; Resident descriptors are still compact os-relative offsets.
    ADD A3,#-4
    LEA A0,os_base
    MOV [A3],A0
    MOV [A3],R0
    MOV A0,[A3]
    ADD A3,#4
    CALL A2,puts
    CALL A2,print_crlf
    ADD A1,#DESC_SIZE
    JMP cmd_help_static_loop
cmd_help_module_begin:
    LEA A1,module_table_ptr
    MOV A1,[A1]
cmd_help_module_loop:
    MOV R0,[A1]
    JZ R0,cmd_help_high_test
    JMP cmd_help_nonzero
cmd_help_high_test:
    MOV R0,[A1+2]
    JZ R0,cmd_help_done
cmd_help_nonzero:
    MOV A0,[A1]
    ADD A3,#-4
    MOV [A3],A1
    MOV R0,[A1+6]
    ADD A3,#-2
    MOV [A3],R0
    MOV R3,[A1+4]
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    ADD R3,R3
    LEA A1,dynamic_table_ptr
    MOV A1,[A1]
    ADD A1,R3
cmd_help_local_loop:
    MOV R0,[A3]
    JZ R0,cmd_help_next_module
    MOV A0,A3
    ADD A0,#2
    MOV A0,[A0]
    MOV A0,[A0]
    CALL A2,puts
    MOV R0,#0x20
    CALL A2,console_putc
    MOV A0,A1
    ADD A0,#12
    MOV A0,[A0]
    CALL A2,puts
    CALL A2,print_crlf
    ADD A1,#DYN_DESC_SIZE
    MOV R0,[A3]
    ADD R0,#-1
    MOV [A3],R0
    JMP cmd_help_local_loop
cmd_help_next_module:
    ADD A3,#2
    MOV A1,[A3]
    ADD A3,#4
    ADD A1,#MODULE_REC_SIZE
    JMP cmd_help_module_loop
cmd_help_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_about:
    LEA A0,msg_about
    JMP puts

cmd_linkterm:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,cmd_linkterm_start
    LEA A0,msg_linkterm_active
    CALL A2,puts
    JMP cmd_linkterm_done
cmd_linkterm_start:
    ; Boundary is deliberately emitted through ordinary CONSOLE before LINK owns UART.
    LEA A0,msg_linkterm_ok
    CALL A2,puts
    CALL A2,console_session_reset
    LEA A0,console_backend_link
    MOV R0,#1
    MOV [A0],R0
    CALL A2,link_terminal_begin
    JZ R2,cmd_linkterm_ready
    LEA A0,msg_linkterm_fail
    CALL A2,puts
    JMP cmd_linkterm_done
cmd_linkterm_ready:
    LEA A0,msg_banner
    CALL A2,puts
cmd_linkterm_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_echo:
    ADD A3,#-4
    MOV [A3],A2
    MOV R3,R0
    MOV A1,A0
    JZ R3,cmd_echo_done
cmd_echo_loop:
    MOV A0,[A1]
    CALL A2,puts
    ADD A1,#4
    ADD R3,#-1
    JZ R3,cmd_echo_done
    MOV R0,#0x0020
    CALL A2,console_putc
    JMP cmd_echo_loop
cmd_echo_done:
    CALL A2,print_crlf
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_add:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_add_ok
    CALL A2,print_number_error
    JMP cmd_binary_finish
cmd_add_ok:
    ADD R0,R1
    CALL A2,print_result
    JMP cmd_binary_finish

cmd_sub:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_sub_ok
    CALL A2,print_number_error
    JMP cmd_binary_finish
cmd_sub_ok:
    SUB R0,R1
    CALL A2,print_result
    JMP cmd_binary_finish

cmd_nand:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_nand_ok
    CALL A2,print_number_error
    JMP cmd_binary_finish
cmd_nand_ok:
    NAND R0,R1
    CALL A2,print_result
    JMP cmd_binary_finish

cmd_and:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_and_ok
    CALL A2,print_number_error
    JMP cmd_binary_finish
cmd_and_ok:
    CALL A2,abi_and
    CALL A2,print_result
    JMP cmd_binary_finish

cmd_or:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_or_ok
    CALL A2,print_number_error
    JMP cmd_binary_finish
cmd_or_ok:
    CALL A2,abi_or
    CALL A2,print_result
    JMP cmd_binary_finish

cmd_xor:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_xor_ok
    CALL A2,print_number_error
    JMP cmd_binary_finish
cmd_xor_ok:
    CALL A2,abi_xor
    CALL A2,print_result
    JMP cmd_binary_finish

cmd_mul:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_mul_ok
    CALL A2,print_number_error
    JMP cmd_binary_finish
cmd_mul_ok:
    CALL A2,abi_mul
    CALL A2,print_result
    JMP cmd_binary_finish

cmd_div:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_div_parse_ok
    CALL A2,print_number_error
    JMP cmd_binary_finish
cmd_div_parse_ok:
    CALL A2,abi_div
    JZ R2,cmd_div_result
    LEA A0,msg_div_zero
    CALL A2,puts
    JMP cmd_binary_finish
cmd_div_result:
    CALL A2,print_result
    JMP cmd_binary_finish

cmd_mod:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_mod_parse_ok
    CALL A2,print_number_error
    JMP cmd_binary_finish
cmd_mod_parse_ok:
    CALL A2,abi_mod
    JZ R2,cmd_mod_result
    LEA A0,msg_div_zero
    CALL A2,puts
    JMP cmd_binary_finish
cmd_mod_result:
    CALL A2,print_result
    JMP cmd_binary_finish

cmd_print:
    ; PRINT <value> <base>. Value uses normal autodetect syntax; base is numeric.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_binary
    JZ R2,cmd_print_args_ok
    CALL A2,print_number_error
    JMP cmd_print_finish
cmd_print_args_ok:
    ; R0=value, R1=base.
    CALL A2,abi_print16
    JZ R2,cmd_print_ok
    LEA A0,msg_bad_base
    CALL A2,puts
    JMP cmd_print_finish
cmd_print_ok:
    CALL A2,print_crlf
cmd_print_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_parse:
    ; PARSE <text> <base>. Base may be 0 for autodetect.
    ADD A3,#-4
    MOV [A3],A2
    ; Save argv pointer.
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,A0
    ADD A1,#4
    MOV A0,[A1]
    MOV R1,#0
    CALL A2,parse16             ; parse base token itself
    JZ R2,cmd_parse_base_token_ok
    ADD A3,#4
    CALL A2,print_number_error
    JMP cmd_parse_finish
cmd_parse_base_token_ok:
    ; base 0 is allowed for autodetect; otherwise it must be 2/8/10/16.
    MOV R1,R0
    JZ R1,cmd_parse_base_valid
    CALL A2,parse16_validate_base
    JZ R2,cmd_parse_base_valid
    ADD A3,#4
    LEA A0,msg_bad_base
    CALL A2,puts
    JMP cmd_parse_finish
cmd_parse_base_valid:
    MOV R1,R0                   ; requested base (validation preserves R0)
    MOV A0,[A3]
    MOV A0,[A0]                 ; text argument
    ADD A3,#4
    CALL A2,abi_parse16
    JZ R2,cmd_parse_value_ok
    LEA A0,msg_bad_number
    CALL A2,puts
    JMP cmd_parse_finish
cmd_parse_value_ok:
    CALL A2,print_result
cmd_parse_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_print32:
    ; PRINT32 <value> <base>. Value uses 32-bit autodetect syntax.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,A0
    ADD A1,#4
    MOV A0,[A1]
    MOV R1,#0
    CALL A2,parse16
    JZ R2,cmd_print32_base_token_ok
    ADD A3,#4
    CALL A2,print_number_error
    JMP cmd_print32_finish
cmd_print32_base_token_ok:
    MOV R1,R0
    CALL A2,parse16_validate_base
    JZ R2,cmd_print32_base_valid
    ADD A3,#4
    LEA A0,msg_bad_base
    CALL A2,puts
    JMP cmd_print32_finish
cmd_print32_base_valid:
    ADD A3,#-2
    MOV [A3],R0               ; target output base
    MOV R1,[A3]               ; preserve target base while retrieving argv pointer
    ADD A3,#2
    MOV A0,[A3]
    ADD A3,#-2
    MOV [A3],R1
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse32
    JZ R2,cmd_print32_value_ok
    ADD A3,#6
    LEA A0,msg_bad_number
    CALL A2,puts
    JMP cmd_print32_finish
cmd_print32_value_ok:
    MOV R1,[A3]
    ADD A3,#2
    ADD A3,#4
    CALL A2,abi_print32
    JZ R2,cmd_print32_output_ok
    LEA A0,msg_bad_base
    CALL A2,puts
    JMP cmd_print32_finish
cmd_print32_output_ok:
    CALL A2,print_crlf
cmd_print32_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_parse32:
    ; PARSE32 <text> <base>. Base may be 0 for autodetect.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,A0
    ADD A1,#4
    MOV A0,[A1]
    MOV R1,#0
    CALL A2,parse16
    JZ R2,cmd_parse32_base_token_ok
    ADD A3,#4
    CALL A2,print_number_error
    JMP cmd_parse32_finish
cmd_parse32_base_token_ok:
    MOV R1,R0
    JZ R1,cmd_parse32_base_valid
    CALL A2,parse16_validate_base
    JZ R2,cmd_parse32_base_valid
    ADD A3,#4
    LEA A0,msg_bad_base
    CALL A2,puts
    JMP cmd_parse32_finish
cmd_parse32_base_valid:
    MOV R1,R0
    MOV A0,[A3]
    MOV A0,[A0]
    ADD A3,#4
    CALL A2,abi_parse32
    JZ R2,cmd_parse32_value_ok
    LEA A0,msg_bad_number
    CALL A2,puts
    JMP cmd_parse32_finish
cmd_parse32_value_ok:
    CALL A2,print_result32
cmd_parse32_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_binary_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_not:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_unary
    JZ R2,cmd_not_ok
    CALL A2,print_number_error
    JMP cmd_unary_finish
cmd_not_ok:
    CALL A2,abi_not
    CALL A2,print_result
    JMP cmd_unary_finish

cmd_shl:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_unary
    JZ R2,cmd_shl_ok
    CALL A2,print_number_error
    JMP cmd_unary_finish
cmd_shl_ok:
    CALL A2,abi_shl
    CALL A2,print_result
    JMP cmd_unary_finish

cmd_unary_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Dynamic Memory Extension ABI v0.1 information service.
; R0=major, R1=minor, R2=feature flags, R3=(max_pools<<8)|max_blocks.
; Feature bits: bit0 arena alloc, bit1 mark/release, bit2 reset,
; bit3 fixed-size pools, bit4 individual pool FREE with validation.
memabi_get_info:
    MOV R0,#MEMABI_MAJOR
    MOV R1,#MEMABI_MINOR
    MOV R2,#MEMABI_FEATURES
    MOV R3,#0x0840
    RET A2

; ---------------------------------------------------------------------------
; Dynamic Memory v0.3.0 RC1 - arena + fixed-size pool core + Memory ABI v0.1
;
; Memory order inside the platform MODULE region:
;   module images grow upward from module_next_addr
;   transient arena grows downward from arena_limit_addr
;   persistent fixed-size pools occupy [arena_limit_addr, platform_module_limit)
;
; Pool policy (RC1):
; - up to POOL_MAX_POOLS pools, each up to POOL_MAX_BLOCKS blocks
; - block size is rounded up to 4 bytes
; - pool block allocation/free is tracked in OS-owned state words; user blocks
;   contain no allocator metadata
; - CREATE/DESTROY require an empty transient arena and no active MARKs
; - pool destruction is LIFO and is refused while any block is allocated
; - no general-purpose heap and no arbitrary-sized individual FREE exists
;
; The core remains outside Base ABI 0.7. Dynamic Memory Extension ABI v0.1
; publishes fixed gateways while DMEM and POOL remain diagnostic shell surfaces.
; ---------------------------------------------------------------------------

addr_sub_u16:
    ; A0 -= unsigned R0. ADDA_R sign-extends a register, therefore values
    ; >= 0x8000 are split into 0x8000 plus a <=0x7FFF remainder.
    MOV R1,R0
    MOV R2,#0x8000
    MOV R3,R1
    LT R3,R2
    JZ R3,addr_sub_u16_high
addr_sub_u16_low:
    MOV R2,#0
    SUB R2,R1
    ADD A0,R2
    RET A2
addr_sub_u16_high:
    ADD A0,#-16384
    ADD A0,#-16384
    MOV R2,#0x8000
    SUB R1,R2
    MOV R2,#0
    SUB R2,R1
    ADD A0,R2
    RET A2

align4_u16:
    ; Input R0=requested bytes. Output R0=aligned bytes, R2=0 success / 1 bad.
    JZ R0,align4_u16_bad
    MOV R1,#65532
    MOV R2,R1
    LT R2,R0
    JZ R2,align4_u16_size_ok
    JMP align4_u16_bad
align4_u16_size_ok:
    MOV R1,R0
    MOV R2,R0
    MOV R3,#3
    NAND R2,R3
    NAND R2,R2
    JZ R2,align4_u16_done
    MOV R3,#4
    SUB R3,R2
    ADD R1,R3
align4_u16_done:
    MOV R0,R1
    MOV R2,#0
    RET A2
align4_u16_bad:
    MOV R0,#0
    MOV R2,#1
    RET A2

arena_alloc:
    ; Input R0=requested bytes (1..65532).
    ; Output A0=allocated base and R2=0 on success.
    ; R2=1 invalid size, R2=2 insufficient contiguous space.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,align4_u16
    JZ R2,arena_alloc_size_ok
    JMP arena_alloc_bad_size
arena_alloc_size_ok:
    MOV R1,R0
    LEA A0,arena_next_addr
    MOV A0,[A0]
    MOV R0,R1
    CALL A2,addr_sub_u16
    ; Reject if candidate < module_next_addr. Equality is safe.
    LEA A1,module_next_addr
    MOV A1,[A1]
    CALL A2,addr_lt
    JZ R0,arena_alloc_commit
    MOV A0,#0
    MOV R2,#2
    JMP arena_alloc_finish
arena_alloc_commit:
    LEA A1,arena_next_addr
    MOV [A1],A0
    MOV R2,#0
    JMP arena_alloc_finish
arena_alloc_bad_size:
    MOV A0,#0
    MOV R2,#1
arena_alloc_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

arena_mark_push:
    ; Output A0=current arena frontier, R2=0. R2=1 if mark stack full.
    LEA A0,arena_mark_count
    MOV R0,[A0]
    MOV R1,#ARENA_MAX_MARKS
    MOV R2,R0
    LT R2,R1
    JZ R2,arena_mark_push_full
    MOV R1,R0
    ADD R1,R1
    ADD R1,R1
    LEA A1,arena_mark_table
    ADD A1,R1
    LEA A0,arena_next_addr
    MOV A0,[A0]
    MOV [A1],A0
    LEA A1,arena_mark_count
    MOV R0,[A1]
    ADD R0,#1
    MOV [A1],R0
    MOV R2,#0
    RET A2
arena_mark_push_full:
    MOV A0,#0
    MOV R2,#1
    RET A2

arena_release_last:
    ; Strict LIFO release. Output A0=restored frontier, R2=0.
    ; R2=1 if there is no active mark; R2=2 if internal state is corrupt.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,arena_mark_count
    MOV R0,[A0]
    JZ R0,arena_release_none
    ADD R0,#-1
    MOV [A0],R0
    MOV R1,R0
    ADD R1,R1
    ADD R1,R1
    LEA A1,arena_mark_table
    ADD A1,R1
    MOV A0,[A1]
    ; Defensive invariant: stored mark >= current frontier and <= arena limit.
    ADD A3,#-4
    MOV [A3],A0
    LEA A1,arena_next_addr
    MOV A1,[A1]
    MOV A0,A1
    MOV A1,[A3]
    CALL A2,addr_le
    JZ R0,arena_release_corrupt
    MOV A0,[A3]
    LEA A1,arena_limit_addr
    MOV A1,[A1]
    CALL A2,addr_le
    JZ R0,arena_release_corrupt
    MOV A0,[A3]
    ADD A3,#4
    LEA A1,arena_next_addr
    MOV [A1],A0
    ; Clear consumed mark entry.
    LEA A1,arena_mark_count
    MOV R0,[A1]
    MOV R1,R0
    ADD R1,R1
    ADD R1,R1
    LEA A1,arena_mark_table
    ADD A1,R1
    MOV R0,#0
    MOV [A1],R0
    MOV [A1+2],R0
    MOV R2,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2
arena_release_corrupt:
    ADD A3,#4
    ; Fail closed: reset mark stack only; do not move arena frontier.
    LEA A0,arena_mark_count
    MOV R0,#0
    MOV [A0],R0
    MOV A0,#0
    MOV R2,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2
arena_release_none:
    MOV A0,#0
    MOV R2,#1
    MOV A2,[A3]
    ADD A3,#4
    RET A2

arena_reset:
    ; Reset only the transient arena. Persistent pools remain reserved.
    LEA A0,arena_limit_addr
    MOV A0,[A0]
    LEA A1,arena_next_addr
    MOV [A1],A0
    MOV R0,#0
    LEA A1,arena_mark_count
    MOV [A1],R0
    LEA A1,arena_mark_table
    MOV R1,#32
arena_reset_clear_loop:
    MOV [A1],R0
    ADD A1,#2
    ADD R1,#-1
    JZ R1,arena_reset_done
    JMP arena_reset_clear_loop
arena_reset_done:
    MOV R2,#0
    RET A2

addr_eq:
    ; Return R0=1 iff A0 == A1, preserving A0/A1.
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    ADD A2,#4
    MOV [A2],A1
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    SUB R0,R1
    JZ R0,addr_eq_high
    MOV R0,#0
    JMP addr_eq_done
addr_eq_high:
    MOV R0,[A3+6]
    MOV R1,[A3+10]
    SUB R0,R1
    JZ R0,addr_eq_yes
    MOV R0,#0
    JMP addr_eq_done
addr_eq_yes:
    MOV R0,#1
addr_eq_done:
    MOV A2,[A3]
    ADD A3,#12
    RET A2

pool_record_ptr:
    ; R0=id -> A0=&pool_table[id]. POOL_REC_SIZE is 16 bytes.
    MOV R1,R0
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    LEA A0,pool_table
    ADD A0,R1
    RET A2

pool_state_ptr:
    ; R0=id -> A0=&pool_state_table[id][0], 64 words = 128 bytes per pool.
    MOV R1,R0
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    LEA A0,pool_state_table
    ADD A0,R1
    RET A2

pool_validate_id:
    ; R0=id -> R2=0 valid, R2=1 invalid.
    LEA A0,pool_count
    MOV R1,[A0]
    MOV R2,R0
    LT R2,R1
    JZ R2,pool_validate_id_bad
    MOV R2,#0
    RET A2
pool_validate_id_bad:
    MOV R2,#1
    RET A2

pool_arena_idle:
    ; R2=0 only when no transient arena allocation/mark is live.
    LEA A0,arena_mark_count
    MOV R0,[A0]
    JZ R0,pool_arena_idle_compare
    MOV R2,#1
    RET A2
pool_arena_idle_compare:
    LEA A0,arena_next_addr
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A0,arena_limit_addr
    MOV R2,[A0]
    SUB R0,R2
    JZ R0,pool_arena_idle_high
    MOV R2,#1
    RET A2
pool_arena_idle_high:
    MOV R2,[A0+2]
    SUB R1,R2
    JZ R1,pool_arena_idle_yes
    MOV R2,#1
    RET A2
pool_arena_idle_yes:
    MOV R2,#0
    RET A2

pool_clear_state_id:
    ; R0=id. Clears all 64 state words for that pool.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,pool_state_ptr
    MOV R1,#POOL_MAX_BLOCKS
    MOV R2,#0
pool_clear_state_loop:
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JZ R1,pool_clear_state_done
    JMP pool_clear_state_loop
pool_clear_state_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

pool_clear_record_id:
    ; R0=id. Clears one 16-byte pool record.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,pool_record_ptr
    MOV R1,#8
    MOV R2,#0
pool_clear_record_loop:
    MOV [A0],R2
    ADD A0,#2
    ADD R1,#-1
    JZ R1,pool_clear_record_done
    JMP pool_clear_record_loop
pool_clear_record_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

pool_create:
    ; Input R0=requested block bytes, R1=block count.
    ; Success: R0=id, A0=pool base, R2=0.
    ; Errors: 1=size, 2=count, 3=no pool slots, 4=arena busy, 5=no space.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,pool_tmp_count
    MOV [A0],R1
    CALL A2,align4_u16
    JZ R2,pool_create_size_ok
    MOV R2,#1
    JMP pool_create_fail
pool_create_size_ok:
    LEA A0,pool_tmp_size
    MOV [A0],R0
    LEA A0,pool_tmp_count
    MOV R1,[A0]
    JZ R1,pool_create_bad_count
    MOV R2,#POOL_MAX_BLOCKS
    MOV R3,R2
    LT R3,R1
    JZ R3,pool_create_count_ok
    JMP pool_create_bad_count
pool_create_count_ok:
    LEA A0,pool_count
    MOV R0,[A0]
    MOV R1,#POOL_MAX_POOLS
    MOV R2,R0
    LT R2,R1
    JZ R2,pool_create_slots
    LEA A0,pool_tmp_id
    MOV [A0],R0
    CALL A2,pool_arena_idle
    JZ R2,pool_create_idle_ok
    MOV R2,#4
    JMP pool_create_fail
pool_create_idle_ok:
    LEA A0,arena_limit_addr
    MOV A0,[A0]
    LEA A1,pool_tmp_old_limit
    MOV [A1],A0
    LEA A1,pool_tmp_count
    MOV R0,[A1]
    LEA A1,pool_tmp_loop
    MOV [A1],R0
pool_create_alloc_loop:
    LEA A0,pool_tmp_size
    MOV R0,[A0]
    CALL A2,arena_alloc
    JZ R2,pool_create_alloc_ok
    ; Roll back the entire attempted reservation.
    LEA A0,pool_tmp_old_limit
    MOV A0,[A0]
    LEA A1,arena_next_addr
    MOV [A1],A0
    MOV R2,#5
    JMP pool_create_fail
pool_create_alloc_ok:
    LEA A0,pool_tmp_loop
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JZ R0,pool_create_commit
    JMP pool_create_alloc_loop
pool_create_commit:
    LEA A0,arena_next_addr
    MOV A0,[A0]
    LEA A1,pool_tmp_base
    MOV [A1],A0
    LEA A1,arena_limit_addr
    MOV [A1],A0
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_clear_state_id
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    LEA A1,pool_tmp_base
    MOV A1,[A1]
    MOV [A0],A1
    LEA A1,pool_tmp_old_limit
    MOV A1,[A1]
    ADD A0,#4
    MOV [A0],A1
    ADD A0,#-4
    LEA A1,pool_tmp_size
    MOV R1,[A1]
    MOV [A0+8],R1
    LEA A1,pool_tmp_count
    MOV R1,[A1]
    MOV [A0+10],R1
    MOV [A0+12],R1
    MOV R1,#0
    MOV [A0+14],R1
    LEA A0,pool_count
    MOV R1,[A0]
    ADD R1,#1
    MOV [A0],R1
    LEA A0,pool_tmp_base
    MOV A0,[A0]
    LEA A1,pool_tmp_id
    MOV R0,[A1]
    MOV R2,#0
    JMP pool_create_done
pool_create_bad_count:
    MOV R2,#2
    JMP pool_create_fail
pool_create_slots:
    MOV R2,#3
pool_create_fail:
    MOV A0,#0
    MOV R0,#0
pool_create_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

pool_get:
    ; Input R0=id. Success A0=block address, R2=0.
    ; Errors: 1=id, 2=empty, 3=internal state.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,pool_tmp_id
    MOV [A0],R0
    CALL A2,pool_validate_id
    JZ R2,pool_get_id_ok
    MOV R2,#1
    JMP pool_get_fail
pool_get_id_ok:
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R1,[A0+12]
    JZ R1,pool_get_empty
    MOV R1,[A0+8]
    LEA A1,pool_tmp_size
    MOV [A1],R1
    MOV R1,[A0+10]
    LEA A1,pool_tmp_capacity
    MOV [A1],R1
    MOV A1,[A0]
    LEA A0,pool_tmp_base
    MOV [A0],A1
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_state_ptr
    MOV R3,#0
pool_get_scan:
    LEA A1,pool_tmp_capacity
    MOV R2,[A1]
    MOV R1,R3
    LT R1,R2
    JZ R1,pool_get_state_error
    MOV R1,[A0]
    JZ R1,pool_get_found
    ADD A0,#2
    ADD R3,#1
    JMP pool_get_scan
pool_get_found:
    MOV R1,#1
    MOV [A0],R1
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R1,[A0+12]
    ADD R1,#-1
    MOV [A0+12],R1
    LEA A0,pool_tmp_base
    MOV A0,[A0]
    LEA A1,pool_tmp_size
    MOV R0,[A1]
pool_get_addr_loop:
    JZ R3,pool_get_ok
    CALL A2,addr_add_u16
    ADD R3,#-1
    JMP pool_get_addr_loop
pool_get_ok:
    MOV R2,#0
    JMP pool_get_done
pool_get_empty:
    MOV R2,#2
    JMP pool_get_fail
pool_get_state_error:
    MOV R2,#3
pool_get_fail:
    MOV A0,#0
pool_get_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

pool_free:
    ; Input R0=id, A0=block address. Success R2=0.
    ; Errors: 1=id, 2=invalid pointer, 3=double free, 4=internal state.
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,pool_tmp_id
    MOV [A1],R0
    LEA A1,pool_tmp_ptr
    MOV [A1],A0
    CALL A2,pool_validate_id
    JZ R2,pool_free_id_ok
    MOV R2,#1
    JMP pool_free_fail
pool_free_id_ok:
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R1,[A0+8]
    LEA A1,pool_tmp_size
    MOV [A1],R1
    MOV R1,[A0+10]
    LEA A1,pool_tmp_capacity
    MOV [A1],R1
    MOV A1,[A0]
    LEA A0,pool_tmp_base
    MOV [A0],A1
    MOV A0,A1
    MOV R3,#0
pool_free_scan:
    LEA A1,pool_tmp_capacity
    MOV R2,[A1]
    MOV R1,R3
    LT R1,R2
    JZ R1,pool_free_bad_ptr
    LEA A1,pool_tmp_ptr
    MOV A1,[A1]
    CALL A2,addr_eq
    JZ R0,pool_free_advance
    ; Exact block start found. Check allocation state.
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_state_ptr
    MOV R1,R3
    ADD R1,R1
    ADD A0,R1
    MOV R1,[A0]
    JZ R1,pool_free_double
    ADD R1,#-1
    JZ R1,pool_free_state_ok
    MOV R2,#4
    JMP pool_free_fail
pool_free_state_ok:
    ; Validate free_count before mutating either metadata structure.
    LEA A0,pool_tmp_index
    MOV [A0],R3
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R1,[A0+12]
    ADD R1,#1
    MOV R2,[A0+10]
    MOV R3,R2
    LT R3,R1
    JZ R3,pool_free_commit_count
    ; free_count would exceed capacity: fail closed without freeing the block.
    MOV R2,#4
    JMP pool_free_fail
pool_free_commit_count:
    MOV [A0+12],R1
    ; Recompute state entry and clear it only after all checks pass.
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_state_ptr
    LEA A1,pool_tmp_index
    MOV R1,[A1]
    ADD R1,R1
    ADD A0,R1
    MOV R1,#0
    MOV [A0],R1
    LEA A0,pool_tmp_ptr
    MOV A0,[A0]
    MOV R2,#0
    JMP pool_free_done
pool_free_advance:
    ; Reload candidate block address from base + (index+1)*size.
    ADD R3,#1
    LEA A0,pool_tmp_base
    MOV A0,[A0]
    LEA A1,pool_tmp_size
    MOV R0,[A1]
    MOV R1,R3
pool_free_rebuild_addr:
    JZ R1,pool_free_scan
    CALL A2,addr_add_u16
    ADD R1,#-1
    JMP pool_free_rebuild_addr
pool_free_bad_ptr:
    MOV R2,#2
    JMP pool_free_fail
pool_free_double:
    MOV R2,#3
pool_free_fail:
    MOV A0,#0
pool_free_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

pool_destroy:
    ; Input R0=id. Success A0=restored arena limit, R2=0.
    ; Errors: 1=id, 2=not last, 3=arena busy, 4=pool has live blocks.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,pool_tmp_id
    MOV [A0],R0
    CALL A2,pool_validate_id
    JZ R2,pool_destroy_id_ok
    MOV R2,#1
    JMP pool_destroy_fail
pool_destroy_id_ok:
    LEA A0,pool_count
    MOV R1,[A0]
    ADD R1,#-1
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    SUB R1,R0
    JZ R1,pool_destroy_order_ok
    MOV R2,#2
    JMP pool_destroy_fail
pool_destroy_order_ok:
    CALL A2,pool_arena_idle
    JZ R2,pool_destroy_idle_ok
    MOV R2,#3
    JMP pool_destroy_fail
pool_destroy_idle_ok:
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R1,[A0+10]
    MOV R2,[A0+12]
    SUB R1,R2
    JZ R1,pool_destroy_free_ok
    MOV R2,#4
    JMP pool_destroy_fail
pool_destroy_free_ok:
    ADD A0,#4
    MOV A1,[A0]
    LEA A0,pool_tmp_old_limit
    MOV [A0],A1
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_clear_state_id
    LEA A0,pool_tmp_id
    MOV R0,[A0]
    CALL A2,pool_clear_record_id
    LEA A0,pool_count
    MOV R1,[A0]
    ADD R1,#-1
    MOV [A0],R1
    LEA A0,pool_tmp_old_limit
    MOV A0,[A0]
    LEA A1,arena_limit_addr
    MOV [A1],A0
    LEA A1,arena_next_addr
    MOV [A1],A0
    MOV R2,#0
    JMP pool_destroy_done
pool_destroy_fail:
    MOV A0,#0
pool_destroy_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_dmem:
    ; Diagnostic surface:
    ;   DMEM STAT | ALLOC <bytes> | MARK | RELEASE | RESET
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,dmem_argc
    MOV [A1],R0
    LEA A1,dmem_argv
    MOV [A1],A0
    MOV A0,[A0]
    CALL A2,uppercase_ascii

    LEA A0,dmem_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_dmem_stat_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_dmem_stat
    LEA A0,dmem_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_dmem_alloc_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_dmem_alloc
    LEA A0,dmem_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_dmem_mark_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_dmem_mark
    LEA A0,dmem_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_dmem_release_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_dmem_release
    LEA A0,dmem_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_dmem_reset_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_dmem_reset
    LEA A0,msg_dmem_command
    CALL A2,puts
    JMP cmd_dmem_finish

cmd_dmem_require_one:
    LEA A0,dmem_argc
    MOV R0,[A0]
    ADD R0,#-1
    RET A2

cmd_dmem_stat:
    CALL A2,cmd_dmem_require_one
    JZ R0,cmd_dmem_stat_ok
    JMP cmd_dmem_args
cmd_dmem_stat_ok:
    LEA A0,msg_dmem_module
    CALL A2,puts
    LEA A0,module_next_addr
    MOV A0,[A0]
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    LEA A0,msg_dmem_arena
    CALL A2,puts
    LEA A0,arena_next_addr
    MOV A0,[A0]
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    LEA A0,msg_dmem_limit
    CALL A2,puts
    LEA A0,arena_limit_addr
    MOV A0,[A0]
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    LEA A0,msg_dmem_marks
    CALL A2,puts
    LEA A0,arena_mark_count
    MOV R0,[A0]
    CALL A2,print_hex16
    CALL A2,print_crlf
    JMP cmd_dmem_finish

cmd_dmem_alloc:
    LEA A0,dmem_argc
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,cmd_dmem_alloc_args_ok
    JMP cmd_dmem_args
cmd_dmem_alloc_args_ok:
    LEA A0,dmem_argv
    MOV A0,[A0]
    ADD A0,#4
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse16
    JZ R2,cmd_dmem_alloc_parsed
    LEA A0,msg_dmem_size
    CALL A2,puts
    JMP cmd_dmem_finish
cmd_dmem_alloc_parsed:
    CALL A2,arena_alloc
    JZ R2,cmd_dmem_alloc_ok
    ADD R2,#-1
    JZ R2,cmd_dmem_alloc_bad_size
    LEA A0,msg_dmem_space
    CALL A2,puts
    JMP cmd_dmem_finish
cmd_dmem_alloc_bad_size:
    LEA A0,msg_dmem_size
    CALL A2,puts
    JMP cmd_dmem_finish
cmd_dmem_alloc_ok:
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,msg_dmem_alloc_ok
    CALL A2,puts
    MOV A0,[A3]
    ADD A3,#4
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    JMP cmd_dmem_finish

cmd_dmem_mark:
    CALL A2,cmd_dmem_require_one
    JZ R0,cmd_dmem_mark_args_ok
    JMP cmd_dmem_args
cmd_dmem_mark_args_ok:
    CALL A2,arena_mark_push
    JZ R2,cmd_dmem_mark_ok
    LEA A0,msg_dmem_marks_full
    CALL A2,puts
    JMP cmd_dmem_finish
cmd_dmem_mark_ok:
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,msg_dmem_mark_ok
    CALL A2,puts
    MOV A0,[A3]
    ADD A3,#4
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    JMP cmd_dmem_finish

cmd_dmem_release:
    CALL A2,cmd_dmem_require_one
    JZ R0,cmd_dmem_release_args_ok
    JMP cmd_dmem_args
cmd_dmem_release_args_ok:
    CALL A2,arena_release_last
    JZ R2,cmd_dmem_release_ok
    ADD R2,#-1
    JZ R2,cmd_dmem_release_none
    LEA A0,msg_dmem_corrupt
    CALL A2,puts
    JMP cmd_dmem_finish
cmd_dmem_release_none:
    LEA A0,msg_dmem_no_mark
    CALL A2,puts
    JMP cmd_dmem_finish
cmd_dmem_release_ok:
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,msg_dmem_release_ok
    CALL A2,puts
    MOV A0,[A3]
    ADD A3,#4
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    JMP cmd_dmem_finish

cmd_dmem_reset:
    CALL A2,cmd_dmem_require_one
    JZ R0,cmd_dmem_reset_args_ok
    JMP cmd_dmem_args
cmd_dmem_reset_args_ok:
    CALL A2,arena_reset
    LEA A0,msg_dmem_reset_ok
    CALL A2,puts
    JMP cmd_dmem_finish

cmd_dmem_args:
    LEA A0,msg_dmem_usage
    CALL A2,puts
cmd_dmem_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_pool:
    ; Diagnostic surface:
    ;   POOL STAT [id]
    ;   POOL CREATE <block-bytes> <count>
    ;   POOL GET <id>
    ;   POOL FREE <id> <addr>
    ;   POOL DESTROY <id>
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,pool_argc
    MOV [A1],R0
    LEA A1,pool_argv
    MOV [A1],A0
    MOV A0,[A0]
    CALL A2,uppercase_ascii
    LEA A0,pool_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_pool_stat_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_pool_stat
    LEA A0,pool_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_pool_create_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_pool_create
    LEA A0,pool_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_pool_get_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_pool_get
    LEA A0,pool_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_pool_free_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_pool_free
    LEA A0,pool_argv
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,name_pool_destroy_sub
    CALL A2,strcmp_bytes
    JZ R0,cmd_pool_destroy
    LEA A0,msg_pool_command
    CALL A2,puts
    JMP cmd_pool_finish

cmd_pool_parse_id_token1:
    ; Parse argv[1] as U16 id. R0=id, R2=status.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,pool_argv
    MOV A0,[A0]
    ADD A0,#4
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse16
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_pool_stat:
    LEA A0,pool_argc
    MOV R0,[A0]
    ADD R0,#-1
    JZ R0,cmd_pool_stat_all
    LEA A0,pool_argc
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,cmd_pool_stat_one
    JMP cmd_pool_args
cmd_pool_stat_all:
    LEA A0,msg_pool_count
    CALL A2,puts
    LEA A0,pool_count
    MOV R0,[A0]
    CALL A2,print_hex16
    CALL A2,print_crlf
    LEA A0,msg_pool_limit
    CALL A2,puts
    LEA A0,arena_limit_addr
    MOV A0,[A0]
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    JMP cmd_pool_finish
cmd_pool_stat_one:
    CALL A2,cmd_pool_parse_id_token1
    JZ R2,cmd_pool_stat_id_parsed
    JMP cmd_pool_id_error
cmd_pool_stat_id_parsed:
    LEA A0,pool_cmd_id
    MOV [A0],R0
    CALL A2,pool_validate_id
    JZ R2,cmd_pool_stat_valid
    JMP cmd_pool_id_error
cmd_pool_stat_valid:
    LEA A0,msg_pool_id
    CALL A2,puts
    LEA A0,pool_cmd_id
    MOV R0,[A0]
    CALL A2,print_hex16
    LEA A0,msg_pool_base
    CALL A2,puts
    LEA A0,pool_cmd_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV A0,[A0]
    MOV R1,#16
    CALL A2,print32
    LEA A0,msg_pool_block
    CALL A2,puts
    LEA A0,pool_cmd_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R0,[A0+8]
    CALL A2,print_hex16
    LEA A0,msg_pool_capacity
    CALL A2,puts
    LEA A0,pool_cmd_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R0,[A0+10]
    CALL A2,print_hex16
    LEA A0,msg_pool_free_count
    CALL A2,puts
    LEA A0,pool_cmd_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R0,[A0+12]
    CALL A2,print_hex16
    CALL A2,print_crlf
    JMP cmd_pool_finish

cmd_pool_create:
    LEA A0,pool_argc
    MOV R0,[A0]
    ADD R0,#-3
    JZ R0,cmd_pool_create_args_ok
    JMP cmd_pool_args
cmd_pool_create_args_ok:
    LEA A0,pool_argv
    MOV A0,[A0]
    ADD A0,#4
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse16
    JZ R2,cmd_pool_create_size_ok
    JMP cmd_pool_size_error
cmd_pool_create_size_ok:
    LEA A1,pool_cmd_size
    MOV [A1],R0
    LEA A0,pool_argv
    MOV A0,[A0]
    ADD A0,#8
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse16
    JZ R2,cmd_pool_create_count_ok
    JMP cmd_pool_count_error
cmd_pool_create_count_ok:
    MOV R1,R0
    LEA A0,pool_cmd_size
    MOV R0,[A0]
    CALL A2,pool_create
    JZ R2,cmd_pool_create_ok
    MOV R0,R2
    ADD R0,#-1
    JZ R0,cmd_pool_size_error
    MOV R0,R2
    ADD R0,#-2
    JZ R0,cmd_pool_count_error
    MOV R0,R2
    ADD R0,#-3
    JZ R0,cmd_pool_slots_error
    MOV R0,R2
    ADD R0,#-4
    JZ R0,cmd_pool_arena_error
    JMP cmd_pool_space_error
cmd_pool_create_ok:
    LEA A1,pool_cmd_id
    MOV [A1],R0
    LEA A1,pool_cmd_ptr
    MOV [A1],A0
    LEA A0,msg_pool_id
    CALL A2,puts
    LEA A0,pool_cmd_id
    MOV R0,[A0]
    CALL A2,print_hex16
    LEA A0,msg_pool_base
    CALL A2,puts
    LEA A0,pool_cmd_ptr
    MOV A0,[A0]
    MOV R1,#16
    CALL A2,print32
    LEA A0,msg_pool_block
    CALL A2,puts
    LEA A0,pool_cmd_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R0,[A0+8]
    CALL A2,print_hex16
    LEA A0,msg_pool_capacity
    CALL A2,puts
    LEA A0,pool_cmd_id
    MOV R0,[A0]
    CALL A2,pool_record_ptr
    MOV R0,[A0+10]
    CALL A2,print_hex16
    CALL A2,print_crlf
    JMP cmd_pool_finish

cmd_pool_get:
    LEA A0,pool_argc
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,cmd_pool_get_args_ok
    JMP cmd_pool_args
cmd_pool_get_args_ok:
    CALL A2,cmd_pool_parse_id_token1
    JZ R2,cmd_pool_get_id_ok
    JMP cmd_pool_id_error
cmd_pool_get_id_ok:
    CALL A2,pool_get
    JZ R2,cmd_pool_get_ok
    ADD R2,#-1
    JZ R2,cmd_pool_id_error
    ADD R2,#-1
    JZ R2,cmd_pool_empty_error
    JMP cmd_pool_state_error
cmd_pool_get_ok:
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,msg_pool_get_ok
    CALL A2,puts
    MOV A0,[A3]
    ADD A3,#4
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    JMP cmd_pool_finish

cmd_pool_free:
    LEA A0,pool_argc
    MOV R0,[A0]
    ADD R0,#-3
    JZ R0,cmd_pool_free_args_ok
    JMP cmd_pool_args
cmd_pool_free_args_ok:
    CALL A2,cmd_pool_parse_id_token1
    JZ R2,cmd_pool_free_id_parsed
    JMP cmd_pool_id_error
cmd_pool_free_id_parsed:
    LEA A1,pool_cmd_id
    MOV [A1],R0
    LEA A0,pool_argv
    MOV A0,[A0]
    ADD A0,#8
    MOV A0,[A0]
    MOV R1,#0
    CALL A2,parse32
    JZ R2,cmd_pool_free_ptr_parsed
    JMP cmd_pool_ptr_error
cmd_pool_free_ptr_parsed:
    LEA A1,pool_cmd_ptr
    MOV [A1],A0
    LEA A1,pool_cmd_id
    MOV R0,[A1]
    CALL A2,pool_free
    JZ R2,cmd_pool_free_ok
    ADD R2,#-1
    JZ R2,cmd_pool_id_error
    ADD R2,#-1
    JZ R2,cmd_pool_ptr_error
    ADD R2,#-1
    JZ R2,cmd_pool_double_error
    JMP cmd_pool_state_error
cmd_pool_free_ok:
    ADD A3,#-4
    MOV [A3],A0
    LEA A0,msg_pool_free_ok
    CALL A2,puts
    MOV A0,[A3]
    ADD A3,#4
    MOV R1,#16
    CALL A2,print32
    CALL A2,print_crlf
    JMP cmd_pool_finish

cmd_pool_destroy:
    LEA A0,pool_argc
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,cmd_pool_destroy_args_ok
    JMP cmd_pool_args
cmd_pool_destroy_args_ok:
    CALL A2,cmd_pool_parse_id_token1
    JZ R2,cmd_pool_destroy_id_parsed
    JMP cmd_pool_id_error
cmd_pool_destroy_id_parsed:
    LEA A1,pool_cmd_id
    MOV [A1],R0
    CALL A2,pool_destroy
    JZ R2,cmd_pool_destroy_ok
    ADD R2,#-1
    JZ R2,cmd_pool_id_error
    ADD R2,#-1
    JZ R2,cmd_pool_order_error
    ADD R2,#-1
    JZ R2,cmd_pool_arena_error
    JMP cmd_pool_busy_error
cmd_pool_destroy_ok:
    LEA A0,msg_pool_destroy_ok
    CALL A2,puts
    LEA A0,pool_cmd_id
    MOV R0,[A0]
    CALL A2,print_hex16
    CALL A2,print_crlf
    JMP cmd_pool_finish

cmd_pool_id_error:
    LEA A0,msg_pool_bad_id
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_size_error:
    LEA A0,msg_pool_bad_size
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_count_error:
    LEA A0,msg_pool_bad_count
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_slots_error:
    LEA A0,msg_pool_slots
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_arena_error:
    LEA A0,msg_pool_arena
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_space_error:
    LEA A0,msg_pool_space
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_empty_error:
    LEA A0,msg_pool_empty
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_ptr_error:
    LEA A0,msg_pool_ptr
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_double_error:
    LEA A0,msg_pool_double
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_state_error:
    LEA A0,msg_pool_state
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_order_error:
    LEA A0,msg_pool_order
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_busy_error:
    LEA A0,msg_pool_busy
    CALL A2,puts
    JMP cmd_pool_finish
cmd_pool_args:
    LEA A0,msg_pool_usage
    CALL A2,puts
cmd_pool_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; Dynamic module loader
;
; LOAD <bytes> <sum16>
; After Enter, the shell consumes exactly <bytes> module bytes encoded as
; hexadecimal pairs. Spaces/CR/LF/TAB are ignored. The module is installed at
; module_next_addr as an absolute U32 platform address and its local command descriptors are copied
; into dynamic_table. No relocation patching is performed.
;
; Module v5 header (26 bytes):
;   +0  word 0x5043     ; bytes "CP"
;   +2  word 0x354D     ; bytes "M5"
;   +4  word format=5
;   +6  word local_command_count
;   +8  word descriptor_offset
;   +10 word namespace_offset
;   +12 word image_size
;   +14 word required_abi_major
;   +16 word required_abi_minor
;   +18 word required_features
;   +20 word version_major
;   +22 word version_minor
;   +24 word version_patch
; Descriptor is 10 bytes: local name, handler, min_argc, max_argc, signature;
; all offsets are relative to the module base.
; ---------------------------------------------------------------------------

init_platform_memory:
    ; Reset optional SDRAM module stack selection before every CPM1 scan.
    MOV R0,#0
    LEA A0,module_stack_enabled
    MOV [A0],R0
    MOV [A0+2],R0  ; module_stack_top low half
    MOV [A0+4],R0  ; module_stack_top high half
    ; Stackless discovery. CPM1 lives in platform-owned low memory; if absent,
    ; retain the legacy reference profile so OS 0.9.0 still runs unchanged on
    ; firmware/platform 0.4.0 and existing browser emulators.
    MOV A1,#LEGACY_MODULE_BASE
    LEA A0,platform_module_base
    MOV [A0],A1
    MOV A1,#LEGACY_MODULE_LIMIT
    LEA A0,platform_module_limit
    MOV [A0],A1
    MOV A1,#LEGACY_STACK_TOP
    LEA A0,platform_stack_top
    MOV [A0],A1
    MOV R0,#0
    LEA A0,platform_module_found
    MOV [A0],R0
    LEA A0,platform_stack_found
    MOV [A0],R0

    MOV A0,#PLATFORM_INFO_ADDR
    MOV R0,[A0]
    MOV R1,#PLATFORM_MAGIC0
    SUB R0,R1
    JZ R0,platform_magic1
    RET A2
platform_magic1:
    MOV R0,[A0+2]
    MOV R1,#PLATFORM_MAGIC1
    SUB R0,R1
    JZ R0,platform_version
    RET A2
platform_version:
    MOV R0,[A0+4]
    MOV R1,#PLATFORM_MEM_VER
    SUB R0,R1
    JZ R0,platform_count
    RET A2
platform_count:
    MOV R3,[A0+6]
    JZ R3,platform_fallback
    MOV R0,R3
    MOV R1,#PLATFORM_MAX_REGIONS
    LT R1,R0
    JZ R1,platform_scan_begin
    JMP platform_fallback
platform_scan_begin:
    ADD A0,#8
platform_scan_loop:
    ; descriptor: base(U32), limit-exclusive(U32), flags(U16), reserved(U16)
    MOV A1,[A0]
    ADD A0,#4
    MOV A3,[A0]
    ADD A0,#4
    MOV R0,[A0]
    ADD A0,#4
    MOV R1,R0
    MOV R0,#MEMF_MODULE
    NAND R1,R0
    NAND R1,R1
    JZ R1,platform_check_stack
    MOV [+platform_module_base],A1
    MOV [+platform_module_limit],A3
    MOV R1,#1
    LEA A1,platform_module_found
    MOV R0,#1
    MOV [A1],R0
platform_check_stack:
    MOV R0,[A0-4]
    MOV R1,#MEMF_STACK
    NAND R0,R1
    NAND R0,R0
    JZ R0,platform_scan_next
    MOV [+platform_stack_top],A3
    LEA A1,platform_stack_found
    MOV R0,#1
    MOV [A1],R0
platform_scan_next:
    ADD R3,#-1
    JZ R3,platform_scan_done
    JMP platform_scan_loop
platform_scan_done:
    LEA A0,platform_module_found
    MOV R0,[A0]
    JZ R0,platform_fallback
    LEA A0,platform_stack_found
    MOV R0,[A0]
    JZ R0,platform_fallback
    ; Reserve the last 132 KiB of the exact Tang SDRAM module window.
    ; No change to the advertised CPM1 table or to BRAM Shell stack.
    LEA A0,platform_module_base
    MOV R0,[A0]
    JZ R0,stack_profile_base_hi
    RET A2
stack_profile_base_hi:
    MOV R0,[A0+2]
    ADD R0,#-0x0100
    JZ R0,stack_profile_limit_lo
    RET A2
stack_profile_limit_lo:
    LEA A0,platform_module_limit
    MOV R0,[A0]
    JZ R0,stack_profile_limit_hi
    RET A2
stack_profile_limit_hi:
    MOV R0,[A0+2]
    ADD R0,#-0x0180
    JZ R0,stack_profile_set
    RET A2
stack_profile_set:
    MOV A0,#SDRAM_MODULE_LIMIT
    MOV [+platform_module_limit],A0
    MOV A0,#SDRAM_STACK_TOP
    MOV [+module_stack_top],A0
    MOV R0,#1
    LEA A1,module_stack_enabled
    MOV [A1],R0
    RET A2
platform_fallback:
    MOV A1,#LEGACY_MODULE_BASE
    LEA A0,platform_module_base
    MOV [A0],A1
    MOV A1,#LEGACY_MODULE_LIMIT
    LEA A0,platform_module_limit
    MOV [A0],A1
    MOV A1,#LEGACY_STACK_TOP
    LEA A0,platform_stack_top
    MOV [A0],A1
    RET A2

addr_add_u16:
    ; A0 += zero-extended R0. Preserve all data registers so pointer
    ; resolution is transparent to validation/registry loops.
    ADD A3,#-6
    MOV [A3],R0
    MOV [A3+2],R2
    MOV [A3+4],R3
    MOV R2,R0
    MOV R3,#0x8000
    LT R2,R3
    JZ R2,addr_add_u16_high
    ADD A0,R0
    JMP addr_add_u16_done
addr_add_u16_high:
    ADD R0,#-32768
    ADD A0,#16384
    ADD A0,#16384
    ADD A0,R0
addr_add_u16_done:
    MOV R0,[A3]
    MOV R2,[A3+2]
    MOV R3,[A3+4]
    ADD A3,#6
    RET A2

addr_add_u32:
    ; A0 += U32 (R1:R0), unsigned modulo 2^32.
    ; Preserves R0, R1, A1 and link A2. Other scratch: R2/R3 preserved by addr_add_u16.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-2
    MOV [A3],R0
    CALL A2,addr_add_u16
    ; ADD u32 high half to address high word. Low-half carry already
    ; propagated by the native 32-bit address operation in addr_add_u16.
    ADD A3,#-4
    MOV [A3],A0
    MOV A1,A3
    ADD A1,#2
    MOV R0,[A1]
    ADD R0,R1
    MOV [A1],R0
    MOV A0,[A3]
    ADD A3,#4
    MOV R0,[A3]
    ADD A3,#2
    MOV A1,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

addr_lt:
    ; Unsigned U32 address comparison. Return R0=1 iff A0 < A1, preserving A0/A1.
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    ADD A2,#4
    MOV [A2],A1
    MOV R0,[A3+6]
    MOV R1,[A3+10]
    MOV R2,R0
    SUB R2,R1
    JZ R2,addr_lt_low
    LT R0,R1
    JMP addr_lt_done
addr_lt_low:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    LT R0,R1
addr_lt_done:
    MOV A2,[A3]
    ADD A3,#12
    RET A2

addr_le:
    ; Return R0=1 iff A0 <= A1, preserving A0/A1.
    ADD A3,#-12
    MOV [A3],A2
    MOV A2,A3
    ADD A2,#4
    MOV [A2],A0
    ADD A2,#4
    MOV [A2],A1
    MOV R0,[A3+6]
    MOV R1,[A3+10]
    MOV R2,R0
    SUB R2,R1
    JZ R2,addr_le_low
    LT R0,R1
    JMP addr_le_done
addr_le_low:
    MOV R0,[A3+4]
    MOV R1,[A3+8]
    MOV R2,R0
    SUB R2,R1
    JZ R2,addr_le_yes
    LT R0,R1
    JMP addr_le_done
addr_le_yes:
    MOV R0,#1
addr_le_done:
    MOV A2,[A3]
    ADD A3,#12
    RET A2

module_ptr_from_offset:
    ; R0 = module-relative U16 offset -> A0 absolute pointer using load_base_addr.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,load_base_addr
    MOV A0,[A0]
    CALL A2,addr_add_u16
    MOV A2,[A3]
    ADD A3,#4
    RET A2

module_ptr_from_offset32:
    ; R1:R0 = module-relative U32 offset -> A0 = module base + offset.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,load_base_addr
    MOV A0,[A0]
    CALL A2,addr_add_u32
    MOV A2,[A3]
    ADD A3,#4
    RET A2

init_dynamic_registry:
    ; Module stack is isolated from the BRAM Shell stack. Set a marker in
    ; the 4 KiB reserved gap and clear the sticky fault latch on cold start.
    MOV R0,#0
    LEA A0,module_stack_fault
    MOV [A0],R0
    LEA A0,module_stack_enabled
    MOV R0,[A0]
    JZ R0,init_stack_guard_done
    MOV A0,#SDRAM_GUARD_WORD
    MOV R0,#SDRAM_GUARD_VALUE
    MOV [A0],R0
init_stack_guard_done:
    ; Start at max(platform module-region base, end of resident OS image).
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,platform_module_base
    MOV A0,[A0]
    LEA A1,os_image_end
    CALL A2,addr_lt
    JZ R0,init_module_use_region_base
    LEA A0,os_image_end
init_module_use_region_base:
    LEA A1,module_next_addr
    MOV [A1],A0
    LEA A0,dynamic_count
    MOV R0,#0
    MOV [A0],R0
    LEA A0,hole_count
    MOV [A0],R0
    LEA A0,module_count
    MOV [A0],R0
    ; Dynamic-memory v0.2: persistent pools are carved from the top of the
    ; MODULE region; the transient arena grows downward below arena_limit_addr.
    ; Fresh start clears both. BREAK deliberately preserves both.
    LEA A0,platform_module_limit
    MOV A0,[A0]
    LEA A1,arena_limit_addr
    MOV [A1],A0
    LEA A1,arena_next_addr
    MOV [A1],A0
    MOV R0,#0
    LEA A0,arena_mark_count
    MOV [A0],R0
    LEA A0,pool_count
    MOV [A0],R0
    LEA A0,arena_mark_table
    MOV R1,#32                  ; 16 U32 marks = 32 words
init_arena_mark_clear_loop:
    MOV [A0],R0
    ADD A0,#2
    ADD R1,#-1
    JZ R1,init_arena_mark_clear_done
    JMP init_arena_mark_clear_loop
init_arena_mark_clear_done:
    LEA A0,pool_table
    MOV R1,#64                  ; 8 records * 8 words
init_pool_table_clear_loop:
    MOV [A0],R0
    ADD A0,#2
    ADD R1,#-1
    JZ R1,init_pool_table_clear_done
    JMP init_pool_table_clear_loop
init_pool_table_clear_done:
    LEA A0,pool_state_table
    MOV R1,#POOL_STATE_WORDS
init_pool_state_clear_loop:
    MOV [A0],R0
    ADD A0,#2
    ADD R1,#-1
    JZ R1,init_pool_state_clear_done
    JMP init_pool_state_clear_loop
init_pool_state_clear_done:
    CALL A2,registry_reset_static
    MOV R0,#0
    ; Clear all U32-aware module records plus sentinel.
    LEA A0,module_table_ptr
    MOV A0,[A0]
    MOV R1,#MODULE_TABLE_WORDS
init_module_clear_loop:
    MOV [A0],R0
    ADD A0,#2
    ADD R1,#-1
    JZ R1,init_module_clear_done
    JMP init_module_clear_loop
init_module_clear_done:
    LEA A0,dynamic_table_ptr
    MOV A0,[A0]
    MOV R1,#INIT_DYN_COMMANDS
init_dyn_clear_loop:
    MOV [A0],R0
    ADD A0,#DYN_DESC_SIZE
    ADD R1,#-1
    JZ R1,init_dyn_clear_sentinel
    JMP init_dyn_clear_loop
init_dyn_clear_sentinel:
    MOV [A0],R0
    MOV A2,[A3]
    ADD A3,#4
    RET A2

hex_nibble:
    ; R0 ASCII -> R0 nibble, R1=0 success / 1 invalid.
    MOV R2,R0
    MOV R3,#0x0030
    LT R2,R3
    JZ R2,hex_nib_ge0
    JMP hex_nib_invalid
hex_nib_ge0:
    MOV R2,R0
    MOV R3,#0x003A
    LT R2,R3
    JZ R2,hex_nib_try_A
    ADD R0,#-0x30
    MOV R1,#0
    RET A2
hex_nib_try_A:
    MOV R2,R0
    MOV R3,#0x0041
    LT R2,R3
    JZ R2,hex_nib_A_hi
    JMP hex_nib_try_a
hex_nib_A_hi:
    MOV R2,R0
    MOV R3,#0x0047
    LT R2,R3
    JZ R2,hex_nib_try_a
    ADD R0,#-0x37
    MOV R1,#0
    RET A2
hex_nib_try_a:
    MOV R2,R0
    MOV R3,#0x0061
    LT R2,R3
    JZ R2,hex_nib_a_hi
    JMP hex_nib_invalid
hex_nib_a_hi:
    MOV R2,R0
    MOV R3,#0x0067
    LT R2,R3
    JZ R2,hex_nib_invalid
    ADD R0,#-0x57
    MOV R1,#0
    RET A2
hex_nib_invalid:
    MOV R1,#1
    RET A2

read_hex_digit:
    ; Timed transfer digit reader.
    ; R0=nibble when R1=0. Status: 1 invalid HEX, 2 timeout, 3 ESC abort,
    ; 4 RX overrun / stream-integrity error. SPACE/TAB/newline are ignored.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,timer_hi16
    ADD A3,#-2
    MOV [A3],R0                ; high-word timestamp of last RX activity
read_hex_digit_loop:
    CALL A2,uart_try_getc_raw
    JZ R1,read_hex_digit_have
    MOV R2,R1
    ADD R2,#-2
    JZ R2,read_hex_digit_io
    ; no byte: timeout on silence
    CALL A2,timer_hi16
    MOV R1,[A3]
    SUB R0,R1
    MOV R1,R0
    MOV R2,#LOAD_TIMEOUT_HI_TICKS
    LT R1,R2
    JZ R1,read_hex_digit_timeout
    JMP read_hex_digit_loop
read_hex_digit_have:
    ; Any received byte refreshes the silence timer.
    ADD A3,#-2
    MOV [A3],R0                ; save byte
    CALL A2,timer_hi16
    MOV R2,R0
    MOV R0,[A3]
    ADD A3,#2
    MOV [A3],R2
    ; ESC aborts LOAD immediately.
    MOV R2,R0
    MOV R3,#0x001B
    SUB R2,R3
    JZ R2,read_hex_digit_abort
    ; whitespace
    MOV R2,R0
    MOV R3,#0x0020
    SUB R2,R3
    JZ R2,read_hex_digit_loop
    MOV R2,R0
    MOV R3,#0x000D
    SUB R2,R3
    JZ R2,read_hex_digit_loop
    MOV R2,R0
    MOV R3,#0x000A
    SUB R2,R3
    JZ R2,read_hex_digit_loop
    MOV R2,R0
    MOV R3,#0x0009
    SUB R2,R3
    JZ R2,read_hex_digit_loop
    CALL A2,hex_nibble
    JMP read_hex_digit_done
read_hex_digit_timeout:
    MOV R0,#0
    MOV R1,#2
    JMP read_hex_digit_done
read_hex_digit_abort:
    MOV R0,#0
    MOV R1,#3
    JMP read_hex_digit_done
read_hex_digit_io:
    MOV R0,#0
    MOV R1,#4
read_hex_digit_done:
    ADD A3,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2

read_hex_byte:
    ; Return decoded byte in R0. R1 status is propagated from read_hex_digit.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,read_hex_digit
    JZ R1,read_hex_byte_hi_ok
    JMP read_hex_byte_done
read_hex_byte_hi_ok:
    ADD A3,#-2
    MOV [A3],R0
    CALL A2,read_hex_digit
    JZ R1,read_hex_byte_lo_ok
    ADD A3,#2
    JMP read_hex_byte_done
read_hex_byte_lo_ok:
    MOV R2,R0
    MOV R0,[A3]
    ADD A3,#2
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R2
    MOV R1,#0
read_hex_byte_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

validate_module:
    ; A1 = absolute U32 module base. Module-internal offsets remain U16 by
    ; Module Format 5 design; placement and registry are no longer os-relative.
    ; Return R0: 0 valid, 1 structural/format error, 2 namespace collision,
    ; 3 invalid identifier, 4 ABI/features incompatible,
    ; 5 dynamic command registry full, 6 module table full.
    ADD A3,#-4
    MOV [A3],A2
    ; Detect CPM6 before applying the M5-only 16-bit length restriction.
    LEA A0,load_size
    MOV R0,[A0+2]
    JZ R0,validate_probe_low
    JMP validate_probe
validate_probe_low:
    MOV R0,[A0]
    MOV R2,#4
    LT R0,R2
    JZ R0,validate_probe
    JMP validate_fail
validate_probe:
    MOV R0,[A1+2]
    MOV R2,#0x364D
    SUB R0,R2
    JZ R0,validate_module6
    MOV R0,#5
    LEA A0,load_module_format
    MOV [A0],R0
    ; M5 cannot represent U32 image lengths. Reject rather than truncate.
    LEA A0,load_size
    MOV R0,[A0+2]
    JZ R0,validate_m5_size_ok
    JMP validate_fail
validate_m5_size_ok:
    LEA A0,load_size
    MOV R0,[A0]
    MOV R2,#26
    LT R0,R2
    JZ R0,validate_m5_header_ok
    JMP validate_fail
validate_m5_header_ok:
    MOV R0,[A1]
    MOV R2,#0x5043
    SUB R0,R2
    JZ R0,validate_magic2
    JMP validate_fail
validate_magic2:
    MOV R0,[A1+2]
    MOV R2,#0x354D
    SUB R0,R2
    JZ R0,validate_version
    JMP validate_fail
validate_version:
    MOV R0,[A1+4]
    MOV R2,#MODULE_FMT_VER
    SUB R0,R2
    JZ R0,validate_image_size
    JMP validate_fail
validate_image_size:
    MOV R0,[A1+12]
    LEA A0,load_size
    MOV R2,[A0]
    SUB R0,R2
    JZ R0,validate_abi_major
    JMP validate_fail
validate_abi_major:
    MOV R0,[A1+14]
    MOV R2,#ABI_MAJOR
    SUB R0,R2
    JZ R0,validate_abi_minor
    JMP validate_fail_abi
validate_abi_minor:
    MOV R0,#ABI_MINOR
    MOV R2,[A1+16]
    LT R0,R2
    JZ R0,validate_features
    JMP validate_fail_abi
validate_features:
    MOV R0,[A1+18]
    MOV R2,#ABI_FEATURES
    NAND R2,R2
    NAND R0,R2
    NAND R0,R0
    JZ R0,validate_count
    JMP validate_fail_abi
validate_count:
    MOV R1,[A1+6]
    JZ R1,validate_fail
    MOV R3,#MAX_DYN_COMMANDS
    LT R3,R1
    JZ R3,validate_count_bounded
    JMP validate_fail_command_slots
validate_count_bounded:
    LEA A0,dynamic_count
    MOV R0,[A0]
    MOV R2,R0
    ADD R2,R1
    MOV R3,#MAX_DYN_COMMANDS
    LT R3,R2
    JZ R3,validate_module_capacity
    JMP validate_fail_command_slots
validate_module_capacity:
    LEA A0,module_count
    MOV R0,[A0]
    MOV R2,#MAX_MODULES
    SUB R2,R0
    JZ R2,validate_fail_module_slots
    MOV R0,[A1+8]
    MOV R2,R0
    MOV R3,#26
    LT R2,R3
    JZ R2,validate_desc_size
    JMP validate_fail
validate_desc_size:
    MOV R2,R1
    ADD R2,R2
    MOV R3,R2
    ADD R2,R2
    ADD R2,R2
    ADD R2,R3
    MOV R3,[A1+8]
    ADD R3,R2
    MOV R0,R3
    MOV R2,[A1+8]
    LT R0,R2
    JZ R0,validate_desc_no_wrap
    JMP validate_fail
validate_desc_no_wrap:
    LEA A0,load_size
    MOV R0,[A0]
    MOV R2,R0
    LT R2,R3
    JZ R2,validate_namespace
    JMP validate_fail
validate_namespace:
    MOV R0,[A1+10]
    LEA A0,validation_bad_name_off
    MOV [A0],R0
    CALL A2,validate_identifier_offset
    JZ R0,validate_namespace_conflict
    JMP validate_fail_bad_name
validate_namespace_conflict:
    LEA A0,load_base_addr
    MOV A1,[A0]
    MOV R0,[A1+10]
    CALL A2,module_ptr_from_offset
    CALL A2,check_namespace_conflict
    JZ R0,validate_each_begin_reload
    JMP validate_fail_name
validate_each_begin_reload:
    LEA A0,load_base_addr
    MOV A1,[A0]
    MOV R1,[A1+6]
    MOV R0,[A1+8]
    CALL A2,module_ptr_from_offset
    MOV A1,A0
validate_each_loop:
    MOV R0,[A1]
    LEA A0,validation_bad_name_off
    MOV [A0],R0
    CALL A2,validate_identifier_offset
    JZ R0,validate_handler_off
    JMP validate_fail_bad_name
validate_handler_off:
    MOV R0,[A1+2]
    CALL A2,validate_offset
    JZ R0,validate_signature_off
    JMP validate_fail
validate_signature_off:
    MOV R0,[A1+8]
    CALL A2,validate_string_offset
    JZ R0,validate_arity
    JMP validate_fail
validate_arity:
    MOV R0,[A1+4]
    MOV R2,[A1+6]
    MOV R3,R2
    LT R3,R0
    JZ R3,validate_command_internal_name
    JMP validate_fail
validate_command_internal_name:
    ADD A3,#-4
    MOV [A3],A1
    MOV R0,[A1]
    CALL A2,module_ptr_from_offset
    CALL A2,check_candidate_local_duplicate
    MOV A1,[A3]
    ADD A3,#4
    JZ R0,validate_each_next
    JMP validate_fail_name
validate_each_next:
    ADD A1,#DESC_SIZE
    ADD R1,#-1
    JZ R1,validate_success_reload_count
    JMP validate_each_loop
validate_success_reload_count:
    LEA A0,load_base_addr
    MOV A1,[A0]
    MOV R1,[A1+6]
    LEA A0,load_command_count
    MOV [A0],R1
    MOV R0,[A1+18]
    LEA A0,load_feature_word
    MOV [A0],R0
    MOV R0,[A1+8]
    CALL A2,module_ptr_from_offset
    LEA A1,load_descriptor_ptr
    MOV [A1],A0
    LEA A0,load_base_addr
    MOV A1,[A0]
    MOV R0,[A1+10]
    CALL A2,module_ptr_from_offset
    LEA A1,load_namespace_ptr
    MOV [A1],A0
    MOV R0,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2
validate_fail_command_slots:
    MOV R0,#5
    MOV A2,[A3]
    ADD A3,#4
    RET A2
validate_fail_module_slots:
    MOV R0,#6
    MOV A2,[A3]
    ADD A3,#4
    RET A2
validate_fail_bad_name:
    MOV R0,#3
    MOV A2,[A3]
    ADD A3,#4
    RET A2
validate_fail_abi:
    MOV R0,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2
validate_fail_name:
    MOV R0,#2
    MOV A2,[A3]
    ADD A3,#4
    RET A2
validate_fail:
    MOV R0,#1
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; ---------------------------------------------------------------------------
; Module Format 6: flat, relocation-free on load, size/offset fields U32.
; The ISA 3.0 is unchanged; dynamic registry resolves validated offsets
; to absolute U32 pointers exactly once at module registration.
; ---------------------------------------------------------------------------
validate_module6:
    ; Set the format before any possible validation error can print a name.
    MOV R0,#6
    LEA A0,load_module_format
    MOV [A0],R0
    ; Entered by tail branch from validate_module (saved caller A2 on stack).
    ; Require a full header before reading the embedded fields.
    LEA A0,load_size
    MOV R0,[A0+2]
    JZ R0,m6_small_header
    JMP m6_header_ready
m6_small_header:
    MOV R0,[A0]
    MOV R2,#32
    LT R0,R2
    JZ R0,m6_header_ready
    JMP validate_fail
m6_header_ready:
    MOV R0,[A1]
    MOV R2,#0x5043
    SUB R0,R2
    JZ R0,m6_ver_check
    JMP validate_fail
m6_ver_check:
    MOV R0,[A1+4]
    MOV R2,#6
    SUB R0,R2
    JZ R0,m6_size_check
    JMP validate_fail
m6_size_check:
    MOV R0,[A1+8]
    LEA A0,load_size
    MOV R1,[A0]
    SUB R0,R1
    JZ R0,m6_size_hi_check
    JMP validate_fail
m6_size_hi_check:
    MOV R0,[A1+10]
    MOV R1,[A0+2]
    SUB R0,R1
    JZ R0,m6_abi_major
    JMP validate_fail
m6_abi_major:
    MOV R0,[A1+20]
    MOV R1,#ABI_MAJOR
    SUB R0,R1
    JZ R0,m6_abi_minor
    JMP validate_fail_abi
m6_abi_minor:
    ; ABI 0.10 requires the dedicated SDRAM stack profile; reject rather
    ; than allow a checked program to run on a 4KiB legacy stack.
    MOV R1,[A1+22]
    MOV R0,#10
    SUB R0,R1
    JZ R0,m6_stack_required
    JMP m6_abi_minor_compare
m6_stack_required:
    LEA A0,module_stack_enabled
    MOV R0,[A0]
    JZ R0,validate_fail_abi
m6_abi_minor_compare:
    MOV R0,#ABI_MINOR
    MOV R1,[A1+22]
    LT R0,R1
    JZ R0,m6_features
    JMP validate_fail_abi
m6_features:
    MOV R0,[A1+24]
    MOV R1,#ABI_FEATURES
    NAND R1,R1
    NAND R0,R1
    NAND R0,R0
    JZ R0,m6_count
    JMP validate_fail_abi
m6_count:
    MOV R1,[A1+6]
    JZ R1,validate_fail
    LEA A0,load_command_count
    MOV [A0],R1
    MOV R2,#MAX_DYN_COMMANDS
    LT R2,R1
    JZ R2,m6_registry_capacity
    JMP validate_fail_command_slots
m6_registry_capacity:
    LEA A0,dynamic_count
    MOV R0,[A0]
    ADD R0,R1
    MOV R2,#MAX_DYN_COMMANDS
    LT R2,R0
    JZ R2,m6_module_capacity
    JMP validate_fail_command_slots
m6_module_capacity:
    LEA A0,module_count
    MOV R0,[A0]
    MOV R2,#MAX_MODULES
    SUB R2,R0
    JZ R2,validate_fail_module_slots
    ; Check descriptor offset >=32, then desc_off+16*count <= image size.
    MOV A0,A1
    ADD A0,#12
    MOV A0,[A0]
    MOV A1,#32
    CALL A2,addr_lt
    JZ R0,m6_desc_offset_ok
    JMP validate_fail
m6_desc_offset_ok:
    LEA A1,load_size
    MOV A1,[A1]
    CALL A2,addr_lt
    JZ R0,validate_fail
    ; A0 still holds desc offset. Add maximum 512 bytes, no U32 wrap
    ; because the offset was proven smaller than a <=8 MiB image.
    LEA A1,load_command_count
    MOV R0,[A1]
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    CALL A2,addr_add_u16
    LEA A1,load_size
    MOV A1,[A1]
    CALL A2,addr_le
    JZ R0,validate_fail
    ; Resolve descriptor table and namespace using checked U32 offsets.
    LEA A0,load_base_addr
    MOV A1,[A0]
    MOV R0,[A1+12]
    MOV R1,[A1+14]
    CALL A2,cpm6_resolve
    JZ R2,m6_desc_store
    JMP validate_fail
m6_desc_store:
    LEA A1,load_descriptor_ptr
    MOV [A1],A0
    LEA A0,load_base_addr
    MOV A1,[A0]
    MOV R0,[A1+16]
    MOV R1,[A1+18]
    CALL A2,cpm6_resolve
    JZ R2,m6_ns_string
    JMP validate_fail
m6_ns_string:
    LEA A1,load_namespace_ptr
    MOV [A1],A0
    MOV R1,#1
    CALL A2,cpm6_validate_string
    JZ R0,m6_ns_conflict
    JMP validate_fail
m6_ns_conflict:
    LEA A0,load_namespace_ptr
    MOV A0,[A0]
    LEA A1,validation_bad_name_ptr
    MOV [A1],A0
    CALL A2,check_namespace_conflict
    JZ R0,m6_desc_begin
    JMP validate_fail_name
m6_desc_begin:
    MOV R0,#6
    LEA A0,load_module_format
    MOV [A0],R0
    LEA A0,load_base_addr
    MOV A1,[A0]
    MOV R0,[A1+24]
    LEA A0,load_feature_word
    MOV [A0],R0
    MOV R0,#0
    LEA A0,cpm6_index
    MOV [A0],R0
    LEA A0,load_descriptor_ptr
    MOV A1,[A0]
    LEA A0,cpm6_desc_current
    MOV [A0],A1
m6_desc_loop:
    CALL A2,cpm6_validate_descriptor
    JZ R0,m6_desc_continue
    ADD R0,#-2
    JZ R0,validate_fail_name
    JMP validate_fail
m6_desc_continue:
    LEA A0,cpm6_index
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    LEA A1,load_command_count
    MOV R1,[A1]
    SUB R1,R0
    JZ R1,m6_valid
    LEA A0,cpm6_desc_current
    MOV A1,[A0]
    ADD A1,#DYN_DESC_SIZE
    MOV [A0],A1
    JMP m6_desc_loop
m6_valid:
    MOV R0,#0
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cpm6_resolve:
    ; Input R1:R0 U32 offset; output A0=base+off, R2=0 on success.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],R0
    MOV [A3+2],R1
    MOV A0,[A3]
    MOV A1,#32
    CALL A2,addr_lt
    JZ R0,cpm6_resolve_in_payload
    JMP cpm6_resolve_fail
cpm6_resolve_in_payload:
    LEA A1,load_size
    MOV A1,[A1]
    CALL A2,addr_lt
    JZ R0,cpm6_resolve_fail
    MOV R0,[A3]
    MOV R1,[A3+2]
    CALL A2,module_ptr_from_offset32
    MOV R2,#0
    JMP cpm6_resolve_end
cpm6_resolve_fail:
    MOV R2,#1
cpm6_resolve_end:
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cpm6_validate_string:
    ; Input A0 absolute string pointer, R1 mode: 1 identifier, 0 signature.
    ; Return R0=0 valid, 1 invalid. ASCII, terminated within image;
    ; MAX_NAME_CHARS for identifiers, 127 for signature strings.
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,cpm6_scan_ptr
    MOV [A1],A0
    LEA A1,cpm6_scan_mode
    MOV [A1],R1
    LEA A0,load_base_addr
    MOV A0,[A0]
    LEA A1,load_size
    MOV R0,[A1]
    MOV R1,[A1+2]
    CALL A2,addr_add_u32
    LEA A1,cpm6_scan_end
    MOV [A1],A0
    MOV R0,#0
    LEA A0,cpm6_scan_len
    MOV [A0],R0
cpm6_string_loop:
    LEA A0,cpm6_scan_ptr
    MOV A0,[A0]
    LEA A1,cpm6_scan_end
    MOV A1,[A1]
    CALL A2,addr_lt
    JZ R0,cpm6_string_bad
    LEA A0,cpm6_scan_ptr
    MOV A0,[A0]
    MOV R0,[A0]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,cpm6_string_end
    MOV R1,R0
    MOV R2,#128
    LT R1,R2
    JZ R1,cpm6_string_bad
    LEA A1,cpm6_scan_len
    MOV R3,[A1]
    LEA A1,cpm6_scan_mode
    MOV R2,[A1]
    JZ R2,cpm6_signature_char
    MOV R1,R3
    MOV R2,#MAX_NAME_CHARS
    LT R1,R2
    JZ R1,cpm6_string_bad
    JMP cpm6_id_char
cpm6_id_char:
    ; Underscore always allowed.
    MOV R1,R0
    ADD R1,#-95
    JZ R1,cpm6_char_good
    ; Uppercase A..Z.
    MOV R1,R0
    MOV R2,#65
    LT R1,R2
    JZ R1,cpm6_letter_hi
    JMP cpm6_digit
cpm6_letter_hi:
    MOV R1,R0
    MOV R2,#91
    LT R1,R2
    JZ R1,cpm6_digit
    JMP cpm6_char_good
cpm6_digit:
    JZ R3,cpm6_string_bad
    MOV R1,R0
    MOV R2,#48
    LT R1,R2
    JZ R1,cpm6_digit_hi
    JMP cpm6_string_bad
cpm6_digit_hi:
    MOV R1,R0
    MOV R2,#58
    LT R1,R2
    JZ R1,cpm6_string_bad
    JMP cpm6_char_good
cpm6_signature_char:
    MOV R1,R3
    MOV R2,#127
    LT R1,R2
    JZ R1,cpm6_string_bad
    JMP cpm6_char_good
cpm6_char_good:
    LEA A0,cpm6_scan_ptr
    MOV A1,[A0]
    ADD A1,#1
    MOV [A0],A1
    LEA A0,cpm6_scan_len
    MOV R1,[A0]
    ADD R1,#1
    MOV [A0],R1
    JMP cpm6_string_loop
cpm6_string_end:
    LEA A0,cpm6_scan_mode
    MOV R1,[A0]
    JZ R1,cpm6_string_good
    LEA A0,cpm6_scan_len
    MOV R1,[A0]
    JZ R1,cpm6_string_bad
cpm6_string_good:
    MOV R0,#0
    JMP cpm6_string_return
cpm6_string_bad:
    MOV R0,#1
cpm6_string_return:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cpm6_validate_descriptor:
    ; Validate one descriptor, then reject duplicate names among previous ones.
    ; Return R0=0 success, 1 bad content, 2 duplicate local name.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,cpm6_desc_current
    MOV A1,[A0]
    MOV R0,[A1]
    MOV R1,[A1+2]
    CALL A2,cpm6_resolve
    JZ R2,m6_d_name_string
    JMP m6_d_bad
m6_d_name_string:
    LEA A1,cpm6_name_ptr
    MOV [A1],A0
    MOV R1,#1
    CALL A2,cpm6_validate_string
    JZ R0,m6_d_handler
    JMP m6_d_bad
m6_d_handler:
    LEA A0,cpm6_desc_current
    MOV A1,[A0]
    MOV R0,[A1+4]
    MOV R1,[A1+6]
    CALL A2,cpm6_resolve
    JZ R2,m6_d_signature
    JMP m6_d_bad
m6_d_signature:
    LEA A0,cpm6_desc_current
    MOV A1,[A0]
    MOV R0,[A1+12]
    MOV R1,[A1+14]
    CALL A2,cpm6_resolve
    JZ R2,m6_d_sig_string
    JMP m6_d_bad
m6_d_sig_string:
    MOV R1,#0
    CALL A2,cpm6_validate_string
    JZ R0,m6_d_arity
    JMP m6_d_bad
m6_d_arity:
    LEA A0,cpm6_desc_current
    MOV A1,[A0]
    MOV R0,[A1+8]
    MOV R1,[A1+10]
    LT R1,R0
    JZ R1,m6_d_dup_begin
    JMP m6_d_bad
m6_d_dup_begin:
    LEA A0,cpm6_index
    MOV R0,[A0]
    JZ R0,m6_d_good
    LEA A0,load_descriptor_ptr
    MOV A1,[A0]
    LEA A0,cpm6_desc_previous
    MOV [A0],A1
m6_d_dup_loop:
    LEA A0,cpm6_desc_previous
    MOV A1,[A0]
    MOV R0,[A1]
    MOV R1,[A1+2]
    CALL A2,cpm6_resolve
    JZ R2,m6_d_dup_compare
    JMP m6_d_bad
m6_d_dup_compare:
    MOV A1,A0
    LEA A0,cpm6_name_ptr
    MOV A0,[A0]
    CALL A2,strcmp_bytes
    JZ R0,m6_d_duplicate
    LEA A0,cpm6_desc_previous
    MOV A1,[A0]
    ADD A1,#DYN_DESC_SIZE
    MOV [A0],A1
    LEA A0,cpm6_desc_current
    MOV A0,[A0]
    LEA A1,cpm6_desc_previous
    MOV A1,[A1]
    ; Test previous descriptor address < current descriptor address.
    CALL A2,addr_lt
    JZ R0,m6_d_good
    JMP m6_d_dup_loop
m6_d_good:
    MOV R0,#0
    JMP m6_d_done
m6_d_bad:
    MOV R0,#1
    JMP m6_d_done
m6_d_duplicate:
    LEA A0,cpm6_name_ptr
    MOV A0,[A0]
    LEA A1,validation_bad_name_ptr
    MOV [A1],A0
    MOV R0,#2
m6_d_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

validate_offset:
    ; R0 offset; return R0=0 valid iff offset < load_size, else 1.
    LEA A0,load_size
    MOV R2,[A0]
    MOV R3,R0
    LT R3,R2
    JZ R3,validate_offset_bad
    MOV R0,#0
    RET A2
validate_offset_bad:
    MOV R0,#1
    RET A2

validate_string_offset:
    ; R0 module-relative offset to NUL-terminated byte string.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A1
    LEA A1,load_size
    MOV R2,[A1]
    MOV R3,R0
    LT R3,R2
    JZ R3,validate_string_bad
    CALL A2,module_ptr_from_offset
    MOV A1,A0
validate_string_loop:
    MOV R3,[A1]
    MOV R1,#0x00FF
    NAND R3,R1
    NAND R3,R3
    JZ R3,validate_string_good
    ADD R0,#1
    ADD A1,#1
    MOV R3,R0
    LT R3,R2
    JZ R3,validate_string_bad
    JMP validate_string_loop
validate_string_good:
    MOV R0,#0
    MOV A1,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2
validate_string_bad:
    MOV R0,#1
    MOV A1,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

validate_identifier_offset:
    ; R0 = module-relative byte-string offset.
    ; Identifier syntax: [A-Z_][A-Z0-9_]{0,30}. ASCII only.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A1
    ADD A3,#-2
    MOV [A3],R0
    CALL A2,validate_string_offset
    JZ R0,validate_id_build_ptr
    JMP validate_id_bad
validate_id_build_ptr:
    MOV R0,[A3]
    CALL A2,module_ptr_from_offset
    MOV A1,A0
    MOV R3,#0
validate_id_loop:
    MOV R0,[A1]
    MOV R2,#0x00FF
    NAND R0,R2
    NAND R0,R0
    JZ R0,validate_id_end
    ADD R3,#1
    MOV R2,#MAX_NAME_CHARS
    LT R2,R3
    JZ R2,validate_id_char
    JMP validate_id_bad
validate_id_char:
    MOV R1,R0
    MOV R2,#0x005F
    SUB R1,R2
    JZ R1,validate_id_next
    MOV R1,R0
    MOV R2,#0x0041
    LT R1,R2
    JZ R1,validate_id_upper_hi
    JMP validate_id_digit_check
validate_id_upper_hi:
    MOV R1,R0
    MOV R2,#0x005B
    LT R1,R2
    JZ R1,validate_id_digit_check
    JMP validate_id_next
validate_id_digit_check:
    MOV R1,R3
    ADD R1,#-1
    JZ R1,validate_id_bad
    MOV R1,R0
    MOV R2,#0x0030
    LT R1,R2
    JZ R1,validate_id_digit_hi
    JMP validate_id_bad
validate_id_digit_hi:
    MOV R1,R0
    MOV R2,#0x003A
    LT R1,R2
    JZ R1,validate_id_bad
validate_id_next:
    ADD A1,#1
    JMP validate_id_loop
validate_id_end:
    JZ R3,validate_id_bad
    MOV R0,#0
    JMP validate_id_done
validate_id_bad:
    MOV R0,#1
validate_id_done:
    ADD A3,#2
    MOV A1,[A3]
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

check_namespace_conflict:
    ; A0 -> candidate namespace. Return 1 on protected/root/active collision.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    MOV R3,#0
check_reserved_loop:
    LEA A1,reserved_name_table
    ADD A1,R3
    MOV R1,[A1]
    JZ R1,check_fixed_begin
    ADD A3,#-4
    LEA A1,os_base
    MOV [A3],A1
    MOV [A3],R1
    MOV A1,[A3]
    ADD A3,#4
    MOV A0,[A3]
    CALL A2,strcmp_bytes
    JZ R0,check_name_yes
    ADD R3,#2
    JMP check_reserved_loop
check_fixed_begin:
    MOV R3,#0
check_fixed_loop:
    LEA A1,command_table
    ADD A1,R3
    MOV R1,[A1]
    JZ R1,check_modules_begin
    ADD A3,#-4
    LEA A1,os_base
    MOV [A3],A1
    MOV [A3],R1
    MOV A1,[A3]
    ADD A3,#4
    MOV A0,[A3]
    CALL A2,strcmp_bytes
    JZ R0,check_name_yes
    ADD R3,#DESC_SIZE
    JMP check_fixed_loop
check_modules_begin:
    MOV R3,#0
check_modules_loop:
    LEA A1,module_table_ptr
    MOV A1,[A1]
    ADD A1,R3
    MOV R0,[A1]
    JZ R0,check_modules_high_test
    JMP check_modules_nonzero
check_modules_high_test:
    MOV R0,[A1+2]
    JZ R0,check_name_no
check_modules_nonzero:
    MOV A1,[A1]
    MOV A0,[A3]
    CALL A2,strcmp_bytes
    JZ R0,check_name_yes
    ADD R3,#MODULE_REC_SIZE
    JMP check_modules_loop
check_name_no:
    MOV R0,#0
    JMP check_name_done
check_name_yes:
    MOV R0,#1
check_name_done:
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

check_candidate_local_duplicate:
    ; A0 -> candidate local command name in current received module.
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    MOV R0,#0
    ADD A3,#-2
    MOV [A3],R0
    LEA A1,load_base_addr
    MOV A1,[A1]
    MOV R3,[A1+6]
    MOV R0,[A1+8]
    CALL A2,module_ptr_from_offset
    MOV A1,A0
check_local_duplicate_loop:
    ADD A3,#-4
    MOV [A3],A1
    MOV R0,[A1]
    CALL A2,module_ptr_from_offset
    MOV A1,A0
    MOV A0,A3
    ADD A0,#6
    MOV A0,[A0]
    CALL A2,strcmp_bytes
    MOV A1,[A3]
    ADD A3,#4
    JZ R0,check_local_duplicate_match
    JMP check_local_duplicate_next
check_local_duplicate_match:
    MOV R0,[A3]
    ADD R0,#1
    MOV [A3],R0
    MOV R1,#1
    MOV R2,R0
    SUB R2,R1
    JZ R2,check_local_duplicate_next
    ADD A3,#2
    MOV R0,#1
    JMP check_local_duplicate_done
check_local_duplicate_next:
    ADD A1,#DESC_SIZE
    ADD R3,#-1
    JZ R3,check_local_duplicate_no
    JMP check_local_duplicate_loop
check_local_duplicate_no:
    ADD A3,#2
    MOV R0,#0
check_local_duplicate_done:
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

print_validation_bad_name:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,load_module_format
    MOV R0,[A0]
    ADD R0,#-6
    JZ R0,print_bad_name_m6
    LEA A0,validation_bad_name_off
    MOV R0,[A0]
    CALL A2,module_ptr_from_offset
    JMP print_bad_name_output
print_bad_name_m6:
    LEA A0,validation_bad_name_ptr
    MOV A0,[A0]
print_bad_name_output:
    CALL A2,puts
    MOV A2,[A3]
    ADD A3,#4
    RET A2

register_module:
    ; Atomic publication only after successful validation; all runtime pointers U32.
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,load_descriptor_ptr
    MOV A1,[A0]
    LEA A0,register_src_ptr
    MOV [A0],A1
    LEA A0,dynamic_count
    MOV R0,[A0]
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    LEA A0,dynamic_table_ptr
    MOV A0,[A0]
    ADD A0,R0
    LEA A1,register_dst_ptr
    MOV [A1],A0
    LEA A0,load_command_count
    MOV R0,[A0]
    LEA A0,register_count
    MOV [A0],R0
register_next:
    LEA A0,register_src_ptr
    MOV A1,[A0]
    LEA A0,load_module_format
    MOV R2,[A0]
    ADD R2,#-6
    JZ R2,register_m6
register_m5:
    MOV R0,[A1]
    MOV R1,#0
    JMP register_name
register_m6:
    MOV R0,[A1]
    MOV R1,[A1+2]
register_name:
    CALL A2,module_ptr_from_offset32
    LEA A1,register_dst_ptr
    MOV A1,[A1]
    MOV [A1],A0
    LEA A0,register_src_ptr
    MOV A1,[A0]
    LEA A0,load_module_format
    MOV R2,[A0]
    ADD R2,#-6
    JZ R2,register_handler_m6
    MOV R0,[A1+2]
    MOV R1,#0
    JMP register_handler
register_handler_m6:
    MOV R0,[A1+4]
    MOV R1,[A1+6]
register_handler:
    CALL A2,module_ptr_from_offset32
    LEA A1,register_dst_ptr
    MOV A1,[A1]
    ADD A1,#4
    MOV [A1],A0
    ADD A1,#-4
    LEA A0,register_src_ptr
    MOV A1,[A0]
    LEA A0,load_module_format
    MOV R2,[A0]
    ADD R2,#-6
    JZ R2,register_arity_m6
    MOV R0,[A1+4]
    MOV R1,[A1+6]
    MOV R2,[A1+8]
    MOV A0,A1
    ADD A0,#10
    LEA A1,register_src_ptr
    MOV [A1],A0
    JMP register_arity_write_m5
register_arity_m6:
    MOV R0,[A1+8]
    MOV R1,[A1+10]
    LEA A0,register_dst_ptr
    MOV A0,[A0]
    MOV [A0+8],R0
    MOV [A0+10],R1
    LEA A0,register_src_ptr
    MOV A1,[A0]
    MOV R0,[A1+12]
    MOV R1,[A1+14]
    JMP register_signature
register_arity_write_m5:
    LEA A0,register_dst_ptr
    MOV A0,[A0]
    MOV [A0+8],R0
    MOV [A0+10],R1
    MOV R0,R2
    MOV R1,#0
register_signature:
    CALL A2,module_ptr_from_offset32
    LEA A1,register_dst_ptr
    MOV A1,[A1]
    ADD A1,#12
    MOV [A1],A0
    ADD A1,#-12
    LEA A0,load_module_format
    MOV R0,[A0]
    ADD R0,#-6
    JZ R0,register_advance_m6
    JMP register_print
register_advance_m6:
    LEA A0,register_src_ptr
    MOV A1,[A0]
    ADD A1,#DYN_DESC_SIZE
    MOV [A0],A1
register_print:
    LEA A0,msg_loaded_item
    CALL A2,puts
    LEA A0,load_namespace_ptr
    MOV A0,[A0]
    CALL A2,puts
    MOV R0,#0x20
    CALL A2,console_putc
    LEA A0,register_dst_ptr
    MOV A1,[A0]
    MOV A0,A1
    ADD A0,#12
    MOV A0,[A0]
    CALL A2,puts
    CALL A2,print_crlf
    LEA A0,register_dst_ptr
    MOV A1,[A0]
    ADD A1,#DYN_DESC_SIZE
    MOV [A0],A1
    LEA A0,register_count
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JZ R0,register_done
    JMP register_next
register_done:
    LEA A0,dynamic_count
    MOV R0,[A0]
    LEA A1,load_command_count
    MOV R1,[A1]
    ADD R0,R1
    MOV [A0],R0
    MOV A2,[A3]
    ADD A3,#4
    RET A2

register_module_name:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,module_count
    MOV R0,[A0]
    ; 14*i = (8*i)+(4*i)+(2*i)
    MOV R3,R0
    ADD R3,R3
    MOV R2,R3
    ADD R3,R3
    MOV R1,R3
    ADD R3,R3
    ADD R3,R1
    ADD R3,R2
    LEA A0,module_table_ptr
    MOV A0,[A0]
    ADD A0,R3
    LEA A1,load_namespace_ptr
    MOV A1,[A1]
    MOV [A0],A1
    LEA A1,dynamic_count
    MOV R1,[A1]
    LEA A1,load_command_count
    MOV R2,[A1]
    SUB R1,R2
    MOV [A0+4],R1
    MOV [A0+6],R2
    LEA A1,load_base_addr
    MOV A1,[A1]
    ADD A0,#8
    MOV [A0],A1
    ADD A0,#-8
    LEA A1,load_feature_word
    MOV R1,[A1]
    MOV [A0+12],R1
    LEA A0,module_count
    MOV R1,[A0]
    ADD R1,#1
    MOV [A0],R1
    MOV A2,[A3]
    ADD A3,#4
    RET A2

 ; ---------------------------------------------------------------------------
; Module unload: arbitrary namespace, stable address for all surviving modules.
; Remove its runtime descriptors, rebase subsequent registry indices, compact
; OS-owned records only; the module image itself is never relocated.
; ---------------------------------------------------------------------------
cmd_unload:
    ADD A3,#-4
    MOV [A3],A2
    MOV A0,[A0]
    LEA A1,unload_query
    MOV [A1],A0
    CALL A2,uppercase_ascii
    LEA A1,module_count
    MOV R0,[A1]
    JZ R0,cmd_unload_none
    LEA A1,module_table_ptr
    MOV A1,[A1]
cmd_unload_find:
    MOV R0,[A1]
    JZ R0,cmd_unload_find_hi
    JMP cmd_unload_find_present
cmd_unload_find_hi:
    MOV R0,[A1+2]
    JZ R0,cmd_unload_unknown
cmd_unload_find_present:
    LEA A0,unload_record
    MOV [A0],A1
    MOV A0,[A1]
    LEA A1,unload_query
    MOV A1,[A1]
    CALL A2,strcmp_bytes
    JZ R0,cmd_unload_match
    LEA A1,unload_record
    MOV A1,[A1]
    ADD A1,#MODULE_REC_SIZE
    JMP cmd_unload_find
cmd_unload_none:
    LEA A0,msg_unload_none
    CALL A2,puts
    JMP cmd_unload_finish
cmd_unload_unknown:
    LEA A0,msg_unload_unknown
    CALL A2,puts
    LEA A0,unload_query
    MOV A0,[A0]
    CALL A2,puts
    CALL A2,print_crlf
    JMP cmd_unload_finish
cmd_unload_match:
    LEA A0,unload_record
    MOV A1,[A0]
    MOV A0,[A1]
    LEA A2,unload_name
    MOV [A2],A0
    MOV R0,[A1+4]
    LEA A0,unload_first
    MOV [A0],R0
    MOV R0,[A1+6]
    LEA A0,unload_ncommands
    MOV [A0],R0
    MOV A0,A1
    ADD A0,#8
    MOV A0,[A0]
    LEA A1,free_start
    MOV [A1],A0
    CALL A2,module_image_end
    LEA A1,free_end
    MOV [A1],A0
    ; Free the address range first; never move living CPM5/CPM6 images.
    CALL A2,hole_free
    ; Shift following dynamic descriptors left by count (16 bytes/slot).
    LEA A0,unload_first
    MOV R0,[A0]
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    LEA A0,dynamic_table_ptr
    MOV A0,[A0]
    ADD A0,R0
    LEA A1,unload_dyn_dst
    MOV [A1],A0
    LEA A1,unload_ncommands
    MOV R0,[A1]
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD A0,R0
    LEA A1,unload_dyn_src
    MOV [A1],A0
    LEA A1,dynamic_count
    MOV R0,[A1]
    LEA A1,unload_first
    MOV R1,[A1]
    SUB R0,R1
    LEA A1,unload_ncommands
    MOV R1,[A1]
    SUB R0,R1
    LEA A1,unload_dyn_remaining
    MOV [A1],R0
cmd_unload_dyn_shift:
    LEA A1,unload_dyn_remaining
    MOV R0,[A1]
    JZ R0,cmd_unload_dyn_clear
    LEA A0,unload_dyn_src
    MOV A0,[A0]
    LEA A1,unload_dyn_dst
    MOV A1,[A1]
    MOV R0,[A0]
    MOV [A1],R0
    MOV R0,[A0+2]
    MOV [A1+2],R0
    MOV R0,[A0+4]
    MOV [A1+4],R0
    MOV R0,[A0+6]
    MOV [A1+6],R0
    MOV R0,[A0+8]
    MOV [A1+8],R0
    MOV R0,[A0+10]
    MOV [A1+10],R0
    MOV R0,[A0+12]
    MOV [A1+12],R0
    MOV R0,[A0+14]
    MOV [A1+14],R0
    ADD A0,#DYN_DESC_SIZE
    LEA A2,unload_dyn_src
    MOV [A2],A0
    ADD A1,#DYN_DESC_SIZE
    LEA A2,unload_dyn_dst
    MOV [A2],A1
    LEA A1,unload_dyn_remaining
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    JMP cmd_unload_dyn_shift
cmd_unload_dyn_clear:
    LEA A0,unload_dyn_dst
    MOV A0,[A0]
    LEA A1,unload_ncommands
    MOV R2,[A1]
    MOV R0,#0
cmd_unload_dyn_clear_loop:
    MOV [A0],R0
    MOV [A0+2],R0
    ADD A0,#DYN_DESC_SIZE
    ADD R2,#-1
    JZ R2,cmd_unload_dyn_clear_done
    JMP cmd_unload_dyn_clear_loop
cmd_unload_dyn_clear_done:
    LEA A0,dynamic_count
    MOV R0,[A0]
    LEA A1,unload_ncommands
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0],R0
    ; Correct indices of all other modules; preserve module load order.
    LEA A0,module_table_ptr
    MOV A0,[A0]
cmd_unload_module_indices:
    MOV R0,[A0]
    JZ R0,cmd_unload_indices_hi
    JMP cmd_unload_indices_present
cmd_unload_indices_hi:
    MOV R0,[A0+2]
    JZ R0,cmd_unload_mod_shift_begin
cmd_unload_indices_present:
    ; Only modules loaded after the victim have greater descriptor indices.
    MOV R0,[A0+4]
    LEA A1,unload_first
    MOV R1,[A1]
    LT R1,R0
    JZ R1,cmd_unload_indices_next
    LEA A1,unload_ncommands
    MOV R1,[A1]
    SUB R0,R1
    MOV [A0+4],R0
cmd_unload_indices_next:
    ADD A0,#MODULE_REC_SIZE
    JMP cmd_unload_module_indices
cmd_unload_mod_shift_begin:
    LEA A0,unload_record
    MOV A1,[A0]
    LEA A0,unload_mod_dst
    MOV [A0],A1
    ADD A1,#MODULE_REC_SIZE
    LEA A0,unload_mod_src
    MOV [A0],A1
cmd_unload_mod_shift:
    LEA A0,unload_mod_src
    MOV A0,[A0]
    MOV R0,[A0]
    JZ R0,cmd_unload_mod_shift_hi
    JMP cmd_unload_mod_shift_copy
cmd_unload_mod_shift_hi:
    MOV R0,[A0+2]
    JZ R0,cmd_unload_mod_clear
cmd_unload_mod_shift_copy:
    LEA A1,unload_mod_dst
    MOV A1,[A1]
    MOV R0,[A0]
    MOV [A1],R0
    MOV R0,[A0+2]
    MOV [A1+2],R0
    MOV R0,[A0+4]
    MOV [A1+4],R0
    MOV R0,[A0+6]
    MOV [A1+6],R0
    MOV R0,[A0+8]
    MOV [A1+8],R0
    MOV R0,[A0+10]
    MOV [A1+10],R0
    MOV R0,[A0+12]
    MOV [A1+12],R0
    ADD A0,#MODULE_REC_SIZE
    LEA A2,unload_mod_src
    MOV [A2],A0
    ADD A1,#MODULE_REC_SIZE
    LEA A2,unload_mod_dst
    MOV [A2],A1
    JMP cmd_unload_mod_shift
cmd_unload_mod_clear:
    LEA A0,unload_mod_dst
    MOV A0,[A0]
    MOV R0,#0
    MOV [A0],R0
    MOV [A0+2],R0
    MOV [A0+4],R0
    MOV [A0+6],R0
    MOV [A0+8],R0
    MOV [A0+10],R0
    MOV [A0+12],R0
    LEA A0,module_count
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,msg_unload_ok
    CALL A2,puts
    LEA A0,unload_name
    MOV A0,[A0]
    CALL A2,puts
    CALL A2,print_crlf
    LEA A0,module_count
    MOV R0,[A0]
    JZ R0,cmd_unload_release_registry
    JMP cmd_unload_finish
cmd_unload_release_registry:
    CALL A2,registry_release_empty
cmd_unload_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Given A0 (validated CPM5/CPM6 image base), return aligned end in A0.
module_image_end:
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A0
    MOV R0,[A0+4]
    ADD R0,#-6
    JZ R0,module_image_end_m6
    MOV R0,[A0+12]
    MOV R1,#0
    JMP module_image_end_add
module_image_end_m6:
    MOV R0,[A0+8]
    MOV R1,[A0+10]
module_image_end_add:
    MOV A0,[A3]
    CALL A2,addr_add_u32
    MOV R2,R0
    MOV R3,#1
    NAND R2,R3
    NAND R2,R2
    JZ R2,module_image_end_done
    ADD A0,#1
module_image_end_done:
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Fixed 16-slot hole directory: [base,end) U32. Adjacent intervals merge.
; High-water mark module_next_addr remains the upper bound of live images.
; A hole is made only after a module ceases to be reachable by the shell.
hole_remove_ptr:
    ; A0=record to remove. Swap last live hole into its place.
    LEA A1,hole_count
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    LEA A1,hole_table_ptr
    MOV A1,[A1]
    ADD A1,R0
    MOV R0,[A1]
    MOV [A0],R0
    MOV R0,[A1+2]
    MOV [A0+2],R0
    MOV R0,[A1+4]
    MOV [A0+4],R0
    MOV R0,[A1+6]
    MOV [A0+6],R0
    RET A2

hole_free:
    ADD A3,#-4
    MOV [A3],A2
hole_merge_restart:
    LEA A0,hole_table_ptr
    MOV A0,[A0]
    LEA A1,hole_scan_ptr
    MOV [A1],A0
    LEA A0,hole_count
    MOV R0,[A0]
    LEA A1,hole_scan_left
    MOV [A1],R0
hole_merge_scan:
    LEA A1,hole_scan_left
    MOV R0,[A1]
    JZ R0,hole_merge_done
    LEA A0,hole_scan_ptr
    MOV A0,[A0]
    LEA A1,free_start
    MOV R0,[A0+4]
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,hole_merge_left_hi
    JMP hole_merge_right_test
hole_merge_left_hi:
    MOV R0,[A0+6]
    MOV R1,[A1+2]
    SUB R0,R1
    JZ R0,hole_merge_left
    JMP hole_merge_right_test
hole_merge_left:
    MOV A1,[A0]
    LEA A2,free_start
    MOV [A2],A1
    CALL A2,hole_remove_ptr
    JMP hole_merge_restart
hole_merge_right_test:
    LEA A1,free_end
    MOV R0,[A0]
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,hole_merge_right_hi
    JMP hole_merge_next
hole_merge_right_hi:
    MOV R0,[A0+2]
    MOV R1,[A1+2]
    SUB R0,R1
    JZ R0,hole_merge_right
    JMP hole_merge_next
hole_merge_right:
    MOV A1,A0
    ADD A1,#4
    MOV A1,[A1]
    LEA A2,free_end
    MOV [A2],A1
    CALL A2,hole_remove_ptr
    JMP hole_merge_restart
hole_merge_next:
    ADD A0,#8
    LEA A1,hole_scan_ptr
    MOV [A1],A0
    LEA A1,hole_scan_left
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    JMP hole_merge_scan
hole_merge_done:
    LEA A0,free_end
    MOV A0,[A0]
    LEA A1,module_next_addr
    MOV A1,[A1]
    ; End == high-water: trim high-water and discard the hole.
    CALL A2,addr_lt
    JZ R0,hole_free_trim_top
    JMP hole_free_append
hole_free_trim_top:
    LEA A0,free_start
    MOV A0,[A0]
    LEA A1,module_next_addr
    MOV [A1],A0
    JMP hole_free_end
hole_free_append:
    LEA A0,hole_count
    MOV R0,[A0]
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    LEA A1,hole_table_ptr
    MOV A1,[A1]
    ADD A1,R0
    LEA A0,free_start
    MOV A0,[A0]
    MOV [A1],A0
    LEA A0,free_end
    MOV A0,[A0]
    ADD A1,#4
    MOV [A1],A0
    LEA A0,hole_count
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
hole_free_end:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Before starting LOAD, prefer a previously freed hole when its capacity fits.
; No hole changes until both transfer and module validation have succeeded.
hole_choose_for_load:
    ADD A3,#-4
    MOV [A3],A2
    MOV A0,#0
    LEA A1,hole_selected
    MOV [A1],A0
    LEA A0,hole_table_ptr
    MOV A0,[A0]
    LEA A1,hole_scan_ptr
    MOV [A1],A0
    LEA A0,hole_count
    MOV R0,[A0]
    LEA A1,hole_scan_left
    MOV [A1],R0
hole_choose_loop:
    LEA A1,hole_scan_left
    MOV R0,[A1]
    JZ R0,hole_choose_done
    LEA A0,hole_scan_ptr
    MOV A0,[A0]
    MOV A0,[A0]
    LEA A1,hole_candidate
    MOV [A1],A0
    LEA A1,load_size
    MOV R0,[A1]
    MOV R1,[A1+2]
    CALL A2,addr_add_u32
    LEA A1,load_size
    MOV R2,[A1]
    MOV R3,#1
    NAND R2,R3
    NAND R2,R2
    JZ R2,hole_choose_even
    ADD A0,#1
hole_choose_even:
    LEA A1,hole_scan_ptr
    MOV A1,[A1]
    ADD A1,#4
    MOV A1,[A1]
    CALL A2,addr_le
    JZ R0,hole_choose_next
    LEA A0,hole_scan_ptr
    MOV A0,[A0]
    LEA A1,hole_selected
    MOV [A1],A0
    LEA A1,hole_candidate
    MOV A0,[A1]
    LEA A1,load_base_addr
    MOV [A1],A0
    JMP hole_choose_done
hole_choose_next:
    LEA A0,hole_scan_ptr
    MOV A0,[A0]
    ADD A0,#8
    LEA A1,hole_scan_ptr
    MOV [A1],A0
    LEA A1,hole_scan_left
    MOV R0,[A1]
    ADD R0,#-1
    MOV [A1],R0
    JMP hole_choose_loop
hole_choose_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

hole_commit_load:
    ; A0 = aligned end of newly loaded module; selected hole still exists.
    ADD A3,#-4
    MOV [A3],A2
    LEA A1,hole_selected
    MOV A1,[A1]
    LEA A2,hole_commit_end
    MOV [A2],A0
    MOV [A1],A0
    MOV R0,[A1+4]
    LEA A0,hole_commit_end
    MOV R1,[A0]
    SUB R0,R1
    JZ R0,hole_commit_hi
    JMP hole_commit_done
hole_commit_hi:
    MOV R0,[A1+6]
    MOV R1,[A0+2]
    SUB R0,R1
    JZ R0,hole_commit_remove
    JMP hole_commit_done
hole_commit_remove:
    MOV A0,A1
    CALL A2,hole_remove_ptr
hole_commit_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

find_namespace_string:
    ADD A3,#-4
    MOV [A3],A2
    ADD A3,#-4
    MOV [A3],A1
    MOV R3,#0
find_namespace_string_loop:
    LEA A1,module_table_ptr
    MOV A1,[A1]
    ADD A1,R3
    MOV R0,[A1]
    JZ R0,find_namespace_string_high_test
    JMP find_namespace_string_nonzero
find_namespace_string_high_test:
    MOV R0,[A1+2]
    JZ R0,find_namespace_string_absent
find_namespace_string_nonzero:
    MOV A0,[A1]
    MOV A1,[A3]
    CALL A2,strcmp_bytes
    JZ R0,find_namespace_string_found
    ADD R3,#MODULE_REC_SIZE
    JMP find_namespace_string_loop
find_namespace_string_found:
    MOV R0,#0
    JMP find_namespace_string_return
find_namespace_string_absent:
    MOV R0,#1
find_namespace_string_return:
    ADD A3,#4
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Cold initialization or full release: restore the resident small vectors.
registry_reset_static:
    LEA A0,module_table
    LEA A1,module_table_ptr
    MOV [A1],A0
    LEA A0,dynamic_table
    LEA A1,dynamic_table_ptr
    MOV [A1],A0
    LEA A0,hole_table
    LEA A1,hole_table_ptr
    MOV [A1],A0
    MOV R0,#INIT_MODULES
    LEA A1,registry_capacity
    MOV [A1],R0
    MOV A0,#0
    LEA A1,registry_base
    MOV [A1],A0
    LEA A1,registry_end
    MOV [A1],A0
    ; Clear all initial module records. The old resident vector can contain
    ; stale descriptors from before its first migration. A later LOAD must
    ; always encounter a clean sentinel, even after full reclaim and reuse.
    LEA A1,module_table
    MOV R0,#0
    MOV R1,#MODULE_TABLE_WORDS
registry_static_module_clear:
    MOV [A1],R0
    ADD A1,#2
    ADD R1,#-1
    JZ R1,registry_static_dyn_begin
    JMP registry_static_module_clear
registry_static_dyn_begin:
    LEA A1,dynamic_table
    MOV R1,#264 ; 33 descriptors * 8 words
registry_static_dyn_clear:
    MOV [A1],R0
    ADD A1,#2
    ADD R1,#-1
    JZ R1,registry_static_done
    JMP registry_static_dyn_clear
registry_static_done:
    RET A2

registry_release_empty:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,registry_base
    MOV A0,[A0]
    LEA A1,registry_base
    MOV R0,[A1]
    JZ R0,registry_release_hi
    JMP registry_release_live
registry_release_hi:
    MOV R0,[A1+2]
    JZ R0,registry_release_reset
registry_release_live:
    LEA A1,free_start
    MOV [A1],A0
    LEA A0,registry_end
    MOV A0,[A0]
    LEA A1,free_end
    MOV [A1],A0
    CALL A2,hole_free
registry_release_reset:
    CALL A2,registry_reset_static
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; Only after all validation/CRC checks. No live state changes on insufficient
; space. Growth allocates a single aligned block above the staged image and
; current high-water. Old block becomes a normal reusable hole. Neither pool
; nor transient arena metadata is changed. Existing module bases stay fixed.
registry_prepare_load:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,load_base_addr
    MOV A0,[A0]
    LEA A1,load_size
    MOV R0,[A1]
    MOV R1,[A1+2]
    CALL A2,addr_add_u32
    MOV R2,R0
    MOV R1,#1
    NAND R2,R1
    NAND R2,R2
    JZ R2,registry_payload_even
    ADD A0,#1
registry_payload_even:
    LEA A1,registry_payload_end
    MOV [A1],A0
    LEA A1,module_count
    MOV R0,[A1]
    ADD R0,#1
    LEA A1,registry_required_modules
    MOV [A1],R0
    LEA A1,dynamic_count
    MOV R0,[A1]
    LEA A1,load_command_count
    MOV R1,[A1]
    ADD R0,R1
    LEA A1,registry_required_commands
    MOV [A1],R0
    LEA A1,registry_capacity
    MOV R3,[A1]
registry_capacity_loop:
    LEA A1,registry_required_modules
    MOV R0,[A1]
    MOV R2,R3
    LT R2,R0
    JZ R2,registry_capacity_commands
    JMP registry_capacity_double
registry_capacity_commands:
    LEA A1,registry_required_commands
    MOV R0,[A1]
    MOV R2,R3
    ADD R2,R2
    LT R2,R0
    JZ R2,registry_capacity_found
registry_capacity_double:
    ADD R3,R3
    JMP registry_capacity_loop
registry_capacity_found:
    LEA A1,registry_new_cap
    MOV [A1],R3
    LEA A1,registry_capacity
    MOV R0,[A1]
    SUB R0,R3
    JZ R0,registry_commit_payload
    ; new base = max(payload end, high-water).
    LEA A0,registry_payload_end
    MOV A0,[A0]
    LEA A1,module_next_addr
    MOV A1,[A1]
    CALL A2,addr_lt
    JZ R0,registry_new_base_ready
    MOV A0,A1
registry_new_base_ready:
    LEA A1,registry_new_base
    MOV [A1],A0
    ; module (N+1)*14, command (2N+1)*16, hole (N+2)*8.
    LEA A1,registry_new_cap
    MOV R0,[A1]
    ADD R0,#1
    MOV R1,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    SUB R0,R1
    SUB R0,R1
    CALL A2,addr_add_u16
    LEA A1,registry_new_dyn
    MOV [A1],A0
    LEA A1,registry_new_cap
    MOV R0,[A1]
    ADD R0,R0
    ADD R0,#1
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ; cap 1024 implies 32784 bytes, use unsigned addition.
    CALL A2,addr_add_u16
    LEA A1,registry_new_hole
    MOV [A1],A0
    LEA A1,registry_new_cap
    MOV R0,[A1]
    ADD R0,#2
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    CALL A2,addr_add_u16
    LEA A1,registry_new_end
    MOV [A1],A0
    LEA A1,arena_next_addr
    MOV A1,[A1]
    CALL A2,addr_le
    JZ R0,registry_no_space
registry_commit_payload:
    ; Commit old hole BEFORE moving the hole directory (its saved pointer
    ; points into the old directory). For append set high-water to payload end.
    LEA A0,registry_payload_end
    MOV A0,[A0]
    LEA A1,hole_selected
    MOV R0,[A1]
    JZ R0,registry_selected_hi
    JMP registry_commit_hole
registry_selected_hi:
    MOV R0,[A1+2]
    JZ R0,registry_commit_append
registry_commit_hole:
    CALL A2,hole_commit_load
    JMP registry_commit_growth
registry_commit_append:
    LEA A1,module_next_addr
    MOV [A1],A0
registry_commit_growth:
    LEA A1,registry_new_cap
    MOV R0,[A1]
    LEA A1,registry_capacity
    MOV R1,[A1]
    SUB R0,R1
    JZ R0,registry_success
    ; Zero the new block including sentinel and all unused slots.
    LEA A0,registry_new_base
    MOV A0,[A0]
    LEA A1,registry_new_cap
    MOV R1,[A1]
    MOV R2,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    ADD R1,R1
    SUB R1,R2
    SUB R1,R2
    SUB R1,R2
    SUB R1,R2
    SUB R1,R2
    ADD R1,#23
    MOV R0,#0
registry_zero_loop:
    MOV [A0],R0
    ADD A0,#2
    ADD R1,#-1
    JZ R1,registry_copy_modules
    JMP registry_zero_loop
registry_copy_modules:
    LEA A0,module_table_ptr
    MOV A0,[A0]
    LEA A1,registry_new_base
    MOV A1,[A1]
    LEA A2,module_count
    MOV R0,[A2]
    MOV R1,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    SUB R0,R1
    CALL A2,registry_copy_words
    LEA A0,dynamic_table_ptr
    MOV A0,[A0]
    LEA A1,registry_new_dyn
    MOV A1,[A1]
    LEA A2,dynamic_count
    MOV R0,[A2]
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    CALL A2,registry_copy_words
    LEA A0,hole_table_ptr
    MOV A0,[A0]
    LEA A1,registry_new_hole
    MOV A1,[A1]
    LEA A2,hole_count
    MOV R0,[A2]
    ADD R0,R0
    ADD R0,R0
    CALL A2,registry_copy_words
    ; Preserve old allocation before publishing new roots.
    LEA A0,registry_base
    MOV A0,[A0]
    LEA A1,free_start
    MOV [A1],A0
    LEA A0,registry_end
    MOV A0,[A0]
    LEA A1,free_end
    MOV [A1],A0
    LEA A0,registry_new_base
    MOV A0,[A0]
    LEA A1,registry_base
    MOV [A1],A0
    LEA A1,module_table_ptr
    MOV [A1],A0
    LEA A0,registry_new_dyn
    MOV A0,[A0]
    LEA A1,dynamic_table_ptr
    MOV [A1],A0
    LEA A0,registry_new_hole
    MOV A0,[A0]
    LEA A1,hole_table_ptr
    MOV [A1],A0
    LEA A0,registry_new_end
    MOV A0,[A0]
    LEA A1,registry_end
    MOV [A1],A0
    LEA A1,module_next_addr
    MOV [A1],A0
    LEA A0,registry_new_cap
    MOV R0,[A0]
    LEA A1,registry_capacity
    MOV [A1],R0
    LEA A1,free_start
    MOV R0,[A1]
    JZ R0,registry_old_hi
    JMP registry_free_old
registry_old_hi:
    MOV R0,[A1+2]
    JZ R0,registry_success
registry_free_old:
    CALL A2,hole_free
registry_success:
    MOV R0,#0
    JMP registry_prepare_return
registry_no_space:
    MOV R0,#1
registry_prepare_return:
    MOV A2,[A3]
    ADD A3,#4
    RET A2
registry_copy_words:
    ; A0 source, A1 destination, R0 word count.
    JZ R0,registry_copy_done
registry_copy_loop:
    MOV R1,[A0]
    MOV [A1],R1
    ADD A0,#2
    ADD A1,#2
    ADD R0,#-1
    JZ R0,registry_copy_done
    JMP registry_copy_loop
registry_copy_done:
    RET A2

cmd_load:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,get_load_args
    JZ R2,cmd_load_args_ok
    CALL A2,print_number_error
    JMP cmd_load_finish
cmd_load_args_ok:
    LEA A1,load_size
    MOV [A1],A0
    MOV R0,[A1]
    JZ R0,cmd_load_check_hi
    JMP cmd_load_size_nonzero
cmd_load_check_hi:
    MOV R0,[A1+2]
    JZ R0,cmd_load_bad_size
cmd_load_size_nonzero:
    LEA A0,load_expected
    MOV [A0],R1
    ; Choose a reusable hole if possible; otherwise append at the high-water.
    LEA A0,module_next_addr
    MOV A0,[A0]
    LEA A1,load_base_addr
    MOV [A1],A0
    CALL A2,hole_choose_for_load
    LEA A0,load_base_addr
    MOV A0,[A0]
    LEA A1,load_size
    MOV R0,[A1]
    MOV R1,[A1+2]
    CALL A2,addr_add_u32
    LEA A1,load_base_addr
    MOV A1,[A1]
    CALL A2,addr_lt
    JZ R0,cmd_load_address_no_wrap
    JMP cmd_load_space_error
cmd_load_address_no_wrap:
    ; A0 still holds end address (addr_lt preserves its operands).
    LEA A1,load_size
    MOV R0,[A1]
    MOV R1,#1
    NAND R0,R1
    NAND R0,R0
    JZ R0,cmd_load_end_aligned
    ADD A0,#1
cmd_load_end_aligned:
    LEA A1,arena_next_addr
    MOV A1,[A1]
    CALL A2,addr_le
    JZ R0,cmd_load_space_error
cmd_load_space_ok:
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,cmd_load_uart_transfer
    LEA A0,msg_load_send_data
    CALL A2,puts
    CALL A2,link_load_receive_data
    JZ R0,cmd_load_received
    MOV R1,R0
    ADD R1,#-1
    JZ R1,cmd_load_data_error
    ; Session close/transport loss: DATA object remains unregistered. Backend
    ; transition/recovery state was already handled by the LINK receiver.
    JMP cmd_load_finish
cmd_load_data_error:
    LEA A0,msg_load_data
    CALL A2,puts
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_uart_transfer:
    LEA A0,load_size
    MOV R0,[A0+2]
    JZ R0,cmd_load_raw_u16_ok
    JMP cmd_load_bad_size
cmd_load_raw_u16_ok:
    LEA A0,msg_load_send
    CALL A2,puts
    LEA A1,load_base_addr
    MOV A1,[A1]
    LEA A0,load_size
    MOV R0,[A0]
    LEA A0,load_remaining
    MOV [A0],R0
    MOV R0,#0
    LEA A0,load_sum
    MOV [A0],R0
cmd_load_word_loop:
    LEA A0,load_remaining
    MOV R3,[A0]
    JZ R3,cmd_load_received
    CALL A2,read_hex_byte
    JZ R1,cmd_load_low_ok
    JMP cmd_load_transfer_error
cmd_load_low_ok:
    ADD A3,#-2
    MOV [A3],R0
    LEA A0,load_sum
    MOV R2,[A0]
    ADD R2,R0
    MOV [A0],R2
    LEA A0,load_remaining
    MOV R3,[A0]
    ADD R3,#-1
    MOV [A0],R3
    JZ R3,cmd_load_store_odd
    CALL A2,read_hex_byte
    JZ R1,cmd_load_high_ok
    ADD A3,#2
    JMP cmd_load_transfer_error
cmd_load_high_ok:
    LEA A0,load_sum
    MOV R2,[A0]
    ADD R2,R0
    MOV [A0],R2
    LEA A0,load_remaining
    MOV R3,[A0]
    ADD R3,#-1
    MOV [A0],R3
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    MOV R2,[A3]
    ADD A3,#2
    ADD R0,R2
    MOV [A1],R0
    ADD A1,#2
    JMP cmd_load_word_loop
cmd_load_store_odd:
    MOV R0,[A3]
    ADD A3,#2
    MOV [A1],R0
    ADD A1,#2
    JMP cmd_load_received
cmd_load_received:
    LEA A0,load_sum
    MOV R0,[A0]
    LEA A0,load_expected
    MOV R1,[A0]
    SUB R0,R1
    JZ R0,cmd_load_checksum_ok
    LEA A0,msg_load_sum
    CALL A2,puts
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_checksum_ok:
    LEA A0,load_base_addr
    MOV A1,[A0]
    CALL A2,validate_module
    JZ R0,cmd_load_module_ok
    MOV R2,R0
    ADD R2,#-2
    JZ R2,cmd_load_name_exists
    MOV R2,R0
    ADD R2,#-3
    JZ R2,cmd_load_name_invalid
    MOV R2,R0
    ADD R2,#-4
    JZ R2,cmd_load_abi_error
    MOV R2,R0
    ADD R2,#-5
    JZ R2,cmd_load_command_slots
    MOV R2,R0
    ADD R2,#-6
    JZ R2,cmd_load_module_slots
    LEA A0,msg_load_module
    CALL A2,puts
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_command_slots:
    LEA A0,msg_load_command_slots
    CALL A2,puts
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_module_slots:
    LEA A0,msg_load_module_slots
    CALL A2,puts
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_abi_error:
    LEA A0,msg_load_abi
    CALL A2,puts
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_name_exists:
    LEA A0,msg_name_exists
    CALL A2,puts
    CALL A2,print_validation_bad_name
    CALL A2,print_crlf
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_name_invalid:
    LEA A0,msg_name_invalid
    CALL A2,puts
    CALL A2,print_validation_bad_name
    CALL A2,print_crlf
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_module_ok:
    CALL A2,registry_prepare_load
    JZ R0,cmd_load_registry_ok
    LEA A0,msg_registry_space
    CALL A2,puts
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_registry_ok:
    ADD A3,#-2
    MOV [A3],R1
    LEA A0,load_base_addr
    MOV A1,[A0]
    LEA A0,msg_load_ok
    CALL A2,puts
    LEA A0,load_namespace_ptr
    MOV A0,[A0]
    CALL A2,puts
    CALL A2,print_crlf
    LEA A0,load_base_addr
    MOV A1,[A0]
    MOV R1,[A3]
    ADD A3,#2
    CALL A2,register_module
    CALL A2,register_module_name
    JMP cmd_load_finish
cmd_load_space_error:
    LEA A0,msg_load_space
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_bad_size:
    LEA A0,msg_load_size
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_transfer_error:
    MOV R2,R1
    ADD R2,#-2
    JZ R2,cmd_load_timeout
    MOV R2,R1
    ADD R2,#-3
    JZ R2,cmd_load_abort
    MOV R2,R1
    ADD R2,#-4
    JZ R2,cmd_load_io
    LEA A0,msg_load_hex
    CALL A2,puts
    JMP cmd_load_transfer_recover
cmd_load_timeout:
    LEA A0,msg_load_timeout
    CALL A2,puts
    JMP cmd_load_transfer_recover
cmd_load_abort:
    LEA A0,msg_load_abort
    CALL A2,puts
    JMP cmd_load_transfer_recover
cmd_load_io:
    LEA A0,msg_io
    CALL A2,puts
cmd_load_transfer_recover:
    CALL A2,drain_rx_idle
    LEA A0,msg_not_loaded
    CALL A2,puts
    JMP cmd_load_finish
cmd_load_finish:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

os_ill_halt:
    ; Precise illegal-instruction trap target: stop predictably.
    LEA A0,msg_fault
    CALL A2,puts
os_ill_forever:
    JMP os_ill_forever

; ---------------------------------------------------------------------------
; Resident root registry remains compact and image-relative. Dynamic module
; placement is U32; Module Format 5 descriptor fields remain module-relative.
; ---------------------------------------------------------------------------

command_table:
    .word name_help-os_base, cmd_help-os_base, 0, 0, sig_help-os_base
    .word name_about-os_base, cmd_about-os_base, 0, 0, sig_about-os_base
    .word name_linkterm-os_base, cmd_linkterm-os_base, 0, 0, sig_linkterm-os_base
    .word name_raw-os_base, link_leave_for_raw-os_base, 0, 0, name_raw-os_base
    .word name_termclear-os_base, cmd_termclear-os_base, 0, 0, name_termclear-os_base
    .word name_echo-os_base, cmd_echo-os_base, 0, 7, sig_echo-os_base
    .word name_load-os_base, cmd_load-os_base, 2, 2, sig_load-os_base
    .word name_unload-os_base, cmd_unload-os_base, 1, 1, sig_unload-os_base
    .word name_dmem-os_base, cmd_dmem-os_base, 1, 2, sig_dmem-os_base
    .word name_pool-os_base, cmd_pool-os_base, 1, 3, sig_pool-os_base
    .word 0,0,0,0,0

; Names used for dispatch (ASCII bytes).
name_help: .byte 0x48,0x45,0x4C,0x50,0
name_about: .byte 0x41,0x42,0x4F,0x55,0x54,0
name_linkterm: .byte 0x4C,0x49,0x4E,0x4B,0x54,0x45,0x52,0x4D,0x00
name_echo: .byte 0x45,0x43,0x48,0x4F,0
name_load: .byte 0x4C,0x4F,0x41,0x44,0
name_unload: .byte 0x55,0x4E,0x4C,0x4F,0x41,0x44,0
name_dmem: .byte 0x44,0x4D,0x45,0x4D,0x00
name_dmem_stat_sub: .byte 0x53,0x54,0x41,0x54,0x00
name_dmem_alloc_sub: .byte 0x41,0x4C,0x4C,0x4F,0x43,0x00
name_dmem_mark_sub: .byte 0x4D,0x41,0x52,0x4B,0x00
name_dmem_release_sub: .byte 0x52,0x45,0x4C,0x45,0x41,0x53,0x45,0x00
name_dmem_reset_sub: .byte 0x52,0x45,0x53,0x45,0x54,0x00
name_pool: .byte 0x50,0x4F,0x4F,0x4C,0x00
name_pool_stat_sub: .byte 0x53,0x54,0x41,0x54,0x00
name_pool_create_sub: .byte 0x43,0x52,0x45,0x41,0x54,0x45,0x00
name_pool_get_sub: .byte 0x47,0x45,0x54,0x00
name_pool_free_sub: .byte 0x46,0x52,0x45,0x45,0x00
name_pool_destroy_sub: .byte 0x44,0x45,0x53,0x54,0x52,0x4F,0x59,0x00
name_add: .byte 0x41,0x44,0x44,0
name_sub: .byte 0x53,0x55,0x42,0
name_nand: .byte 0x4E,0x41,0x4E,0x44,0
name_not: .byte 0x4E,0x4F,0x54,0
name_and: .byte 0x41,0x4E,0x44,0
name_or: .byte 0x4F,0x52,0
name_xor: .byte 0x58,0x4F,0x52,0
name_shl: .byte 0x53,0x48,0x4C,0
name_mul: .byte 0x4D,0x55,0x4C,0
name_div: .byte 0x44,0x49,0x56,0
name_mod: .byte 0x4D,0x4F,0x44,0
name_print: .byte 0x50,0x52,0x49,0x4E,0x54,0
name_parse: .byte 0x50,0x41,0x52,0x53,0x45,0
name_print32_cmd: .byte 0x50,0x52,0x49,0x4E,0x54,0x33,0x32,0
name_parse32_cmd: .byte 0x50,0x41,0x52,0x53,0x45,0x33,0x32,0

; Human-readable signatures.
sig_help: .byte 0x48,0x45,0x4C,0x50,0
sig_about: .byte 0x41,0x42,0x4F,0x55,0x54,0
sig_linkterm: .byte 0x4C,0x49,0x4E,0x4B,0x54,0x45,0x52,0x4D,0
sig_echo: .byte 0x45,0x43,0x48,0x4F,0x20,0x5B,0x74,0x65,0x78,0x74,0x20,0x2E,0x2E,0x2E,0x5D,0
sig_load: .byte 0x4C,0x4F,0x41,0x44,0x20,0x3C,0x62,0x79,0x74,0x65,0x73,0x3E,0x20,0x3C,0x73,0x75,0x6D,0x31,0x36,0x3E,0
sig_unload: .byte 0x55,0x4E,0x4C,0x4F,0x41,0x44,0x20,0x3C,0x6E,0x61,0x6D,0x65,0x73,0x70,0x61,0x63,0x65,0x3E,0
sig_dmem: .byte 0x44,0x4D,0x45,0x4D,0x20,0x3C,0x53,0x54,0x41,0x54,0x7C,0x41,0x4C,0x4C,0x4F,0x43,0x7C,0x4D,0x41,0x52,0x4B,0x7C,0x52,0x45,0x4C,0x45,0x41,0x53,0x45,0x7C,0x52,0x45,0x53,0x45,0x54,0x3E,0x20,0x5B,0x62,0x79,0x74,0x65,0x73,0x5D,0x00
sig_pool: .byte 0x50,0x4F,0x4F,0x4C,0x20,0x3C,0x53,0x54,0x41,0x54,0x7C,0x43,0x52,0x45,0x41,0x54,0x45,0x7C,0x47,0x45,0x54,0x7C,0x46,0x52,0x45,0x45,0x7C,0x44,0x45,0x53,0x54,0x52,0x4F,0x59,0x3E,0x20,0x5B,0x61,0x72,0x67,0x73,0x5D,0x00
sig_add: .byte 0x41,0x44,0x44,0x20,0x3C,0x61,0x3E,0x20,0x3C,0x62,0x3E,0
sig_sub: .byte 0x53,0x55,0x42,0x20,0x3C,0x61,0x3E,0x20,0x3C,0x62,0x3E,0
sig_nand: .byte 0x4E,0x41,0x4E,0x44,0x20,0x3C,0x61,0x3E,0x20,0x3C,0x62,0x3E,0
sig_not: .byte 0x4E,0x4F,0x54,0x20,0x3C,0x61,0x3E,0
sig_and: .byte 0x41,0x4E,0x44,0x20,0x3C,0x61,0x3E,0x20,0x3C,0x62,0x3E,0
sig_or: .byte 0x4F,0x52,0x20,0x3C,0x61,0x3E,0x20,0x3C,0x62,0x3E,0
sig_xor: .byte 0x58,0x4F,0x52,0x20,0x3C,0x61,0x3E,0x20,0x3C,0x62,0x3E,0
sig_shl: .byte 0x53,0x48,0x4C,0x20,0x3C,0x61,0x3E,0
sig_mul: .byte 0x4D,0x55,0x4C,0x20,0x3C,0x61,0x3E,0x20,0x3C,0x62,0x3E,0
sig_div: .byte 0x44,0x49,0x56,0x20,0x3C,0x61,0x3E,0x20,0x3C,0x62,0x3E,0
sig_mod: .byte 0x4D,0x4F,0x44,0x20,0x3C,0x61,0x3E,0x20,0x3C,0x62,0x3E,0
sig_print: .byte 0x50,0x52,0x49,0x4E,0x54,0x20,0x3C,0x76,0x61,0x6C,0x75,0x65,0x3E,0x20,0x3C,0x62,0x61,0x73,0x65,0x3E,0
sig_parse: .byte 0x50,0x41,0x52,0x53,0x45,0x20,0x3C,0x74,0x65,0x78,0x74,0x3E,0x20,0x3C,0x62,0x61,0x73,0x65,0x3E,0
sig_print32_cmd: .byte 0x50,0x52,0x49,0x4E,0x54,0x33,0x32,0x20,0x3C,0x76,0x61,0x6C,0x75,0x65,0x3E,0x20,0x3C,0x62,0x61,0x73,0x65,0x3E,0
sig_parse32_cmd: .byte 0x50,0x41,0x52,0x53,0x45,0x33,0x32,0x20,0x3C,0x74,0x65,0x78,0x74,0x3E,0x20,0x3C,0x62,0x61,0x73,0x65,0x3E,0

; Extra globally reserved identifiers not necessarily present as shell commands.
reserved_name_table:
    ; Former resident calculation/conversion commands remain reserved even
    ; though they are no longer dispatchable from the interactive shell.
    .word name_add-os_base, name_sub-os_base, name_nand-os_base, name_not-os_base
    .word name_and-os_base, name_or-os_base, name_xor-os_base, name_shl-os_base
    .word name_mul-os_base, name_div-os_base, name_mod-os_base
    .word name_print-os_base, name_parse-os_base
    .word name_mov-os_base, name_lt-os_base, name_shr-os_base, name_mova-os_base
    .word name_adda-os_base, name_jz-os_base, name_call-os_base, name_lea-os_base
    .word name_jmp-os_base, name_iret-os_base
    .word name_putc-os_base, name_write-os_base, name_parse16-os_base
    .word name_print16-os_base, name_getc-os_base, name_get_abi_info-os_base
    .word name_parse32_cmd-os_base, name_print32_cmd-os_base
    .word name_send-os_base, name_recv-os_base
    .word name_getkey-os_base, name_readline-os_base
    .word 0

name_mov: .byte 0x4D,0x4F,0x56,0
name_lt: .byte 0x4C,0x54,0
name_shr: .byte 0x53,0x48,0x52,0
name_mova: .byte 0x4D,0x4F,0x56,0x41,0
name_adda: .byte 0x41,0x44,0x44,0x41,0
name_jz: .byte 0x4A,0x5A,0
name_call: .byte 0x43,0x41,0x4C,0x4C,0
name_lea: .byte 0x4C,0x45,0x41,0
name_jmp: .byte 0x4A,0x4D,0x50,0
name_iret: .byte 0x49,0x52,0x45,0x54,0
name_putc: .byte 0x50,0x55,0x54,0x43,0
name_write: .byte 0x57,0x52,0x49,0x54,0x45,0
name_parse16: .byte 0x50,0x41,0x52,0x53,0x45,0x31,0x36,0
name_print16: .byte 0x50,0x52,0x49,0x4E,0x54,0x31,0x36,0
name_getc: .byte 0x47,0x45,0x54,0x43,0
name_get_abi_info: .byte 0x47,0x45,0x54,0x5F,0x41,0x42,0x49,0x5F,0x49,0x4E,0x46,0x4F,0
name_send: .byte 0x53,0x45,0x4E,0x44,0
name_recv: .byte 0x52,0x45,0x43,0x56,0
name_getkey: .byte 0x47,0x45,0x54,0x4B,0x45,0x59,0
name_readline: .byte 0x52,0x45,0x41,0x44,0x4C,0x49,0x4E,0x45,0

msg_banner: .byte 67,101,80,114,85,103,110,97,32,79,83,32,48,46,49,54,46,48,32,68,89,78,82,69,71,32,82,67,49,10,82,52,65,51,50,32,73,83,65,32,51,46,48,10,84,121,112,101,32,72,69,76,80,46,10,0
msg_prompt: .byte 0x3E,0x20,0
msg_linkterm_ok: .byte 0x4F,0x4B,0x20,0x4C,0x49,0x4E,0x4B,0x20,0x54,0x45,0x52,0x4D,0x49,0x4E,0x41,0x4C,0x20,0x31,0x0A,0x00
msg_linkterm_active: .byte 0x4C,0x49,0x4E,0x4B,0x20,0x54,0x45,0x52,0x4D,0x49,0x4E,0x41,0x4C,0x20,0x41,0x43,0x54,0x49,0x56,0x45,0x0A,0x00
msg_linkterm_fail: .byte 0x45,0x52,0x52,0x20,0x4C,0x49,0x4E,0x4B,0x20,0x54,0x45,0x52,0x4D,0x49,0x4E,0x41,0x4C,0x0A,0x00
msg_link_io: .byte 0x45,0x52,0x52,0x20,0x4C,0x49,0x4E,0x4B,0x20,0x49,0x2F,0x4F,0x0A,0x00
msg_stack_abort: .byte 10,69,82,82,32,83,84,65,67,75,32,79,86,69,82,70,76,79,87,58,32,77,79,68,85,76,69,32,65,66,79,82,84,69,68,10,0
msg_stack_fault: .byte 10,69,82,82,32,83,84,65,67,75,32,70,65,85,76,84,58,32,82,69,66,79,79,84,32,79,83,10,0
msg_stack_disabled: .byte 69,82,82,32,83,84,65,67,75,32,76,79,67,75,69,68,10,0
msg_break: .byte 0x0A,0x42,0x52,0x45,0x41,0x4B,0x0A,0
msg_help_head:
    .byte 0x43,0x6F,0x6D,0x6D,0x61,0x6E,0x64,0x73,0x3A,0x0A,0
msg_about: .byte 67,101,80,114,85,103,110,97,32,79,83,32,98,97,115,101,100,32,111,110,32,48,46,49,53,46,50,32,83,84,65,66,76,69,59,32,65,80,80,50,32,79,75,32,10,65,66,73,32,48,46,49,50,59,32,115,105,110,103,108,101,45,102,108,105,103,104,116,32,110,117,109,101,114,105,99,45,100,101,115,99,114,105,112,116,111,114,32,97,112,112,108,105,99,97,116,105,111,110,32,100,105,115,112,97,116,99,104,10,0
msg_usage: .byte 0x55,0x53,0x41,0x47,0x45,0x3A,0x20,0
msg_unknown: .byte 0x45,0x52,0x52,0x20,0x55,0x4E,0x4B,0x4E,0x4F,0x57,0x4E,0x3A,0x20,0
msg_namespace_usage_tail: .byte 0x20,0x3C,0x63,0x6F,0x6D,0x6D,0x61,0x6E,0x64,0x3E,0x20,0x5B,0x61,0x72,0x67,0x73,0x20,0x2E,0x2E,0x2E,0x5D,0x0A,0x00
msg_bad_number: .byte 0x45,0x52,0x52,0x20,0x4E,0x55,0x4D,0x42,0x45,0x52,0x0A,0
msg_bad_base: .byte 0x45,0x52,0x52,0x20,0x42,0x41,0x53,0x45,0x0A,0
msg_div_zero: .byte 0x45,0x52,0x52,0x20,0x44,0x49,0x56,0x30,0x0A,0
msg_result: .byte 0x3D,0x20,0
msg_load_send: .byte 0x53,0x45,0x4E,0x44,0x20,0x48,0x45,0x58,0x0A,0
msg_load_send_data: .byte 0x53,0x45,0x4E,0x44,0x20,0x44,0x41,0x54,0x41,0x0A,0
msg_load_ok: .byte 0x4C,0x4F,0x41,0x44,0x45,0x44,0x20,0
msg_name_exists: .byte 0x45,0x52,0x52,0x20,0x4E,0x41,0x4D,0x45,0x20,0x45,0x58,0x49,0x53,0x54,0x53,0x3A,0x20,0
msg_name_invalid: .byte 0x45,0x52,0x52,0x20,0x4E,0x41,0x4D,0x45,0x20,0x49,0x4E,0x56,0x41,0x4C,0x49,0x44,0x3A,0x20,0
msg_not_loaded: .byte 0x4E,0x4F,0x54,0x20,0x4C,0x4F,0x41,0x44,0x45,0x44,0x0A,0
msg_unload_ok: .byte 0x55,0x4E,0x4C,0x4F,0x41,0x44,0x45,0x44,0x20,0
msg_unload_none: .byte 0x45,0x52,0x52,0x20,0x4E,0x4F,0x20,0x4D,0x4F,0x44,0x55,0x4C,0x45,0x53,0x0A,0
msg_unload_unknown: .byte 0x45,0x52,0x52,0x20,0x4E,0x4F,0x20,0x53,0x55,0x43,0x48,0x20,0x4D,0x4F,0x44,0x55,0x4C,0x45,0x3A,0x20,0
msg_loaded_item: .byte 0x2B,0x20,0
msg_load_size: .byte 0x45,0x52,0x52,0x20,0x53,0x49,0x5A,0x45,0x0A,0
msg_load_space: .byte 0x45,0x52,0x52,0x20,0x4D,0x4F,0x44,0x55,0x4C,0x45,0x20,0x53,0x50,0x41,0x43,0x45,0x0A,0
msg_load_hex: .byte 0x45,0x52,0x52,0x20,0x48,0x45,0x58,0x0A,0
msg_load_data: .byte 0x45,0x52,0x52,0x20,0x44,0x41,0x54,0x41,0x0A,0
msg_load_sum: .byte 0x45,0x52,0x52,0x20,0x53,0x55,0x4D,0x0A,0
msg_load_module: .byte 0x45,0x52,0x52,0x20,0x4D,0x4F,0x44,0x55,0x4C,0x45,0x0A,0
msg_registry_space: .byte 69,82,82,32,82,69,71,73,83,84,82,89,32,83,80,65,67,69,10,0
msg_load_command_slots: .byte 0x45,0x52,0x52,0x20,0x43,0x4F,0x4D,0x4D,0x41,0x4E,0x44,0x20,0x53,0x4C,0x4F,0x54,0x53,0x0A,0
msg_load_module_slots: .byte 0x45,0x52,0x52,0x20,0x4D,0x4F,0x44,0x55,0x4C,0x45,0x20,0x53,0x4C,0x4F,0x54,0x53,0x0A,0
msg_load_abi: .byte 0x45,0x52,0x52,0x20,0x41,0x42,0x49,0x0A,0
msg_load_timeout: .byte 0x45,0x52,0x52,0x20,0x54,0x49,0x4D,0x45,0x4F,0x55,0x54,0x0A,0
msg_load_abort: .byte 0x45,0x52,0x52,0x20,0x41,0x42,0x4F,0x52,0x54,0x0A,0
msg_io: .byte 0x45,0x52,0x52,0x20,0x49,0x4F,0x0A,0
msg_unterminated_quote: .byte 0x45,0x52,0x52,0x20,0x55,0x4E,0x54,0x45,0x52,0x4D,0x49,0x4E,0x41,0x54,0x45,0x44,0x20,0x51,0x55,0x4F,0x54,0x45,0x0A,0
msg_shell_syntax: .byte 0x45,0x52,0x52,0x20,0x53,0x59,0x4E,0x54,0x41,0x58,0x0A,0
msg_too_many_args: .byte 0x45,0x52,0x52,0x20,0x54,0x4F,0x4F,0x20,0x4D,0x41,0x4E,0x59,0x20,0x41,0x52,0x47,0x53,0x0A,0
msg_dmem_module: .byte 0x4D,0x4F,0x44,0x55,0x4C,0x45,0x20,0x00
msg_dmem_arena: .byte 0x41,0x52,0x45,0x4E,0x41,0x20,0x00
msg_dmem_limit: .byte 0x4C,0x49,0x4D,0x49,0x54,0x20,0x00
msg_dmem_marks: .byte 0x4D,0x41,0x52,0x4B,0x53,0x20,0x00
msg_dmem_alloc_ok: .byte 0x41,0x4C,0x4C,0x4F,0x43,0x20,0x00
msg_dmem_mark_ok: .byte 0x4D,0x41,0x52,0x4B,0x20,0x00
msg_dmem_release_ok: .byte 0x52,0x45,0x4C,0x45,0x41,0x53,0x45,0x20,0x00
msg_dmem_reset_ok: .byte 0x52,0x45,0x53,0x45,0x54,0x0A,0x00
msg_dmem_command: .byte 0x45,0x52,0x52,0x20,0x44,0x4D,0x45,0x4D,0x20,0x43,0x4F,0x4D,0x4D,0x41,0x4E,0x44,0x0A,0x00
msg_dmem_size: .byte 0x45,0x52,0x52,0x20,0x44,0x4D,0x45,0x4D,0x20,0x53,0x49,0x5A,0x45,0x0A,0x00
msg_dmem_space: .byte 0x45,0x52,0x52,0x20,0x44,0x4D,0x45,0x4D,0x20,0x53,0x50,0x41,0x43,0x45,0x0A,0x00
msg_dmem_marks_full: .byte 0x45,0x52,0x52,0x20,0x44,0x4D,0x45,0x4D,0x20,0x4D,0x41,0x52,0x4B,0x53,0x0A,0x00
msg_dmem_no_mark: .byte 0x45,0x52,0x52,0x20,0x44,0x4D,0x45,0x4D,0x20,0x4E,0x4F,0x20,0x4D,0x41,0x52,0x4B,0x0A,0x00
msg_dmem_corrupt: .byte 0x45,0x52,0x52,0x20,0x44,0x4D,0x45,0x4D,0x20,0x53,0x54,0x41,0x54,0x45,0x0A,0x00
msg_dmem_usage: .byte 0x55,0x53,0x41,0x47,0x45,0x3A,0x20,0x44,0x4D,0x45,0x4D,0x20,0x3C,0x53,0x54,0x41,0x54,0x7C,0x41,0x4C,0x4C,0x4F,0x43,0x7C,0x4D,0x41,0x52,0x4B,0x7C,0x52,0x45,0x4C,0x45,0x41,0x53,0x45,0x7C,0x52,0x45,0x53,0x45,0x54,0x3E,0x20,0x5B,0x62,0x79,0x74,0x65,0x73,0x5D,0x0A,0x00
msg_pool_count: .byte 0x50,0x4F,0x4F,0x4C,0x53,0x20,0x00
msg_pool_limit: .byte 0x4C,0x49,0x4D,0x49,0x54,0x20,0x00
msg_pool_id: .byte 0x50,0x4F,0x4F,0x4C,0x20,0x00
msg_pool_base: .byte 0x20,0x42,0x41,0x53,0x45,0x20,0x00
msg_pool_block: .byte 0x20,0x42,0x4C,0x4F,0x43,0x4B,0x20,0x00
msg_pool_capacity: .byte 0x20,0x43,0x4F,0x55,0x4E,0x54,0x20,0x00
msg_pool_free_count: .byte 0x20,0x46,0x52,0x45,0x45,0x20,0x00
msg_pool_get_ok: .byte 0x47,0x45,0x54,0x20,0x00
msg_pool_free_ok: .byte 0x46,0x52,0x45,0x45,0x20,0x00
msg_pool_destroy_ok: .byte 0x44,0x45,0x53,0x54,0x52,0x4F,0x59,0x20,0x00
msg_pool_command: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x43,0x4F,0x4D,0x4D,0x41,0x4E,0x44,0x0A,0x00
msg_pool_bad_id: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x49,0x44,0x0A,0x00
msg_pool_bad_size: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x53,0x49,0x5A,0x45,0x0A,0x00
msg_pool_bad_count: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x43,0x4F,0x55,0x4E,0x54,0x0A,0x00
msg_pool_slots: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x53,0x4C,0x4F,0x54,0x53,0x0A,0x00
msg_pool_arena: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x41,0x52,0x45,0x4E,0x41,0x0A,0x00
msg_pool_space: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x53,0x50,0x41,0x43,0x45,0x0A,0x00
msg_pool_empty: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x45,0x4D,0x50,0x54,0x59,0x0A,0x00
msg_pool_ptr: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x50,0x54,0x52,0x0A,0x00
msg_pool_double: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x44,0x4F,0x55,0x42,0x4C,0x45,0x20,0x46,0x52,0x45,0x45,0x0A,0x00
msg_pool_state: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x53,0x54,0x41,0x54,0x45,0x0A,0x00
msg_pool_order: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x4F,0x52,0x44,0x45,0x52,0x0A,0x00
msg_pool_busy: .byte 0x45,0x52,0x52,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x42,0x55,0x53,0x59,0x0A,0x00
msg_pool_usage: .byte 0x55,0x53,0x41,0x47,0x45,0x3A,0x20,0x50,0x4F,0x4F,0x4C,0x20,0x3C,0x53,0x54,0x41,0x54,0x7C,0x43,0x52,0x45,0x41,0x54,0x45,0x7C,0x47,0x45,0x54,0x7C,0x46,0x52,0x45,0x45,0x7C,0x44,0x45,0x53,0x54,0x52,0x4F,0x59,0x3E,0x20,0x5B,0x61,0x72,0x67,0x73,0x5D,0x0A,0x00
msg_fault: .byte 0x46,0x41,0x55,0x4C,0x54,0x20,0x49,0x4C,0x4C,0x0A,0

; Mechanically generated CRC32/ISO-HDLC reflected table (poly 0xEDB88320).
crc32_table:
    .word 0x0000,0x0000,0x3096,0x7707,0x612C,0xEE0E,0x51BA,0x9909,0xC419,0x076D,0xF48F,0x706A,0xA535,0xE963,0x95A3,0x9E64
    .word 0x8832,0x0EDB,0xB8A4,0x79DC,0xE91E,0xE0D5,0xD988,0x97D2,0x4C2B,0x09B6,0x7CBD,0x7EB1,0x2D07,0xE7B8,0x1D91,0x90BF
    .word 0x1064,0x1DB7,0x20F2,0x6AB0,0x7148,0xF3B9,0x41DE,0x84BE,0xD47D,0x1ADA,0xE4EB,0x6DDD,0xB551,0xF4D4,0x85C7,0x83D3
    .word 0x9856,0x136C,0xA8C0,0x646B,0xF97A,0xFD62,0xC9EC,0x8A65,0x5C4F,0x1401,0x6CD9,0x6306,0x3D63,0xFA0F,0x0DF5,0x8D08
    .word 0x20C8,0x3B6E,0x105E,0x4C69,0x41E4,0xD560,0x7172,0xA267,0xE4D1,0x3C03,0xD447,0x4B04,0x85FD,0xD20D,0xB56B,0xA50A
    .word 0xA8FA,0x35B5,0x986C,0x42B2,0xC9D6,0xDBBB,0xF940,0xACBC,0x6CE3,0x32D8,0x5C75,0x45DF,0x0DCF,0xDCD6,0x3D59,0xABD1
    .word 0x30AC,0x26D9,0x003A,0x51DE,0x5180,0xC8D7,0x6116,0xBFD0,0xF4B5,0x21B4,0xC423,0x56B3,0x9599,0xCFBA,0xA50F,0xB8BD
    .word 0xB89E,0x2802,0x8808,0x5F05,0xD9B2,0xC60C,0xE924,0xB10B,0x7C87,0x2F6F,0x4C11,0x5868,0x1DAB,0xC161,0x2D3D,0xB666
    .word 0x4190,0x76DC,0x7106,0x01DB,0x20BC,0x98D2,0x102A,0xEFD5,0x8589,0x71B1,0xB51F,0x06B6,0xE4A5,0x9FBF,0xD433,0xE8B8
    .word 0xC9A2,0x7807,0xF934,0x0F00,0xA88E,0x9609,0x9818,0xE10E,0x0DBB,0x7F6A,0x3D2D,0x086D,0x6C97,0x9164,0x5C01,0xE663
    .word 0x51F4,0x6B6B,0x6162,0x1C6C,0x30D8,0x8565,0x004E,0xF262,0x95ED,0x6C06,0xA57B,0x1B01,0xF4C1,0x8208,0xC457,0xF50F
    .word 0xD9C6,0x65B0,0xE950,0x12B7,0xB8EA,0x8BBE,0x887C,0xFCB9,0x1DDF,0x62DD,0x2D49,0x15DA,0x7CF3,0x8CD3,0x4C65,0xFBD4
    .word 0x6158,0x4DB2,0x51CE,0x3AB5,0x0074,0xA3BC,0x30E2,0xD4BB,0xA541,0x4ADF,0x95D7,0x3DD8,0xC46D,0xA4D1,0xF4FB,0xD3D6
    .word 0xE96A,0x4369,0xD9FC,0x346E,0x8846,0xAD67,0xB8D0,0xDA60,0x2D73,0x4404,0x1DE5,0x3303,0x4C5F,0xAA0A,0x7CC9,0xDD0D
    .word 0x713C,0x5005,0x41AA,0x2702,0x1010,0xBE0B,0x2086,0xC90C,0xB525,0x5768,0x85B3,0x206F,0xD409,0xB966,0xE49F,0xCE61
    .word 0xF90E,0x5EDE,0xC998,0x29D9,0x9822,0xB0D0,0xA8B4,0xC7D7,0x3D17,0x59B3,0x0D81,0x2EB4,0x5C3B,0xB7BD,0x6CAD,0xC0BA
    .word 0x8320,0xEDB8,0xB3B6,0x9ABF,0xE20C,0x03B6,0xD29A,0x74B1,0x4739,0xEAD5,0x77AF,0x9DD2,0x2615,0x04DB,0x1683,0x73DC
    .word 0x0B12,0xE363,0x3B84,0x9464,0x6A3E,0x0D6D,0x5AA8,0x7A6A,0xCF0B,0xE40E,0xFF9D,0x9309,0xAE27,0x0A00,0x9EB1,0x7D07
    .word 0x9344,0xF00F,0xA3D2,0x8708,0xF268,0x1E01,0xC2FE,0x6906,0x575D,0xF762,0x67CB,0x8065,0x3671,0x196C,0x06E7,0x6E6B
    .word 0x1B76,0xFED4,0x2BE0,0x89D3,0x7A5A,0x10DA,0x4ACC,0x67DD,0xDF6F,0xF9B9,0xEFF9,0x8EBE,0xBE43,0x17B7,0x8ED5,0x60B0
    .word 0xA3E8,0xD6D6,0x937E,0xA1D1,0xC2C4,0x38D8,0xF252,0x4FDF,0x67F1,0xD1BB,0x5767,0xA6BC,0x06DD,0x3FB5,0x364B,0x48B2
    .word 0x2BDA,0xD80D,0x1B4C,0xAF0A,0x4AF6,0x3603,0x7A60,0x4104,0xEFC3,0xDF60,0xDF55,0xA867,0x8EEF,0x316E,0xBE79,0x4669
    .word 0xB38C,0xCB61,0x831A,0xBC66,0xD2A0,0x256F,0xE236,0x5268,0x7795,0xCC0C,0x4703,0xBB0B,0x16B9,0x2202,0x262F,0x5505
    .word 0x3BBE,0xC5BA,0x0B28,0xB2BD,0x5A92,0x2BB4,0x6A04,0x5CB3,0xFFA7,0xC2D7,0xCF31,0xB5D0,0x9E8B,0x2CD9,0xAE1D,0x5BDE
    .word 0xC2B0,0x9B64,0xF226,0xEC63,0xA39C,0x756A,0x930A,0x026D,0x06A9,0x9C09,0x363F,0xEB0E,0x6785,0x7207,0x5713,0x0500
    .word 0x4A82,0x95BF,0x7A14,0xE2B8,0x2BAE,0x7BB1,0x1B38,0x0CB6,0x8E9B,0x92D2,0xBE0D,0xE5D5,0xEFB7,0x7CDC,0xDF21,0x0BDB
    .word 0xD2D4,0x86D3,0xE242,0xF1D4,0xB3F8,0x68DD,0x836E,0x1FDA,0x16CD,0x81BE,0x265B,0xF6B9,0x77E1,0x6FB0,0x4777,0x18B7
    .word 0x5AE6,0x8808,0x6A70,0xFF0F,0x3BCA,0x6606,0x0B5C,0x1101,0x9EFF,0x8F65,0xAE69,0xF862,0xFFD3,0x616B,0xCF45,0x166C
    .word 0xE278,0xA00A,0xD2EE,0xD70D,0x8354,0x4E04,0xB3C2,0x3903,0x2661,0xA767,0x16F7,0xD060,0x474D,0x4969,0x77DB,0x3E6E
    .word 0x6A4A,0xAED1,0x5ADC,0xD9D6,0x0B66,0x40DF,0x3BF0,0x37D8,0xAE53,0xA9BC,0x9EC5,0xDEBB,0xCF7F,0x47B2,0xFFE9,0x30B5
    .word 0xF21C,0xBDBD,0xC28A,0xCABA,0x9330,0x53B3,0xA3A6,0x24B4,0x3605,0xBAD0,0x0693,0xCDD7,0x5729,0x54DE,0x67BF,0x23D9
    .word 0x7A2E,0xB366,0x4AB8,0xC461,0x1B02,0x5D68,0x2B94,0x2A6F,0xBE37,0xB40B,0x8EA1,0xC30C,0xDF1B,0x5A05,0xEF8D,0x2D02

; Tables used by format-parameterized PRINT16.
oct_place_table: .word 32768,4096,512,64,8,1,0
dec_place_table: .word 10000,1000,100,10,1,0

; Runtime workspace inside the loaded image.
current_argc: .word 0
second_token_quoted: .word 0
console_backend_link: .word 0
link_session_closed: .word 0
link_tx_payload_ptr: .dword 0
link_tx_remaining: .word 0
shell_enter_release: .word 0
shell_reading: .word 0
link_rx_endpoint: .word 0
link_rx_opcode: .word 0
link_rx_len: .word 0
link_rx_pos: .word 0
link_term_cols: .word 0
link_term_rows: .word 0
link_cursor_col: .word 0
link_tab_spaces: .word 0
link_out_count: .word 0
link_out_expected: .word 0
link_out_byte: .word 0
link_out_buf: .byte 0,0,0,0
link_batch_enabled: .word 0
link_batch_count: .word 0
link_emit_payload_ptr: .dword 0
link_emit_payload_len: .word 0
link_batch_buf: .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
link_tx_small: .byte 0,0,0,0,0,0,0,0
; DATA/Shell LOAD binding state (one active incoming object while LOAD waits).
link_data_active: .word 0
link_data_transfer_id: .word 0
link_data_incoming_id: .word 0
link_data_next: .dword 0
link_data_resume_sent: .word 0
link_data_crc_lo: .word 0
link_data_crc_hi: .word 0
link_crc_actual_lo: .word 0
link_crc_actual_hi: .word 0
link_crc_index: .word 0
link_crc_shift_lo: .word 0
link_crc_shift_hi: .word 0
link_status_id: .word 0
link_status_code: .word 0
link_status_next: .dword 0
link_chunk_len: .word 0
link_chunk_end: .dword 0
link_replacement_utf8: .byte 0xEF,0xBF,0xBD,0
; UTF-8-aware READLINE scratch. Cursor/length remain byte offsets, edits are scalar-atomic.
readline_range_pos: .word 0
readline_range_end: .word 0
readline_range_count: .word 0
readline_scalar_buf: .byte 0,0,0,0,0,0
readline_scalar_first: .word 0
readline_scalar_expected: .word 0
readline_scalar_count: .word 0
readline_scalar_len: .word 0
readline_pending_valid: .word 0
readline_pending_event: .word 0
readline_new_length: .word 0
readline_move_src: .word 0
readline_move_dst: .word 0
readline_old_cursor: .word 0
readline_delete_len: .word 0
; 255 payload bytes + 2 SUM16 bytes + 1 guard for the capture word store.
link_rx_payload:
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

console_skip_lf: .word 0
console_pending_valid: .word 0
console_pending_byte: .word 0
console_csi_first: .word 0
break_resume_cookie: .word 0
platform_module_base: .dword LEGACY_MODULE_BASE
platform_module_limit: .dword LEGACY_MODULE_LIMIT
platform_stack_top: .dword LEGACY_STACK_TOP
module_stack_enabled: .word 0
module_stack_top: .dword 0
module_saved_shell_sp: .dword 0
module_return_sp: .dword 0
module_stack_fault: .word 0
platform_module_found: .word 0
platform_stack_found: .word 0
module_next_addr: .dword LEGACY_MODULE_BASE
arena_limit_addr: .dword LEGACY_MODULE_LIMIT
arena_next_addr: .dword LEGACY_MODULE_LIMIT
arena_mark_count: .word 0
dmem_argc: .word 0
dmem_argv: .dword 0
arena_mark_table:
    .dword 0,0,0,0,0,0,0,0
    .dword 0,0,0,0,0,0,0,0
pool_count: .word 0
pool_argc: .word 0
pool_argv: .dword 0
pool_tmp_size: .word 0
pool_tmp_count: .word 0
pool_tmp_loop: .word 0
pool_tmp_id: .word 0
pool_tmp_capacity: .word 0
pool_tmp_index: .word 0
pool_tmp_base: .dword 0
pool_tmp_old_limit: .dword 0
pool_tmp_ptr: .dword 0
pool_cmd_size: .word 0
pool_cmd_id: .word 0
pool_cmd_ptr: .dword 0
pool_table:
    ; 8 records, 16 bytes each: base(U32), previous_limit(U32), block, count, free, reserved.
    .word 0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0
pool_state_table:
    ; 8 pools * 64 blocks, one OS-owned allocation-state word per block.
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
dispatch_module_base: .dword 0
dispatch_module_features: .word 0
help_module_base: .dword 0
; registry capacity and pointer roots; all private to OS.
module_table_ptr: .dword 0
dynamic_table_ptr: .dword 0
hole_table_ptr: .dword 0
registry_capacity: .word 16
registry_base: .dword 0
registry_end: .dword 0
registry_new_cap: .word 0
registry_new_base: .dword 0
registry_new_end: .dword 0
registry_new_dyn: .dword 0
registry_new_hole: .dword 0
registry_payload_end: .dword 0
registry_required_modules: .word 0
registry_required_commands: .word 0
dynamic_count: .word 0
module_count: .word 0
validation_bad_name_off: .word 0
validation_bad_name_ptr: .dword 0
load_namespace_ptr: .dword 0
load_descriptor_ptr: .dword 0
load_module_format: .word 0
load_feature_word: .word 0
load_command_count: .word 0
register_src_ptr: .dword 0
register_dst_ptr: .dword 0
register_count: .word 0
cpm6_desc_current: .dword 0
cpm6_desc_previous: .dword 0
cpm6_index: .word 0
cpm6_name_ptr: .dword 0
cpm6_scan_ptr: .dword 0
cpm6_scan_end: .dword 0
cpm6_scan_mode: .word 0
cpm6_scan_len: .word 0
load_size: .dword 0
load_expected: .word 0
load_sum: .word 0
load_remaining: .word 0
load_base_addr: .dword 0
; Shared single-task workspace for PARSE32 / PRINT32.
p16_signed_mode: .word 0
p32_value: .word 0,0
p32_tmp: .word 0,0
p32_quot: .word 0,0
p32_base: .word 0
p32_rem: .word 0
p32_bit: .word 0
p32_loop_count: .word 0
p32_digit_count: .word 0
p32_target_count: .word 0
p32_digits:
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
; Arbitrary unload + 16-interval module-hole directory, OS-owned (not in payload).
unload_query: .dword 0
unload_name: .dword 0
unload_record: .dword 0
unload_first: .word 0
unload_ncommands: .word 0
unload_dyn_remaining: .word 0
unload_dyn_src: .dword 0
unload_dyn_dst: .dword 0
unload_mod_src: .dword 0
unload_mod_dst: .dword 0
free_start: .dword 0
free_end: .dword 0
hole_count: .word 0
hole_scan_ptr: .dword 0
hole_scan_left: .word 0
hole_candidate: .dword 0
hole_selected: .dword 0
hole_commit_end: .dword 0
hole_table:
    .dword 0,0, 0,0, 0,0, 0,0
    .dword 0,0, 0,0, 0,0, 0,0
    .dword 0,0, 0,0, 0,0, 0,0
    .dword 0,0, 0,0, 0,0, 0,0
; APP2 transaction state: all owned by OS. No text command snapshots.
app2_stage: .word 0
app2_active: .word 0
app2_resume_desc: .dword 0
app2_resume_base: .dword 0
app2_resume_features: .word 0
app2_target_desc: .dword 0
app2_target_base: .dword 0
app2_target_features: .word 0
app2_resource_id: .dword 0
app2_scan_module: .dword 0
app2_scan_desc: .dword 0
app2_scan_count: .word 0
 ; APP2 STABLE word-packed string storage: two prefix bytes, eight hex
 ; digits and a terminal zero WORD (12 allocated bytes total).
 ; Align to a word boundary; the .org expression adds 0 or 1 byte.
app2_before_token_align:
    .org ((app2_before_token_align + 1) // 2) * 2
app2_id_text: .byte 0x30,0x78,0,0,0,0,0,0,0,0,0,0
module_table:
    ; 16 records + sentinel: ns_ptr U32, first index U16, count U16, base U32, features U16.
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
    .dword 0
    .word 0,0
    .dword 0
    .word 0
dynamic_table:
    ; 32 descriptors + sentinel: 3 U32 pointers and 2 arity words.
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
    .dword 0,0
    .word 0,0
    .dword 0
argv_table:
    .dword 0,0,0,0,0,0,0,0
line_buffer:
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0 
token_buffer:
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .word 0
    .byte 0  ; minimal spare boundary guard; 4-byte modulo alignment unchanged

; ---------------------------------------------------------------------------
; Explicit ownership boundaries (RETURN RC1). A CLOSE_ACK is the barrier between
; framed shell traffic and module-owned STREAM. The transport context remains
; pinned: only shell_loop may request its release, after the final RAW prompt.
; A missing ACK/truncated frame keeps LINK ownership; BREAK is the recovery.
; ---------------------------------------------------------------------------
console_session_reset:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,nt_reset
    MOV A2,[A3]
    ADD A3,#4
    MOV R0,#0
    LEA A0,event_pending
    MOV [A0],R0
    LEA A0,event_interest_mask
    MOV [A0],R0
    LEA A0,endpoint_input_pending
    MOV [A0],R0
    LEA A0,shell_enter_release
    MOV [A0],R0
    LEA A0,shell_reading
    MOV [A0],R0
    ; Clobbers A0/R0. Does not read transport RX or change persistent services.
    LEA A0,console_backend_link
    MOV [A0],R0
    LEA A0,link_session_closed
    MOV [A0],R0
    LEA A0,link_rx_endpoint
    MOV [A0],R0
    MOV [A0+2],R0
    MOV [A0+4],R0
    MOV [A0+6],R0
    LEA A0,link_out_count
    MOV [A0],R0
    MOV [A0+2],R0
    LEA A0,link_batch_enabled
    MOV [A0],R0
    MOV [A0+2],R0
    LEA A0,console_skip_lf
    MOV [A0],R0
    LEA A0,console_pending_valid
    MOV [A0],R0
    LEA A0,console_csi_first
    MOV [A0],R0
    LEA A0,readline_pending_valid
    MOV [A0],R0
    LEA A0,readline_scalar_count
    MOV [A0],R0
    LEA A0,readline_scalar_expected
    MOV [A0],R0
    JMP link_data_reset

os_session_resume:
    MOV R0,#0
    LEA A0,app2_active
    MOV [A0],R0
    MOV R0,#0
    LEA A0,app2_stage
    MOV [A0],R0
    ; Nonlocal return from a closed LINK command/module/LOAD.
    LEA A0,platform_stack_top
    MOV A3,[A0]
    CALL A2,console_session_reset
    LEA A0,current_argc
    MOV [A0],R0
    LEA A0,line_buffer
    MOV [A0],R0
    JMP shell_loop

os_link_io_resume:
    ; Integrity loss is recovery, not a graceful CLOSE. Drop partial input and
    ; never resume the interrupted module in a different console backend.
    LEA A0,platform_stack_top
    MOV A3,[A0]
    CALL A2,console_session_reset
    CALL A2,drain_rx_idle
    LEA A0,msg_link_io
    CALL A2,puts
    JMP os_session_resume

link_leave_for_raw:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,link_leave_done
    CALL A2,link_flush_output
    LEA A0,link_tx_small
    MOV R0,#LINK_EP_SYSTEM
    MOV R1,#LINK_SYS_CLOSE
    MOV R2,#0
    CALL A2,link_send_frame
link_leave_wait_ack:
    CALL A2,link_receive_frame
    JZ R2,link_leave_frame
    JMP os_link_io_resume
link_leave_frame:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    JZ R0,link_leave_system
    JMP link_leave_wait_ack
link_leave_system:
    LEA A0,link_rx_len
    MOV R0,[A0]
    JZ R0,link_leave_empty
    JMP link_leave_wait_ack
link_leave_empty:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    MOV R1,R0
    ADD R1,#-LINK_SYS_CLOSE_ACK
    JZ R1,link_leave_closed
    ADD R0,#-LINK_SYS_CLOSE
    JZ R0,link_leave_crossed_close
    JMP link_leave_wait_ack
link_leave_crossed_close:
    ; Simultaneous CLOSE: acknowledge peer, still await our own ACK.
    CALL A2,link_send_close_ack
    JMP link_leave_wait_ack
link_leave_closed:
    CALL A2,console_session_reset
link_leave_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

link_resume_shell:
    ; The module must have finished its own opaque STREAM protocol before RET.
    ; No guessed CLOSE and no transport release occurs between module and shell.
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,console_session_reset
    ; Leading CRLF delimits the boundary even after arbitrary non-line RAW bytes.
    LEA A0,msg_link_resume
    CALL A2,puts
    LEA A0,console_backend_link
    MOV R0,#1
    MOV [A0],R0
    CALL A2,link_terminal_negotiate
    ; Append the prompt on a fresh line at the current TERMINAL cursor. Do not
    ; home, clear, replay the banner, or change any VECTOR/RASTER state.
    CALL A2,print_crlf
    MOV A2,[A3]
    ADD A3,#4
    RET A2

cmd_termclear:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,termclear_unavailable
    CALL A2,link_flush_output
    MOV R1,#TERM_CLEAR_SCREEN
    CALL A2,link_send_term0
    LEA A0,link_tx_small
    MOV R0,#0
    MOV [A0],R0
    MOV [A0+2],R0
    MOV R0,#LINK_EP_TERMINAL
    MOV R1,#TERM_SET_CURSOR
    MOV R2,#4
    CALL A2,link_send_frame
    LEA A0,link_cursor_col
    MOV R0,#0
    MOV [A0],R0
    JMP termclear_done
termclear_unavailable:
    LEA A0,msg_termclear_unavailable
    CALL A2,puts
termclear_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

name_raw: .byte 0x52,0x41,0x57,0
name_termclear: .byte 0x54,0x45,0x52,0x4D,0x43,0x4C,0x45,0x41,0x52,0
msg_termclear_unavailable: .byte 0x45,0x52,0x52,0x20,0x54,0x45,0x52,0x4D,0x43,0x4C,0x45,0x41,0x52,0x20,0x52,0x45,0x51,0x55,0x49,0x52,0x45,0x53,0x20,0x4C,0x49,0x4E,0x4B,0x54,0x45,0x52,0x4D,0x0A,0
msg_link_suspend: .byte 0x4F,0x4B,0x20,0x4C,0x49,0x4E,0x4B,0x20,0x53,0x55,0x53,0x50,0x45,0x4E,0x44,0x20,0x31,0x0A,0x00
msg_link_resume: .byte 0x0A,0x4F,0x4B,0x20,0x4C,0x49,0x4E,0x4B,0x20,0x52,0x45,0x53,0x55,0x4D,0x45,0x20,0x31,0x0A,0x00
; Base ABI 0.8: session-owned endpoint payload services.
; R0=endpoint (3 or 5..255), R1=opcode (0..255), R2=length/capacity (0..255), A0=buffer.
; R2 status: 0 OK, 1 argument, 2 receive buffer too small, 3 console input pending,
; 4 LINK unavailable. RECEIVE returns R0=payload length (required length for status 2).
; A0/A1/R0..R3 clobbered; A2/A3 preserved. SYSTEM/INPUT/TEXT/DATA are OS-owned.
endpoint_check:
    MOV R3,R0
    ADD R3,#-8
    JZ R3,endpoint_check_local
    LEA A1,console_backend_link
    MOV R3,[A1]
    JZ R3,endpoint_check_raw
endpoint_check_local:
    MOV R3,R0
    MOV A1,#3
    ADD A3,#-2
    MOV [A3],R2
    MOV R2,#3
    LT R3,R2
    MOV R2,[A3]
    ADD A3,#2
    JZ R3,endpoint_check_ep
    JMP endpoint_check_bad
endpoint_check_ep:
    MOV R3,R0
    ADD R3,#-4
    JZ R3,endpoint_check_bad
    MOV R3,R0
    ADD A3,#-2
    MOV [A3],R2
    MOV R2,#256
    LT R3,R2
    MOV R2,[A3]
    ADD A3,#2
    JZ R3,endpoint_check_bad
    MOV R3,R1
    ADD A3,#-2
    MOV [A3],R2
    MOV R2,#256
    LT R3,R2
    MOV R2,[A3]
    ADD A3,#2
    JZ R3,endpoint_check_bad
    MOV R3,R2
    ADD A3,#-2
    MOV [A3],R2
    MOV R2,#256
    LT R3,R2
    MOV R2,[A3]
    ADD A3,#2
    JZ R3,endpoint_check_bad
    MOV R3,#0
    RET A2
endpoint_check_bad:
    MOV R3,#1
    RET A2
endpoint_check_raw:
    MOV R3,#4
    RET A2

endpoint_send:
    ADD A3,#-14
    MOV [A3],A2
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV [A3+8],R0
    MOV [A3+10],R1
    MOV [A3+12],R2
    CALL A2,endpoint_check
    MOV R2,R3
    JZ R2,endpoint_send_valid
    JMP endpoint_done
endpoint_send_valid:
    MOV R0,[A3+8]
    ADD R0,#-8
    JZ R0,nt_send
    CALL A2,link_flush_output
    MOV R0,[A3+8]
    ADD R0,#-3
    JZ R0,endpoint_send_terminal
    JMP endpoint_send_wire
endpoint_send_terminal:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R1,[A3+10]
    MOV R2,[A3+12]
    CALL A2,endpoint_terminal_note
    JZ R2,endpoint_send_wire
    JMP endpoint_done
endpoint_send_wire:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A3+8]
    MOV R1,[A3+10]
    MOV R2,[A3+12]
    CALL A2,link_send_frame
    MOV R2,#0
endpoint_done:
    MOV A2,[A3]
    ADD A3,#14
    RET A2

endpoint_receive:
    ADD A3,#-14
    MOV [A3],A2
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV [A3+8],R0
    MOV [A3+10],R1
    MOV [A3+12],R2
    CALL A2,endpoint_check
    MOV R2,R3
    JZ R2,endpoint_receive_valid
    MOV R0,#0
    JMP endpoint_done
endpoint_receive_valid:
    MOV R0,[A3+8]
    ADD R0,#-8
    JZ R0,nt_receive
    LEA A0,nt_pending
    MOV R0,[A0]
    JZ R0,endpoint_receive_no_native
    MOV R0,#0
    MOV R2,#5
    JMP endpoint_done
endpoint_receive_no_native:
    LEA A0,event_pending
    MOV R0,[A0]
    JZ R0,endpoint_receive_unheld
    MOV R0,#0
    MOV R2,#5
    JMP endpoint_done
endpoint_receive_unheld:
    CALL A2,link_flush_output
    ; Never overwrite unconsumed keyboard input. The caller may consume it
    ; through CONSOLE or RET and let the shell process it, then retry later.
    LEA A0,endpoint_input_pending
    MOV R0,[A0]
    JZ R0,endpoint_receive_text_check
    JMP endpoint_receive_input
endpoint_receive_text_check:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,endpoint_receive_text_count
    JMP endpoint_receive_next
endpoint_receive_text_count:
    LEA A0,link_rx_pos
    MOV R0,[A0]
    LEA A0,link_rx_len
    MOV R1,[A0]
    LT R0,R1
    JZ R0,endpoint_receive_next
    JMP endpoint_receive_input
endpoint_receive_next:
    CALL A2,link_receive_frame
    JZ R2,endpoint_receive_dispatch
    JMP os_link_io_resume
endpoint_receive_dispatch:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    JZ R0,endpoint_receive_system
    MOV R1,R0
    MOV R2,#3
    LT R1,R2
    JZ R1,endpoint_receive_match
    LEA A0,endpoint_input_pending
    MOV R0,#1
    MOV [A0],R0
endpoint_receive_input:
    MOV R0,#0
    MOV R2,#3
    JMP endpoint_done
endpoint_receive_system:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R0,#-1
    JZ R0,endpoint_receive_close
    JMP endpoint_receive_next
endpoint_receive_close:
    LEA A0,link_rx_len
    MOV R0,[A0]
    JZ R0,link_key_close_valid
    JMP endpoint_receive_next
endpoint_receive_match:
    MOV R1,[A3+8]
    SUB R0,R1
    JZ R0,endpoint_receive_opcode
    JMP endpoint_receive_next
endpoint_receive_opcode:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    MOV R1,[A3+10]
    SUB R0,R1
    JZ R0,endpoint_receive_size
    JMP endpoint_receive_next
endpoint_receive_size:
    LEA A0,link_rx_len
    MOV R0,[A0]
    MOV R1,[A3+12]
    LT R1,R0
    JZ R1,endpoint_receive_copy
    MOV R2,#2
    JMP endpoint_done
endpoint_receive_copy:
    MOV [A3+12],R0
    MOV R3,R0
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    LEA A1,link_rx_payload
    CALL A2,endpoint_copy_bytes
endpoint_receive_ok:
    MOV R0,[A3+12]
    MOV R2,#0
    JMP endpoint_done
endpoint_copy_bytes:
    JZ R3,endpoint_copy_done
    MOV R0,[A1]
    MOV R2,#255
    NAND R0,R2
    NAND R0,R0
    MOV R1,[A0]
    MOV R2,#0xFF00
    NAND R1,R2
    NAND R1,R1
    ADD R1,R0
    MOV [A0],R1
    ADD A0,#1
    ADD A1,#1
    ADD R3,#-1
    JMP endpoint_copy_bytes
endpoint_copy_done:
    RET A2

; Keep CONSOLE TAB/editing in sync with direct TERMINAL output.
; Validate UTF-8/control bytes atomically before sending. Only operations that
; change the horizontal cursor need tracking; unknown opcodes remain peer-owned.
endpoint_terminal_note:
    ADD A3,#-14
    MOV [A3],A2
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV [A3+8],R1
    MOV [A3+10],R2
    LEA A1,link_cursor_col
    MOV R0,[A1]
    MOV [A3+12],R0
    MOV R0,R1
    ADD R0,#-1
    JZ R0,endpoint_terminal_utf8
    MOV R0,R1
    ADD R0,#-14
    JZ R0,endpoint_terminal_native
    MOV R0,R1
    ADD R0,#-2
    JZ R0,endpoint_terminal_set
    MOV R0,R1
    ADD R0,#-5
    JZ R0,endpoint_terminal_move
    MOV R0,R1
    ADD R0,#-6
    JZ R0,endpoint_terminal_move
    JMP endpoint_terminal_ok
endpoint_terminal_set:
    ADD R2,#-4
    JZ R2,endpoint_terminal_set_valid
    JMP endpoint_terminal_bad
endpoint_terminal_set_valid:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A0+2]
    JMP endpoint_terminal_clamp
endpoint_terminal_move:
    ADD R2,#-2
    JZ R2,endpoint_terminal_move_valid
    JMP endpoint_terminal_bad
endpoint_terminal_move_valid:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R2,[A0]
    MOV R0,[A3+12]
    ADD R1,#-5
    JZ R1,endpoint_terminal_left
    LEA A0,link_term_cols
    MOV R1,[A0]
    SUB R1,R0
    LT R1,R2
    JZ R1,endpoint_terminal_right
    MOV R0,#65535
    JMP endpoint_terminal_clamp
endpoint_terminal_right:
    ADD R0,R2
    JMP endpoint_terminal_clamp
endpoint_terminal_left:
    MOV R1,R0
    LT R1,R2
    JZ R1,endpoint_terminal_sub
    MOV R0,#0
    JMP endpoint_terminal_store
endpoint_terminal_sub:
    SUB R0,R2
    JMP endpoint_terminal_store
endpoint_terminal_clamp:
    LEA A0,link_term_cols
    MOV R1,[A0]
    MOV R2,R0
    LT R2,R1
    JZ R2,endpoint_terminal_max
    JMP endpoint_terminal_store
endpoint_terminal_max:
    MOV R0,R1
    ADD R0,#-1
endpoint_terminal_store:
    LEA A0,link_cursor_col
    MOV [A0],R0
    JMP endpoint_terminal_ok
endpoint_terminal_utf8:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R0,[A3+10]
    CALL A2,link_utf8_buffer_valid
    JZ R0,endpoint_terminal_bad
endpoint_terminal_native:
    MOV A1,A3
    ADD A1,#4
    MOV A0,[A1]
    MOV R3,[A3+10]
    MOV R0,[A3+12]
endpoint_terminal_loop:
    JZ R3,endpoint_terminal_store
    MOV R1,[A3+8]
    ADD R1,#-14
    JZ R1,endpoint_terminal_advance
    MOV R1,[A0]
    MOV R2,#255
    NAND R1,R2
    NAND R1,R1
    MOV R2,R1
    ADD R2,#-10
    JZ R2,endpoint_terminal_lf
    MOV R2,R1
    MOV R1,#32
    LT R2,R1
    MOV R1,[A0]
    MOV A1,#255
    ADD A3,#-2
    MOV [A3],R3
    MOV R3,#255
    NAND R1,R3
    NAND R1,R1
    MOV R3,[A3]
    ADD A3,#2
    JZ R2,endpoint_terminal_del
    JMP endpoint_terminal_bad
endpoint_terminal_del:
    MOV R2,R1
    ADD R2,#-127
    JZ R2,endpoint_terminal_bad
    MOV R2,R1
    ADD R2,#-194
    JZ R2,endpoint_terminal_c1
    JMP endpoint_terminal_cont
endpoint_terminal_c1:
    MOV R2,[A0+1]
    MOV R1,#255
    NAND R2,R1
    NAND R2,R2
    MOV R1,#160
    LT R2,R1
    JZ R2,endpoint_terminal_advance
    JMP endpoint_terminal_bad
endpoint_terminal_cont:
    MOV R2,R1
    MOV R1,#128
    LT R2,R1
    JZ R2,endpoint_terminal_lead
    JMP endpoint_terminal_advance
endpoint_terminal_lead:
    MOV R1,[A0]
    MOV R2,#255
    NAND R1,R2
    NAND R1,R1
    MOV R2,#192
    LT R1,R2
    JZ R1,endpoint_terminal_advance
    JMP endpoint_terminal_next
endpoint_terminal_lf:
    MOV R0,#0
    JMP endpoint_terminal_next
endpoint_terminal_advance:
    ADD R0,#1
    LEA A1,link_term_cols
    MOV R1,[A1]
    MOV R2,R0
    LT R2,R1
    JZ R2,endpoint_terminal_lf
endpoint_terminal_next:
    ADD A0,#1
    ADD R3,#-1
    JMP endpoint_terminal_loop
endpoint_terminal_bad:
    MOV R2,#1
    JMP endpoint_done
endpoint_terminal_ok:
    MOV R2,#0
    JMP endpoint_done

endpoint_input_pending: .word 0
link_utf8_buffer: .dword 0
msg_endpoint_link: .byte 69,82,82,32,69,78,68,80,79,73,78,84,32,82,69,81,85,73,82,69,83,32,76,73,78,75,84,69,82,77,10,0
msg_endpoint_conflict: .byte 69,82,82,32,83,84,82,69,65,77,47,69,78,68,80,79,73,78,84,32,67,79,78,70,76,73,67,84,10,0

; ABI 0.9 ordered events. Same 14-byte saved frame as ENDPOINT.
event_send:
    ; Extend payload TX to DATA; SYSTEM, INPUT and TEXT remain OS-owned.
    MOV R3,R0
    ADD R3,#-4
    JZ R3,event_send_data
    JMP endpoint_send
event_send_data:
    MOV R0,#5
    ; Validate through the existing gateway, restoring endpoint 4 on stack.
    ADD A3,#-14
    MOV [A3],A2
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV [A3+10],R1
    MOV [A3+12],R2
    CALL A2,endpoint_check
    MOV R2,R3
    MOV R0,#4
    MOV [A3+8],R0
    JZ R2,endpoint_send_valid
    JMP endpoint_done

event_next:
    ADD A3,#-14
    MOV [A3],A2
    MOV A1,A3
    ADD A1,#4
    MOV [A1],A0
    MOV [A3+12],R2
    LEA A0,console_backend_link
    MOV R0,[A0]
    MOV R2,#4
    JZ R0,nt_raw_validate
nt_event_validate:
    MOV R0,[A3+12]
    MOV R1,#256
    LT R0,R1
    MOV R2,#1
    JZ R0,event_bad
    CALL A2,link_flush_output
    LEA A0,nt_pending
    MOV R0,[A0]
    JZ R0,nt_event_check_remote
    JMP nt_deliver
nt_event_check_remote:
    LEA A0,event_pending
    MOV R0,[A0]
    JZ R0,event_check_input
    JMP event_size
event_check_input:
    LEA A0,endpoint_input_pending
    MOV R0,[A0]
    JZ R0,event_check_text
    JMP event_hold
event_check_text:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,event_text_remaining
    JMP event_read
event_text_remaining:
    LEA A0,link_rx_pos
    MOV R0,[A0]
    LEA A0,link_rx_len
    MOV R1,[A0]
    LT R0,R1
    JZ R0,event_read
    JMP event_hold
event_read:
    ; Bounded fair arbitration at frame boundaries. Never interrupt a frame.
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,nt_raw_wait
    MOV A0,#UART_BASE
    MOV R0,[A0+2]
    MOV R1,#4
    NAND R1,R0
    NAND R1,R1
    JZ R1,nt_event_no_overrun
    JMP os_link_io_resume
nt_event_no_overrun:
    MOV R1,#1
    NAND R0,R1
    NAND R0,R0
    JZ R0,nt_event_try_local
    LEA A0,nt_wire_turn
    MOV R0,[A0]
    JZ R0,nt_event_wire
nt_event_try_local:
    CALL A2,nt_prepare
    JZ R0,nt_event_wire_check
    LEA A0,nt_wire_turn
    MOV R0,#0
    MOV [A0],R0
    JMP nt_deliver
nt_event_wire_check:
    MOV A0,#UART_BASE
    MOV R0,[A0+2]
    MOV R1,#5
    NAND R0,R1
    NAND R0,R0
    JZ R0,event_read
nt_event_wire:
    LEA A0,nt_wire_turn
    MOV R0,#1
    MOV [A0],R0
    CALL A2,link_receive_frame_cooperative
    JZ R2,event_dispatch
    MOV R0,R2
    ADD R0,#-6
    JZ R0,event_read
    JMP os_link_io_resume
event_dispatch:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    JZ R0,event_system
    ADD R0,#-8
    JZ R0,event_read
    JMP event_hold
event_system:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R0,#-1
    JZ R0,event_close
    ADD R0,#-2
    JZ R0,event_system_error
    JMP event_read
event_system_error:
    LEA A0,link_rx_len
    MOV R0,[A0]
    ADD R0,#-6
    JZ R0,event_hold
    JMP event_read
event_close:
    LEA A0,link_rx_len
    MOV R0,[A0]
    JZ R0,link_key_close_valid
    JMP event_read
event_hold:
    LEA A0,event_pending
    MOV R0,#1
    MOV [A0],R0
event_size:
    LEA A0,link_rx_len
    MOV R3,[A0]
    LEA A0,link_rx_pos
    MOV R0,[A0]
    SUB R3,R0
    MOV R1,[A3+12]
    LT R1,R3
    MOV R2,#2
    JZ R1,event_copy
    JMP event_result
event_copy:
    MOV [A3+12],R3
    LEA A1,link_rx_payload
    ADD A1,R0
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    CALL A2,endpoint_copy_bytes
    MOV R0,#0
    LEA A0,event_pending
    MOV [A0],R0
    LEA A0,endpoint_input_pending
    MOV [A0],R0
    LEA A0,link_rx_len
    MOV R0,[A0]
    LEA A0,link_rx_pos
    MOV [A0],R0
    MOV R3,[A3+12]
    MOV R2,#0
event_result:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    LEA A0,link_rx_opcode
    MOV R1,[A0]
    JMP endpoint_done
event_bad:
    MOV R0,#0
    MOV R1,#0
    MOV R3,#0
    JMP endpoint_done

; R0 interest mask: bit0 POINTER, bit1 GAMEPAD. No subscription to keyboard
; is required. The OS sends SYSTEM/0x10 mask U16LE, clears it on module RET.
event_interest:
    LEA A1,console_backend_link
    MOV R1,[A1]
    MOV R2,#4
    JZ R1,event_interest_done
    MOV R1,#4
    LT R1,R0
    MOV R2,#1
    JZ R1,event_interest_bound
    RET A2
event_interest_bound:
    MOV R1,R0
    ADD R1,#-4
    JZ R1,event_interest_done
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,event_interest_mask
    MOV [A0],R0
    CALL A2,link_flush_output
    LEA A0,event_interest_mask
    MOV R0,#0
    MOV R1,#16
    MOV R2,#2
    CALL A2,link_send_frame
    MOV A2,[A3]
    ADD A3,#4
    MOV R2,#0
event_interest_done:
    RET A2

event_release:
    ADD A3,#-4
    MOV [A3],A2
    CALL A2,nt_reset
    MOV A2,[A3]
    ADD A3,#4
    LEA A0,event_pending
    MOV R1,[A0]
    MOV R0,#0
    MOV [A0],R0
    JZ R1,event_release_interest
    LEA A0,link_rx_endpoint
    MOV R1,[A0]
    ADD R1,#-1
    JZ R1,event_release_key
    JMP event_release_interest
event_release_key:
    LEA A0,endpoint_input_pending
    MOV R1,#1
    MOV [A0],R1
event_release_interest:
    LEA A0,event_interest_mask
    MOV R1,[A0]
    JZ R1,event_interest_done
    JMP event_interest

event_pending: .word 0
event_interest_mask: .word 0

; Native TIMER v0.1 RC1. Single CPU, cooperative, non-reentrant.
; COUNT is 32-bit microseconds. Signed modular deadline comparisons require
; service at least once per 2^31 us (35m47s) while armed. No IRQ is enabled.
; 8 slots, 16 FIFO command replies, one retained delivery; bounded memory.
; FIRED is derived on demand and periodic overruns are coalesced in 32 steps.
; No native payload is sent over LINK. Existing TIMER 0.1 binaries are usable.
nt_reset:
    LEA A0,nt_state_begin
    MOV R0,#0
    MOV R1,#(nt_state_end-nt_state_begin)//2
nt_reset_loop:
    MOV [A0],R0
    ADD A0,#2
    ADD R1,#-1
    JZ R1,nt_reset_done
    JMP nt_reset_loop
nt_reset_done:
    RET A2

; Read coherent high/low/high. MMIO CPU loads are 16-bit bus transactions.
nt_now:
    MOV A0,#TIMER_BASE
nt_now_retry:
    MOV R1,[A0+2]
    MOV R0,[A0]
    MOV R2,[A0+2]
    SUB R2,R1
    JZ R2,nt_now_ok
    JMP nt_now_retry
nt_now_ok:
    LEA A0,nt_clock
    MOV [A0],R0
    MOV [A0+2],R1
    RET A2

; R0=valid milliseconds (1..60000) -> nt_value = R0*1000.
nt_ms:
    LEA A0,nt_factor
    MOV [A0],R0
    MOV R0,#0
    MOV [A0+2],R0
    LEA A0,nt_value
    MOV [A0],R0
    MOV [A0+2],R0
    LEA A0,nt_multiplier
    MOV R0,#1000
    MOV [A0],R0
nt_ms_loop:
    LEA A0,nt_multiplier
    MOV R0,[A0]
    MOV R1,#1
    NAND R1,R0
    NAND R1,R1
    JZ R1,nt_ms_shift

LEA A0,nt_value
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A0,nt_factor
    MOV R2,[A0]
    MOV R3,[A0+2]
    ADD R0,R2
    ADD R1,R3
    ; Carry iff sum < original lhs.
    LEA A0,nt_value
    MOV R2,[A0]
    MOV R3,R0
    LT R3,R2
    ADD R1,R3
    LEA A0,nt_value
    MOV [A0],R0
    MOV [A0+2],R1

nt_ms_shift:

LEA A0,nt_factor
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#32768
    MOV R3,R0
    LT R3,R2
    MOV R2,#1
    SUB R2,R3
    ADD R0,R0
    ADD R1,R1
    ADD R1,R2
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_multiplier
    MOV R0,[A0]
    SHR R0
    MOV [A0],R0
    JZ R0,nt_ms_done
    JMP nt_ms_loop
nt_ms_done:
    RET A2

; R0=slot id 0..7 -> A1 slot. Slot words: active,due.lo,due.hi,
; period.lo,period.hi,seq.lo,seq.hi,padding (16 bytes).
nt_slot:
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    LEA A1,nt_slots
    ADD A1,R0
    RET A2

; SEND uses the saved standard 14-byte endpoint frame.
nt_send:
    MOV R1,[A3+10]
    ADD R1,#-5
    JZ R1,nt_send_cancelall
    ; Reserve reply capacity BEFORE mutating anything. ABI status 6=busy.
    LEA A0,nt_q_count
    MOV R0,[A0]
    MOV R1,#16
    LT R0,R1
    JZ R0,nt_send_busy
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    LEA A1,nt_request
    MOV [A1],A0
    LEA A0,nt_out
    MOV R0,#6
    MOV [A0],R0
    MOV R0,#10
    MOV [A0+2],R0
    MOV R0,#255
    MOV [A0+4],R0
    MOV R0,#0
    MOV [A0+6],R0
    MOV [A0+8],R0
    MOV [A0+10],R0
    MOV [A0+12],R0
    MOV [A0+14],R0
    MOV R1,[A3+10]
    ADD R1,#-1
    JZ R1,nt_request_caps
    ADD R1,#-2
    JZ R1,nt_arm
    ADD R1,#-1
    JZ R1,nt_cancel
    MOV R0,#7
    JMP nt_reject
nt_send_cancelall:
    MOV R0,[A3+12]
    JZ R0,nt_cancelall_ok
    ; Invalid CANCELALL must produce BAD_SIZE without clearing valid timers.
    LEA A0,nt_q_count
    MOV R0,[A0]
    MOV R1,#16
    LT R0,R1
    JZ R0,nt_send_busy
    LEA A0,nt_out
    MOV R0,#6
    MOV [A0],R0
    MOV R0,#10
    MOV [A0+2],R0
    MOV R0,#255
    MOV [A0+4],R0
    MOV R0,#0
    MOV [A0+8],R0
    MOV [A0+10],R0
    MOV [A0+12],R0
    MOV [A0+14],R0
    JMP nt_bad_size
nt_cancelall_ok:
    CALL A2,nt_reset
    MOV R2,#0
    JMP endpoint_done
nt_send_busy:
    MOV R2,#6
    JMP endpoint_done
nt_request_caps:
    MOV R0,[A3+12]
    JZ R0,nt_caps_ok
    JMP nt_bad_size
nt_caps_ok:
    LEA A0,nt_out
    MOV R0,#2
    MOV [A0],R0
    MOV R0,#12
    MOV [A0+2],R0
    MOV R0,#0x0200
    MOV [A0+4],R0
    ; Version 0.2, 8 timers. Bit 2 marks native target-clock capability.
    MOV R0,#0x0708
    MOV [A0+6],R0
    MOV R0,#1
    MOV [A0+8],R0
    MOV R0,#20
    MOV [A0+10],R0
    MOV R0,#60000
    MOV [A0+12],R0
    MOV R0,#0
    MOV [A0+14],R0
    JMP nt_enqueue
nt_bad_size:
    MOV R0,#1
    JMP nt_reject
nt_bad_id:
    MOV R0,#2
    JMP nt_reject
nt_bad_mode:
    MOV R0,#3
    JMP nt_reject
nt_bad_delay:
    MOV R0,#4
    JMP nt_reject
nt_bad_period:
    MOV R0,#5
    JMP nt_reject
nt_duplicate:
    MOV R0,#6
nt_reject:
    LEA A0,nt_out
    MOV [A0+6],R0
    JMP nt_enqueue
nt_arm:
    MOV R0,[A3+12]
    JZ R0,nt_bad_size
    LEA A0,nt_request
    MOV A0,[A0]
    MOV R0,[A0]
    MOV R1,#255
    NAND R0,R1
    NAND R0,R0
    LEA A1,nt_out
    MOV [A1+4],R0
    MOV R1,[A3+12]
    ADD R1,#-10
    JZ R1,nt_arm_id
    JMP nt_bad_size
nt_arm_id:
    MOV R1,R0
    MOV R2,#8
    LT R1,R2
    JZ R1,nt_bad_id
    LEA A1,nt_id
    MOV [A1],R0
    ; Mode is byte 1. Word read masked to avoid unaligned over-read semantics.
    MOV R1,[A0]
    SHR R1
    SHR R1
    SHR R1
    SHR R1
    SHR R1
    SHR R1
    SHR R1
    SHR R1
    LEA A1,nt_mode
    MOV [A1],R1
    MOV R2,#2
    LT R1,R2
    JZ R1,nt_bad_mode
    MOV R1,[A0+4]
    JZ R1,nt_arm_delay_low
    JMP nt_bad_delay
nt_arm_delay_low:
    MOV R0,[A0+2]
    JZ R0,nt_bad_delay
    MOV R1,#60001
    LT R1,R0
    JZ R1,nt_arm_delay_bound
    JMP nt_bad_delay
nt_arm_delay_bound:
    MOV R1,R0
    ADD R1,#-60001
    JZ R1,nt_bad_delay
    LEA A1,nt_delay_ms
    MOV [A1],R0
    MOV R1,[A0+8]
    JZ R1,nt_arm_period_low
    JMP nt_bad_period
nt_arm_period_low:
    MOV R0,[A0+6]
    LEA A1,nt_period_ms
    MOV [A1],R0
    LEA A1,nt_mode
    MOV R1,[A1]
    JZ R1,nt_arm_oneshot
    MOV R1,R0
    MOV R2,#20
    LT R1,R2
    JZ R1,nt_arm_period_max
    JMP nt_bad_period
nt_arm_period_max:
    MOV R1,R0
    MOV R2,#60001
    LT R1,R2
    JZ R1,nt_bad_period
    JMP nt_arm_slot
nt_arm_oneshot:
    JZ R0,nt_arm_slot
    JMP nt_bad_period
nt_arm_slot:
    LEA A0,nt_id
    MOV R0,[A0]
    CALL A2,nt_slot
    MOV R0,[A1]
    JZ R0,nt_arm_free
    JMP nt_duplicate
nt_arm_free:
    LEA A0,nt_current_slot
    MOV [A0],A1
    CALL A2,nt_invalidate_fired
    LEA A0,nt_delay_ms
    MOV R0,[A0]
    CALL A2,nt_ms
    CALL A2,nt_now

LEA A0,nt_value
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A0,nt_clock
    MOV R2,[A0]
    MOV R3,[A0+2]
    ADD R0,R2
    ADD R1,R3
    ; Carry iff sum < original lhs.
    LEA A0,nt_value
    MOV R2,[A0]
    MOV R3,R0
    LT R3,R2
    ADD R1,R3
    LEA A0,nt_value
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_current_slot
    MOV A1,[A0]
    LEA A0,nt_value
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV [A1+2],R0
    MOV [A1+4],R1
    LEA A0,nt_period_ms
    MOV R0,[A0]
    CALL A2,nt_ms
    LEA A0,nt_current_slot
    MOV A1,[A0]
    LEA A0,nt_value
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV [A1+6],R0
    MOV [A1+8],R1
    MOV R0,#0
    MOV [A1+10],R0
    MOV [A1+12],R0
    MOV R0,#1
    MOV [A1],R0
    LEA A0,nt_out
    MOV R0,[A0+4]
    ADD R0,#256
    MOV [A0+4],R0
    JMP nt_enqueue
nt_cancel:
    MOV R0,[A3+12]
    ADD R0,#-1
    JZ R0,nt_cancel_id
    JMP nt_bad_size
nt_cancel_id:
    LEA A0,nt_request
    MOV A0,[A0]
    MOV R0,[A0]
    MOV R1,#255
    NAND R0,R1
    NAND R0,R0
    LEA A0,nt_out
    MOV [A0+4],R0
    MOV R1,R0
    MOV R2,#8
    LT R1,R2
    JZ R1,nt_bad_id
    LEA A0,nt_id
    MOV [A0],R0
    CALL A2,nt_slot
    MOV R0,#0
    MOV [A1],R0
    CALL A2,nt_invalidate_fired
    LEA A0,nt_out
    MOV R0,[A0+4]
    ADD R0,#768
    MOV [A0+4],R0
    JMP nt_enqueue
nt_invalidate_fired:
    LEA A0,nt_pending
    MOV R0,[A0]
    JZ R0,nt_invalidate_done
    LEA A0,nt_held
    MOV R0,[A0]
    ADD R0,#-6
    JZ R0,nt_invalidate_id
    RET A2
nt_invalidate_id:
    MOV R0,[A0+4]
    LEA A0,nt_id
    MOV R1,[A0]
    ADD R1,#512
    SUB R0,R1
    JZ R0,nt_invalidate_yes
    RET A2
nt_invalidate_yes:
    LEA A0,nt_pending
    MOV R0,#0
    MOV [A0],R0
nt_invalidate_done:
    RET A2
nt_enqueue:
    LEA A0,nt_q_tail
    MOV R0,[A0]
    MOV R1,R0
    ADD R1,#1
    MOV R2,#15
    NAND R1,R2
    NAND R1,R1
    MOV [A0],R1
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    LEA A1,nt_queue
    ADD A1,R0
    LEA A0,nt_out
    MOV R3,#8
nt_enqueue_copy:
    MOV R0,[A0]
    MOV [A1],R0
    ADD A0,#2
    ADD A1,#2
    ADD R3,#-1
    JZ R3,nt_enqueue_done
    JMP nt_enqueue_copy
nt_enqueue_done:
    LEA A0,nt_q_count
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    MOV R2,#0
    JMP endpoint_done

; Prepare one event; R0=1 pending, 0 none. No RX/link scratch is changed.
nt_prepare:
    ADD A3,#-4
    MOV [A3],A2
    LEA A0,nt_pending
    MOV R0,[A0]
    JZ R0,nt_prepare_queue
    JMP nt_prepare_done
nt_prepare_queue:
    LEA A0,nt_q_count
    MOV R0,[A0]
    JZ R0,nt_prepare_timers
    ADD R0,#-1
    MOV [A0],R0
    LEA A0,nt_q_head
    MOV R0,[A0]
    MOV R1,R0
    ADD R1,#1
    MOV R2,#15
    NAND R1,R2
    NAND R1,R1
    MOV [A0],R1
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    ADD R0,R0
    LEA A1,nt_queue
    ADD A1,R0
    LEA A0,nt_held
    MOV R3,#8
nt_dequeue_copy:
    MOV R0,[A1]
    MOV [A0],R0
    ADD A0,#2
    ADD A1,#2
    ADD R3,#-1
    JZ R3,nt_prepare_ready
    JMP nt_dequeue_copy
nt_prepare_timers:
    LEA A0,nt_slots
    MOV R1,#8
nt_prepare_active_scan:
    MOV R0,[A0]
    JZ R0,nt_prepare_inactive
    JMP nt_prepare_clock
nt_prepare_inactive:
    ADD A0,#16
    ADD R1,#-1
    JZ R1,nt_prepare_done
    JMP nt_prepare_active_scan
nt_prepare_clock:
    CALL A2,nt_now
    LEA A0,nt_cursor
    MOV R0,[A0]
    LEA A0,nt_id
    MOV [A0],R0
    LEA A0,nt_scan_left
    MOV R0,#8
    MOV [A0],R0
nt_scan:
    LEA A0,nt_id
    MOV R0,[A0]
    CALL A2,nt_slot
    MOV R0,[A1]
    JZ R0,nt_scan_next
    LEA A0,nt_current_slot
    MOV [A0],A1
    MOV R0,[A1+2]
    MOV R1,[A1+4]
    LEA A0,nt_deadline
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_clock
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A0,nt_deadline
    MOV R2,[A0]
    MOV R3,[A0+2]
    SUB R1,R3
    MOV R3,R0
    LT R3,R2
    SUB R1,R3
    SUB R0,R2
    LEA A0,nt_elapsed
    MOV [A0],R0
    MOV [A0+2],R1

MOV R0,R1
    MOV R2,#32768
    LT R0,R2
    JZ R0,nt_scan_next
    LEA A0,nt_current_slot
    MOV A1,[A0]
    MOV R0,[A1+6]
    MOV R1,[A1+8]
    LEA A0,nt_divisor
    MOV [A0],R0
    MOV [A0+2],R1
    JZ R0,nt_due_period_hi
    JMP nt_due_periodic
nt_due_period_hi:
    JZ R1,nt_due_oneshot
nt_due_periodic:
    CALL A2,nt_divide
    ; next deadline = now - remainder + period (retains original phase).

LEA A0,nt_clock
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A0,nt_remainder
    MOV R2,[A0]
    MOV R3,[A0+2]
    SUB R1,R3
    MOV R3,R0
    LT R3,R2
    SUB R1,R3
    SUB R0,R2
    LEA A0,nt_value
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_value
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A0,nt_divisor
    MOV R2,[A0]
    MOV R3,[A0+2]
    ADD R0,R2
    ADD R1,R3
    ; Carry iff sum < original lhs.
    LEA A0,nt_value
    MOV R2,[A0]
    MOV R3,R0
    LT R3,R2
    ADD R1,R3
    LEA A0,nt_value
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_current_slot
    MOV A1,[A0]
    LEA A0,nt_value
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV [A1+2],R0
    MOV [A1+4],R1
    ; Quotient is missed count, capped only in the public U16 field.
    LEA A0,nt_quotient
    MOV R0,[A0]
    MOV R1,[A0+2]
    JZ R1,nt_missed_low
    MOV R0,#65535
nt_missed_low:
    LEA A0,nt_held
    MOV [A0+12],R0
    JMP nt_due_sequence
nt_due_oneshot:
    MOV R0,#0
    MOV [A1],R0
    LEA A0,nt_held
    MOV [A0+12],R0
    LEA A0,nt_quotient
    MOV [A0],R0
    MOV [A0+2],R0
nt_due_sequence:
    LEA A0,nt_quotient
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
    JZ R0,nt_ticks_carry
    JMP nt_ticks_ready
nt_ticks_carry:
    MOV R1,[A0+2]
    ADD R1,#1
    MOV [A0+2],R1
nt_ticks_ready:
    LEA A0,nt_current_slot
    MOV A1,[A0]
    MOV R0,[A1+10]
    MOV R1,[A1+12]
    LEA A0,nt_sequence
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_sequence
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A0,nt_quotient
    MOV R2,[A0]
    MOV R3,[A0+2]
    ADD R0,R2
    ADD R1,R3
    ; Carry iff sum < original lhs.
    LEA A0,nt_sequence
    MOV R2,[A0]
    MOV R3,R0
    LT R3,R2
    ADD R1,R3
    LEA A0,nt_sequence
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_current_slot
    MOV A1,[A0]
    MOV [A1+10],R0
    MOV [A1+12],R1
    LEA A0,nt_held
    MOV [A0+8],R0
    MOV [A0+10],R1
    MOV R0,#6
    MOV [A0],R0
    MOV R0,#10
    MOV [A0+2],R0
    MOV R0,#0
    MOV [A0+6],R0
    MOV [A0+14],R0
    LEA A1,nt_id
    MOV R0,[A1]
    ADD R0,#512
    MOV [A0+4],R0
    MOV R0,[A1]
    ADD R0,#1
    MOV R1,#7
    NAND R0,R1
    NAND R0,R0
    LEA A0,nt_cursor
    MOV [A0],R0
    JMP nt_prepare_ready
nt_scan_next:
    LEA A0,nt_id
    MOV R0,[A0]
    ADD R0,#1
    MOV R1,#7
    NAND R0,R1
    NAND R0,R0
    MOV [A0],R0
    LEA A0,nt_scan_left
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JZ R0,nt_prepare_done
    JMP nt_scan
nt_prepare_ready:
    LEA A0,nt_pending
    MOV R0,#1
    MOV [A0],R0
nt_prepare_done:
    MOV A2,[A3]
    ADD A3,#4
    RET A2

; 32-bit unsigned restoring division. Dividend < 2^31, divisor 20k..60M.
; Fixed 32 iterations even after a long stall. No loop per skipped tick.
nt_divide:
    LEA A0,nt_elapsed
    MOV A1,[A0]
    LEA A0,nt_quotient
    MOV [A0],A1
    LEA A0,nt_remainder
    MOV R0,#0
    MOV [A0],R0
    MOV [A0+2],R0
    LEA A0,nt_bits
    MOV R0,#32
    MOV [A0],R0
nt_divide_bit:
    LEA A0,nt_quotient
    MOV R0,[A0+2]
    MOV R1,#32768
    LT R0,R1
    MOV R1,#1
    SUB R1,R0
    LEA A0,nt_bit
    MOV [A0],R1

LEA A0,nt_quotient
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#32768
    MOV R3,R0
    LT R3,R2
    MOV R2,#1
    SUB R2,R3
    ADD R0,R0
    ADD R1,R1
    ADD R1,R2
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_remainder
    MOV R0,[A0]
    MOV R1,[A0+2]
    MOV R2,#32768
    MOV R3,R0
    LT R3,R2
    MOV R2,#1
    SUB R2,R3
    ADD R0,R0
    ADD R1,R1
    ADD R1,R2
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_bit
    MOV R1,[A0]
    LEA A0,nt_remainder
    MOV R0,[A0]
    ADD R0,R1
    MOV [A0],R0
    MOV R1,[A0+2]
    LEA A0,nt_divisor
    MOV R2,[A0]
    MOV R3,[A0+2]
    SUB R1,R3
    JZ R1,nt_divide_low
    LEA A0,nt_remainder
    MOV R1,[A0+2]
    LT R1,R3
    JZ R1,nt_divide_sub
    JMP nt_divide_next
nt_divide_low:
    LT R0,R2
    JZ R0,nt_divide_sub
    JMP nt_divide_next
nt_divide_sub:

LEA A0,nt_remainder
    MOV R0,[A0]
    MOV R1,[A0+2]
    LEA A0,nt_divisor
    MOV R2,[A0]
    MOV R3,[A0+2]
    SUB R1,R3
    MOV R3,R0
    LT R3,R2
    SUB R1,R3
    SUB R0,R2
    LEA A0,nt_remainder
    MOV [A0],R0
    MOV [A0+2],R1

LEA A0,nt_quotient
    MOV R0,[A0]
    ADD R0,#1
    MOV [A0],R0
nt_divide_next:
    LEA A0,nt_bits
    MOV R0,[A0]
    ADD R0,#-1
    MOV [A0],R0
    JZ R0,nt_divide_done
    JMP nt_divide_bit
nt_divide_done:
    RET A2

nt_raw_validate:
    JMP nt_event_validate
nt_raw_wait:
    CALL A2,nt_prepare
    JZ R0,nt_raw_check_active
    JMP nt_deliver
nt_raw_check_active:
    ; RAW AWAIT never consumes UART/TCP bytes or interprets them as LINK.
    LEA A0,nt_slots
    MOV R1,#8
nt_raw_active_loop:
    MOV R0,[A0]
    JZ R0,nt_raw_active_next
    JMP nt_raw_wait
nt_raw_active_next:
    ADD A0,#16
    ADD R1,#-1
    JZ R1,nt_raw_empty
    JMP nt_raw_active_loop
nt_raw_empty:
    MOV R2,#4
    JMP event_bad

; Standard AWAIT frame, result R0=8,R1=op,R2=status,R3=length.
nt_deliver:
    LEA A0,nt_held
    MOV R3,[A0+2]
    MOV R1,[A3+12]
    LT R1,R3
    MOV R2,#2
    JZ R1,nt_deliver_copy
    JMP nt_deliver_result
nt_deliver_copy:
    MOV [A3+12],R3
    LEA A1,nt_held
    ADD A1,#4
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    CALL A2,endpoint_copy_bytes
    LEA A0,nt_pending
    MOV R0,#0
    MOV [A0],R0
    MOV R3,[A3+12]
    MOV R2,#0
nt_deliver_result:
    LEA A0,nt_held
    MOV R1,[A0]
    MOV R0,#8
    JMP endpoint_done

; Typed RECEIVE ep8 keeps the old status/length result convention.
; Unrelated native opcode stays pending (status 5); use AWAIT to drain it.
nt_receive:
    LEA A0,event_pending
    MOV R0,[A0]
    JZ R0,nt_receive_wait
    JMP nt_receive_busy
nt_receive_wait:
    CALL A2,nt_prepare
    JZ R0,nt_receive_check_link
    LEA A0,nt_held
    MOV R0,[A0]
    MOV R1,[A3+10]
    SUB R0,R1
    JZ R0,nt_receive_size
    JMP nt_receive_busy
nt_receive_check_link:
    LEA A0,console_backend_link
    MOV R0,[A0]
    JZ R0,nt_receive_wait
    LEA A0,endpoint_input_pending
    MOV R0,[A0]
    JZ R0,nt_receive_text
    JMP endpoint_receive_input
nt_receive_text:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    ADD R0,#-2
    JZ R0,nt_receive_text_remaining
    JMP nt_receive_wire_check
nt_receive_text_remaining:
    LEA A0,link_rx_pos
    MOV R0,[A0]
    LEA A0,link_rx_len
    MOV R1,[A0]
    LT R0,R1
    JZ R0,nt_receive_wire_check
    JMP endpoint_receive_input
nt_receive_wire_check:
    MOV A0,#UART_BASE
    MOV R0,[A0+2]
    MOV R1,#5
    NAND R0,R1
    NAND R0,R0
    JZ R0,nt_receive_wait
    CALL A2,link_receive_frame_cooperative
    JZ R2,nt_receive_wire_dispatch
    MOV R0,R2
    ADD R0,#-6
    JZ R0,nt_receive_wait
    JMP os_link_io_resume
nt_receive_wire_dispatch:
    LEA A0,link_rx_endpoint
    MOV R0,[A0]
    JZ R0,nt_receive_system
    MOV R1,#3
    LT R0,R1
    JZ R0,nt_receive_wait
    LEA A0,endpoint_input_pending
    MOV R0,#1
    MOV [A0],R0
    JMP endpoint_receive_input
nt_receive_system:
    LEA A0,link_rx_opcode
    MOV R0,[A0]
    ADD R0,#-1
    JZ R0,nt_receive_close
    JMP nt_receive_wait
nt_receive_close:
    LEA A0,link_rx_len
    MOV R0,[A0]
    JZ R0,link_key_close_valid
    JMP nt_receive_wait
nt_receive_busy:
    MOV R0,#0
    MOV R2,#5
    JMP endpoint_done
nt_receive_size:
    LEA A0,nt_held
    MOV R0,[A0+2]
    MOV R1,[A3+12]
    LT R1,R0
    MOV R2,#2
    JZ R1,nt_receive_copy
    JMP endpoint_done
nt_receive_copy:
    MOV [A3+12],R0
    MOV R3,R0
    LEA A1,nt_held
    ADD A1,#4
    MOV A0,A3
    ADD A0,#4
    MOV A0,[A0]
    CALL A2,endpoint_copy_bytes
    LEA A0,nt_pending
    MOV R0,#0
    MOV [A0],R0
    MOV R0,[A3+12]
    MOV R2,#0
    JMP endpoint_done

nt_state_begin:
nt_pending: .word 0
nt_q_count: .word 0
nt_q_head: .word 0
nt_q_tail: .word 0
nt_cursor: .word 0
nt_wire_turn: .word 0
nt_held: .dword 0,0,0,0
nt_slots: .dword 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
          .dword 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
nt_queue:

.dword 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

nt_state_end:
nt_out: .dword 0,0,0,0
nt_request: .dword 0
nt_current_slot: .dword 0
nt_clock: .dword 0
nt_deadline: .dword 0
nt_value: .dword 0
nt_factor: .dword 0
nt_elapsed: .dword 0
nt_divisor: .dword 0
nt_remainder: .dword 0
nt_quotient: .dword 0
nt_sequence: .dword 0
nt_multiplier: .word 0
nt_id: .word 0
nt_mode: .word 0
nt_delay_ms: .word 0
nt_period_ms: .word 0
nt_scan_left: .word 0
nt_bits: .word 0
nt_bit: .word 0

os_end_before_align:
    .org ((os_end_before_align + 1) // 2) * 2
os_image_end:
