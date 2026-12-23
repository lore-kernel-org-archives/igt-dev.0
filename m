Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99126606A334
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 09:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kqzgVE5J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4990310EB25;
	Wed, 23 Dec 2026 09:05:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 087BC10F163
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 09:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798016639; x=1829552639;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Dkr5mi6uzWtGkhVmE2/7TZU+5vxFS9sGb4PyIfuWFOU=;
 b=kqzgVE5JpCngaMY7+N9j9tJVXpc2YsVMJ/M//v+cj5M6OVr9782BJ2+t
 e3NCsW9kk9YqkuWPU1piUrYumcoDCsPVeylsA6GtsjPOqoFxDWaHgs1M8
 5DJh4yROIEpk9ek+HkZ7689UlMP4YuuJ6HEw+AItvoJ1jiW+ubGUtKZbu
 e0ZgoaUIVzw2fr7mL3YXMt99EO0W8oh1Mr4BOGpWT9geGHmbqJWzQczQx
 Kaz+CIYEJJxBMZjo8jlkSj7xo3msjbHIV3KLcCbZB7+eGdHpYmtJJC35t
 oL5UiM4Ph8m1RVnGmzPefh33PvEzavmLCjowFVENkzMOgBq9OZWF7SrJR w==;
X-CSE-ConnectionGUID: lVA1CCLwQbSu7Oee/XWEzg==
X-CSE-MsgGUID: L1TvzLJkQ5OzLVfWbo0dwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7065930"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7065930"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:03:58 -0800
X-CSE-ConnectionGUID: baNNApzlRCCIGihzFDHtZA==
X-CSE-MsgGUID: t2Xc7yLQQ0SeBtko5XctqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="10823846"
Received: from avandhic-nuc7i7bnh.iind.intel.com ([10.190.239.45])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:03:55 -0800
From: Avandhica S R <avandhica.s.r@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: sowmiya.s@intel.com,
	avandhica.s.r@intel.com,
	jeevan.b@intel.com
Subject: [PATCH i-g-t v2] tests/intel/kms_pm_dc: Addition of FBC and DC states
 concurrency subtest
Date: Wed, 23 Dec 2026 14:33:24 +0530
Message-ID: <20261223090325.1185871-1-avandhica.s.r@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add concurrent subtests of FBC and DC states. The new tests validate
DC state entry while FBC and Panel Replay are active, and exercise
framebuffer activity together with DC transitions. A negative test is
also added to ensure DC5 is not entered during continuous page-flips
with FBC and Panel Replay active.

v2:
- In commit message and descriptions mention FBC + Panel Replay (Jeevan)
- Drop int choice argument and use data->fbc (Jeevan)
- Keep existing names (Jeevan)
- Reset and require data->output in setup_output() and
  set_output_on_pipe_b() (Jeevan)
- Check display version before selecting the output (Jeevan)
- Add the FBC case to the dc3co_cases table (Jeevan)
- Enable PR and FBC in one place (Jeevan)
- Disable PR/FBC at the end of each FBC subtest (Jeevan)

Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
---
 tests/intel/kms_pm_dc.c | 171 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 165 insertions(+), 6 deletions(-)

diff --git a/tests/intel/kms_pm_dc.c b/tests/intel/kms_pm_dc.c
index 88e47c32a..e4947c748 100644
--- a/tests/intel/kms_pm_dc.c
+++ b/tests/intel/kms_pm_dc.c
@@ -47,6 +47,7 @@
 #include "time.h"
 #include "igt_pm.h"
 #include "intel_common.h"
+#include "i915/intel_fbc.h"
 
 /**
  * SUBTEST: dc3co-vpb-simulation
@@ -101,6 +102,26 @@
  *
  * SUBTEST: dc5-psr-suspend-resume
  * Description: This test validates DC5 state entry while PSR is active before and after a suspend/resume cycle
+ *
+ * SUBTEST: dc5-fbc
+ * Description: This test validates display engine entry to DC5 state while FBC
+ *              and Panel Replay are active
+ *
+ * SUBTEST: dc6-fbc
+ * Description: This test validates display engine entry to DC6 state while FBC
+ *              and Panel Replay are active
+ *
+ * SUBTEST: dc5-retention-flops-fbc
+ * Description: This test validates display engine entry to DC5 state while FBC
+ *              and Panel Replay are active on Pipe B
+ *
+ * SUBTEST: dc5-pageflip-negative-fbc
+ * Description: This test validates that DC5 entry should not occur during
+ *              continuous page-flips while FBC and Panel Replay are active
+ *
+ * SUBTEST: dc5-fbc-suspend-resume
+ * Description: This test validates DC5 state entry while FBC and Panel Replay are
+ *              active before and after a suspend/resume cycle
  */
 
 #define PWR_DOMAIN_INFO "i915_power_domain_info"
@@ -136,18 +157,21 @@ typedef struct {
 	drmModeModeInfo *mode;
 	igt_output_t *output;
 	bool runtime_suspend_disabled;
+	bool fbc;
 } data_t;
 
 struct dc3co_test_case {
 	enum psr_mode mode;
 	uint32_t fb_format;
 	const char *name;
+	bool fbc;
 };
 
 static const struct dc3co_test_case dc3co_cases[] = {
-	{ PSR_MODE_2, DRM_FORMAT_XRGB8888, "psr2-xrgb8888" },
-	{ PSR_MODE_2, DRM_FORMAT_NV12,     "psr2-yuv420" },
-	{ PR_MODE,    DRM_FORMAT_XRGB8888, "pr-xrgb8888" },
+	{ PSR_MODE_2, DRM_FORMAT_XRGB8888, "psr2-xrgb8888", false },
+	{ PSR_MODE_2, DRM_FORMAT_NV12,     "psr2-yuv420", false },
+	{ PR_MODE,    DRM_FORMAT_XRGB8888, "pr-xrgb8888", false },
+	{ PR_MODE,    DRM_FORMAT_XRGB8888, "pr-xrgb8888-fbc", true },
 };
 
 static void assert_dc_counter(data_t *data, int dc_flag, uint32_t prev_dc_count);
@@ -158,6 +182,8 @@ static void set_output_on_pipe_b(data_t *data)
 	igt_output_t *output;
 	igt_crtc_t *crtc;
 
+	data->output = NULL;
+	data->mode = NULL;
 	for_each_crtc_with_valid_output(display, crtc, output) {
 		drmModeConnectorPtr c = output->config.connector;
 
@@ -175,6 +201,9 @@ static void set_output_on_pipe_b(data_t *data)
 		data->output = output;
 		data->mode = igt_output_get_mode(output);
 	}
+	igt_require_f(data->output, "No eDP output found on Pipe B\n");
+	if (data->fbc)
+		igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data->output)));
 }
 
 static void setup_output(data_t *data)
@@ -185,6 +214,8 @@ static void setup_output(data_t *data)
 	bool is_low_power;
 	igt_crtc_t *crtc;
 
+	data->output = NULL;
+	data->mode = NULL;
 	for_each_crtc_with_valid_output(display, crtc, output) {
 		drmModeConnectorPtr c = output->config.connector;
 
@@ -205,6 +236,8 @@ static void setup_output(data_t *data)
 		if (!psr_sink_support(data->drm_fd, data->debugfs_fd,
 				      data->op_psr_mode, output))
 			continue;
+		if (data->fbc && !intel_fbc_supported(crtc))
+			continue;
 
 		igt_output_set_crtc(output, crtc);
 		data->output = output;
@@ -212,6 +245,8 @@ static void setup_output(data_t *data)
 
 		return;
 	}
+
+	igt_require_f(data->output, "No eDP output found\n");
 }
 
 static void display_fini(data_t *data)
@@ -219,6 +254,12 @@ static void display_fini(data_t *data)
 	igt_display_fini(&data->display);
 }
 
+static void disable_fbc_psr(data_t *data)
+{
+	intel_fbc_disable(&data->display);
+	psr_disable(data->drm_fd, data->debugfs_fd, NULL);
+}
+
 static void cleanup_dc_psr(data_t *data)
 {
 	igt_plane_t *primary;
@@ -385,15 +426,28 @@ static void setup_dc3co(data_t *data)
 		      data->op_psr_mode == PSR_MODE_2 ? "PSR2" : "Panel Replay");
 }
 
+static void wait_fbc_enabled(data_t *data)
+{
+	igt_crtc_t *crtc = igt_output_get_driving_crtc(data->output);
+
+	igt_assert_f(intel_fbc_wait_until_enabled(crtc), "FBC is not enabled\n");
+}
+
 static void test_dc3co_vpb_simulation(data_t *data)
 {
 	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
 	setup_output(data);
+	if (data->fbc)
+		intel_fbc_enable(&data->display);
 	setup_videoplayback(data);
 	commit_initial_dc3co_frame(data);
 	setup_dc3co(data);
+	if (data->fbc)
+		wait_fbc_enabled(data);
 	check_dc3co_with_videoplayback_like_load(data);
 	cleanup_dc3co_fbs(data);
+	if (data->fbc)
+		disable_fbc_psr(data);
 }
 
 struct dc3co_flip {
@@ -505,11 +559,17 @@ static void test_dc3co_framedrop(data_t *data)
 {
 	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
 	setup_output(data);
+	if (data->fbc)
+		intel_fbc_enable(&data->display);
 	setup_videoplayback(data);
 	commit_initial_dc3co_frame(data);
 	setup_dc3co(data);
+	if (data->fbc)
+		wait_fbc_enabled(data);
 	detect_dc3co_framedrop(data);
 	cleanup_dc3co_fbs(data);
+	if (data->fbc)
+		disable_fbc_psr(data);
 }
 
 static void check_dc3co_with_framegap_load(data_t *data)
@@ -563,11 +623,17 @@ static void test_dc3co_vpb_framegap(data_t *data)
 {
 	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC3CO);
 	setup_output(data);
+	if (data->fbc)
+		intel_fbc_enable(&data->display);
 	setup_videoplayback(data);
 	commit_initial_dc3co_frame(data);
 	setup_dc3co(data);
+	if (data->fbc)
+		wait_fbc_enabled(data);
 	check_dc3co_with_framegap_load(data);
 	cleanup_dc3co_fbs(data);
+	if (data->fbc)
+		disable_fbc_psr(data);
 }
 
 static void test_dc5_retention_flops(data_t *data, int dc_flag)
@@ -577,8 +643,12 @@ static void test_dc5_retention_flops(data_t *data, int dc_flag)
 	igt_require_dc_counter(data->debugfs_fd, dc_flag);
 	dc_counter_before_psr = igt_read_dc_counter(data->debugfs_fd, dc_flag);
 	set_output_on_pipe_b(data);
+	if (data->fbc)
+		intel_fbc_enable(&data->display);
 	setup_primary(data);
 	igt_assert(psr_wait_entry(data->debugfs_fd, data->op_psr_mode, data->output));
+	if (data->fbc)
+		wait_fbc_enabled(data);
 	assert_dc_counter(data, dc_flag, dc_counter_before_psr);
 	cleanup_dc_psr(data);
 }
@@ -590,9 +660,13 @@ static void test_dc_state_psr(data_t *data, int dc_flag)
 	igt_require_dc_counter(data->debugfs_fd, dc_flag);
 	dc_counter_before_psr = igt_read_dc_counter(data->debugfs_fd, dc_flag);
 	setup_output(data);
+	if (data->fbc)
+		intel_fbc_enable(&data->display);
 	setup_primary(data);
 	igt_require(!psr_disabled_check(data->debugfs_fd));
 	igt_assert(psr_wait_entry(data->debugfs_fd, data->op_psr_mode, data->output));
+	if (data->fbc)
+		wait_fbc_enabled(data);
 	assert_dc_counter(data, dc_flag, dc_counter_before_psr);
 	psr_sink_error_check(data->debugfs_fd, data->op_psr_mode, data->output);
 	cleanup_dc_psr(data);
@@ -777,12 +851,18 @@ static void test_dc3co_after_dc6(data_t *data)
 	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC6);
 
 	setup_output(data);
+	if (data->fbc)
+		intel_fbc_enable(&data->display);
 	setup_videoplayback(data);
 	commit_initial_dc3co_frame(data);
 	setup_dc3co(data);
+	if (data->fbc)
+		wait_fbc_enabled(data);
 	test_dc_state_dpms(data, IGT_INTEL_CHECK_DC6);
 	check_dc3co_with_videoplayback_like_load(data);
 	cleanup_dc3co_fbs(data);
+	if (data->fbc)
+		disable_fbc_psr(data);
 }
 
 static void test_deep_pkgc_state(data_t *data)
@@ -885,9 +965,14 @@ static void test_dc5_pageflip_negative(data_t *data, int dc_flag)
 	primary = igt_output_get_plane_type(data->output,
 					     DRM_PLANE_TYPE_PRIMARY);
 
+	if (data->fbc)
+		intel_fbc_enable(&data->display);
 	igt_plane_set_fb(primary, &data->fb_rgb);
 	igt_display_commit(&data->display);
 
+	if (data->fbc)
+		wait_fbc_enabled(data);
+
 	dc5_prev_counter = igt_read_dc_counter(data->debugfs_fd, dc_flag);
 
 	/*
@@ -980,15 +1065,17 @@ int igt_main()
 		igt_require(igt_pm_dmc_loaded(data.debugfs_fd));
 		igt_display_require(&data.display, data.drm_fd);
 		igt_install_exit_handler(kms_poll_state_restore);
+		disable_fbc_psr(&data);
 	}
 
 	igt_describe("In this test we make sure that system enters DC3CO "
-		     "when PSR2 or PR is active and system is in SLEEP state");
+		     "when PSR2 or PR or FBC+PR is active and system is in SLEEP state");
 	igt_subtest_with_dynamic("dc3co-vpb-simulation") {
 		for (int i = 0; i < ARRAY_SIZE(dc3co_cases); i++) {
 			const char *name = dc3co_cases[i].name;
 			data.op_psr_mode = dc3co_cases[i].mode;
 			data.dc3co_fb_format = dc3co_cases[i].fb_format;
+			data.fbc = dc3co_cases[i].fbc;
 
 			igt_dynamic_f("%s", name) {
 				igt_require_f(intel_display_ver(data.devid) >= 35,
@@ -1005,12 +1092,13 @@ int igt_main()
 	}
 
 	igt_describe("Validate that no frame drops occur during DC3CO entry "
-			     "while alternating framebuffers with PSR2 or Panel Replay active");
+			     "while alternating framebuffers with PSR2 or Panel Replay or FBC+PR active");
 	igt_subtest_with_dynamic("dc3co-framedrop-check") {
 		for (int i = 0; i < ARRAY_SIZE(dc3co_cases); i++) {
 			const char *name = dc3co_cases[i].name;
 			data.op_psr_mode = dc3co_cases[i].mode;
 			data.dc3co_fb_format = dc3co_cases[i].fb_format;
+			data.fbc = dc3co_cases[i].fbc;
 
 			igt_dynamic_f("%s", name) {
 				igt_require_f(intel_display_ver(data.devid) >= 35,
@@ -1033,6 +1121,7 @@ int igt_main()
 			const char *name = dc3co_cases[i].name;
 			data.op_psr_mode = dc3co_cases[i].mode;
 			data.dc3co_fb_format = dc3co_cases[i].fb_format;
+			data.fbc = dc3co_cases[i].fbc;
 
 			igt_dynamic_f("%s", name) {
 				igt_require_f(intel_display_ver(data.devid) >= 35,
@@ -1050,12 +1139,13 @@ int igt_main()
 	}
 
 	igt_describe("Validate DC3CO counter increments before and after a delay "
-		     "greater than 6 frame gaps during video-like load with PSR2/PR active");
+		     "greater than 6 frame gaps during video-like load with PSR2/PR/FBC+PR active");
 	igt_subtest_with_dynamic("dc3co-vpb-framegap") {
 		for (int i = 0; i < ARRAY_SIZE(dc3co_cases); i++) {
 			const char *name = dc3co_cases[i].name;
 			data.op_psr_mode = dc3co_cases[i].mode;
 			data.dc3co_fb_format = dc3co_cases[i].fb_format;
+			data.fbc = dc3co_cases[i].fbc;
 
 			igt_dynamic_f("%s", name) {
 				igt_require_f(intel_display_ver(data.devid) >= 35,
@@ -1074,6 +1164,7 @@ int igt_main()
 	igt_describe("This test validates display engine entry to DC5 state "
 		     "while PSR is active");
 	igt_subtest("dc5-psr") {
+		data.fbc = false;
 		data.op_psr_mode = PSR_MODE_1;
 		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
 					     data.op_psr_mode, NULL));
@@ -1084,6 +1175,7 @@ int igt_main()
 	igt_describe("This test validates display engine entry to DC6 state "
 		     "while PSR is active");
 	igt_subtest("dc6-psr") {
+		data.fbc = false;
 		data.op_psr_mode = PSR_MODE_1;
 		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
 					     data.op_psr_mode, NULL));
@@ -1110,6 +1202,7 @@ int igt_main()
 	igt_describe("This test validates display engine entry to DC5 state "
 		     "while PSR is active on Pipe B");
 	igt_subtest("dc5-retention-flops") {
+		data.fbc = false;
 		data.op_psr_mode = PSR_MODE_1;
 		igt_require_f(intel_display_ver(data.devid) >= 30,
 			      "Test not supported on this platform.\n");
@@ -1123,6 +1216,7 @@ int igt_main()
 	igt_describe("This test validates that DC5 entry should not occur during "
 		     "continuous page-flips");
 	igt_subtest("dc5-pageflip-negative") {
+		data.fbc = false;
 		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
 					     PSR_MODE_1, NULL));
 		data.op_psr_mode = PSR_MODE_1;
@@ -1164,6 +1258,7 @@ int igt_main()
 	igt_describe("This test validates DC5 state entry while PSR is active "
 		     "before and after a suspend/resume cycle");
 	igt_subtest("dc5-psr-suspend-resume") {
+		data.fbc = false;
 		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
 					     PSR_MODE_1, NULL));
 		data.op_psr_mode = PSR_MODE_1;
@@ -1172,6 +1267,70 @@ int igt_main()
 		psr_disable(data.drm_fd, data.debugfs_fd, NULL);
 	}
 
+	igt_describe("This test validates display engine entry to DC5 state "
+		     "while FBC and Panel Replay are active");
+	igt_subtest("dc5-fbc") {
+		data.fbc = true;
+		data.op_psr_mode = PR_MODE;
+		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
+					     PR_MODE, NULL));
+		psr_enable(data.drm_fd, data.debugfs_fd, data.op_psr_mode, NULL);
+		test_dc_state_psr(&data, IGT_INTEL_CHECK_DC5);
+		disable_fbc_psr(&data);
+	}
+
+	igt_describe("This test validates display engine entry to DC6 state "
+		     "while FBC and Panel Replay are active");
+	igt_subtest("dc6-fbc") {
+		data.fbc = true;
+		data.op_psr_mode = PR_MODE;
+		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
+					     PR_MODE, NULL));
+		require_pc8_plus_residencies();
+		psr_enable(data.drm_fd, data.debugfs_fd, data.op_psr_mode, NULL);
+		test_dc_state_psr(&data, IGT_INTEL_CHECK_DC6);
+		disable_fbc_psr(&data);
+	}
+
+	igt_describe("This test validates display engine entry to DC5 state "
+		     "while FBC and Panel Replay are active on Pipe B");
+	igt_subtest("dc5-retention-flops-fbc") {
+		data.fbc = true;
+		data.op_psr_mode = PR_MODE;
+		igt_require_f(intel_display_ver(data.devid) >= 30,
+			      "Test not supported on this platform.\n");
+		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
+					     PR_MODE, NULL));
+		psr_enable(data.drm_fd, data.debugfs_fd, data.op_psr_mode, NULL);
+		test_dc5_retention_flops(&data, IGT_INTEL_CHECK_DC5);
+		disable_fbc_psr(&data);
+	}
+
+	igt_describe("This test validates that DC5 entry should not occur during "
+		     "continuous page-flips with FBC and Panel Replay active");
+	igt_subtest("dc5-pageflip-negative-fbc") {
+		data.fbc = true;
+		data.op_psr_mode = PR_MODE;
+		data.dc3co_fb_format = DRM_FORMAT_XRGB8888;
+		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
+					     data.op_psr_mode, NULL));
+		psr_enable(data.drm_fd, data.debugfs_fd, data.op_psr_mode, NULL);
+		test_dc5_pageflip_negative(&data, IGT_INTEL_CHECK_DC5);
+		disable_fbc_psr(&data);
+	}
+
+	igt_describe("This test validates DC5 state entry while FBC and Panel Replay "
+		     "are active before and after a suspend/resume cycle");
+	igt_subtest("dc5-fbc-suspend-resume") {
+		data.fbc = true;
+		data.op_psr_mode = PR_MODE;
+		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
+					     PR_MODE, NULL));
+		psr_enable(data.drm_fd, data.debugfs_fd, data.op_psr_mode, NULL);
+		test_dc5_psr_suspend_resume(&data, IGT_INTEL_CHECK_DC5);
+		disable_fbc_psr(&data);
+	}
+
 	igt_fixture() {
 		free(data.debugfs_dump);
 		close(data.debugfs_fd);
-- 
2.53.0

