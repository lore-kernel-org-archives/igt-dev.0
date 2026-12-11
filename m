Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF7C606A680
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cmvksWfe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 354C8113450;
	Fri, 11 Dec 2026 14:36:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38A81113435
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999646; x=1828535646;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=eiEauagLcUwSQZCKM322k78secKYhGiTtc8Kaf+OdGs=;
 b=cmvksWfeN1X8l2DAuW+Q30opV8rDqL+SW2YdV60ReziVqSw+iIqBvJFi
 xz/0eKFAlI99/jYc4IdfgZUiyAnemFpREPYyyccF84nz4IgC4es/xHTyy
 yvlMGmar4wLur06ewAWMzj9E8eirWcSJ4KGz41rST5WKWHoBwFkV6kTFP
 cnnKfUBpsZcAs6CU51QS2U7Rn2I4TdI3Pp3bkIbXgpfUsz+IQTJpfp84j
 IfCXHjLIs2jqkNkxxKHAKQjQzrZZ9AxmoGz6y0a0jGSNR1VMBXS154TBA
 g9AOciQ+A5w8JGxITyROXAcUSfxMiQhF9psPnAhileEluPjfBybgX+XTG A==;
X-CSE-ConnectionGUID: WoJ5L68HSaOyxvesqETdDQ==
X-CSE-MsgGUID: 0y+wONWcTSKTBBuKDwzv6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899695"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899695"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:25 -0800
X-CSE-ConnectionGUID: Xp7OykI5QTGrb+fEuUuwJw==
X-CSE-MsgGUID: GCIiMkWVRUGqkVh8R7KOCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379505"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:23 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Fri, 11 Dec 2026 15:30:55 +0100
Subject: [PATCH 03/16] lib/gpu_cmds: pass shader to
 xehp_emit_state_compute_mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-xe3p_lib_changes-v1-3-93a5a8f34274@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
In-Reply-To: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=4913;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=FCGHJR15puw7pEg4JOa7ex0JlNdX1z4qhhMhitpYsZk=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrHAkxOhjEoQXs+dmeTrHyCPRJmYRfUdI56zfId
 2ly9aNbRsuJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxwJMQAKCRAjYrKT3hD9
 19a8C/47BqTlg+VAKCJ7V20SgaWSJ/4ShRPkOSAbxduNE8cRqQl1ayc1/kJcjqFlNYpsTVzcRd6
 wFG9WoCcD4XpNcjerIOh70PC3G29vrmfkC0LxKr0d7wqwDhqFBFmnXhRdwNzboObRBj/Y2tAFy9
 DSSuxowAydfgtEUlwURUHlCyVyi7I1Vv3EKpDU4RqxIEPxK82FoumpxINorrjbCekDgKtx66+ln
 v8Uep2O+O7UObZ6IZgEKQRQQY1SdEP3BKL54QGLTGr1nQfxw6cR9HNr6FgDNOo8qkUeldaM5Qn+
 XHuSBFh2twSJRXzU+gZsetOVGQX+ya9Ewd/e8oe4AfRMn0FSBbUSKq0ZCgIO4G09ysmpI/sSEDQ
 CyoW6I3l1c6aSewMBJ79oUXTEaFklPCJO0JPvmgbzGYhO3cNaT3cG4lNf+kEJ076OpmoefbKuYJ
 WQrBG1M5+R8MpddLdj8pWlKy17zNCxzWOD9MypKpy5NMLc8L65e3w/Oa3P88c25RZGW5A=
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

xehp_emit_state_compute_mode already uses two fields from the shader.
In the future it will require more. Passing shader as the argument will
allow to avoid constant refactoring and args inflation.

Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_fill.c              |  4 ++--
 lib/gpgpu_shader.c            |  4 ++--
 lib/gpu_cmds.c                | 10 +++++-----
 lib/gpu_cmds.h                |  2 +-
 tests/intel/xe_cw_post_sync.c |  4 ++--
 5 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/lib/gpgpu_fill.c b/lib/gpgpu_fill.c
index ccc3754f4052..d5e6f6a999df 100644
--- a/lib/gpgpu_fill.c
+++ b/lib/gpgpu_fill.c
@@ -467,7 +467,7 @@ void xehp_gpgpu_fillfunc(int fd,
 	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
 		  PIPELINE_SELECT_GPGPU);
 	xehp_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, false, 0);
+	xehp_emit_state_compute_mode(ibb, kernel);
 	xehp_emit_state_binding_table_pool_alloc(ibb);
 	xehp_emit_cfe_state(ibb, THREADS);
 	xehp_emit_compute_walk(ibb, x, y, width, height, &idd, color);
@@ -506,7 +506,7 @@ void xe3p_gpgpu_fillfunc(int fd,
 	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
 		  PIPELINE_SELECT_GPGPU);
 	xe3p_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, false, 0);
+	xehp_emit_state_compute_mode(ibb, kernel);
 	xe3p_emit_fill_compute_walk2(ibb, buf->width * buf->bpp / 8, buf->height,
 				     xe_canonical_va(fd, buf->addr.offset),
 				     x, y, width, height, &idd, color);
diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index a86d62dc456f..b5c219eeb5ba 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -186,7 +186,7 @@ __xehp_gpgpu_execfunc(struct intel_bb *ibb,
 	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
 		     PIPELINE_SELECT_GPGPU);
 	xehp_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, shdr->vrt != VRT_DISABLED, 0);
+	xehp_emit_state_compute_mode(ibb, shdr);
 	xehp_emit_state_binding_table_pool_alloc(ibb);
 	xehp_emit_cfe_state(ibb, xe_query_eu_thread_count(ibb->fd, 0));
 
@@ -232,7 +232,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
 	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
 		     PIPELINE_SELECT_GPGPU);
 	xe3p_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, shdr->vrt != VRT_DISABLED, shdr->exceptions);
+	xehp_emit_state_compute_mode(ibb, shdr);
 
 	if (sip_offset) {
 		struct drm_i915_gem_exec_object2 *object =
diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
index cc2ded19215d..86f58ca5fe20 100644
--- a/lib/gpu_cmds.c
+++ b/lib/gpu_cmds.c
@@ -1008,17 +1008,17 @@ xehp_emit_cfe_state(struct intel_bb *ibb, uint32_t threads)
 	intel_bb_out(ibb, 0);
 }
 
-void
-xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt, uint32_t exceptions)
+void xehp_emit_state_compute_mode(struct intel_bb *ibb, struct gpgpu_shader *shdr)
 {
-
 	uint32_t dword_length = intel_graphics_ver(ibb->devid) >= IP_VER(20, 0);
 
 	intel_bb_out(ibb, XEHP_STATE_COMPUTE_MODE | dword_length);
-	intel_bb_out(ibb, vrt ? (0x10001) << 10 : 0); /* Enable variable number of threads */
+	intel_bb_out(ibb, (shdr->vrt != VRT_DISABLED)
+				? (0x10001 << 10) /* Enable variable number of threads */
+				: 0);
 
 	if (dword_length)
-		intel_bb_out(ibb, exceptions);
+		intel_bb_out(ibb, shdr->exceptions);
 }
 
 void
diff --git a/lib/gpu_cmds.h b/lib/gpu_cmds.h
index ddfe0da656cc..5737dd4bc77a 100644
--- a/lib/gpu_cmds.h
+++ b/lib/gpu_cmds.h
@@ -138,7 +138,7 @@ xehp_fill_interface_descriptor(struct intel_bb *ibb,
 			       struct xehp_interface_descriptor_data *idd);
 
 void
-xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt, uint32_t exceptions);
+xehp_emit_state_compute_mode(struct intel_bb *ibb, struct gpgpu_shader *shdr);
 
 void
 xe3p_fill_interface_descriptor(struct intel_bb *ibb,
diff --git a/tests/intel/xe_cw_post_sync.c b/tests/intel/xe_cw_post_sync.c
index b679b0f29d57..bcd0ed6e3dfa 100644
--- a/tests/intel/xe_cw_post_sync.c
+++ b/tests/intel/xe_cw_post_sync.c
@@ -150,7 +150,7 @@ static void *thread1_fn(void *arg)
 		     PIPELINE_SELECT_GPGPU);
 
 	xe3p_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, shader1->vrt != VRT_DISABLED, 0);
+	xehp_emit_state_compute_mode(ibb, shader1);
 
 	inline_data1 = intel_bb_ptr(ibb) + 4 * 32;
 	width = w_dim.x * 16;
@@ -165,7 +165,7 @@ static void *thread1_fn(void *arg)
 			 xe_canonical_va(t_data->fd, short_buf->addr.offset),
 			 short_buf, w_dim.x);
 
-	xehp_emit_state_compute_mode(ibb, shader2->vrt != VRT_DISABLED, 0);
+	xehp_emit_state_compute_mode(ibb, shader2);
 	inline_data2 = intel_bb_ptr(ibb) + 4 * 32;
 	xe3p_emit_compute_walk2(ibb, 0, 0, width, w_dim.y, &idd2,
 				w_dim.x * w_dim.y, NULL);

-- 
2.55.0

