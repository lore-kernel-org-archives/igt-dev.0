Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D03606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 21:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aNeQOLmx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F00410E0B9;
	Wed,  9 Dec 2026 21:52:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AC0110E0B9
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 21:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796853063; x=1828389063;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=J+0Dr0Q6khgw2fRu03N7kAH31jaNB1yP7OVhSuAv3Ik=;
 b=aNeQOLmx80WH0LZL0dqKMGEIA9RFvYRiKX+N18+qwt+Jdl2q/oUGBYow
 rxOhE8Qldlqsza5EcUAqF1OWW01LKYAL7B8jnodXlqLn9PMAfbcODPWPF
 nFyJkN36eRNnF0cxkbWdklp2SWYzJ6JhUkDVpZQQEX0BkOnYhBrbe8laA
 OdjY9mewvd71elKyegOP/Wr14JCgqjiG2oX88V2SVpyVJtMYouTPnBbRQ
 20ocFWLOkqqI1WhItGFVXMVFXbqV6h/rLgpepXHj08gIsLLbcMMsQazd6
 WHr/+tJlYsbMuOPOyMChlYltqOjidxGaiIfBu/XZdL55Z/XookAUEd/g9 A==;
X-CSE-ConnectionGUID: sDMX5D/JQiGdSIlf6qInkA==
X-CSE-MsgGUID: fTe1ptXVQEaBOkP5/Ue/2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5845461"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5845461"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 13:51:03 -0800
X-CSE-ConnectionGUID: LpBxl7lXR3C7fZMt6tpXiw==
X-CSE-MsgGUID: +lDHsi66THCPIKUmt0ZnJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15927887"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa009.jf.intel.com with ESMTP; 09 Dec 2026 13:51:03 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>
Subject: [PATCH] tests/intel/xe_vm: Remove bind-array-enobufs subtest
Date: Wed,  9 Dec 2026 13:50:59 -0800
Message-ID: <20261209215059.2547033-1-zongyao.bai@intel.com>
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

The bind-array-enobufs subtest expects a large VM_BIND array to fail with
-ENOBUFS when it exceeds the GPU bind path's resource limits.

Kernel commit 48eb42245fea ("drm/xe: Enable CPU binds for jobs") removed
that GPU bind path. The ioctl now succeeds for the array used by the
subtest, so the assertion that it fails is no longer valid.

Remove the subtest, its test plan entry, and its CRI blocklist entry.
i915 test coverage is unchanged: xe_vm is a Xe-only test binary and the
removed subtest exercises DRM_IOCTL_XE_VM_BIND.

CI jobs using an older IGT build are unaffected. Test lists generated
from the updated build no longer include the subtest. Static test lists
that still name it should drop the entry: igt_runner reports a skip
when the removed subtest is requested on its own.

Link: https://patchwork.freedesktop.org/series/149888/
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9424

Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
---
 tests/intel-ci/xe.cri.core.blocklist.txt |  5 ---
 tests/intel/xe_vm.c                      | 47 ++++--------------------
 2 files changed, 7 insertions(+), 45 deletions(-)

diff --git a/tests/intel-ci/xe.cri.core.blocklist.txt b/tests/intel-ci/xe.cri.core.blocklist.txt
index 2dafc1cc8..86ab11347 100644
--- a/tests/intel-ci/xe.cri.core.blocklist.txt
+++ b/tests/intel-ci/xe.cri.core.blocklist.txt
@@ -82,8 +82,3 @@ igt@xe_evict@evict(?:-beng)?-large-multi-vm(?:-cm)?
 ##################################################################
 igt@xe_survivability@runtime-survivability
 ##################################################################
-#Obsolete: CPU-bind implementation replaced legacy GPU-bind
-# mechanism
-##################################################################
-igt@xe_vm@bind-array-enobufs
-##################################################################
diff --git a/tests/intel/xe_vm.c b/tests/intel/xe_vm.c
index 30a264a4c..7c868db30 100644
--- a/tests/intel/xe_vm.c
+++ b/tests/intel/xe_vm.c
@@ -1073,7 +1073,6 @@ static void xe_vm_bind_array_err(int fd, uint32_t vm, uint32_t exec_queue,
 }
 
 #define BIND_ARRAY_BIND_EXEC_QUEUE_FLAG	(0x1 << 0)
-#define BIND_ARRAY_ENOBUFS_FLAG		(0x1 << 1)
 
 /**
  * SUBTEST: bind-array-twice
@@ -1086,11 +1085,6 @@ static void xe_vm_bind_array_err(int fd, uint32_t vm, uint32_t exec_queue,
  * Description: Test bind array many times
  * Test category: functionality test
  *
- * SUBTEST: bind-array-enobufs
- * Functionality: bind exec_queues
- * Description: Test bind array that is deliberately oversized to intentionally trigger an -ENOBUFs error
- * Test category: functionality test
- *
  * SUBTEST: bind-array-exec_queue-twice
  * Functionality: bind exec_queues
  * Description: Test bind array exec_queue twice
@@ -1103,10 +1097,11 @@ static void xe_vm_bind_array_err(int fd, uint32_t vm, uint32_t exec_queue,
  */
 static void
 test_bind_array(int fd, struct drm_xe_engine_class_instance *eci, int n_execs,
-		uint64_t addr, size_t bo_size, unsigned int flags)
+		uint64_t addr, unsigned int flags)
 {
 	uint32_t vm;
 	uint64_t base_addr = addr;
+	size_t bo_size;
 	struct drm_xe_sync sync[2] = {
 		{ .type = DRM_XE_SYNC_TYPE_SYNCOBJ, .flags = DRM_XE_SYNC_FLAG_SIGNAL, },
 		{ .type = DRM_XE_SYNC_TYPE_SYNCOBJ, .flags = DRM_XE_SYNC_FLAG_SIGNAL, },
@@ -1129,8 +1124,7 @@ test_bind_array(int fd, struct drm_xe_engine_class_instance *eci, int n_execs,
 	igt_assert(bind_ops);
 
 	vm = xe_vm_create(fd, 0, 0);
-	bo_size = bo_size ?: sizeof(*data) * n_execs;
-	bo_size = xe_bb_size(fd, bo_size);
+	bo_size = xe_bb_size(fd, sizeof(*data) * n_execs);
 
 	bo = xe_bo_create(fd, vm, bo_size,
 			  vram_if_possible(fd, eci->gt_id),
@@ -1152,27 +1146,6 @@ test_bind_array(int fd, struct drm_xe_engine_class_instance *eci, int n_execs,
 	}
 
 	sync[0].handle = syncobj_create(fd, 0);
-	if (flags & BIND_ARRAY_ENOBUFS_FLAG) {
-		struct xe_cork *cork;
-		uint32_t vm_cork;
-
-		vm_cork = xe_vm_create(fd, 0, 0);
-		cork = xe_cork_create_opts(fd, eci, vm_cork, 1, 1);
-		xe_cork_sync_start(fd, cork);
-
-		sync[1].handle = cork->sync[1].handle;
-		sync[1].flags &= ~DRM_XE_SYNC_FLAG_SIGNAL;
-
-		xe_vm_bind_array_err(fd, vm, bind_exec_queue, bind_ops,
-				     n_execs, sync, 2, ENOBUFS);
-		/* destroy queue before sampling again */
-		xe_cork_sync_end(fd, cork);
-		xe_cork_destroy(fd, cork);
-		xe_vm_destroy(fd, vm_cork);
-
-		n_execs = n_execs / 4;
-	}
-
 	xe_vm_bind_array(fd, vm, bind_exec_queue, bind_ops, n_execs, sync, 1);
 
 	addr = base_addr;
@@ -3464,26 +3437,20 @@ int igt_main()
 
 	igt_subtest("bind-array-twice")
 		xe_for_each_engine(fd, hwe)
-			test_bind_array(fd, hwe, 2, 0x1a0000, 0, 0);
+			test_bind_array(fd, hwe, 2, 0x1a0000, 0);
 
 	igt_subtest("bind-array-many")
 		xe_for_each_engine(fd, hwe)
-			test_bind_array(fd, hwe, 16, 0x1a0000, 0, 0);
-
-	igt_subtest("bind-array-enobufs")
-		xe_for_each_engine(fd, hwe)
-			test_bind_array(fd, hwe, xe_has_vram(fd) ? 1024 : 512,
-					0x1a0000, SZ_2M,
-					BIND_ARRAY_ENOBUFS_FLAG);
+			test_bind_array(fd, hwe, 16, 0x1a0000, 0);
 
 	igt_subtest("bind-array-exec_queue-twice")
 		xe_for_each_engine(fd, hwe)
-			test_bind_array(fd, hwe, 2, 0x1a0000, 0,
+			test_bind_array(fd, hwe, 2, 0x1a0000,
 					BIND_ARRAY_BIND_EXEC_QUEUE_FLAG);
 
 	igt_subtest("bind-array-exec_queue-many")
 		xe_for_each_engine(fd, hwe)
-			test_bind_array(fd, hwe, 16, 0x1a0000, 0,
+			test_bind_array(fd, hwe, 16, 0x1a0000,
 					BIND_ARRAY_BIND_EXEC_QUEUE_FLAG);
 
 	igt_subtest("bind-array-conflict")
-- 
2.43.0

