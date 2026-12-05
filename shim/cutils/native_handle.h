/*
 * Header-only stand-in for AOSP's <cutils/native_handle.h>.
 *
 * Mesa's Vulkan headers reference native_handle_t when VK_USE_PLATFORM_ANDROID_KHR
 * is defined. We only need the type: the Zink build for apps never calls into
 * libcutils/gralloc (the ANativeWindow goes straight to VK_KHR_android_surface).
 */
#ifndef PROTONDROID_CUTILS_NATIVE_HANDLE_H
#define PROTONDROID_CUTILS_NATIVE_HANDLE_H

typedef struct native_handle
{
    int version;        /* sizeof(native_handle_t) */
    int numFds;         /* number of file-descriptors at &data[0] */
    int numInts;        /* number of ints at &data[numFds] */
    int data[0];        /* numFds + numInts ints */
} native_handle_t;

#endif
