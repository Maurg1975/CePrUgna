CePrUgna FOUR v0.1.0 STABLE
===========================

Role
----
Connect-Four-style 7x6 rules library used by FOURAI and FOURGAME.

Public operations
-----------------
START, DROP, WINNER, FULL, STATE, NEXT.

Dependency
----------
GRID 0.x (validated with GRID 0.2.2 STABLE).

Artifact note
-------------
The authoritative stable library artifact available to this consolidation is
FOUR_0_1_0.cpl.json, the CePr compiler user-library package used by the validated
FOURGAME build. It contains the generated library implementation and public
metadata. The standalone FOUR v0.1.0 high-level .cepr source was not duplicated
in the validated FOURGAME v0.2.2 STABLE package, so this suite deliberately does
not invent or re-create a different source file. FOURTEST_v0.1.0 in 04_TESTS
provides source-level API regression coverage.
