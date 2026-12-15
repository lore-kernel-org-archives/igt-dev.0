Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1E7606A322
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FfPtfnrX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95A4C112097;
	Tue, 15 Dec 2026 15:56:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4F1D10E7B5
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349645; x=1828885645;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=wsE4q++Bh7EUXzMSvBhiiOVaJhIlSZxaWF+Hou7AyJQ=;
 b=FfPtfnrXpOlZaP6+x4PKyza+olwm1VEhp6Dv6bSC2qg3YZGerAR/y5p5
 WJEZJUSv+8idoYWxix7gtcVrtgXHIK96TTXxUOeMUiXNI11ZOIyqQ8+oI
 l88MmLxzmn8ONs1QwimabhQAWpjFIMvOqoRv/FFR1dHRrI371xLNO9ByY
 o7od0239Xtkxrd52l5OyBCKDX/nlSCOcjeenAWFGuUAHZ6vJ1f/px3DK2
 CCtY9nimkd26AoE8m8aUXUlnzF1sE4ePut/Zg0sXy2HADgk/ypx+OCOVe
 XGGnCDdKwrH2I8z6jP1QolpuJVH7sHichinlOD9bWMpJwrQpGpF0aSghB A==;
X-CSE-ConnectionGUID: JwkkMvikTH2+6r8U/VeoEA==
X-CSE-MsgGUID: Pmrw5LjwQAiyfYYvSLUScg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663527"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663527"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:25 -0800
X-CSE-ConnectionGUID: fp/lKv/zT3m6QeJmPuOdGg==
X-CSE-MsgGUID: br/UznNTTV2TjmIMYfz8sQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970186"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:24 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:14 +0100
Subject: [PATCH v2 08/17] lib/gpgpu_fill: Pass inline data as a pointer to
 the struct
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-8-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=4478;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=LujUu9cVckZL0QM8Gm1E4Z37Xna9pVvh8IOugjc3hBM=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrIWCH+htoCQpfDYx4Or/9LJELZjIzCqtY5t56z
 5rdV01gMMuJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayFghwAKCRAjYrKT3hD9
 1wvqC/4v3znOMAGczbmio8OYFU6meCA3RrtwGBYb3W2OvOPt+TCzZUXGi1r5cjVRq7l8QmERvMn
 +UmNjOZnOPRnE4CuWiRr5zmtXGM0WDYy3w6+AIC+NmwZl47JPNej1HO2TYFyMhY7k7PI6uxlD2e
 ugE/OcmNE7fzHqWAuWMPWLSiKCFLMMZaVCbAJZT9nNchS40uOCCO5cNtu+/Cq10/Q8T+Spzw7RW
 ZeKKr2p22ieNp7WLbhfc11qBun3AFiXzsBcjQgeRqW7o+cczlBPaP002uWe6vB1xL8oLsvCYMVA
 lTK4oUcx+tbu5dc5NXXpc1YjAhESB7NDzL5nYnWcjJI2a5gnDd1qu6oiLxhnMMHwbQyGM274ENB
 vWwa6Y+V4RCg92gp8HzlXNXnkVTc60JUL4Oah+yBQxjv2jcRs7dHi3toIVYY+A9lDDd0oGQS+Dz
 HxHMCqUFYzF/nJohJlrv6FEV6QcbWc+5ozeq3h/o+wGmRK9dwLTxzxTTVhM7JSjPrJJhU=
X-Developer-Key: i=andrzej.hajda@intel.com; a=openpgp;
 fpr=FCA8443134DDBF5DE17F034D2362B293DE10FDD7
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

From: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

Long argument list in function call is not much readable. Replace
it to the pointer to the struct.

Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_fill.c | 16 +++++++++++++---
 lib/gpu_cmds.c   | 20 +++++++++-----------
 lib/gpu_cmds.h   |  8 ++------
 lib/xehp_media.h | 19 +++++++++++++++++++
 4 files changed, 43 insertions(+), 20 deletions(-)

diff --git a/lib/gpgpu_fill.c b/lib/gpgpu_fill.c
index d5e6f6a999df..acdec6efaef0 100644
--- a/lib/gpgpu_fill.c
+++ b/lib/gpgpu_fill.c
@@ -490,6 +490,7 @@ void xe3p_gpgpu_fillfunc(int fd,
 	struct intel_bb *ibb;
 	struct gpgpu_shader *kernel;
 	struct xe3p_interface_descriptor_data idd;
+	struct compute_walker2_inline_data idata;
 
 	ibb = intel_bb_create(fd, PAGE_SIZE);
 	intel_bb_add_intel_buf(ibb, buf, true);
@@ -507,9 +508,18 @@ void xe3p_gpgpu_fillfunc(int fd,
 		  PIPELINE_SELECT_GPGPU);
 	xe3p_emit_state_base_address(ibb);
 	xehp_emit_state_compute_mode(ibb, kernel);
-	xe3p_emit_fill_compute_walk2(ibb, buf->width * buf->bpp / 8, buf->height,
-				     xe_canonical_va(fd, buf->addr.offset),
-				     x, y, width, height, &idd, color);
+
+	idata.fill.addr = xe_canonical_va(fd, buf->addr.offset);
+	idata.fill.addr_lo = (uint32_t)xe_canonical_va(fd, buf->addr.offset);
+	idata.fill.addr_hi = (uint32_t)(xe_canonical_va(fd, buf->addr.offset) >> 32);
+	idata.fill.color = (uint32_t)color;
+	idata.fill.width = buf->width * buf->bpp / 8;
+	idata.fill.height = buf->height;
+	idata.fill.rect_width = width;
+	idata.fill.rect_height = height;
+	idata.fill.rect_x = x;
+	idata.fill.rect_y = y;
+	xe3p_emit_fill_compute_walk2(ibb, &idata, &idd);
 
 	intel_bb_out(ibb, MI_BATCH_BUFFER_END);
 	intel_bb_ptr_align(ibb, 32);
diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
index 6a87b1a423ee..c3519f50eaf0 100644
--- a/lib/gpu_cmds.c
+++ b/lib/gpu_cmds.c
@@ -1472,20 +1472,18 @@ xe3p_emit_compute_walk2(struct intel_bb *ibb,
 
 void
 xe3p_emit_fill_compute_walk2(struct intel_bb *ibb,
-			     unsigned int buf_width, unsigned int buf_height,
-			     uint64_t buf_addr,
-			     unsigned int x, unsigned int y,
-			     unsigned int width, unsigned int height,
-			     struct xe3p_interface_descriptor_data *pidd,
-			     uint8_t color)
+			     struct compute_walker2_inline_data *idata,
+			     struct xe3p_interface_descriptor_data *pidd)
 {
 	struct xe3p_cw2_gpgpu_fill_data filldata = {
-		.buf_width = buf_width,
-		.buf_height = buf_height,
-		.buf_addr = buf_addr,
-		.color = color,
+		.buf_width = idata->fill.width,
+		.buf_height = idata->fill.height,
+		.buf_addr = idata->fill.addr,
+		.color = idata->fill.color,
 	};
 
-	__xe3p_emit_compute_walk2(ibb, x, y, width, height,
+	__xe3p_emit_compute_walk2(ibb,
+				  idata->fill.rect_x, idata->fill.rect_y,
+				  idata->fill.rect_width, idata->fill.rect_height,
 				  pidd, 64, NULL, &filldata);
 }
diff --git a/lib/gpu_cmds.h b/lib/gpu_cmds.h
index 5737dd4bc77a..16d3a7801481 100644
--- a/lib/gpu_cmds.h
+++ b/lib/gpu_cmds.h
@@ -176,11 +176,7 @@ xe3p_emit_compute_walk2(struct intel_bb *ibb,
 
 void
 xe3p_emit_fill_compute_walk2(struct intel_bb *ibb,
-			     unsigned int buf_width, unsigned int buf_height,
-			     uint64_t buf_addr,
-			     unsigned int x, unsigned int y,
-			     unsigned int width, unsigned int height,
-			     struct xe3p_interface_descriptor_data *pidd,
-			     uint8_t color);
+			     struct compute_walker2_inline_data *idata,
+			     struct xe3p_interface_descriptor_data *pidd);
 
 #endif /* GPU_CMDS_H */
diff --git a/lib/xehp_media.h b/lib/xehp_media.h
index c88e0dfb6289..a7b2431df653 100644
--- a/lib/xehp_media.h
+++ b/lib/xehp_media.h
@@ -276,4 +276,23 @@ struct xehp_surface_state {
 	} ss15;
 };
 
+struct compute_walker2_inline_data {
+	union {
+		uint32_t dw[16];
+
+		struct {
+			uint64_t addr;			/* buffer addr */
+			uint32_t addr_lo;		/* buffer addr lo */
+			uint32_t addr_hi;		/* buffer addr hi */
+			uint32_t color;			/* color for gpgpu fill */
+			uint32_t width;			/* buffer width */
+			uint32_t height;		/* buffer height */
+			uint32_t rect_width;		/* operating rect width */
+			uint32_t rect_height;		/* operating rect height */
+			uint32_t rect_x;		/* rect x-position */
+			uint32_t rect_y;		/* rect y-position */
+		} fill;
+	};
+};
+
 #endif /* XEHP_MEDIA_H */

-- 
2.55.0

