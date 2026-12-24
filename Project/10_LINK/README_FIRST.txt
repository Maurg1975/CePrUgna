CePrUgna LINK — Unified Suite v2.5.21 RC9
==========================================

Canonical reference for the LINK logical protocol, the endpoint interfaces,
Shell binding, and communication contracts. Transport implementations are
separate: see `12_TRANSPORT/` and the current FPGA platform under `02_HARDWARE/`.
No LINK wire format, endpoint behavior or executable payload was modified by RC9.

CURRENT REFERENCE FILES (all supplied in this suite)
  02_PROTOCOL/CePrUgna_LINK_Protocol_v1.1_STABLE.docx
  CURRENT_BINDING_v1.9.0.txt
  ENDPOINT_VERSIONS.txt
  03_ENDPOINTS/AUDIO/MUSIC_WAVE_PROTOCOL_v0.2.1_STABLE.md
  03_ENDPOINTS/TIMER/TIMER_ENDPOINT_PROTOCOL_0.1_RC1.md
  05_SHELL_INTEGRATION/README_FIRST.txt
  06_CONTRACTS/README_FIRST.txt

Runtime / tools, relative to suite root:
  03_OS/CURRENT_EVENTS/02_TARGET/CePrUgna_OS_Shell_v0.15.2_STABLE.bin
  06_WEB/CURRENT_BROWSER/
  09_LIBRARIES/TIMER_v0.1.0_STABLE/TIMER.cpl.json

HISTORICAL SCOPE
  The Shell integration v0.2.0 STABLE notes refer to OS 0.10.0 and Browser
  RC4/RC5 as *historical accepted payloads*, not current launch instructions.
  10_LINK/05_SHELL_INTEGRATION/README_FIRST.txt distinguishes them explicitly.
  The ENDPOINT_VERSIONS.txt inventory documents protocol/component versions;
  paths to standalone transport packages are not an inventory of directories
  guaranteed to be extracted in this compact Unified suite.
  The OEC package referenced by 06_CONTRACTS/README_FIRST.txt is an external
  standalone historical artifact; it is not bundled here.
  The historical 05_PROTOCOLS/CURRENT_LOCATORS.json belongs to
  90_DOCUMENTATION/HISTORY/PROTOCOLS/; its old ZIP locators are not operational.

Original RC8 LINK README preserved verbatim in:
  90_DOCUMENTATION/HISTORY/UNIFIED_RC8/ORIGINALS/10_LINK/README_FIRST.txt
Use `RESTORE_SUITE_2521.py` for byte-exact original STABLE suite restoration.
All paths here are relative to the suite root unless otherwise indicated.
