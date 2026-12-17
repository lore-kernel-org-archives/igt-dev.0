Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091B0606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fV1fNzGq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A882010F0C8;
	Thu, 17 Dec 2026 22:02:58 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6291E10F0AD
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797544669;
 bh=HAc4hKFIuSDzwPSWLmzOijRNBSgYBzT36K7Gcq2BX/M=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=fV1fNzGqa7PvGMXVOCR2Drbqfa3/A3mVtguBOMkZqz5NsdOgustEYYtVsD846pHYG
 yE4dmOO6HmsiZ0qXb4J4zXqgfMVaMwP8jBYJ9iHAUfB/XMf1BXhvNKi2Hj33mU/QeY
 /v/b7jFlp8lqgD6K8WBh51nqQYdXtxMTSRX5o6V4GKwplKyI9jA1MtgKZthj7KaE/p
 RveQIG7ZrFreJnIZtwL22Q94oshmZzEFNPNa7/oH05C/frREik2zXUbEtXMt7xO/ig
 k7k/tDjBnQFjLSjQniXsAjwLNhhEFrze8eq5lA5a5la0aDltXzdI7cJFtezVlvh15v
 ODCLcagTbLDcA==
Received: from vileplume (unknown [100.64.0.123])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: simonz)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 1C76D17E116D;
 Thu, 17 Dec 2026 22:57:49 +0100 (CET)
From: simon.zeni@collabora.com
To: igt-dev@lists.freedesktop.org
Cc: Simon Zeni <simon.zeni@collabora.com>
Subject: [PATCH i-g-t 7/7] tests/kms_writeback: cleanup duplicated XRGB2101010
 test cases
Date: Thu, 17 Dec 2026 16:54:35 -0500
Message-ID: <20261217215722.171879-8-simon.zeni@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217215722.171879-1-simon.zeni@collabora.com>
References: <20261217215722.171879-1-simon.zeni@collabora.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Zeni <simon.zeni@collabora.com>

With the previous commit enabling the regular test cases on all available formats supported by
the writeback connector, this commit cleans up the duplicated cases for the specific format
XRGB2101010, which is now covered in the generic case. And the `check_writeback_config` function
now verifies all fourcc formats to pick the output.

Signed-off-by: Simon Zeni <simon.zeni@collabora.com>
---
 tests/kms_writeback.c | 95 ++++++++++---------------------------------
 1 file changed, 21 insertions(+), 74 deletions(-)

diff --git a/tests/kms_writeback.c b/tests/kms_writeback.c
index 268836f04..96946def4 100644
--- a/tests/kms_writeback.c
+++ b/tests/kms_writeback.c
@@ -45,15 +45,9 @@
 #include "sw_sync.h"
 
 /**
- * SUBTEST: writeback-check-output-XRGB2101010
- * Description: Check XRGB2101010 writeback output with CRC validation
- *
  * SUBTEST: writeback-check-output
  * Description: Check writeback output with CRC validation
  *
- * SUBTEST: writeback-fb-id-XRGB2101010
- * Description: Validate WRITEBACK_FB_ID with valid and invalid options
- *
  * SUBTEST: writeback-fb-id
  * Description: Validate WRITEBACK_FB_ID with valid and invalid options
  *
@@ -80,49 +74,49 @@ typedef struct {
 	bool dump_check;
 	bool wb_fmt;
 	uint32_t format;
-	uint64_t supported_colors;
 	int mode_index;
 	drmModeModeInfo user_mode;
 } data_t;
 
 static data_t data;
 
-enum {
-	XRGB8888 = 1 << 0,
-	XRGB2101010 = 1 << 1,
-};
-
 static bool check_writeback_config(igt_display_t *display, igt_output_t *output,
 				    drmModeModeInfo override_mode)
 {
 	igt_fb_t input_fb, output_fb;
 	igt_plane_t *plane;
+	drmModePropertyBlobRes *formats_blob;
+	uint32_t *formats, formats_len;
 	uint64_t modifier = DRM_FORMAT_MOD_LINEAR;
 	int width, height, ret;
-	uint16_t i;
-
-	const uint32_t fourcc[] = {
-		DRM_FORMAT_XRGB8888,
-		DRM_FORMAT_XRGB2101010,
-	};
+	uint32_t i;
+	bool valid = true;
 
 	igt_output_override_mode(output, &override_mode);
 
+	formats_blob = igt_get_writeback_formats_blob(output);
+	if (!formats_blob)
+		return false;
+
+	formats = formats_blob->data;
+	formats_len = formats_blob->length / sizeof(formats[0]);
 	width = override_mode.hdisplay;
 	height = override_mode.vdisplay;
 
-	for (i = 0; i < sizeof(fourcc) / sizeof(uint32_t); i++) {
+	for (i = 0; i < formats_len; ++i) {
+		uint32_t format = formats[i];
+		if (!igt_fb_supported_format(format))
+			continue;
+
 		plane = igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
 
-		if (!igt_plane_has_format_mod(plane, fourcc[i], DRM_FORMAT_MOD_LINEAR))
+		if (!igt_plane_has_format_mod(plane, format, DRM_FORMAT_MOD_LINEAR))
 			continue;
 
-		ret = igt_create_fb(display->drm_fd, width, height,
-				    fourcc[i], modifier, &input_fb);
+		ret = igt_create_fb(display->drm_fd, width, height, format, modifier, &input_fb);
 		igt_assert_lte(0, ret);
 
-		ret = igt_create_fb(display->drm_fd, width, height,
-				    fourcc[i], modifier, &output_fb);
+		ret = igt_create_fb(display->drm_fd, width, height, format, modifier, &output_fb);
 		igt_assert_lte(0, ret);
 
 		igt_plane_set_fb(plane, &input_fb);
@@ -134,11 +128,11 @@ static bool check_writeback_config(igt_display_t *display, igt_output_t *output,
 		igt_remove_fb(display->drm_fd, &input_fb);
 		igt_remove_fb(display->drm_fd, &output_fb);
 
-		if (!ret)
-			data.supported_colors |= 1 << i;
+		valid &= !ret;
 	}
 
-	return data.supported_colors;
+	drmModeFreePropertyBlob(formats_blob);
+	return valid;
 }
 
 static igt_output_t *kms_writeback_get_output(igt_display_t *display)
@@ -592,7 +586,6 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 	igt_output_t *output;
 	igt_plane_t *plane;
 	drmModeModeInfo mode;
-	igt_fb_t input_fb_10bit;
 	drmModePropertyBlobRes *formats_blob;
 	uint32_t *formats, formats_len;
 	unsigned int fb_id;
@@ -635,15 +628,6 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 		plane = igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
 		igt_assert(plane);
 
-		if (data.supported_colors & XRGB2101010) {
-			fb_id = igt_create_fb(display.drm_fd, mode.hdisplay,
-					      mode.vdisplay,
-					      DRM_FORMAT_XRGB2101010,
-					      DRM_FORMAT_MOD_LINEAR,
-					      &input_fb_10bit);
-			igt_assert(fb_id >= 0);
-		}
-
 		if (data.list_modes)
 			list_writeback_modes(&display);
 		if (data.dump_check)
@@ -749,23 +733,6 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 		}
 	}
 
-	igt_describe("Validate XRGB2101010 WRITEBACK_FB_ID with valid and invalid options");
-	igt_subtest("writeback-fb-id-XRGB2101010") {
-		igt_fb_t output_fb;
-
-		igt_skip_on(data.dump_check || data.list_modes);
-		igt_skip_on_f(!(data.supported_colors & XRGB2101010), "DRM_FORMAT_XRGB2101010 is unsupported\n");
-		fb_id = igt_create_fb(display.drm_fd, mode.hdisplay, mode.vdisplay,
-				      DRM_FORMAT_XRGB2101010,
-				      DRM_FORMAT_MOD_LINEAR,
-				      &output_fb);
-		igt_require(fb_id > 0);
-
-		writeback_fb_id(output, &input_fb_10bit, &output_fb);
-
-		igt_remove_fb(display.drm_fd, &output_fb);
-	}
-
 	igt_describe("Check writeback output with CRC validation");
 	igt_subtest("writeback-check-output") {
 		igt_skip_on(data.dump_check || data.list_modes);
@@ -790,31 +757,11 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 		}
 	}
 
-	igt_describe("Check XRGB2101010 writeback output with CRC validation");
-	igt_subtest("writeback-check-output-XRGB2101010") {
-		igt_fb_t output_fb;
-
-		igt_skip_on(data.dump_check || data.list_modes);
-		igt_skip_on_f(!(data.supported_colors & XRGB2101010), "DRM_FORMAT_XRGB2101010 is unsupported\n");
-		fb_id = igt_create_fb(display.drm_fd, mode.hdisplay, mode.vdisplay,
-				      DRM_FORMAT_XRGB2101010,
-				      igt_fb_mod_to_tiling(0),
-				      &output_fb);
-		igt_require(fb_id > 0);
-
-		writeback_check_output(output, plane, &input_fb_10bit, &output_fb);
-
-		igt_remove_fb(display.drm_fd, &output_fb);
-	}
-
 	igt_fixture() {
 		drmModeFreePropertyBlob(formats_blob);
 
 		cleanup_writeback(&display, output);
 
-		if (data.supported_colors & XRGB2101010)
-			igt_remove_fb(display.drm_fd, &input_fb_10bit);
-
 		igt_display_fini(&display);
 		drm_close_driver(display.drm_fd);
 	}
-- 
2.53.0

