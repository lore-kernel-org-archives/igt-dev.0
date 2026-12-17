Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B5E606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TaTTxcuT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB591113426;
	Thu, 17 Dec 2026 22:06:02 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4CE910EA81
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797544668;
 bh=WWxeOwedaPCwuvywWsIGKDfxz+rt7uUAr/XdWCCPO6k=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=TaTTxcuTXio/05G2+TV7vH3CvVyZyw0nVK4q6fdQnmHmQDSA1nWKK7s++4C3kqam2
 36DrnZMYBPjBIUQGeGx+2UtE/RqsxeafSmCFL99aoZ7R83v2glFC5kw0VSA/IBn8pw
 FSy1+FEagVKRfs3sR0MVwhqPRiTA1xm2siJ2aNnX1j9g/anaiEGrhfEboBTRM7TVbK
 gNekuMqoaixJGXI/+BjM5xkFCScHmy+YHqaGf49+lhNNi4b/wP9yNtS7O9irwckLHM
 c8pSp5LIW57TFPPrymwD+vtNU3SBLyVMQFZ8OBGPkgtRIZ0vvok6qY8r40CER6EMPT
 vl307qzhFi7MA==
Received: from vileplume (unknown [100.64.0.123])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: simonz)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 37E0817E10C0;
 Thu, 17 Dec 2026 22:57:48 +0100 (CET)
From: simon.zeni@collabora.com
To: igt-dev@lists.freedesktop.org
Cc: Simon Zeni <simon.zeni@collabora.com>
Subject: [PATCH i-g-t 6/7] tests/kms_writeback: run tests on all available
 formats
Date: Thu, 17 Dec 2026 16:54:34 -0500
Message-ID: <20261217215722.171879-7-simon.zeni@collabora.com>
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

The test cases previously for XRGB8888 only are now run on every supported writeback formats,
including YUV with every ranges and encodings.

Run all the test cases on every formats writeback formats supported by the output. This change
also makes use of the writeback-format argument to filter the format tested.

Signed-off-by: Simon Zeni <simon.zeni@collabora.com>
---
 tests/kms_writeback.c | 202 +++++++++++++++++++++++++++++++-----------
 1 file changed, 152 insertions(+), 50 deletions(-)

diff --git a/tests/kms_writeback.c b/tests/kms_writeback.c
index 0bb17a0a2..268836f04 100644
--- a/tests/kms_writeback.c
+++ b/tests/kms_writeback.c
@@ -409,6 +409,58 @@ static void writeback_check_output(igt_output_t *output, igt_plane_t *plane,
 	igt_remove_fb(output_fb->fd, &second_out_fb);
 }
 
+static void writeback_check_output_yuv(igt_display_t *display, igt_output_t *output,
+				       igt_plane_t *plane, drmModeModeInfo *mode, uint32_t format)
+{
+	igt_fb_t input_fb, output_fb;
+	unsigned int fb_id;
+
+	for (enum igt_color_encoding e = 0; e < IGT_NUM_COLOR_ENCODINGS; e++) {
+		for (enum igt_color_range r = 0; r < IGT_NUM_COLOR_RANGES; r++) {
+			fb_id = igt_create_fb_with_bo_size(display->drm_fd,
+							   mode->hdisplay, mode->vdisplay,
+							   format, igt_fb_mod_to_tiling(0),
+							   e, r,
+							   &input_fb, 0, 0);
+			igt_require(fb_id > 0);
+
+			fb_id = igt_create_fb_with_bo_size(display->drm_fd,
+							   mode->hdisplay, mode->vdisplay,
+							   format, igt_fb_mod_to_tiling(0),
+							   e, r,
+							   &output_fb, 0, 0);
+			igt_require(fb_id > 0);
+
+			writeback_check_output(output, plane, &input_fb, &output_fb);
+
+			igt_remove_fb(display->drm_fd, &input_fb);
+			igt_remove_fb(display->drm_fd, &output_fb);
+		}
+	}
+}
+
+static void writeback_check_output_rgb(igt_display_t *display, igt_output_t *output,
+				       igt_plane_t *plane, drmModeModeInfo *mode, uint32_t format)
+{
+	igt_fb_t input_fb, output_fb;
+	unsigned int fb_id;
+
+	fb_id = igt_create_fb(display->drm_fd, mode->hdisplay, mode->vdisplay,
+			      format, igt_fb_mod_to_tiling(0),
+			      &input_fb);
+	igt_require(fb_id > 0);
+
+	fb_id = igt_create_fb(display->drm_fd, mode->hdisplay, mode->vdisplay,
+			      format, igt_fb_mod_to_tiling(0),
+			      &output_fb);
+	igt_require(fb_id > 0);
+
+	writeback_check_output(output, plane, &input_fb, &output_fb);
+
+	igt_remove_fb(display->drm_fd, &input_fb);
+	igt_remove_fb(display->drm_fd, &output_fb);
+}
+
 static void do_single_commit(igt_output_t *output, igt_plane_t *plane, igt_fb_t *in_fb,
 			      igt_fb_t *out_fb)
 {
@@ -428,7 +480,7 @@ static void do_single_commit(igt_output_t *output, igt_plane_t *plane, igt_fb_t
 }
 
 static void commit_and_dump_fb(igt_display_t *display, igt_output_t *output, igt_plane_t *plane,
-			        igt_fb_t *input_fb, drmModeModeInfo *mode)
+			       drmModeModeInfo *mode)
 {
 	cairo_surface_t *fb_surface_out;
 	char filepath_out[PATH_MAX];
@@ -436,17 +488,22 @@ static void commit_and_dump_fb(igt_display_t *display, igt_output_t *output, igt
 	char *path_name;
 	char *file_name;
 	unsigned int fb_id;
-	igt_fb_t output_fb;
+	igt_fb_t input_fb, output_fb;
 
 	path_name = getenv("IGT_FRAME_DUMP_PATH");
 	file_name = getenv("FRAME_PNG_FILE_NAME");
 
+	fb_id = igt_create_fb(display->drm_fd, mode->hdisplay, mode->vdisplay,
+			      data.wb_fmt ? data.format : DRM_FORMAT_XRGB8888,
+			      igt_fb_mod_to_tiling(0), &input_fb);
+	igt_require(fb_id > 0);
+
 	fb_id = igt_create_fb(display->drm_fd, mode->hdisplay, mode->vdisplay,
 			      data.wb_fmt ? data.format : DRM_FORMAT_XRGB8888,
 			      igt_fb_mod_to_tiling(0), &output_fb);
 	igt_require(fb_id > 0);
 
-	do_single_commit(output, plane, input_fb, &output_fb);
+	do_single_commit(output, plane, &input_fb, &output_fb);
 
 	fb_surface_out = igt_get_cairo_surface(display->drm_fd, &output_fb);
 	snprintf(filepath_out, PATH_MAX, "%s/%s.png", path_name, file_name);
@@ -454,6 +511,7 @@ static void commit_and_dump_fb(igt_display_t *display, igt_output_t *output, igt
 	igt_assert_eq(status, CAIRO_STATUS_SUCCESS);
 	cairo_surface_destroy(fb_surface_out);
 
+	igt_remove_fb(display->drm_fd, &input_fb);
 	igt_remove_fb(display->drm_fd, &output_fb);
 }
 
@@ -533,8 +591,10 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 	igt_display_t display;
 	igt_output_t *output;
 	igt_plane_t *plane;
-	igt_fb_t input_fb, input_fb_10bit;
 	drmModeModeInfo mode;
+	igt_fb_t input_fb_10bit;
+	drmModePropertyBlobRes *formats_blob;
+	uint32_t *formats, formats_len;
 	unsigned int fb_id;
 	int ret;
 
@@ -552,6 +612,7 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 
 		igt_require_f(!ret, "error setting DRM_CLIENT_CAP_WRITEBACK_CONNECTORS\n");
 
+		igt_require_pipe_crc(display.drm_fd);
 		igt_display_require(&display, display.drm_fd);
 
 		igt_require(display.is_atomic);
@@ -564,16 +625,16 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 		else
 			memcpy(&mode, &output->config.default_mode, sizeof(mode));
 
+		formats_blob = igt_get_writeback_formats_blob(output);
+		igt_require_f(formats_blob, "No writeback pixel formats\n");
+		igt_assert(!(formats_blob->length % 4));
+
+		formats = formats_blob->data;
+		formats_len = formats_blob->length / sizeof(formats[0]);
+
 		plane = igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
 		igt_assert(plane);
 
-		fb_id = igt_create_fb(display.drm_fd, mode.hdisplay,
-				      mode.vdisplay,
-				      DRM_FORMAT_XRGB8888,
-				      DRM_FORMAT_MOD_LINEAR,
-				      &input_fb);
-		igt_assert(fb_id >= 0);
-
 		if (data.supported_colors & XRGB2101010) {
 			fb_id = igt_create_fb(display.drm_fd, mode.hdisplay,
 					      mode.vdisplay,
@@ -583,12 +644,10 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 			igt_assert(fb_id >= 0);
 		}
 
-		igt_plane_set_fb(plane, &input_fb);
-
 		if (data.list_modes)
 			list_writeback_modes(&display);
 		if (data.dump_check)
-			commit_and_dump_fb(&display, output, plane, &input_fb, &mode);
+			commit_and_dump_fb(&display, output, plane, &mode);
 	}
 	/*
 	 * When dump_check or list_modes flag is high, then the following subtests will be skipped
@@ -598,12 +657,9 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 	igt_subtest("writeback-pixel-formats") {
 		unsigned int i;
 		char *c;
-		drmModePropertyBlobRes *formats_blob;
 		const char *valid_chars;
 
 		igt_skip_on(data.dump_check || data.list_modes);
-		formats_blob = igt_get_writeback_formats_blob(output);
-		igt_assert_f(formats_blob, "No writeback pixel formats\n");
 		valid_chars = "01234568 ABCEGNPRUVXY";
 
 		/*
@@ -611,48 +667,86 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 		 * that the blob length is sensible and that it doesn't contain
 		 * any outlandish characters
 		 */
-		igt_assert(!(formats_blob->length % 4));
 		c = formats_blob->data;
 		for (i = 0; i < formats_blob->length; i++)
 			igt_assert_f(strchr(valid_chars, c[i]),
 				     "Unexpected character %c\n", c[i]);
-		drmModeFreePropertyBlob(formats_blob);
 	}
 
 	igt_describe("Writeback has a couple of parameters linked together "
 		     "(output framebuffer and fence); this test goes through "
 		     "the combination of possible bad options");
 	igt_subtest("writeback-invalid-parameters") {
-		igt_fb_t invalid_output_fb;
-
 		igt_skip_on(data.dump_check || data.list_modes);
-		fb_id = igt_create_fb(display.drm_fd, mode.hdisplay / 2,
-				      mode.vdisplay / 2,
-				      DRM_FORMAT_XRGB8888,
-				      DRM_FORMAT_MOD_LINEAR,
-				      &invalid_output_fb);
-		igt_require(fb_id > 0);
 
-		test_invalid_parameters(output, &input_fb, &invalid_output_fb);
+		for (uint32_t i = 0; i < formats_len; ++i) {
+			uint32_t format = formats[i];
+			igt_fb_t input_fb, invalid_output_fb;
 
-		igt_remove_fb(display.drm_fd, &invalid_output_fb);
+			if (data.wb_fmt && format != data.format)
+				continue;
+
+			if (!igt_fb_supported_format(format)) {
+				igt_info("Skipping unsupported format " IGT_FORMAT_FMT "\n",
+					 IGT_FORMAT_ARGS(format));
+				continue;
+			}
+			fb_id = igt_create_fb(display.drm_fd, mode.hdisplay,
+					      mode.vdisplay,
+					      format,
+					      DRM_FORMAT_MOD_LINEAR,
+					      &input_fb);
+			igt_assert(fb_id >= 0);
+
+			fb_id = igt_create_fb(display.drm_fd, mode.hdisplay / 2,
+					      mode.vdisplay / 2,
+					      format,
+					      DRM_FORMAT_MOD_LINEAR,
+					      &invalid_output_fb);
+			igt_require(fb_id > 0);
+
+			test_invalid_parameters(output, &input_fb, &invalid_output_fb);
+
+			igt_remove_fb(display.drm_fd, &input_fb);
+			igt_remove_fb(display.drm_fd, &invalid_output_fb);
+		}
 	}
 
 	igt_describe("Validate WRITEBACK_FB_ID with valid and invalid options");
 	igt_subtest("writeback-fb-id") {
-		igt_fb_t output_fb;
-
 		igt_skip_on(data.dump_check || data.list_modes);
-		igt_skip_on_f(!(data.supported_colors & XRGB8888), "DRM_FORMAT_XRGB8888 is unsupported\n");
-		fb_id = igt_create_fb(display.drm_fd, mode.hdisplay, mode.vdisplay,
-				      DRM_FORMAT_XRGB8888,
-				      DRM_FORMAT_MOD_LINEAR,
-				      &output_fb);
-		igt_require(fb_id > 0);
 
-		writeback_fb_id(output, &input_fb, &output_fb);
+		for (uint32_t i = 0; i < formats_len; ++i) {
+			uint32_t format = formats[i];
+			igt_fb_t input_fb, output_fb;
 
-		igt_remove_fb(display.drm_fd, &output_fb);
+			if (data.wb_fmt && format != data.format)
+				continue;
+
+			if (!igt_fb_supported_format(format)) {
+				igt_info("Skipping unsupported format " IGT_FORMAT_FMT "\n",
+					 IGT_FORMAT_ARGS(format));
+				continue;
+			}
+
+			fb_id = igt_create_fb(display.drm_fd, mode.hdisplay,
+					      mode.vdisplay,
+					      format,
+					      DRM_FORMAT_MOD_LINEAR,
+					      &input_fb);
+			igt_assert(fb_id >= 0);
+
+			fb_id = igt_create_fb(display.drm_fd, mode.hdisplay, mode.vdisplay,
+					      format,
+					      DRM_FORMAT_MOD_LINEAR,
+					      &output_fb);
+			igt_require(fb_id > 0);
+
+			writeback_fb_id(output, &input_fb, &output_fb);
+
+			igt_remove_fb(display.drm_fd, &input_fb);
+			igt_remove_fb(display.drm_fd, &output_fb);
+		}
 	}
 
 	igt_describe("Validate XRGB2101010 WRITEBACK_FB_ID with valid and invalid options");
@@ -674,19 +768,26 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 
 	igt_describe("Check writeback output with CRC validation");
 	igt_subtest("writeback-check-output") {
-		igt_fb_t output_fb;
-
 		igt_skip_on(data.dump_check || data.list_modes);
-		igt_skip_on_f(!(data.supported_colors & XRGB8888), "DRM_FORMAT_XRGB8888 is unsupported\n");
-		fb_id = igt_create_fb(display.drm_fd, mode.hdisplay, mode.vdisplay,
-				      DRM_FORMAT_XRGB8888,
-				      igt_fb_mod_to_tiling(0),
-				      &output_fb);
-		igt_require(fb_id > 0);
 
-		writeback_check_output(output, plane, &input_fb, &output_fb);
+		for (uint32_t i = 0; i < formats_len; ++i) {
+			uint32_t format = formats[i];
 
-		igt_remove_fb(display.drm_fd, &output_fb);
+			if (data.wb_fmt && format != data.format)
+				continue;
+
+			if (!igt_fb_supported_format(format)) {
+				igt_info("Skipping unsupported format " IGT_FORMAT_FMT "\n",
+					 IGT_FORMAT_ARGS(format));
+				continue;
+			}
+
+			if (igt_format_is_yuv(format)) {
+				writeback_check_output_yuv(&display, output, plane, &mode, format);
+			} else {
+				writeback_check_output_rgb(&display, output, plane, &mode, format);
+			}
+		}
 	}
 
 	igt_describe("Check XRGB2101010 writeback output with CRC validation");
@@ -707,8 +808,9 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 	}
 
 	igt_fixture() {
+		drmModeFreePropertyBlob(formats_blob);
+
 		cleanup_writeback(&display, output);
-		igt_remove_fb(display.drm_fd, &input_fb);
 
 		if (data.supported_colors & XRGB2101010)
 			igt_remove_fb(display.drm_fd, &input_fb_10bit);
-- 
2.53.0

