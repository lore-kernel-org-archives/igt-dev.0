Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578A8606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jGh3YbwQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 055E210EEA5;
	Fri, 11 Dec 2026 19:08:43 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1086110EE90
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:04:40 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55e521df962so15618951cf.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797015879; x=1797620679;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pQ0VEoxSkb/2KMbj32TTobY+rLOwHZ8bWEhtgjG+qaw=;
 b=jGh3YbwQRatDWHy0whHjxnv+RiW12cNrw1bxPxxTiLONm3IRz4BD89b9eg9TuuWexL
 PAj5cxShNZkpULrdL1kecm3PAAqzoMLqbWy57d0Bh+4m0E48OwOwqLvWCUPd+9SeUvsz
 Lj4bXDmmhtXw2LurbqEoG34eBlUYEhRl68S/aRlsILpPeLpaRlU7CGsWzD1YYhmVMg79
 uPjQ7EjykR64SQCgHMFZE8BoYWKd+WqmDRdldYH04A2HkSmXTKw0ieF+V/Yu+i6gtND9
 RpURKTHFaF1DYC/1gcu3H7+Bc/nOITyqCMqbr9G7xBFaSsyYixb9jCVgUXLQcHlBDn6d
 Z52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015879; x=1797620679;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pQ0VEoxSkb/2KMbj32TTobY+rLOwHZ8bWEhtgjG+qaw=;
 b=oYIO28HJYjoESPO2OqgaQ+mnHwSxI5dXAM3gV3ttv6GUReVGvAnxdZGZ9J77WecEfb
 wS3LVsIixgjD5SFxvC1z2t7q68/yi1lYtvtRb7M8gUFwkAlHBUHIDm2Kf5r3G3iyObKv
 iqpvFA0/Y0j18BFgtGgEGxwVj109U1fEDfejvbSARA3PJHiwm/gi8fFNW3El1TuA1z2T
 NOjcXr6EirkkHImiBGOJX1XSNvXV7w422L2Ql9DGg3OJT+qx8bmihE71vLNlPxwQEBCJ
 C5NVOVpzZNhy3wWY+F5xYcFo+byaYh03pFRTk8M0rgq2xinXlHTbkSLGqE2uDdhplEPJ
 NQ3g==
X-Gm-Message-State: APuU4Z/IispEGRZR4AnI778cOvKwdaoM/sFI5XkxAMUUjcgM3t0Qlhmb
 kbJ20O1naiPfq4vr0CrRJdftAR3nzDDoGgkKt6EPxcZLIH+x8i73zjq9r5ThfK7SD+Kd9S1vbyG
 ytlOmIfzHQaGUBVLt68IKNtWdO4QAheRb63alSxxJ6krahadCBBd5BS8fwvv7ADkBUsT2t8YKO6
 Oy8MZQIl9wbw163B+J4wuXjPvsJ3IBvgvThER3EcMUcYfsJJmvA0aiSqzpje3m1G3XrQw=
X-Received: from qvpn6.prod.google.com ([2002:a0c:fbc6:0:b0:921:8cec:f1c6])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:1646:b0:536:79aa:de1f with SMTP id
 d75a77b69052e-55e9911e112mr62045161cf.59.1797015878511; 
 Fri, 11 Dec 2026 11:04:38 -0800 (PST)
Date: Fri, 11 Dec 2026 14:04:33 -0500
In-Reply-To: <20261211190434.2422225-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
 <20261211190434.2422225-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190434.2422225-4-markyacoub@google.com>
Subject: [PATCH i-g-t v2 3/4] tests/kms_multipipe_modeset: Use valid CRTC
 routing and add partial-pipe subtest
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, karthik.b.s@intel.com, ville.syrjala@linux.intel.com, 
 jani.nikula@intel.com, juhapekka.heikkila@gmail.com, 
 Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

basic-max-pipe-crc-check previously required connected outputs to match
count_crtcs exactly and assigned CRTCs sequentially via igt_next_crtc()
without checking connector routing compatibility. That failed on
asymmetric possible_crtcs masks and skipped when connected outputs
exceeded count_crtcs, while multi-pipe devices with 2 or 3 connected
displays (fewer than count_crtcs) had no CRC-verified simultaneous
modeset test here.

Use igt_assign_crtcs_for_outputs() and igt_display_n_crtcs() (dropping
the redundant drmModeGetResources() call and Intel-only Driver
requirement tag) so basic-max-pipe-crc-check stays strict max-pipe
while handling >= count_crtcs connected displays and asymmetric CRTC
routing. Add a separate dynamic subtest, connected-outputs-crc-check
(%dx-outputs), to test simultaneous modesetting across 2 or more
connected displays without relaxing basic-max-pipe-crc-check. Unlike
kms_atomic_transition@modeset-transition, this validates scanout via
pipe CRCs against single-pipe reference commits in O(N) commits rather
than O(2^N) transitions.

v2:
- Use shared igt_assign_crtcs_for_outputs() from lib/igt_kms instead of
  a test-local backtracking solver.
- Keep basic-max-pipe-crc-check strict max-pipe and move partial-pipe
  coverage to a separate dynamic connected-outputs-crc-check subtest.
- Drop redundant drmModeGetResources() and Intel-only Driver
  requirement tag.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_multipipe_modeset.c | 144 ++++++++++++++++++++--------------
 1 file changed, 83 insertions(+), 61 deletions(-)

diff --git a/tests/kms_multipipe_modeset.c b/tests/kms_multipipe_modeset.c
index 85f32370c..2d46b4384 100644
--- a/tests/kms_multipipe_modeset.c
+++ b/tests/kms_multipipe_modeset.c
@@ -27,8 +27,7 @@
 /**
  * TEST: kms multipipe modeset
  * Category: Display
- * Description: Test simultaneous modeset on all the supported pipes
- * Driver requirement: i915, xe
+ * Description: Test simultaneous modeset on multiple connected pipes
  * Mega feature: General Display Features
  */
 
@@ -38,9 +37,14 @@
  * SUBTEST: basic-max-pipe-crc-check
  * Description: Verify if simultaneous modesets on all the supported pipes is
  *              successful. Validate using CRC verification
+ *
+ * SUBTEST: connected-outputs-crc-check
+ * Description: Verify if simultaneous modesets on all connected outputs
+ *              (2 or more, up to the number of supported pipes) is successful.
+ *              Validate using CRC verification
  */
 
-IGT_TEST_DESCRIPTION("Test simultaneous modeset on all the supported pipes");
+IGT_TEST_DESCRIPTION("Test simultaneous modeset on multiple connected pipes");
 
 typedef struct {
 	int drm_fd;
@@ -59,22 +63,24 @@ static void free_pipe_crcs(data_t *data)
 	}
 }
 
-static void run_test(data_t *data)
+static void run_test(data_t *data, igt_output_t **outputs,
+		     igt_crtc_t **crtcs, int n_pairs)
 {
-	igt_output_t *output;
 	igt_crc_t ref_crcs[IGT_MAX_PIPES], new_crcs[IGT_MAX_PIPES];
 	igt_display_t *display = &data->display;
+	igt_output_t *output;
 	uint16_t width = 0, height = 0;
-	igt_crtc_t *crtc = NULL;
 	igt_plane_t *plane;
 	drmModeModeInfo *mode;
+	int i;
 
-	for_each_connected_output(display, output) {
-		mode = igt_output_get_mode(output);
-		igt_assert(mode);
-
+	for_each_connected_output(display, output)
 		igt_output_set_crtc(output, NULL);
 
+	for (i = 0; i < n_pairs; i++) {
+		mode = igt_output_get_mode(outputs[i]);
+		igt_assert(mode);
+
 		width = max(width, mode->hdisplay);
 		height = max(height, mode->vdisplay);
 	}
@@ -82,91 +88,105 @@ static void run_test(data_t *data)
 	igt_create_pattern_fb(data->drm_fd, width, height, DRM_FORMAT_XRGB8888,
 			      DRM_FORMAT_MOD_LINEAR, &data->fb);
 
-	/* Collect reference CRC by Committing individually on all outputs*/
-	for_each_connected_output(display, output) {
-		crtc = igt_next_crtc(display, crtc);
-		plane = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
+	/* Collect reference CRC by committing individually on each output */
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
 
-		mode = NULL;
+		data->pipe_crcs[i] =
+			igt_crtc_crc_new(crtcs[i], IGT_PIPE_CRC_SOURCE_AUTO);
 
-		data->pipe_crcs[crtc->crtc_index] =
-			igt_crtc_crc_new(crtc, IGT_PIPE_CRC_SOURCE_AUTO);
-
-		igt_output_set_crtc(output,
-				    crtc);
-		mode = igt_output_get_mode(output);
+		igt_output_set_crtc(outputs[i], crtcs[i]);
+		mode = igt_output_get_mode(outputs[i]);
 		igt_assert(mode);
 
 		igt_plane_set_fb(plane, &data->fb);
-		igt_fb_set_size(&data->fb, plane, mode->hdisplay, mode->vdisplay);
+		igt_fb_set_size(&data->fb, plane,
+				mode->hdisplay, mode->vdisplay);
 		igt_plane_set_size(plane, mode->hdisplay, mode->vdisplay);
 
 		igt_display_commit2(display, COMMIT_ATOMIC);
-		igt_pipe_crc_collect_crc(data->pipe_crcs[crtc->crtc_index],
-					 &ref_crcs[crtc->crtc_index]);
+		igt_pipe_crc_collect_crc(data->pipe_crcs[i], &ref_crcs[i]);
 		igt_plane_set_fb(plane, NULL);
-		igt_output_set_crtc(output, NULL);
+		igt_output_set_crtc(outputs[i], NULL);
 	}
 
-	/* Simultaneously commit on all outputs */
-	crtc = NULL;
-	for_each_connected_output(display, output) {
-		crtc = igt_next_crtc(display, crtc);
-		plane = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
+	/* Simultaneously commit on all selected outputs */
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
 
-		mode = NULL;
-
-		igt_output_set_crtc(output,
-				    crtc);
-		mode = igt_output_get_mode(output);
+		igt_output_set_crtc(outputs[i], crtcs[i]);
+		mode = igt_output_get_mode(outputs[i]);
 		igt_assert(mode);
 
 		igt_plane_set_fb(plane, &data->fb);
-		igt_fb_set_size(&data->fb, plane, mode->hdisplay, mode->vdisplay);
+		igt_fb_set_size(&data->fb, plane,
+				mode->hdisplay, mode->vdisplay);
 		igt_plane_set_size(plane, mode->hdisplay, mode->vdisplay);
 	}
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
 
 	/* CRC Verification */
-	for_each_crtc(display, crtc) {
-		igt_pipe_crc_collect_crc(data->pipe_crcs[crtc->crtc_index],
-					 &new_crcs[crtc->crtc_index]);
-		igt_assert_crc_equal(&ref_crcs[crtc->crtc_index], &new_crcs[crtc->crtc_index]);
+	for (i = 0; i < n_pairs; i++) {
+		igt_pipe_crc_collect_crc(data->pipe_crcs[i], &new_crcs[i]);
+		igt_assert_crc_equal(&ref_crcs[i], &new_crcs[i]);
 	}
 
 	free_pipe_crcs(data);
 
-	for_each_crtc(display, crtc) {
-		plane = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
 		igt_plane_set_fb(plane, NULL);
+		igt_output_set_crtc(outputs[i], NULL);
 	}
-	for_each_connected_output(display, output)
-		igt_output_set_crtc(output, NULL);
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
 	igt_remove_fb(data->drm_fd, &data->fb);
 }
 
-static void test_multipipe(data_t *data, int num_crtcs)
+static void test_max_pipe(data_t *data)
 {
-	igt_output_t *output;
-	int valid_outputs = 0;
-
-	for_each_connected_output(&data->display, output)
-		valid_outputs++;
-
-	igt_require_f(valid_outputs == num_crtcs,
-		      "Number of connected outputs(%d) not equal to the "
-		      "number of CRTCs supported(%d)\n", valid_outputs, num_crtcs);
+	igt_output_t *outputs[IGT_MAX_PIPES];
+	igt_crtc_t *crtcs[IGT_MAX_PIPES];
+	int num_crtcs = igt_display_n_crtcs(&data->display);
+	int n_pairs;
+
+	n_pairs = igt_assign_crtcs_for_outputs(&data->display, outputs,
+					       crtcs, num_crtcs);
+	igt_require_f(n_pairs == num_crtcs,
+		      "Number of validly routed connected outputs(%d) is less "
+		      "than the number of CRTCs supported(%d)\n",
+		      n_pairs, num_crtcs);
+
+	run_test(data, outputs, crtcs, n_pairs);
+}
 
-	run_test(data);
+static void test_connected_outputs(data_t *data)
+{
+	igt_output_t *outputs[IGT_MAX_PIPES];
+	igt_crtc_t *crtcs[IGT_MAX_PIPES];
+	int num_crtcs = igt_display_n_crtcs(&data->display);
+	int n_pairs;
+
+	igt_require_f(num_crtcs >= 2,
+		      "At least 2 CRTCs are required (found %d)\n", num_crtcs);
+
+	n_pairs = igt_assign_crtcs_for_outputs(&data->display, outputs,
+					       crtcs, num_crtcs);
+	igt_require_f(n_pairs >= 2,
+		      "At least 2 validly routed connected outputs are required (found %d)\n",
+		      n_pairs);
+
+	igt_dynamic_f("%dx-outputs", n_pairs)
+		run_test(data, outputs, crtcs, n_pairs);
 }
 
 int igt_main()
 {
 	data_t data = {};
-	drmModeResPtr res = NULL;
 
 	igt_fixture() {
 		data.drm_fd = drm_open_driver_master(DRIVER_ANY);
@@ -175,20 +195,22 @@ int igt_main()
 		igt_require_pipe_crc(data.drm_fd);
 		igt_display_require(&data.display, data.drm_fd);
 		igt_require(data.display.is_atomic);
-
-		res = drmModeGetResources(data.drm_fd);
-		igt_assert(res);
 	}
 
 	igt_describe("Verify if simultaneous modesets on all the supported "
 		     "pipes is successful. Validate using CRC verification");
 	igt_subtest("basic-max-pipe-crc-check")
-		test_multipipe(&data, res->count_crtcs);
+		test_max_pipe(&data);
+
+	igt_describe("Verify if simultaneous modesets on all connected outputs "
+		     "(2 or more, up to the number of supported pipes) is "
+		     "successful. Validate using CRC verification");
+	igt_subtest_with_dynamic("connected-outputs-crc-check")
+		test_connected_outputs(&data);
 
 	igt_fixture() {
 		free_pipe_crcs(&data);
 		igt_remove_fb(data.drm_fd, &data.fb);
-		drmModeFreeResources(res);
 		igt_display_fini(&data.display);
 		drm_close_driver(data.drm_fd);
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

