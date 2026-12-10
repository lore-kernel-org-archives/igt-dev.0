Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EDA606A688
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aEtd7wT6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6983310E0B4;
	Thu, 10 Dec 2026 14:20:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9862710EC2A
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 14:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911947; x=1828447947;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=YzUfn5tJYuNrvb1nnSFuRfwkoe6p2NQ2rAypgDgyyGY=;
 b=aEtd7wT6XmzmVlYwGURcCkzZGEG0CldZYLJygE8lSVPxn9joDFgW40bh
 SZ6iAxnl1cV0wU69tOK5zqHcytP1RRbXlk/UZH+CmMqOPHMaTt+5SqIch
 REwT6b7mBHQJiA8DU94QEU6ROKBv6ZVvFMmNB9tQlo9Pa9phQwHmHekU0
 UTm5bKfqK8G8KBtU7vq1lMjf3ow8DcgqHdUhpu2l/YQLozkeEz+WfsMn8
 RBdFetreABRIJA+PpCdtKaT7fxhViOBL74IRqZGCqnPX/+tZ2dkISj0Ok
 cet7+JYO25TDbcp+d/5WMx3he2txW+J6nx59g12kw3wPGWYnJYFrThpjR g==;
X-CSE-ConnectionGUID: GSi2J1yfRi2MV5etzaMfZw==
X-CSE-MsgGUID: MkpY9eLLSa6px2Zm1ecrYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5803182"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5803182"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:26 -0800
X-CSE-ConnectionGUID: /PYPCu1hTl60XH08MB5TSA==
X-CSE-MsgGUID: xSta7hSYRY++XqJDv8tLLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15484738"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:24 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Thu, 10 Dec 2026 15:10:22 +0100
Subject: [PATCH v2 4/8] lib/gpgpu_shader: allow to set exceptions per context
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-xe_exec_sip_xe3p-v2-4-73bd14f204a2@intel.com>
References: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
In-Reply-To: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Dominik Grzegorzek <dominik.grzegorzek@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=5559;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=DcrgXQi66OLZfZOAOuqR6YLMA25nWtC2NikJ2wk+eDQ=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrGrLOV/1gx8Ui6s4xAajBytI2BrENbVhJExG7q
 UNKblUG+h+JAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxqyzgAKCRAjYrKT3hD9
 1xG3C/4qTlYXoHb4K7SapUCVqIa/5DZ2IHIBLS8yXSE6tNCXlCU8TQEzoWRxwRu2mklySMiiy52
 AW3ZyFecBr29V9R0kHMAcxfgG05tLdgVrVGllkvVoBcRwDz+KhVmtR93s9zeKvK1H9F3oau/M3N
 ot2EFjHehu32Qxtu7FKaJrodXLk7VkZRQQHpVcxcOtM4JRMpA7BHer80y08wmiXTV2VjGW72QPc
 X6p6hDu5dQgBa0RvSooVuA2uy4G/y86pLhVViHPeKTcmt21y26rgGIOqwivUI7Kqa5zhBwvuZZ4
 D6C8sinZxlwIpMUGQ4Z/T9/YskWMs00otoDEmpmUGJhMkXIooTEdwC94QcMUT4WIeiv0mFbs05L
 8tg4J3W5VJHZ/IQbwHwGS5GQqGNXH360+Z7JDArbqxm8Lr9kXVsrXJjgBV7srzS+HSVvViA6lSW
 GlW9g2o0bh96ENHqSI8jZHPHx7grPDCXsfYlw+b07Ol1OP0XeNatTLmdsMFlppu71Vtkg=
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

From: Dominik Grzegorzek <dominik.grzegorzek@intel.com>

Since xe3p EU allows to selectively enable exceptions per
context. This is controlled via compute pipeline programming.
Expose that via gpgpu_shader.

Signed-off-by: Dominik Grzegorzek <dominik.grzegorzek@intel.com>
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_fill.c              | 4 ++--
 lib/gpgpu_shader.c            | 5 +++--
 lib/gpgpu_shader.h            | 1 +
 lib/gpu_cmds.c                | 4 ++--
 lib/gpu_cmds.h                | 2 +-
 tests/intel/xe_cw_post_sync.c | 4 ++--
 6 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/lib/gpgpu_fill.c b/lib/gpgpu_fill.c
index 2d66dd9eb177..855dd5fdc2c6 100644
--- a/lib/gpgpu_fill.c
+++ b/lib/gpgpu_fill.c
@@ -468,7 +468,7 @@ void xehp_gpgpu_fillfunc(int fd,
 	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
 		  PIPELINE_SELECT_GPGPU);
 	xehp_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, false);
+	xehp_emit_state_compute_mode(ibb, false, 0);
 	xehp_emit_state_binding_table_pool_alloc(ibb);
 	xehp_emit_cfe_state(ibb, THREADS);
 	xehp_emit_compute_walk(ibb, x, y, width, height, &idd, color);
@@ -508,7 +508,7 @@ void xe3p_gpgpu_fillfunc(int fd,
 	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
 		  PIPELINE_SELECT_GPGPU);
 	xe3p_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, false);
+	xehp_emit_state_compute_mode(ibb, false, 0);
 	xe3p_emit_fill_compute_walk2(ibb, buf->width * buf->bpp / 8, buf->height,
 				     xe_canonical_va(fd, buf->addr.offset),
 				     x, y, width, height, &idd, color);
diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 17b59c5aa04a..4f0396df3095 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -187,7 +187,7 @@ __xehp_gpgpu_execfunc(struct intel_bb *ibb,
 	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
 		     PIPELINE_SELECT_GPGPU);
 	xehp_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, shdr->vrt != VRT_DISABLED);
+	xehp_emit_state_compute_mode(ibb, shdr->vrt != VRT_DISABLED, 0);
 	xehp_emit_state_binding_table_pool_alloc(ibb);
 	xehp_emit_cfe_state(ibb, xe_query_eu_thread_count(ibb->fd, 0));
 
@@ -234,7 +234,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
 	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
 		     PIPELINE_SELECT_GPGPU);
 	xe3p_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, shdr->vrt != VRT_DISABLED);
+	xehp_emit_state_compute_mode(ibb, shdr->vrt != VRT_DISABLED, shdr->exceptions);
 
 	if (sip_offset) {
 		struct drm_i915_gem_exec_object2 *object =
@@ -339,6 +339,7 @@ struct gpgpu_shader *gpgpu_shader_create(int fd)
 	shdr->simd_size = 16;  /* Default SIMD size */
 	shdr->hw_local_id_generation = false;
 	shdr->vrt = VRT_DISABLED;
+	shdr->exceptions = 0xffff0000;
 	igt_assert(shdr->code);
 
 	return shdr;
diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
index 136d93b29897..d55bd8c364f7 100644
--- a/lib/gpgpu_shader.h
+++ b/lib/gpgpu_shader.h
@@ -33,6 +33,7 @@ struct gpgpu_shader {
 		uint32_t (*instr)[4];
 	};
 	struct igt_map *labels;
+	uint32_t exceptions;
 	bool illegal_opcode_exception_enable;
 	uint32_t num_threads_in_tg;
 	bool large_grf_mode;
diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
index db308b8e4726..4bf207202ee8 100644
--- a/lib/gpu_cmds.c
+++ b/lib/gpu_cmds.c
@@ -1014,7 +1014,7 @@ xehp_emit_cfe_state(struct intel_bb *ibb, uint32_t threads)
 }
 
 void
-xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt)
+xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt, uint32_t exceptions)
 {
 
 	uint32_t dword_length = intel_graphics_ver(ibb->devid) >= IP_VER(20, 0);
@@ -1023,7 +1023,7 @@ xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt)
 	intel_bb_out(ibb, vrt ? (0x10001) << 10 : 0); /* Enable variable number of threads */
 
 	if (dword_length)
-		intel_bb_out(ibb, 0);
+		intel_bb_out(ibb, exceptions);
 }
 
 void
diff --git a/lib/gpu_cmds.h b/lib/gpu_cmds.h
index b9895801e883..5f0b0d688d84 100644
--- a/lib/gpu_cmds.h
+++ b/lib/gpu_cmds.h
@@ -137,7 +137,7 @@ xehp_fill_interface_descriptor(struct intel_bb *ibb,
 			       struct xehp_interface_descriptor_data *idd);
 
 void
-xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt);
+xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt, uint32_t exceptions);
 
 void
 xe3p_fill_interface_descriptor(struct intel_bb *ibb,
diff --git a/tests/intel/xe_cw_post_sync.c b/tests/intel/xe_cw_post_sync.c
index 2e72247829d2..49d2c2e871b8 100644
--- a/tests/intel/xe_cw_post_sync.c
+++ b/tests/intel/xe_cw_post_sync.c
@@ -152,7 +152,7 @@ static void *thread1_fn(void *arg)
 		     PIPELINE_SELECT_GPGPU);
 
 	xe3p_emit_state_base_address(ibb);
-	xehp_emit_state_compute_mode(ibb, shader1->vrt != VRT_DISABLED);
+	xehp_emit_state_compute_mode(ibb, shader1->vrt != VRT_DISABLED, 0);
 
 	inline_data1 = intel_bb_ptr(ibb) + 4 * 32;
 	width = w_dim.x * 16;
@@ -167,7 +167,7 @@ static void *thread1_fn(void *arg)
 			 xe_canonical_va(t_data->fd, short_buf->addr.offset),
 			 short_buf, w_dim.x);
 
-	xehp_emit_state_compute_mode(ibb, shader2->vrt != VRT_DISABLED);
+	xehp_emit_state_compute_mode(ibb, shader2->vrt != VRT_DISABLED, 0);
 	inline_data2 = intel_bb_ptr(ibb) + 4 * 32;
 	xe3p_emit_compute_walk2(ibb, 0, 0, width, w_dim.y, &idd2,
 				w_dim.x * w_dim.y, NULL);

-- 
2.55.0

