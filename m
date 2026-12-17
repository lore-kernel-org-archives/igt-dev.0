Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9C1606A339
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 14:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LVdarvMl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D408B10E501;
	Thu, 17 Dec 2026 14:37:42 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29CE71129EA
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 14:35:28 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-537548d4bc0so20885141cf.2
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 06:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797518127; x=1798122927;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9azTxOKYpDqYhioNQBDB2OPbcAclw5kgWjW+fuaR2O8=;
 b=LVdarvMl9JssE7KgpStbvClOi9PP1uedZYuvKY35H1VHjwM7XeiT7H/HpciWihFbFe
 EM/pR6/hGq9Uw7q8PSp9bV0KdDbn07Ued1jCrotTfiLHiaAoTlooZ+ktNdxuYtrAQQYi
 aLbNORb7pOgYl7JclLftV6ZqevzfAMHYGxZcDJ3UrmGGGX9nWstMQtmYiqHCNQdYb/wt
 CxYS4WcA1zqbHKhh40TXO2Eq/a0+/ya9Y+DGhd1LObvf3vZdO2HcvvvC/S6XIcDObyYs
 JFwv2AKmqFd53A/xKKkALW8YcLOevpAdcpWUT3k+aIufHjUQy5FxZ98iS+ocLTNDfb5v
 G5Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518127; x=1798122927;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9azTxOKYpDqYhioNQBDB2OPbcAclw5kgWjW+fuaR2O8=;
 b=Ykoh4s2rDjBGQ2mhY7NeeVRabRvDxAUwSPO4nehy//WZwJDZ2kp3z5rj5gv5ogOC43
 Yh9TqkGOvAf5ZgSM+qER3linqFdEVmhz9blZ3RrZ427fc3M3tu0IMpacH3Rpty6JBt/u
 qkuHepRR8fzXD8CF5KbAFCmmQ7QMPha35cnQROdDQ3fcgBkjKrTmU+kaTHba2h2KGssQ
 /UqteltzArjjT0T8Pis/7ddax4AwoVPPwgeg+gsC/roQzmPvEGWqtfYvqYQNj2SQJgHq
 ra5UPiZcUWvNh7GiR2fOt2fBDnDpvLpyDT8DkB/IK9luJzKf+50eZnaPdRqIPM2PrK1O
 R4gQ==
X-Gm-Message-State: AB4q+uGuPYC+XtgCZyl8S6qNVNhw0iDSdCim9pXKtqkZFOcPHLo7szGt
 yAk+LGv23dgdlJ3p5Jk5f7JUll0XGOjsrpmkjaYyNAfvMaVSZ+Fuw2dmymh//iKgACZIaAlKQH7
 xJqjUit/5ZD1K2dzePKr1wlSbnjdv9B+HudLcjk8Vh5Prp2c1OtUxKGQSXdTt7uQ1AkjiE01r/5
 IWgvVIPoSjzWfZv0YQisAwgU3CkmrHPkiHrVS5AkBnt9HnhQs/ZgUrn1J6xL+mhi4xBak=
X-Received: from qtcpo6-n2.prod.google.com
 ([2002:a05:622a:e406:20b0:55b:ebfb:5b84])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:44b:b0:55b:d100:efcf with SMTP id
 d75a77b69052e-560508e2451mr34243111cf.9.1797518126651; 
 Thu, 17 Dec 2026 06:35:26 -0800 (PST)
Date: Thu, 17 Dec 2026 09:35:22 -0500
In-Reply-To: <20261217143523.2607764-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217143523.2607764-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217143523.2607764-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/3] tests/kms_vrr: Allow seamless VRR and fastset
 subtests on all drivers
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

seamless-rr-switch-vrr, flip-basic-fastset, and
seamless-rr-switch-virtual-{top-down,bottom-up} use only generic KMS:
vrr_capable, VRR_ENABLED, the connector vrr_range debugfs, and VRR
toggles or refresh-rate switches committed without ALLOW_MODESET. The
seamless RR and virtual RR subtests still require an eDP panel.

Only Intel guarantees that those changes need no modeset. Add
commit_without_modeset() so non-Intel drivers skip when TEST_ONLY
returns -EINVAL and TEST_ONLY | ALLOW_MODESET succeeds, while Intel
still fails on fastset regressions.

Also widen the clock, refresh-rate, and vtotal math in
virtual_rr_vrr_range_mode() to 64 bits, reject virtual_vtotal values
that exceed UINT16_MAX or push vsync_start below vdisplay on all
drivers, skip synthetic virtual rates rejected by non-Intel drivers even
with ALLOW_MODESET, and skip the virtual RR subtests if no rate in the
VRR range yields a valid virtual mode.

Move these four subtests out of the igt_require_intel() subtest group
while keeping Intel-specific seamless-rr-switch-drrs, lobf, and
lobf-dc3co gated.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_vrr.c | 114 +++++++++++++++++++++++++++++++++---------------
 1 file changed, 80 insertions(+), 34 deletions(-)

diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
index 913e1abde..a3a4c4a3c 100644
--- a/tests/kms_vrr.c
+++ b/tests/kms_vrr.c
@@ -305,14 +305,18 @@ low_rr_mode_with_same_res(igt_output_t *output, unsigned int vrr_min)
 }
 
 static bool
-virtual_rr_vrr_range_mode(data_t *data, drmModeModeInfo *mode, float virtual_refresh_rate)
+virtual_rr_vrr_range_mode(data_t *data, drmModeModeInfo *mode, double virtual_refresh_rate)
 {
-	uint64_t clock_hz = mode->clock * 1000;
-	uint32_t virtual_vtotal;
+	uint64_t clock_hz = (uint64_t)mode->clock * 1000;
+	uint64_t virtual_vtotal;
 
 	virtual_vtotal = clock_hz / (mode->htotal * virtual_refresh_rate);
-	if (is_intel_device(data->drm_fd) && virtual_vtotal > 8192) {
-		igt_info("VTotal (%u) exceeds 8192 at %.2f Hz, skipping\n",
+	/* drmModeModeInfo timings are 16 bits wide. */
+	if (virtual_vtotal > UINT16_MAX ||
+	    (is_intel_device(data->drm_fd) && virtual_vtotal > 8192) ||
+	    /* vsync_start must stay at or after vdisplay. */
+	    virtual_vtotal < mode->vdisplay + mode->vtotal - mode->vsync_start) {
+		igt_info("VTotal (%" PRIu64 ") out of range at %.2f Hz, skipping\n",
 			 virtual_vtotal, virtual_refresh_rate);
 		return false;
 	}
@@ -420,6 +424,26 @@ static bool vrr_capable(igt_output_t *output)
 	return igt_output_get_prop(output, IGT_CONNECTOR_VRR_CAPABLE);
 }
 
+/*
+ * Commits the pending state without a modeset. Only Intel guarantees that
+ * VRR and refresh rate changes need no modeset, so other drivers skip if the
+ * kernel asks for one.
+ */
+static void commit_without_modeset(data_t *data)
+{
+	int ret = igt_display_try_commit_atomic(&data->display,
+						DRM_MODE_ATOMIC_TEST_ONLY, NULL);
+
+	igt_skip_on_f(ret == -EINVAL && !is_intel_device(data->drm_fd) &&
+		      !igt_display_try_commit_atomic(&data->display,
+						     DRM_MODE_ATOMIC_TEST_ONLY |
+						     DRM_MODE_ATOMIC_ALLOW_MODESET,
+						     NULL),
+		      "Driver needs a modeset for this change.\n");
+	igt_assert_eq(ret, 0);
+	igt_display_commit_atomic(&data->display, 0, NULL);
+}
+
 /* Toggles variable refresh rate on the pipe. */
 static void set_vrr_on_crtc(data_t *data, igt_crtc_t *crtc,
 			    bool need_modeset, bool enabled)
@@ -428,9 +452,12 @@ static void set_vrr_on_crtc(data_t *data, igt_crtc_t *crtc,
 				    IGT_CRTC_VRR_ENABLED,
 				    enabled);
 
-	igt_assert(igt_display_try_commit_atomic(&data->display,
-						 need_modeset ? DRM_MODE_ATOMIC_ALLOW_MODESET : 0,
-						 NULL) == 0);
+	if (!need_modeset) {
+		commit_without_modeset(data);
+		return;
+	}
+
+	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
 }
 
 static void paint_bar(cairo_t *cr, unsigned int x, unsigned int y,
@@ -1041,7 +1068,7 @@ test_seamless_rr_basic(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 	igt_info("Switch to LOW_RR Mode (VRR: %s): ", vrr ? "ON" : "OFF");
 	kmstest_dump_mode(&data->switch_modes[LOW_RR_MODE]);
 	igt_output_override_mode(output, &data->switch_modes[LOW_RR_MODE]);
-	igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) == 0);
+	commit_without_modeset(data);
 
 	rate[0] = vtest_ns.min;
 	result = flip_and_measure(data, output, rate, 1, data->duration_ns);
@@ -1053,7 +1080,7 @@ test_seamless_rr_basic(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 	igt_info("Switch back to HIGH_RR Mode (VRR: %s): ", vrr ? "ON" : "OFF");
 	kmstest_dump_mode(&data->switch_modes[HIGH_RR_MODE]);
 	igt_output_override_mode(output, &data->switch_modes[HIGH_RR_MODE]);
-	igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) == 0);
+	commit_without_modeset(data);
 
 	rate[0] = vtest_ns.rate_ns;
 	result = flip_and_measure(data, output, rate, 1, data->duration_ns);
@@ -1071,7 +1098,7 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
 	int vrefresh;
 	uint64_t rate[] = {0};
 	int start, end, step;
-	bool same_clock, done = false;
+	bool same_clock, done = false, tested = false;
 	drmModeModeInfo virtual_mode;
 
 	igt_skip_on_f(!virtual_rr_supported(data, output, &same_clock),
@@ -1133,15 +1160,34 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
 
 		igt_output_override_mode(output, &virtual_mode);
 
-		igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_ATOMIC_TEST_ONLY, NULL) == 0);
-		igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) == 0);
+		/* Other drivers may not support every timing in the range. */
+		if (!is_intel_device(data->drm_fd)) {
+			int ret = igt_display_try_commit_atomic(&data->display,
+								DRM_MODE_ATOMIC_TEST_ONLY |
+								DRM_MODE_ATOMIC_ALLOW_MODESET,
+								NULL);
+
+			if (ret == -EINVAL) {
+				igt_info("Driver rejects the %d Hz mode, skipping\n", vrefresh);
+				continue;
+			}
+			igt_assert_eq(ret, 0);
+		}
+
+		commit_without_modeset(data);
 
 		rate[0] = igt_kms_frame_time_from_vrefresh(vrefresh);
 		result = flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
 		igt_assert_f(result > 75,
 			     "Refresh rate (%d Hz) %"PRIu64"ns: Target threshold not reached, result was %u%%\n",
 			     vrefresh, rate[0], result);
+		/* Same vtotal as the start mode means no switch happened. */
+		if (virtual_mode.vtotal != data->switch_modes[HIGH_RR_MODE].vtotal)
+			tested = true;
 	}
+
+	igt_skip_on_f(!tested, "%s: No valid virtual mode in the VRR range.\n",
+		      igt_output_name(output));
 }
 
 /**
@@ -1478,35 +1524,35 @@ int igt_main_args("drs:", long_opts, help_str, opt_handler, &data)
 	igt_subtest_with_dynamic("max-min")
 		run_vrr_test(&data, test_basic, TEST_MAXMIN);
 
+	igt_describe("Test to switch RR seamlessly without modeset.");
+	igt_subtest_with_dynamic("seamless-rr-switch-vrr")
+		run_vrr_test(&data, test_seamless_rr_basic, TEST_SEAMLESS_VRR);
+
+	igt_describe("Tests that VRR is enabled without modeset and that the difference "
+		     "between flip timestamps converges to the requested rate");
+	igt_subtest_with_dynamic("flip-basic-fastset")
+		run_vrr_test(&data, test_basic, TEST_FASTSET);
+
+	igt_describe("Switch to every virtual mode in the VRR range, from the highest to the lowest "
+		     "refresh rate, without modeset.");
+	igt_subtest_with_dynamic("seamless-rr-switch-virtual-top-down")
+		run_vrr_test(&data, test_seamless_virtual_rr_basic,
+			     TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN);
+
+	igt_describe("Switch to every virtual mode in the VRR range, from the lowest to the highest "
+		     "refresh rate, without modeset.");
+	igt_subtest_with_dynamic("seamless-rr-switch-virtual-bottom-up")
+		run_vrr_test(&data, test_seamless_virtual_rr_basic,
+			     TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP);
+
 	igt_subtest_group() {
 		igt_fixture()
 			igt_require_intel(data.drm_fd);
 
-		igt_describe("Test to switch RR seamlessly without modeset.");
-		igt_subtest_with_dynamic("seamless-rr-switch-vrr")
-			run_vrr_test(&data, test_seamless_rr_basic, TEST_SEAMLESS_VRR);
-
 		igt_describe("Test to switch RR seamlessly without modeset.");
 		igt_subtest_with_dynamic("seamless-rr-switch-drrs")
 			run_vrr_test(&data, test_seamless_rr_basic, TEST_SEAMLESS_DRRS);
 
-		igt_describe("Tests that VRR is enabled without modeset and that the difference "
-			     "between flip timestamps converges to the requested rate");
-		igt_subtest_with_dynamic("flip-basic-fastset")
-			run_vrr_test(&data, test_basic, TEST_FASTSET);
-
-		igt_describe("Switch to every virtual mode in the VRR range, from the highest to the lowest "
-			     "refresh rate, without modeset.");
-		igt_subtest_with_dynamic("seamless-rr-switch-virtual-top-down")
-			run_vrr_test(&data, test_seamless_virtual_rr_basic,
-				     TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN);
-
-		igt_describe("Switch to every virtual mode in the VRR range, from the lowest to the highest "
-			     "refresh rate, without modeset.");
-		igt_subtest_with_dynamic("seamless-rr-switch-virtual-bottom-up")
-			run_vrr_test(&data, test_seamless_virtual_rr_basic,
-				     TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP);
-
 		igt_describe("Test to validate the link-off between active frames in "
 			     "non-PSR operation.");
 		igt_subtest_with_dynamic("lobf") {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

