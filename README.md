![Prism Launcher](https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7cVzLbewCm0ZJDmLdB5MzHaf6k6uKU_XQv4e8oc8SPg&s=10)

# PrismLauncher Cracked

**A portable, cracked fork of Prism Launcher built for 64-bit Windows.**

[**Download the latest release**](./releases) · [**License: GPL-3.0**](./LICENSE)

---

> [!WARNING]
> This is an unofficial project. It is not affiliated with or endorsed by [Prism Launcher](https://prismlauncher.org) or MultiMC. Please direct support requests to this repository.
>
> Offline profiles cannot authenticate with Microsoft services and may not work on servers that require an authenticated account. Use accounts and game files you are authorized to access.

## What’s included

- **Portable ZIP** for 64-bit Windows
- **Instance management** for separate versions, mods, saves, and settings
- **Mod and modpack support** through supported services
- **Mod loader support** for Fabric, Forge, NeoForge, Quilt, and LiteLoader
- **Instance-specific settings** for Java, memory, and JVM arguments
- **Theme and icon support** compatible with Prism Launcher

Feature availability can vary by build and supported services.

## Download and setup

1. Open [Releases](./releases).
2. Download the latest Windows x86_64 portable ZIP.
3. Extract it to a folder where you have write access.
4. Run `prismlauncher.exe` and follow the setup prompts.
5. Go to Accounts > Manage Accounts > Add Offline to set up your account
6. Select **Add Instance** to create a game instance.

## Other operating systems

This release is packaged for Windows x86_64.

- **Linux and macOS:** You may be able to run the Windows build with [Wine](https://www.winehq.org/), but this is **untested**. Compatibility and performance are not guaranteed.
- **Native builds:** See the [Alternative Repository.](https://github.com/Diegiwg/PrismLauncher-Cracked) (credits to Diegiwg) for builds intended for additional operating systems.

## Multiplayer and skins

Server access depends on the server’s authentication requirements and your account. Offline profiles may not work on authenticated servers. Skin support varies by account type and installed mods.

## Build from source

For Windows x86_64, install the build tools and dependencies listed in the [Prism Launcher build instructions](https://prismlauncher.org/wiki/development/build-instructions/), then:

# Building Prism Launcher on Windows

1. Clone the repository and initialize its submodules:

   ```bash
   git clone --recurse-submodules <repository-url>
   ```

2. Install the required toolchain and libraries using the [Prism Launcher Build Guide](https://prismlauncher.org/wiki/development/build-instructions/).

3. Open **Developer Command Prompt for Visual Studio** with the x64 MSVC toolchain enabled.

4. From the repository root, run:

   ```bat
   build.bat Release
   ```

5. The script configures and builds the Release version, then stages the Qt runtime files. Find the executable in the configured build directory.

Build steps and dependencies may change. Check the repository’s CMake files and upstream instructions for current details.

## Credits

Based on [Prism Launcher](https://github.com/PrismLauncher/PrismLauncher). Thanks to the upstream contributors and the authors of the third-party libraries included in this project.

This is an independent fork and is not endorsed by Prism Launcher or MultiMC.

## License

Licensed under **GNU GPL-3.0**. See [`LICENSE`](./LICENSE) and retain applicable upstream copyright notices and third-party license terms.
