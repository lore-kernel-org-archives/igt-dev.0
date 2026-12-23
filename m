Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A94606A68B
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 11:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YQB6qt80
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B8C410E2F6;
	Wed, 23 Dec 2026 11:38:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9533610F1A3
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 11:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798025812; x=1829561812;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=JUIDNnR8UDIwT9fQC8s6ycMvqz2t7ov8jB4dFCGi5c0=;
 b=YQB6qt806sATBnqGotMr8w7zz2VvmW7ghdn50oxuOawKY3AvS2RK4SGE
 h7d8ARGMjdK7yavsuTWWnxwFsX3pDcm/bYtO3v2wojAPjb3mqdSntRkpM
 2U9MhoxuhvQPpKBE6iPuk4g6IIN6sJUdt93DshGLDWvJnG/HL9tBv/nNG
 SEa9OtspJUnGC/lQUy4Ct90W8lns16uAhmLtEtgDEDdxEwZGR1RhTN8J5
 bk6R+9F7G2L7qQaW5EGW5p6bHv4q42Gpx8e3Ld76D7diwDly7PHKbnsbn
 TenqkT12mJooPyI6ckAMAVTjB+sYCZB+PzzGb8IGEa2Lylzm0052fi1/G g==;
X-CSE-ConnectionGUID: iSbXc4VITp+d1AbTXrTO8g==
X-CSE-MsgGUID: De9w/CRLQBKY2/QPM61Iog==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7045971"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7045971"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:36:52 -0800
X-CSE-ConnectionGUID: z3GX0QvJTPaRdengb96NIw==
X-CSE-MsgGUID: 9LJjjyt7T2eS83w3k533BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19158555"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa003.jf.intel.com with ESMTP; 23 Dec 2026 03:36:49 -0800
From: Raag Jadav <raag.jadav@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: riana.tauro@intel.com, ravi.kishore.koppuravuri@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 Raag Jadav <raag.jadav@intel.com>
Subject: [PATCH v3] tests/intel/xe_ras: Introduce error threshold
Date: Wed, 23 Dec 2026 17:06:38 +0530
Message-ID: <20261223113638.2720122-1-raag.jadav@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v3: Use HAVE_LIBNL config to build error threshold subtest (Ravi)
    Sanity check orig_threshold before restoring it (Ravi)
    Refine failure messages (Ravi)
---
 meson.build          |  12 +++--
 tests/intel/xe_ras.c | 119 ++++++++++++++++++++++++++++++++++++-------
 2 files changed, 110 insertions(+), 21 deletions(-)

diff --git a/meson.build b/meson.build
index 820a732ae..fb7db5642 100644
--- a/meson.build
+++ b/meson.build
@@ -184,6 +184,14 @@ gsl = dependency('gsl', required : build_chamelium)
 alsa = dependency('alsa', required : build_chamelium)
 libcurl = dependency('libcurl', required : build_chamelium)
 
+libnl = dependency('libnl-3.0', required : false)
+libnl_genl = dependency('libnl-genl-3.0', required : false)
+have_libnl = libnl.found() and libnl_genl.found()
+
+if have_libnl
+	config.set('HAVE_LIBNL', 1)
+endif
+
 if xmlrpc.found() and xmlrpc_util.found() and xmlrpc_client.found() and gsl.found() and alsa.found() and libcurl.found()
 	config.set('HAVE_CHAMELIUM', 1)
 	chamelium = declare_dependency(dependencies : [
@@ -408,10 +416,6 @@ endif
 build_testplan = get_option('testplan')
 build_sphinx = get_option('sphinx')
 
-libnl = dependency('libnl-3.0', required : false)
-libnl_genl = dependency('libnl-genl-3.0', required : false)
-have_libnl = libnl.found() and libnl_genl.found()
-
 subdir('scripts')
 
 subdir('lib')
diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index c98a10f00..fd1fa6a4d 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -8,8 +8,14 @@
 #include <unistd.h>
 
 #include "igt.h"
+#ifdef HAVE_LIBNL
+#include "igt_drm_ras_nl.h"
+#endif
 #include "igt_sysfs.h"
 
+#include "intel_chipset.h"
+#include "xe/xe_query.h"
+
 /**
  * TEST: Test Xe RAS (Reliability, Availability, Serviceability) functionality
  * Category: Core
@@ -28,6 +34,9 @@
  *			   operational.
  *		critical - The gpu is in a critical state and may not be
  *			   operational.
+ *
+ * SUBTEST: error-threshold
+ * Description: Test get/set error threshold of the netlink error counter.
  */
 
 IGT_TEST_DESCRIPTION("Tests for Xe RAS");
@@ -46,22 +55,32 @@ static const char * const gpu_health_states[] = {
 static struct {
 	int sys_fd;
 	int orig_health;
-} gpu_health_ctx = { .sys_fd = -1, .orig_health = -1 };
+#ifdef HAVE_LIBNL
+	int orig_threshold;
+	struct igt_drm_ras_nl_context nl;
+#endif
+} ras_ctx = {
+	.sys_fd = -1,
+	.orig_health = -1,
+#ifdef HAVE_LIBNL
+	.orig_threshold = -1,
+#endif
+};
 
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
@@ -83,19 +102,19 @@ static void setup_gpu_health(int xe)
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
@@ -107,7 +126,7 @@ static void test_gpu_health_state(const char *state)
 	int ret;
 
 	if (!valid_gpu_health(state)) {
-		ret = igt_sysfs_write(gpu_health_ctx.sys_fd, GPU_HEALTH_ATTR,
+		ret = igt_sysfs_write(ras_ctx.sys_fd, GPU_HEALTH_ATTR,
 				      state, strlen(state));
 		igt_assert_f(ret == -EINVAL,
 			     "Writing invalid value to %s returned %d, expected -EINVAL\n",
@@ -117,11 +136,11 @@ static void test_gpu_health_state(const char *state)
 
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
@@ -131,13 +150,72 @@ static void test_gpu_health_state(const char *state)
 	free(health);
 }
 
+#ifdef HAVE_LIBNL
+static void restore_error_threshold(int sig)
+{
+	struct igt_drm_ras_nl_context *nl = &ras_ctx.nl;
+	int orig_threshold = ras_ctx.orig_threshold;
+	int ret;
+
+	if (!nl->sock || orig_threshold < 0)
+		return;
+
+	nl->error_threshold = orig_threshold;
+
+	ret = igt_drm_ras_nl_set_error_threshold(nl);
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
+	igt_assert_f(nl->error_threshold == new_threshold,
+		     "Error threshold mismatch with set value\n");
+}
+#endif
+
 int igt_main()
 {
+	uint16_t dev_id;
 	int xe;
 	int state;
 
 	igt_fixture() {
 		xe = drm_open_driver(DRIVER_XE);
+		dev_id = xe_dev_id(xe);
+		igt_require_f(IS_CRESCENTISLAND(dev_id),
+			      "This test requires CRI GPU, but found device ID 0x%04x\n", dev_id);
 	}
 
 	igt_subtest_with_dynamic("gpu-health") {
@@ -153,6 +231,13 @@ int igt_main()
 		restore_gpu_health(0);
 	}
 
+	igt_subtest_with_dynamic("error-threshold") {
+#ifdef HAVE_LIBNL
+		igt_install_exit_handler(restore_error_threshold);
+		test_error_threshold();
+#endif
+	}
+
 	igt_fixture()
 		drm_close_driver(xe);
 }
-- 
2.43.0

