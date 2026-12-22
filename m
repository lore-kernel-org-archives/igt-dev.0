Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193A3606A696
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 09:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KIaFYwPK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C09FA10EB96;
	Tue, 22 Dec 2026 09:59:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58E9F10EB04
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 09:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797933300; x=1829469300;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=dKSFIEnlx7IpHp0H22lRWhmWCG55uAsi5jCvZxxd5mM=;
 b=KIaFYwPKX22oHOrfqJBHMFciD+Zye3vuOyIQJMQK1niseImPDt+cn2jG
 MgKLe6zqWOlgU8Q4ktYc6HgxEowOT9k+Vx1G8QZ0zTt3EcE29JlmbD+zC
 5r4OhYTBiheBtoaZHQJKAir9T897BgPpk/jrjuyK9hMY/xEBZJulh77r7
 fXTCRABoqToE+Tm9cVH3HX+7MstZrvMkj7cTmKRG7JixqT5B0f1wuHYmF
 bXlxHn2InB5g0nsFkJRH2Enai6b2pMAGYfyTiNXECsjmQahS/0Y1iFcQ9
 Xce5Z58ZEetxW0RLOFT8wHnvCYzjQwR+EeX2AxDUKfWMaNNerB3E4tPjI A==;
X-CSE-ConnectionGUID: VcG6gacrTNKqm2eIbebrJg==
X-CSE-MsgGUID: T9zIyJ1KQ9+eOvICZxC4Cg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7038441"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7038441"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:54:59 -0800
X-CSE-ConnectionGUID: b0p0tgRdQIK71PFv4bbibA==
X-CSE-MsgGUID: xVn7yvNFSOa8RlrGErFvgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19550515"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:54:58 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t v3 2/3] tests/intel/kms_psr: Add joiner and force joiner
 variants
Date: Tue, 22 Dec 2026 15:24:12 +0530
Message-ID: <20261222095413.2011074-3-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222095413.2011074-1-jeevan.b@intel.com>
References: <20261222095413.2011074-1-jeevan.b@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add joiner and force-joiner features to the existing PSR1 and PSR2
subtests, using a native big joiner mode or forcing big joiner on the
preferred mode, and verify joiner is enabled before running the test.

PSR2 is supported with joiner on all display versions, while PSR1 with
joiner needs display version 35+.

v3: Run the joiner variants for PSR2 as well (Jouni)

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr.c | 211 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 210 insertions(+), 1 deletion(-)

diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c
index 794a39421..bfeeacfba 100644
--- a/tests/intel/kms_psr.c
+++ b/tests/intel/kms_psr.c
@@ -275,6 +275,115 @@
  * @plane-move:         Move plane position
  */
 
+/**
+ * SUBTEST: %s-%s-basic
+ * Description: Basic check for %arg[2] with %arg[1] if it is detecting
+ *              changes made in planes
+ *
+ * SUBTEST: %s-%s-dpms
+ * Description: Check if %arg[2] with %arg[1] is detecting changes when
+ *              rendering operation is performed with dpms enabled or disabled
+ *
+ * SUBTEST: %s-%s-no-drrs
+ * Description: Check if %arg[2] with %arg[1] is detecting changes when drrs
+ *              is disabled
+ *
+ * SUBTEST: %s-%s-suspend
+ * Description: Check if %arg[2] with %arg[1] is detecting changes when plane
+ *              operation is performed with suspend resume cycles
+ *
+ * SUBTEST: %s-%s-primary-page-flip
+ * Description: Check if %arg[2] with %arg[1] is detecting page-flipping
+ *              operation performed on primary plane
+ *
+ * arg[1]:
+ *
+ * @joiner:             big joiner
+ * @force-joiner:       force big joiner
+ *
+ * arg[2]:
+ *
+ * @psr:                psr1
+ * @psr2:               psr2
+ */
+
+/**
+ * SUBTEST: %s-%s-%s-%s
+ * Description: Check if %arg[2] with %arg[1] is detecting memory mapping
+ *              %arg[4] operations performed on %arg[3] planes
+ * Driver requirement: i915
+ *
+ * arg[1]:
+ *
+ * @joiner:             big joiner
+ * @force-joiner:       force big joiner
+ *
+ * arg[2]:
+ *
+ * @psr:                psr1
+ * @psr2:               psr2
+ *
+ * arg[3]:
+ *
+ * @cursor:             Cursor plane
+ * @primary:            Primary plane
+ * @sprite:             Sprite plane
+ *
+ * arg[4]:
+ *
+ * @mmap-cpu:           MMAP CPU
+ * @mmap-gtt:           MMAP GTT
+ */
+
+/**
+ * SUBTEST: %s-%s-primary-%s
+ * Description: Check if %arg[2] with %arg[1] is detecting rendering
+ *              operations %arg[3] when performed on primary plane
+ *
+ * arg[1]:
+ *
+ * @joiner:             big joiner
+ * @force-joiner:       force big joiner
+ *
+ * arg[2]:
+ *
+ * @psr:                psr1
+ * @psr2:               psr2
+ *
+ * arg[3]:
+ *
+ * @blt:                Blitter
+ * @render:             Render
+ */
+
+/**
+ * SUBTEST: %s-%s-%s-%s
+ * Description: Check if %arg[2] with %arg[1] is detecting rendering and plane
+ *              operations %arg[4] performed on %arg[3] planes
+ *
+ * arg[1]:
+ *
+ * @joiner:             big joiner
+ * @force-joiner:       force big joiner
+ *
+ * arg[2]:
+ *
+ * @psr:                psr1
+ * @psr2:               psr2
+ *
+ * arg[3]:
+ *
+ * @cursor:             Cursor plane
+ * @sprite:             Sprite plane
+ *
+ * arg[4]:
+ *
+ * @blt:                Blitter
+ * @render:             Render
+ * @plane-onoff:        Plane On off
+ * @plane-move:         Move plane position
+ */
+
 #define SUSPEND_OUTPUT_LIMIT 2
 
 enum operations {
@@ -305,8 +414,15 @@ static const char *op_str(enum operations op)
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
@@ -323,6 +439,7 @@ typedef struct {
 	int mod_size;
 	int mod_stride;
 	drmModeModeInfo *mode;
+	drmModeModeInfo joiner_mode;
 	igt_output_t *output;
 	bool fbc_flag;
 	bool all_outputs;
@@ -638,6 +755,11 @@ static void test_cleanup(data_t *data)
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
@@ -720,6 +842,71 @@ static igt_crtc_t * get_pipe_for_output(igt_display_t *display,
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
+	igt_require_f(data->op_psr_mode != PSR_MODE_1 ||
+		      intel_display_ver(data->devid) >= 35,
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
@@ -729,6 +916,22 @@ static void test_setup(data_t *data)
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
+		igt_require_f(joiner_crtc, "No valid pipe for PSR with joiner\n");
+
+		joiner_test_setup(data, joiner_crtc);
+		igt_assert(psr_wait_entry_if_enabled(data));
+		return;
+	}
+
 	igt_skip_on_f(IS_BATTLEMAGE(data->devid) && data->feature == FEATURE_FBC,
 		      "FBC isn't supported on BMG\n");
 
@@ -806,9 +1009,12 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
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
 
@@ -831,6 +1037,9 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 
 	for (y = 0; y < ARRAY_SIZE(features); y++) {
 		for (z = 0; z < ARRAY_SIZE(modes); z++) {
+			if (feature_is_joiner(features[y]) && modes[z] == PR_MODE)
+				continue;
+
 			data.feature = features[y];
 			data.op_psr_mode = modes[z];
 			data.fbc_flag = fbc_chipset_support &&
-- 
2.43.0

