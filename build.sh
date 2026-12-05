#!/bin/sh
# Builds a minimal desktop-OpenGL-on-Vulkan (Zink) EGL stack for Android apps
# (Bionic only, no libdrm, no AOSP-private libs).
# Result: libEGL_zink.so, libGLESv2_zink.so, libgallium-*.so
# Use: WINE_EGL_LIBRARY=<abs path>/libEGL_zink.so
#
# Usage: build.sh <mesa-src> <ndk-bin-dir> <out-dir>
# Needs: python3 with mako+pyyaml, glslangValidator, bison, flex, meson, ninja.
# Mesa source: https://github.com/chaotic-cx/mesa-mirror (27.0-devel tested);
# apply mesa-bionic-app.patch first: no libdrm on Android, Zink loads libvulkan.so,
# window surfaces on ANativeWindow via Kopper + the surfaceless EGL platform.
# shim/cutils/native_handle.h replaces the AOSP-private libcutils header (type only).
set -e
MESA=$1 NDK_BIN=$2 OUT=$3; HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$OUT/empty-pc"
sed "s|@NDK_BIN@|$NDK_BIN|g; s|@SHIM@|$HERE/shim|g" "$HERE/android-arm64.cross.in" > "$OUT/android-arm64.cross"
# empty pkg-config dir: never pick host (x86) libraries such as zlib
export PKG_CONFIG_LIBDIR="$OUT/empty-pc" PKG_CONFIG_PATH=
meson setup "$OUT/build" "$MESA" --cross-file "$OUT/android-arm64.cross" \
  --buildtype release --strip --prefix /zink \
  -Dplatforms= -Dgallium-drivers=zink -Dvulkan-drivers= -Dglx=disabled \
  -Degl=enabled -Dgles1=disabled -Dgles2=enabled -Dopengl=true -Dllvm=disabled \
  -Dexpat=disabled -Dxmlconfig=disabled -Dfreedreno-kmds=kgsl -Dshader-cache=enabled \
  -Dlibunwind=disabled -Dlmsensors=disabled -Dvalgrind=disabled -Dbuild-tests=false \
  -Dgbm=disabled -Dvideo-codecs= -Degl-lib-suffix=_zink -Dgles-lib-suffix=_zink
ninja -C "$OUT/build"
meson install -C "$OUT/build" --destdir "$OUT/install"
