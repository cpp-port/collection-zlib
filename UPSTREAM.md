# Restored zlib collection

Upstream core sources and public headers updated from zlib 1.2.13 to 1.4.
Official archive: https://zlib.net/zlib-1.4.tar.xz
SHA-256: 4f11c512053d7bab8d9e9b89bde3575add3e4c50a383b42ef6cb837035fc5a7c

The archive was downloaded and its SHA-256 verified locally. The ca2 Visual
Studio project and wrapper layout are retained at the repository root after
restoring `_collection/`. The upstream C engine replaces obsolete MASM build
items, which zlib 1.4 no longer ships. Legacy ancillary files remain for history.
Public headers are also exposed through include/zlib.h and include/zconf.h.

application_build_helper.sln maps StaticMetaRelease to zlib StaticRelease and
StaticMetaDebug to StaticDebug for each architecture, preserving CRT selection.
The formula-only checkout is preserved on codex/formula-before-collection-zlib;
these changes apply only to this lowland collection checkout.
