/*
 * Copyright (C) 2024 The LineageOS Project
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <media/stagefright/MediaMuxer.h>
#include <media/stagefright/MediaMuxerBase.h>

extern "C" android::MediaMuxer* _ZN7android10MediaMuxer6createEiNS_14MediaMuxerBase12OutputFormatE(
        int fd, android::MediaMuxerBase::OutputFormat format) {
    return new android::MediaMuxer(fd, format);
}
