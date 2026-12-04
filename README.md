![Prism Launcher](https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7cVzLbewCm0ZJDmLdB5MzHaf6k6uKU_XQv4e8oc8SPg&s=10)

# PrismLauncher Cracked

An unofficial portable fork of Prism Launcher for **Windows x86_64** enabling offline accounts without Microsoft authentication.

**[Download Portable for Windows (x86_64) »](./releases)**

**Build:** Portable | **Platform:** Windows x86_64 | **License:** [GPL-3.0](./LICENSE)

---

> **IMPORTANT — Unofficial Fork Notice**
> - This project is an independent fork and is not affiliated with or endorsed by the official [Prism Launcher](https://prismlauncher.org) or MultiMC projects.
> - Do not report issues or request support in official Prism Launcher channels.
> - **Do not sign in with an official Microsoft account** in modified builds.

---

## Features

- **Unrestricted Offline Accounts** — Create and launch local offline profiles without online account verification.
- **Fully Portable** — Self-contained folder structure with no installation required; stores all instances, accounts, and settings locally.
- **Isolated Instances** — Manage separate installations, saves, resource packs, and configurations per Minecraft version.
- **Mod and Modpack Integration** — Browse, install, and update mods and modpacks directly from Modrinth and CurseForge.
- **Mod Loader Support** — Built-in installation support for Fabric, Forge, NeoForge, Quilt, and LiteLoader.
- **Custom Themes** — Compatible with community themes and icon packs from [PrismLauncher/Themes](https://github.com).
- **Per-Instance Java and Memory Control** — Assign specific Java runtimes, JVM arguments, and RAM allocations to individual instances.

---

## Download and Setup (Windows x86_64 Portable)

Builds are distributed exclusively as a **portable `.zip` archive for 64-bit Windows (`x86_64`)** on the [Releases](./releases) page:

| Package | Architecture | System Requirements |
| :--- | :--- | :--- |
| **Portable (`.zip`)** | Windows `x86_64` | Windows 10 (1809 or newer) / Windows 11 (64-bit) |

### Setup Steps
1. Download the portable `.zip` archive from the [Releases](./releases) page.
2. Extract the archive into a dedicated folder (avoid extracting into `Program Files` so the launcher can write its portable data).
3. Run `prismlauncher.exe` inside the extracted folder and complete the initial setup wizard (language, theme, and Java detection).
4. Open **Accounts** in the top-right corner, select **Add Offline**, and enter a username.
5. Click **Add Instance** to select a Minecraft version and mod loader, then click **Launch**.

---

## Multiplayer and Skins

- **Multiplayer:** Offline accounts can join local LAN worlds and servers configured with `online-mode=false`.
- **Custom Skins:** Offline accounts default to standard Steve/Alex skins. To use custom skins in-game, install a client-side mod such as CustomSkinLoader.

---

## Building from Source (Windows x86_64)

Building natively on Windows `x86_64` requires Visual Studio 2022 (MSVC C++17), CMake `>= 3.22`, Ninja, and Qt 6:

```powershell
git clone --recursive <your-repo-url>
cd <your-repo-folder>
cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

Refer to the [Prism Launcher Windows Build Instructions](https://prismlauncher.orgwiki/development/build-instructions/) for full toolchain and dependency setup details.

---

## License

This project is licensed under the **GNU General Public License v3.0 (GPL-3.0)**. See the [LICENSE](./LICENSE) file for details.
