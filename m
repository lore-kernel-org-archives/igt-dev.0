Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C151606A331
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 05:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qRWBcK+Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA61F10E589;
	Sat, 19 Dec 2026 05:16:22 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0758010E4FD
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 05:12:05 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9243bd38af6so66135076d6.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 21:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797657125; x=1798261925;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=tKnRB7UbSPrNSDxPA9rQ+Pb4DEDZnEpDrsTTRWyDTbg=;
 b=qRWBcK+Q3r1+esWvUHfyBUmnR851xTn4/hPqbzyI7FF2EURyrAHyLHW37U/u0iShAE
 8IUfp9OtI/ih0xwKDgqxVFqWT9LUnLCdLfO0bToQyx7IM5nE8PP0jZm6Mvy/DoOU5Pv9
 F4zJj+Eivv1iVEXRglCJTtkG+nzf1HTovrrs50UcSCa01Qjap82ouSRCgzjaodPkzZ0p
 Yt3ev+nWbL1NMpZ8SS/pliqrUjCVnzxAbFu7s6pihRgJZ+gLPEHO1YMsm+PvdZUIy7GN
 tHKtb+tMjS1knVfzMnnka52rftB6cSzR+B7k7D26PwHGlkM572AHut4qshTneyubYeUK
 Sh9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797657125; x=1798261925;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tKnRB7UbSPrNSDxPA9rQ+Pb4DEDZnEpDrsTTRWyDTbg=;
 b=HbNpgOsX4vcsOkSQhjVHDNtX+rXbrrjhN8vRmt9HGnMPyxM+TqL2dJx4Jj5aES3t3I
 8qrpr6hpGQlnHBGh/XtCeJpJxxf8UfgYr/yH+tWbnsyY1u43kvvd7ym6MXSzMT9z/bs5
 8xxpO74vEJE4CNEVFdZBF9TDehNe35hK/R8++JFjAg/R2Kg7IH1pVKH43P/qEi5Qam/Z
 bwYrrQEzNVPpAfLWsMa1vOP9guHCc/MBmgvXzwsveUnmPbYCJ/zGNZOQg3r0JA2dCAzK
 P7AIYgVdi30+aJe8uv3tJYS7fAfBZsLd9SXx9/XbSubW4u3E5r1+BYIKLg00SwqRUA9T
 pu3g==
X-Gm-Message-State: AB4q+uHSWVfQVdik5EsW+KFWg2F9MY0CkfME/+FZl8V6uzH4/BkMVtxX
 sPp0bFbzAxzdKr3ur5SNUbteyTydqC6VZHTAqtHVWQ/rg2juddnhnZRK/6Ay6PCIvq6nXzj42F0
 HRgo+sfJyoS6g73lJ1Y3RwuEZe2rKgCxYnNhaUrxbi16m0UTjvKaGl5qwO1G5LftLAWaOtUqlVz
 v97doQ+Vu85ynDIn4kEjkFtTIqBiSYsHDCsOrgAI2Jg3otfqo4/W/kJ7scgLu48LWri50=
X-Received: from qvbqm11.prod.google.com
 ([2002:a05:6214:568b:b0:921:db0b:c385])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:498a:b0:91e:9309:ee5e with SMTP id
 6a1803df08f44-92471d5e4eamr9468886d6.56.1797657124511; 
 Fri, 18 Dec 2026 21:12:04 -0800 (PST)
Date: Sat, 19 Dec 2026 00:11:59 -0500
In-Reply-To: <20261219051159.3731424-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219051159.3731424-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219051159.3731424-3-markyacoub@google.com>
Subject: [PATCH i-g-t v2 2/2] tests/kms_vrr: Allow seamless VRR and fastset
 subtests on all drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Naladala Ramanaidu <ramanaidu.naladala@intel.com>,
 Jeevan B <jeevan.b@intel.com>, 
 "=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?=" <ville.syrjala@linux.intel.com>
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

v2:
- Also check vrefresh !=3D HIGH_RR_MODE.vrefresh before marking a virtual
  mode switch as tested (Brett).
- Wrap the two moved igt_describe() lines under 100 columns (Brett).
- Drop the v1 setup-commit flip-event patch that regressed
  seamless-rr-switch-virtual-top-down on Xe.CI.FULL.

Cc: Naladala Ramanaidu <ramanaidu.naladala@intel.com>
Cc: Jeevan B <jeevan.b@intel.com>
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Brett Brotherton <bbrotherton@google.com>
---
 tests/kms_vrr.c | 115 ++++++++++++++++++++++++++++++++++--------------
 1 file changed, 81 insertions(+), 34 deletions(-)

diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
index eb5eb302d..dd86a0782 100644
--- a/tests/kms_vrr.c
+++ b/tests/kms_vrr.c
@@ -305,14 +305,18 @@ low_rr_mode_with_same_res(igt_output_t *output, unsig=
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
@@ -420,6 +424,26 @@ static bool vrr_capable(igt_output_t *output)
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
+	igt_skip_on_f(ret =3D=3D -EINVAL && !is_intel_device(data->drm_fd) &&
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
@@ -428,9 +452,12 @@ static void set_vrr_on_crtc(data_t *data, igt_crtc_t *=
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
@@ -1041,7 +1068,7 @@ test_seamless_rr_basic(data_t *data, igt_crtc_t *crtc=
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
@@ -1053,7 +1080,7 @@ test_seamless_rr_basic(data_t *data, igt_crtc_t *crtc=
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
@@ -1071,7 +1098,7 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc=
_t *crtc,
 	int vrefresh;
 	uint64_t rate[] =3D {0};
 	int start, end, step;
-	bool same_clock, done =3D false;
+	bool same_clock, done =3D false, tested =3D false;
 	drmModeModeInfo virtual_mode;
=20
 	igt_skip_on_f(!virtual_rr_supported(data, output, &same_clock),
@@ -1136,15 +1163,35 @@ test_seamless_virtual_rr_basic(data_t *data, igt_cr=
tc_t *crtc,
=20
 		igt_output_override_mode(output, &virtual_mode);
=20
-		igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_ATOMIC=
_TEST_ONLY, NULL) =3D=3D 0);
-		igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) =3D=3D=
 0);
+		/* Other drivers may not support every timing in the range. */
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
@@ -1481,35 +1528,35 @@ int igt_main_args("drs:", long_opts, help_str, opt_=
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

