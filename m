Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582FE606A31A
	for <igt-dev@archiver.kernel.org>; Sun, 20 Dec 2026 08:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SMD5yaQA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 064BC88EA1;
	Sun, 20 Dec 2026 08:22:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66A8B10E056
 for <igt-dev@lists.freedesktop.org>; Sun, 20 Dec 2026 08:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797754903; x=1829290903;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=0RCZdzPUM1jIT3VsdFMKUxt1WTZ+etMPmMRrnGT/0Qc=;
 b=SMD5yaQA3RgHRLxr+iZdG+j0QXgX343//GuQpmOFfjH0+M+kCbCwWh15
 iaxLSeh+AQGN//EUdSShfahR+B1FFBIfDZCVpwpzDpFRAroa1k1OfT/3Z
 lMhIFXJXF/4H8oR4oObLb6amAeT2xgP0Hdz7Ow889U3Hvu2eO+1Rhy03v
 U1H3P2dFTH1ZDLctJIsRA6bJHgX/5haWht8MKmV3mEGF3ko3tNdqOUU5q
 /20LW27ApbRqsC8gyUsIo+zvYUjJng6zxo5i9dN1qlFKqmtQGRotTD+1B
 awtx/aarpCpnPgvk/5XjiLAspKROJl9bSdOrFJr3+2ifu79NubvB0jG56 g==;
X-CSE-ConnectionGUID: e7i1cZSTQ9iOGvXomOt0fg==
X-CSE-MsgGUID: aSrTRggfSeaBukzhp3vveA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6868799"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6868799"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 00:21:43 -0800
X-CSE-ConnectionGUID: lzj8wUQWTSSOZQKiFfAdCg==
X-CSE-MsgGUID: mDHJ6qGjRcemwqvf5XK8CQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; d="scan'208";a="18938007"
Received: from avandhic-nuc7i7bnh.iind.intel.com ([10.190.239.45])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 00:21:41 -0800
From: Avandhica S R <avandhica.s.r@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: sowmiya.s@intel.com,
	avandhica.s.r@intel.com,
	jeevan.b@intel.com
Subject: [PATCH i-g-t v1] tests/intel/kms_pm_dc: Addition of FBC and DC states
 concurrency subtest
Date: Sun, 20 Dec 2026 13:50:51 +0530
Message-ID: <20261220082051.1135944-1-avandhica.s.r@intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding concurrent subtest of FBC and DC states. The new tests validate
correct FBC behavior during DC state entry/exit, verify FBC functionality
while the display engine is in low-power states, and exercise concurrent
framebuffer activity with DC transitions. Negative tests are also added
to ensure FBC does not incorrectly allow DC state entry under unsupported
conditions.

Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
---
 tests/intel/kms_pm_dc.c | 306 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 284 insertions(+), 22 deletions(-)

diff --git a/tests/intel/kms_pm_dc.c b/tests/intel/kms_pm_dc.c
index 88e47c32a..49792c8ad 100644
--- a/tests/intel/kms_pm_dc.c
+++ b/tests/intel/kms_pm_dc.c
@@ -47,6 +47,7 @@
 #include "time.h"
 #include "igt_pm.h"
 #include "intel_common.h"
+#include "i915/intel_fbc.h"
 
 /**
  * SUBTEST: dc3co-vpb-simulation
@@ -101,6 +102,40 @@
  *
  * SUBTEST: dc5-psr-suspend-resume
  * Description: This test validates DC5 state entry while PSR is active before and after a suspend/resume cycle
+ *
+ * SUBTEST: dc3co-vpb-simulation-fbc
+ * Description: Make sure that system enters DC3CO when FBC is active and
+ *              system is in SLEEP state
+ *
+ * SUBTEST: dc3co-framedrop-check-fbc
+ * Description: Verify that DC3CO entry does not cause frame drops and successfully
+ *              enters the power state when FBC is active
+ *
+ * SUBTEST: dc3co-after-dc6-fbc
+ * Description: Verify DC3CO entry is still functional after a DC6 entry and
+ *              exit cycle, ensuring DC3CO is not broken by deeper power state
+ *              transitions when FBC is active.
+ *
+ * SUBTEST: dc3co-vpb-framegap-fbc
+ * Description: Validate DC3CO counter increments before and after a delay greater
+ *              than 6 frame gaps during video-like load with FBC active.
+ *
+ * SUBTEST: dc5-fbc
+ * Description: This test validates display engine entry to DC5 state while FBC is active
+ *
+ * SUBTEST: dc6-fbc
+ * Description: This test validates display engine entry to DC6 state while FBC is active
+ *
+ * SUBTEST: dc5-retention-flops-fbc
+ * Description: This test validates display engine entry to DC5 state while FBC is active on Pipe B
+ *
+ * SUBTEST: dc5-pageflip-negative-fbc
+ * Description: This test validates that DC5 entry should not occur during
+ *              continuous page-flips while FBC is active
+ *
+ * SUBTEST: dc5-fbc-suspend-resume
+ * Description: This test validates DC5 state entry while FBC is active before
+ *              and after a suspend/resume cycle
  */
 
 #define PWR_DOMAIN_INFO "i915_power_domain_info"
@@ -152,6 +187,25 @@ static const struct dc3co_test_case dc3co_cases[] = {
 
 static void assert_dc_counter(data_t *data, int dc_flag, uint32_t prev_dc_count);
 
+static void enable_fbc_mode(data_t *data)
+{
+	igt_require_f(psr_sink_support(data->drm_fd, data->debugfs_fd,
+				       PR_MODE, NULL),
+		      "Sink does not support Panel Replay\n");
+	igt_require_f(intel_fbc_supported_for_psr_mode(&data->display, PR_MODE),
+		      "FBC + Panel Replay not supported on this platform\n");
+
+	data->op_psr_mode = PR_MODE;
+	psr_enable(data->drm_fd, data->debugfs_fd, PR_MODE, NULL);
+	intel_fbc_enable(&data->display);
+}
+
+static void disable_psr_fbc(data_t *data)
+{
+	psr_disable(data->drm_fd, data->debugfs_fd, NULL);
+	intel_fbc_disable(&data->display);
+}
+
 static void set_output_on_pipe_b(data_t *data)
 {
 	igt_display_t *display = &data->display;
@@ -177,7 +231,7 @@ static void set_output_on_pipe_b(data_t *data)
 	}
 }
 
-static void setup_output(data_t *data)
+static void setup_output(data_t *data, int choice)
 {
 	int disp_ver = intel_display_ver(data->devid);
 	igt_display_t *display = &data->display;
@@ -202,9 +256,14 @@ static void setup_output(data_t *data)
 		if (c->connector_type != DRM_MODE_CONNECTOR_eDP)
 			continue;
 
-		if (!psr_sink_support(data->drm_fd, data->debugfs_fd,
-				      data->op_psr_mode, output))
-			continue;
+		if (choice) {
+			if (!psr_sink_support(data->drm_fd, data->debugfs_fd,
+					      data->op_psr_mode, output))
+				continue;
+		} else {
+			if (!intel_fbc_supported(crtc))
+				continue;
+		}
 
 		igt_output_set_crtc(output, crtc);
 		data->output = output;
@@ -219,7 +278,7 @@ static void display_fini(data_t *data)
 	igt_display_fini(&data->display);
 }
 
-static void cleanup_dc_psr(data_t *data)
+static void cleanup_dc_fbs(data_t *data)
 {
 	igt_plane_t *primary;
 
@@ -385,10 +444,25 @@ static void setup_dc3co(data_t *data)
 		      data->op_psr_mode == PSR_MODE_2 ? "PSR2" : "Panel Replay");
 }
 
+static void setup_fbc(data_t *data)
+{
+	intel_fbc_enable(&data->display);
+	igt_require_f(intel_fbc_wait_until_enabled(igt_output_get_driving_crtc(data->output)),
+		      "fbc is not enabled\n");
+	igt_require_f(psr_wait_entry(data->debugfs_fd, PR_MODE, data->output),
+		      "Panel Replay is not enabled\n");
+}
+
+static void setup_dc3co_fbc(data_t *data)
+{
+	psr_enable(data->drm_fd, data->debugfs_fd, PR_MODE, data->output);
+	setup_fbc(data);
+}
+
 static void test_dc3co_vpb_simulation(data_t *data)
 {
 	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
-	setup_output(data);
+	setup_output(data, 1);
 	setup_videoplayback(data);
 	commit_initial_dc3co_frame(data);
 	setup_dc3co(data);
@@ -396,6 +470,20 @@ static void test_dc3co_vpb_simulation(data_t *data)
 	cleanup_dc3co_fbs(data);
 }
 
+static void test_dc3co_vpb_simulation_fbc(data_t *data)
+{
+	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
+	setup_output(data, 0);
+	igt_require_f(intel_display_ver(data->devid) >= 35,
+		      "Platform does not support DC3CO with fbc\n");
+	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data->output)));
+	setup_videoplayback(data);
+	commit_initial_dc3co_frame(data);
+	setup_dc3co_fbc(data);
+	check_dc3co_with_videoplayback_like_load(data);
+	cleanup_dc3co_fbs(data);
+}
+
 struct dc3co_flip {
 	bool done;
 	unsigned int seq;
@@ -504,7 +592,7 @@ static void detect_dc3co_framedrop(data_t *data)
 static void test_dc3co_framedrop(data_t *data)
 {
 	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
-	setup_output(data);
+	setup_output(data, 1);
 	setup_videoplayback(data);
 	commit_initial_dc3co_frame(data);
 	setup_dc3co(data);
@@ -512,6 +600,20 @@ static void test_dc3co_framedrop(data_t *data)
 	cleanup_dc3co_fbs(data);
 }
 
+static void test_dc3co_framedrop_fbc(data_t *data)
+{
+	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
+	setup_output(data, 0);
+	igt_require_f(intel_display_ver(data->devid) >= 35,
+		      "Platform does not support DC3CO with fbc\n");
+	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data->output)));
+	setup_videoplayback(data);
+	commit_initial_dc3co_frame(data);
+	setup_dc3co_fbc(data);
+	detect_dc3co_framedrop(data);
+	cleanup_dc3co_fbs(data);
+}
+
 static void check_dc3co_with_framegap_load(data_t *data)
 {
 	igt_plane_t *primary;
@@ -562,7 +664,7 @@ static void check_dc3co_with_framegap_load(data_t *data)
 static void test_dc3co_vpb_framegap(data_t *data)
 {
 	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
-	setup_output(data);
+	setup_output(data, 1);
 	setup_videoplayback(data);
 	commit_initial_dc3co_frame(data);
 	setup_dc3co(data);
@@ -570,6 +672,18 @@ static void test_dc3co_vpb_framegap(data_t *data)
 	cleanup_dc3co_fbs(data);
 }
 
+static void test_dc3co_vpb_framegap_fbc(data_t *data)
+{
+	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
+	setup_output(data, 0);
+	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data->output)));
+	setup_videoplayback(data);
+	commit_initial_dc3co_frame(data);
+	setup_dc3co_fbc(data);
+	check_dc3co_with_framegap_load(data);
+	cleanup_dc3co_fbs(data);
+}
+
 static void test_dc5_retention_flops(data_t *data, int dc_flag)
 {
 	uint32_t dc_counter_before_psr;
@@ -580,7 +694,23 @@ static void test_dc5_retention_flops(data_t *data, int dc_flag)
 	setup_primary(data);
 	igt_assert(psr_wait_entry(data->debugfs_fd, data->op_psr_mode, data->output));
 	assert_dc_counter(data, dc_flag, dc_counter_before_psr);
-	cleanup_dc_psr(data);
+	cleanup_dc_fbs(data);
+}
+
+static void test_dc5_retention_flops_fbc(data_t *data, int dc_flag)
+{
+	uint32_t dc_counter_before_fbc;
+
+	set_output_on_pipe_b(data);
+	igt_assert_f(data->output, "data->output is NULL after set_output_on_pipe_b\n");
+	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data->output)));
+	setup_primary(data);
+	setup_fbc(data);
+	igt_require(intel_fbc_is_enabled(igt_output_get_driving_crtc(data->output), IGT_LOG_INFO));
+	igt_require_dc_counter(data->debugfs_fd, dc_flag);
+	dc_counter_before_fbc = igt_read_dc_counter(data->debugfs_fd, dc_flag);
+	assert_dc_counter(data, dc_flag, dc_counter_before_fbc);
+	cleanup_dc_fbs(data);
 }
 
 static void test_dc_state_psr(data_t *data, int dc_flag)
@@ -589,13 +719,28 @@ static void test_dc_state_psr(data_t *data, int dc_flag)
 
 	igt_require_dc_counter(data->debugfs_fd, dc_flag);
 	dc_counter_before_psr = igt_read_dc_counter(data->debugfs_fd, dc_flag);
-	setup_output(data);
+	setup_output(data, 1);
 	setup_primary(data);
 	igt_require(!psr_disabled_check(data->debugfs_fd));
 	igt_assert(psr_wait_entry(data->debugfs_fd, data->op_psr_mode, data->output));
 	assert_dc_counter(data, dc_flag, dc_counter_before_psr);
 	psr_sink_error_check(data->debugfs_fd, data->op_psr_mode, data->output);
-	cleanup_dc_psr(data);
+	cleanup_dc_fbs(data);
+}
+
+static void test_dc_state_fbc(data_t *data, int dc_flag)
+{
+	uint32_t dc_counter_before_fbc;
+
+	igt_require_dc_counter(data->debugfs_fd, dc_flag);
+	dc_counter_before_fbc = igt_read_dc_counter(data->debugfs_fd, dc_flag);
+	setup_output(data, 0);
+	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data->output)));
+	setup_primary(data);
+	setup_fbc(data);
+	igt_assert(intel_fbc_is_enabled(igt_output_get_driving_crtc(data->output), IGT_LOG_INFO));
+	assert_dc_counter(data, dc_flag, dc_counter_before_fbc);
+	cleanup_dc_fbs(data);
 }
 
 static void cleanup_dc_dpms(data_t *data)
@@ -776,7 +921,7 @@ static void test_dc3co_after_dc6(data_t *data)
 	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
 	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC6);
 
-	setup_output(data);
+	setup_output(data, 1);
 	setup_videoplayback(data);
 	commit_initial_dc3co_frame(data);
 	setup_dc3co(data);
@@ -785,6 +930,23 @@ static void test_dc3co_after_dc6(data_t *data)
 	cleanup_dc3co_fbs(data);
 }
 
+static void test_dc3co_after_dc6_fbc(data_t *data)
+{
+	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
+	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC6);
+
+	setup_output(data, 0);
+	igt_require_f(intel_display_ver(data->devid) >= 35,
+		      "Platform does not support DC3CO with fbc\n");
+	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data->output)));
+	setup_videoplayback(data);
+	commit_initial_dc3co_frame(data);
+	setup_dc3co_fbc(data);
+	test_dc_state_dpms(data, IGT_INTEL_CHECK_DC6);
+	check_dc3co_with_videoplayback_like_load(data);
+	cleanup_dc3co_fbs(data);
+}
+
 static void test_deep_pkgc_state(data_t *data)
 {
 	unsigned int pre_val = 0, cur_val = 0;
@@ -869,7 +1031,7 @@ static void test_deep_pkgc_state(data_t *data)
 	igt_assert_f(pkgc_flag, "PKGC10 is not achieved.\n");
 }
 
-static void test_dc5_pageflip_negative(data_t *data, int dc_flag)
+static void dc5_pageflip_loop(data_t *data, int dc_flag)
 {
 	igt_plane_t *primary;
 	uint32_t dc5_prev_counter;
@@ -877,16 +1039,8 @@ static void test_dc5_pageflip_negative(data_t *data, int dc_flag)
 	bool flip = false;
 	time_t start;
 
-	igt_require_dc_counter(data->debugfs_fd, dc_flag);
-
-	setup_output(data);
-	setup_videoplayback(data);
-
 	primary = igt_output_get_plane_type(data->output,
-					     DRM_PLANE_TYPE_PRIMARY);
-
-	igt_plane_set_fb(primary, &data->fb_rgb);
-	igt_display_commit(&data->display);
+					    DRM_PLANE_TYPE_PRIMARY);
 
 	dc5_prev_counter = igt_read_dc_counter(data->debugfs_fd, dc_flag);
 
@@ -908,7 +1062,27 @@ static void test_dc5_pageflip_negative(data_t *data, int dc_flag)
 		     "DC5 state incorrectly entered during continuous page-flips\n%s:\n%s\n",
 		     PWR_DOMAIN_INFO, data->debugfs_dump = igt_sysfs_get(data->debugfs_fd,
 		     PWR_DOMAIN_INFO));
+}
+
+static void test_dc5_pageflip_negative(data_t *data, int dc_flag)
+{
+	igt_require_dc_counter(data->debugfs_fd, dc_flag);
 
+	setup_output(data, 1);
+	setup_videoplayback(data);
+	dc5_pageflip_loop(data, dc_flag);
+	cleanup_dc3co_fbs(data);
+}
+
+static void test_dc5_pageflip_negative_fbc(data_t *data, int dc_flag)
+{
+	igt_require_dc_counter(data->debugfs_fd, dc_flag);
+	setup_output(data, 0);
+	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data->output)));
+	setup_videoplayback(data);
+	commit_initial_dc3co_frame(data);
+	setup_fbc(data);
+	dc5_pageflip_loop(data, dc_flag);
 	cleanup_dc3co_fbs(data);
 }
 
@@ -936,6 +1110,18 @@ static void test_dc5_psr_suspend_resume(data_t *data, int dc_flag)
 	test_dc_state_psr(data, dc_flag);
 }
 
+static void test_dc5_fbc_suspend_resume(data_t *data, int dc_flag)
+{
+	igt_info("Testing DC5 state before suspend\n");
+	test_dc_state_fbc(data, dc_flag);
+
+	igt_info("Starting suspend/resume cycle\n");
+	igt_system_suspend_autoresume(SUSPEND_STATE_MEM, SUSPEND_TEST_NONE);
+
+	igt_info("Testing DC5 state after resume\n");
+	test_dc_state_fbc(data, dc_flag);
+}
+
 static void kms_poll_state_restore(int sig)
 {
 	int sysfs_fd;
@@ -980,6 +1166,7 @@ int igt_main()
 		igt_require(igt_pm_dmc_loaded(data.debugfs_fd));
 		igt_display_require(&data.display, data.drm_fd);
 		igt_install_exit_handler(kms_poll_state_restore);
+		disable_psr_fbc(&data);
 	}
 
 	igt_describe("In this test we make sure that system enters DC3CO "
@@ -1172,6 +1359,81 @@ int igt_main()
 		psr_disable(data.drm_fd, data.debugfs_fd, NULL);
 	}
 
+	igt_describe("In this test we make sure that system enters DC3CO "
+		     "when FBC is active and system is in SLEEP state");
+	igt_subtest("dc3co-vpb-simulation-fbc") {
+		data.dc3co_fb_format = DRM_FORMAT_XRGB8888;
+		enable_fbc_mode(&data);
+		test_dc3co_vpb_simulation_fbc(&data);
+	}
+
+	igt_describe("Validate that no frame drops occur during DC3CO entry "
+		     "while alternating framebuffers with FBC active");
+	igt_subtest("dc3co-framedrop-check-fbc") {
+		data.dc3co_fb_format = DRM_FORMAT_XRGB8888;
+		enable_fbc_mode(&data);
+		test_dc3co_framedrop_fbc(&data);
+	}
+
+	igt_describe("Verify DC3CO entry is still functional after a DC6 entry "
+		     "and exit cycle with FBC active");
+	igt_subtest("dc3co-after-dc6-fbc") {
+		require_pc8_plus_residencies();
+		data.dc3co_fb_format = DRM_FORMAT_XRGB8888;
+		enable_fbc_mode(&data);
+		test_dc3co_after_dc6_fbc(&data);
+	}
+
+	igt_describe("Validate DC3CO counter increments before and after a delay "
+		     "greater than 6 frame gaps during video-like load with FBC active");
+	igt_subtest("dc3co-vpb-framegap-fbc") {
+		require_pc8_plus_residencies();
+		igt_require_f(intel_display_ver(data.devid) >= 35,
+			      "Platform does not support DC3CO with fbc\n");
+		data.dc3co_fb_format = DRM_FORMAT_XRGB8888;
+		enable_fbc_mode(&data);
+		test_dc3co_vpb_framegap_fbc(&data);
+	}
+
+	igt_describe("This test validates display engine entry to DC5 state "
+		     "while FBC is active");
+	igt_subtest("dc5-fbc") {
+		enable_fbc_mode(&data);
+		test_dc_state_fbc(&data, IGT_INTEL_CHECK_DC5);
+	}
+
+	igt_describe("This test validates display engine entry to DC6 state "
+		     "while FBC is active");
+	igt_subtest("dc6-fbc") {
+		require_pc8_plus_residencies();
+		enable_fbc_mode(&data);
+		test_dc_state_fbc(&data, IGT_INTEL_CHECK_DC6);
+	}
+
+	igt_describe("This test validates display engine entry to DC5 state "
+		     "while FBC is active on Pipe B");
+	igt_subtest("dc5-retention-flops-fbc") {
+		igt_require_f(intel_display_ver(data.devid) >= 30,
+			      "Test not supported on this platform.\n");
+		enable_fbc_mode(&data);
+		test_dc5_retention_flops_fbc(&data, IGT_INTEL_CHECK_DC5);
+	}
+
+	igt_describe("This test validates that DC5 entry should not occur during "
+		     "continuous page-flips with FBC active");
+	igt_subtest("dc5-pageflip-negative-fbc") {
+		data.dc3co_fb_format = DRM_FORMAT_XRGB8888;
+		enable_fbc_mode(&data);
+		test_dc5_pageflip_negative_fbc(&data, IGT_INTEL_CHECK_DC5);
+	}
+
+	igt_describe("This test validates DC5 state entry while FBC is active "
+		     "before and after a suspend/resume cycle");
+	igt_subtest("dc5-fbc-suspend-resume") {
+		enable_fbc_mode(&data);
+		test_dc5_fbc_suspend_resume(&data, IGT_INTEL_CHECK_DC5);
+	}
+
 	igt_fixture() {
 		free(data.debugfs_dump);
 		close(data.debugfs_fd);
-- 
2.53.0

