Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B0B606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FJPBaJjX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF91010E50F;
	Thu, 17 Dec 2026 22:47:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F05711346E
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 22:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797547453; x=1829083453;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/lOVbBmUZUQJH4xf0AXdmk8VzD8xwT4y/qHNL7FZsE0=;
 b=FJPBaJjXleT1iZD6+W0K0HbjN1zh/Od/GInVK7BPkgRMy/jaPedoaXoM
 YY45/38u1fdrQyHaF0CkK+Tpg4/4aQpUzyKF2bNHeU8FUg/1dviKXajTY
 /t+OG6fTQgOGWho6rDuQoFvfQUHmzhKocK65M+UgM3oQn5BwmMmGjaCAU
 qPnRDN5PWyBmg+jMZJdNPID/6JQwrvuCmOysuGYPCdnbamrEcr6atelTN
 hM9ELe8eK+wd009v9R3QLbU2KdixPBd94VXzeWNdbd8ZeYI8fqbn3AXGs
 b761VQzCi5ZzvEiv/cu0FJ36LJ7W8x+6HYI8o7b96frVkxkeAHGTh8KBX Q==;
X-CSE-ConnectionGUID: tEUQc+q3RnCytEQK0QEPhQ==
X-CSE-MsgGUID: 2UkbgsY1QSOMC01MeGWEYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6734140"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6734140"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:44:03 -0800
X-CSE-ConnectionGUID: mJMAZl8NT9K15Wnns/K2Qw==
X-CSE-MsgGUID: MlmmQB9OTEGM06BOai5hKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17559740"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 14:44:02 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>
Subject: [PATCH i-g-t v2 4/4] tests/intel/xe_exec_system_allocator: check
 memory before the NEW subtests
Date: Thu, 17 Dec 2026 14:43:59 -0800
Message-ID: <20261217224359.95402-5-zongyao.bai@intel.com>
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

NEW without FREE keeps every buffer until the end of the test. Only the
HUGE_PAGE variants checked the memory, with a wrong buffer size, and the
threads and children could call igt_skip(), which aborts the test.

Check MemAvailable for every NEW without FREE variant from the main
thread, before creating children or threads, using the real buffer
size. For HUGE_PAGE, count only the growth of the huge page pool and
skip if the first buffers cannot be mapped from it. Resize and reset the
pool only from the main thread.

Fixes: 9d4b6ef512b4 ("tests/intel/xe_exec_system_allocator: skip huge-page multi-process tests when memory is low")
Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
---
 tests/intel/xe_exec_system_allocator.c | 178 +++++++++++++++++++------
 1 file changed, 137 insertions(+), 41 deletions(-)

diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
index 2957893cc..df503cdfe 100644
--- a/tests/intel/xe_exec_system_allocator.c
+++ b/tests/intel/xe_exec_system_allocator.c
@@ -1349,10 +1349,14 @@ partial(int fd, struct drm_xe_engine_class_instance *eci, unsigned int flags)
  */
 static void igt_require_hugepages(void)
 {
-	igt_skip_on_f(!igt_get_meminfo("HugePages_Total"),
-		      "Huge pages not reserved by the kernel!\n");
-	igt_skip_on_f(!igt_get_meminfo("HugePages_Free"),
-		      "No huge pages available!\n");
+	bool no_pool = !igt_get_meminfo("HugePages_Total");
+	bool no_free = !igt_get_meminfo("HugePages_Free");
+
+	if (no_pool || no_free)
+		reset_nr_hugepages();
+
+	igt_skip_on_f(no_pool, "Huge pages not reserved by the kernel!\n");
+	igt_skip_on_f(no_free, "No huge pages available!\n");
 }
 
 static void
@@ -1652,6 +1656,108 @@ madvise_vma_addr_map(uint64_t addr, int i, int idx, size_t bo_size,
 	}
 }
 
+/*
+ * Size of the buffer test_exec() allocates for each exec.  Shared with the
+ * callers that have to estimate the memory test_exec() needs before forking.
+ */
+static size_t exec_bo_size(int fd, size_t bo_size, size_t stride, int n_execs,
+			   unsigned long long flags)
+{
+	if (!bo_size)
+		bo_size = xe_bb_size(fd, (stride ?: 1) * n_execs *
+				     sizeof(struct test_exec_data));
+
+	if (flags & HUGE_PAGE)
+		bo_size = ALIGN(bo_size, SZ_2M);
+
+	return bo_size;
+}
+
+/*
+ * NEW without FREE keeps all the buffers of an instance alive until the end
+ * of test_exec(): the one allocated up front and one for each exec, the last
+ * of which is never used.  Unless SKIP_MEMSET is set they are all populated.
+ * With SKIP_MEMSET only some pages are written, but a transparent huge page
+ * can make that 2M per buffer.  The peak is n_instances * (n_execs + 1)
+ * buffers.
+ *
+ * The first buffer of the huge page subtests comes from the huge page pool,
+ * which enable_hugepage() sets to NUM_HUGE_PAGES.  Only the growth of the
+ * pool takes memory that is available now.  require_first_bufs_huge_pages()
+ * checks that the pool has the pages for the first buffers once it has been
+ * resized.
+ *
+ * Skip if that would exhaust memory, asking for 25% on top for page tables and
+ * the processes themselves.  igt_skip() cannot be used from the forked
+ * children or the threads, so this has to be called from the main thread, and
+ * before the huge pages are reserved.  The huge page pool is resized, checked
+ * and reset by the main thread only, the threads and children leave it alone.
+ */
+static void require_mem_for_new(int fd, int n_instances, int n_execs,
+				size_t bo_size, size_t stride,
+				unsigned long long flags)
+{
+	uint64_t buf_size, n_bufs, needed_kb, pool_growth_kb = 0;
+
+	if (!(flags & NEW) || (flags & FREE))
+		return;
+
+	n_bufs = n_execs + 1;
+	buf_size = exec_bo_size(fd, bo_size, stride, n_execs, flags);
+
+	if ((flags & MMAP) && (flags & HUGE_PAGE)) {
+		/* Not a size, so not in kB like the other fields */
+		uint64_t nr_huge_pages =
+			igt_get_meminfo("HugePages_Total") >> 10;
+
+		if (nr_huge_pages < NUM_HUGE_PAGES)
+			pool_growth_kb = (NUM_HUGE_PAGES - nr_huge_pages) *
+				(SZ_2M / 1024);
+		n_bufs--;
+	}
+
+	if (flags & SKIP_MEMSET)
+		buf_size = min_t(uint64_t, buf_size, SZ_2M);
+
+	needed_kb = (uint64_t)n_instances * n_bufs * buf_size / 1024;
+
+	igt_require_mem_kb(needed_kb + needed_kb / 4 + pool_growth_kb);
+}
+
+/*
+ * enable_hugepage() only asks for NUM_HUGE_PAGES: the pool can end up smaller,
+ * or have pages that somebody else has reserved, so the pages the first buffers
+ * of the huge page subtests need may not be there.  Map them all: the kernel
+ * reserves the pages when mapping and fails if it cannot.  Has to be called
+ * from the main thread, after enable_hugepage().
+ */
+static void require_first_bufs_huge_pages(int fd, int n_instances,
+					  int n_execs, size_t bo_size,
+					  size_t stride,
+					  unsigned long long flags)
+{
+	size_t size;
+	void *p;
+
+	if (!(flags & NEW) || (flags & FREE) || !(flags & MMAP) ||
+	    !(flags & HUGE_PAGE))
+		return;
+
+	size = (size_t)n_instances *
+		exec_bo_size(fd, bo_size, stride, n_execs, flags);
+	p = mmap(NULL, size, PROT_READ | PROT_WRITE,
+		 MAP_PRIVATE | MAP_ANONYMOUS | MAP_HUGETLB | MAP_HUGE_2MB,
+		 -1, 0);
+	if (p == MAP_FAILED) {
+		int err = errno;
+
+		reset_nr_hugepages();
+		igt_skip("Not enough huge pages: need %zu (%s)\n",
+			 size / SZ_2M, strerror(err));
+	}
+	munmap(p, size);
+}
+
 static void
 test_exec(int fd, struct drm_xe_engine_class_instance *eci,
 	  int n_exec_queues, int n_execs, size_t bo_size,
@@ -1697,19 +1803,20 @@ test_exec(int fd, struct drm_xe_engine_class_instance *eci,
 	if (flags & EVERY_OTHER_CHECK && odd(n_execs))
 		return;
 
-	if (flags & HUGE_PAGE) {
-		enable_hugepage();
-		igt_require_hugepages();
-
-		/*
-		 * MMAP | NEW without FREE accumulates n_execs hugepage buffers
-		 * before cleanup; skip if that would exhaust memory.  The
-		 * PROCESSES path is checked before forking in processes(),
-		 * since igt_skip() is not allowed from a forked child.
-		 */
-		if ((flags & MMAP) && (flags & NEW) && !(flags & FREE) &&
-		    !(flags & PROCESSES))
-			igt_require_mem_kb((uint64_t)n_execs * (SZ_2M / 1024));
+	/*
+	 * The processes and threads are checked, and the huge page pool is
+	 * handled, by processes() and threads(): the checks can skip only from
+	 * the main thread and the pool is shared.
+	 */
+	if (!(flags & (PROCESSES | THREADS))) {
+		require_mem_for_new(fd, 1, n_execs, bo_size, stride, flags);
+
+		if (flags & HUGE_PAGE) {
+			enable_hugepage();
+			igt_require_hugepages();
+			require_first_bufs_huge_pages(fd, 1, n_execs, bo_size,
+						      stride, flags);
+		}
 	}
 
 	if (flags & EVERY_OTHER_CHECK)
@@ -1728,19 +1835,9 @@ test_exec(int fd, struct drm_xe_engine_class_instance *eci,
 				  DRM_XE_VM_CREATE_FLAG_FAULT_MODE, 0);
 		free_vm = true;
 	}
-	if (!bo_size) {
-		if (!stride) {
-			bo_size = sizeof(*data) * n_execs;
-			bo_size = xe_bb_size(fd, bo_size);
-		} else {
-			bo_size = stride * n_execs * sizeof(*data);
-			bo_size = xe_bb_size(fd, bo_size);
-		}
-	}
-	if (flags & HUGE_PAGE) {
+	bo_size = exec_bo_size(fd, bo_size, stride, n_execs, flags);
+	if (flags & HUGE_PAGE)
 		aligned_size = ALIGN(aligned_size, SZ_2M);
-		bo_size = ALIGN(bo_size, SZ_2M);
-	}
 
 	if (alloc) {
 		data = alloc;
@@ -2254,7 +2351,7 @@ cleanup:
 	if (free_vm)
 		xe_vm_destroy(fd, vm);
 
-	if (is_hugepg_enable)
+	if (is_hugepg_enable && !(flags & (PROCESSES | THREADS)))
 		reset_nr_hugepages();
 }
 
@@ -2308,9 +2405,14 @@ threads(int fd, int n_exec_queues, int n_execs, size_t bo_size,
 	if ((FILE_BACKED | FORK_READ) & flags)
 		return;
 
+	require_mem_for_new(fd, xe_number_engines(fd), n_execs, bo_size,
+			    stride, flags);
+
 	if (flags & HUGE_PAGE) {
 		enable_hugepage();
 		igt_require_hugepages();
+		require_first_bufs_huge_pages(fd, xe_number_engines(fd),
+					      n_execs, bo_size, stride, flags);
 	}
 
 	xe_for_each_engine(fd, hwe)
@@ -2430,20 +2532,14 @@ processes(int fd, int n_exec_queues, int n_execs, size_t bo_size,
 	if (flags & FORK_READ)
 		return;
 
+	require_mem_for_new(fd, xe_number_engines(fd), n_execs, bo_size,
+			    stride, flags);
+
 	if (flags & HUGE_PAGE) {
 		enable_hugepage();
 		igt_require_hugepages();
-
-		/*
-		 * MMAP | NEW without FREE accumulates up to n_execs hugepage
-		 * buffers per child process (one per engine), so the worst
-		 * case peak RSS is n_engines * n_execs * SZ_2M.  Check before
-		 * forking and skip if that would exhaust memory, since
-		 * igt_skip() cannot be used from the forked children.
-		 */
-		if ((flags & MMAP) && (flags & NEW) && !(flags & FREE))
-			igt_require_mem_kb(xe_number_engines(fd) *
-					   (uint64_t)n_execs * (SZ_2M / 1024));
+		require_first_bufs_huge_pages(fd, xe_number_engines(fd),
+					      n_execs, bo_size, stride, flags);
 	}
 
 	map_fd = open(sync_file, O_RDWR | O_CREAT, 0x666);
-- 
2.43.0

