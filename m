Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AB2606A334
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T7u3IkiM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6798E10F6E3;
	Mon, 21 Dec 2026 14:41:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A367210F6D8
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 14:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797863824; x=1829399824;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8lqrn7p8mORuP+RmgpuO1pwId2AzkrKrQ6zGWtxaLRk=;
 b=T7u3IkiM96dP/dE1DsC2At5hnxFW6bY2qqS9qXsvu0Tqr7igkPa8vCGB
 YTx5Hm3rB5Wz+OL67z3KcftkXABDEFQhLr6TQsqs16/E1i9HQIWT9brSc
 bjCKWCAHfyTslWcBheKjhaLm6YmNluToKeDheSMy5LEHaBSw/yHTiCDpV
 MFzRSAOUyHz42FzwKdkTV7gsxH3avxTjPgTNJ66Hn03k0JM4lYTxYbnql
 l/16JtpC1GDFQtSszgqDUApEYXoAMd1F2fysL5A00IyI9Q4pJRPeKXZcI
 mWF4bYqEH1HP0TPJ+vqjRsjtukBTXmic2tXPN5LFLhgVcBfezOIKTR6PF A==;
X-CSE-ConnectionGUID: XoI8RiBsTrC1YKHj1wDCOw==
X-CSE-MsgGUID: IOTBX90+Tb2LLtv09hVZtA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="962999"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="962999"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:37:04 -0800
X-CSE-ConnectionGUID: V/5vTdZ9T16vyLf0r8zibQ==
X-CSE-MsgGUID: 7S8tL/2qQdCVZXeL8PCtYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18908303"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:37:02 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t v2 2/3] tests/intel/kms_psr: Add PSR1 joiner and force
 joiner variants
Date: Mon, 21 Dec 2026 20:06:14 +0530
Message-ID: <20261221143616.1579260-3-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221143616.1579260-1-jeevan.b@intel.com>
References: <20261221143616.1579260-1-jeevan.b@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Display version 35+ supports PSR1 with pipe joiner on pipes A+B and
B+C. Add joiner and force-joiner features to the existing PSR1 subtests,
using a native big joiner mode or forcing big joiner on the preferred
mode, and verify joiner is enabled before running the test.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr.c | 190 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 189 insertions(+), 1 deletion(-)

diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c
index 936d267ef..8fea152e2 100644
--- a/tests/intel/kms_psr.c
+++ b/tests/intel/kms_psr.c
@@ -275,6 +275,95 @@
  * @plane-move:         Move plane position
  */
 
+/**
+ * SUBTEST: %s-psr-basic
+ * Description: Basic check for psr1 with %arg[1] if it is detecting changes
+ *              made in planes
+ *
+ * SUBTEST: %s-psr-dpms
+ * Description: Check if psr1 with %arg[1] is detecting changes when rendering
+ *              operation is performed with dpms enabled or disabled
+ *
+ * SUBTEST: %s-psr-no-drrs
+ * Description: Check if psr1 with %arg[1] is detecting changes when drrs is
+ *              disabled
+ *
+ * SUBTEST: %s-psr-suspend
+ * Description: Check if psr1 with %arg[1] is detecting changes when plane
+ *              operation is performed with suspend resume cycles
+ *
+ * SUBTEST: %s-psr-primary-page-flip
+ * Description: Check if psr1 with %arg[1] is detecting page-flipping
+ *              operation performed on primary plane
+ *
+ * arg[1]:
+ *
+ * @joiner:             big joiner
+ * @force-joiner:       force big joiner
+ */
+
+/**
+ * SUBTEST: %s-psr-%s-%s
+ * Description: Check if psr1 with %arg[1] is detecting memory mapping %arg[3]
+ *              operations performed on %arg[2] planes
+ * Driver requirement: i915
+ *
+ * arg[1]:
+ *
+ * @joiner:             big joiner
+ * @force-joiner:       force big joiner
+ *
+ * arg[2]:
+ *
+ * @cursor:             Cursor plane
+ * @primary:            Primary plane
+ * @sprite:             Sprite plane
+ *
+ * arg[3]:
+ *
+ * @mmap-cpu:           MMAP CPU
+ * @mmap-gtt:           MMAP GTT
+ */
+
+/**
+ * SUBTEST: %s-psr-primary-%s
+ * Description: Check if psr1 with %arg[1] is detecting rendering operations
+ *              %arg[2] when performed on primary plane
+ *
+ * arg[1]:
+ *
+ * @joiner:             big joiner
+ * @force-joiner:       force big joiner
+ *
+ * arg[2]:
+ *
+ * @blt:                Blitter
+ * @render:             Render
+ */
+
+/**
+ * SUBTEST: %s-psr-%s-%s
+ * Description: Check if psr1 with %arg[1] is detecting rendering and plane
+ *              operations %arg[3] performed on %arg[2] planes
+ *
+ * arg[1]:
+ *
+ * @joiner:             big joiner
+ * @force-joiner:       force big joiner
+ *
+ * arg[2]:
+ *
+ * @cursor:             Cursor plane
+ * @sprite:             Sprite plane
+ *
+ * arg[3]:
+ *
+ * @blt:                Blitter
+ * @render:             Render
+ * @plane-onoff:        Plane On off
+ * @plane-move:         Move plane position
+ */
+
 #define SUSPEND_OUTPUT_LIMIT 2
 
 enum operations {
@@ -305,8 +394,15 @@ static const char *op_str(enum operations op)
 enum feature {
 	FEATURE_NONE,
 	FEATURE_FBC,
+	FEATURE_JOINER,
+	FEATURE_FORCE_JOINER,
 };
 
+static bool feature_is_joiner(enum feature feature)
+{
+	return feature == FEATURE_JOINER || feature == FEATURE_FORCE_JOINER;
+}
+
 typedef struct {
 	int drm_fd;
 	int debugfs_fd;
@@ -323,6 +419,7 @@ typedef struct {
 	int mod_size;
 	int mod_stride;
 	drmModeModeInfo *mode;
+	drmModeModeInfo joiner_mode;
 	igt_output_t *output;
 	bool fbc_flag;
 	bool all_outputs;
@@ -638,6 +735,11 @@ static void test_cleanup(data_t *data)
 	igt_remove_fb(data->drm_fd, &data->fb_green);
 	igt_remove_fb(data->drm_fd, &data->fb_white);
 	psr_disable(data->drm_fd, data->debugfs_fd, data->output);
+
+	if (data->feature == FEATURE_FORCE_JOINER)
+		kmstest_force_connector_joiner(data->drm_fd,
+					       data->output->config.connector,
+					       JOINED_PIPES_DEFAULT);
 }
 
 static void setup_test_plane(data_t *data, int test_plane)
@@ -720,6 +822,70 @@ static igt_crtc_t * get_pipe_for_output(igt_display_t *display,
 		     igt_output_name(output));
 }
 
+static bool joiner_pipe_valid(data_t *data, igt_crtc_t *crtc)
+{
+	return crtc->hardware_pipe <= PIPE_B &&
+	       igt_crtc_for_pipe(&data->display, crtc->hardware_pipe + 1);
+}
+
+static void joiner_mode_setup(data_t *data)
+{
+	drmModeConnector *connector = data->output->config.connector;
+	int max_dotclock = igt_get_max_dotclock(data->drm_fd);
+
+	if (data->feature == FEATURE_JOINER) {
+		igt_require_f(bigjoiner_mode_found(data->drm_fd, connector,
+						   max_dotclock,
+						   &data->joiner_mode),
+			      "No big joiner mode found on %s\n",
+			      data->output->name);
+		igt_output_override_mode(data->output, &data->joiner_mode);
+		data->mode = &data->joiner_mode;
+		return;
+	}
+
+	igt_require_f(igt_has_force_joiner_debugfs(data->drm_fd,
+						   data->output->name),
+		      "Force joiner not supported on %s\n", data->output->name);
+
+	data->mode = igt_output_get_mode(data->output);
+	igt_require_f(!igt_bigjoiner_possible(data->drm_fd, data->mode,
+					      max_dotclock),
+		      "Preferred mode on %s already needs joiner\n",
+		      data->output->name);
+
+	igt_assert_f(kmstest_force_connector_joiner(data->drm_fd, connector,
+						    JOINED_PIPES_BIG_JOINER),
+		     "Failed to force joiner on %s\n", data->output->name);
+	igt_assert_f(igt_check_force_joiner_status(data->drm_fd,
+						   data->output->name),
+		     "Force joiner not enabled on %s\n", data->output->name);
+}
+
+static void assert_joiner(data_t *data, igt_crtc_t *crtc, bool joiner)
+{
+	igt_assert_f(igt_is_joiner_enabled_for_pipe(data->drm_fd,
+						    crtc->hardware_pipe) == joiner,
+		     "Joiner %s on pipe %s\n", joiner ? "not enabled" : "enabled",
+		     igt_crtc_name(crtc));
+}
+
+static void joiner_test_setup(data_t *data, igt_crtc_t *crtc)
+{
+	igt_require_f(intel_display_ver(data->devid) >= 35,
+		      "PSR1 with joiner requires display version 35+\n");
+
+	psr_enable_if_enabled(data);
+
+	igt_output_set_crtc(data->output, crtc);
+	joiner_mode_setup(data);
+	igt_require(intel_pipe_output_combo_valid(&data->display));
+
+	data->crtc_id = crtc->crtc_id;
+	setup_test_plane(data, data->test_plane_id);
+	assert_joiner(data, crtc, true);
+}
+
 static void test_setup(data_t *data)
 {
 	igt_crtc_t *crtc;
@@ -729,6 +895,22 @@ static void test_setup(data_t *data)
 	igt_require_f(data->output,
 		      "No available output found\n");
 
+	if (feature_is_joiner(data->feature)) {
+		igt_crtc_t *joiner_crtc = NULL;
+
+		for_each_crtc(&data->display, crtc) {
+			if (joiner_pipe_valid(data, crtc)) {
+				joiner_crtc = crtc;
+				break;
+			}
+		}
+		igt_require_f(joiner_crtc, "No valid pipe for PSR1 with joiner\n");
+
+		joiner_test_setup(data, joiner_crtc);
+		igt_assert(psr_wait_entry_if_enabled(data));
+		return;
+	}
+
 	igt_skip_on_f(IS_BATTLEMAGE(data->devid) && data->feature == FEATURE_FBC,
 		      "FBC isn't supported on BMG\n");
 
@@ -806,9 +988,12 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 	const char *append_feature_subtest[] = {
 		"",
 		"fbc-",
+		"joiner-",
+		"force-joiner-",
 	};
 	int modes[] = {PSR_MODE_1, PSR_MODE_2, PR_MODE};
-	enum feature features[] = {FEATURE_NONE, FEATURE_FBC};
+	enum feature features[] = {FEATURE_NONE, FEATURE_FBC, FEATURE_JOINER,
+				   FEATURE_FORCE_JOINER};
 	igt_output_t *output;
 	bool fbc_chipset_support = false;
 
@@ -831,6 +1016,9 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 
 	for (y = 0; y < ARRAY_SIZE(features); y++) {
 		for (z = 0; z < ARRAY_SIZE(modes); z++) {
+			if (feature_is_joiner(features[y]) && modes[z] != PSR_MODE_1)
+				continue;
+
 			data.feature = features[y];
 			data.op_psr_mode = modes[z];
 			data.fbc_flag = fbc_chipset_support &&
-- 
2.43.0

