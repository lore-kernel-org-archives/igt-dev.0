Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A6E606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 13:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f6e9c9MR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48D0610F5EE;
	Mon, 21 Dec 2026 13:03:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 784D510E95A
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 12:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797857739; x=1829393739;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=XYy4HSsaPZD+2gaTOc1P56vMW2ZJ7lCbJDiLlONtIXI=;
 b=f6e9c9MRLVy/73ymiG/vdMogN6W06x9vKRcjQI/yXB8L63oBVumDEJZr
 TOVExUqAPmXwxkWQ+cEIqEEE8OXhw5RVAPz2uZ1qbQC8KOxL+SAxVfGt+
 U0VmEEACiMndLySl4MGRbPTxLaMsU8rnyZxbPLnL23tvW/hCIR3EhMq3C
 ip9eRFHtC010a/fF0bUtrgoVJmsnJpSXcseq7SFIoETwC79fPJexc7pzg
 2/jucITpYqgUbx97e7Tikye3A0Uf9VuGg5c9U7VsYmP06/Q5Yd3im1p44
 TrqrTKRX2DqJEO/3R1aT28WvQWe9mUyQPcDwDJrvXDdYxu9+X34Qvl6hk A==;
X-CSE-ConnectionGUID: VhPwn7i2QXurIfKk7prnsg==
X-CSE-MsgGUID: IPJDPls/SsiSLAhnrlu7kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947255"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6947255"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:35 -0800
X-CSE-ConnectionGUID: KjntzG8CQry9AFilQnhcuw==
X-CSE-MsgGUID: 7a839hy5TgmDcSIj0iOg1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18510288"
Received: from art-dev-395.igk.intel.com ([10.211.135.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:34 -0800
From: Jan Maslak <jan.maslak@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: zbigniew.kempczynski@intel.com,
	Jan Maslak <jan.maslak@intel.com>
Subject: [PATCH i-g-t 6/7] lib/intel/genxml: Verify instruction length on emit
Date: Mon, 21 Dec 2026 13:55:12 +0100
Message-ID: <20261221125514.3986729-7-jan.maslak@intel.com>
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

Check batch headroom before packing and verify emitted command lengths
against ibb->devid in igt_genxml_emit(). Add igt_genxml_emit_unchecked()
for tests that intentionally emit malformed commands.

Variable-length commands cannot be checked until their inline payload is
appended. Add a scoped igt_genxml_emit_var() block (paired with
igt_genxml_emit_state()) that reserves the header on entry, then packs
and verifies the total emitted dword count on block exit, and switch
rendercopy_gen9.c vertex setup to use it.

Signed-off-by: Jan Maslak <jan.maslak@intel.com>
---
 lib/intel/genxml/igt_genxml.h | 111 +++++++++++++++++++++++++++----
 lib/rendercopy_gen9.c         | 119 +++++++++++++++-------------------
 2 files changed, 151 insertions(+), 79 deletions(-)

diff --git a/lib/intel/genxml/igt_genxml.h b/lib/intel/genxml/igt_genxml.h
index c72d870848..209747d9c9 100644
--- a/lib/intel/genxml/igt_genxml.h
+++ b/lib/intel/genxml/igt_genxml.h
@@ -19,30 +19,119 @@
 #include "intel_batchbuffer.h"
 #include "intel_bufops.h"
 #include "igt_genxml_defs.h"
+#include "igt_genxml_verify.h"
+
+static inline void *
+igt_genxml_reserve_bytes(struct intel_bb *ibb, uint32_t bytes)
+{
+	uint32_t offset = intel_bb_offset(ibb);
+
+	igt_assert_lte_u32(offset, ibb->usable_size);
+	igt_assert_lte_u32(bytes, ibb->usable_size - offset);
+	intel_bb_ptr_add(ibb, bytes);
+
+	return (uint8_t *)ibb->batch + offset;
+}
+
+static inline uint32_t
+igt_genxml_dwords_since(const struct intel_bb *ibb, const void *start_ptr)
+{
+	const uint8_t *base = (const uint8_t *)ibb->batch;
+	const uint8_t *start_p = (const uint8_t *)start_ptr;
+	const uint8_t *end_p = (const uint8_t *)ibb->ptr;
+	uint32_t start, end;
+
+	igt_assert(start_p >= base && end_p >= base);
+	start = (uint32_t)(start_p - base);
+	end = (uint32_t)(end_p - base);
+
+	igt_assert_eq_u32(start & 3u, 0u);
+	igt_assert_eq_u32(end & 3u, 0u);
+	igt_assert_lt_u32(start, end);
+	igt_assert_lte_u32(end, ibb->usable_size);
+
+	return (end - start) / sizeof(uint32_t);
+}
+
+#define __igt_genxml_emit_base(ibb, cmd, bytes, check_expr, name, ...)     \
+	for (struct cmd name = { __VA_ARGS__ },                            \
+	     *_dst = (struct cmd *)intel_bb_ptr(ibb);                      \
+	     __builtin_expect(_dst != NULL, 1);                            \
+	     ({                                                            \
+		     _dst = (struct cmd *)igt_genxml_reserve_bytes((ibb),  \
+								   (bytes)); \
+		     cmd##_pack((ibb), (void *)_dst, &name);               \
+		     check_expr;                                           \
+		     _dst = NULL;                                          \
+	     }))
 
 /*
  * igt_genxml_emit - emit a fixed-length GPU command into the batch.
  *
+ * Checks batch headroom before packing, advances the pointer by
+ * cmd##_length dwords, and verifies the command against ibb->devid.
+ */
+#define igt_genxml_emit(ibb, cmd, name)                                    \
+	__igt_genxml_emit_base(ibb, cmd, cmd##_length * sizeof(uint32_t),  \
+			       igt_genxml_check_emit((ibb)->devid,         \
+						     cmd##_cmd_id, #cmd,   \
+						     cmd##_length_mask,    \
+						     cmd##_length_bias,    \
+						     cmd##_length,         \
+						     *(const uint32_t *)_dst, \
+						     __FILE__, __LINE__),  \
+			       name, cmd##_header)
+
+/*
+ * igt_genxml_emit_unchecked - emit a fixed-length GPU command without
+ * target-generation length verification (for intentional negative tests).
+ */
+#define igt_genxml_emit_unchecked(ibb, cmd, name)                          \
+	__igt_genxml_emit_base(ibb, cmd, cmd##_length * sizeof(uint32_t),  \
+			       (void)0, name, cmd##_header)
+
+/*
+ * igt_genxml_emit_var - emit a variable-length GPU command and its inline
+ * payload as a single scoped block.
+ *
  * Usage:
- *   igt_genxml_emit(ibb, GFX9_3DSTATE_CLIP, clip) {
- *       clip.MaximumVPIndex = 0;
+ *   igt_genxml_emit_var(ibb, GFX9_3DSTATE_VERTEX_ELEMENTS, ves) {
+ *       ves.DWordLength = 3 * GFX9_VERTEX_ELEMENT_STATE_length - 1;
+ *       igt_genxml_emit_state(ibb, GFX9_VERTEX_ELEMENT_STATE, ve0) { ... }
  *       ...
  *   }
  *
- * The struct is zero-initialised with the default header fields, packed
- * into the batch at the current pointer, and the pointer is advanced by
- * cmd##_length dwords.
+ * Reserves cmd##_header_length dwords on entry so payload states appended
+ * inside the block follow immediately after the header. On block exit, packs
+ * the header into the reserved space and verifies that the actual emitted
+ * dword count matches DW0 and ibb->devid's length/stride rules.
+ *
+ * As with igt_genxml_emit(), do not exit the block early via break/return/goto.
  */
-#define igt_genxml_emit(ibb, cmd, name)                                    \
+#define igt_genxml_emit_var(ibb, cmd, name)                                \
 	for (struct cmd name = { cmd##_header },                           \
-	     *_dst = (struct cmd *)intel_bb_ptr(ibb);                      \
-	     __builtin_expect(_dst != NULL, 1);                            \
+	     *_var_dst = (struct cmd *)igt_genxml_reserve_bytes(           \
+		     (ibb), cmd##_header_length * sizeof(uint32_t));       \
+	     __builtin_expect(_var_dst != NULL, 1);                        \
 	     ({                                                            \
-		     cmd##_pack((ibb), (void *)_dst, &name);               \
-		     intel_bb_ptr_add((ibb), cmd##_length * 4);            \
-		     _dst = NULL;                                          \
+		     uint32_t _var_dw = igt_genxml_dwords_since((ibb),     \
+								_var_dst); \
+		     cmd##_pack((ibb), (void *)_var_dst, &name);           \
+		     igt_genxml_check_emit((ibb)->devid, cmd##_cmd_id,     \
+					   #cmd, cmd##_length_mask,        \
+					   cmd##_length_bias, _var_dw,     \
+					   *(const uint32_t *)_var_dst,    \
+					   __FILE__, __LINE__);            \
+		     _var_dst = NULL;                                      \
 	     }))
 
+/*
+ * igt_genxml_emit_state - append a zero-initialised inline state entry.
+ */
+#define igt_genxml_emit_state(ibb, cmd, name)                              \
+	__igt_genxml_emit_base(ibb, cmd, cmd##_length * sizeof(uint32_t),  \
+			       (void)0, name, 0)
+
 /*
  * igt_genxml_pack_state - pack a state object at an arbitrary location.
  *
diff --git a/lib/rendercopy_gen9.c b/lib/rendercopy_gen9.c
index 7e97d532a8..25402f8c15 100644
--- a/lib/rendercopy_gen9.c
+++ b/lib/rendercopy_gen9.c
@@ -582,62 +582,51 @@ gen7_fill_vertex_buffer_data(struct intel_bb *ibb,
  */
 static void
 gen6_emit_vertex_elements(struct intel_bb *ibb) {
-	void *ve_ptr;
-
 	/*
 	 * The VUE layout
 	 *    dword 0-3: pad (0, 0, 0. 0)
 	 *    dword 4-7: position (x, y, 0, 1.0),
 	 *    dword 8-11: texture coordinate 0 (u0, v0, 0, 1.0)
 	 */
-	{
-		struct GFX9_3DSTATE_VERTEX_ELEMENTS ves = { GFX9_3DSTATE_VERTEX_ELEMENTS_header };
+	igt_genxml_emit_var(ibb, GFX9_3DSTATE_VERTEX_ELEMENTS, ves) {
 		ves.DWordLength = 3 * GFX9_VERTEX_ELEMENT_STATE_length - 1;
-		GFX9_3DSTATE_VERTEX_ELEMENTS_pack(ibb, intel_bb_ptr(ibb), &ves);
-		intel_bb_ptr_add(ibb, 4);
-	}
 
-	/* Element state 0. These are 4 dwords of 0 required for the VUE format. */
-	ve_ptr = intel_bb_ptr(ibb);
-	igt_genxml_pack_state(ibb, GFX9_VERTEX_ELEMENT_STATE, ve_ptr, ve0) {
-		ve0.VertexBufferIndex = 0;
-		ve0.Valid = true;
-		ve0.SourceElementFormat = SURFACEFORMAT_R32G32B32A32_FLOAT;
-		ve0.SourceElementOffset = 0;
-		ve0.Component0Control = GFX9_VFCOMP_STORE_0;
-		ve0.Component1Control = GFX9_VFCOMP_STORE_0;
-		ve0.Component2Control = GFX9_VFCOMP_STORE_0;
-		ve0.Component3Control = GFX9_VFCOMP_STORE_0;
-	}
-	intel_bb_ptr_add(ibb, GFX9_VERTEX_ELEMENT_STATE_length * 4);
-
-	/* Element state 1 - destination vertices (16-bit signed/scaled). */
-	ve_ptr = intel_bb_ptr(ibb);
-	igt_genxml_pack_state(ibb, GFX9_VERTEX_ELEMENT_STATE, ve_ptr, ve1) {
-		ve1.VertexBufferIndex = 0;
-		ve1.Valid = true;
-		ve1.SourceElementFormat = SURFACEFORMAT_R16G16_SSCALED;
-		ve1.SourceElementOffset = 0;
-		ve1.Component0Control = GFX9_VFCOMP_STORE_SRC;
-		ve1.Component1Control = GFX9_VFCOMP_STORE_SRC;
-		ve1.Component2Control = GFX9_VFCOMP_STORE_0;
-		ve1.Component3Control = GFX9_VFCOMP_STORE_1_FP;
-	}
-	intel_bb_ptr_add(ibb, GFX9_VERTEX_ELEMENT_STATE_length * 4);
-
-	/* Element state 2 - texture coordinates (normalized floats). */
-	ve_ptr = intel_bb_ptr(ibb);
-	igt_genxml_pack_state(ibb, GFX9_VERTEX_ELEMENT_STATE, ve_ptr, ve2) {
-		ve2.VertexBufferIndex = 0;
-		ve2.Valid = true;
-		ve2.SourceElementFormat = SURFACEFORMAT_R32G32_FLOAT;
-		ve2.SourceElementOffset = 4;
-		ve2.Component0Control = GFX9_VFCOMP_STORE_SRC;
-		ve2.Component1Control = GFX9_VFCOMP_STORE_SRC;
-		ve2.Component2Control = GFX9_VFCOMP_STORE_0;
-		ve2.Component3Control = GFX9_VFCOMP_STORE_1_FP;
+		/* Element state 0. These are 4 dwords of 0 required for the VUE format. */
+		igt_genxml_emit_state(ibb, GFX9_VERTEX_ELEMENT_STATE, ve0) {
+			ve0.VertexBufferIndex = 0;
+			ve0.Valid = true;
+			ve0.SourceElementFormat = SURFACEFORMAT_R32G32B32A32_FLOAT;
+			ve0.SourceElementOffset = 0;
+			ve0.Component0Control = GFX9_VFCOMP_STORE_0;
+			ve0.Component1Control = GFX9_VFCOMP_STORE_0;
+			ve0.Component2Control = GFX9_VFCOMP_STORE_0;
+			ve0.Component3Control = GFX9_VFCOMP_STORE_0;
+		}
+
+		/* Element state 1 - destination vertices (16-bit signed/scaled). */
+		igt_genxml_emit_state(ibb, GFX9_VERTEX_ELEMENT_STATE, ve1) {
+			ve1.VertexBufferIndex = 0;
+			ve1.Valid = true;
+			ve1.SourceElementFormat = SURFACEFORMAT_R16G16_SSCALED;
+			ve1.SourceElementOffset = 0;
+			ve1.Component0Control = GFX9_VFCOMP_STORE_SRC;
+			ve1.Component1Control = GFX9_VFCOMP_STORE_SRC;
+			ve1.Component2Control = GFX9_VFCOMP_STORE_0;
+			ve1.Component3Control = GFX9_VFCOMP_STORE_1_FP;
+		}
+
+		/* Element state 2 - texture coordinates (normalized floats). */
+		igt_genxml_emit_state(ibb, GFX9_VERTEX_ELEMENT_STATE, ve2) {
+			ve2.VertexBufferIndex = 0;
+			ve2.Valid = true;
+			ve2.SourceElementFormat = SURFACEFORMAT_R32G32_FLOAT;
+			ve2.SourceElementOffset = 4;
+			ve2.Component0Control = GFX9_VFCOMP_STORE_SRC;
+			ve2.Component1Control = GFX9_VFCOMP_STORE_SRC;
+			ve2.Component2Control = GFX9_VFCOMP_STORE_0;
+			ve2.Component3Control = GFX9_VFCOMP_STORE_1_FP;
+		}
 	}
-	intel_bb_ptr_add(ibb, GFX9_VERTEX_ELEMENT_STATE_length * 4);
 }
 
 /*
@@ -648,32 +637,26 @@ gen6_emit_vertex_elements(struct intel_bb *ibb) {
  */
 static void gen7_emit_vertex_buffer(struct intel_bb *ibb, uint32_t offset)
 {
-	struct GFX9_3DSTATE_VERTEX_BUFFERS vbs = { GFX9_3DSTATE_VERTEX_BUFFERS_header };
-	void *vb_ptr;
-
 	/*
 	 * Variable-length: 1 header dword + VERTEX_BUFFER_STATE element.
 	 * Default DWordLength=3 is correct for 1 element (1 + 4 - 2 = 3).
 	 */
-	GFX9_3DSTATE_VERTEX_BUFFERS_pack(ibb, intel_bb_ptr(ibb), &vbs);
-	intel_bb_ptr_add(ibb, 4);
-
-	vb_ptr = intel_bb_ptr(ibb);
-	igt_genxml_pack_state(ibb, GFX9_VERTEX_BUFFER_STATE, vb_ptr, vb) {
-		vb.VertexBufferIndex = 0;
-		vb.AddressModifyEnable = true;
-		vb.MOCS = intel_get_wb_mocs(ibb->fd);
-		vb.BufferPitch = VERTEX_SIZE;
-		vb.BufferStartingAddress = (struct igt_address){
-			.offset = ibb->batch_offset + offset,
-			.handle = ibb->handle,
-			.read_domains = I915_GEM_DOMAIN_VERTEX,
-			.write_domain = 0,
-			.presumed_offset = ibb->batch_offset,
-		};
-		vb.BufferSize = 3 * VERTEX_SIZE;
+	igt_genxml_emit_var(ibb, GFX9_3DSTATE_VERTEX_BUFFERS, vbs) {
+		igt_genxml_emit_state(ibb, GFX9_VERTEX_BUFFER_STATE, vb) {
+			vb.VertexBufferIndex = 0;
+			vb.AddressModifyEnable = true;
+			vb.MOCS = intel_get_wb_mocs(ibb->fd);
+			vb.BufferPitch = VERTEX_SIZE;
+			vb.BufferStartingAddress = (struct igt_address){
+				.offset = ibb->batch_offset + offset,
+				.handle = ibb->handle,
+				.read_domains = I915_GEM_DOMAIN_VERTEX,
+				.write_domain = 0,
+				.presumed_offset = ibb->batch_offset,
+			};
+			vb.BufferSize = 3 * VERTEX_SIZE;
+		}
 	}
-	intel_bb_ptr_add(ibb, GFX9_VERTEX_BUFFER_STATE_length * 4);
 }
 
 static uint32_t
-- 
2.43.0

