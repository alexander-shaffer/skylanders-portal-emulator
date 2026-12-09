#!/bin/bash

set -e

identify_directories() {
  [[ "$SOURCE_NAME" != "$1" ]] && return 1
  readonly SOURCE_DIRECTORY="$SCRIPT_DIRECTORY/$2"
  readonly BUILD_DIRECTORY="$SOURCE_DIRECTORY/build"
  $3
  [[ ! -v IS_APP ]] && local -r PREFIX="$SOURCE_NAME-"
  readonly BUILD_SUBDIRECTORY="$BUILD_DIRECTORY/$PREFIX${BUILD_TYPE,,}"
}

error() {
  echo "$SCRIPT_NAME: $1" >&2
  exit 1
}

has() {
  command -v "$1" &> /dev/null
}

winget_install() {
  # Only call "winget install" if the package is not installed yet. Otherwise, "winget install" returns a nonzero value, which wrongly terminates this script.
  winget list --accept-source-agreements --disable-interactivity --id "$1" &> /dev/null ||
    winget install --silent --accept-source-agreements --accept-package-agreements --disable-interactivity --id "$1"
}

install_build_dependencies() {
  echo "Installing build dependencies..."
  [[ "$UID" != 0 ]] && local -r SUDO=sudo

  if has winget; then
    winget_install Kitware.CMake

    if [[ -v IS_APP ]]; then
      systeminfo | grep --silent "ARM64-based PC" && readonly ARM_TOOLS="--add Microsoft.VisualStudio.Component.VC.Tools.ARM64"

      # Use --force to install the Desktop Development with C++ workload even if Visual Studio Build Tools is already installed.
      winget install --force --silent --accept-source-agreements --accept-package-agreements --disable-interactivity --id Microsoft.VisualStudio.BuildTools \
        --override "--quiet --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended $ARM_TOOLS"
    else
      winget_install Ninja-build.Ninja
      winget_install Arm.ArmGnuToolchain
      winget_install Python.Python.3.14
      winget_install MartinStorsjo.LLVM-MinGW.MSVCRT
    fi
  elif has apt; then
    $SUDO apt-get update
    export DEBIAN_FRONTEND=noninteractive

    if [[ -v IS_APP ]]; then
      $SUDO apt-get install -y build-essential git make pkg-config cmake ninja-build gnome-desktop-testing libasound2-dev libpulse-dev libaudio-dev libfribidi-dev \
        libjack-dev libsndio-dev libx11-dev libxext-dev libxrandr-dev libxcursor-dev libxfixes-dev libxi-dev libxss-dev libxtst-dev libxkbcommon-dev libdrm-dev \
        libgbm-dev libgl1-mesa-dev libgles2-mesa-dev libegl1-mesa-dev libdbus-1-dev libibus-1.0-dev libudev-dev libthai-dev libusb-1.0-0-dev libpipewire-0.3-dev \
        libwayland-dev libdecor-0-dev liburing-dev
    else
      $SUDO apt-get install -y cmake python3 build-essential gcc-arm-none-eabi libnewlib-arm-none-eabi libstdc++-arm-none-eabi-newlib git ninja-build
    fi
  elif has dnf; then
    if [[ -v IS_APP ]]; then
      $SUDO dnf install -y gcc git-core make cmake alsa-lib-devel fribidi-devel pulseaudio-libs-devel pipewire-devel libX11-devel libXext-devel libXrandr-devel \
        libXcursor-devel libXfixes-devel libXi-devel libXScrnSaver-devel libXtst-devel dbus-devel ibus-devel systemd-devel mesa-libGL-devel libxkbcommon-devel \
        mesa-libGLES-devel mesa-libEGL-devel vulkan-devel wayland-devel wayland-protocols-devel libdrm-devel mesa-libgbm-devel libusb1-devel libdecor-devel \
        pipewire-jack-audio-connection-kit-devel libthai-devel liburing-devel zlib-ng-compat-static ninja-build gcc-c++
    else
      $SUDO dnf install -y cmake python3 gcc gcc-c++ make arm-none-eabi-gcc-cs arm-none-eabi-gcc-cs-c++ arm-none-eabi-newlib git ninja-build
    fi
  elif has pacman; then
    if [[ -v IS_APP ]]; then
      $SUDO pacman -Sy --needed --noconfirm alsa-lib cmake hidapi ibus jack libdecor libthai fribidi libgl libpulse libusb libx11 libxcursor libxext libxfixes libxi \
        libxinerama libxkbcommon libxrandr libxrender libxss libxtst mesa ninja pipewire sndio vulkan-driver vulkan-headers wayland wayland-protocols base-devel git
    else
      $SUDO pacman -Sy --needed --noconfirm cmake python base-devel arm-none-eabi-gcc arm-none-eabi-newlib git ninja
    fi
  elif has port; then
    [[ ! -v IS_APP ]] && error "Installing the Pico build dependencies on macOS is unsupported"
    $SUDO port -N install cmake-devel ninja git clang-23
  else
    error "Failed to find package manager"
  fi
}

generate_build_system() {
  echo "Generating build system..."

  if [[ -v IS_APP ]]; then
    if has winget; then
      cmake -S "$SOURCE_DIRECTORY" -B "$BUILD_SUBDIRECTORY" -G "Visual Studio 18 2026" -DBINARY_NAME="$BINARY_NAME"
    elif has port; then
      cmake -S "$SOURCE_DIRECTORY" -B "$BUILD_SUBDIRECTORY" -G Ninja -DCMAKE_C_COMPILER=clang-mp-23 -DCMAKE_CXX_COMPILER=clang++-mp-23 \
        -DCMAKE_CXX_COMPILER_CLANG_SCAN_DEPS=/opt/local/bin/clang-scan-deps-mp-23 -DBINARY_NAME="$BINARY_NAME"
    else
      cmake -S "$SOURCE_DIRECTORY" -B "$BUILD_SUBDIRECTORY" -G Ninja -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ \
        -DCMAKE_BUILD_TYPE="$BUILD_TYPE" -DBINARY_NAME="$BINARY_NAME"
    fi
  else
    cmake -S "$SOURCE_DIRECTORY" -B "$BUILD_SUBDIRECTORY" -G Ninja -DCMAKE_C_COMPILER_WORKS=1 -DCMAKE_CXX_COMPILER_WORKS=1 \
      -DCMAKE_BUILD_TYPE="$BUILD_TYPE" -DPICO_BOARD="$PICO_BOARD" -DBINARY_NAME="$BINARY_NAME"
  fi
}

readonly SOURCE_NAME="$1"
readonly SCRIPT_DIRECTORY="$(dirname "$0")"
readonly SCRIPT_NAME="$(basename "$0")"
[[ -v 2 ]] && readonly BUILD_TYPE="$2" || readonly BUILD_TYPE=Debug

identify_directories app app "readonly IS_APP=true" || \
  identify_directories picow pico "readonly PICO_BOARD=pico_w" || \
  identify_directories pico2w pico "readonly PICO_BOARD=pico2_w" || \
  error "$SOURCE_NAME: Invalid source name"

mkdir -p "$BUILD_DIRECTORY"
readonly SCRIPT_SNAPSHOT_FILE="$BUILD_DIRECTORY/$SCRIPT_NAME-snapshot"

if ! cmp "$0" "$SCRIPT_SNAPSHOT_FILE" &> /dev/null; then
  install_build_dependencies
  cp "$0" "$SCRIPT_SNAPSHOT_FILE"

  # Execute build.bat on Windows to manually update the PATH environment variable and avoid starting a new terminal window.
  if has winget; then
    "$SCRIPT_DIRECTORY/build.bat" "$@"
    exit
  fi
fi

source "$SCRIPT_DIRECTORY/version.sh"
[[ ! -d "$BUILD_SUBDIRECTORY" ]] && generate_build_system

echo "Building..."
[[ -v IS_APP ]] && has winget && readonly CONFIG="--config $BUILD_TYPE"
cmake --build "$BUILD_SUBDIRECTORY" $CONFIG

# Remove Info.plist from macOS builds, as it is unnecessary in this case, and the CMake-generated version prevents the application from starting.
if [[ -v IS_APP ]] && has port; then
  rm -f "$BUILD_SUBDIRECTORY/$BINARY_NAME.app/Contents/Info.plist"
fi
