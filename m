Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A7D606A333
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MMvy62/Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A8CB10E900;
	Mon, 21 Dec 2026 12:57:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA45010E92F
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 12:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797857730; x=1829393730;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=WXeQEMapr+ui3ZyT/snQF+i7offTDSa1fwT80/VPer8=;
 b=MMvy62/YydDzEBZpu5E/khyMzr9sLDd+CBp/QyZMtnZVdpXTdsZ06/Gw
 lzwGg60gajVOt4xhNJMomYkdbGyKaY4QORGuDYN/DQxVZzBguQPbTONon
 DIZuG72Os48ThA77koesAPf1gBtlt85CBeYIIM3VrSbJj6l5h49mw0nB/
 8QtNx2sHAtyAYoVe08pd+J4nGkFzkwiiyGbOl9eB+zH4c6ddWp36z6dFP
 fNyhvrk2SpQW0VH9pv2Q0Y0frqiCT399wkToR+atYPyv5zj5wMICWFq/s
 //6KU7ch0l+gI2NPTzL3NWMf0mG19nBuT91436u+HzbmSYm5BGRYLEHSH Q==;
X-CSE-ConnectionGUID: NLipPzQkT2aObsG9C6DLIQ==
X-CSE-MsgGUID: IHJSrxZ2SPidf0LOFIM3xA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947230"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6947230"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:29 -0800
X-CSE-ConnectionGUID: pAHQiYUqSpWn3OW+U1WEXQ==
X-CSE-MsgGUID: kwedjh8dR5WEMNu5CWjBog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18510231"
Received: from art-dev-395.igk.intel.com ([10.211.135.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:28 -0800
From: Jan Maslak <jan.maslak@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: zbigniew.kempczynski@intel.com,
	Jan Maslak <jan.maslak@intel.com>
Subject: [PATCH i-g-t 1/7] lib/rendercopy: Fix stencil buffer and WM_HZ_OP
 packet lengths
Date: Mon, 21 Dec 2026 13:55:07 +0100
Message-ID: <20261221125514.3986729-2-jan.maslak@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221125514.3986729-1-jan.maslak@intel.com>
References: <20261221125514.3986729-1-jan.maslak@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gen12+ expects an 8-dword 3DSTATE_STENCIL_BUFFER with SURFTYPE_NULL when
unused, and Gen12.5 expects a 6-dword 3DSTATE_WM_HZ_OP. Select those
packets instead of the 5-dword Gen9 ones, use ibb->devid consistently,
and assert that commands do not overwrite the state area.

Signed-off-by: Jan Maslak <jan.maslak@intel.com>
---
 lib/rendercopy_gen9.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/lib/rendercopy_gen9.c b/lib/rendercopy_gen9.c
index d3f793fcc3..51d28588f7 100644
--- a/lib/rendercopy_gen9.c
+++ b/lib/rendercopy_gen9.c
@@ -933,8 +933,10 @@ gen9_emit_ds(struct intel_bb *ibb) {
 
 static void
 gen8_emit_wm_hz_op(struct intel_bb *ibb) {
-	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20) {
+	if (intel_gen(ibb->devid) >= 20) {
 		igt_genxml_emit(ibb, GFX20_3DSTATE_WM_HZ_OP, hz) { }
+	} else if (intel_graphics_ver(ibb->devid) >= IP_VER(12, 50)) {
+		igt_genxml_emit(ibb, GFX125_3DSTATE_WM_HZ_OP, hz) { }
 	} else {
 		igt_genxml_emit(ibb, GFX9_3DSTATE_WM_HZ_OP, hz) { }
 	}
@@ -996,7 +998,7 @@ gen8_emit_ps(struct intel_bb *ibb, uint32_t kernel, bool fast_clear) {
 		cps.MOCS = intel_get_wb_mocs(ibb->fd);
 	}
 
-	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20) {
+	if (intel_gen(ibb->devid) >= 20) {
 		igt_genxml_emit(ibb, GFX20_3DSTATE_PS, ps) {
 			ps.KernelStartPointer0 = kernel;
 			ps.Kernel0Enable = true;
@@ -1024,7 +1026,7 @@ gen8_emit_ps(struct intel_bb *ibb, uint32_t kernel, bool fast_clear) {
 		blend.HasWriteableRT = true;
 	}
 
-	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20) {
+	if (intel_gen(ibb->devid) >= 20) {
 		igt_genxml_emit(ibb, GFX20_3DSTATE_PS_EXTRA, extra) {
 			extra.PixelShaderValid = true;
 		}
@@ -1047,7 +1049,7 @@ gen9_emit_depth(struct intel_bb *ibb)
 		igt_genxml_emit(ibb, GFX20_3DSTATE_DEPTH_BUFFER, db) {
 			db.MOCS = mocs;
 		}
-	} else if (HAS_4TILE(ibb->devid)) {
+	} else if (intel_graphics_ver(ibb->devid) >= IP_VER(12, 50)) {
 		igt_genxml_emit(ibb, GFX125_3DSTATE_DEPTH_BUFFER, db) {
 			db.MOCS = mocs;
 		}
@@ -1061,14 +1063,21 @@ gen9_emit_depth(struct intel_bb *ibb)
 		hdb.MOCS = mocs;
 	}
 
-	igt_genxml_emit(ibb, GFX9_3DSTATE_STENCIL_BUFFER, sb) {
-		sb.MOCS = mocs;
+	if (intel_gen(ibb->devid) >= 12) {
+		igt_genxml_emit(ibb, GFX12_3DSTATE_STENCIL_BUFFER, sb) {
+			sb.SurfaceType = GFX12_SURFTYPE_NULL;
+			sb.MOCS = mocs;
+		}
+	} else {
+		igt_genxml_emit(ibb, GFX9_3DSTATE_STENCIL_BUFFER, sb) {
+			sb.MOCS = mocs;
+		}
 	}
 }
 
 static void
 gen7_emit_clear(struct intel_bb *ibb) {
-	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20)
+	if (intel_gen(ibb->devid) >= 20)
 		return;
 
 	igt_genxml_emit(ibb, GFX9_3DSTATE_CLEAR_PARAMS, cp) {
@@ -1079,7 +1088,7 @@ gen7_emit_clear(struct intel_bb *ibb) {
 static void
 gen6_emit_drawing_rectangle(struct intel_bb *ibb, const struct intel_buf *dst)
 {
-	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20) {
+	if (intel_gen(ibb->devid) >= 20) {
 		igt_genxml_emit(ibb, GFX20_3DSTATE_DRAWING_RECTANGLE_FAST, dr) {
 			dr.ClippedDrawingRectangleXMax = intel_buf_width(dst) - 1;
 			dr.ClippedDrawingRectangleYMax = intel_buf_height(dst) - 1;
@@ -1338,6 +1347,7 @@ void _gen9_render_op(struct intel_bb *ibb,
 		gen12_emit_pxp_state(ibb, false, pxp_scratch_offset);
 
 	intel_bb_emit_bbe(ibb);
+	igt_assert_lte(intel_bb_offset(ibb), (uint32_t)BATCH_STATE_SPLIT);
 	intel_bb_exec(ibb, intel_bb_offset(ibb),
 		      I915_EXEC_RENDER | I915_EXEC_NO_RELOC, false);
 	dump_batch(ibb);
-- 
2.43.0

