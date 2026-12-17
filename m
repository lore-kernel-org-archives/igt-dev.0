Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DD9606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K9b7qyvi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA553113265;
	Thu, 17 Dec 2026 17:57:43 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4EF51132D5
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:51:19 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94b075c37beso232474185a.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 09:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797529879; x=1798134679;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1+pQevOBCLEGkIQ0s8nwhiw58zOPTshZyOKfAnhT0xM=;
 b=K9b7qyvidjdtfXKLCXMbQlPOK0Mw/Qp0+vbwHCrttbmnDqJC0uYfyGuc9VAmoX+GvN
 0Btfz3NwsO3wS5pOF1wFYMHM+ffLk/NObPAzwspJZRAN4rsUxgwtx+2VcvcZ7Fkq/hGW
 qO1bc87cPnw+D3IQOUBSetv62uHtX/2/pKMRZv998fFSu7zDj6XX888XirCkUYxYt7WP
 GYx+wa1vcqDeQiCKC4VlcOgEsNq3K5+hL1lQKwnp8F2xCZIYDpMuovbxMaHPikRNd4jn
 pNKI+Bf9hQzryODJ2560mJ24LRmC8nZgEhnCjohdWms6GSMtxj1xAYSLpJNQOdpDKD+/
 iapA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797529879; x=1798134679;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1+pQevOBCLEGkIQ0s8nwhiw58zOPTshZyOKfAnhT0xM=;
 b=Sm0FZbE6C2/i7CGPCZM9x4rc0fgbiAJM38V0zKwY1Iq6o7Yh33F3UD3Cbip77DI8Rp
 bCwi68DV8nKkVA8+0KZLaUh9f5U+6DYy04q5N/Qgt/sgtL9/1KG+TVD4fjvwWqpJX5qC
 VAmQHlZQxiLNpi3Xq+aqAeD71lruMLZblO27iJWSuBFJpET+MGrXc06A+B3X6VPREIoq
 WZYgz44KYCe5f0YasbgLfVHdvi86NXDGjGyUfO8Ly+dnR88ww/iN9fajUjO2XtVW6lR+
 JdauOGDqKFxsgAjXr6wl5+CpD8U8bQDBigynVD1N1RtRGi15fa/+afSzj5ZZtk/pcBuU
 8wgw==
X-Gm-Message-State: AB4q+uGwz8xijwKRb6bLvOlVp1+qceup/0MQBMQWUnw/Hu76b4busmBF
 2hQ80+V02Iac6ENeSlu/KbxDoKQrHuH8tbE5bzZHs+JfqXTgLyksBXembfTsJXl2QH0InNptjoT
 3YMgRtHiBO6nyUoSfKKguIBE81cz/DsCjg7z8bCiFjRlYaizJKR5hrYFPrlIvrT3MVLnRIMiPzx
 bT/8dNeku4wl3sHeLFY/9qTPT9nZ1Uk0yKuZzCWzFCZB8ADVEzJUxrq3kK59EjG+JXcLI=
X-Received: from qknqt19.prod.google.com ([2002:a05:620a:8a13:b0:94b:8f6:1555])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:a902:b0:949:8b84:289c with SMTP id
 af79cd13be357-94f13d27079mr355209585a.81.1797529878481; 
 Thu, 17 Dec 2026 09:51:18 -0800 (PST)
Date: Thu, 17 Dec 2026 12:50:54 -0500
In-Reply-To: <20261217175110.2726334-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217175110.2726334-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217175110.2726334-5-markyacoub@google.com>
Subject: [PATCH i-g-t 4/4] tests/kms_flip_tiling: Move to tests/ and allow
 non-Intel drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kms_flip_tiling only uses generic KMS UAPI and pipe CRC, and the
data.gen field populated via intel_get_drm_devid() is never read.

Move kms_flip_tiling from tests/intel/ to tests/ (and test_progs in
tests/meson.build), open the driver with DRIVER_ANY, remove the unused
data.gen field, and skip plane modifiers that IGT cannot allocate or
render via igt_fb_supported_modifier(). Name unnamed modifiers by their
hex value in dynamic subtest names so they stay unique on drivers whose
modifiers igt_fb_modifier_name() does not know.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/{intel => }/kms_flip_tiling.c | 29 ++++++++++++++++++++++++-----
 tests/meson.build                   |  2 +-
 2 files changed, 25 insertions(+), 6 deletions(-)
 rename tests/{intel => }/kms_flip_tiling.c (91%)

diff --git a/tests/intel/kms_flip_tiling.c b/tests/kms_flip_tiling.c
similarity index 91%
rename from tests/intel/kms_flip_tiling.c
rename to tests/kms_flip_tiling.c
index aac48e409..f71f9b070 100644
--- a/tests/intel/kms_flip_tiling.c
+++ b/tests/kms_flip_tiling.c
@@ -49,7 +49,6 @@ IGT_TEST_DESCRIPTION("Test page flips and tiling scenarios");
 typedef struct {
 	int drm_fd;
 	igt_display_t display;
-	int gen;
 	uint32_t testformat;
 	struct igt_fb fb[2];
 	struct igt_fb old_fb[2];
@@ -94,6 +93,18 @@ static bool is_basic_tiling_modifier(uint64_t mod)
 	       mod == I915_FORMAT_MOD_X_TILED;
 }
 
+/* Unnamed modifiers would all be "unknown" and collide in dynamic subtest names. */
+static const char *modifier_str(uint64_t modifier, char *buf, size_t len)
+{
+	const char *name = igt_fb_modifier_name(modifier);
+
+	if (strcmp(name, "unknown"))
+		return name;
+
+	snprintf(buf, len, "0x%" PRIx64, modifier);
+	return buf;
+}
+
 static uint64_t pageflip_timeout_us(drmModeModeInfo *mode)
 {
 	uint64_t timeout_ns;
@@ -224,8 +235,7 @@ igt_output_t *output;
 int igt_main()
 {
 	igt_fixture() {
-		data.drm_fd = drm_open_driver_master(DRIVER_INTEL | DRIVER_XE);
-		data.gen = intel_display_ver(intel_get_drm_devid(data.drm_fd));
+		data.drm_fd = drm_open_driver_master(DRIVER_ANY);
 
 		data.testformat = DRM_FORMAT_XRGB8888;
 
@@ -242,6 +252,7 @@ int igt_main()
 
 		for_each_crtc_with_valid_output(&data.display, crtc, output) {
 			uint64_t modifier[2];
+			char name[2][19];
 			igt_plane_t *plane;
 
 			igt_display_reset(&data.display);
@@ -256,8 +267,14 @@ int igt_main()
 
 			for_each_modifier_with_format(&plane->format_mods,
 						      data.testformat, modifier[0]) {
+				if (!igt_fb_supported_modifier(data.drm_fd, modifier[0]))
+					continue;
+
 				for_each_modifier_with_format(&plane->format_mods,
 							      data.testformat, modifier[1]) {
+					if (!igt_fb_supported_modifier(data.drm_fd, modifier[1]))
+						continue;
+
 					if (run_in_simulation &&
 					    (!is_basic_tiling_modifier(modifier[0]) ||
 					     !is_basic_tiling_modifier(modifier[1])))
@@ -266,8 +283,10 @@ int igt_main()
 					igt_dynamic_f("pipe-%s-%s-%s-to-%s",
 						      igt_crtc_name(crtc),
 						      igt_output_name(output),
-						      igt_fb_modifier_name(modifier[0]),
-						      igt_fb_modifier_name(modifier[1]))
+						      modifier_str(modifier[0], name[0],
+								   sizeof(name[0])),
+						      modifier_str(modifier[1], name[1],
+								   sizeof(name[1])))
 						test_flip_tiling(&data,
 								 crtc,
 								 output,
diff --git a/tests/meson.build b/tests/meson.build
index f543e955e..603d2b8b1 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -39,6 +39,7 @@ test_progs = [
 	'kms_feature_discovery',
 	'kms_flip',
 	'kms_flip_event_leak',
+	'kms_flip_tiling',
 	'kms_force_connector_basic',
 	'kms_getfb',
 	'kms_hdmi_inject',
@@ -262,7 +263,6 @@ intel_kms_progs = [
 	'kms_fbcon_fbt',
 	'kms_fence_pin_leak',
 	'kms_flip_scaled_crc',
-	'kms_flip_tiling',
 	'kms_frontbuffer_tracking',
 	'kms_hdmi_audio_bw',
 	'kms_joiner',
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

