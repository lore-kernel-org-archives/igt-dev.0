Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D46606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 09:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DYtP07xq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5227B10F06C;
	Fri, 18 Dec 2026 09:39:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 089B111266B
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797586636; x=1829122636;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=moC+MZ4byFd+BwlFc74UeZwtzb+Cev7offGypzLOcYo=;
 b=DYtP07xqRkUVvlT1QeFQ6vz3TwnDHbm5kVkeadAfg5ecqXqFipFUtglw
 9xn6cCA1zzC7D1b2XyYIf36Y0DkP7adgUyhmPxXH4z9qEddMPa9jJEqcF
 Vauty+1E81UlctAYh61ClFlAzTFn2+yrT6o2pMExVRyz80ycWAfwHSvpP
 zvPKjrY0vtak2fhx4I7CDCXDJH7YdqFSMICIlHnW/scaEkRJCODHV2tBu
 GAQcUho14Q1VBiAuHH+nyh6A1chq6M7M1CuXGeKzcKV15dLjGY3fy6yc9
 /PCCVzK+kZWk6jjpHYg1pejZDdJBfpir2EqEWojxMG9HqgOLzYlmZT3aN A==;
X-CSE-ConnectionGUID: pP96mPi4TAOQBN2rSoTa5Q==
X-CSE-MsgGUID: iMpsqEjQQEyeRKgG67S/Mw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6756097"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6756097"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:37:16 -0800
X-CSE-ConnectionGUID: wXdXVU6zQ8egu0D/d+6Mmg==
X-CSE-MsgGUID: kM49WnUvTBm7q2Ar/vLa1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17711835"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:37:14 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t 2/3] tests/intel/kms_psr: Add PSR1 with force joiner
 tests
Date: Fri, 18 Dec 2026 15:06:26 +0530
Message-ID: <20261218093627.1247521-3-jeevan.b@intel.com>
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

Add psr-force-joiner-* subtests to cover PSR1 with joiner on outputs
without a native big joiner mode. Cover page flip, sprite and cursor
plane move, dpms and suspend, verifying joiner and PSR1 at each step.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr.c | 127 +++++++++++++++++++++++++++++++++++++-----
 1 file changed, 114 insertions(+), 13 deletions(-)

diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c
index d193be4b0..91a5ea344 100644
--- a/tests/intel/kms_psr.c
+++ b/tests/intel/kms_psr.c
@@ -279,6 +279,26 @@
  * SUBTEST: psr-joiner-basic
  * Description: Check if psr1 is entered and detects page-flip changes with
  *              a native big joiner mode
+ *
+ * SUBTEST: psr-force-joiner-basic
+ * Description: Check if psr1 is entered and detects page-flip changes with
+ *              force big joiner
+ *
+ * SUBTEST: psr-force-joiner-%s-plane-move
+ * Description: Check if psr1 detects %arg[1] plane move with force big joiner
+ *
+ * arg[1]:
+ *
+ * @cursor:             Cursor
+ * @sprite:             Sprite
+ *
+ * SUBTEST: psr-force-joiner-dpms
+ * Description: Check if psr1 is re-entered after dpms off/on with force big
+ *              joiner
+ *
+ * SUBTEST: psr-force-joiner-suspend
+ * Description: Check if psr1 is re-entered after suspend/resume with force
+ *              big joiner
  */
 
 #define SUSPEND_OUTPUT_LIMIT 2
@@ -777,15 +797,48 @@ static void dpms_off_on(data_t *data)
 				   DRM_MODE_DPMS_ON);
 }
 
-static void joiner_setup(data_t *data)
+enum joiner_flags {
+	JOINER_FORCE	= 1 << 0,
+	JOINER_DPMS	= 1 << 1,
+	JOINER_SUSPEND	= 1 << 2,
+};
+
+/*
+ * Select the joiner configuration: either a native big joiner mode, or
+ * force big joiner on a preferred mode that doesn't need joiner itself.
+ */
+static void joiner_setup(data_t *data, bool force)
 {
-	igt_require_f(bigjoiner_mode_found(data->drm_fd,
-					   data->output->config.connector,
-					   igt_get_max_dotclock(data->drm_fd),
-					   &data->joiner_mode),
-		      "No big joiner mode found on %s\n", data->output->name);
-	igt_output_override_mode(data->output, &data->joiner_mode);
-	data->mode = &data->joiner_mode;
+	drmModeConnector *connector = data->output->config.connector;
+	int max_dotclock = igt_get_max_dotclock(data->drm_fd);
+
+	if (!force) {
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
 }
 
 static void assert_joiner_psr(data_t *data, igt_crtc_t *crtc)
@@ -799,7 +852,8 @@ static void assert_joiner_psr(data_t *data, igt_crtc_t *crtc)
 }
 
 static void test_psr_joiner(data_t *data, igt_crtc_t *crtc,
-			    enum operations op, int plane_id)
+			    enum operations op, int plane_id,
+			    unsigned int flags)
 {
 	/*
 	 * Set the PSR mode before selecting joiner: the debugfs write
@@ -808,7 +862,7 @@ static void test_psr_joiner(data_t *data, igt_crtc_t *crtc,
 	psr_enable_if_enabled(data);
 
 	igt_output_set_crtc(data->output, crtc);
-	joiner_setup(data);
+	joiner_setup(data, flags & JOINER_FORCE);
 	igt_require(intel_pipe_output_combo_valid(&data->display));
 
 	data->crtc_id = crtc->crtc_id;
@@ -818,11 +872,28 @@ static void test_psr_joiner(data_t *data, igt_crtc_t *crtc,
 	setup_test_plane(data, data->test_plane_id);
 	assert_joiner_psr(data, crtc);
 
+	if (flags & JOINER_DPMS) {
+		dpms_off_on(data);
+		assert_joiner_psr(data, crtc);
+	}
+
+	if (flags & JOINER_SUSPEND) {
+		igt_system_suspend_autoresume(SUSPEND_STATE_MEM,
+					      SUSPEND_TEST_NONE);
+		assert_joiner_psr(data, crtc);
+	}
+
 	run_test(data);
 	test_cleanup(data);
+
+	if (flags & JOINER_FORCE)
+		kmstest_force_connector_joiner(data->drm_fd,
+					       data->output->config.connector,
+					       JOINED_PIPES_DEFAULT);
 }
 
-static void run_psr_joiner(data_t *data, enum operations op, int plane_id)
+static void run_psr_joiner(data_t *data, enum operations op, int plane_id,
+			   unsigned int flags)
 {
 	igt_output_t *output;
 	igt_crtc_t *crtc;
@@ -849,7 +920,7 @@ static void run_psr_joiner(data_t *data, enum operations op, int plane_id)
 			data->output = output;
 			igt_dynamic_f("pipe-%s-%s", igt_crtc_name(crtc),
 				      output->name)
-				test_psr_joiner(data, crtc, op, plane_id);
+				test_psr_joiner(data, crtc, op, plane_id, flags);
 		}
 	}
 }
@@ -1079,7 +1150,37 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 	igt_describe("Check if psr1 is entered and detects page-flip changes "
 		     "with a native big joiner mode");
 	igt_subtest_with_dynamic("psr-joiner-basic")
-		run_psr_joiner(&data, PAGE_FLIP, DRM_PLANE_TYPE_PRIMARY);
+		run_psr_joiner(&data, PAGE_FLIP, DRM_PLANE_TYPE_PRIMARY, 0);
+
+	igt_describe("Check if psr1 is entered and detects page-flip changes "
+		     "with force big joiner");
+	igt_subtest_with_dynamic("psr-force-joiner-basic")
+		run_psr_joiner(&data, PAGE_FLIP, DRM_PLANE_TYPE_PRIMARY,
+			       JOINER_FORCE);
+
+	igt_describe("Check if psr1 detects sprite plane move with force "
+		     "big joiner");
+	igt_subtest_with_dynamic("psr-force-joiner-sprite-plane-move")
+		run_psr_joiner(&data, PLANE_MOVE, DRM_PLANE_TYPE_OVERLAY,
+			       JOINER_FORCE);
+
+	igt_describe("Check if psr1 detects cursor plane move with force "
+		     "big joiner");
+	igt_subtest_with_dynamic("psr-force-joiner-cursor-plane-move")
+		run_psr_joiner(&data, PLANE_MOVE, DRM_PLANE_TYPE_CURSOR,
+			       JOINER_FORCE);
+
+	igt_describe("Check if psr1 is re-entered after dpms off/on with "
+		     "force big joiner");
+	igt_subtest_with_dynamic("psr-force-joiner-dpms")
+		run_psr_joiner(&data, PAGE_FLIP, DRM_PLANE_TYPE_PRIMARY,
+			       JOINER_FORCE | JOINER_DPMS);
+
+	igt_describe("Check if psr1 is re-entered after suspend/resume with "
+		     "force big joiner");
+	igt_subtest_with_dynamic("psr-force-joiner-suspend")
+		run_psr_joiner(&data, PAGE_FLIP, DRM_PLANE_TYPE_PRIMARY,
+			       JOINER_FORCE | JOINER_SUSPEND);
 
 	igt_fixture() {
 
-- 
2.43.0

