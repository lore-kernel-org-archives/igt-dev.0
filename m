Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE68606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QzdCv3CY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DDD911346E;
	Thu, 17 Dec 2026 22:46:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B485113471
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 22:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797547453; x=1829083453;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3jMEZnLupF/fm/seldaOA9wGtlpd4XD96Pu/tIi7wx4=;
 b=QzdCv3CYY0mnN0CAVtP4bzCKJWkmNHvfM0qQlsTlqn0/HmUDIfCs1cNu
 NU8T9eLidtK/hTp60/4JjWbE+Epl+Tvy7iIEU58a2t21+SSwd2bgIEsaE
 jz2osUNwtVk/DR5ZEthD8JTkcAfvPyEwFda90OM4b2dwXtQLwiXBOMDry
 udJKOjPSbgtLnFPiLluYL+N9ZUWQH+DC61TjRLjWmxuRY6VwL38UrHC9R
 4gSk6mhtz4G9aLZdmeUI+aFr6i/gWNqHXKTtYnbK4hT86vwo9FuhHn9Bq
 ZxQdubPTbUNiqP0juEcu/Y+TsWjIWEdSTDlwou4dRj04D22LyWnnchGnv Q==;
X-CSE-ConnectionGUID: d+cB6ol4SieMJGi3Nr1cMA==
X-CSE-MsgGUID: VFkgO6UHQZ2BOIP9oy8ATA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6734139"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6734139"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:44:03 -0800
X-CSE-ConnectionGUID: MMeOBYQhS/W41t6N5wu/Bg==
X-CSE-MsgGUID: Zqnt0RnlQlyO+0x4HfegJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17559735"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 14:44:02 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>
Subject: [PATCH i-g-t v2 3/4] tests/intel/xe_exec_system_allocator: skip evict
 subtests that cannot fill VRAM
Date: Thu, 17 Dec 2026 14:43:58 -0800
Message-ID: <20261217224359.95402-4-zongyao.bai@intel.com>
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

The evict subtests pass without evicting anything if the system
allocator cannot fill the VRAM: on a small BAR device, or with a kernel
built without CONFIG_DRM_XE_PAGEMAP, which userspace cannot query.

Skip them on a small BAR device, and when prefetching some memory to the
VRAM does not increase its usage. Do not probe when little VRAM is free,
as the prefetch could then evict something instead.

Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
---
 tests/intel/xe_exec_system_allocator.c | 91 +++++++++++++++++++++++++-
 1 file changed, 89 insertions(+), 2 deletions(-)

diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
index c731f372a..2957893cc 100644
--- a/tests/intel/xe_exec_system_allocator.c
+++ b/tests/intel/xe_exec_system_allocator.c
@@ -183,6 +183,7 @@ static void signal_pdata(struct process_data *pdata)
 #define CPU_FAULT_THREADS	(0x1 << 2)
 #define CPU_FAULT_PROCESS	(0x1 << 3)
 #define CPU_FAULT_SAME_PAGE	(0x1 << 4)
+#define EVICT			(0x1 << 5)
 
 static void process_check(void *ptr, uint64_t alloc_size, uint64_t stride,
 			  unsigned int flags)
@@ -677,6 +678,85 @@ __many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
 	xe_vm_destroy(fd, vm);
 }
 
+/*
+ * The evict subtests size their allocations from the CPU visible VRAM, which
+ * only forces an eviction if all the VRAM is CPU visible.  With a small BAR the
+ * system allocator is free to use the VRAM that the CPU cannot see, so the
+ * allocations may fit in the VRAM and nothing gets evicted.
+ */
+static void evict_require_full_bar(int fd, int gt)
+{
+	uint64_t visible = xe_visible_vram_size(fd, gt);
+	uint64_t total = xe_vram_size(fd, gt);
+
+	igt_skip_on_f(visible < total,
+		      "Small BAR: %" PRIu64 " of %" PRIu64
+		      " MiB of VRAM CPU visible\n", visible >> 20, total >> 20);
+}
+
+/*
+ * The evict subtests rely on the system allocator moving memory to the VRAM.
+ * Whether it can depends on the kernel configuration (CONFIG_DRM_XE_PAGEMAP),
+ * which is not exposed to userspace.  Without it the memory stays in system
+ * memory, the VRAM never fills up and nothing gets evicted.  Prefetch some
+ * memory to the VRAM of @gt and skip if the VRAM usage does not follow.
+ *
+ * With little free VRAM the prefetch may evict something instead and the
+ * usage tells nothing: do not check then, and let the test run.
+ */
+static void evict_require_svm_vram(int fd, int gt)
+{
+	uint64_t mem_region = vram_memory(fd, gt);
+	struct drm_xe_sync sync[1] = {
+		{ .type = DRM_XE_SYNC_TYPE_USER_FENCE,
+		  .flags = DRM_XE_SYNC_FLAG_SIGNAL,
+		  .timeline_value = USER_FENCE_VALUE },
+	};
+	uint64_t before, after, used;
+	uint64_t *ufence;
+	uint32_t vm, region;
+	void *data;
+
+	if (!mem_region)
+		return;
+
+	region = ffsll(mem_region) - 1;
+	before = xe_available_vram_size(fd, gt);
+	if (before < 2 * SZ_32M) {
+		igt_info("Only %" PRIu64 " MiB of VRAM free, not checking that "
+			 "the system allocator uses it\n", before >> 20);
+		return;
+	}
+
+	vm = xe_vm_create(fd, DRM_XE_VM_CREATE_FLAG_LR_MODE |
+			  DRM_XE_VM_CREATE_FLAG_FAULT_MODE, 0);
+	bind_system_allocator(NULL, 0);
+
+	data = aligned_alloc(SZ_2M, SZ_32M);
+	igt_assert(data);
+	memset(data, 5, SZ_32M);
+
+	ufence = mmap(NULL, SZ_4K, PROT_READ | PROT_WRITE,
+		      MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	igt_assert(ufence != MAP_FAILED);
+	memset(ufence, 0, SZ_4K);
+	sync[0].addr = to_user_pointer(ufence);
+
+	xe_vm_prefetch_async(fd, vm, 0, 0, to_user_pointer(data), SZ_32M,
+			     sync, 1, region);
+	xe_wait_ufence(fd, ufence, USER_FENCE_VALUE, 0, FIVE_SEC);
+	after = xe_available_vram_size(fd, gt);
+
+	munmap(ufence, SZ_4K);
+	free(data);
+	xe_vm_destroy(fd, vm);
+
+	used = before > after ? before - after : 0;
+	igt_skip_on_f(used < SZ_32M / 2,
+		      "Prefetching %u MiB to VRAM increased its usage by only"
+		      " %" PRIu64 " MiB\n", SZ_32M >> 20, used >> 20);
+}
+
 static void
 many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
 	    uint64_t total_alloc, uint64_t alloc_size, uint64_t stride,
@@ -685,6 +765,11 @@ many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
 	int num_allocs = flags & BENCHMARK ? 1 :
 		(9 * (total_alloc / alloc_size)) / 8;
 
+	if (flags & EVICT) {
+		evict_require_full_bar(fd, eci->gt_id);
+		evict_require_svm_vram(fd, eci->gt_id);
+	}
+
 	__many_allocs(fd, eci, num_allocs, alloc_size, stride, barrier, flags);
 }
 
@@ -793,11 +878,13 @@ processes_evict(int fd, uint64_t alloc_size, uint64_t stride,
 		struct evict_plan plan;
 		uint64_t planned, avail;
 
+		evict_require_full_bar(fd, hwe->gt_id);
 		plan = get_evict_plan(fd, hwe, alloc_size);
 		n_engine++;
 		if (!plan.first)
 			continue;
 
+		evict_require_svm_vram(fd, hwe->gt_id);
 		planned = (uint64_t)plan.region_allocs * alloc_size;
 		avail = xe_visible_available_vram_size(fd, hwe->gt_id);
 		igt_debug("GT%d region: %d allocations of %" PRIu64
@@ -2663,8 +2750,8 @@ int igt_main()
 		{ NULL },
 	};
 	const struct section esections[] = {
-		{ "malloc", 0 },
-		{ "malloc-mix-bo", MIX_BO_ALLOC },
+		{ "malloc", EVICT },
+		{ "malloc-mix-bo", EVICT | MIX_BO_ALLOC },
 		{ NULL },
 	};
 	const struct section msections[] = {
-- 
2.43.0

