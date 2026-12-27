# Zink for Android (OpenGL over Vulkan, fallback .so)

Small Mesa/Zink build used when a device has no desktop GL: Wine's GL runs on
`libEGL_zink.so` / `libGLESv2_zink.so` / `libgallium` on top of the system `libvulkan.so`.

- `build.sh`, `android-arm64.cross.in`, `shim/` - build recipe (Bionic app build, no libdrm).
- `mesa-bionic-app.patch` - combined Mesa patch.
- `mesa-patches/` - the same changes as 2 separate commits on top of Mesa main
  (chaotic-cx/mesa-mirror, 27.0-devel).
- `prebuilt/zink-android-arm64.zip` - first prebuilt (untested on device). Newer builds are GitHub Releases, produced weekly by `sync.yml` (upstream Mesa + our patches; an issue is opened if a patch stops applying).

Window surfaces use a custom Kopper Android surface (VK_KHR_android_surface) on the EGL surfaceless
platform. Only the first window gets the screen (one producer per ANativeWindow).

## Patches from DroidDeck

Each build fetches the current Zink patches from [DroidDeck](https://github.com/Droid-Deck/DroidDeck) (`tools/ubuntu/patches/mesa`, GPL-3.0; authors in the patch files) with `droiddeck.sh` and applies the ones that fit; the release notes list them. New patches there start a build the same day.

`ported/` holds DroidDeck patches rewritten by hand for the current source (GPL-3.0, origin named at the top of each file). They are applied after the fetched ones.
