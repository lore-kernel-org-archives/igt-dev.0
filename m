Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33DC606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GMvT+uXD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 673E010E185;
	Tue, 15 Dec 2026 19:48:06 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC7AB10ED85
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:43:52 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923d6121736so27530876d6.3
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797363832; x=1797968632;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qxG5wfQq2dyg3sTWPYSu5PBskFc23kUesiss3nEJiMo=;
 b=GMvT+uXD+7Z1Hm4e0EsWv/9lcokbMW0OzfePBJs2ruA5gfys4uybYftQmkylgTyOVt
 OiN6DrjnmVQnTxzcSJfiQSgUHh2achoZsFOFBSsAdy3wwP4NJGArmEr5OHhjg1k1tL9a
 tcFvo6KcDjk9IdoTfUtHGKv4C3woBerN2bLuTvJ/QExXRI5/vlM1qShbRqQ7K9dY/OaK
 IDsrpOzs+r71RznkLKmsRfvG8MdFiIuGxjAuVcGYK4D46kmK8a51nNF14jKxFMdF97Zs
 NjPLtG+q40aB4Bd/r2/VUa4rFew+ZocmjcYYd9Nm8VLWeNNjNuEPGg+/qgWprAlTIRf5
 Hrig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363832; x=1797968632;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qxG5wfQq2dyg3sTWPYSu5PBskFc23kUesiss3nEJiMo=;
 b=zSgIQjkVKqoIIc8YTlsFoEPXXxr4hliao2SEX/lOlYUblZpp3DXArbT8Q97OxFBB/Q
 qFErX9U6b8r9nqxLcHKk4zfZ7ylFC9Lyh5EL06msfxlAvCJHEAkKC7F9vZRPGUiv7vp+
 OA+yNbAigYlqdhNict5uXcrIC667abuy00Xejh1g5RP6LOA0gcosOc4dfqE00z/7+8xr
 5+ptr+Qq/AAfD6gTSyGNj0ZF/Egsa4Kh5Jzj4gOKmr2k58+PX5VlAWoUGpqnvTYEiSAF
 woZuzLEXgWPCws4CdiBwptcpuozV/yFn8Qczf5dBXZupO/JuMAOCLD1v+7IuMGGRl4tp
 LW7w==
X-Gm-Message-State: AB4q+uG8kFJJd3Xq1cfIAkMsbKQFS7piwjpd9kv7GW1xP5s+JkqKddsm
 8TN9kEa5XQW12Ff5xyN4XvXoRtAGneu7bHjR9lR3zUeVMrfzt/6uhk+CopPq8dLJe24X3V0CfoX
 nTVIwygCpAStuRsqmF6jh5znOHhvrXcSIkK1Ig2xMjkQWSuGANXLc/ijH8N/lvPBZX6rr5yvQAr
 fC8eAF9rfVqX8knBnuAEzfbv6AsfuXnRAmUr8NwLgHSGLNyoT6LLUk2jqbZ3l4CQFtS4g=
X-Received: from qvbmp11-n2.prod.google.com
 ([2002:a05:6214:844b:20b0:923:eaa8:e8f5])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:451c:b0:921:227e:e2d7 with SMTP id
 6a1803df08f44-924358a0480mr4595286d6.43.1797363831555; 
 Tue, 15 Dec 2026 11:43:51 -0800 (PST)
Date: Tue, 15 Dec 2026 14:43:48 -0500
In-Reply-To: <20261215194349.1047045-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215194349.1047045-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215194349.1047045-3-markyacoub@google.com>
Subject: [PATCH i-g-t v5 2/3] tests/kms_multipipe_modeset: Use valid CRTC
 routing and add partial-pipe subtest
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, gildekel@google.com, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com, Mark Yacoub <markyacoub@google.com>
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

basic-max-pipe-crc-check previously required connected outputs to match
count_crtcs exactly and assigned CRTCs sequentially via igt_next_crtc()
without checking connector routing compatibility. That failed on
asymmetric possible_crtcs masks and skipped when connected outputs
exceeded count_crtcs, while multi-pipe devices with 2 or 3 connected
displays (fewer than count_crtcs) had no CRC-verified simultaneous
modeset test here.

Use igt_assign_crtcs_for_outputs() and igt_display_n_crtcs() (dropping
the redundant drmModeGetResources() call) so basic-max-pipe-crc-check
stays strict max-pipe while handling >= count_crtcs connected displays
and asymmetric CRTC routing. Add a separate dynamic subtest,
connected-outputs-crc-check (%dx-outputs), to test simultaneous
modesetting across 2 or more connected displays without relaxing
basic-max-pipe-crc-check. Unlike kms_atomic_transition@modeset-transition,
this validates scanout via pipe CRCs against single-pipe reference
commits in O(N) commits rather than O(2^N) transitions. Also reset
display, CRC, and FB state via reset_test_state() at the start of
run_test() and in the exit fixture so subtests stay isolated and active
planes are detached before removing the FB on failure.

v5:
- Call reset_test_state(&data) in the closing igt_fixture() instead of
  duplicating free_pipe_crcs() and igt_remove_fb(), so active planes are
  detached via try_commit2 before removing the FB on failure paths.

v4:
- Restore "Driver requirement: i915, xe" Intel testplan metadata.
- Reset display, CRC, and FB state at the start of run_test() via
  reset_test_state().

v2:
- Use shared igt_assign_crtcs_for_outputs() from lib/igt_kms instead of
  a test-local solver.
- Keep basic-max-pipe-crc-check strict max-pipe and move partial-pipe
  coverage to a separate dynamic connected-outputs-crc-check subtest.
- Drop redundant drmModeGetResources().

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_multipipe_modeset.c | 155 ++++++++++++++++++++--------------
 1 file changed, 93 insertions(+), 62 deletions(-)

diff --git a/tests/kms_multipipe_modeset.c b/tests/kms_multipipe_modeset.c
index 85f32370c..f407616a8 100644
--- a/tests/kms_multipipe_modeset.c
+++ b/tests/kms_multipipe_modeset.c
@@ -27,7 +27,7 @@
 /**
  * TEST: kms multipipe modeset
  * Category: Display
- * Description: Test simultaneous modeset on all the supported pipes
+ * Description: Test simultaneous modeset on multiple connected pipes
  * Driver requirement: i915, xe
  * Mega feature: General Display Features
  */
@@ -38,9 +38,14 @@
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
@@ -59,21 +64,32 @@ static void free_pipe_crcs(data_t *data)
 	}
 }
 
-static void run_test(data_t *data)
+static void reset_test_state(data_t *data)
+{
+	free_pipe_crcs(data);
+	igt_display_reset(&data->display);
+
+	if (data->fb.fb_id) {
+		igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
+		igt_remove_fb(data->drm_fd, &data->fb);
+	}
+}
+
+static void run_test(data_t *data, igt_output_t **outputs,
+		     igt_crtc_t **crtcs, int n_pairs)
 {
-	igt_output_t *output;
 	igt_crc_t ref_crcs[IGT_MAX_PIPES], new_crcs[IGT_MAX_PIPES];
 	igt_display_t *display = &data->display;
 	uint16_t width = 0, height = 0;
-	igt_crtc_t *crtc = NULL;
 	igt_plane_t *plane;
 	drmModeModeInfo *mode;
+	int i;
 
-	for_each_connected_output(display, output) {
-		mode = igt_output_get_mode(output);
-		igt_assert(mode);
+	reset_test_state(data);
 
-		igt_output_set_crtc(output, NULL);
+	for (i = 0; i < n_pairs; i++) {
+		mode = igt_output_get_mode(outputs[i]);
+		igt_assert(mode);
 
 		width = max(width, mode->hdisplay);
 		height = max(height, mode->vdisplay);
@@ -82,91 +98,105 @@ static void run_test(data_t *data)
 	igt_create_pattern_fb(data->drm_fd, width, height, DRM_FORMAT_XRGB8888,
 			      DRM_FORMAT_MOD_LINEAR, &data->fb);
 
-	/* Collect reference CRC by Committing individually on all outputs*/
-	for_each_connected_output(display, output) {
-		crtc = igt_next_crtc(display, crtc);
-		plane = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
-
-		mode = NULL;
+	/* Collect reference CRC by committing individually on each output */
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
 
-		data->pipe_crcs[crtc->crtc_index] =
-			igt_crtc_crc_new(crtc, IGT_PIPE_CRC_SOURCE_AUTO);
+		data->pipe_crcs[i] =
+			igt_crtc_crc_new(crtcs[i], IGT_PIPE_CRC_SOURCE_AUTO);
 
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
-
-		mode = NULL;
+	/* Simultaneously commit on all selected outputs */
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
 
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
@@ -175,20 +205,21 @@ int igt_main()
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
-		free_pipe_crcs(&data);
-		igt_remove_fb(data.drm_fd, &data.fb);
-		drmModeFreeResources(res);
+		reset_test_state(&data);
 		igt_display_fini(&data.display);
 		drm_close_driver(data.drm_fd);
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

