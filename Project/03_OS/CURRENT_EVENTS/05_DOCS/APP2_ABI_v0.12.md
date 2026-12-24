# APP2 ABI v0.12 — audited scope

The new APP2 OS service is at **0x10118** (ISA3 JMP trampoline), while the original OS 0.15.2 STABLE has ABI 0.11. APP2 uses ABI 0.12 and preserves the other existing entries.

- Request entry: `A0` -> `{target namespace pointer (U32), target command pointer (U32), resource_id (U32)}`; `R0=1` selects caller-resume mode.
- Result: `R2=0` accepted, `R2=1` busy, `R2=2` invalid/unavailable.
- Request requires a currently running module command with no additional Shell arguments. In OS 0.15.4, target must have max=1 and min=0 or min=1 (e.g. `OPEN [ID]`); APP2 supplies exactly one argument. Earlier OS 0.15.3 required min=max=1.
- Registry namespace and command are resolved on request, then the OS retains numeric descriptors, U32 resource ID, module base and features.
- After caller exits, OS invokes the target. After target exits or rejects a resource, the OS **restarts** the caller command; it does not resume at the same instruction or preserve the caller's execution stack.
- Only one application call is pending. No multitasking, nesting, or interactive LOAD/UNLOAD while the handoff is in progress.
- For compatibility with existing EDITOR, resource ID is converted into a bounded 12-byte `0xXXXXXXXX` argument in OS-owned memory. This textual adapter is not used to identify the caller for return.
- BREAK and session recovery reset the pending state. Invalid requests must be refused rather than launched.

This is **not** a general typed-argument or process/scheduler interface. Expanded capabilities need a separately versioned ABI.
