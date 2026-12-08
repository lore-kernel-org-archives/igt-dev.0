Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA5E606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QRrKhezM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6947D10F860;
	Tue,  8 Dec 2026 09:51:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B69410F8C1
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 09:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796723398; x=1828259398;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=nX54wk9TwIeH3T65EC54VvbLvjtkpEjlEh22z9aHlMs=;
 b=QRrKhezMhxoj2Z9Q+sfzrA+r2AAN6iC8nHpjU1MjzSVQ9IKog2uEQz2D
 /vBwUUJ5O9H5Ez4agwCIjMvFkhK1Dln/V+/VFoc0V/K4CsuGpUv5QT+Tr
 9trCsOd95PY1n5DJ8zuGEvb5j1VSNESV6PhgkQ95ycyZwaQbUYhTza3uq
 m8enDHIzZKNNzABwO0/6LqnWl4radthCinYdwQQMGgKLuSLOgxwouOIcy
 v1i7gvNv96BoKNryUVA13sY5cAm90EZR2Btb1D+G7Ifft9uHR7G8oCDc7
 G5FlgxvMI/fogq+2ZmU9+8xlA5IOyHNbEclCS/A8/XnF6nXwqTp0KCQoW g==;
X-CSE-ConnectionGUID: NNIw9UuqR3SMgAuYMKspSw==
X-CSE-MsgGUID: k5UJS6hHTPiarmwBuvmi7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5737062"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5737062"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:49:58 -0800
X-CSE-ConnectionGUID: 4u7o6y8USu2m2wQpjzpEPQ==
X-CSE-MsgGUID: rji8C+DLQu2hbmBMYvfs6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14941241"
Received: from dut2116bmgfrd.iind.intel.com ([10.223.34.13])
 by orviesa002.jf.intel.com with ESMTP; 08 Dec 2026 01:49:57 -0800
From: nishit.sharma@intel.com
To: igt-dev@lists.freedesktop.org,
	tejas.upadhyay@intel.com
Cc: kamil.konieczny@linux.intel.com
Subject: [PATCH 2/3] tests/intel/xe_err_injection: Add L2 correctable
 injection coverage for SRAM
Date: Tue,  8 Dec 2026 09:49:55 +0000
Message-ID: <20261208094955.517803-1-nishit.sharma@intel.com>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nishit Sharma <nishit.sharma@intel.com>

Add targeted L2 bank single-bit ECC injection cases for compute workloads
using SRAM-backed buffers. Verify that each correctable error is counted
while the victim workload completes with intact data and its queue remains
unbanned.

Signed-off-by: Nishit Sharma <nishit.sharma@intel.com>
---
 tests/intel/xe_err_injection.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index f4239a875..ffdd60e58 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -601,6 +601,10 @@ static const struct ras_inj ras_injs[] = {
 	  .val = XE_L2_BANK_DATA_1BIT_ERR_INJ_CONFIG, .sev = RAS_SEV_CE,
 	  .node_id = NODE_ID_CORRECTABLE_ERROR,
 	  .engine_class = DRM_XE_ENGINE_CLASS_COMPUTE },
+	{ .name = "l2_data_ce_sram", .reg = XE_L2_BANK_ERR_INJ,
+	  .val = XE_L2_BANK_DATA_1BIT_ERR_INJ_CONFIG, .sev = RAS_SEV_CE,
+	  .node_id = NODE_ID_CORRECTABLE_ERROR, .smem = true,
+	  .engine_class = DRM_XE_ENGINE_CLASS_COMPUTE },
 };
 
 struct ras_ctx {
-- 
2.43.0

