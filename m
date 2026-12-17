Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A28606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MmPm3UvB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78708113473;
	Thu, 17 Dec 2026 22:48:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F11C411346E
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 22:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797547448; x=1829083448;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=l3qBRmevVBBCQ7OCWxLKB2U05LxZu67YvzET3BDfo7Y=;
 b=MmPm3UvBx9qofTLpco6POq6hNKb+UGtr+K4IodR6ivAXm5HfQ2GYhvzp
 8x2a1Jebe5cncl9/WIUOt7SfnPsYzGm7Z1t8fSs7fQYp+7aNZbfSAPP77
 BM9wX+Vimr87AI0tVcSwd9DgI2EJhr9ruxd7w+WN6PI0lPym243iToG4r
 twvWVBC/BilrpokGT0RgA7LeERCgHdKb5gKR8ijk3Opp8Zr22gy+/Lnwj
 AcmYGQNeejbYzTOe5q3iJfE1g+BSh0aj5+PhKnqJxFFicLjHqDvfvJKk2
 m1i5+WHWD/EAvmed7WvqAUJDw6QqXXF+1VfVmlCTHMtyGBfRq93NRd8N/ g==;
X-CSE-ConnectionGUID: 8/5e/OzBRQ+aiaJda3I71g==
X-CSE-MsgGUID: lUxngKbEQ2CuRIVu9IhXvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6734137"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6734137"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:44:02 -0800
X-CSE-ConnectionGUID: AJMSRk3BSIK5gM6pUYg+ew==
X-CSE-MsgGUID: Pht0fv7xTrmmdfekc5Q9bA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17559727"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 14:44:02 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>
Subject: [PATCH i-g-t v2 1/4] tests/intel/xe_exec_system_allocator: move
 igt_require_mem_kb() up
Date: Thu, 17 Dec 2026 14:43:56 -0800
Message-ID: <20261217224359.95402-2-zongyao.bai@intel.com>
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

Move igt_require_mem_kb() ahead of processes_evict() so that the evict
subtests can use it. No functional change.

Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
---
 tests/intel/xe_exec_system_allocator.c | 36 +++++++++++++-------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
index 55e06aa2a..a4a3ac1f0 100644
--- a/tests/intel/xe_exec_system_allocator.c
+++ b/tests/intel/xe_exec_system_allocator.c
@@ -701,6 +701,24 @@ static void process_evict(struct drm_xe_engine_class_instance *hwe,
 	munmap(pdata, sizeof(*pdata));
 }
 
+/**
+ * igt_require_mem_kb:
+ * @needed_kb: minimum required free memory in kB
+ *
+ * Skip the test if MemAvailable is below @needed_kb.  Used to avoid OOM
+ * kills in memory-hungry multi-process subtests.
+ */
+static void igt_require_mem_kb(uint64_t needed_kb)
+{
+	/* igt_get_meminfo() returns bytes; convert to kB for comparison */
+	uint64_t avail_kb = igt_get_meminfo("MemAvailable") >> 10;
+
+	igt_skip_on_f(avail_kb < needed_kb,
+		      "Not enough memory: need %" PRIu64
+		      " kB, have %" PRIu64 " kB\n",
+		      needed_kb, avail_kb);
+}
+
 static void
 processes_evict(int fd, uint64_t alloc_size, uint64_t stride,
 		unsigned int flags)
@@ -1177,24 +1195,6 @@ static void igt_require_hugepages(void)
 		      "No huge pages available!\n");
 }
 
-/**
- * igt_require_mem_kb:
- * @needed_kb: minimum required free memory in kB
- *
- * Skip the test if MemAvailable is below @needed_kb.  Used to avoid OOM
- * kills in memory-hungry multi-process subtests (MMAP|NEW without FREE).
- */
-static void igt_require_mem_kb(uint64_t needed_kb)
-{
-	/* igt_get_meminfo() returns bytes; convert to kB for comparison */
-	uint64_t avail_kb = igt_get_meminfo("MemAvailable") >> 10;
-
-	igt_skip_on_f(avail_kb < needed_kb,
-		      "Not enough memory: need %" PRIu64
-		      " kB, have %" PRIu64 " kB\n",
-		      needed_kb, avail_kb);
-}
-
 static void
 madvise_swizzle_op_exec(int fd, uint32_t vm, struct test_exec_data *data,
 			size_t bo_size, uint64_t addr, int index)
-- 
2.43.0

