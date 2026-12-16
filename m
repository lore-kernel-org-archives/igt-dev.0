Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00E4606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iby4IerB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 944111126C6;
	Wed, 16 Dec 2026 10:16:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 399C01126EF
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416067; x=1828952067;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=zJEqPkgaVLK+zMIiMUjE1gzFR2+Mc/U9nv0BKPScK8g=;
 b=iby4IerBKxBcgcFIySzPibQ/4jcVUR4qOxye/ZNakv8ZHjdoFQUENLHh
 B018Szr/KRsPu1MUuycGu8RZMhgw9ZmB6l26q6wgknacCsY6Oa2oIfVlN
 EKQephL0SQLGkxlkk7fE8Jr+d/krQllC+OiivuMl5YdgYlTzt3kQHdAz8
 /xPgM4QzEDtR0ZKrIZnw3Ye+QkMQMB2ajI2ryDAsh8KXB2Hzpo4TyBgle
 zlslMLpOdphzx+d8z1CqKcCssegJ8DkXCTG6kPSZtigOCYCnYfyafITBQ
 M5Z+HcH8FemPGkhpyOGdZGkPMCVA19pG7FNxITOhEb1fgB+E76cFTIy1m w==;
X-CSE-ConnectionGUID: rAthiSWOSGCt/byjW4+p9g==
X-CSE-MsgGUID: pV1fc1FrQPyxDdvHt4SssA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422188"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422188"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:26 -0800
X-CSE-ConnectionGUID: h9Np9HAmTRy9pEg+ReKDEg==
X-CSE-MsgGUID: kUYAlnHLRuqpDpRjqtbzaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097036"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:24 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:01 +0100
Subject: [PATCH v3 02/17] lib/gpu_cmds: pass shader to
 xe*_fill_interface_descriptor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-xe3p_lib_changes-v3-2-3d40ec2f4e17@intel.com>
References: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
In-Reply-To: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=6030;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=32+lrq8vCsb+shU2GPcw/exyB5FWDLj0tT8GGMlnma0=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQDAJ7R5+hbTExeiB04ocm2koP9SXyyizBJU
 OKX6v8Il3iJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkAwAKCRAjYrKT3hD9
 1zvGC/0RP9/rABxYiVKFAVtlTj6K3HQ9BSa0aIQNfmWQoBwmHllqy6Ih++7y1I6AQ9ao66ZF+Ky
 bAaRYzY6kEBe9+QNDN0lsfdfXufbcSGoam6Dnp6g3lPFGUgeW8d7kFpNLv1yiOSWQCvxIMund2t
 X4D6xZcsMe9/x5mI7Gi/NIYJ8EGyKDop7ndQRNZdqEoapyuXYYM4bZNtgei7HkayXlZZBoI0TG+
 gQBdfGVQV7Np7RWCdJ15mlCzFNc26/p0EW989/azxf0NxVTHKIh/cWHJWblO93ChN7HQ0Jv2scM
 WAkoYlO5lygPoNOrl48QmX6XrtWQRyOrlLk4OHvWzLD+ZCTThq5kACO/z4khUsXVixnZJa7c4+Q
 FfPmJ6HRUYe25P8iDUvU8eIsc2g4AeE+Q1OepzZ4o/TqtsOcsXcVvspZlw2WvDW1dMA4qrcPOQX
 t11lpobx/M4W1zRhuS+gMKXWe/BVud7X3LKZvrtSjRc9aY+XVxyTN/hOSobJcwCX5wCt0=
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe*_fill_interface_descriptor uses already multiple fields from
gpgpu_shader and will use more in the future.
Passing the shader as an argument will allow avoid:
- extending argument list of the function every time new setting is added,
- using workarounds, like patching interface descriptor later.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_fill.c              |  6 ++----
 lib/gpgpu_shader.c            |  6 ++----
 lib/gpu_cmds.c                | 15 +++++----------
 lib/gpu_cmds.h                |  9 ++++-----
 tests/intel/xe_cw_post_sync.c |  6 ++----
 5 files changed, 15 insertions(+), 27 deletions(-)

diff --git a/lib/gpgpu_fill.c b/lib/gpgpu_fill.c
index 855dd5fdc2c6..ccc3754f4052 100644
--- a/lib/gpgpu_fill.c
+++ b/lib/gpgpu_fill.c
@@ -458,8 +458,7 @@ void xehp_gpgpu_fillfunc(int fd,
 	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
 
 	kernel = __xehp_gpgpu_kernel(fd, buf);
-	xehp_fill_interface_descriptor(ibb, buf, kernel->instr,
-				       kernel->size * 4, &idd);
+	xehp_fill_interface_descriptor(ibb, buf, kernel, &idd);
 	gpgpu_shader_destroy(kernel);
 
 	intel_bb_ptr_set(ibb, 0);
@@ -498,8 +497,7 @@ void xe3p_gpgpu_fillfunc(int fd,
 	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
 
 	kernel = __xe3p_gpgpu_kernel(fd);
-	xe3p_fill_interface_descriptor(ibb, buf, kernel->instr,
-				       kernel->size * 4, &idd);
+	xe3p_fill_interface_descriptor(ibb, kernel, &idd);
 	gpgpu_shader_destroy(kernel);
 
 	intel_bb_ptr_set(ibb, 0);
diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index c0f7214e4874..a86d62dc456f 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -168,8 +168,7 @@ __xehp_gpgpu_execfunc(struct intel_bb *ibb,
 
 	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
 
-	xehp_fill_interface_descriptor(ibb, target, shdr->instr,
-				       4 * shdr->size, &idd);
+	xehp_fill_interface_descriptor(ibb, target, shdr, &idd);
 	idd.desc2.illegal_opcode_exception_enable = shdr->illegal_opcode_exception_enable;
 	idd.desc5.num_threads_in_tg = shdr->num_threads_in_tg;
 
@@ -221,8 +220,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
 
 	intel_bb_add_intel_buf(ibb, target, true);
 	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
-	xe3p_fill_interface_descriptor(ibb, target, shdr->instr,
-				       4 * shdr->size, &idd);
+	xe3p_fill_interface_descriptor(ibb, shdr, &idd);
 	idd.dw02.illegal_opcode_exception_enable = shdr->illegal_opcode_exception_enable;
 	if (sip && sip->size)
 		sip_offset = fill_sip(ibb, sip->instr, 4 * sip->size);
diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
index 4bf207202ee8..cc2ded19215d 100644
--- a/lib/gpu_cmds.c
+++ b/lib/gpu_cmds.c
@@ -22,6 +22,7 @@
  *
  */
 
+#include "gpgpu_shader.h"
 #include "gpu_cmds.h"
 #include "intel_mocs.h"
 #include "xe/xe_util.h"
@@ -880,20 +881,16 @@ void xelp_emit_vfe_state(struct intel_bb *ibb, uint32_t threads,
 			      curbe_size, legacy_mode);
 }
 
-/*
- * XEHP
- */
 void
 xehp_fill_interface_descriptor(struct intel_bb *ibb,
 			       struct intel_buf *dst,
-			       const uint32_t kernel[][4],
-			       size_t size,
+			       const struct gpgpu_shader *shdr,
 			       struct xehp_interface_descriptor_data *idd)
 {
 	uint32_t binding_table_offset, kernel_offset;
 
 	binding_table_offset = fill_binding_table(ibb, dst);
-	kernel_offset = gen7_fill_kernel(ibb, kernel, size);
+	kernel_offset = gen7_fill_kernel(ibb, shdr->instr, 4 * shdr->size);
 
 	memset(idd, 0, sizeof(*idd));
 	idd->desc0.kernel_start_pointer = (kernel_offset >> 6);
@@ -912,14 +909,12 @@ xehp_fill_interface_descriptor(struct intel_bb *ibb,
 
 void
 xe3p_fill_interface_descriptor(struct intel_bb *ibb,
-			       struct intel_buf *dst,
-			       const uint32_t kernel[][4],
-			       size_t size,
+			       const struct gpgpu_shader *shdr,
 			       struct xe3p_interface_descriptor_data *idd)
 {
 	uint64_t kernel_offset;
 
-	kernel_offset = gen7_fill_kernel(ibb, kernel, size);
+	kernel_offset = gen7_fill_kernel(ibb, shdr->instr, 4 * shdr->size);
 	kernel_offset += ibb->batch_offset;
 	kernel_offset = xe_canonical_va(ibb->fd, kernel_offset);
 
diff --git a/lib/gpu_cmds.h b/lib/gpu_cmds.h
index 5f0b0d688d84..ddfe0da656cc 100644
--- a/lib/gpu_cmds.h
+++ b/lib/gpu_cmds.h
@@ -39,6 +39,8 @@
 #include "intel_bufops.h"
 #include <assert.h>
 
+struct gpgpu_shader;
+
 struct xe3p_cw2_interrupt_data {
 	uint32_t post_sync_op;
 	uint64_t post_sync_addr;
@@ -132,8 +134,7 @@ gen7_emit_media_objects(struct intel_bb *ibb,
 void
 xehp_fill_interface_descriptor(struct intel_bb *ibb,
 			       struct intel_buf *dst,
-			       const uint32_t kernel[][4],
-			       size_t size,
+			       const struct gpgpu_shader *shdr,
 			       struct xehp_interface_descriptor_data *idd);
 
 void
@@ -141,9 +142,7 @@ xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt, uint32_t exceptions
 
 void
 xe3p_fill_interface_descriptor(struct intel_bb *ibb,
-			       struct intel_buf *dst,
-			       const uint32_t kernel[][4],
-			       size_t size,
+			       const struct gpgpu_shader *shdr,
 			       struct xe3p_interface_descriptor_data *idd);
 
 void
diff --git a/tests/intel/xe_cw_post_sync.c b/tests/intel/xe_cw_post_sync.c
index 49d2c2e871b8..b679b0f29d57 100644
--- a/tests/intel/xe_cw_post_sync.c
+++ b/tests/intel/xe_cw_post_sync.c
@@ -142,10 +142,8 @@ static void *thread1_fn(void *arg)
 
 	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
 
-	xe3p_fill_interface_descriptor(ibb, short_buf, shader1->instr,
-				       4 * shader1->size, &idd1);
-	xe3p_fill_interface_descriptor(ibb, poll_buf, shader2->instr,
-				       4 * shader2->size, &idd2);
+	xe3p_fill_interface_descriptor(ibb, shader1, &idd1);
+	xe3p_fill_interface_descriptor(ibb, shader2, &idd2);
 
 	intel_bb_ptr_set(ibb, 0);
 	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |

-- 
2.55.0

