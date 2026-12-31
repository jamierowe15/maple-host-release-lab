<!-- SPDX-License-Identifier: MIT -->

<a href="../../src/cobol/MPINTCLC.cbl"><img src="../images/ui/hero-cobol.svg" width="100%" alt="Open the program"></a>

# COBOL

Many banks still run on COBOL. It is older than the moon landing, and it reads almost like English:

```cobol
COMPUTE WS-DAILY-INT ROUNDED =
        AR-BALANCE * AR-RATE / 100 / 365
```

Lines changed by the emergency fix carry the tag `CHG0002` in columns 73 to 80, the old way of answering "who touched this, and why?" Comment those lines out, and version 1.0 is back.

GnuCOBOL compiles the same source on Linux, on every push.

<p align="right"><a href="jcl.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: JCL"></a></p>

<p align="right"><a href="jcl.md">JCL</a></p>

## Open it

- [The program](../../src/cobol/MPINTCLC.cbl)
- [Build it on Linux](../../scripts/local-build.sh)
- [The whole night on Linux](../../scripts/release-night.sh)

---

[Front page](../../README.md) · [Back: IBM z/OS](zos.md)
