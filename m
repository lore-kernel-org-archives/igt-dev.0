Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726CF606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 05:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lkcNejJq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2718410E0BC;
	Wed,  9 Dec 2026 05:53:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4BA610E15A
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 05:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796795419; x=1828331419;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=G3MlpxZJj6MBT8KWxg17mq2yYUxTcOZfTRh38ReVORU=;
 b=lkcNejJq044UCflrcW7ev3k2eWuPdknIhS42tTFtHOpJqB69U1xAA50N
 TRNHmSk65MzHSg8JxVGjsLQjJcDTO8LGjbVkfs/QGlFXXRkEJjaBGOiHB
 RbCgQTV9sWHTZAmyZVHlLd6g/lNBZInpURVsOPDJMKgF39WlXYGk9nYti
 isMgr2xfVTb9xzcyhX2FJzxPhczvKhlbr14WR/kqRjfWQulimU9t1GAoX
 ollttR0eW0f9EaW6kM9szcrH13rVsxuvMPMi9XjFpWYU/3SkpLoxvlCK3
 qLhza2y2IfnSjlcMPZSh6fLROZl41wSzpZ/KUCM3JE3aX572c7PIl2r1R A==;
X-CSE-ConnectionGUID: rDIJKn9STumKg7FdyPvqBg==
X-CSE-MsgGUID: N56daACATHaN9+HjrbQqlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5671497"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5671497"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 21:50:16 -0800
X-CSE-ConnectionGUID: CINve3ySSiuXf1aWyhJEKw==
X-CSE-MsgGUID: mY/3r5fTTpqsep1Y6N/ZTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15089002"
Received: from shawnle1-z890-eagle-wifi7.itwn.intel.com ([10.225.64.208])
 by fmviesa004.fm.intel.com with ESMTP; 08 Dec 2026 21:50:15 -0800
From: Lee Shawn C <shawn.c.lee@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Naladala Ramanaidu <ramanaidu.naladala@intel.com>,
 Lee Shawn C <shawn.c.lee@intel.com>
Subject: [PATCH v13 2/2] tests/kms_vrr: add top-down/bottom-up full range
 virtual RR subtests
Date: Wed,  9 Dec 2026 05:48:21 +0000
Message-ID: <20261209054821.1548023-3-shawn.c.lee@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209054821.1548023-1-shawn.c.lee@intel.com>
References: <20261209054821.1548023-1-shawn.c.lee@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Split seamless-rr-switch-virtual into two subtests that sweep the whole
VRR range in 10 Hz steps:
  - seamless-rr-switch-virtual-top-down: highest -> lowest refresh rate
  - seamless-rr-switch-virtual-bottom-up: lowest -> highest refresh rate

The test always starts from the highest refresh rate mode. Virtual modes
are derived from it, so they keep its pixel clock and every transition
is a fastset. Allow both subtests on a single mode panel with a VRR
range, or when all modes share one pixel clock. Allow only top-down when
the pixel clocks differ. Skip on non-eDP panels, when there is no usable
VRR range and when the start mode is not the highest one.

Also skip virtual modes whose vtotal exceeds the 8192 hardware limit.

v2: Fix build failure by adding documentation for the new subtest.
v3: Remove unnecessary '!!' operator when assigning to bool.
v4: Add full-range (top-down/bottom-up) subtests.
v5: Fix build failure for the new subtest.
v6: Revert commit 862eb176244f.
v7: Don't run the full range test on eDP without multiple refresh rates.
v8: Add is_pixel_clock_identical() helper.
v9: Add ALLOW_MODESET flag to the initial commit request.
v10: Rebase on top of latest upstream master (commit 05c13a14f7f8).
v11: Differentiate top-down/bottom-up descriptions, use igt_skip().
v12: Replace the helper with virtual_rr_supported(): always start from
     the highest mode, allow both sweeps for a single mode panel or
     identical clocks and only top-down for different clocks. Widen
     vtotal to 32 bit, fix format specifiers and make the subtest
     descriptions distinct.
v13: Skip when the VRR range is empty or has a single point.
     Sweep in 10 Hz steps and always test both ends of the range.

Cc: Naladala Ramanaidu <ramanaidu.naladala@intel.com>
Signed-off-by: Lee Shawn C <shawn.c.lee@intel.com>
---
 tests/kms_vrr.c | 165 ++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 140 insertions(+), 25 deletions(-)

diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
index 0102afe203dc..5c8b95d1fb2f 100644
--- a/tests/kms_vrr.c
+++ b/tests/kms_vrr.c
@@ -64,9 +64,13 @@
  * Description: Test to switch RR seamlessly without modeset.
  * Mega feature: General Display Features
  *
- * SUBTEST: seamless-rr-switch-virtual
- * Description: Test to create a Virtual Mode in VRR range and switch to it
- * 		without a full modeset.
+ * SUBTEST: seamless-rr-switch-virtual-top-down
+ * Description: Vrr seamless refresh rate switch for virtual modes, traversing
+ *              the full range from the highest to the lowest refresh rate.
+ *
+ * SUBTEST: seamless-rr-switch-virtual-bottom-up
+ * Description: Vrr seamless refresh rate switch for virtual modes, traversing
+ *              the full range from the lowest to the highest refresh rate.
  *
  * SUBTEST: lobf
  * Description: Test to validate link-off between active frames in non-psr
@@ -108,6 +112,9 @@
 
 #define LOBF_IDLE_DURATION_NS (1000000000ull)
 
+/* Refresh rate step (Hz) of the virtual RR sweeps. */
+#define VIRTUAL_RR_STEP_HZ 10
+
 enum {
 	TEST_BASIC = 1 << 0,
 	TEST_DPMS = 1 << 1,
@@ -115,9 +122,10 @@ enum {
 	TEST_FLIPLINE = 1 << 3,
 	TEST_SEAMLESS_VRR = 1 << 4,
 	TEST_SEAMLESS_DRRS = 1 << 5,
-	TEST_SEAMLESS_VIRTUAL_RR = 1 << 6,
-	TEST_FASTSET = 1 << 7,
-	TEST_MAXMIN = 1 << 8,
+	TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN = 1 << 6,
+	TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP = 1 << 7,
+	TEST_FASTSET = 1 << 8,
+	TEST_MAXMIN = 1 << 9,
 	TEST_LINK_OFF = 1 << 10,
 	TEST_NEGATIVE = 1 << 11,
 	TEST_FORCE_RR = 1 << 12,
@@ -296,13 +304,82 @@ low_rr_mode_with_same_res(igt_output_t *output, unsigned int vrr_min)
 	return mode;
 }
 
-static void
-virtual_rr_vrr_range_mode(drmModeModeInfo *mode, float virtual_refresh_rate)
+static bool
+virtual_rr_vrr_range_mode(data_t *data, drmModeModeInfo *mode, float virtual_refresh_rate)
 {
 	uint64_t clock_hz = mode->clock * 1000;
+	uint32_t virtual_vtotal;
+
+	virtual_vtotal = clock_hz / (mode->htotal * virtual_refresh_rate);
+	if (is_intel_device(data->drm_fd) && virtual_vtotal > 8192) {
+		igt_info("VTotal (%u) exceeds 8192 at %.2f Hz, skipping\n",
+			 virtual_vtotal, virtual_refresh_rate);
+		return false;
+	}
 
-	mode->vtotal = clock_hz / (mode->htotal * virtual_refresh_rate);
+	mode->vsync_start = virtual_vtotal - (mode->vtotal - mode->vsync_start);
+	mode->vsync_end   = virtual_vtotal - (mode->vtotal - mode->vsync_end);
+	mode->vtotal = virtual_vtotal;
 	mode->vrefresh = virtual_refresh_rate;
+	return true;
+}
+
+/*
+ * Virtual RR modes are derived from the HIGH_RR mode, so they all keep its
+ * pixel clock and every transition stays a fastset. That is only meaningful
+ * on an eDP panel when the mode we start from is the highest one. A panel
+ * with a single mode (a VRR range only) is supported too.
+ *
+ * @same_clock is cleared when another refresh rate uses a different pixel
+ * clock than the start mode.
+ */
+static bool
+virtual_rr_supported(data_t *data, igt_output_t *output, bool *same_clock)
+{
+	drmModeConnector *connector = output->config.connector;
+	drmModeModeInfo *high = &data->switch_modes[HIGH_RR_MODE];
+
+	*same_clock = true;
+
+	if (connector->connector_type != DRM_MODE_CONNECTOR_eDP) {
+		igt_debug("Connector %s is not eDP\n", output->name);
+		return false;
+	}
+
+	/* No usable VRR range: nothing to sweep, and 0 Hz would divide by zero. */
+	if (!data->range.min || data->range.max <= data->range.min) {
+		igt_debug("%s: no usable VRR range (%u-%u Hz)\n",
+			  output->name, data->range.min, data->range.max);
+		return false;
+	}
+
+	for (int i = 0; i < connector->count_modes; i++) {
+		drmModeModeInfo *mode = &connector->modes[i];
+
+		if (mode->hdisplay != high->hdisplay ||
+		    mode->vdisplay != high->vdisplay)
+			continue;
+
+		/* Starting from a lower mode is not allowed. */
+		if (mode->vrefresh > high->vrefresh &&
+		    mode->vrefresh <= data->range.max) {
+			igt_debug("%s: mode %ux%u@%u is higher than the start mode\n",
+				  output->name, mode->hdisplay, mode->vdisplay,
+				  mode->vrefresh);
+			return false;
+		}
+
+		if (mode->vrefresh != high->vrefresh) {
+			igt_debug("Multiple RR panel: %u kHz/%u Hz vs %u kHz/%u Hz (%s clock)\n",
+				  high->clock, high->vrefresh,
+				  mode->clock, mode->vrefresh,
+				  mode->clock == high->clock ? "same" : "different");
+			if (mode->clock != high->clock)
+				*same_clock = false;
+		}
+	}
+
+	return true;
 }
 
 /* Read min and max vrr range from the connector debugfs. */
@@ -991,11 +1068,24 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
 			       igt_output_t *output, uint32_t flags)
 {
 	uint32_t result;
-	unsigned int vrefresh;
+	int vrefresh;
 	uint64_t rate[] = {0};
-	uint32_t step_size;
+	int start, end, step;
+	bool same_clock, done = false;
 	drmModeModeInfo virtual_mode;
 
+	igt_skip_on_f(!virtual_rr_supported(data, output, &same_clock),
+		      "%s: Needs an eDP panel with a VRR range, starting from its highest mode.\n",
+		      igt_output_name(output));
+
+	/*
+	 * Single mode or identical clocks: both sweeps are allowed.
+	 * Different clocks: only the top-down sweep (high to low) is allowed.
+	 */
+	igt_skip_on_f(!same_clock && (flags & TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP),
+		      "%s: Panel modes use different pixel clocks, only top-down is allowed.\n",
+		      igt_output_name(output));
+
 	igt_info("Use HIGH_RR Mode as default\n");
 	kmstest_dump_mode(&data->switch_modes[HIGH_RR_MODE]);
 
@@ -1007,35 +1097,52 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
 	 * switch to highest refresh rate mode.
 	 */
 	igt_output_override_mode(output, &data->switch_modes[HIGH_RR_MODE]);
-	igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_PAGE_FLIP_EVENT, NULL) == 0);
+	igt_assert(igt_display_try_commit_atomic(&data->display,
+						 DRM_MODE_PAGE_FLIP_EVENT |
+						 DRM_MODE_ATOMIC_ALLOW_MODESET,
+						 NULL) == 0);
 
 	result = flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
 	igt_assert_f(result > 75,
 		     "Refresh rate (%u Hz) %"PRIu64"ns: Target threshold not reached, result was %u%%\n",
 		     data->switch_modes[HIGH_RR_MODE].vrefresh, rate[0], result);
 
-	/*
-	 * Calculate step size by considering the no. of steps required to
-	 * reach Vmin to Vmax as 5.
-	 */
-	step_size = (data->range.max - data->range.min) / 5;
-
 	/* Switch to Virtual RR */
 	virtual_mode = *igt_output_get_mode(output);
 
-	for (vrefresh = data->range.min + step_size; vrefresh < data->range.max; vrefresh += step_size) {
-		virtual_rr_vrr_range_mode(&virtual_mode, vrefresh);
+	if (flags & TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN) {
+		start = data->range.max;
+		end = data->range.min;
+		step = -VIRTUAL_RR_STEP_HZ;
+	} else {
+		start = data->range.min;
+		end = data->range.max;
+		step = VIRTUAL_RR_STEP_HZ;
+	}
+
+	for (vrefresh = start; !done; vrefresh += step) {
+		/* Clamp the last step, so the end of the range is always tested. */
+		if ((step > 0 && vrefresh >= end) ||
+		    (step < 0 && vrefresh <= end)) {
+			vrefresh = end;
+			done = true;
+		}
 
-		igt_info("Requesting Virtual Mode with Refresh Rate (%u Hz): \n", vrefresh);
+		if (!virtual_rr_vrr_range_mode(data, &virtual_mode, vrefresh))
+			continue;
+
+		igt_info("Requesting Virtual Mode with Refresh Rate (%d Hz): \n", vrefresh);
 		kmstest_dump_mode(&virtual_mode);
 
 		igt_output_override_mode(output, &virtual_mode);
+
+		igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_ATOMIC_TEST_ONLY, NULL) == 0);
 		igt_assert(igt_display_try_commit_atomic(&data->display, 0, NULL) == 0);
 
 		rate[0] = igt_kms_frame_time_from_vrefresh(vrefresh);
 		result = flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
 		igt_assert_f(result > 75,
-			     "Refresh rate (%u Hz) %"PRIu64"ns: Target threshold not reached, result was %u%%\n",
+			     "Refresh rate (%d Hz) %"PRIu64"ns: Target threshold not reached, result was %u%%\n",
 			     vrefresh, rate[0], result);
 	}
 }
@@ -1390,9 +1497,17 @@ int igt_main_args("drs:", long_opts, help_str, opt_handler, &data)
 		igt_subtest_with_dynamic("flip-basic-fastset")
 			run_vrr_test(&data, test_basic, TEST_FASTSET);
 
-		igt_describe("Test to switch to any custom virtual mode in VRR range without modeset.");
-		igt_subtest_with_dynamic("seamless-rr-switch-virtual")
-			run_vrr_test(&data, test_seamless_virtual_rr_basic, TEST_SEAMLESS_VIRTUAL_RR);
+		igt_describe("Switch to every virtual mode in the VRR range, from the highest to the lowest "
+			     "refresh rate, without modeset.");
+		igt_subtest_with_dynamic("seamless-rr-switch-virtual-top-down")
+			run_vrr_test(&data, test_seamless_virtual_rr_basic,
+				     TEST_SEAMLESS_VIRTUAL_RR_TOP_DOWN);
+
+		igt_describe("Switch to every virtual mode in the VRR range, from the lowest to the highest "
+			     "refresh rate, without modeset.");
+		igt_subtest_with_dynamic("seamless-rr-switch-virtual-bottom-up")
+			run_vrr_test(&data, test_seamless_virtual_rr_basic,
+				     TEST_SEAMLESS_VIRTUAL_RR_BOTTOM_UP);
 
 		igt_describe("Test to validate the link-off between active frames in "
 			     "non-PSR operation.");
-- 
2.53.0

