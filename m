Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7708606A330
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FzgaPVmT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69AA910E9A8;
	Fri, 11 Dec 2026 14:45:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BEAE11344C
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999655; x=1828535655;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=40JFpvSNl1fFh5NWxKUYY/yh5fy01IUuxHMg1Mb+lNw=;
 b=FzgaPVmT/BPXI+TArfkRGcTRtoWZP/gZgQ169LtOyqfhazEnwfgcw053
 tvGDYR41aIUyn4L4346hSiglhGRg1QnnmeOgcxNpP1+cQFYrcA6FtRoG8
 nyv0ak188PT+5iNUnHEvHu3+i7MrLPMVDv37NCsM7QKpX4C8F16hy5J1Z
 3oWS/0g3Uhkzfh5in7bPqJaQ2aF/yygEh4HceG+ThHnRRB2kkpefhYYD9
 /vaRQ/KpnGO4NTuvxlIgaStE9mG0igtBAgckO7FqbkKF6uszegDHgm7lt
 m7Fz5cMGo3bKduzWQCuNlUuWhaS45pZcCF+Ht5rDlyrS0aQ1l3OYexcqb A==;
X-CSE-ConnectionGUID: SAKDbpxnQXWAx/nH3pjzLg==
X-CSE-MsgGUID: DSc9y5KyQkePG1rDRgJXzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899728"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899728"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:33 -0800
X-CSE-ConnectionGUID: dS59sn0qS9eqS4zfob1QBQ==
X-CSE-MsgGUID: OrV7beKnR/eyVh17CzaYcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379538"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:31 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Fri, 11 Dec 2026 15:31:00 +0100
Subject: [PATCH 08/16] lib/gpgpu_fill: Pass inline data as a pointer to the
 struct
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-xe3p_lib_changes-v1-8-93a5a8f34274@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
In-Reply-To: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=4424;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=lP1mZWnNk/KUSxS6Ah2i6VsJIO7/v32SnJ3xTb7uGxw=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrHAkzSwCsXt5Tb+JHr/RTVNOYmg+Drx5IQVQh5
 dzW70cMxYeJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxwJMwAKCRAjYrKT3hD9
 19MaC/9BwVDYmhz+c4lyW+8BMDVVi3078Rx2d8W0QiG4M1aDI0K03zHaBjakfQJkOw7wc234Q8B
 ChdRUSaEq6hgcVEiOzyWSOpfbi2BgYGMBZCS4LbyBC/1qWs/HwyFXmgNNvrGTgKR8Di2v0S93KJ
 k9oEcyInfDY5BrWxSx4gj+A3fXf6TBj6I2K5vMfDoY1UBq/SjTXda/nS6t/l5883G5HBqytr/aQ
 MgFaqox1pZhuwEFOhlSs+4optbVpfweNK1QTS4iON3Lv1u3/3HYzQAPT3LISkXw6UAN8HwNHdke
 KpH2cuL6bbIGIqMo9XopyyEVjvkQcN4gzoFEfxXnf5kUnYVCsR5pDEQ2DA7dcZ/mT1ACJzhZR9U
 w8EQOyo2FkkToVeqwbuKKsv/j55O7tKiLq0hHJFvw+XynX81IW6n16AUs1X1GHMO6C9dOUwj5OL
 pCXu5m4N8xz26hRdoj7A+ww3Z4FzkxJpefEd6TZBcsdoiVM8QOb8Srh7p8nrnmEEintRU=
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

Long argument list in function call is not much readable. Replace
it to the pointer to the struct.

Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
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

