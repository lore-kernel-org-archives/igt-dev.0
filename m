Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D895606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 04:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kGITGF8Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BE1710E70B;
	Tue, 29 Dec 2026 04:51:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86D2910E70B
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 04:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798519790; x=1830055790;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=p/SldgA3DD1wLl9E8a8OJ7eWvdgbq8QayDSjpHpzX5A=;
 b=kGITGF8YTLZHIB9/SfNC4IUqX+0jx1MRR3IVNbMzXsWf285wnxPeD2Dt
 ZM25VrPPMFrJ9Vc3x2+ymmW6pmpQHf9XfXZHqoPpINgW9pfVJLqSatNf+
 pNEilYYQSxmJRZxHiaNsMEuS3SFjGJspkDaZTsP2IXL3I48gN32yq34jh
 tY84H46o9naOyjv9FJ7WGao2Jz1eTUkVSVh9YSKtKkhBBhy8mjLq+MnGC
 8TNYg7ZvNbp2nmgpI4z+B7zQ4+MlBpdBVr8KRVeDw3VUgriXxwBGZDosl
 OvIjeg3KgVbA56jF2B5TYn5MGVy1zQaGixNuuTVgdm1bTeypTZ+Hn7kfj Q==;
X-CSE-ConnectionGUID: UoTXVmktTBG6qxEcCSBSeQ==
X-CSE-MsgGUID: GMnKQx2OQNOnuZ4yQ6eLYA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7459567"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7459567"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 20:49:49 -0800
X-CSE-ConnectionGUID: uysb3JePTq2ycuO8LzXSMg==
X-CSE-MsgGUID: vG6VEMioSbSjJK+fKnrTdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22327362"
Received: from unknown (HELO hgirotra-desk.iind.intel.com) ([10.227.88.64])
 by fmviesa013.fm.intel.com with ESMTP; 28 Dec 2026 20:49:47 -0800
From: himanshu.girotra@intel.com
To: igt-dev@lists.freedesktop.org
Cc: ramadevi.gandi@intel.com,
	priyanka.dandamudi@intel.com
Subject: [PATCH i-g-t v2] tests/intel/xe_prime_self_import: Add
 basic-dma-buf-mmap subtest
Date: Tue, 29 Dec 2026 10:19:46 +0530
Message-ID: <20261229044946.48925-1-himanshu.girotra@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Himanshu Girotra <himanshu.girotra@intel.com>

The only test that mmap()s a dma-buf exported by xe is
kms_mmap_write_crc, which needs a display and CRC support, so the
dma-buf mmap path is not tested on display-less xe platforms or as part
of the core xe tests. The prime_mmap* tests that cover it for i915 do
not run on xe.

Add basic-dma-buf-mmap, which exports a read-write dma-buf from a BO,
mmap()s the dma-buf fd and checks data coherency in both directions
against the GEM mmap.

Reviewed-by: Priyanka Dandamudi <priyanka.dandamudi@intel.com>
Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
---
v2:
- Reword commit message (Priyanka)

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

