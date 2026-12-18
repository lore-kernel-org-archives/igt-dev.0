Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D30606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 09:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oE4d9o8I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C07011266B;
	Fri, 18 Dec 2026 09:40:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0375410E28D
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797586638; x=1829122638;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xBnz9uQGrSPTFWiyXHX32oJqr8AKmUTdfVL8s3Likh4=;
 b=oE4d9o8IqUfANxAioWfIcK2TIuyVWMbFAWtrY1SQ3BxyZma1f3XA5tWp
 xATHLMun1yNjwDqbXYevQN2PXznXDfOu95JGzrnGerJoaGbg2y147yuMz
 lG1GTilGkSlmPq9HJkgX+2HhptHEHkznpVbYwgabvvah6AkBgPpNu4KS9
 gaxG/B2Zfuhza7i9TlYoVBPp9anygBjrOgRf8Zxon6ouhfnOvguKYTOoy
 Hq9IX0PbUPDQPRuCVxJBG9Hm210mKdrXn6cLi1R6ubMiBT7uVOkghLVWH
 Yp4PBgs9GgW3uJVlx9SREY3jDgeI89SbEh9uhR4o3fDR78dHj4NEnMHeJ w==;
X-CSE-ConnectionGUID: LApwpuHmSjeZP+u0gWHRUw==
X-CSE-MsgGUID: ytfb8nvcSyGunhxBpnmnsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6756099"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6756099"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:37:18 -0800
X-CSE-ConnectionGUID: 7E4QP5TlRnCRi961ZnEw5g==
X-CSE-MsgGUID: 7aDnF97/QuqJ+5xLj1/Knw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17711871"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:37:17 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t 3/3] tests/intel/kms_psr: Add PSR1 joiner toggle and
 invalid pipe tests
Date: Fri, 18 Dec 2026 15:06:27 +0530
Message-ID: <20261218093627.1247521-4-jeevan.b@intel.com>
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

Add psr-force-joiner-toggle to verify PSR1 re-entry when switching
between joined and non-joined configurations, and
psr-force-joiner-invalid-pipe to verify PSR1 stays disabled with joiner
on pipes other than A and B, as the PSR1 port must be on pipe A or B.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr.c | 91 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 79 insertions(+), 12 deletions(-)

diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c
index 91a5ea344..dcec6e565 100644
--- a/tests/intel/kms_psr.c
+++ b/tests/intel/kms_psr.c
@@ -299,6 +299,14 @@
  * SUBTEST: psr-force-joiner-suspend
  * Description: Check if psr1 is re-entered after suspend/resume with force
  *              big joiner
+ *
+ * SUBTEST: psr-force-joiner-toggle
+ * Description: Check if psr1 is re-entered when toggling force big joiner
+ *              off and on
+ *
+ * SUBTEST: psr-force-joiner-invalid-pipe
+ * Description: Check that psr1 is not enabled with force big joiner on
+ *              pipes other than A and B
  */
 
 #define SUSPEND_OUTPUT_LIMIT 2
@@ -801,6 +809,8 @@ enum joiner_flags {
 	JOINER_FORCE	= 1 << 0,
 	JOINER_DPMS	= 1 << 1,
 	JOINER_SUSPEND	= 1 << 2,
+	JOINER_TOGGLE	= 1 << 3,
+	JOINER_INVALID_PIPE = 1 << 4,
 };
 
 /*
@@ -841,16 +851,38 @@ static void joiner_setup(data_t *data, bool force)
 		     "Force joiner not enabled on %s\n", data->output->name);
 }
 
-static void assert_joiner_psr(data_t *data, igt_crtc_t *crtc)
+static void assert_joiner_psr(data_t *data, igt_crtc_t *crtc, bool joiner,
+			      bool psr)
 {
 	igt_assert_f(igt_is_joiner_enabled_for_pipe(data->drm_fd,
-						    crtc->hardware_pipe),
-		     "Joiner not enabled on pipe %s\n", igt_crtc_name(crtc));
-	igt_assert_f(psr_wait_entry_if_enabled(data),
-		     "PSR1 not entered with joiner on pipe %s\n",
+						    crtc->hardware_pipe) == joiner,
+		     "Joiner %s on pipe %s\n", joiner ? "not enabled" : "enabled",
+		     igt_crtc_name(crtc));
+	igt_assert_f(psr_wait_entry_if_enabled(data) == psr,
+		     "PSR1 %s on pipe %s\n", psr ? "not entered" : "entered",
 		     igt_crtc_name(crtc));
 }
 
+/* Disable the pipe, change force joiner and re-enable it with a full modeset */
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
 static void test_psr_joiner(data_t *data, igt_crtc_t *crtc,
 			    enum operations op, int plane_id,
 			    unsigned int flags)
@@ -870,20 +902,35 @@ static void test_psr_joiner(data_t *data, igt_crtc_t *crtc,
 	data->test_plane_id = plane_id;
 
 	setup_test_plane(data, data->test_plane_id);
-	assert_joiner_psr(data, crtc);
+
+	if (flags & JOINER_INVALID_PIPE) {
+		assert_joiner_psr(data, crtc, true, false);
+		goto cleanup;
+	}
+
+	assert_joiner_psr(data, crtc, true, true);
 
 	if (flags & JOINER_DPMS) {
 		dpms_off_on(data);
-		assert_joiner_psr(data, crtc);
+		assert_joiner_psr(data, crtc, true, true);
 	}
 
 	if (flags & JOINER_SUSPEND) {
 		igt_system_suspend_autoresume(SUSPEND_STATE_MEM,
 					      SUSPEND_TEST_NONE);
-		assert_joiner_psr(data, crtc);
+		assert_joiner_psr(data, crtc, true, true);
+	}
+
+	if (flags & JOINER_TOGGLE) {
+		joiner_toggle(data, crtc, false);
+		assert_joiner_psr(data, crtc, false, true);
+		joiner_toggle(data, crtc, true);
+		assert_joiner_psr(data, crtc, true, true);
 	}
 
 	run_test(data);
+
+cleanup:
 	test_cleanup(data);
 
 	if (flags & JOINER_FORCE)
@@ -901,6 +948,9 @@ static void run_psr_joiner(data_t *data, enum operations op, int plane_id,
 	igt_require_f(intel_display_ver(data->devid) >= 35,
 		      "PSR1 with joiner requires display version 35+\n");
 
+	if (flags & JOINER_TOGGLE)
+		igt_require(data->display.is_atomic);
+
 	data->op_psr_mode = PSR_MODE_1;
 	data->op_fbc_mode = FBC_DISABLED;
 
@@ -910,10 +960,15 @@ static void run_psr_joiner(data_t *data, enum operations op, int plane_id,
 			continue;
 
 		for_each_crtc(&data->display, crtc) {
-			/* PSR1 with joiner is supported on pipes A+B and B+C */
-			if (crtc->hardware_pipe > PIPE_B ||
-			    !igt_crtc_for_pipe(&data->display,
-					       crtc->hardware_pipe + 1))
+			/*
+			 * PSR1 port must be on pipe A or B, so PSR1 with joiner
+			 * is supported on pipes A+B and B+C only.
+			 */
+			bool valid_pipe = crtc->hardware_pipe <= PIPE_B;
+
+			if (!igt_crtc_for_pipe(&data->display,
+					       crtc->hardware_pipe + 1) ||
+			    valid_pipe == !!(flags & JOINER_INVALID_PIPE))
 				continue;
 
 			igt_display_reset(&data->display);
@@ -1182,6 +1237,18 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 		run_psr_joiner(&data, PAGE_FLIP, DRM_PLANE_TYPE_PRIMARY,
 			       JOINER_FORCE | JOINER_SUSPEND);
 
+	igt_describe("Check if psr1 is re-entered when toggling force big "
+		     "joiner off and on");
+	igt_subtest_with_dynamic("psr-force-joiner-toggle")
+		run_psr_joiner(&data, PAGE_FLIP, DRM_PLANE_TYPE_PRIMARY,
+			       JOINER_FORCE | JOINER_TOGGLE);
+
+	igt_describe("Check that psr1 is not enabled with force big joiner on "
+		     "pipes other than A and B");
+	igt_subtest_with_dynamic("psr-force-joiner-invalid-pipe")
+		run_psr_joiner(&data, PAGE_FLIP, DRM_PLANE_TYPE_PRIMARY,
+			       JOINER_FORCE | JOINER_INVALID_PIPE);
+
 	igt_fixture() {
 
 		close(data.debugfs_fd);
-- 
2.43.0

