![Prism Launcher](https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7cVzLbewCm0ZJDmLdB5MzHaf6k6uKU_XQv4e8oc8SPg&s=10)

# PrismLauncher Cracked

**An unofficial portable fork of Prism Launcher for Windows x86_64.**

[**Download the latest release →**](./releases)

| Build | Platform | License |
|:---|:---|:---|
| Portable ZIP | Windows x86_64 | [GPL-3.0](./LICENSE) |

> [!WARNING]
> This is an independent fork. It is not affiliated with or endorsed by [Prism Launcher](https://prismlauncher.org) or MultiMC. Do not seek support for this fork in their official channels.
>
> Offline profiles do not authenticate with Microsoft services and may not work with servers that require an authenticated account. Use an account and game files you are authorized to access.

## Features

- **Portable build** — Extract the ZIP and run the launcher from a writable folder.
- **Instance management** — Keep game versions, saves, resource packs, and settings separate.
- **Mod and modpack support** — Manage supported content from Modrinth and CurseForge.
- **Mod loader support** — Install supported loaders, including Fabric, Forge, NeoForge, Quilt, and LiteLoader.
- **Per-instance controls** — Configure Java runtimes, memory allocation, and JVM arguments.
- **Customization** — Use compatible community themes and icon packs.

Feature availability may vary by build and supported services.

## Download and setup

Builds are distributed as a portable ZIP for 64-bit Windows.

| Package | Architecture | Requirements |
|:---|:---|:---|
| Portable ZIP | Windows x86_64 | Windows 10 or Windows 11, 64-bit |

1. Download the ZIP from [Releases](./releases).
2. Extract it to a folder where you have write access.
3. Run `prismlauncher.exe` and follow the setup prompts.
4. Select **Add Instance**, then choose a Minecraft version and supported mod loader.

## Multiplayer and skins

Server access depends on the server’s authentication requirements and your account. Offline profiles may not work on authenticated servers. Skin availability depends on the account type and installed mods.

## Building from source

Building on Windows x86_64 requires Visual Studio 2022, CMake 3.22 or newer, Ninja, and Qt 6.

```powershell
git clone --recursive <your-repository-url>
cd <your-repository-folder>
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
