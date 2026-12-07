Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8CB606A31D
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m6lezEzj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06D1810E24A;
	Mon,  7 Dec 2026 07:56:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF6E110F01F
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 07:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796630150; x=1828166150;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=CjOIxVkFjIF4vU0eN+H4xkmhZvTgW6Mffk3Jgg6p4Xo=;
 b=m6lezEzjBu2eGP1pjHti/NVoZimRCzpkkdJ7rBtg8sI3bpKujVsB5gYJ
 QJ+XW93mWjYSlHEQ9+6Jc/UB6ta11FA3gzWpAKx18SdASzJK3NDQ06KDT
 VY3ViExaED8vTFAncxDsrQZg6crL3IvG0RC6q7JXib6BqGFDMu198xvhX
 W6XnLMqEhgmYbv7J4AciU1oznAboOgK1+j87e+44xAm23WjEW3gnKWwh8
 LTk0WYuZ3Yfh9Lhy/eEyjtdfr9RXAlIMaJMfpj1FpbO3gijEC0ei1r8cg
 7I+ytmj9gt4Lrp/ClYRqFkeTTnfmx7YJA5OvMDhFoOj+8bJbRqemLiKyq Q==;
X-CSE-ConnectionGUID: 00vIJB6YT8avBRp1k3UJTQ==
X-CSE-MsgGUID: ljMKQ4BrSruej1HEYFiBUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="282289"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="282289"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 23:55:50 -0800
X-CSE-ConnectionGUID: qzXMCKRkSA6bAHhdUey2Pg==
X-CSE-MsgGUID: HNvy4EIdSnGF7xdLHWbZCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14498072"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa003.jf.intel.com with ESMTP; 06 Dec 2026 23:55:48 -0800
From: Raag Jadav <raag.jadav@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: riana.tauro@intel.com, ravi.kishore.koppuravuri@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 Raag Jadav <raag.jadav@intel.com>
Subject: [PATCH v2] tests/intel/xe_ras: Introduce error threshold
Date: Mon,  7 Dec 2026 13:25:24 +0530
Message-ID: <20261207075524.2423739-1-raag.jadav@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test get/set error threshold of the netlink error counter.

Signed-off-by: Raag Jadav <raag.jadav@intel.com>
---
v2: Reuse igt_drm_ras_nl library (Ravi)
    Replace dynamic error counter parsing with static (Ravi)
---
 tests/intel/xe_ras.c | 102 +++++++++++++++++++++++++++++++++++--------
 tests/meson.build    |   6 ++-
 2 files changed, 89 insertions(+), 19 deletions(-)

diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index c98a10f00..9aecb5fa3 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -8,8 +8,12 @@
 #include <unistd.h>
 
 #include "igt.h"
+#include "igt_drm_ras_nl.h"
 #include "igt_sysfs.h"
 
+#include "intel_chipset.h"
+#include "xe/xe_query.h"
+
 /**
  * TEST: Test Xe RAS (Reliability, Availability, Serviceability) functionality
  * Category: Core
@@ -28,6 +32,9 @@
  *			   operational.
  *		critical - The gpu is in a critical state and may not be
  *			   operational.
+ *
+ * SUBTEST: error-threshold
+ * Description: Test get/set error threshold of the netlink error counter.
  */
 
 IGT_TEST_DESCRIPTION("Tests for Xe RAS");
@@ -46,22 +53,24 @@ static const char * const gpu_health_states[] = {
 static struct {
 	int sys_fd;
 	int orig_health;
-} gpu_health_ctx = { .sys_fd = -1, .orig_health = -1 };
+	uint32_t orig_threshold;
+	struct igt_drm_ras_nl_context nl;
+} ras_ctx = { .sys_fd = -1, .orig_health = -1 };
 
 static void restore_gpu_health(int sig)
 {
-	if (gpu_health_ctx.sys_fd < 0)
+	if (ras_ctx.sys_fd < 0)
 		return;
 
-	if (gpu_health_ctx.orig_health >= 0) {
-		igt_sysfs_set(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR,
-			      gpu_health_states[gpu_health_ctx.orig_health]);
+	if (ras_ctx.orig_health >= 0) {
+		igt_sysfs_set(ras_ctx.sys_fd, GPU_HEALTH_ATTR,
+			      gpu_health_states[ras_ctx.orig_health]);
 		igt_info("Restored initial gpu_health to '%s'\n",
-			 gpu_health_states[gpu_health_ctx.orig_health]);
-		gpu_health_ctx.orig_health = -1;
+			 gpu_health_states[ras_ctx.orig_health]);
+		ras_ctx.orig_health = -1;
 	}
-	close(gpu_health_ctx.sys_fd);
-	gpu_health_ctx.sys_fd = -1;
+	close(ras_ctx.sys_fd);
+	ras_ctx.sys_fd = -1;
 }
 
 static bool valid_gpu_health(const char *s)
@@ -83,19 +92,19 @@ static void setup_gpu_health(int xe)
 	char *health;
 	int i;
 
-	gpu_health_ctx.sys_fd = igt_sysfs_open(xe);
-	igt_assert(gpu_health_ctx.sys_fd >= 0);
+	ras_ctx.sys_fd = igt_sysfs_open(xe);
+	igt_assert(ras_ctx.sys_fd >= 0);
 
-	igt_skip_on_f(!igt_sysfs_has_attr(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR),
+	igt_skip_on_f(!igt_sysfs_has_attr(ras_ctx.sys_fd, GPU_HEALTH_ATTR),
 		      "gpu_health sysfs attribute not exposed by driver\n");
 
-	health = igt_sysfs_get(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR);
+	health = igt_sysfs_get(ras_ctx.sys_fd, GPU_HEALTH_ATTR);
 	igt_assert_f(valid_gpu_health(health),
 		     "Unexpected initial gpu_health value: '%s'\n", health);
 
 	for (i = 0; i < GPU_HEALTH_VALID_STATE_COUNT; i++)
 		if (!strcmp(health, gpu_health_states[i]))
-			gpu_health_ctx.orig_health = i;
+			ras_ctx.orig_health = i;
 
 	igt_info("Initial gpu_health: %s\n", health);
 	free(health);
@@ -107,7 +116,7 @@ static void test_gpu_health_state(const char *state)
 	int ret;
 
 	if (!valid_gpu_health(state)) {
-		ret = igt_sysfs_write(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR,
+		ret = igt_sysfs_write(ras_ctx.sys_fd, GPU_HEALTH_ATTR,
 				      state, strlen(state));
 		igt_assert_f(ret == -EINVAL,
 			     "Writing invalid value to %s returned %d, expected -EINVAL\n",
@@ -117,11 +126,11 @@ static void test_gpu_health_state(const char *state)
 
 	igt_info("Setting gpu_health to '%s'\n", state);
 
-	igt_assert_f(igt_sysfs_set(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR, state),
+	igt_assert_f(igt_sysfs_set(ras_ctx.sys_fd, GPU_HEALTH_ATTR, state),
 		     "Failed to write '%s' to %s\n",
 		     state, GPU_HEALTH_ATTR);
 
-	health = igt_sysfs_get(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR);
+	health = igt_sysfs_get(ras_ctx.sys_fd, GPU_HEALTH_ATTR);
 	igt_assert(health);
 	igt_assert_f(!strcmp(health, state),
 		     "gpu_health readback mismatch: wrote '%s', read '%s'\n",
@@ -131,13 +140,67 @@ static void test_gpu_health_state(const char *state)
 	free(health);
 }
 
+static void restore_error_threshold(int sig)
+{
+	struct igt_drm_ras_nl_context *nl = &ras_ctx.nl;
+	int ret;
+
+	if (!nl->sock)
+		return;
+
+	nl->error_threshold = ras_ctx.orig_threshold;
+
+	ret = igt_drm_ras_nl_get_error_threshold(nl);
+	if (ret)
+		igt_warn("Failed to set original threshold (ret=%d)\n", ret);
+
+	igt_drm_ras_nl_cleanup(nl);
+}
+
+static void test_error_threshold(void)
+{
+	struct igt_drm_ras_nl_context *nl = &ras_ctx.nl;
+	uint32_t new_threshold;
+	int ret;
+
+	ret = igt_drm_ras_nl_init(nl);
+	igt_assert_f(!ret, "Failed to initialize netlink socket (ret=%d)\n", ret);
+
+	/*
+	 * TODO: Fetching node_id and error_id dynamically is pending to implement.
+	 * For now, using node_id=0 (correctable_errors) and error_id=1 (core_compute)
+	 */
+#define NODE_ID_CORRECTABLE_ERROR 0
+
+	nl->node_id = NODE_ID_CORRECTABLE_ERROR;
+	nl->error_id = DRM_XE_RAS_ERR_COMP_CORE_COMPUTE;
+
+	ret = igt_drm_ras_nl_get_error_threshold(nl);
+	igt_assert_f(!ret, "Failed to get original threshold (ret=%d)\n", ret);
+
+	ras_ctx.orig_threshold = nl->error_threshold;
+	new_threshold = (ras_ctx.orig_threshold % 16) + 1;
+	nl->error_threshold = new_threshold;
+
+	ret = igt_drm_ras_nl_set_error_threshold(nl);
+	igt_assert_f(!ret, "Failed to set new threshold (ret=%d)\n", ret);
+
+	ret = igt_drm_ras_nl_get_error_threshold(nl);
+	igt_assert_f(!ret, "Failed to get new threshold (ret=%d)\n", ret);
+
+	igt_assert(nl->error_threshold == new_threshold);
+}
+
 int igt_main()
 {
+	uint16_t dev_id;
 	int xe;
 	int state;
 
 	igt_fixture() {
 		xe = drm_open_driver(DRIVER_XE);
+		dev_id = xe_dev_id(xe);
+		igt_require(IS_CRESCENTISLAND(dev_id));
 	}
 
 	igt_subtest_with_dynamic("gpu-health") {
@@ -153,6 +216,11 @@ int igt_main()
 		restore_gpu_health(0);
 	}
 
+	igt_subtest_with_dynamic("error-threshold") {
+		igt_install_exit_handler(restore_error_threshold);
+		test_error_threshold();
+	}
+
 	igt_fixture()
 		drm_close_driver(xe);
 }
diff --git a/tests/meson.build b/tests/meson.build
index f543e955e..592ac65ed 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -338,7 +338,6 @@ intel_xe_progs = [
 	'xe_prime_self_import',
 	'xe_pxp',
 	'xe_query',
-	'xe_ras',
 	'xe_render_copy',
 	'xe_vm',
 	'xe_userptr_pressure',
@@ -363,7 +362,10 @@ intel_xe_progs = [
 ]
 
 if have_libnl
-        intel_xe_progs += 'xe_err_injection'
+	intel_xe_progs += [
+		'xe_err_injection',
+		'xe_ras',
+	]
 endif
 
 chamelium_progs = [
-- 
2.43.0

