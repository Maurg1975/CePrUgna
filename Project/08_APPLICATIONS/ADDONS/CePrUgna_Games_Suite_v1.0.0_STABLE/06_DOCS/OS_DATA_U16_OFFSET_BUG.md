# OS 0.13.2 LINK/DATA offset defect

OS 0.13.2 source uses `ADD A1,R0` for `load_base_addr + link_data_next`. On R4A32 `ADD An,Rn` sign-extends 16-bit Rn, so offset >= `0x8000` maps backward (effectively subtracting 0x10000). The checksum is updated using incoming data, not by reading memory back, so LOADED is not proof of memory integrity for modules crossing this boundary. OS 0.13.3 RC1 uses the **existing** `addr_add_u16` helper and restores the source pointer afterward. Protocol and module header format unchanged. Emulator reads the loaded byte range and compares every byte with its input. This patch MUST be verified on Tang before adoption.

With OS RC1 end of resident image `0x15B90` and legacy module limit `0x1F000`, free capacity for a single first module is exactly `0x9470` (38000 decimal). Russian candidate is 37992 bytes leaving 8 bytes before the limit. This is a prototype-only fit, not a scalable memory layout.
