Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CEF4606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 08:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NyGAzrJy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D049810E47A;
	Tue, 22 Dec 2026 08:37:29 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA8B810F810
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 08:36:19 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9525571f5ccso120158385a.3
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 00:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797928579; x=1798533379;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CBoOFkF9teMtM+tH9WzRNo1dGbr+TVHivqHQq+4nNp4=;
 b=NyGAzrJyDKUA6dlDYmLKN6BitP58H7S7crURzr6H9k/5k/3y/6NOlRu7woDDEkpQx1
 Uw1l8tWDAE3Hojx9VZ+t6GW+X/u1hj/a8stZ8r7H6Ij00Wq7nVng/TkzOL4apjNzSNYa
 zv7XWA5Q8SiGBPdADd68+pJB6n8Yj07VPdK8ar1Pnsesl2jgvEtfGjk8A76/DsfRvgP1
 4xSjzacT0Ikn19pEO/PQ+EGRtiu9MDN+RTZC00zwMFRf8EB0/oC5C75Z4qKBHZIOQAew
 0dKFVAZHKhimlR17PSf2uxBZDqI7my6aXf/mLyGNyauH2m4F1TXBPF03ylNS9lQas178
 EFyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797928579; x=1798533379;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CBoOFkF9teMtM+tH9WzRNo1dGbr+TVHivqHQq+4nNp4=;
 b=EFtmA+xt+A6h6Hs4AelMSgKrkWgOWJou1bekfWfRcRGkwUCraGn72bzudsYKOvTn/D
 AOY7VHlDO2XqV9Pllmead7n7uCkH8j3biZ5ZlNlPNnhAQnbZ4tYSPgGSU/R5HAxHY6/v
 V8o943PQ3uQQ7Ip0RGQXaU/aL+aJkVKGxQ0sGST1aiLBaZoxzweKFNUcDA3Sl3SpOpO0
 dmF8IsHQ4dQduEAB+A+VOYBraAD8ceUpz/R4lKY0l+q1DW/2vEK+heUW06Aj8Gq4n2PO
 mSKt7SpjKXK0oSa/dKgfgnlVYeekrquDCQMDGa59hlGrEzfVDsYN2AO5eV3imbfCYhva
 s1bg==
X-Gm-Message-State: AB4q+uGW3uVxQT2sfluerudgtVUkCdhocyH2egmQXyLd2geufBpsDNR8
 rb36L07sTchXO+Qi9z0q/Nn+QE0Z+q5uBa+6PTNBiLUGEBPVLFRyD7iC3Kq6DEDJMHLeDKnSvbG
 oe7vK2jn2Z2m39GWmpzxIdGzuG5z6Y6K9imyMcifz9IUU04pLRKIxPY4LU8TvF99HCOasp/VI1K
 +bLQCOX6HzY7ikGyIdJNBbExVaS3DCG5fOdIstzr/5rJsUQv1+OrN0CZgxGdhGqNMczX4=
X-Received: from qkpm19.prod.google.com ([2002:a05:620a:2913:b0:94c:9738:ee1a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:44c7:b0:951:ff81:1d8e with SMTP id
 af79cd13be357-95627a356ddmr191739585a.2.1797928578616; 
 Tue, 22 Dec 2026 00:36:18 -0800 (PST)
Date: Tue, 22 Dec 2026 03:36:17 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222083617.1418575-1-markyacoub@google.com>
Subject: [PATCH i-g-t v3] tests/kms_vrr: Allow seamless VRR and fastset
 subtests on all drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: ramanaidu.naladala@intel.com, jeevan.b@intel.com, 
 ville.syrjala@linux.intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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
VRR range yields a valid virtual mode. Skipping an empty virtual RR
sweep applies to all drivers including Intel (where a sweep with every
rate filtered out previously passed without testing a switch).

Move these four subtests out of the igt_require_intel() subtest group
while keeping Intel-specific seamless-rr-switch-drrs, lobf, and
lobf-dc3co gated, and move the Driver requirement doc tag from the
top-level TEST header to the Intel-only subtests.

v2:
- Also check vrefresh !=3D HIGH_RR_MODE.vrefresh before marking a virtual
  mode switch as tested (Brett).
- Wrap the two moved igt_describe() lines under 100 columns (Brett).
- Drop the v1 setup-commit flip-event patch that regressed
  seamless-rr-switch-virtual-top-down on Xe.CI.FULL.

v3:
- Drop merged patch 1/2 (44c328201fab).
- Pull the TEST_ONLY | ALLOW_MODESET ioctl out of igt_skip_on_f() in
  commit_without_modeset() (Jeevan).
- Clarify the two failure paths in test_seamless_virtual_rr_basic()
  with an inline comment (Jeevan).
- Note in the commit message that empty virtual RR sweeps now skip on
  Intel too (Jeevan).
- Move Driver requirement: i915, xe from the TEST header to the
  Intel-only subtests (Jeevan).

Cc: Naladala Ramanaidu <ramanaidu.naladala@intel.com>
Cc: Jeevan B <jeevan.b@intel.com>
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Brett Brotherton <bbrotherton@google.com>
---
 tests/kms_vrr.c | 126 ++++++++++++++++++++++++++++++++++--------------
 1 file changed, 91 insertions(+), 35 deletions(-)

diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
index eb5eb302d..ba0c8c2c9 100644
--- a/tests/kms_vrr.c
+++ b/tests/kms_vrr.c
@@ -24,7 +24,6 @@
  * TEST: kms vrr
  * Category: Display
  * Description: Test to validate diffent features of VRR
- * Driver requirement: i915, xe
  * Mega feature: Adaptive Sync
  */
=20
@@ -62,6 +61,7 @@
  *
  * SUBTEST: seamless-rr-switch-drrs
  * Description: Test to switch RR seamlessly without modeset.
+ * Driver requirement: i915, xe
  * Mega feature: General Display Features
  *
  * SUBTEST: seamless-rr-switch-virtual-top-down
@@ -75,6 +75,7 @@
  * SUBTEST: lobf
  * Description: Test to validate link-off between active frames in non-psr
  *              operation
+ * Driver requirement: i915, xe
  *
  * SUBTEST: max-min
  * Description: Oscillates between highest and lowest refresh each frame f=
or
@@ -85,14 +86,17 @@
  *
  * SUBTEST: lobf-dc3co
  * Description: Test DC3CO entry during LOBF.
+ * Driver requirement: i915, xe
  *
  * SUBTEST: cmrr-desktop-mode
  * Description: Test to set a desktop mode CMRR target refresh rate and ve=
rify
  *              it is correctly applied.
+ * Driver requirement: i915, xe
  *
  * SUBTEST: cmrr-video-mode
  * Description: Test to set standard video timing refresh rates via CMRR
  *              and verify each target rate is correctly applied.
+ * Driver requirement: i915, xe
  */
=20
 #define NSECS_PER_SEC (1000000000ull)
@@ -305,14 +309,18 @@ low_rr_mode_with_same_res(igt_output_t *output, unsig=
ned int vrr_min)
 }
=20
 static bool
-virtual_rr_vrr_range_mode(data_t *data, drmModeModeInfo *mode, float virtu=
al_refresh_rate)
+virtual_rr_vrr_range_mode(data_t *data, drmModeModeInfo *mode, double virt=
ual_refresh_rate)
 {
-	uint64_t clock_hz =3D mode->clock * 1000;
-	uint32_t virtual_vtotal;
+	uint64_t clock_hz =3D (uint64_t)mode->clock * 1000;
+	uint64_t virtual_vtotal;
=20
 	virtual_vtotal =3D clock_hz / (mode->htotal * virtual_refresh_rate);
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
@@ -420,6 +428,27 @@ static bool vrr_capable(igt_output_t *output)
 	return igt_output_get_prop(output, IGT_CONNECTOR_VRR_CAPABLE);
 }
=20
+/*
+ * Commits the pending state without a modeset. Only Intel guarantees that
+ * VRR and refresh rate changes need no modeset, so other drivers skip if =
the
+ * kernel asks for one.
+ */
+static void commit_without_modeset(data_t *data)
+{
+	int ret =3D igt_display_try_commit_atomic(&data->display,
+						DRM_MODE_ATOMIC_TEST_ONLY, NULL);
+
+	if (ret =3D=3D -EINVAL && !is_intel_device(data->drm_fd)) {
+		if (!igt_display_try_commit_atomic(&data->display,
+						   DRM_MODE_ATOMIC_TEST_ONLY |
+						   DRM_MODE_ATOMIC_ALLOW_MODESET,
+						   NULL))
+			igt_skip("Driver needs a modeset for this change.\n");
+	}
+	igt_assert_eq(ret, 0);
+	igt_display_commit_atomic(&data->display, 0, NULL);
+}
+
 /* Toggles variable refresh rate on the pipe. */
 static void set_vrr_on_crtc(data_t *data, igt_crtc_t *crtc,
 			    bool need_modeset, bool enabled)
@@ -428,9 +457,12 @@ static void set_vrr_on_crtc(data_t *data, igt_crtc_t *=
crtc,
 				    IGT_CRTC_VRR_ENABLED,
 				    enabled);
=20
-	igt_assert(igt_display_try_commit_atomic(&data->display,
-						 need_modeset ? DRM_MODE_ATOMIC_ALLOW_MODESET : 0,
-						 NULL) =3D=3D 0);
+	if (!need_modeset) {
+		commit_without_modeset(data);
+		return;
+	}
+
+	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, =
NULL);
 }
=20
 static void paint_bar(cairo_t *cr, unsigned int x, unsigned int y,
@@ -1041,7 +1073,7 @@ test_seamless_rr_basic(data_t *data, igt_crtc_t *crtc=
, igt_output_t *output,
 	igt_info("Switch to LOW_RR Mode (VRR: %s): ", vrr ? "ON" : "OFF");
 	kmstest_dump_mode(&data->switch_modes[LOW_RR_MODE]);
 	igt_output_override_mode(output, &data->switch_modes[LOW_RR_MODE]);
-	igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) =3D=3D =
0);
+	commit_without_modeset(data);
=20
 	rate[0] =3D vtest_ns.min;
 	result =3D flip_and_measure(data, output, rate, 1, data->duration_ns);
@@ -1053,7 +1085,7 @@ test_seamless_rr_basic(data_t *data, igt_crtc_t *crtc=
, igt_output_t *output,
 	igt_info("Switch back to HIGH_RR Mode (VRR: %s): ", vrr ? "ON" : "OFF");
 	kmstest_dump_mode(&data->switch_modes[HIGH_RR_MODE]);
 	igt_output_override_mode(output, &data->switch_modes[HIGH_RR_MODE]);
-	igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) =3D=3D =
0);
+	commit_without_modeset(data);
=20
 	rate[0] =3D vtest_ns.rate_ns;
 	result =3D flip_and_measure(data, output, rate, 1, data->duration_ns);
@@ -1071,7 +1103,7 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc=
_t *crtc,
 	int vrefresh;
 	uint64_t rate[] =3D {0};
 	int start, end, step;
-	bool same_clock, done =3D false;
+	bool same_clock, done =3D false, tested =3D false;
 	drmModeModeInfo virtual_mode;
=20
 	igt_skip_on_f(!virtual_rr_supported(data, output, &same_clock),
@@ -1136,15 +1168,39 @@ test_seamless_virtual_rr_basic(data_t *data, igt_cr=
tc_t *crtc,
=20
 		igt_output_override_mode(output, &virtual_mode);
=20
-		igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_ATOMIC=
_TEST_ONLY, NULL) =3D=3D 0);
-		igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) =3D=3D=
 0);
+		/*
+		 * Skip individual rates that the driver rejects outright, while
+		 * commit_without_modeset() below skips the subtest if a modeset
+		 * is required.
+		 */
+		if (!is_intel_device(data->drm_fd)) {
+			int ret =3D igt_display_try_commit_atomic(&data->display,
+								DRM_MODE_ATOMIC_TEST_ONLY |
+								DRM_MODE_ATOMIC_ALLOW_MODESET,
+								NULL);
+
+			if (ret =3D=3D -EINVAL) {
+				igt_info("Driver rejects the %d Hz mode, skipping\n", vrefresh);
+				continue;
+			}
+			igt_assert_eq(ret, 0);
+		}
+
+		commit_without_modeset(data);
=20
 		rate[0] =3D igt_kms_frame_time_from_vrefresh(vrefresh);
 		result =3D flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
 		igt_assert_f(result > 75,
 			     "Refresh rate (%d Hz) %"PRIu64"ns: Target threshold not reached, r=
esult was %u%%\n",
 			     vrefresh, rate[0], result);
+		/* Same vrefresh or vtotal as the start mode means no switch happened. *=
/
+		if (vrefresh !=3D data->switch_modes[HIGH_RR_MODE].vrefresh &&
+		    virtual_mode.vtotal !=3D data->switch_modes[HIGH_RR_MODE].vtotal)
+			tested =3D true;
 	}
+
+	igt_skip_on_f(!tested, "%s: No valid virtual mode in the VRR range.\n",
+		      igt_output_name(output));
 }
=20
 /**
@@ -1481,35 +1537,35 @@ int igt_main_args("drs:", long_opts, help_str, opt_=
handler, &data)
 	igt_subtest_with_dynamic("max-min")
 		run_vrr_test(&data, test_basic, TEST_MAXMIN);
=20
+	igt_describe("Test to switch RR seamlessly without modeset.");
+	igt_subtest_with_dynamic("seamless-rr-switch-vrr")
+		run_vrr_test(&data, test_seamless_rr_basic, TEST_SEAMLESS_VRR);
+
+	igt_describe("Tests that VRR is enabled without modeset and that the diff=
erence "
+		     "between flip timestamps converges to the requested rate");
+	igt_subtest_with_dynamic("flip-basic-fastset")
+		run_vrr_test(&data, test_basic, TEST_FASTSET);
+
+	igt_describe("Switch to every virtual mode in the VRR range, from the hig=
hest to the "
+		     "lowest refresh rate, without modeset.");
+	igt_subtest_with_dynamic("seamless-rr-switch-virtual-top-down")
+		run_vrr_test(&data, test_seamless_virtual_rr_basic,
+			     TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN);
+
+	igt_describe("Switch to every virtual mode in the VRR range, from the low=
est to the "
+		     "highest refresh rate, without modeset.");
+	igt_subtest_with_dynamic("seamless-rr-switch-virtual-bottom-up")
+		run_vrr_test(&data, test_seamless_virtual_rr_basic,
+			     TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP);
+
 	igt_subtest_group() {
 		igt_fixture()
 			igt_require_intel(data.drm_fd);
=20
-		igt_describe("Test to switch RR seamlessly without modeset.");
-		igt_subtest_with_dynamic("seamless-rr-switch-vrr")
-			run_vrr_test(&data, test_seamless_rr_basic, TEST_SEAMLESS_VRR);
-
 		igt_describe("Test to switch RR seamlessly without modeset.");
 		igt_subtest_with_dynamic("seamless-rr-switch-drrs")
 			run_vrr_test(&data, test_seamless_rr_basic, TEST_SEAMLESS_DRRS);
=20
-		igt_describe("Tests that VRR is enabled without modeset and that the dif=
ference "
-			     "between flip timestamps converges to the requested rate");
-		igt_subtest_with_dynamic("flip-basic-fastset")
-			run_vrr_test(&data, test_basic, TEST_FASTSET);
-
-		igt_describe("Switch to every virtual mode in the VRR range, from the hi=
ghest to the lowest "
-			     "refresh rate, without modeset.");
-		igt_subtest_with_dynamic("seamless-rr-switch-virtual-top-down")
-			run_vrr_test(&data, test_seamless_virtual_rr_basic,
-				     TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN);
-
-		igt_describe("Switch to every virtual mode in the VRR range, from the lo=
west to the highest "
-			     "refresh rate, without modeset.");
-		igt_subtest_with_dynamic("seamless-rr-switch-virtual-bottom-up")
-			run_vrr_test(&data, test_seamless_virtual_rr_basic,
-				     TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP);
-
 		igt_describe("Test to validate the link-off between active frames in "
 			     "non-PSR operation.");
 		igt_subtest_with_dynamic("lobf") {
--=20
2.98.0.rc2.307.g244b56dba8-goog

