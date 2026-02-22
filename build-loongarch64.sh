#!/usr/bin/env bash

cd "$(dirname "${BASH_SOURCE[0]}")"

# sudo apt install cmake ninja-build libgl1-mesa-dev libvulkan-dev libx11-xcb-dev libxcb-dri2-0-dev libxcb-glx0-dev libxcb-icccm4-dev libxcb-keysyms1-dev libxcb-randr0-dev libxrandr-dev libxxf86vm-dev mesa-common-dev libwayland-dev

cmake -B build \
    -G Ninja \
    -DDYNAMIC_LOADER=ON -DBUILD_WITH_STD_FILESYSTEM=OFF \
    -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
strip ./build/src/loader/libopenxr_loader.so

# Copy result to output directory
LWJGL_OUTPUT_DIR="${LWJGL_OUTPUT_DIR:-/tmp/lwjgl3-build/output}"

mkdir -p "$LWJGL_OUTPUT_DIR"
cp ./build/src/loader/libopenxr_loader.so "$LWJGL_OUTPUT_DIR/libopenxr_loader.so"
