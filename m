Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08714606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GFbC4jSU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A448D10F6D7;
	Mon, 21 Dec 2026 14:40:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF97310F6D6
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 14:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797863826; x=1829399826;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ECjYe0ftWDox7cvF5VE4MjjmSN+9Z1ee61/2TJuFCJU=;
 b=GFbC4jSU8BnOG8jUcO02rVJq7vTlabKXZRuWMjQ4KumM7V73eIrSbOXc
 va4eIc5CTMuis14+jkTM2+L/Jx+lW1MUZGdeCxN5grwUm32cqRCplVXd4
 WvP8856aaUbKBAm8pBgW9LrTu81v1w04bLUtvbr7i7pFFj//EW9pUxer7
 WlZMUpvPYq3eMeCjZv1JUbC4zRGVJX58DwudVSimtJ6xb9jVvLxk6Pl21
 3ZN/BD9osPjTvh5Q1i6T3/CNoCg3Vkk2uHD+pTppLPFUqNfQQGRhIw1l4
 Ml/S2NcFhq7bcA8L1GJGFzTOimenSyddguy+21ric0X4GAUGalNuKBTJX A==;
X-CSE-ConnectionGUID: 8Tw1gLWuQ+iZ4FWxyRE0Lw==
X-CSE-MsgGUID: 0vjtFqAhTqKIxpcx52VnTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="963000"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="963000"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:37:06 -0800
X-CSE-ConnectionGUID: RnbpCDNnRUWZmVB6FRiRGw==
X-CSE-MsgGUID: ZQ+Mkrt1RryKkGPfZ2ISHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18908307"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:37:04 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t v2 3/3] tests/intel/kms_psr: Add PSR1 force joiner
 toggle and invalid pipe tests
Date: Mon, 21 Dec 2026 20:06:15 +0530
Message-ID: <20261221143616.1579260-4-jeevan.b@intel.com>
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

Add psr-force-joiner-toggle to verify PSR1 re-entry when switching
between joined and non-joined configurations, and
psr-force-joiner-invalid-pipe to verify PSR1 stays disabled with joiner
on pipes other than A and B, as the PSR1 port must be on pipe A or B.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr.c | 106 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)

diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c
index 8fea152e2..bc3536b92 100644
--- a/tests/intel/kms_psr.c
+++ b/tests/intel/kms_psr.c
@@ -364,6 +364,16 @@
  * @plane-move:         Move plane position
  */
 
+/**
+ * SUBTEST: psr-force-joiner-toggle
+ * Description: Check if psr1 is re-entered when toggling force big joiner
+ *              off and on
+ *
+ * SUBTEST: psr-force-joiner-invalid-pipe
+ * Description: Check that psr1 is not enabled with force big joiner on
+ *              pipes other than A and B
+ */
+
 #define SUSPEND_OUTPUT_LIMIT 2
 
 enum operations {
@@ -956,6 +966,92 @@ static void dpms_off_on(data_t *data)
 				   DRM_MODE_DPMS_ON);
 }
 
+enum joiner_flags {
+	JOINER_TOGGLE		= 1 << 0,
+	JOINER_INVALID_PIPE	= 1 << 1,
+};
+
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
+static void test_psr_force_joiner(data_t *data, igt_crtc_t *crtc,
+				  unsigned int flags)
+{
+	joiner_test_setup(data, crtc);
+
+	if (flags & JOINER_INVALID_PIPE) {
+		igt_assert_f(!psr_wait_entry_if_enabled(data),
+			     "PSR1 entered on pipe %s\n", igt_crtc_name(crtc));
+		goto cleanup;
+	}
+
+	igt_assert(psr_wait_entry_if_enabled(data));
+
+	if (flags & JOINER_TOGGLE) {
+		joiner_toggle(data, crtc, false);
+		assert_joiner(data, crtc, false);
+		igt_assert(psr_wait_entry_if_enabled(data));
+
+		joiner_toggle(data, crtc, true);
+		assert_joiner(data, crtc, true);
+	}
+
+	run_test(data);
+
+cleanup:
+	test_cleanup(data);
+}
+
+static void run_psr_force_joiner(data_t *data, unsigned int flags)
+{
+	igt_output_t *output;
+	igt_crtc_t *crtc;
+
+	if (flags & JOINER_TOGGLE)
+		igt_require(data->display.is_atomic);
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
+			    joiner_pipe_valid(data, crtc) ==
+			    !!(flags & JOINER_INVALID_PIPE))
+				continue;
+
+			igt_display_reset(&data->display);
+			data->output = output;
+			igt_dynamic_f("pipe-%s-%s", igt_crtc_name(crtc),
+				      output->name)
+				test_psr_force_joiner(data, crtc, flags);
+		}
+	}
+}
+
 static int opt_handler(int opt, int opt_index, void *opt_data)
 {
 	data_t *data = opt_data;
@@ -1190,6 +1286,16 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 		}
 	}
 
+	igt_describe("Check if psr1 is re-entered when toggling force big "
+		     "joiner off and on");
+	igt_subtest_with_dynamic("psr-force-joiner-toggle")
+		run_psr_force_joiner(&data, JOINER_TOGGLE);
+
+	igt_describe("Check that psr1 is not enabled with force big joiner on "
+		     "pipes other than A and B");
+	igt_subtest_with_dynamic("psr-force-joiner-invalid-pipe")
+		run_psr_force_joiner(&data, JOINER_INVALID_PIPE);
+
 	igt_fixture() {
 
 		close(data.debugfs_fd);
-- 
2.43.0

