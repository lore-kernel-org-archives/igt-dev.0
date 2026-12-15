Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB41606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 22:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XPf4N37A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EB1710EDD4;
	Tue, 15 Dec 2026 22:27:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB74410EDE3
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 22:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797373595; x=1828909595;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ky08Zh7odRkwkuCrqBNtC1pa31ijSRdMlnlZcwdd+3o=;
 b=XPf4N37ApKQD1Rf+wqfgWC2HtxAJ+G4Y/pxxcjCtxRJ9ZaqLdyBvnaZd
 ozXZlnEs6dKd7A6/2MtRab01nNukilcJazPo4ARszs5NyOzW4h9rwGRV7
 CvAnD6QvH4Wr5x8GiRn6TGIcROvgSZljKHvH4sChjrzzXcI+OFoUtSXX0
 MXNz1FB1CsA9u8bxLz9u0Ilq253mrhsuawAJg3WclhcpeVEmPr85cDpnZ
 1TB+9i7IwBfCr0mTg91Y1NOT9xuvSnky0xvPvnYeF+roMFZpCLaPe4PCQ
 8O66UAIPTku1bshZ0j0UtgUcIsrJWhiCo/TQF9Jetnrj7FH3maU1enjLz A==;
X-CSE-ConnectionGUID: w0QlszTCSqOA0dsai3n0ww==
X-CSE-MsgGUID: 20fdCWv6Qam12FYQEVr17Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6459580"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6459580"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 14:26:35 -0800
X-CSE-ConnectionGUID: /PALmIPRS6eOVsQdOCsvRA==
X-CSE-MsgGUID: H6+/OmyvTrihCeL/k44w1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17054232"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 14:26:35 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>
Subject: [PATCH] tests/intel/xe_exec_system_allocator: skip evict subtests
 without VRAM
Date: Tue, 15 Dec 2026 14:26:30 -0800
Message-ID: <20261215222630.3019482-1-zongyao.bai@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The evict-* and processes-evict-* subtests size their allocations from
the VRAM size to force eviction.  Without VRAM that size is zero, nothing
is allocated and the subtests pass without testing anything.

Skip them when the device has no VRAM, as the other eviction tests do.

Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
---
 tests/intel/xe_exec_system_allocator.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
index 55e06aa2a..538c10fcf 100644
--- a/tests/intel/xe_exec_system_allocator.c
+++ b/tests/intel/xe_exec_system_allocator.c
@@ -2880,18 +2880,24 @@ int igt_main()
 				    CPU_FAULT_SAME_PAGE);
 
 	for (const struct section *s = esections; s->name; s++) {
-		igt_subtest_f("evict-%s", s->name)
+		igt_subtest_f("evict-%s", s->name) {
+			igt_require(xe_has_vram(fd));
+
 			xe_for_each_engine(fd, hwe) {
 				many_allocs(fd, hwe,
 					    xe_visible_vram_size(fd, hwe->gt_id),
 					    SZ_8M, SZ_1M, NULL, s->flags);
 				break;
 			}
+		}
 	}
 
 	for (const struct section *s = esections; s->name; s++) {
-		igt_subtest_f("processes-evict-%s", s->name)
+		igt_subtest_f("processes-evict-%s", s->name) {
+			igt_require(xe_has_vram(fd));
+
 			processes_evict(fd, SZ_8M, SZ_1M, s->flags);
+		}
 	}
 
 	for (const struct section *s = msections; s->name; s++) {
-- 
2.43.0

