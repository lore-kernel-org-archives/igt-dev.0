Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2FF606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 14:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PEfKIols
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26E8510FACF;
	Tue,  8 Dec 2026 14:36:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 452B510FA41
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 14:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796740450; x=1828276450;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=nX54wk9TwIeH3T65EC54VvbLvjtkpEjlEh22z9aHlMs=;
 b=PEfKIolsau2SptKb2pjIOwZW2+uaGa/2OOQRw5ifRPKaJVf/h9YI16dM
 K/CUryW+9nabaCHDb5tw5tfpMZDg5uQpbGd1FRvGaqgUUXOJKQGFJb4ik
 X5dOr3ZYQq7fUbhulyhhDam2enUOni0mZ4sSt1rtuVrqc7Y0DmT6mrh9q
 mt1jUdtO/RGWL9EanrtPBM+qTyhs4aNhoZycs+lBFU1Ue33unYiGHr21Q
 ZLRAFkEq1rz9ZwcPvTf55EMGK97YAS+5D0dCrDRusoiBY+EFULRw8lAM+
 8b80iAVp8tnvny9APAmKkzdVBigecUmyGaX+8W4uZBGeAkipvPs+EYFcI Q==;
X-CSE-ConnectionGUID: 2UYy4T5rTnySlGaxEbP9yg==
X-CSE-MsgGUID: YYA5s5drT6e6NKcFgC6WmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5691846"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5691846"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:34:10 -0800
X-CSE-ConnectionGUID: y4RBm65pRjKRED4eD9HdLg==
X-CSE-MsgGUID: sA/g5N7fQKmQEoXbqXUpIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15206331"
Received: from dut2116bmgfrd.iind.intel.com ([10.223.34.13])
 by orviesa001.jf.intel.com with ESMTP; 08 Dec 2026 06:34:09 -0800
From: nishit.sharma@intel.com
To: igt-dev@lists.freedesktop.org,
	tejas.upadhyay@intel.com
Cc: kamil.konieczny@linux.intel.com
Subject: [PATCH v1 2/2] tests/intel/xe_err_injection: Add L2 correctable
 injection coverage for SRAM
Date: Tue,  8 Dec 2026 14:34:05 +0000
Message-ID: <20261208143405.520269-3-nishit.sharma@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208143405.520269-1-nishit.sharma@intel.com>
References: <20261208143405.520269-1-nishit.sharma@intel.com>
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

