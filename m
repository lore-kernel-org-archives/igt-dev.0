Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD3A606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LHte2CHa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 753101126EA;
	Wed, 16 Dec 2026 10:18:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E035E1126C6
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416070; x=1828952070;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=4mmMcjihuygsrydMCnwLZf5cSk5rAlOQ3oHE5YepYOM=;
 b=LHte2CHatUaiuBEzfUS5G/4qUbbOlcKXfMrzaxRtQFCHecvA5I7Z3d6J
 W+j2wQ7vD+g7GMYIfs91PW3bOybDl0YRU+ktjpQkZqWlwvgtuLOlXsp24
 plOynOnuWiQ7mqPZRmKTRnbjDYWwH0yrRXBj2wZMkthDN3f+EId28SfMn
 mGWxxJQPtNFAGV7RXCM94nrMPQgAqx87GkDgOBi4ygAa+OCqGMWk6lk6C
 xr4o/D20X2ZAWmrltKeAHAHP4tsD7/9SSB9QFzNBD225E+D3Mx8v+Yy5i
 8UxYdSAKphQvj+i0XkTNqDaJUqChXBT2F0BRFxBe5j1lpIEcfBrPNY1Ku w==;
X-CSE-ConnectionGUID: NfnGWNm5SZOLGH6LhwMPCQ==
X-CSE-MsgGUID: dE64r8hvQRenfHlo3vptqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422194"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422194"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:29 -0800
X-CSE-ConnectionGUID: tBDU/T3wRYOA+2dY9QFI8A==
X-CSE-MsgGUID: 24dYaMDcSvGZByi88GP0Sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097049"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:27 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:03 +0100
Subject: [PATCH v3 04/17] lib/gpu_cmds: allow configure SLM and GRF
 settings per test in generic way
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-xe3p_lib_changes-v3-4-3d40ec2f4e17@intel.com>
References: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
In-Reply-To: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=10904;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=n09Epv1FZsoQko7MwyiekQH9xDD5WVam5/G637yya2s=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQEf1//bf5Sygt9D6f8xm53134rCZN7wwnct
 JT5/JJhuxSJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkBAAKCRAjYrKT3hD9
 16pAC/9a/mnfj00Q8uQSRwgziF246a8IDKGoSYTtCUhrCieYdZsAZZP4jpFaFBZ0T6zB2bkSIpE
 W/dZeae1kq90Gj0TrNLKjRY+0bERzcUg90bGkXUwUCNzcF0LofH9rVLStm4qp+nTzr1w1aGNeMF
 LDHfhjpuBrljglK4uH33EuuxEv2ObIzQihbVauWx108KWjgJpNgnQ5D6g23jr5HCRHWu+PqK8A7
 ksWFy29N44HOduJj/1W9iBqq5TJfP4vIr/+tgdMMZDuR/P5eFDUwj7goDIW+EO+hPD+HtR1gTox
 icspJZ+KPeupuUKRG5siNLjgWvW7llBYh3bNMsZF6Apwxua1qw4FFzsc9SXph9d22ESmfpY0od3
 CRi9Am4Xp1Ibxys+oIcHoug/6kkv26ruVGBX2xsjH0wH9iDs69HWAwEZbum0dcyqRCCLhE9+qqR
 2Q1ib+A3cQ+VsAUSqgrSFw6wZsRcUHiV//PRu14/qh8LNb9tMZblys4N4jK/bEkOimFhY=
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

Some future tests will require specific configuration of shared local
memory and number of registers per thread. Since the configuration depends
on the platform let's make it in generic way from shader point of view.
This way we can avoid playing with different enums in the tests.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c | 88 ++++++++++++++++++++----------------------------------
 lib/gpgpu_shader.h | 16 ++--------
 lib/gpu_cmds.c     | 73 +++++++++++++++++++++++++++++++++++++++++---
 3 files changed, 103 insertions(+), 74 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index b5c219eeb5ba..407ce637ced5 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -172,9 +172,6 @@ __xehp_gpgpu_execfunc(struct intel_bb *ibb,
 	idd.desc2.illegal_opcode_exception_enable = shdr->illegal_opcode_exception_enable;
 	idd.desc5.num_threads_in_tg = shdr->num_threads_in_tg;
 
-	if (shdr->vrt != VRT_DISABLED)
-		idd.desc2.registers_per_thread = shdr->vrt;
-
 	if (sip && sip->size)
 		sip_offset = fill_sip(ibb, sip->instr, 4 * sip->size);
 	else
@@ -336,7 +333,6 @@ struct gpgpu_shader *gpgpu_shader_create(int fd)
 	shdr->large_grf_mode = false;
 	shdr->simd_size = 16;  /* Default SIMD size */
 	shdr->hw_local_id_generation = false;
-	shdr->vrt = VRT_DISABLED;
 	shdr->exceptions = 0xffff0000;
 	igt_assert(shdr->code);
 
@@ -375,19 +371,6 @@ void gpgpu_shader_dump(struct gpgpu_shader *shdr)
 			 shdr->instr[i][2], shdr->instr[i][3]);
 }
 
-/**
- * gpgpu_shader_set_vrt:
- * @shdr: shader to be modified
- * @vrt: one of accepted VRT modes
- *
- * Sets variable register per thread mode for given shader.
- */
-void gpgpu_shader_set_vrt(struct gpgpu_shader *shdr, enum gpgpu_shader_vrt_modes vrt)
-{
-	igt_assert(vrt == VRT_DISABLED || shdr->gfx_ver >= 3000);
-	shdr->vrt = vrt;
-}
-
 struct max_threads_config {
 	bool large_grf_mode;
 	uint32_t simd_size;
@@ -425,13 +408,13 @@ static uint32_t compute_max_threads_in_tg_xe2(bool large_grf_mode,
 }
 
 struct vrt_max_threads_config {
-	enum gpgpu_shader_vrt_modes register_size;
+	uint32_t register_size;
 	uint32_t simd_size;
 	bool hw_local_id_generation;
 	uint32_t max_threads;
 };
 
-static uint32_t compute_max_threads_in_tg_xe3(enum gpgpu_shader_vrt_modes register_size,
+static uint32_t compute_max_threads_in_tg_xe3(uint32_t register_size,
 					      uint32_t simd_size,
 					      bool hw_local_id_generation)
 {
@@ -439,42 +422,42 @@ static uint32_t compute_max_threads_in_tg_xe3(enum gpgpu_shader_vrt_modes regist
 	static const struct vrt_max_threads_config configs[] = {
 		/* register_size, simd_size, hw_local_id_gen, max_threads */
 		/* Reg-size <= 128: SIMD16 always allows 64 threads */
-		{ VRT_32,  16, false, 64 },
-		{ VRT_32,  16, true,  64 },
-		{ VRT_64,  16, false, 64 },
-		{ VRT_64,  16, true,  64 },
-		{ VRT_96,  16, false, 64 },
-		{ VRT_96,  16, true,  64 },
-		{ VRT_128, 16, false, 64 },
-		{ VRT_128, 16, true,  64 },
+		{ 32,  16, false, 64 },
+		{ 32,  16, true,  64 },
+		{ 64,  16, false, 64 },
+		{ 64,  16, true,  64 },
+		{ 96,  16, false, 64 },
+		{ 96,  16, true,  64 },
+		{ 128, 16, false, 64 },
+		{ 128, 16, true,  64 },
 		/* Reg-size <= 128: */
-		{ VRT_32,  32, false, 64 },
-		{ VRT_32,  32, true,  32 },
-		{ VRT_64,  32, false, 64 },
-		{ VRT_64,  32, true,  32 },
-		{ VRT_96,  32, false, 64 },
-		{ VRT_96,  32, true,  32 },
-		{ VRT_128, 32, false, 64 },
-		{ VRT_128, 32, true,  32 },
+		{ 32,  32, false, 64 },
+		{ 32,  32, true,  32 },
+		{ 64,  32, false, 64 },
+		{ 64,  32, true,  32 },
+		{ 96,  32, false, 64 },
+		{ 96,  32, true,  32 },
+		{ 128, 32, false, 64 },
+		{ 128, 32, true,  32 },
 		/* Reg-size 160 */
-		{ VRT_160, 16, false, 48 },
-		{ VRT_160, 16, true,  48 },
-		{ VRT_160, 32, false, 48 },
-		{ VRT_160, 32, true,  32 },
+		{ 160, 16, false, 48 },
+		{ 160, 16, true,  48 },
+		{ 160, 32, false, 48 },
+		{ 160, 32, true,  32 },
 		/* Reg-size 192 */
-		{ VRT_192, 16, false, 40 },
-		{ VRT_192, 16, true,  40 },
-		{ VRT_192, 32, false, 40 },
-		{ VRT_192, 32, true,  32 },
+		{ 192, 16, false, 40 },
+		{ 192, 16, true,  40 },
+		{ 192, 32, false, 40 },
+		{ 192, 32, true,  32 },
 		/* Reg-size 256 */
-		{ VRT_256, 16, false, 32 },
-		{ VRT_256, 16, true,  32 },
-		{ VRT_256, 32, false, 32 },
-		{ VRT_256, 32, true,  32 },
+		{ 256, 16, false, 32 },
+		{ 256, 16, true,  32 },
+		{ 256, 32, false, 32 },
+		{ 256, 32, true,  32 },
 	};
 
 	for (int i = 0; i < ARRAY_SIZE(configs); i++) {
-		if (configs[i].register_size == register_size &&
+		if (configs[i].register_size >= register_size &&
 		    configs[i].simd_size == simd_size &&
 		    configs[i].hw_local_id_generation == hw_local_id_generation)
 			return configs[i].max_threads;
@@ -496,8 +479,6 @@ static uint32_t compute_max_threads_in_tg_xe3(enum gpgpu_shader_vrt_modes regist
  */
 uint32_t gpgpu_shader__get_max_threads_in_tg(struct gpgpu_shader *shdr)
 {
-	enum gpgpu_shader_vrt_modes register_size = shdr->vrt;
-
 	/* Not implemented for Xe platforms  */
 	if (shdr->gfx_ver < 2000)
 		return 1;
@@ -509,12 +490,7 @@ uint32_t gpgpu_shader__get_max_threads_in_tg(struct gpgpu_shader *shdr)
 						     shdr->hw_local_id_generation);
 	}
 
-	/* Xe3 platforms */
-	if (shdr->vrt == VRT_DISABLED) {
-		/* BSpec: 60258 */
-		register_size = shdr->large_grf_mode ? VRT_256 : VRT_128;
-	}
-	return compute_max_threads_in_tg_xe3(register_size, shdr->simd_size,
+	return compute_max_threads_in_tg_xe3(shdr->grfs_per_thread, shdr->simd_size,
 					     shdr->hw_local_id_generation);
 }
 
diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
index 082cadd3e3ed..8c90221124c0 100644
--- a/lib/gpgpu_shader.h
+++ b/lib/gpgpu_shader.h
@@ -13,17 +13,6 @@
 struct intel_bb;
 struct intel_buf;
 
-enum gpgpu_shader_vrt_modes {
-	VRT_32 = 0x0,
-	VRT_64 = 0x1,
-	VRT_96 = 0x2,
-	VRT_128 = 0x3,
-	VRT_160 = 0x4,
-	VRT_192 = 0x5,
-	VRT_256 = 0x7,
-	VRT_DISABLED,
-};
-
 struct gpgpu_shader {
 	uint32_t gfx_ver;
 	uint32_t size;
@@ -39,7 +28,8 @@ struct gpgpu_shader {
 	bool large_grf_mode;
 	uint32_t simd_size;
 	bool hw_local_id_generation;
-	enum gpgpu_shader_vrt_modes vrt;
+	int grfs_per_thread;
+	int slm_size;
 };
 
 struct iga64_template {
@@ -80,8 +70,6 @@ static inline uint32_t gpgpu_shader_last_instr(struct gpgpu_shader *shdr)
 	return shdr->size / 4 - 1;
 }
 
-void gpgpu_shader_set_vrt(struct gpgpu_shader *shdr, enum gpgpu_shader_vrt_modes vrt);
-
 uint32_t gpgpu_shader__get_max_threads_in_tg(struct gpgpu_shader *shdr);
 
 void fill_inline_data(uint32_t *inline_data, uint64_t target_offset,
diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
index 86f58ca5fe20..6a87b1a423ee 100644
--- a/lib/gpu_cmds.c
+++ b/lib/gpu_cmds.c
@@ -881,6 +881,38 @@ void xelp_emit_vfe_state(struct intel_bb *ibb, uint32_t threads,
 			      curbe_size, legacy_mode);
 }
 
+static int __lower_bound(int val, const int *arr, int size)
+{
+	for (int i = 0; i < size; ++i) {
+		if (arr[i] >= val)
+			return i;
+	}
+	return -1;
+}
+
+#define NOPAREN(...) __VA_ARGS__
+#define lookup_lower_bound(_key, _keys, _vals) ({				\
+	static const int keys[] = { NOPAREN _keys }, vals[] = { NOPAREN _vals };\
+	int size = ARRAY_SIZE(keys), i;						\
+										\
+	igt_assert_eq(size, ARRAY_SIZE(vals));					\
+	i = __lower_bound(_key, keys, size);					\
+	igt_assert_lte(0, i);							\
+	vals[i];								\
+})
+
+/* bspec: 56593 */
+static void idd_set_grfs_per_thread(struct xehp_interface_descriptor_data *idd,
+				    const struct gpgpu_shader *shdr)
+{
+	if (shdr->gfx_ver < 3000)
+		return;
+
+	idd->desc2.registers_per_thread = lookup_lower_bound(shdr->grfs_per_thread,
+		(32, 64, 96, 128, 160, 192, 256),
+		( 0,  1,  2,   3,   4,   5,   7));
+}
+
 void
 xehp_fill_interface_descriptor(struct intel_bb *ibb,
 			       struct intel_buf *dst,
@@ -897,6 +929,8 @@ xehp_fill_interface_descriptor(struct intel_bb *ibb,
 
 	idd->desc2.single_program_flow = 1;
 	idd->desc2.floating_point_mode = GEN8_FLOATING_POINT_IEEE_754;
+	if (shdr->grfs_per_thread)
+		idd_set_grfs_per_thread(idd, shdr);
 
 	idd->desc3.sampler_count = 0;      /* 0 samplers used */
 	idd->desc3.sampler_state_pointer = 0;
@@ -907,6 +941,25 @@ xehp_fill_interface_descriptor(struct intel_bb *ibb,
 	idd->desc5.num_threads_in_tg = 1;
 }
 
+/* bspec: 77779 */
+static void idd2_set_grfs_per_thread(struct xe3p_interface_descriptor_data *idd,
+				     const struct gpgpu_shader *shdr)
+{
+	idd->dw02.registers_per_thread = lookup_lower_bound(shdr->grfs_per_thread,
+		(16, 32, 48, 64, 80, 96, 128, 160, 256),
+		( 0,  1,  2,  3,  4,  5,   7,   9,  15));
+}
+
+/* bspec: 75546 */
+static void idd2_set_slm_size(struct xe3p_interface_descriptor_data *idd,
+		     const struct gpgpu_shader *shdr)
+{
+	int v = lookup_lower_bound(shdr->slm_size,
+		(0, 1, 2,  3, 4,  5,  6,  7, 8,  9, 10, 11, 12, 13, 14, 15, 16, 24, 32, 48, 64, 96, 128, 192, 256, 320, 384),
+		(0, 1, 2, 16, 3, 17, 18, 19, 4, 20, 21, 22, 23, 24, 25, 26,  5,  8,  6,  9,  7, 10,  11,  12,  13,  14,  15));
+	idd->dw05.shared_local_memory_size = v;
+}
+
 void
 xe3p_fill_interface_descriptor(struct intel_bb *ibb,
 			       const struct gpgpu_shader *shdr,
@@ -928,11 +981,17 @@ xe3p_fill_interface_descriptor(struct intel_bb *ibb,
 	idd->dw02.single_program_flow = 1;
 	idd->dw02.floating_point_mode = GEN8_FLOATING_POINT_IEEE_754;
 
+	if (shdr->grfs_per_thread)
+		idd2_set_grfs_per_thread(idd, shdr);
+
 	/*
 	* For testing purposes, use only one thread per thread group.
 	* This makes it possible to identify threads by thread group id.
 	*/
 	idd->dw05.number_of_threads_in_gpgpu_thread_group = 1;
+
+	if (shdr->slm_size)
+		idd2_set_slm_size(idd, shdr);
 }
 
 static uint32_t
@@ -1010,12 +1069,18 @@ xehp_emit_cfe_state(struct intel_bb *ibb, uint32_t threads)
 
 void xehp_emit_state_compute_mode(struct intel_bb *ibb, struct gpgpu_shader *shdr)
 {
-	uint32_t dword_length = intel_graphics_ver(ibb->devid) >= IP_VER(20, 0);
+	static const uint32_t STATE_COMPUTE_MODE_DW1_ENABLE_VRT = REG_BIT(10);
+	uint32_t dword_length = shdr->gfx_ver >= 2000;
+	uint32_t dw1 = 0xffff0000;
 
 	intel_bb_out(ibb, XEHP_STATE_COMPUTE_MODE | dword_length);
-	intel_bb_out(ibb, (shdr->vrt != VRT_DISABLED)
-				? (0x10001 << 10) /* Enable variable number of threads */
-				: 0);
+	if (shdr->grfs_per_thread) {
+		if (shdr->gfx_ver >= 3000)
+			dw1 |= STATE_COMPUTE_MODE_DW1_ENABLE_VRT;
+		else
+			igt_assert_lte(shdr->grfs_per_thread, 128);
+	}
+	intel_bb_out(ibb, dw1);
 
 	if (dword_length)
 		intel_bb_out(ibb, shdr->exceptions);

-- 
2.55.0

