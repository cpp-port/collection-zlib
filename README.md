# zlib External Build (Windows)

Standalone CMake formula for building `zlib` on Windows using the `external_build.txt` scheme, modeled after `port/external_build/openssl` and `port/external_build/ffmpeg`.

Legacy repository contents are preserved under `_collection/`.

## Presets

- `windows-debug` / `windows-release`: Recent Windows (MSVC, Ninja)
- `xp-debug` / `xp-release`: Windows XP / ReactOS (`__REACTOS__=ON`, 32-bit MinGW MSVCRT)

## Layout

- Downloads: `<project_root>/../operating_system/external_build/.downloads/zlib`
- Verified source: `<project_root>/../operating_system/external_build/zlib`
- Build tree: `<project_root>/../operating_system/external_build/.build/zlib/<toolchain>/<architecture>/<configuration>`
- Staged outputs: `<project_root>/../operating_system/storage-windows/<architecture>/<configuration>/{include,library,binary}`

## Usage

```powershell
cmake --preset windows-debug
cmake --build --preset windows-debug
```

Or via `application_build_helper`:

```powershell
application_build_helper --build port/base/zlib x64 Debug
```
