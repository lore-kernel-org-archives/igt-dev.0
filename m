Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A839B606A325
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6H8HJYh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60E2A10E1D8;
	Sat, 12 Dec 2026 18:19:48 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 082BC10E272
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:13 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bc3442ac14so3655405e9.0
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098471; x=1797703271; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MtShXEMFRaGzB+gx3Bv1YRa501bmGwSVcIMwpN+NEcw=;
 b=e6H8HJYhnJQPAuY9/4N0QFB4Xm7yxFkdO+pflplWnAK/sJHnK7jysMEnEQ09VjZ5KP
 L0Iqu8GSm1oQU3EipXWQEWOyDDORAR3k3X35qlP/LOGHWnahIrEEn6sye0o7JKpqr4wS
 ZMcLNYKIo7cF6HDgOHYDNIQQ4RQhOYff9A+waq+7x3aArf0ygqGOZi+7S5HQpuxRg07j
 NkmNdmAAG/EXeG8qWuwz5D3OuXMrq4ddS0SYevZrZgxqlpPxwtCY++jwGUpNoB09OExq
 QosrhhKa29bC0pfvOIiKlXTChQ5c3vcq0/1Bx4PI+jmbQmMwcHuU2Y4nV77vsxWx8JNR
 ZgMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098471; x=1797703271;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MtShXEMFRaGzB+gx3Bv1YRa501bmGwSVcIMwpN+NEcw=;
 b=WeTa1Ks5AJA/vMDriH7NsrhyxcPj16oXVmvJvlWPhG/Hih/pfr54sUNjIQ2y9qaoEH
 iJYuy4ayBkT0Pva5ancMWVVnO2k8MLA9wJrEbZ04aOTxwm/m3qIhzpgMgC9NilxPQ2BN
 +fG5hTchUoy9m1xU0I5qbY4Stx5O6liErhIUAdVB48t2HOBRUGrs3v31X78DYkRvfhqC
 +Exqy0e48Zp+c+580HDclq3IdCGY/sK6Aqd3FmZBxEQF60uGny+OzgsADMmpjZJL4T4h
 aiG6ucIXLhF9uvp0ibkwm0yFCDb1YDSsLN0pMuQmYWldr4yWP4OvpwRR0olfV03q1w+v
 b10Q==
X-Gm-Message-State: APuU4Z8NLnIii3EqxDnzyznuIsF5cr5c9Ybu8PBaOpsebSnjbazqfexR
 wHT6Kkcnj1/D/eJTWpKUAsApRBXTFx06dLprYwZNnfi330gwVZ6xX2XepxD4lPjSjF0=
X-Gm-Gg: AZFdTZd0Yp2osppACtZ+OpcT2T6vIKqwqdq3/eyMw2elXLHXl2v7RXZOvHDZFnRmvoZ
 PGbF6M0YBzuqwkp8tbeCseCOc/z2EWlrLxLAQLnGnzy3lkLEwOktJA9TzwjhQ9iQBzrY1C3ral9
 uY8Jw/l6L5UF+XDiptS132dMOUvsTTfTe29/zdzFaH5B/zXLCtXpyKv4ydvQ4t7DBwhM3LV/JQl
 HQPQPyBHlZVzfpumw1eOHRHy6BFAbvJVgoLo+8kHKBzRZwjYhNJOrt1Wccm9UzK03x3Wro0oUHm
 w1eR22kBR/ouWBSM0SujM7uIZ+3V++6TXLzO0Oa9dfjm85hEmfWjG/mEpN7Q/A99+xJKlN6bYm6
 U4nfN67vvbjiFeQlmi/BgzDri3Hra0i9FSSDkBIi9pfuZjo4AA+imNTKmy9NO9SsA/6H02yJLf8
 cqEEHRAYpgmerC/B+5jeTXxXLnDoL7BYMyqg01TUxUUFR88cEEOe3zzmns6EUg2doMAJnJAqJcI
 G7FZFnX+QX1yYyrzxEPjaPCFqtj2VWl7GM2Cyn6ehojLhdeMYslACK/4VrK7ZcdXaO2I6qTc5jo
 Fo4OoL+5FBWd4dd2tSiOmc3vKIoCuydOOjEiMfYoOrZjTTREMzEju3Kdg7y8/BluspL/175iy4q
 37nEhnLtbqCRrBA==
X-Received: by 2002:a05:600d:82d0:b0:4a2:1612:6367 with SMTP id
 5b1f17b1804b1-4bc34d4f02dmr47851705e9.15.1797098471001; 
 Sat, 12 Dec 2026 10:01:11 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.01.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:01:10 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 19/20] lib: Convert display and hardware helper doc
 comments to gtk-doc format
Date: Sat, 12 Dec 2026 17:59:50 +0000
Message-ID: <20261212175952.61212-20-lmamrikishvili01@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
References: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some doc comments in igt_audio, igt_chamelium, igt_chamelium_stream,
igt_color, igt_dp, igt_eld, igt_pvr, igt_vmwgfx, igt_vrr,
intel_allocator, intel_aub, intel_cmds_info, intel_hwconfig_types,
intel_pat, intel_vram, vc4_packet and v3d_cl use the "name: text",
"name - text" or "struct name" layout, put the name on the "/**" line,
or have no symbol line at all. gtk-doc can't parse these and reports
"Symbol name not found at the start of the comment block" for them.
Convert them to the gtk-doc layout: symbol line, parameters or fields,
description, then Returns.

While at it:
- intel_aub.h: turn the Doxygen "@file" block into a SECTION block
- vc4_packet.h: the Doxygen "@{" group markers that gtk-doc reads as
  doc comments become plain "/*" comments

No functional changes. This removes all "Symbol name not found" warnings
for these files from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/igt_audio.c            | 22 ++++++++--
 lib/igt_chamelium.c        | 24 +++++++---
 lib/igt_chamelium.h        | 14 +++---
 lib/igt_chamelium_stream.c |  8 +++-
 lib/igt_color.c            |  4 +-
 lib/igt_dp.c               | 90 ++++++++++++++++++++++++--------------
 lib/igt_eld.c              | 29 +++++++++---
 lib/igt_pvr.c              |  2 +-
 lib/igt_vmwgfx.c           |  2 +-
 lib/igt_vmwgfx.h           |  9 ++--
 lib/igt_vrr.c              |  2 +
 lib/intel_allocator.c      |  3 ++
 lib/intel_aub.h            |  9 +++-
 lib/intel_cmds_info.h      |  4 +-
 lib/intel_hwconfig_types.h |  2 +-
 lib/intel_pat.c            | 24 +++++-----
 lib/intel_vram.c           | 12 ++---
 lib/v3d/v3d_cl.h           |  2 +
 lib/vc4_packet.h           |  4 +-
 19 files changed, 178 insertions(+), 88 deletions(-)

diff --git a/lib/igt_audio.c b/lib/igt_audio.c
index e0b1bafe1..a5f187f24 100644
--- a/lib/igt_audio.c
+++ b/lib/igt_audio.c
@@ -39,7 +39,10 @@
 #define CHANNELS_MAX 8
 #define SYNTHESIZE_AMPLITUDE 0.9
 #define SYNTHESIZE_ACCURACY 0.2
-/** MIN_FREQ: minimum frequency that audio_signal can generate.
+/**
+ * MIN_FREQ:
+ *
+ * Minimum frequency that audio_signal can generate.
  *
  * To make sure the audio signal doesn't contain noise, #audio_signal_detect
  * checks that low frequencies have a power lower than #NOISE_THRESHOLD.
@@ -225,7 +228,10 @@ static size_t audio_signal_count_freqs(struct audio_signal *signal, int channel)
 	return n;
 }
 
-/** audio_sanity_check:
+/**
+ * audio_sanity_check:
+ * @samples: The target buffer to fill
+ * @samples_len: The number of samples to fill
  *
  * Make sure our generated signal is not messed up. In particular, make sure
  * the maximum reaches a reasonable value but doesn't exceed our
@@ -323,6 +329,13 @@ static double hann_window(double v, size_t i, size_t N)
 }
 
 /**
+ * audio_signal_detect:
+ * @signal: The target signal structure
+ * @sampling_rate: The sampling rate to use for the signal
+ * @channel: The channel to add this frequency to, or -1 to add it to all
+ * @samples: The source buffer
+ * @samples_len: The number of samples in the source buffer
+ *
  * Checks that frequencies specified in signal, and only those, are included
  * in the input data.
  *
@@ -493,8 +506,9 @@ bool audio_signal_detect(struct audio_signal *signal, int sampling_rate,
 }
 
 /**
- * audio_extract_channel_s32_le: extracts a single channel from a multi-channel
- * S32_LE input buffer.
+ * audio_extract_channel_s32_le:
+ *
+ * extracts a single channel from a multi-channel S32_LE input buffer.
  *
  * If dst_cap is zero, no copy is performed. This can be used to compute the
  * minimum required capacity.
diff --git a/lib/igt_chamelium.c b/lib/igt_chamelium.c
index cb240a7df..276b87169 100644
--- a/lib/igt_chamelium.c
+++ b/lib/igt_chamelium.c
@@ -973,7 +973,11 @@ struct chamelium_edid *chamelium_new_edid(struct chamelium *chamelium,
 }
 
 /**
- * chamelium_port_tag_edid: tag the EDID with the provided Chamelium port.
+ * chamelium_port_tag_edid:
+ * @port: the Chamelium port
+ * @edid: the Chamelium EDID
+ *
+ * Tag the EDID with the provided Chamelium port.
  */
 static void chamelium_port_tag_edid(struct chamelium_port *port,
 				    struct edid *edid)
@@ -992,7 +996,7 @@ static void chamelium_port_tag_edid(struct chamelium_port *port,
 }
 
 /**
- * chamelium_edid_get_raw: get the raw EDID
+ * chamelium_edid_get_raw:
  * @edid: the Chamelium EDID
  * @port: the Chamelium port
  *
@@ -1019,7 +1023,7 @@ const struct edid *chamelium_edid_get_raw(struct chamelium_edid *edid,
 }
 
 /**
- * chamelium_edid_get_editable_raw: get the raw EDID which can be edited later.
+ * chamelium_edid_get_editable_raw:
  * @edid: the Chamelium EDID
  * @port: the Chamelium port
  *
@@ -1199,7 +1203,11 @@ void chamelium_port_get_resolution(struct chamelium *chamelium,
 	xmlrpc_DECREF(res);
 }
 
-/** chamelium_supports_method: checks if the Chamelium board supports a method.
+/**
+ * chamelium_supports_method:
+ * @chamelium: The Chamelium instance to use
+ *
+ * Checks if the Chamelium board supports a method.
  *
  * Note: this actually tries to call the method.
  *
@@ -2463,7 +2471,10 @@ static bool chamelium_has_video_support(struct chamelium *chamelium,
 }
 
 /**
- * chamelium_get_video_ports: retrieve a list of video port IDs
+ * chamelium_get_video_ports:
+ * @chamelium: The Chamelium instance to use
+ *
+ * Retrieve a list of video port IDs.
  *
  * Returns: the number of video port IDs
  */
@@ -2769,7 +2780,8 @@ static void selective_sort_ports(struct chamelium_port *ports) {
 }
 
 /**
- * chamelium_autodiscover: automagically discover the Chamelium port mapping
+ * chamelium_autodiscover:
+ * @chamelium: The Chamelium instance to use
  *
  * The Chamelium API uses port IDs wheras the Device Under Test uses DRM
  * connectors. We need to know which Chamelium port is plugged to a given DRM
diff --git a/lib/igt_chamelium.h b/lib/igt_chamelium.h
index b5d13ddc8..fc3128222 100644
--- a/lib/igt_chamelium.h
+++ b/lib/igt_chamelium.h
@@ -84,7 +84,9 @@ struct chamelium_infoframe {
 };
 
 /**
- * CHAMELIUM_MAX_PORTS: the maximum number of ports supported by igt_chamelium.
+ * CHAMELIUM_MAX_PORTS:
+ *
+ * The maximum number of ports supported by igt_chamelium.
  *
  * On V2: 1 VGA, 1 HDMI and 2 DisplayPort ports.
  * On V3: 2 HDMI and 2 DisplayPort ports.
@@ -92,14 +94,16 @@ struct chamelium_infoframe {
 #define CHAMELIUM_MAX_PORTS 4
 
 /**
- * CHAMELIUM_DEFAULT_EDID: provide this ID to #chamelium_port_set_edid to use
- * the default EDID.
+ * CHAMELIUM_DEFAULT_EDID:
+ *
+ * Provide this ID to #chamelium_port_set_edid to use the default EDID.
  */
 #define CHAMELIUM_DEFAULT_EDID 0
 
 /**
- * CHAMELIUM_MAX_AUDIO_CHANNELS: the maximum number of audio capture channels
- * supported by Chamelium.
+ * CHAMELIUM_MAX_AUDIO_CHANNELS:
+ *
+ * The maximum number of audio capture channels supported by Chamelium.
  */
 #define CHAMELIUM_MAX_AUDIO_CHANNELS 8
 
diff --git a/lib/igt_chamelium_stream.c b/lib/igt_chamelium_stream.c
index 062feca26..615428535 100644
--- a/lib/igt_chamelium_stream.c
+++ b/lib/igt_chamelium_stream.c
@@ -104,6 +104,9 @@ static const char *stream_error_str(enum stream_error err)
 }
 
 /**
+ * parse_url_host:
+ * @url: The Chamelium URL specified in the configuration file
+ *
  * The Chamelium URL is specified in the configuration file. We need to extract
  * the host to connect to the stream server.
  */
@@ -267,7 +270,10 @@ static bool read_and_discard(int fd, size_t len)
 	return true;
 }
 
-/** Read a message header from the socket.
+/**
+ * chamelium_stream_read_header:
+ *
+ * Read a message header from the socket.
  *
  * The header is laid out as follows:
  * - u16: message type
diff --git a/lib/igt_color.c b/lib/igt_color.c
index 582fc6c0c..66f9ab0f0 100644
--- a/lib/igt_color.c
+++ b/lib/igt_color.c
@@ -261,7 +261,7 @@ void igt_color_multiply_inv_125(igt_pixel_t *pixel)
 }
 
 /**
- * igt_color_extract_yuv_pixel - Extract raw Y, U, V values from YUV buffer
+ * igt_color_extract_yuv_pixel:
  * @fb: framebuffer
  * @x: x coordinate
  * @y: y coordinate
@@ -300,7 +300,7 @@ igt_color_extract_yuv_pixel(igt_fb_t *fb, int x, int y,
 }
 
 /**
- * igt_color_yuv_to_pixel - Convert raw Y, U, V values to normalized pixel
+ * igt_color_yuv_to_pixel:
  * @drm_format: YUV format (NV12 or P010)
  * @raw_y: raw Y value
  * @raw_u: raw U value
diff --git a/lib/igt_dp.c b/lib/igt_dp.c
index a7d9f1e77..15fedeb44 100644
--- a/lib/igt_dp.c
+++ b/lib/igt_dp.c
@@ -21,10 +21,12 @@
 #include "igt_dp.h"
 
 /**
- * igt_dp_get_current_link_rate: Get current link rate on a display port
+ * igt_dp_get_current_link_rate:
  * @drm_fd: DRM file descriptor
  * @output: igt_output_t object representing the display port
  *
+ * Get current link rate on a display port.
+ *
  * Returns:
  * The current link rate in kb/s, or a negative error code on failure.
  */
@@ -42,10 +44,12 @@ int igt_dp_get_current_link_rate(int drm_fd, igt_output_t *output)
 }
 
 /**
- * igt_dp_get_current_lane_count: Get current lane count on a display port
+ * igt_dp_get_current_lane_count:
  * @drm_fd: DRM file descriptor
  * @output: igt_output_t object representing the display port
  *
+ * Get current lane count on a display port.
+ *
  * Returns:
  * The number of active lanes, or a negative error code on failure.
  */
@@ -59,9 +63,11 @@ int igt_dp_get_current_lane_count(int drm_fd, igt_output_t *output)
 }
 
 /**
- * igt_dp_get_max_link_rate: Get maximum link rate on a display port
- * @drm_fd:		DRM file descriptor
- * @output:		igt_output_t object representing the display port
+ * igt_dp_get_max_link_rate:
+ * @drm_fd: DRM file descriptor
+ * @output: igt_output_t object representing the display port
+ *
+ * Get maximum link rate on a display port.
  *
  * Returns:
  * The maximum link rate in kb/s, or a negative error code on failure.
@@ -80,10 +86,12 @@ int igt_dp_get_max_link_rate(int drm_fd, igt_output_t *output)
 }
 
 /**
- * igt_dp_get_max_supported_rate: Get maximum supported link rate on a display port
+ * igt_dp_get_max_supported_rate:
  * @drm_fd: DRM file descriptor
  * @output: igt_output_t object representing the display port
  *
+ * Get maximum supported link rate on a display port.
+ *
  * Returns:
  * The maximum supported link rate in kb/s, or a negative error code on failure.
  */
@@ -101,10 +109,12 @@ int igt_dp_get_max_supported_rate(int drm_fd, igt_output_t *output)
 }
 
 /**
- * igt_dp_get_max_lane_count: Get maximum lane count on a display port
+ * igt_dp_get_max_lane_count:
  * @drm_fd: DRM file descriptor
  * @output: igt_output_t object representing the display port
  *
+ * Get maximum lane count on a display port.
+ *
  * Returns:
  * The maximum number of lanes, or a negative error code on failure.
  */
@@ -118,10 +128,12 @@ int igt_dp_get_max_lane_count(int drm_fd, igt_output_t *output)
 }
 
 /**
- * igt_dp_force_link_retrain: Force link retraining on a display port
- * @drm_fd:		DRM file descriptor
- * @output:		igt_output_t object representing the display port
- * @retrain_count:	Number of times to retrain the link
+ * igt_dp_force_link_retrain:
+ * @drm_fd: DRM file descriptor
+ * @output: igt_output_t object representing the display port
+ * @retrain_count: Number of times to retrain the link
+ *
+ * Force link retraining on a display port.
  */
 void igt_dp_force_link_retrain(int drm_fd, igt_output_t *output, int retrain_count)
 {
@@ -134,9 +146,11 @@ void igt_dp_force_link_retrain(int drm_fd, igt_output_t *output, int retrain_cou
 }
 
 /**
- * igt_dp_get_pending_retrain: Get pending link retrain count
- * @drm_fd:		DRM file descriptor
- * @output:		igt_output_t object representing the display port
+ * igt_dp_get_pending_retrain:
+ * @drm_fd: DRM file descriptor
+ * @output: igt_output_t object representing the display port
+ *
+ * Get pending link retrain count.
  *
  * Returns:
  * The number of pending retrain operations, or a negative error code on failure.
@@ -151,9 +165,11 @@ int igt_dp_get_pending_retrain(int drm_fd, igt_output_t *output)
 }
 
 /**
- * igt_dp_wait_pending_retrain: Wait for pending link retrain operations to complete
- * @drm_fd:		DRM file descriptor
- * @output:		igt_output_t object representing the display port
+ * igt_dp_wait_pending_retrain:
+ * @drm_fd: DRM file descriptor
+ * @output: igt_output_t object representing the display port
+ *
+ * Wait for pending link retrain operations to complete.
  *
  * This function waits for any pending link retrain operations to complete on the
  * specified display port. It polls the debugfs interface for the pending retrain
@@ -181,10 +197,12 @@ void igt_dp_wait_pending_retrain(int drm_fd, igt_output_t *output)
 }
 
 /**
- * igt_dp_aux_open: Open the AUX channel device of a display port
+ * igt_dp_aux_open:
  * @drm_fd: DRM file descriptor
  * @output: igt_output_t object representing the display port
  *
+ * Open the AUX channel device of a display port
+ *
  * The AUX channel of a connector is exposed as a character device when the
  * kernel is built with CONFIG_DRM_DISPLAY_DP_AUX_CHARDEV. The device is
  * parented to the connector, so it is the connector's own sysfs directory
@@ -242,11 +260,13 @@ int igt_dp_aux_open(int drm_fd, igt_output_t *output)
 }
 
 /**
- * igt_dp_dpcd_read: Read from the DPCD of a display port
- * @aux_fd:	AUX channel device file descriptor from igt_dp_aux_open()
- * @offset:	DPCD offset to read from
- * @buf:	Buffer to read into
- * @size:	Number of bytes to read
+ * igt_dp_dpcd_read:
+ * @aux_fd: AUX channel device file descriptor from igt_dp_aux_open()
+ * @offset: DPCD offset to read from
+ * @buf: Buffer to read into
+ * @size: Number of bytes to read
+ *
+ * Read from the DPCD of a display port.
  *
  * Returns:
  * The number of bytes read, or a negative error code on failure.
@@ -263,11 +283,13 @@ int igt_dp_dpcd_read(int aux_fd, unsigned int offset, void *buf, size_t size)
 }
 
 /**
- * igt_dp_dpcd_read_byte: Read a single byte from the DPCD of a display port
- * @aux_fd:	AUX channel device file descriptor from igt_dp_aux_open()
- * @offset:	DPCD offset to read from
+ * igt_dp_dpcd_read_byte:
+ * @aux_fd: AUX channel device file descriptor from igt_dp_aux_open()
+ * @offset: DPCD offset to read from
  * @val:	Location to store the value read
  *
+ * Read a single byte from the DPCD of a display port.
+ *
  * Returns:
  * 0 on success, or a negative error code on failure.
  */
@@ -307,9 +329,11 @@ static uint8_t dpcd_lane_status(const uint8_t link_status[DPCD_LINK_STATUS_SIZE]
 }
 
 /**
- * igt_dp_channel_coding_ok: Check the channel coding the sink was told to use
- * @aux_fd:	AUX channel device file descriptor from igt_dp_aux_open()
- * @uhbr:	Whether 128b/132b is expected
+ * igt_dp_channel_coding_ok:
+ * @aux_fd: AUX channel device file descriptor from igt_dp_aux_open()
+ * @uhbr: Whether 128b/132b is expected
+ *
+ * Check the channel coding the sink was told to use.
  *
  * Read MAIN_LINK_CHANNEL_CODING_SET and check that it selects the encoding the
  * link rate implies. This is the only direct evidence that the coding a UHBR
@@ -333,10 +357,12 @@ int igt_dp_channel_coding_ok(int aux_fd, bool uhbr)
 }
 
 /**
- * igt_dp_link_status_ok: Check the sink considers the link trained
- * @aux_fd:	AUX channel device file descriptor from igt_dp_aux_open()
+ * igt_dp_link_status_ok:
+ * @aux_fd: AUX channel device file descriptor from igt_dp_aux_open()
  * @lane_count:	Number of lanes in use
- * @uhbr:	Whether the link runs at a UHBR rate, i.e. uses 128b/132b
+ * @uhbr: Whether the link runs at a UHBR rate, i.e. uses 128b/132b
+ *
+ * Check the sink considers the link trained.
  *
  * Read the link status block at DP_LANE0_1_STATUS and check that every lane in
  * use is locked and the lanes are aligned.
diff --git a/lib/igt_eld.c b/lib/igt_eld.c
index d0698f6ad..58676e19c 100644
--- a/lib/igt_eld.c
+++ b/lib/igt_eld.c
@@ -51,6 +51,8 @@
 #define ELD_SUPPORTED_INTERVAL_MS 100
 
 /**
+ * parse_sad_coding_type:
+ *
  * EDID-Like Data (ELD) is metadata parsed and exposed by ALSA for HDMI and
  * DisplayPort connectors supporting audio. This includes the monitor name and
  * the supported audio parameters (formats, sampling rates, sample sizes and so
@@ -59,7 +61,6 @@
  * Audio parameters come from Short Audio Descriptors (SAD) blocks in the
  * EDID. Enumerations from igt_edid are used since they are the same.
  */
-
 static enum cea_sad_format parse_sad_coding_type(const char *value)
 {
 	if (strcmp(value, "LPCM") == 0)
@@ -142,7 +143,10 @@ static bool parse_sad_field(struct eld_sad *sad, const char *key, char *value)
 	return true;
 }
 
-/** eld_parse_entry: parse an ELD entry
+/**
+ * eld_parse_entry:
+ *
+ * Parse an ELD entry.
  *
  * Here is an example of an ELD entry:
  *
@@ -286,8 +290,12 @@ bool eld_get_igt(struct eld_entry *eld)
 	return false;
 }
 
-/** eld_has_igt: check whether ALSA has detected the audio-capable IGT EDID by
- * parsing ELD entries */
+/**
+ * eld_has_igt:
+ *
+ * check whether ALSA has detected the audio-capable IGT EDID by
+ * parsing ELD entries
+ */
 bool eld_has_igt(void)
 {
 	struct eld_entry eld;
@@ -312,8 +320,11 @@ static bool eld_has_nodes(void)
 	return has_elds;
 }
 
-/** eld_is_supported: check whether the ALSA procfs is enabled, audio cards
- * are found and ELDs are supported.
+/**
+ * eld_is_supported:
+ *
+ * Check whether the ALSA procfs is enabled, audio cards are found and
+ * ELDs are supported.
  *
  * The eld# nodes are created asynchronously by the HDA HDMI codec, so poll
  * for a bounded amount of time before giving up to avoid spurious skips. */
@@ -334,7 +345,11 @@ bool eld_is_supported(void)
 #define MONITOR_NAME_OFFSET 20
 #define MONITOR_NAME_MAX_SIZE 16
 
-/** eld_is_igt: check whether the ELD blob comes from an IGT EDID */
+/**
+ * eld_is_igt:
+ *
+ * Check whether the ELD blob comes from an IGT EDID.
+ */
 bool eld_is_igt(const char *eld, size_t eld_size)
 {
 	char name[MONITOR_NAME_MAX_SIZE + 1];
diff --git a/lib/igt_pvr.c b/lib/igt_pvr.c
index 9e88b2e41..b6f96a68f 100644
--- a/lib/igt_pvr.c
+++ b/lib/igt_pvr.c
@@ -572,7 +572,7 @@ static uint64_t allocate_from_heap(uint32_t heap_index, uint64_t size)
 #define MAX_ALLOCATIONS 1024
 
 /**
- * struct igt_pvr_allocations:
+ * igt_pvr_allocations:
  * @allocations: Array of allocations.
  * @count: Number of allocations.
  *
diff --git a/lib/igt_vmwgfx.c b/lib/igt_vmwgfx.c
index 6d021045a..6f72968de 100644
--- a/lib/igt_vmwgfx.c
+++ b/lib/igt_vmwgfx.c
@@ -1400,7 +1400,7 @@ static void draw_triangle_2d(cairo_t *cr, int width, int height)
 }
 
 
-/**
+/*
  * Tests if mob can be used without invoking 3d commands.
  */
 void vmw_triangle_test_2d(int fd, struct vmw_mob *mob, const uint32 width,
diff --git a/lib/igt_vmwgfx.h b/lib/igt_vmwgfx.h
index bfc591128..16e37a460 100644
--- a/lib/igt_vmwgfx.h
+++ b/lib/igt_vmwgfx.h
@@ -47,8 +47,7 @@ enum vmw_svga_device_node {
 };
 
 /**
- * struct vmw_execbuf
- *
+ * vmw_execbuf:
  * @drm_fd: the direct rendering manager file descriptor.
  * @cid: the command id
  * @buffer: the buffer which contains the commands
@@ -66,8 +65,7 @@ struct vmw_execbuf {
 };
 
 /**
- * struct vmw_mob
- *
+ * vmw_mob:
  * @handle: the handle for the mob
  * @map_handle: the handle for mapping
  * @data: the data inside the mob
@@ -85,8 +83,7 @@ struct vmw_mob {
 };
 
 /**
- * struct vmw_surface
- *
+ * vmw_surface:
  * @base: the surface rep for the buffer ioctl
  * @mob: the mob which hold the data for the buffer
  *
diff --git a/lib/igt_vrr.c b/lib/igt_vrr.c
index 16c229db5..a927846d8 100644
--- a/lib/igt_vrr.c
+++ b/lib/igt_vrr.c
@@ -9,6 +9,8 @@
 #include "igt_sysfs.h"
 
 /**
+ * igt_vrr_standard_video_timing_fps:
+ *
  * Integer refresh rates that sinks advertise as standard video timings, and
  * for which a fractional (rate * 1000/1001) counterpart is also defined:
  *
diff --git a/lib/intel_allocator.c b/lib/intel_allocator.c
index 859b53088..70ac98a49 100644
--- a/lib/intel_allocator.c
+++ b/lib/intel_allocator.c
@@ -257,8 +257,11 @@ static struct allocator *__allocator_find(int fd, uint32_t ctx, uint32_t vm)
 }
 
 /**
+ * system_supports_sysvipc:
+ *
  * Checks if the current system supports SYSVIPC by verifying the existence and accessibility
  * of the /proc/sysvipc directory.
+ *
  * Returns: true if accessible for read and write, false otherwise.
  */
 static bool system_supports_sysvipc(void)
diff --git a/lib/intel_aub.h b/lib/intel_aub.h
index 22f23968b..0a83c6faa 100644
--- a/lib/intel_aub.h
+++ b/lib/intel_aub.h
@@ -25,7 +25,8 @@
  *
  */
 
-/** @file intel_aub.h
+/**
+ * SECTION:intel_aub
  *
  * The AUB file is a file format used by Intel's internal simulation
  * and other validation tools.  It can be used at various levels by a
@@ -123,6 +124,8 @@
 #define AUB_MEM_TRACE_MEMORY_ADDRESS_SPACE_GGTT_ENTRY	(4 << 28)
 
 /**
+ * ENCODE_SS_TYPE:
+ *
  * aub_state_struct_type enum values are encoded with the top 16 bits
  * representing the type to be delivered to the .aub file, and the bottom 16
  * bits representing the subtype.  This macro performs the encoding.
@@ -158,6 +161,8 @@ enum aub_state_struct_type {
 #undef ENCODE_SS_TYPE
 
 /**
+ * AUB_TRACE_TYPE:
+ *
  * Decode a aub_state_struct_type value to determine the type that should be
  * stored in the .aub file.
  */
@@ -167,6 +172,8 @@ static inline uint32_t AUB_TRACE_TYPE(enum aub_state_struct_type ss_type)
 }
 
 /**
+ * AUB_TRACE_SUBTYPE:
+ *
  * Decode a state_struct_type value to determine the subtype that should be
  * stored in the .aub file.
  */
diff --git a/lib/intel_cmds_info.h b/lib/intel_cmds_info.h
index 17f60ce91..7d5965aaa 100644
--- a/lib/intel_cmds_info.h
+++ b/lib/intel_cmds_info.h
@@ -20,7 +20,7 @@ enum blt_tiling_type {
 };
 
 /**
- * enum blt_memop_type - memory operation type for mem-copy and mem-set.
+ * blt_memop_type:
  *
  * Mem-copy and mem-set support two types of object copy/fill -
  * linear (1D buffer) and matrix (2D buffer).
@@ -31,7 +31,7 @@ enum blt_memop_type {
 };
 
 /**
- * enum blt_memop_mode - memory operation mode mem-copy.
+ * blt_memop_mode:
  *
  * Mem-copy with linear type supports mode operation in bytes or pages
  * (page is 256B chunk).
diff --git a/lib/intel_hwconfig_types.h b/lib/intel_hwconfig_types.h
index b5d9f1c9e..e8c40164c 100644
--- a/lib/intel_hwconfig_types.h
+++ b/lib/intel_hwconfig_types.h
@@ -9,7 +9,7 @@
 #include "intel_chipset.h"
 
 /**
- * enum intel_hwconfig - Global definition of hwconfig table attributes
+ * intel_hwconfig:
  *
  * Intel devices provide a KLV (Key/Length/Value) table containing
  * the static hardware configuration for that platform.
diff --git a/lib/intel_pat.c b/lib/intel_pat.c
index 9d5ba6a46..e361f2216 100644
--- a/lib/intel_pat.c
+++ b/lib/intel_pat.c
@@ -15,13 +15,13 @@ enum xe_pat_config {
 };
 
 /**
- * xe_get_pat_sw_config - Helper to read PAT (Page Attribute Table) software configuration
- * from debugfs
- *
+ * xe_get_pat_sw_config:
  * @drm_fd: DRM device fd to use with igt_debugfs_open
  * @xe_pat_cache: Pointer to a struct that will receive the parsed PAT configuration
  * @gt: gt id number
  *
+ * Helper to read PAT (Page Attribute Table) software configuration from debugfs.
+ *
  * Returns: The number of PAT entries successfully read on success, or a negative error
  *          code on failure
  */
@@ -117,13 +117,13 @@ static int32_t xe_get_pat_config(struct xe_device *xe_dev, struct intel_pat_cach
 }
 
 /**
- * xe_get_pat_sw_config - Helper to read PAT (Page Attribute Table) software configuration
- * from debugfs
- *
+ * xe_get_pat_sw_config:
  * @drm_fd: DRM device fd to use with igt_debugfs_open
  * @xe_pat_cache: Pointer to a struct that will receive the parsed PAT configuration
  * @gt: gt id number
  *
+ * Helper to read PAT (Page Attribute Table) software configuration from debugfs.
+ *
  * Returns: The number of PAT entries successfully read on success, or a negative error
  *          code on failure
  */
@@ -135,13 +135,14 @@ int32_t xe_get_pat_sw_config(int drm_fd, struct intel_pat_cache *xe_pat_cache, i
 }
 
 /**
- * xe_get_pat_hw_config - Helper to read PAT (Page Attribute Table)
- * configuration programmed in PAT registers from debugfs.
- *
+ * xe_get_pat_hw_config:
  * @drm_fd: DRM device fd to use with igt_debugfs_open
  * @xe_pat_cache: Pointer to a struct that will receive the parsed PAT configuration
  * @gt: gt id number
  *
+ * Helper to read PAT (Page Attribute Table) configuration programmed in PAT registers
+ * from debugfs.
+ *
  * Returns: The number of PAT entries successfully read on success, or a negative error
  *          code on failure
  */
@@ -318,10 +319,11 @@ uint8_t intel_get_pat_idx_uc_comp(int fd)
 }
 
 /**
- * intel_has_pat_wt - Check whether the platform has a write-through PAT index
- *
+ * intel_has_pat_wt:
  * @fd: DRM device fd
  *
+ * Check whether the platform has a write-through PAT index.
+ *
  * Platforms with no write-through entry in their PAT table report the UC
  * index for XE_CACHE_WT, so a WT index which aliases UC means there is no
  * write-through mode to exercise. Deriving this from the PAT config rather
diff --git a/lib/intel_vram.c b/lib/intel_vram.c
index 6b555825e..3ad665a6f 100644
--- a/lib/intel_vram.c
+++ b/lib/intel_vram.c
@@ -33,7 +33,7 @@ static int intel_vram_open_bar(int pf_fd, unsigned int vf_num, int mode)
 }
 
 /**
- * intel_vram_bar_size - Get the size of the VRAM BAR
+ * intel_vram_bar_size:
  * @pf_fd: PF device file descriptor
  * @vf_num: VF number (1-based), or 0 for the PF
  * @size: pointer to store VRAM BAR size
@@ -66,7 +66,7 @@ int intel_vram_bar_size(int pf_fd, unsigned int vf_num, uint64_t *size)
 }
 
 /**
- * intel_vram_mmap - Map VRAM BAR region
+ * intel_vram_mmap:
  * @pf_fd: PF device file descriptor
  * @vf_num: VF number (1-based), or 0 for the PF
  * @offset: Offset (in bytes) within the BAR to begin the mapping
@@ -122,7 +122,7 @@ end:
 }
 
 /**
- * intel_vram_munmap - Unmap previously mapped VRAM region
+ * intel_vram_munmap:
  * @m: Pointer to a vram_mapping struct representing the mapped region
  *
  * Unmaps the user-space memory region previously mapped by intel_vram_mmap().
@@ -141,7 +141,7 @@ int intel_vram_munmap(struct vram_mapping *m)
 }
 
 /**
- * intel_vram_read8 - Read 8-bit value from a mapped VRAM region
+ * intel_vram_read8:
  * @m: Pointer to a vram_mapping struct representing the mapped region
  * @offset: Offset (in bytes) to read from
  *
@@ -157,7 +157,7 @@ uint8_t intel_vram_read8(const struct vram_mapping *m, size_t offset)
 }
 
 /**
- * intel_vram_write8 - Write 8-bit value to a mapped VRAM region
+ * intel_vram_write8:
  * @m: Pointer to a vram_mapping struct representing the mapped region
  * @offset: Offset (in bytes) to write to
  * @value: The 8-bit value to write
@@ -172,7 +172,7 @@ void intel_vram_write8(const struct vram_mapping *m, size_t offset, uint8_t valu
 }
 
 /**
- * intel_vram_write_readback8 - Write and then read back an 8-bit value
+ * intel_vram_write_readback8:
  * @m: Pointer to a vram_mapping struct representing the mapped region
  * @offset: Offset (in bytes) to write to and read from
  * @value: The 8-bit value to write
diff --git a/lib/v3d/v3d_cl.h b/lib/v3d/v3d_cl.h
index ff7e396fe..04db2a67d 100644
--- a/lib/v3d/v3d_cl.h
+++ b/lib/v3d/v3d_cl.h
@@ -10,6 +10,8 @@
 #include "igt_v3d.h"
 
 /**
+ * v3d_cl_out:
+ *
  * Undefined structure, used for typechecking that you're passing the pointers
  * to these functions correctly.
  */
diff --git a/lib/vc4_packet.h b/lib/vc4_packet.h
index e18e0bdf6..195cb9976 100644
--- a/lib/vc4_packet.h
+++ b/lib/vc4_packet.h
@@ -134,7 +134,7 @@ enum vc4_packet {
 
 #define VC4_GET_FIELD(word, field) (((word)  & field ## _MASK) >> field ## _SHIFT)
 
-/** @{
+/* @{
  * Bits used by packets like VC4_PACKET_STORE_TILE_BUFFER_GENERAL and
  * VC4_PACKET_TILE_RENDERING_MODE_CONFIG.
 */
@@ -143,7 +143,7 @@ enum vc4_packet {
 #define VC4_TILING_FORMAT_LT        2
 /** @} */
 
-/** @{
+/* @{
  *
  * low bits of VC4_PACKET_STORE_FULL_RES_TILE_BUFFER and
  * VC4_PACKET_LOAD_FULL_RES_TILE_BUFFER.
-- 
2.53.0

