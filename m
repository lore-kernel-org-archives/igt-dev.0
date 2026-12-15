Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79057606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ir/U55cd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3035011202A;
	Tue, 15 Dec 2026 15:49:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 849E810ED2A
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349637; x=1828885637;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=J6ivpgXvG3lpmpLCUEwUWDPmlxRtmXI07hGCvZFENbY=;
 b=ir/U55cdi30CWC7MpLmh9YlA4hhDp1vvMlLY1xMVrdY0Fhw6dRAqix4a
 QnEF3J0ahJ9YT+c47vcSmX6bip9vpEBolnM0Au88AktpLqjOO9BCbjADc
 bTD49gzKcIXxh47CRjDwbzkCnq4/TsvpN3HIuTCCgkCX6RX4m13bIAqRB
 YMNUG2DHqwYaTt8RUXTeKjJL8eeL5HVxjXS372WIGcgslkRdbKFMCure0
 5/ddfuKTHuMJqSTj52SpeT6pC7DhxHHqyI57dIhZFWN2hCoDCNYrhwEc1
 ZCZTLPnhqww/3jysUQt6gcc+yPYsI9c3iVc+06uYNwkZ4Zj/x4lMCepk0 Q==;
X-CSE-ConnectionGUID: 3Xw88Q5kTgeSI+CWVyRs7Q==
X-CSE-MsgGUID: cDCGiBsDS9i5cnn8yZZsfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663522"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663522"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:16 -0800
X-CSE-ConnectionGUID: zPgJcZkxQPieyESv1q/cWQ==
X-CSE-MsgGUID: B/PWXHz6TNK6sV7sew6WZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970146"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:16 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:09 +0100
Subject: [PATCH v2 03/17] lib/gpu_cmds: pass shader to
 xehp_emit_state_compute_mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-3-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=4982;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=J6ivpgXvG3lpmpLCUEwUWDPmlxRtmXI07hGCvZFENbY=;
 b=kA0DAAoBI2Kyk94Q/dcByyZiAGshYIWjw5oDhEmGK65GTjYT4y+Xgeh4vrt8bJ8Rx5myRzAjW
 IkBswQAAQoAHRYhBPyoRDE03b9d4X8DTSNispPeEP3XBQJrIWCFAAoJECNispPeEP3XqrQMAJXg
 8gY46oLylXYsvMr7DftBx+uyGbo8Z9DyqghfOVf66O0j8uYr/RuARXAXsYVJbl3igNbP6c5FYM1
 M7CgHwfTGOeS/OrRbCiol+ItVlIj2FEnk0eAUmBf8LzG0hIvLFjH25r4fC9gmFm5/qjVqO3y7Zo
 J/Qaang0CuF9oamWOjOnJPEN3gTrIIR/GAppAwSc/E7NN33rwR5t7SfsbgmCjKBwGRmRh7I73Jy
 b9yOGPS+v9EHZOT3LS8hFrmqTLbRc2SE8j8tMd45jTNGdw6T87AB8Wud5UCt4tl9n41xXtXYN0V
 fzwUCLn4hyQy7KemlYmQznlHdxaXlaED6SF9Gky4Y5K9Dfbg3CzI9T0+taBH95py84dnuW6JLpi
 X+uAFCawpa/KI0s1rEexpPTDNZdcQOiz9lo7kk+bVDBp9AydHs6jLPrgDkm56CNNdBAnKE/qxi4
 2L/n6lt2HkDj+uxiIklWRXQ8CwPXnJiSNwxaZBQbbNIqPFerYVQ0TDM6SDQg==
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

xehp_emit_state_compute_mode already uses two fields from the shader.
In the future it will require more. Passing shader as the argument will
allow to avoid constant refactoring and args inflation.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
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

