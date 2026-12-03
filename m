Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CB7606A330
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 05:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TMjmPbn5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFCFF10E0A4;
	Thu,  3 Dec 2026 05:38:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E24A10E06E
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 05:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796276234; x=1827812234;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Po2WMv3QiA2UkaVUolu80CWKaDLLVdxLJa/dBAHY0d4=;
 b=TMjmPbn5mxBblCXv3XpvJTFthUipn0CP2fSCUlqHN9MDlIjeRxKGd0lH
 5jkTsZBmx7MAhnKCvFvjW/ebpk6bifKCDBob1ektrk+k1+jPZm2ySBWaR
 8VBz+3NTquilBVYqaZBPs2bVjKjNWp99Doxz5cZcl68l5GWK0k8oR16sw
 CU/fQssDpbQkBF2QTW/vvO5qbtQbMCcz97lsXLj9gWCZOVjUmLBnXuwL9
 vu7bJkqiqtUprxfwu4u4raFWvcVybEoUEgYViiKb8DQrx7+sd8LR3ANDZ
 3SMwmkb+LufVP6m857bna26foQpFJk6yaJwRI1pIII8JjsAUVeppnwxKW Q==;
X-CSE-ConnectionGUID: 2FpWvNrWTQS3kdUdrs+6yA==
X-CSE-MsgGUID: n5sOTUaISs+U7KDvK3arpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5101633"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5101633"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 21:37:14 -0800
X-CSE-ConnectionGUID: j6I71j6tQiCedtnIyZTRng==
X-CSE-MsgGUID: THfctNQoT+uodqRnmP58kA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13809196"
Received: from dut2116bmgfrd.iind.intel.com ([10.223.34.13])
 by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 21:37:14 -0800
From: nishit.sharma@intel.com
To: igt-dev@lists.freedesktop.org,
	kamil.konieczny@linux.intel.com
Subject: [PATCH] tests/intel/xe_exec_multi_queue: Limit driver debug logs in
 CI runs
Date: Thu,  3 Dec 2026 05:37:12 +0000
Message-ID: <20261203053712.458944-1-nishit.sharma@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nishit Sharma <nishit.sharma@intel.com>

The subtests involved migration generates a DRM_UT_DRIVER debug
message for each migrated chunk, exceeding the CI runner's log-size
limit on large-VRAM devices.

Signed-off-by: Nishit Sharma <nishit.sharma@intel.com>
---
 tests/intel/xe_exec_multi_queue.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tests/intel/xe_exec_multi_queue.c b/tests/intel/xe_exec_multi_queue.c
index b9f72968b..a34a23e4d 100644
--- a/tests/intel/xe_exec_multi_queue.c
+++ b/tests/intel/xe_exec_multi_queue.c
@@ -14,6 +14,7 @@
 #include "igt.h"
 #include "xe_drm.h"
 #include "igt_core.h"
+#include "igt_sysfs.h"
 #include "lib/igt_syncobj.h"
 
 #include "xe/xe_ioctl.h"
@@ -1106,10 +1107,23 @@ int igt_main()
 		{ NULL },
 	};
 	int fd, gt, class;
+	int dir;
 
 	igt_fixture() {
 		fd = drm_open_driver(DRIVER_XE);
 		igt_require(xe_has_multi_queue_engine(fd));
+
+		dir = igt_sysfs_drm_module_params_open();
+		if (dir >= 0) {
+			int debug_mask = igt_drm_debug_mask_get(dir);
+			unsigned int bit_to_clear = DRM_UT_DRIVER;
+
+			close(dir);
+			if (debug_mask > 0 && (debug_mask & bit_to_clear)) {
+				igt_install_exit_handler(igt_drm_debug_mask_reset_exit_handler);
+				update_debug_mask_if_ci(debug_mask & ~bit_to_clear);
+			}
+		}
 	}
 
 	igt_subtest_f("sanity")
-- 
2.43.0

