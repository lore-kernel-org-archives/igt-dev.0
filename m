Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AE8606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 09:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xef6jARV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F41511266B;
	Fri, 18 Dec 2026 09:41:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E358310F06C
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797586634; x=1829122634;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LBE4mBg/tKjnn+QGjHiGJlJgtTrqLRgTMM9dtGz1GKs=;
 b=Xef6jARVQGKLYeybjZ4YncwsPTtEqbp00HgSs28GK8MxbTCDNO2G40S/
 uxxINh7lfB5PmhbUJq3WPjjiBWEMioNLchygyGVi6SCLhEJP9d/4cX6iI
 vSD6ZM4IjSLI4IKi1yxZfCp31SmWlApnBdAFz8qUf/KJhdGF88wkdSdMk
 W/wYcg9s2OAbNdvjwYD1fjTj+iohs5MxzPeJLWs9dpbALmOFwHyJIq06g
 GKQ5uwi37RAGklU4thOjwE/RdG9ws/ST1nYPXcV1z/1HFJdGZNfBHMt3t
 ZUcUY4pYSdY74nVjc77remIOGKE59gHnh4w8s4k+xeK3do2C/e19UcUws A==;
X-CSE-ConnectionGUID: gMeUE/KIQHijOI3jhxvnSQ==
X-CSE-MsgGUID: w3WTl38oRQ2ZVtN3ivtZgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6756094"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6756094"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:37:14 -0800
X-CSE-ConnectionGUID: 992s3byTRmylLKwro7v3rg==
X-CSE-MsgGUID: 3MdkjY89SJeYrN+FkJYhIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17711797"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:37:12 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t 1/3] tests/intel/kms_psr: Add PSR1 with joiner test
Date: Fri, 18 Dec 2026 15:06:25 +0530
Message-ID: <20261218093627.1247521-2-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218093627.1247521-1-jeevan.b@intel.com>
References: <20261218093627.1247521-1-jeevan.b@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Display version 35+ supports PSR1 with pipe joiner on pipes A+B and
B+C. Add psr-joiner-basic to verify PSR1 entry and exit with a native
big joiner mode.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr.c | 89 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c
index c8e3ed2e7..d193be4b0 100644
--- a/tests/intel/kms_psr.c
+++ b/tests/intel/kms_psr.c
@@ -275,6 +275,12 @@
  * @plane-move:         Move plane position
  */
 
+/**
+ * SUBTEST: psr-joiner-basic
+ * Description: Check if psr1 is entered and detects page-flip changes with
+ *              a native big joiner mode
+ */
+
 #define SUSPEND_OUTPUT_LIMIT 2
 
 enum operations {
@@ -318,6 +324,7 @@ typedef struct {
 	int mod_size;
 	int mod_stride;
 	drmModeModeInfo *mode;
+	drmModeModeInfo joiner_mode;
 	igt_output_t *output;
 	bool fbc_flag;
 	bool all_outputs;
@@ -770,6 +777,83 @@ static void dpms_off_on(data_t *data)
 				   DRM_MODE_DPMS_ON);
 }
 
+static void joiner_setup(data_t *data)
+{
+	igt_require_f(bigjoiner_mode_found(data->drm_fd,
+					   data->output->config.connector,
+					   igt_get_max_dotclock(data->drm_fd),
+					   &data->joiner_mode),
+		      "No big joiner mode found on %s\n", data->output->name);
+	igt_output_override_mode(data->output, &data->joiner_mode);
+	data->mode = &data->joiner_mode;
+}
+
+static void assert_joiner_psr(data_t *data, igt_crtc_t *crtc)
+{
+	igt_assert_f(igt_is_joiner_enabled_for_pipe(data->drm_fd,
+						    crtc->hardware_pipe),
+		     "Joiner not enabled on pipe %s\n", igt_crtc_name(crtc));
+	igt_assert_f(psr_wait_entry_if_enabled(data),
+		     "PSR1 not entered with joiner on pipe %s\n",
+		     igt_crtc_name(crtc));
+}
+
+static void test_psr_joiner(data_t *data, igt_crtc_t *crtc,
+			    enum operations op, int plane_id)
+{
+	/*
+	 * Set the PSR mode before selecting joiner: the debugfs write
+	 * commits the current configuration, which must not be joined yet.
+	 */
+	psr_enable_if_enabled(data);
+
+	igt_output_set_crtc(data->output, crtc);
+	joiner_setup(data);
+	igt_require(intel_pipe_output_combo_valid(&data->display));
+
+	data->crtc_id = crtc->crtc_id;
+	data->op = op;
+	data->test_plane_id = plane_id;
+
+	setup_test_plane(data, data->test_plane_id);
+	assert_joiner_psr(data, crtc);
+
+	run_test(data);
+	test_cleanup(data);
+}
+
+static void run_psr_joiner(data_t *data, enum operations op, int plane_id)
+{
+	igt_output_t *output;
+	igt_crtc_t *crtc;
+
+	igt_require_f(intel_display_ver(data->devid) >= 35,
+		      "PSR1 with joiner requires display version 35+\n");
+
+	data->op_psr_mode = PSR_MODE_1;
+	data->op_fbc_mode = FBC_DISABLED;
+
+	for_each_connected_output(&data->display, output) {
+		if (!psr_sink_support(data->drm_fd, data->debugfs_fd,
+				      PSR_MODE_1, output))
+			continue;
+
+		for_each_crtc(&data->display, crtc) {
+			/* PSR1 with joiner is supported on pipes A+B and B+C */
+			if (crtc->hardware_pipe > PIPE_B ||
+			    !igt_crtc_for_pipe(&data->display,
+					       crtc->hardware_pipe + 1))
+				continue;
+
+			igt_display_reset(&data->display);
+			data->output = output;
+			igt_dynamic_f("pipe-%s-%s", igt_crtc_name(crtc),
+				      output->name)
+				test_psr_joiner(data, crtc, op, plane_id);
+		}
+	}
+}
+
 static int opt_handler(int opt, int opt_index, void *opt_data)
 {
 	data_t *data = opt_data;
@@ -992,6 +1076,11 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 		}
 	}
 
+	igt_describe("Check if psr1 is entered and detects page-flip changes "
+		     "with a native big joiner mode");
+	igt_subtest_with_dynamic("psr-joiner-basic")
+		run_psr_joiner(&data, PAGE_FLIP, DRM_PLANE_TYPE_PRIMARY);
+
 	igt_fixture() {
 
 		close(data.debugfs_fd);
-- 
2.43.0

