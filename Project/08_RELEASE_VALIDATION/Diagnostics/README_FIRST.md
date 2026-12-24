# Diagnostics 0.1.0 STABLE
Run from Unified root (Node.js):
`sh RUN_DIAGNOSTICS_LINUX_MAC.sh cepr 08_RELEASE_VALIDATION/Diagnostics/EXAMPLES/GOOD.project 08_RELEASE_VALIDATION/Diagnostics/EXAMPLES/BAD.cepr`
Windows: use RUN_DIAGNOSTICS_WINDOWS.bat with the same arguments. BAD is intentionally invalid: an error and nonzero exit are expected.
`node 08_RELEASE_VALIDATION/test_diagnostics_rc1.js` runs the host diagnostics checks. This is not a CPU runtime test.
