Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57863606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 15:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GYyETQT5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAE7C10EF6E;
	Mon, 28 Dec 2026 15:41:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D4F910E716
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 15:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798472414; x=1830008414;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=/e4M56Iqhxn1qkJvbQR/vEhJzUCX1zzMm/NvxtM28QE=;
 b=GYyETQT5MydVqXsMg9j4aX7qjvAKC+g9wEt11VUTIShVfMCALrxwz2bC
 AXY1N/K5mHNkfZMzkUGK8YmMQV3u4YS+yxx5Q0TUyA9GPc2DMkWDtAFj5
 XhcH+Ci45Y8dYNltaHd64ef7MwNoVW2h/6Q1uVpM3izjVe+eP2/1YZQl9
 +yS9EcFVKhuPFQyyaxvhT5Uu1lZcWsZF5sxzuppxAMXcN3bhkYDjuUqPj
 msmX6Uhr/brbrCGNezROCaqhlWKbGy0JbgGQwUysgzQ6deiu+oSyyfieP
 w3SRSLu2iHgcGPQlhVwa1Wh62J4gtVvHA3zH2UqJ1Yu9gdwB0aAtZudvD g==;
X-CSE-ConnectionGUID: lzbaQmLYTpODqQ/DeHvd9A==
X-CSE-MsgGUID: tSdItp1LQd+aHr+xeE5V6A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7308224"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7308224"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 07:40:13 -0800
X-CSE-ConnectionGUID: wnBye5cDRWCTD2sePX9xWA==
X-CSE-MsgGUID: SYc0b+PwSkCXtfVAeD6Igw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="20027879"
Received: from unknown (HELO hgirotra-desk.iind.intel.com) ([10.227.88.64])
 by orviesa004.jf.intel.com with ESMTP; 28 Dec 2026 07:40:12 -0800
From: himanshu.girotra@intel.com
To: igt-dev@lists.freedesktop.org
Cc: ramadevi.gandi@intel.com,
	priyanka.dandamudi@intel.com
Subject: [PATCH i-g-t] tests/intel/xe_prime_self_import: Add
 basic-dma-buf-mmap subtest
Date: Mon, 28 Dec 2026 21:10:11 +0530
Message-ID: <20261228154011.31611-1-himanshu.girotra@intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Himanshu Girotra <himanshu.girotra@intel.com>

CPU mmap() of an exported dma-buf fd is part of the dma-buf uAPI and is
relied on by userspace, but no xe test exercises it. The prime_mmap*
tests only run on i915 and kms_mmap_write_crc needs a display, so the
path is not covered on xe, and not at all on display-less platforms.

Add a subtest that exports a read-write dma-buf from a BO, mmap()s the
dma-buf fd and checks data coherency in both directions against the GEM
mmap.

Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
---
 tests/intel/xe_prime_self_import.c | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/tests/intel/xe_prime_self_import.c b/tests/intel/xe_prime_self_import.c
index 564930486..0425e4fa0 100644
--- a/tests/intel/xe_prime_self_import.c
+++ b/tests/intel/xe_prime_self_import.c
@@ -515,6 +515,56 @@ static void test_llseek_bad(void)
 	drm_close_driver(fd);
 }
 
+/**
+ * SUBTEST: basic-dma-buf-mmap
+ * Description: mmap() a read-write dma-buf exported by xe and check data is
+ *		coherent in both directions with the GEM mmap
+ */
+
+static void test_dma_buf_mmap(void)
+{
+	uint32_t handle, *gem_ptr, *dmabuf_ptr;
+	size_t bo_size, i;
+	int fd, dma_buf_fd, err;
+
+	fd = drm_open_driver(DRIVER_XE);
+
+	bo_size = 4 * xe_get_default_alignment(fd);
+	handle = xe_bo_create(fd, 0, bo_size,
+			      vram_if_possible(fd, 0),
+			      DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM);
+	gem_ptr = xe_bo_map(fd, handle, bo_size);
+	for (i = 0; i < bo_size / sizeof(*gem_ptr); i++)
+		gem_ptr[i] = i;
+
+	dma_buf_fd = prime_handle_to_fd_for_mmap(fd, handle);
+	igt_assert_f(dma_buf_fd >= 0, "dma-buf export with DRM_RDWR failed: %s\n",
+		     strerror(errno));
+
+	dmabuf_ptr = mmap(NULL, bo_size, PROT_READ | PROT_WRITE, MAP_SHARED,
+			  dma_buf_fd, 0);
+	err = errno;
+	igt_assert_f(dmabuf_ptr != MAP_FAILED, "dma-buf mmap failed: %s (%d)%s\n",
+		     strerror(err), err,
+		     err == ENOSYS ? " - driver does not implement dma-buf mmap" : "");
+
+	prime_sync_start(dma_buf_fd, true);
+	for (i = 0; i < bo_size / sizeof(*dmabuf_ptr); i++) {
+		igt_assert_eq_u32(dmabuf_ptr[i], i);
+		dmabuf_ptr[i] = ~i;
+	}
+	prime_sync_end(dma_buf_fd, true);
+
+	for (i = 0; i < bo_size / sizeof(*gem_ptr); i++)
+		igt_assert_eq_u32(gem_ptr[i], ~i);
+
+	munmap(dmabuf_ptr, bo_size);
+	munmap(gem_ptr, bo_size);
+	close(dma_buf_fd);
+	gem_close(fd, handle);
+	drm_close_driver(fd);
+}
+
 int igt_main()
 {
 	struct {
@@ -529,6 +579,7 @@ int igt_main()
 		{ "reimport-vs-gem_close-race", test_reimport_close_race },
 		{ "basic-llseek-size", test_llseek_size },
 		{ "basic-llseek-bad", test_llseek_bad },
+		{ "basic-dma-buf-mmap", test_dma_buf_mmap },
 	};
 	int i;
 	int fd;
-- 
2.53.0

