Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84FB606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k8EAJVq3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E1CA11201E;
	Tue, 15 Dec 2026 15:58:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDC1810ED57
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349650; x=1828885650;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=IKFGrSe6qFmgJ3Ff+ZHilaMwVKWBjd6++F987Z98PhM=;
 b=k8EAJVq3sstqtg2Rz014fOCVPCZqEWJmVjI1CLyhIYyStGat3+36oRKU
 G7QjEc3nU6XbNHNNkLPxJy/4S78KFotB1MpxjrQatMw12u8dSSpWOS6OP
 /haolcgQPsaHXZObg3rpHV/mX3XS4pA81XZ4d2H+sfEALXjU7Deixn7kx
 OmZ0yTNXWjMbid26N5lORSwxPn9Yr00xRsBHYo7oG78hBi8kRrYBeNNvG
 0t50wMRsO3IHuFo+oME8V3uk9CCFIvCeSFGYo64E9CQHX59Syw5PinNDD
 e652oFT9ka7CYmbssb331uc+R7Y1J+j5ms3dBH5DNU7IKcaSsusUWdnqf A==;
X-CSE-ConnectionGUID: kpq4ZJRQTZilaOO92G7j7A==
X-CSE-MsgGUID: kFpbeT64THq9dTTq6Dk/ug==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663533"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663533"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:30 -0800
X-CSE-ConnectionGUID: gMTGXthiS425suQpDZYwiw==
X-CSE-MsgGUID: OxxnNs7bSs6Et0m49yh0bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970208"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:29 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:17 +0100
Subject: [PATCH v2 11/17] lib/gpgpu_shader: add platform agnostic shader
 exception config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-11-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Sai Gowtham Ch <sai.gowtham.ch@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=6463;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=IKFGrSe6qFmgJ3Ff+ZHilaMwVKWBjd6++F987Z98PhM=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrIWCIwEr8/lJw8+0htSWoWYvU4LORkR9L64x/N
 TXW+WqIlgaJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayFgiAAKCRAjYrKT3hD9
 19yoC/9XXv1W674bUxlTdkG8wwE2/tGMLJ2wqrm7c698yQvfQ0sQNcxFbRTgIygamkryemxeWsO
 B9Ho1j1dWM3jem4uRixSb+AbSL33l6FMQcmvvxaj8F9hkoRDHyXS38OQWhsHfp90kGcw1MiBG11
 3nzt09eU2Zawr1lTXJlvn+p3vOuq6dFG0UInd75WiJ/yTgdbae0MfQ7gxGfXtEmIcHhqgKoBFzL
 9vs34iCv4Gyv4o0OKxwqeypcrekCO+UYyd27Q05YFzaBHBPNYk802ZtlLw6BNfcMeIDT2xct5rS
 8uJi3w8pq0n176S658Hw4CHz6bdhdQ56bYIYHkc4adgAfmq4CI1vceD/mWkDQPdGqh63InUXaUs
 jPDlPxAZgnSTHb4jKsVH8N6qAfAh7ADUU0pQM8dBnGSRzOc8e+zenUv1/9CYHvRNip/sfKQJxai
 RSbjfRn0vSlUocrbTounRkQNcYkjX8DDANPFfqtsfDiyGzyDlVrqcrWzSAVxKKNbxwSUc=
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

Making agnostic shader exception config allows to avoid using
per-platform configuration bits and spreading them across
multiple test files.

Signed-off-by: Sai Gowtham Ch <sai.gowtham.ch@intel.com>
[ahajda: extracted out from original patch exception_config stuff]
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c        | 12 ++++++++----
 lib/gpgpu_shader.h        |  9 +++++++--
 lib/gpu_cmds.c            | 26 +++++++++++++++++++++++++-
 tests/intel/xe_exec_sip.c |  6 ++----
 4 files changed, 42 insertions(+), 11 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 2ad8b35488b8..2665ad88d17a 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -85,6 +85,11 @@ static void emit_sip(struct intel_bb *ibb, const uint64_t offset)
 	intel_bb_out(ibb, upper_32_bits(offset));
 }
 
+static bool should_enable_illegal_opcode_exception(struct gpgpu_shader *shdr)
+{
+	return shdr->exception_config & SHADER_EXCEPTION_INVALID_INSTR;
+}
+
 static void
 __xelp_gpgpu_execfunc(struct intel_bb *ibb,
 		      struct intel_buf *target,
@@ -105,7 +110,7 @@ __xelp_gpgpu_execfunc(struct intel_bb *ibb,
 							      shdr->instr,
 							      4 * shdr->size);
 	idd = intel_bb_ptr_get(ibb, interface_descriptor);
-	idd->desc2.illegal_opcode_exception_enable = shdr->illegal_opcode_exception_enable;
+	idd->desc2.illegal_opcode_exception_enable = should_enable_illegal_opcode_exception(shdr);
 	idd->desc6.num_threads_in_tg = shdr->num_threads_in_tg;
 
 	if (sip && sip->size)
@@ -169,7 +174,7 @@ __xehp_gpgpu_execfunc(struct intel_bb *ibb,
 	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
 
 	xehp_fill_interface_descriptor(ibb, target, shdr, &idd);
-	idd.desc2.illegal_opcode_exception_enable = shdr->illegal_opcode_exception_enable;
+	idd.desc2.illegal_opcode_exception_enable = should_enable_illegal_opcode_exception(shdr);
 	idd.desc5.num_threads_in_tg = shdr->num_threads_in_tg;
 
 	if (sip && sip->size)
@@ -218,7 +223,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
 	intel_bb_add_intel_buf(ibb, target, true);
 	intel_bb_ptr_set(ibb, BATCH_STATE_SPLIT);
 	xe3p_fill_interface_descriptor(ibb, shdr, &idd);
-	idd.dw02.illegal_opcode_exception_enable = shdr->illegal_opcode_exception_enable;
+	idd.dw02.illegal_opcode_exception_enable = should_enable_illegal_opcode_exception(shdr);
 	if (sip && sip->size)
 		sip_offset = fill_sip(ibb, sip->instr, 4 * sip->size);
 	else
@@ -333,7 +338,6 @@ struct gpgpu_shader *gpgpu_shader_create(int fd)
 	shdr->large_grf_mode = false;
 	shdr->simd_size = 16;  /* Default SIMD size */
 	shdr->hw_local_id_generation = false;
-	shdr->exceptions = 0xffff0000;
 	igt_assert(shdr->code);
 
 	return shdr;
diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
index 4b343799f709..5318660efb62 100644
--- a/lib/gpgpu_shader.h
+++ b/lib/gpgpu_shader.h
@@ -11,6 +11,12 @@
 #include <stdlib.h>
 
 #define GENISA_BF_DBG_EXCEPTION		REG_BIT(30)
+#define SHADER_EXCEPTION_BREAKPOINT	BIT(5)
+#define SHADER_EXCEPTION_FE_FEH		BIT(6)
+#define SHADER_EXCEPTION_PAGEFAULT	BIT(7)
+#define SHADER_EXCEPTION_INVALID_INSTR	BIT(8)
+#define SHADER_MEMORY_EXCEPTION		BIT(9)
+#define SHADER_EXCEPTION_OOB		BIT(10)
 
 struct intel_bb;
 struct intel_buf;
@@ -24,8 +30,7 @@ struct gpgpu_shader {
 		uint32_t (*instr)[4];
 	};
 	struct igt_map *labels;
-	uint32_t exceptions;
-	bool illegal_opcode_exception_enable;
+	uint32_t exception_config;
 	uint32_t num_threads_in_tg;
 	bool large_grf_mode;
 	uint32_t simd_size;
diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
index c3519f50eaf0..d2eae0a1c58e 100644
--- a/lib/gpu_cmds.c
+++ b/lib/gpu_cmds.c
@@ -1067,6 +1067,30 @@ xehp_emit_cfe_state(struct intel_bb *ibb, uint32_t threads)
 	intel_bb_out(ibb, 0);
 }
 
+static uint32_t calculate_state_compute_mode_exceptions(struct gpgpu_shader *shdr)
+{
+	static const uint32_t STATE_COMPUTE_MODE_ENABLE_FE_FEH = BIT(15);
+	static const uint32_t STATE_COMPUTE_MODE_ENABLE_BREAKPOINTS = BIT(14);
+	static const uint32_t STATE_COMPUTE_MODE_ENABLE_MEMORY_EXCEPTION = BIT(13);
+	static const uint32_t STATE_COMPUTE_MODE_ENABLE_PAGE_FAULT_EXCEPTION = BIT(9);
+	static const uint32_t STATE_COMPUTE_MODE_ENABLE_OOB = BIT(7);
+	uint32_t exceptions = 0xffff0000;
+
+	if (shdr->exception_config & SHADER_EXCEPTION_BREAKPOINT)
+		exceptions |= STATE_COMPUTE_MODE_ENABLE_BREAKPOINTS;
+	if (shdr->exception_config & SHADER_EXCEPTION_FE_FEH)
+		exceptions |= STATE_COMPUTE_MODE_ENABLE_FE_FEH;
+	if (shdr->exception_config & SHADER_EXCEPTION_PAGEFAULT)
+		exceptions |= (STATE_COMPUTE_MODE_ENABLE_MEMORY_EXCEPTION |
+			       STATE_COMPUTE_MODE_ENABLE_PAGE_FAULT_EXCEPTION);
+	if (shdr->exception_config & SHADER_MEMORY_EXCEPTION)
+		exceptions |= STATE_COMPUTE_MODE_ENABLE_MEMORY_EXCEPTION;
+	if (shdr->exception_config & SHADER_EXCEPTION_OOB)
+		exceptions |= STATE_COMPUTE_MODE_ENABLE_OOB;
+
+	return exceptions;
+}
+
 void xehp_emit_state_compute_mode(struct intel_bb *ibb, struct gpgpu_shader *shdr)
 {
 	static const uint32_t STATE_COMPUTE_MODE_DW1_ENABLE_VRT = REG_BIT(10);
@@ -1083,7 +1107,7 @@ void xehp_emit_state_compute_mode(struct intel_bb *ibb, struct gpgpu_shader *shd
 	intel_bb_out(ibb, dw1);
 
 	if (dword_length)
-		intel_bb_out(ibb, shdr->exceptions);
+		intel_bb_out(ibb, calculate_state_compute_mode_exceptions(shdr));
 }
 
 void
diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
index e9909b9bff29..93443272b003 100644
--- a/tests/intel/xe_exec_sip.c
+++ b/tests/intel/xe_exec_sip.c
@@ -57,8 +57,6 @@ enum sip_type {
 #define OOB_STATUS BIT(27)
 #define ILLEGAL_OPCODE_STATUS BIT(28)
 
-#define STATE_COMPUTE_MODE_ENABLE_OOB BIT(7)
-
 static struct intel_buf *
 create_fill_buf(int fd, int width, int height, uint8_t color)
 {
@@ -94,9 +92,9 @@ static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
 
 	shader = gpgpu_shader_create(fd);
 	if (shader_type == SHADER_INV_INSTR_WALKER_ENABLED)
-		shader->illegal_opcode_exception_enable = true;
+		shader->exception_config |= SHADER_EXCEPTION_INVALID_INSTR;
 	else if (shader_type == SHADER_OOB_EXCEPTION_MODE_ENABLED)
-		shader->exceptions |= STATE_COMPUTE_MODE_ENABLE_OOB;
+		shader->exception_config |= SHADER_EXCEPTION_OOB;
 
 	switch (shader_type) {
 	case SHADER_HANG:

-- 
2.55.0

