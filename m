Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE0F606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 09:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Go6gELJI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9516D10EAA9;
	Tue, 22 Dec 2026 09:57:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58F7610F9DE
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 09:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797933298; x=1829469298;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=mOzhnPTSwcNE/FANbNr50/9yyVvDFyA2v3jFIBcIYmg=;
 b=Go6gELJIKIPE+0UrxUJW1hjz5lX6k4gqBMvyzHjvCUJ2FdwVm06I22Cp
 oziajXs5W4VVz11+echpulZaFxmX2/gitvFW/0P0k9CwpSHvv3vQq9bFD
 FUgMFvARBdiNgtnijO5HhAxRyy6cI/L3EoUXmfws2AUMn23jxoIVU7oa/
 mUMhASVVlJGPNpSqhLxI5yLvBxZyYcIXO5r7WMnM2tprtpWYN/OjhVF31
 UciN0Xgte3RN7A2CkCK+Il/BnZNS7Hlx8OA4J0akx5AQTH3jW5Vz059jn
 y4yFD4BqaiE/SiflOMDjswD33BebSEdu3hib/oPdmVRAcycX9lyyPkaMN A==;
X-CSE-ConnectionGUID: Ilfh7F0ISJmZXziJwNUNOw==
X-CSE-MsgGUID: Liasuf7PTiO5HdQ8xRH+Ug==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7038437"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7038437"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:54:57 -0800
X-CSE-ConnectionGUID: aZS72deTRwq+30Vo5Zk3cQ==
X-CSE-MsgGUID: hc8dX4qdRuCt7d9sChXFQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19550503"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:54:56 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t v3 1/3] tests/intel/kms_psr: Generalize fbc subtest
 prefix to feature
Date: Tue, 22 Dec 2026 15:24:11 +0530
Message-ID: <20261222095413.2011074-2-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222095413.2011074-1-jeevan.b@intel.com>
References: <20261222095413.2011074-1-jeevan.b@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Replace the fbc-only subtest prefix loop with a generic feature loop so
that other features can reuse the existing PSR subtests. No functional
change.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
Reviewed-by: Jouni Högander <jouni.hogander@intel.com>
---
 tests/intel/kms_psr.c | 50 ++++++++++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c
index 2456553e2..794a39421 100644
--- a/tests/intel/kms_psr.c
+++ b/tests/intel/kms_psr.c
@@ -302,13 +302,18 @@ static const char *op_str(enum operations op)
 	return name[op];
 }
 
+enum feature {
+	FEATURE_NONE,
+	FEATURE_FBC,
+};
+
 typedef struct {
 	int drm_fd;
 	int debugfs_fd;
 	enum operations op;
 	int test_plane_id;
 	enum psr_mode op_psr_mode;
-	enum fbc_mode op_fbc_mode;
+	enum feature feature;
 	uint32_t devid;
 	uint32_t crtc_id;
 	igt_display_t display;
@@ -724,11 +729,10 @@ static void test_setup(data_t *data)
 	igt_require_f(data->output,
 		      "No available output found\n");
 
-
-	igt_skip_on_f(IS_BATTLEMAGE(data->devid) && data->op_fbc_mode == FBC_ENABLED,
+	igt_skip_on_f(IS_BATTLEMAGE(data->devid) && data->feature == FEATURE_FBC,
 		      "FBC isn't supported on BMG\n");
 
-	if (data->op_fbc_mode == FBC_ENABLED)
+	if (data->feature == FEATURE_FBC)
 		igt_require_f(data->fbc_flag,
 			      "Can't test FBC with PSR\n");
 
@@ -751,7 +755,7 @@ static void test_setup(data_t *data)
 		psr_enable_if_enabled(data);
 		setup_test_plane(data, data->test_plane_id);
 		if (psr_wait_entry_if_enabled(data)) {
-			if (data->fbc_flag == true && data->op_fbc_mode == FBC_ENABLED)
+			if (data->fbc_flag && data->feature == FEATURE_FBC)
 				igt_assert_f(intel_fbc_wait_until_enabled(crtc),
 					     "FBC still disabled\n");
 			psr_entered = true;
@@ -799,12 +803,12 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 		"psr2-",
 		"pr-"
 	};
-	const char *append_fbc_subtest[2] = {
+	const char *append_feature_subtest[] = {
 		"",
-		"fbc-"
+		"fbc-",
 	};
 	int modes[] = {PSR_MODE_1, PSR_MODE_2, PR_MODE};
-	int fbc_status[] = {FBC_DISABLED, FBC_ENABLED};
+	enum feature features[] = {FEATURE_NONE, FEATURE_FBC};
 	igt_output_t *output;
 	bool fbc_chipset_support = false;
 
@@ -825,9 +829,9 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 		}
 	}
 
-	for (y = 0; y < ARRAY_SIZE(fbc_status); y++) {
-		data.op_fbc_mode = fbc_status[y];
+	for (y = 0; y < ARRAY_SIZE(features); y++) {
 		for (z = 0; z < ARRAY_SIZE(modes); z++) {
+			data.feature = features[y];
 			data.op_psr_mode = modes[z];
 			data.fbc_flag = fbc_chipset_support &&
 					intel_fbc_supported_for_psr_mode(&data.display,
@@ -835,7 +839,7 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 
 			igt_describe("Basic check for psr if it is detecting changes made "
 				     "in planes");
-			igt_subtest_with_dynamic_f("%s%sbasic", append_fbc_subtest[y],
+			igt_subtest_with_dynamic_f("%s%sbasic", append_feature_subtest[y],
 						   append_subtest_name[z]) {
 				for_each_connected_output(&data.display, output) {
 					if (!psr_sink_support(data.drm_fd, data.debugfs_fd,
@@ -852,7 +856,7 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 			}
 
 			igt_describe("Check if psr is detecting changes when drrs is disabled");
-			igt_subtest_with_dynamic_f("%s%sno-drrs", append_fbc_subtest[y],
+			igt_subtest_with_dynamic_f("%s%sno-drrs", append_feature_subtest[y],
 						   append_subtest_name[z]) {
 				for_each_connected_output(&data.display, output) {
 					if (!psr_sink_support(data.drm_fd, data.debugfs_fd,
@@ -873,8 +877,10 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 				igt_describe("Check if psr is detecting page-flipping,memory "
 					     "mapping and rendering operations performed on "
 					     "primary planes");
-				igt_subtest_with_dynamic_f("%s%sprimary-%s", append_fbc_subtest[y],
-						      append_subtest_name[z], op_str(op)) {
+				igt_subtest_with_dynamic_f("%s%sprimary-%s",
+							   append_feature_subtest[y],
+							   append_subtest_name[z],
+							   op_str(op)) {
 					igt_skip_on(is_xe_device(data.drm_fd) &&
 						    (op == MMAP_CPU || op == MMAP_GTT));
 					for_each_connected_output(&data.display, output) {
@@ -897,8 +903,10 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 			for (op = MMAP_GTT; op <= PLANE_ONOFF; op++) {
 				igt_describe("Check if psr is detecting memory mapping,rendering "
 						"and plane operations performed on sprite planes");
-				igt_subtest_with_dynamic_f("%s%ssprite-%s", append_fbc_subtest[y],
-							   append_subtest_name[z], op_str(op)) {
+				igt_subtest_with_dynamic_f("%s%ssprite-%s",
+							   append_feature_subtest[y],
+							   append_subtest_name[z],
+							   op_str(op)) {
 					igt_skip_on(is_xe_device(data.drm_fd) &&
 						    (op == MMAP_CPU || op == MMAP_GTT));
 					for_each_connected_output(&data.display, output) {
@@ -919,8 +927,10 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 
 				igt_describe("Check if psr is detecting memory mapping, rendering "
 						"and plane operations performed on cursor planes");
-				igt_subtest_with_dynamic_f("%s%scursor-%s", append_fbc_subtest[y],
-					      append_subtest_name[z], op_str(op)) {
+				igt_subtest_with_dynamic_f("%s%scursor-%s",
+							   append_feature_subtest[y],
+							   append_subtest_name[z],
+							   op_str(op)) {
 					igt_skip_on(is_xe_device(data.drm_fd) &&
 						    (op == MMAP_CPU || op == MMAP_GTT ||
 						     op == BLT || op == RENDER));
@@ -943,7 +953,7 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 
 			igt_describe("Check if psr is detecting changes when rendering operation "
 				     "is performed with dpms enabled or disabled");
-			igt_subtest_with_dynamic_f("%s%sdpms", append_fbc_subtest[y],
+			igt_subtest_with_dynamic_f("%s%sdpms", append_feature_subtest[y],
 						   append_subtest_name[z]) {
 				for_each_connected_output(&data.display, output) {
 					if (!psr_sink_support(data.drm_fd, data.debugfs_fd,
@@ -965,7 +975,7 @@ int igt_main_args("o", NULL, help_str, opt_handler, &data)
 
 			igt_describe("Check if psr is detecting changes when plane operation is "
 				     "performed with suspend resume cycles");
-			igt_subtest_with_dynamic_f("%s%ssuspend", append_fbc_subtest[y],
+			igt_subtest_with_dynamic_f("%s%ssuspend", append_feature_subtest[y],
 						   append_subtest_name[z]) {
 				int output_count = 0;
 
-- 
2.43.0

