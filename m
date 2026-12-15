Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A993606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FYXMmn1D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 203B210E6D8;
	Tue, 15 Dec 2026 08:53:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3386510E6D8
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 08:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797324739; x=1828860739;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=QGd2yp1jK2qaZixO3rWskU05gWa2CJIVyNn5sBFBPPs=;
 b=FYXMmn1Die32q6egUH29qSBZrrP98XTwLacR59XyV+l7ebQWowm1ph7B
 yhly+q4HitsjmbFmnldQMf+cOSeG6gEQAh6QhI3pt5A5C7QQmRfccZJee
 oG2WKjy0foMuf1Ikc0kpsofh1dNFk58nS5TGCLjhFArK7NH8qk+Nj3Xk8
 r6IYnzOrn12KJbe+SGGutgYchkSADOcsvHnMpwM9vF5I5ACKglr289tef
 WL03XUS6nF+B05+yPFflX8AKJkZh9890JTdAX78ZiIL2VRHxncvCy2Que
 d+09FspL/wYVxJok8i/vHwVAEhXAdmReGlAFIKlAOMgEt1bYIjG1cf5V8 w==;
X-CSE-ConnectionGUID: ncjSRX44Sm+BP6H9Y22D3A==
X-CSE-MsgGUID: mv3R1xvgT7al/VA84PgZiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6403818"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6403818"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:52:19 -0800
X-CSE-ConnectionGUID: /T/NeiCkS7S8w6eySFir6g==
X-CSE-MsgGUID: VvFtvEJiSAqMqrn9MyYTVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="8435688"
Received: from nitin-super-server.iind.intel.com ([10.190.238.72])
 by orviesa010.jf.intel.com with ESMTP; 15 Dec 2026 00:52:17 -0800
From: Nitin Gote <nitin.r.gote@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Nitin Gote <nitin.r.gote@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Nishit Sharma <nishit.sharma@intel.com>
Subject: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: Split evict VRAM
 per tile, not per GT
Date: Tue, 15 Dec 2026 15:03:34 +0530
Message-ID: <20261215093333.2246868-2-nitin.r.gote@intel.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

processes_evict() sizes each child's allocation as
xe_visible_vram_size(gt) / n_engines_on_gt. On platforms with a
standalone media GT, gt0 and gt1 sit on the same tile and report the
same VRAM, so the test allocates 2 * 9/8 * VRAM instead of the intended
9/8 * VRAM. On CRI (160 GiB VRAM) this needs ~360 GiB of backing and
triggers a global OOM, resulting in an incomplete/failed run.

Count engines per tile so the total over all children is 9/8 of each
tile's VRAM, as originally intended (gt == tile on PVC).

Fixes: 9eda33fedff7 ("tests/xe: Add system_allocator test")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Nishit Sharma <nishit.sharma@intel.com>
Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
---
 tests/intel/xe_exec_system_allocator.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
index 55e06aa2a..4d9452f11 100644
--- a/tests/intel/xe_exec_system_allocator.c
+++ b/tests/intel/xe_exec_system_allocator.c
@@ -707,7 +707,7 @@ processes_evict(int fd, uint64_t alloc_size, uint64_t stride,
 {
 	struct drm_xe_engine_class_instance *hwe;
 	struct process_data *pdata;
-	int n_engine_gt[2] = { 0, 0 }, n_engine = 0;
+	int n_engine_tile[2] = { 0, 0 }, n_engine = 0;
 	int map_fd;
 
 	map_fd = open(sync_file, O_RDWR | O_CREAT, 0x666);
@@ -715,19 +715,24 @@ processes_evict(int fd, uint64_t alloc_size, uint64_t stride,
 	pdata = mmap(NULL, sizeof(*pdata), PROT_READ |
 		     PROT_WRITE, MAP_SHARED, map_fd, 0);
 
+	/* A media GT shares its tile's VRAM, so split VRAM per tile, not per GT */
 	xe_for_each_engine(fd, hwe) {
-		igt_assert(hwe->gt_id < 2);
-		n_engine_gt[hwe->gt_id]++;
+		uint16_t tile = xe_gt_get_tile_id(fd, hwe->gt_id);
+
+		igt_assert(tile < ARRAY_SIZE(n_engine_tile));
+		n_engine_tile[tile]++;
 		n_engine++;
 	}
 
 	init_pdata(pdata, n_engine);
 
 	xe_for_each_engine(fd, hwe) {
+		uint16_t tile = xe_gt_get_tile_id(fd, hwe->gt_id);
+
 		igt_fork(child, 1)
 			process_evict(hwe,
 				      xe_visible_vram_size(fd, hwe->gt_id) /
-				      n_engine_gt[hwe->gt_id], alloc_size,
+				      n_engine_tile[tile], alloc_size,
 				      stride, flags);
 	}
 
-- 
2.50.1

