Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D76D606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XvrfcWdO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26495113472;
	Thu, 17 Dec 2026 22:49:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 211F9113467
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 22:44:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797547448; x=1829083448;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Bbe9GFRK0BSRCShQWDunwyVLVabBs1aknujb7zlcFCA=;
 b=XvrfcWdOpIJ4xw5AN4lc3ZQJnITeVDt0rSA+v2AKkJGmV/HkjNE7Lkm4
 mGkr1QsYyXCgAy1ItIlFXJ+cBR48fQ8q93fzBH9hus/pOuIjqmZz2hfPR
 RxjLk7ygQN59DqISa40u7I4dYDCxK5/zJmd2/9n6CVsNZtpFFzAfbVAMA
 i1Gp636iHsPcG/ai7v1qyxzRGOawSwAFygB04KHc9TsmQI3HgC90Wa37D
 jodQiCT9LHIEObywWZvlIiFvgkfKOKP0Vvvh3FHMIRx+U6+i2FF6o2ByH
 Sl9fSTtwiul1uX2kLxAKALtzrQ/6/bRwuPuVJ4p9EtYY9+4jy4WlmgFQP Q==;
X-CSE-ConnectionGUID: xfNMkEZCQjS3wxZC9chLMw==
X-CSE-MsgGUID: 8e13wbhrR+qg6xnpFWaE1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6734138"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6734138"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:44:03 -0800
X-CSE-ConnectionGUID: mGMff/clT+eofbth0vu8cQ==
X-CSE-MsgGUID: NTOiiZ8RR4Gk9rHR9VOM8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17559731"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 14:44:02 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>,
	Nitin Gote <nitin.r.gote@intel.com>
Subject: [PATCH i-g-t v2 2/4] tests/intel/xe_exec_system_allocator: size
 processes-evict by VRAM region
Date: Thu, 17 Dec 2026 14:43:57 -0800
Message-ID: <20261217224359.95402-3-zongyao.bai@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217224359.95402-1-zongyao.bai@intel.com>
References: <20261217224359.95402-1-zongyao.bai@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

processes_evict() splits the VRAM between its children per GT. When
several GTs share a VRAM region it is counted more than once, and the
children can allocate far more than intended until the OOM killer stops
the test.

Plan the allocations per VRAM region and spread them over its engines.
Skip before forking if the expected spill to system memory does not fit
in MemAvailable.

Fixes: 9eda33fedff7 ("tests/xe: Add system_allocator test")
Co-developed-by: Nitin Gote <nitin.r.gote@intel.com>
Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
---
 tests/intel/xe_exec_system_allocator.c | 111 ++++++++++++++++++++-----
 1 file changed, 92 insertions(+), 19 deletions(-)

diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
index a4a3ac1f0..c731f372a 100644
--- a/tests/intel/xe_exec_system_allocator.c
+++ b/tests/intel/xe_exec_system_allocator.c
@@ -586,13 +586,11 @@ static void __aligned_partial_free(struct aligned_alloc_type  *aligned_alloc_typ
  */
 
 static void
-many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
-	    uint64_t total_alloc, uint64_t alloc_size, uint64_t stride,
-	    pthread_barrier_t *barrier, unsigned int flags)
+__many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
+	      int num_allocs, uint64_t alloc_size, uint64_t stride,
+	      pthread_barrier_t *barrier, unsigned int flags)
 {
 	uint32_t vm, exec_queue;
-	int num_allocs = flags & BENCHMARK ? 1 :
-		(9 * (total_alloc / alloc_size)) / 8;
 	struct aligned_alloc_type *allocs;
 	uint32_t *bos = NULL;
 	struct timespec tv = {};
@@ -679,8 +677,19 @@ many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
 	xe_vm_destroy(fd, vm);
 }
 
+static void
+many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
+	    uint64_t total_alloc, uint64_t alloc_size, uint64_t stride,
+	    pthread_barrier_t *barrier, unsigned int flags)
+{
+	int num_allocs = flags & BENCHMARK ? 1 :
+		(9 * (total_alloc / alloc_size)) / 8;
+
+	__many_allocs(fd, eci, num_allocs, alloc_size, stride, barrier, flags);
+}
+
 static void process_evict(struct drm_xe_engine_class_instance *hwe,
-			  uint64_t total_alloc, uint64_t alloc_size,
+			  int num_allocs, uint64_t alloc_size,
 			  uint64_t stride, unsigned int flags)
 {
 	struct process_data *pdata;
@@ -693,8 +702,8 @@ static void process_evict(struct drm_xe_engine_class_instance *hwe,
 	wait_pdata(pdata);
 
 	fd = drm_open_driver(DRIVER_XE);
-	many_allocs(fd, hwe, total_alloc, alloc_size, stride, &pdata->barrier,
-		    flags);
+	__many_allocs(fd, hwe, num_allocs, alloc_size, stride, &pdata->barrier,
+		      flags);
 	drm_close_driver(fd);
 
 	close(map_fd);
@@ -719,34 +728,98 @@ static void igt_require_mem_kb(uint64_t needed_kb)
 		      needed_kb, avail_kb);
 }
 
+/*
+ * Several GTs can share one VRAM region (e.g. the two GTs of a tile), so the
+ * VRAM has to be divided between all engines using the same region, not only
+ * between the engines of a single GT.
+ *
+ * The allocations are planned per region: 9/8 of the VRAM, rounded up so that
+ * the total always exceeds the VRAM, handed out in whole allocations to the
+ * engines of the region.  Dividing per engine first would round down once per
+ * engine and could leave the total below the size of the VRAM.
+ */
+struct evict_plan {
+	int n_allocs;		/* allocations of this engine */
+	int region_allocs;	/* allocations of all engines of the region */
+	bool first;		/* first engine of the region */
+};
+
+static struct evict_plan
+get_evict_plan(int fd, struct drm_xe_engine_class_instance *eci,
+	       uint64_t alloc_size)
+{
+	struct drm_xe_engine_class_instance *hwe;
+	uint64_t mem_region = vram_memory(fd, eci->gt_id);
+	uint64_t chunks = DIV_ROUND_UP(xe_visible_vram_size(fd, eci->gt_id),
+				       alloc_size);
+	struct evict_plan plan;
+	int n_engine = 0, idx = 0;
+
+	xe_for_each_engine(fd, hwe) {
+		if (vram_memory(fd, hwe->gt_id) != mem_region)
+			continue;
+		if (hwe == eci)
+			idx = n_engine;
+		n_engine++;
+	}
+
+	plan.region_allocs = DIV_ROUND_UP(9 * chunks, 8);
+	plan.n_allocs = plan.region_allocs / n_engine +
+		(idx < plan.region_allocs % n_engine);
+	plan.first = !idx;
+
+	return plan;
+}
+
 static void
 processes_evict(int fd, uint64_t alloc_size, uint64_t stride,
 		unsigned int flags)
 {
 	struct drm_xe_engine_class_instance *hwe;
 	struct process_data *pdata;
-	int n_engine_gt[2] = { 0, 0 }, n_engine = 0;
+	uint64_t overflow = 0;
+	int n_engine = 0;
 	int map_fd;
 
+	/*
+	 * Each region allocates more than its available VRAM, the rest has to
+	 * be evicted to system memory.  Skip before forking if that does not
+	 * fit, as igt_skip() cannot be used from the forked children and the
+	 * OOM killer would otherwise hit the whole system.  Ask for 50% on top
+	 * of the overflow for page tables, struct pages of the device private
+	 * memory and the processes.
+	 */
+	xe_for_each_engine(fd, hwe) {
+		struct evict_plan plan;
+		uint64_t planned, avail;
+
+		plan = get_evict_plan(fd, hwe, alloc_size);
+		n_engine++;
+		if (!plan.first)
+			continue;
+
+		planned = (uint64_t)plan.region_allocs * alloc_size;
+		avail = xe_visible_available_vram_size(fd, hwe->gt_id);
+		igt_debug("GT%d region: %d allocations of %" PRIu64
+			  " bytes, %" PRIu64 " bytes of VRAM available\n",
+			  hwe->gt_id, plan.region_allocs, alloc_size, avail);
+		if (planned > avail)
+			overflow += planned - avail;
+	}
+	igt_require_mem_kb((overflow + overflow / 2) >> 10);
+
 	map_fd = open(sync_file, O_RDWR | O_CREAT, 0x666);
 	posix_fallocate(map_fd, 0, sizeof(*pdata));
 	pdata = mmap(NULL, sizeof(*pdata), PROT_READ |
 		     PROT_WRITE, MAP_SHARED, map_fd, 0);
 
-	xe_for_each_engine(fd, hwe) {
-		igt_assert(hwe->gt_id < 2);
-		n_engine_gt[hwe->gt_id]++;
-		n_engine++;
-	}
-
 	init_pdata(pdata, n_engine);
 
 	xe_for_each_engine(fd, hwe) {
+		int n_allocs = get_evict_plan(fd, hwe, alloc_size).n_allocs;
+
 		igt_fork(child, 1)
-			process_evict(hwe,
-				      xe_visible_vram_size(fd, hwe->gt_id) /
-				      n_engine_gt[hwe->gt_id], alloc_size,
-				      stride, flags);
+			process_evict(hwe, n_allocs, alloc_size, stride, flags);
 	}
 
 	signal_pdata(pdata);
-- 
2.43.0

