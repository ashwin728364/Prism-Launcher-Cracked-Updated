@echo off
setlocal

rem Build Prism Launcher with the repository's default CMake preset.
rem Usage: build.bat [Debug|Release|RelWithDebInfo]

set "BUILD_CONFIG=%~1"
if not defined BUILD_CONFIG set "BUILD_CONFIG=Release"

if /I not "%BUILD_CONFIG%"=="Debug" if /I not "%BUILD_CONFIG%"=="Release" if /I not "%BUILD_CONFIG%"=="RelWithDebInfo" (
    echo Usage: %~nx0 [Debug^|Release^|RelWithDebInfo]
    exit /b 2
)

cd /d "%~dp0"

where cmake >nul 2>nul
if errorlevel 1 (
    echo ERROR: CMake was not found in PATH. Install CMake 3.28 or newer.
    exit /b 1
)

if not exist "cmake\vcpkg\scripts\buildsystems\vcpkg.cmake" (
    echo ERROR: vcpkg submodule is missing. From this repository, run:
    echo   git submodule update --init --recursive
    exit /b 1
)

rem vcpkg configures a separate compiler-detection project. Pass the compiler
rem explicitly so that project can find it even if its PATH is adjusted.
set "MSVC_CL_EXE="
for /f "delims=" %%C in ('where cl 2^>nul') do if not defined MSVC_CL_EXE set "MSVC_CL_EXE=%%C"
if not defined MSVC_CL_EXE (
    echo ERROR: MSVC compiler cl.exe was not found.
    echo Open the Visual Studio Developer Command Prompt, then run this script again.
    exit /b 1
)
for %%I in ("%MSVC_CL_EXE%") do set "MSVC_BIN_DIR=%%~dpI"
for %%I in ("%MSVC_BIN_DIR%..\..\..") do set "MSVC_TOOLS_DIR=%%~fI"
if not exist "%MSVC_TOOLS_DIR%\bin\Hostx64\x64\cl.exe" (
    echo ERROR: The x64 MSVC compiler was not found under "%MSVC_TOOLS_DIR%".
    echo Install the MSVC x64/x86 build tools in Visual Studio Installer.
    exit /b 1
)
set "MSVC_CL_EXE=%MSVC_TOOLS_DIR%\bin\Hostx64\x64\cl.exe"
for %%I in ("%MSVC_CL_EXE%") do set "MSVC_BIN_DIR=%%~dpI"
set "PATH=%MSVC_BIN_DIR%;%PATH%"
set "MSVC_CL_CMAKE=%MSVC_CL_EXE:\=/%"
set "MSVC_TOOLS_CMAKE=%MSVC_TOOLS_DIR:\=/%"
set "WINDOWS_SDK_LIB_ROOT=%WindowsSdkDir%Lib\%WindowsSDKVersion%"
if not exist "%WINDOWS_SDK_LIB_ROOT%\um\x64\kernel32.lib" (
    echo ERROR: Windows SDK x64 libraries were not found under "%WINDOWS_SDK_LIB_ROOT%".
    echo Open the Visual Studio Developer Command Prompt with the x64 architecture selected.
    exit /b 1
)
set "LIB=%MSVC_TOOLS_DIR%\lib\x64;%WINDOWS_SDK_LIB_ROOT%\um\x64;%WINDOWS_SDK_LIB_ROOT%\ucrt\x64;%LIB%"
if not exist "build" mkdir "build"
> "build\prism-msvc-compiler.cmake" echo set^(CMAKE_C_COMPILER "%MSVC_CL_CMAKE%" CACHE FILEPATH "MSVC C compiler" FORCE^)
>> "build\prism-msvc-compiler.cmake" echo set^(CMAKE_CXX_COMPILER "%MSVC_CL_CMAKE%" CACHE FILEPATH "MSVC C++ compiler" FORCE^)
>> "build\prism-msvc-compiler.cmake" echo set^(PRISM_MSVC_LIB_DIR "%MSVC_TOOLS_CMAKE%/lib/x64"^)
>> "build\prism-msvc-compiler.cmake" echo set^(PRISM_MSVC_INCLUDE_DIR "%MSVC_TOOLS_CMAKE%/include"^)
echo Using MSVC compiler: %MSVC_CL_EXE%
echo Added compiler folder to this build's PATH: %MSVC_BIN_DIR%
echo Prioritized x64 MSVC and Windows SDK libraries for this build.

rem The first failed attempt may have cached CMAKE_C_COMPILER-NOTFOUND in
rem vcpkg's separate compiler probe. Remove that cache so it can retry with cl.
set "VCPKG_COMPILER_CACHE=cmake\vcpkg\buildtrees\detect_compiler\x64-windows-rel\CMakeCache.txt"
set "RETRY_CLEAN_CONFIG="
if exist "%VCPKG_COMPILER_CACHE%" (
    findstr /C:"CMAKE_C_COMPILER:FILEPATH=CMAKE_C_COMPILER-NOTFOUND" "%VCPKG_COMPILER_CACHE%" >nul
    if not errorlevel 1 (
        del /q "%VCPKG_COMPILER_CACHE%"
        if errorlevel 1 (
            echo ERROR: Could not remove vcpkg's failed compiler cache.
            exit /b 1
        )
        set "RETRY_CLEAN_CONFIG=1"
    )
)

echo Configuring Prism Launcher ^(%BUILD_CONFIG%^)...
if defined RETRY_CLEAN_CONFIG (
    echo Clearing the failed CMake configuration before retrying...
    cmake --fresh --preset default
) else (
    cmake --preset default
)
if errorlevel 1 goto :failed

echo Building Prism Launcher ^(%BUILD_CONFIG%^)...
cmake --build --preset default --config "%BUILD_CONFIG%" --parallel 2
if errorlevel 1 goto :failed

rem Copy Qt DLLs and plugins next to the executable so it can run outside Qt's bin folder.
set "QT6_CORE_CMAKE_DIR="
for /f "tokens=2 delims==" %%A in ('findstr /B /C:"Qt6Core_DIR:PATH=" "build\CMakeCache.txt"') do set "QT6_CORE_CMAKE_DIR=%%A"
if not defined QT6_CORE_CMAKE_DIR (
    echo ERROR: Could not find Qt6Core_DIR in build\CMakeCache.txt.
    goto :failed
)
for %%I in ("%QT6_CORE_CMAKE_DIR%\..\..\..\bin\windeployqt.exe") do set "WINDEPLOYQT=%%~fI"
if not exist "%WINDEPLOYQT%" (
    echo ERROR: windeployqt was not found at "%WINDEPLOYQT%".
    goto :failed
)
set "APP_EXE=build\%BUILD_CONFIG%\prismlauncher.exe"
if /I "%BUILD_CONFIG%"=="Debug" (
    set "DEPLOY_MODE=--debug"
) else (
    set "DEPLOY_MODE=--release"
)
echo Deploying Qt runtime files beside the executable...
"%WINDEPLOYQT%" %DEPLOY_MODE% --compiler-runtime --no-translations "%APP_EXE%"
if errorlevel 1 goto :failed

echo.
echo Build completed successfully.
echo Executable: %APP_EXE%
exit /b 0

:failed
set "BUILD_EXIT_CODE=%ERRORLEVEL%"
if "%BUILD_EXIT_CODE%"=="0" set "BUILD_EXIT_CODE=1"
echo.
echo Build failed with exit code %BUILD_EXIT_CODE%.
exit /b %BUILD_EXIT_CODE%
