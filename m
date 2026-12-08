Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC60606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 10:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fOye4m+q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 669A910F8DF;
	Tue,  8 Dec 2026 10:01:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BB6810F8CC
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 10:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724013; x=1828260013;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=6GHAicaFNH1CT1RZEXbd/9742GDAYCQOXCtlr6ZtVe8=;
 b=fOye4m+qumdyub/zrcMmqy49eFYzSoxlu3oERi0tRcAWcACzIK7ECmAy
 w6rDvVRQ6A9ybgXECcGBJ7huIeihpsklsYyNvenMhG5hcmDEUkbL72+rO
 B2brK5sNlsunqvrki1Ck5n+oSRu8AblDR/LtNuL12wt7+cUeD6GjHzZfi
 1wQP+2BPKlE6wXQrZvvbhWuyDWt1+2HR4jS0h2EY3VmcM6+lIntl/Jq6K
 sE3toumhlCLT/I+51/9XF8fc7Z6Jnm3W46Z9Ebff24njMzwWbWwuoFBbZ
 ahq2gefOJbMFjoAaZFCcZHDfyAuCSwl5wN538fpsBP078WZC0n/MYZodu Q==;
X-CSE-ConnectionGUID: wSJK19BDQk+jnELNHAqVqg==
X-CSE-MsgGUID: qfxQDFDWSYiagsT3FsN0yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5706917"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5706917"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:00:13 -0800
X-CSE-ConnectionGUID: 1L/BzKhURL+2NVUOLHWzqw==
X-CSE-MsgGUID: fPS2bN2YTUCHfjVEJPjtOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16902634"
Received: from amiszcza-desk-dev.igk.intel.com (HELO localhost)
 ([10.91.214.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:00:12 -0800
From: Adam Miszczak <adam.miszczak@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: marcin.bernatowicz@linux.intel.com,
	tomasz.lis@intel.com
Subject: [PATCH i-g-t] tests/intel/xe_exec_threads: Extend fence timeout on VF
Date: Tue,  8 Dec 2026 10:19:14 +0100
Message-Id: <20261208091914.1805526-1-adam.miszczak@linux.intel.com>
X-Mailer: git-send-email 2.39.1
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an SR-IOV VF (in VM), GPU time is shared with the PF and other VFs,
so the 3s user fence timeout in test_compute_mode() can expire before
the fence signals. Raise it to 10s on VF.

Check for a VF once in the fixture, because intel_is_vf_device()
maps MMIO.

Suggested-by: Tomasz Lis <tomasz.lis@intel.com>
Signed-off-by: Adam Miszczak <adam.miszczak@linux.intel.com>
---
 tests/intel/xe_exec_threads.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/tests/intel/xe_exec_threads.c b/tests/intel/xe_exec_threads.c
index 5f3da6b2c..1ce92b29e 100644
--- a/tests/intel/xe_exec_threads.c
+++ b/tests/intel/xe_exec_threads.c
@@ -20,6 +20,7 @@
 #include <sys/wait.h>
 
 #include "igt.h"
+#include "lib/igt_sriov_device.h"
 #include "lib/igt_syncobj.h"
 #include "lib/igt_thread.h"
 #include "lib/intel_reg.h"
@@ -116,6 +117,9 @@ pthread_barrier_t barrier;
  */
 static _Atomic bool wq_stress_hang_detected;
 
+/* Cache in the fixture as intel_is_vf_device() maps MMIO. */
+static bool is_vf_device;
+
 /*
  * stress_fence_deadline - compute an absolute CLOCK_MONOTONIC deadline
  * 5 seconds from now, used as the syncobj_wait timeout under WQ_STRESS.
@@ -506,7 +510,14 @@ test_compute_mode(int fd, uint32_t vm, uint64_t addr, uint64_t userptr,
 	else
 		xe_vm_bind_userptr_async(fd, vm, 0, to_user_pointer(data), addr,
 					 bo_size, sync, 1);
-	fence_timeout = (igt_run_in_simulation() ? 30 : 3) * NSEC_PER_SEC;
+
+	if (igt_run_in_simulation())
+		fence_timeout = 30 * NSEC_PER_SEC;
+	else if (is_vf_device)
+		fence_timeout = 10 * NSEC_PER_SEC;
+	else
+		fence_timeout = 3 * NSEC_PER_SEC;
+
 	xe_wait_ufence(fd, &data[0].vm_sync, USER_FENCE_VALUE, 0, fence_timeout);
 	data[0].vm_sync = 0;
 
@@ -1838,8 +1849,10 @@ int igt_main()
 	};
 	int fd;
 
-	igt_fixture()
+	igt_fixture() {
 		fd = drm_open_driver(DRIVER_XE);
+		is_vf_device = intel_is_vf_device(fd);
+	}
 
 	for (const struct section *s = sections; s->name; s++) {
 		igt_subtest_f("threads-%s", s->name) {
-- 
2.39.1

