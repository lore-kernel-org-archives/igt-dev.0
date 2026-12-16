Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCFC606A321
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 15:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XmUdQuGb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92AA8112A66;
	Wed, 16 Dec 2026 15:53:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DBA7112A4D
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 15:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797436323; x=1828972323;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=PLGXPbQj/kT+0lGioA1EZibcGTJQSePcYiWcIFrrcmY=;
 b=XmUdQuGbGHM2vbROPv9apHYftCJ7HcAZqfrr/kMNBSMbYCAGxIcns+1X
 pBy3J+w+ACb85oS1E3Fw8ZL2hZjd9UyL+3meJDO2GwhkdeGURA9oT0BRz
 ZRT7V30tOfGpCANoAdhnGLDF+dy33BoO3ac/QPHEpwkdLy0v+uQ80iCdH
 qezcX5Xp4mywc0iZZDW5gznnkOn5ycP0WLhp7UG3GdWdtv3PuhSD30Y8z
 R5a2ynwMlGAI7wQxreHioKaNL0wpcBVB1nS/36gzdRHYJYy2U6t/M4Yev
 CpIrjtd0zrFsG+AnaXPzd0UhDxNhCt5cUhrYAjAUllqmF06/lZppeYUX5 g==;
X-CSE-ConnectionGUID: 7Uft6CfFTbSQzT9BZBdh1g==
X-CSE-MsgGUID: w6rSuS3tRRSXshpkqgpr5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6532451"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6532451"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:52:03 -0800
X-CSE-ConnectionGUID: 9Tzh4HZ5Sc6RehlZA1wtqA==
X-CSE-MsgGUID: t0pKPtaHRw+IMsXar9/baw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17490198"
Received: from abityuts-desk1.ger.corp.intel.com (HELO mwauld-desk.intel.com)
 ([10.245.245.29])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:52:02 -0800
From: Matthew Auld <matthew.auld@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>, Jan Maslak <jan.maslak@intel.com>
Subject: [PATCH i-g-t v2] tests/intel/xe_create: add
 create-big-bo-interruptible subtest
Date: Wed, 16 Dec 2026 15:51:53 +0000
Message-ID: <20261216155152.511393-2-matthew.auld@intel.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a create-big-bo-interruptible subtest that wraps large BO
creation and CPU mmap verification in igt_fork_signal_helper() /
igt_stop_signal_helper() (500 Hz continuous signal interruption) and
also supports non-VRAM (iGPU) platforms using a 512 MiB system memory BO
(roughly matching bug report).

When a large BO creation overflows the migration batchbuffer
suballocation pool (gt->usm.bb_pool), an interruptible suballocator wait
aborts xe_migrate_clear() with -ERESTARTSYS, synchronously drains all
in-flight migration jobs at err_sync:, and restarts
DRM_IOCTL_XE_GEM_CREATE from scratch, livelocking under periodic signals
such as Xorg's SIGALRM smart-scheduler.

Current working theory for user reported bug. Running this locally, it
does indeed run forever on BMG. Patching the intr wait on kernel side,
fixes it.

KMD fix: https://patchwork.freedesktop.org/series/177249/

v2 (Jan):
  - Use xe_bo_create_caching() with DRM_XE_GEM_CPU_CACHING_WC so
    system-memory BOs also exercise CCS clearing via xe_migrate_clear()
    on iGPU (e.g. LNL).
  - Move igt_fork_signal_helper() / igt_stop_signal_helper() into
    setup/teardown fixtures around an igt_subtest_group() so a failed
    dynamic subtest does not leave the signal helper running.

Assisted-by: LLM
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9644
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Jan Maslak <jan.maslak@intel.com>
---
 tests/intel/xe_create.c | 55 ++++++++++++++++++++++++++++++++---------
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/tests/intel/xe_create.c b/tests/intel/xe_create.c
index fd1993b21..5ba3fb6d0 100644
--- a/tests/intel/xe_create.c
+++ b/tests/intel/xe_create.c
@@ -411,8 +411,14 @@ static void create_massive_size(int fd)
  * Test category: functionality test
  * Description: Verifies the creation of substantial BO within VRAM,
  *		constituting all available CPU-visible VRAM.
+ *
+ * SUBTEST: create-big-bo-interruptible
+ * Functionality: bo
+ * Test category: functionality test
+ * Description: Verifies the creation of substantial BO while continuously
+ *		interrupted by signals.
  */
-static void create_big_vram(int fd, int gt)
+static void create_big(int fd, int gt)
 {
 	uint64_t bo_size, size, visible_avail_size, alignment;
 	uint32_t bo_handle;
@@ -422,17 +428,23 @@ static void create_big_vram(int fd, int gt)
 	alignment = xe_get_default_alignment(fd);
 	vm = xe_vm_create(fd, 0, 0);
 
-	visible_avail_size = xe_visible_available_vram_size(fd, gt);
-	igt_require(visible_avail_size);
-
-	bo_size = params.quantity ? params.quantity * 1024ULL * 1024ULL
-		  : ALIGN_DOWN(visible_avail_size * params.percent / 100, alignment);
+	if (xe_has_vram(fd)) {
+		visible_avail_size = xe_visible_available_vram_size(fd, gt);
+		igt_require(visible_avail_size);
+		bo_size = params.quantity ? params.quantity * 1024ULL * 1024ULL
+			  : ALIGN_DOWN(visible_avail_size * params.percent / 100, alignment);
+		igt_info("gt%u bo_size=%"PRIu64" visible_available_vram_size=%"PRIu64"\n",
+			 gt, bo_size, visible_avail_size);
+	} else {
+		bo_size = params.quantity ? params.quantity * 1024ULL * 1024ULL
+			  : SZ_512M;
+		igt_info("system bo_size=%"PRIu64"\n", bo_size);
+	}
 	igt_require(bo_size);
-	igt_info("gt%u bo_size=%"PRIu64" visible_available_vram_size=%"PRIu64"\n",
-		gt, bo_size, visible_avail_size);
 
-	bo_handle = xe_bo_create(fd, vm, bo_size, vram_if_possible(fd, gt),
-				 DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM);
+	bo_handle = xe_bo_create_caching(fd, vm, bo_size, vram_if_possible(fd, gt),
+					 DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM,
+					 DRM_XE_GEM_CPU_CACHING_WC);
 	bo_ptr = xe_bo_map(fd, bo_handle, bo_size);
 
 	size = bo_size - 1;
@@ -588,7 +600,28 @@ int igt_main_args("Q:p:", NULL, help_str, opt_handler, NULL)
 
 		xe_for_each_gt(xe, gt)
 			igt_dynamic_f("gt%u", gt)
-				create_big_vram(xe, gt);
+				create_big(xe, gt);
+	}
+
+	igt_subtest_group() {
+		igt_fixture()
+			igt_fork_signal_helper();
+
+		igt_subtest_with_dynamic("create-big-bo-interruptible") {
+			int gt;
+
+			if (xe_has_vram(xe)) {
+				xe_for_each_gt(xe, gt)
+					igt_dynamic_f("gt%u", gt)
+						create_big(xe, gt);
+			} else {
+				igt_dynamic("system")
+					create_big(xe, 0);
+			}
+		}
+
+		igt_fixture()
+			igt_stop_signal_helper();
 	}
 
 	igt_subtest("create-contexts") {
-- 
2.56.1

