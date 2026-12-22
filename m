Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAC3606A33C
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 11:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MfDFkTdE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DDFC10E530;
	Tue, 22 Dec 2026 11:42:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A645F10E4AB
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 11:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797939476; x=1829475476;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=IXBz3OwTkFGEiWDDbydK+mlEeH8yev4CII36cvM1D74=;
 b=MfDFkTdErGodYJO9CWDVTFTMv6Yehd30i3gwGmR7QYi56Xumze6Y2ayd
 SUntwUKzmQJxvP6Kc7do4zxECNdCfEkhf3NqxH3smJYovp9ppdqWwAkUG
 3b8aRXMirphPFZMygHis2m8Vm6jklbDEIVgYGwcLI5wcjgqMcA06fjEu1
 B+rs1TFegrllQEbo5xmWM9eW5hj3IzH2x7LqSThNwebCLYVz46SwoLChi
 wAzeNlAyIYNJJRJQCImD0zAV2dspI7I1RhDEn3915VAEaWzz4W6burLzG
 XlHkibMawQDdNYY5uy9IJ8FThvLDSXbBPTYZt011FAwXBQeCEOfiXrN+q Q==;
X-CSE-ConnectionGUID: CVU6Dl30S0GX5EKJV6xsbg==
X-CSE-MsgGUID: 2vfuteWuT7Shf/8p6AiXQA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6981076"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6981076"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:37:56 -0800
X-CSE-ConnectionGUID: 08vPFqj+QGiuRwOdwzDvlA==
X-CSE-MsgGUID: NTDbh6OxSeqCUtqo500UuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19569682"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:37:54 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t v4 3/3] tests/intel/kms_psr: Add force joiner toggle and
 invalid pipe tests
Date: Tue, 22 Dec 2026 17:07:06 +0530
Message-ID: <20261222113706.2029187-4-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222113706.2029187-1-jeevan.b@intel.com>
References: <20261222113706.2029187-1-jeevan.b@intel.com>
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

Add force-joiner-<mode>-toggle subtests to the main loop to verify PSR
re-entry when switching force joiner off and on, for PSR1, PSR2 and
PR.

Add psr-force-joiner-invalid-pipe to verify PSR1 stays disabled with
joiner on pipes other than A and B, as the PSR1 port must be on pipe A
or B.

v3: Move the toggle test into the main loop (Jouni)
v4: Run the toggle test for PR as well (Jouni)

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr.c | 129 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 129 insertions(+)

diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c
index f9f4f2352..f7d00c1fe 100644
--- a/tests/intel/kms_psr.c
+++ b/tests/intel/kms_psr.c
@@ -481,6 +481,30 @@
  * @plane-move:         Move plane position
  */
 
+/**
+ * SUBTEST: force-joiner-%s-toggle
+ * Description: Check if %arg[1] is re-entered when toggling force big joiner
+ *              off and on
+ *
+ * arg[1]:
+ *
+ * @psr:                psr1
+ * @psr2:               psr2
+ */
+
+/**
+ * SUBTEST: force-joiner-pr-toggle
+ * Description: Check if pr is re-entered when toggling force big joiner
+ *              off and on
+ * Mega feature: Panel Replay
+ */
+
+/**
+ * SUBTEST: psr-force-joiner-invalid-pipe
+ * Description: Check that psr1 is not enabled with force big joiner on
+ *              pipes other than A and B
+ */
+
 #define SUSPEND_OUTPUT_LIMIT 2
 
 enum operations {
@@ -540,6 +564,8 @@ typedef struct {
 	igt_output_t *output;
 	bool fbc_flag;
 	bool all_outputs;
+	bool joiner_toggle;
+	igt_crtc_t *joiner_crtc;
 } data_t;
 
 static void create_cursor_fb(data_t *data)
@@ -754,6 +780,8 @@ static void fb_dirty_fb_ioctl(data_t *data, struct igt_fb *fb)
 	igt_assert(ret == 0 || ret == -ENOSYS);
 }
 
+static void joiner_toggle_off_on(data_t *data);
+
 static void run_test(data_t *data)
 {
 	uint32_t handle = data->fb_white.gem_handle;
@@ -761,6 +789,9 @@ static void run_test(data_t *data)
 	void *ptr;
 	const char *expected = "";
 
+	if (data->joiner_toggle)
+		joiner_toggle_off_on(data);
+
 	/* Confirm that screen became Green */
 	manual("screen GREEN");
 
@@ -1000,6 +1031,7 @@ static void joiner_test_setup(data_t *data, igt_crtc_t *crtc)
 	igt_require(intel_pipe_output_combo_valid(&data->display));
 
 	data->crtc_id = crtc->crtc_id;
+	data->joiner_crtc = crtc;
 	setup_test_plane(data, data->test_plane_id);
 	assert_joiner(data, crtc, true);
 }
@@ -1074,6 +1106,72 @@ static void dpms_off_on(data_t *data)
 				   DRM_MODE_DPMS_ON);
 }
 
+static void joiner_toggle(data_t *data, igt_crtc_t *crtc, bool enable)
+{
+	igt_plane_t *primary = igt_output_get_plane_type(data->output,
+							 DRM_PLANE_TYPE_PRIMARY);
+
+	igt_plane_set_fb(primary, NULL);
+	igt_output_set_crtc(data->output, NULL);
+	igt_display_commit2(&data->display, COMMIT_ATOMIC);
+
+	igt_assert(kmstest_force_connector_joiner(data->drm_fd,
+						  data->output->config.connector,
+						  enable ? JOINED_PIPES_BIG_JOINER :
+						  JOINED_PIPES_DEFAULT));
+
+	igt_output_set_crtc(data->output, crtc);
+	igt_plane_set_fb(primary, &data->fb_green);
+	igt_display_commit2(&data->display, COMMIT_ATOMIC);
+}
+
+static void joiner_toggle_off_on(data_t *data)
+{
+	igt_crtc_t *crtc = data->joiner_crtc;
+
+	joiner_toggle(data, crtc, false);
+	assert_joiner(data, crtc, false);
+	igt_assert(psr_wait_entry_if_enabled(data));
+
+	joiner_toggle(data, crtc, true);
+	assert_joiner(data, crtc, true);
+}
+
+static void test_psr_force_joiner_invalid_pipe(data_t *data)
+{
+	igt_output_t *output;
+	igt_crtc_t *crtc;
+
+	data->op_psr_mode = PSR_MODE_1;
+	data->feature = FEATURE_FORCE_JOINER;
+	data->op = PAGE_FLIP;
+	data->test_plane_id = DRM_PLANE_TYPE_PRIMARY;
+
+	for_each_connected_output(&data->display, output) {
+		if (!psr_sink_support(data->drm_fd, data->debugfs_fd,
+				      PSR_MODE_1, output))
+			continue;
+
+		for_each_crtc(&data->display, crtc) {
+			if (!igt_crtc_for_pipe(&data->display,
+					       crtc->hardware_pipe + 1) ||
+			    joiner_pipe_valid(data, crtc))
+				continue;
+
+			igt_display_reset(&data->display);
+			data->output = output;
+			igt_dynamic_f("pipe-%s-%s", igt_crtc_name(crtc),
+				      output->name) {
+				joiner_test_setup(data, crtc);
+				igt_assert_f(!psr_wait_entry_if_enabled(data),
+					     "PSR1 entered on pipe %s\n",
+					     igt_crtc_name(crtc));
+				test_cleanup(data);
+			}
+		}
+	}
+}
+
 static int opt_handler(int opt, int opt_index, void *opt_data)
 {
 	data_t *data = opt_data;
@@ -1303,9 +1401,40 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 					}
 				}
 			}
+
+			if (data.feature != FEATURE_FORCE_JOINER)
+				continue;
+
+			igt_describe("Check if psr is re-entered when toggling force big "
+				     "joiner off and on");
+			igt_subtest_with_dynamic_f("%s%stoggle", append_feature_subtest[y],
+						   append_subtest_name[z]) {
+				igt_require(data.display.is_atomic);
+				for_each_connected_output(&data.display, output) {
+					if (!psr_sink_support(data.drm_fd, data.debugfs_fd,
+							      data.op_psr_mode, output))
+						continue;
+					igt_display_reset(&data.display);
+					data.output = output;
+					igt_dynamic_f("%s", data.output->name) {
+						data.op = PAGE_FLIP;
+						data.test_plane_id = DRM_PLANE_TYPE_PRIMARY;
+						data.joiner_toggle = true;
+						test_setup(&data);
+						run_test(&data);
+						test_cleanup(&data);
+					}
+				}
+			}
+			data.joiner_toggle = false;
 		}
 	}
 
+	igt_describe("Check that psr1 is not enabled with force big joiner on "
+		     "pipes other than A and B");
+	igt_subtest_with_dynamic("psr-force-joiner-invalid-pipe")
+		test_psr_force_joiner_invalid_pipe(&data);
+
 	igt_fixture() {
 
 		close(data.debugfs_fd);
-- 
2.43.0

