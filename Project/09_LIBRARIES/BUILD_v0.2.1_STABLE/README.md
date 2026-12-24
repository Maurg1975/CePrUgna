# BUILD v0.2.1 STABLE (host-assisted)

Public: COMPILE(source_id), LAST_ID, LAST_SIZE, PRINT_DIAG, QUEUE_LOAD(output_id). LINK endpoint 0x0B, BUILD opcode 1 and queued LOAD opcode 2. Browser runs CePr Language 0.17.6, persists CPM6 binary in FILE; queue LOAD schedules DATA only after Shell prompt. Caller-facing status 6 means UNSUPPORTED if older browser responds using legacy result opcode 128. No OS or database schema changes.
