Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87407606A325
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hpGw6+Wi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F5F1112B39;
	Thu, 10 Dec 2026 14:18:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 447CA10EC2A
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 14:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911954; x=1828447954;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=n0xqounUg8AVwXYY8lR/pd/XPHC7/+iTAsCNNpRSeqA=;
 b=hpGw6+WiZ7ctro/c66IPV9YsxQlJIG8IfX/jFIt9SvZs61wK/e/lqAJK
 6x3feNQtT7Xua5yEUu0oUraxUF8UxJoTcdNjVaGV6ZutkQUxMsEEfx8Tr
 dtXnQleI48xx2fxHxTp7Iv29ornSPi4GQTQa/3ZC2tDBpT3Sb28la0eq9
 IRb/7dPCFIlhY26v9Nl58t8LWxE58iNX+LYD2w5P/TC+rSTlHNA9lxhi1
 cSpwnxRMt/lt7Ta9hAFNOzogJB+vdc8o6NkkdiowQ1P6xHP+B6XDWQ006
 EOC39qHLNmlYeNLpRG64ek1GR0iJAK+20AvrUB+hZcWQ4k4bjBDAnB/mQ w==;
X-CSE-ConnectionGUID: Z5+ycX4GRRusXWo08W+ByA==
X-CSE-MsgGUID: +j065UfMSCWGveiwqmRtXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5803194"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5803194"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:32 -0800
X-CSE-ConnectionGUID: N7SPSGyMTEiPSHpyXWgj7Q==
X-CSE-MsgGUID: 41tW0gG2QzyjNAG4pIRO4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15484754"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:30 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Thu, 10 Dec 2026 15:10:26 +0100
Subject: [PATCH v2 8/8] tests/intel/xe_exec_sip: refactor code for future tests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-xe_exec_sip_xe3p-v2-8-73bd14f204a2@intel.com>
References: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
In-Reply-To: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=5324;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=6Tlk3IO21CbFVU+9ozUA3Bm9FrzOQ0dfGT98WzMi8/g=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrGrLPSOctNwd6SFIAk+Jzbb0YTW51CaTE1XEJI
 fKsiSXvZNiJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxqyzwAKCRAjYrKT3hD9
 16H+C/93+aSsztKmtVvADpwWFgWRjYBlhG917cX6Jd4YC4nQMWjIIvCfrR5XZv+gYbNNa2wc31H
 poy/UpYpJBPPZLAirNSIgyt9xaKFyO2z2bV/Y5LbmOz7FFHAJPhIu8ffBwXYbDPcHjfNG057ES8
 ihH66TI+q07ACQYC/WxwCci2LPnkULJeIv+cuEpd3vpGpZK//EYY0/sPK+NvMZWB29jiSXjidPS
 hXhRZlTN6TDf2BW0w50vTaYrye32hbo4fQOt76OD8vYV4u7xDuWtD5Ypok3luPOrBfcRjPyPA4j
 qYQqz0dGU2DQMeSly/r4drmVv0qItT5BioQBan84re4a7qK61mDznk89yflyAL+f7KgkKMy9DNT
 6690YHk8ju6GxXqrYOQQ2ZUp9DXxdZ6tU/VkTSQY8FJq5cfAnFbOnH51d0jXc9msBOTu0eAWfqq
 N9m1qB8CX9DZtv3PIlkfAyCAVjwcg/eyDy1hodVRp2CKioaPKnFSkrzvD//lEhLYdpp/c=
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

The patch makes few changes to pave the way for next tests:
- move canary writes to tests, future tests will not use it,
- abstract out buffer checking from buffer mapping,
- increase width of surface to support more data per thread.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 tests/intel/xe_exec_sip.c | 49 ++++++++++++++++++++++++++++-------------------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
index 46cd33cd337a..e9909b9bff29 100644
--- a/tests/intel/xe_exec_sip.c
+++ b/tests/intel/xe_exec_sip.c
@@ -24,7 +24,7 @@
 #include "xe/xe_ioctl.h"
 #include "xe/xe_query.h"
 
-#define WIDTH 64
+#define WIDTH 128
 #define HEIGHT 64
 
 #define COLOR_C4 0xc4c4c4c4
@@ -98,21 +98,22 @@ static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
 	else if (shader_type == SHADER_OOB_EXCEPTION_MODE_ENABLED)
 		shader->exceptions |= STATE_COMPUTE_MODE_ENABLE_OOB;
 
-	gpgpu_shader__write_dword(shader, SHADER_CANARY, 0);
-
 	switch (shader_type) {
 	case SHADER_HANG:
+		gpgpu_shader__write_dword(shader, SHADER_CANARY, 0);
 		gpgpu_shader__label(shader, 0);
 		gpgpu_shader__nop(shader);
 		gpgpu_shader__jump(shader, 0);
 		break;
 	case SHADER_WRITE:
+		gpgpu_shader__write_dword(shader, SHADER_CANARY, 0);
 		break;
 	case SHADER_INV_INSTR_THREAD_ENABLED:
 		gpgpu_shader__set_exception(shader, ILLEGAL_OPCODE_ENABLE);
 		__attribute__ ((fallthrough));
 	case SHADER_INV_INSTR_DISABLED:
 	case SHADER_INV_INSTR_WALKER_ENABLED:
+		gpgpu_shader__write_dword(shader, SHADER_CANARY, 0);
 		expected_cr0_bit = shader_type == SHADER_INV_INSTR_DISABLED ?
 				   0 : ILLEGAL_OPCODE_ENABLE;
 		gpgpu_shader__write_on_exception(shader, SHADER_CANARY2, 1, 0,
@@ -149,10 +150,10 @@ static struct gpgpu_shader *get_sip(int fd, enum sip_type sip_type, unsigned int
 		return NULL;
 
 	sip = gpgpu_shader_create(fd);
-	gpgpu_shader__write_dword(sip, SIP_CANARY, y_offset);
 
 	switch (sip_type) {
 	case SIP_INV_INSTR:
+		gpgpu_shader__write_dword(sip, SIP_CANARY, y_offset);
 		gpgpu_shader__write_on_exception(sip, SIP_CANARY2, 0, y_offset,
 						 ILLEGAL_OPCODE_STATUS, 0);
 		/* skip invalid instruction */
@@ -163,6 +164,7 @@ static struct gpgpu_shader *get_sip(int fd, enum sip_type sip_type, unsigned int
 		gpgpu_shader__write_on_exception(sip, 1, 0, y_offset, OOB_STATUS, 0);
 		break;
 	default:
+		gpgpu_shader__write_dword(sip, SIP_CANARY, y_offset);
 		break;
 	}
 
@@ -198,42 +200,37 @@ static void check_fill_buf(uint32_t *ptr, const int dword_width, const int x, co
 		     color, val, x, y);
 }
 
-static void check_buf(int fd, uint32_t handle, int width, int height, int thread_count_expected,
-		      enum shader_type shader_type, enum sip_type sip_type, uint32_t poison_c)
+static void check_buf_default(uint32_t *buf, int width, int height, int threads,
+			      enum shader_type shader_type, enum sip_type sip_type)
 {
 	int thread_count = 0, sip_count = 0, invalidinstr_count = 0;
-	unsigned int sz = ALIGN(width * height, 4096);
-	const uint32_t dword_width = width / 4;
-	uint32_t *ptr;
 	int i, j;
 
-	ptr = xe_bo_mmap_ext(fd, handle, sz, PROT_READ);
-
 	for (i = 1, j = 0; j < height / 2; ++j) {
-		if (ptr[j * dword_width] == SHADER_CANARY)
+		if (buf[j * width] == SHADER_CANARY)
 			++thread_count;
 		else
-			check_fill_buf(ptr, dword_width, 0, j, poison_c);
+			check_fill_buf(buf, width, 0, j, COLOR_C4);
 
-		if (ptr[j * dword_width + 1] == SHADER_CANARY2) {
+		if (buf[j * width + 1] == SHADER_CANARY2) {
 			++invalidinstr_count;
 			++i;
 		}
 
-		for (; i < dword_width; i++)
-			check_fill_buf(ptr, dword_width, i, j, poison_c);
+		for (; i < width; i++)
+			check_fill_buf(buf, width, i, j, COLOR_C4);
 
 		i = 1;
 	}
 
 	for (i = 0, j = height / 2; j < height; ++j) {
-		if (ptr[j * dword_width] == SIP_CANARY) {
+		if (buf[j * width] == SIP_CANARY) {
 			++sip_count;
 			i = 4;
 		}
 
-		for (; i < dword_width; i++)
-			check_fill_buf(ptr, dword_width, i, j, poison_c);
+		for (; i < width; i++)
+			check_fill_buf(buf, width, i, j, COLOR_C4);
 
 		i = 0;
 	}
@@ -255,6 +252,18 @@ static void check_buf(int fd, uint32_t handle, int width, int height, int thread
 			     thread_count, sip_count);
 	else
 		igt_assert_eq(sip_count, 0);
+}
+
+static void check_buf(int fd, uint32_t handle, int width, int height, int threads,
+		      enum shader_type shader_type, enum sip_type sip_type)
+{
+	const unsigned int sz = ALIGN(width * height, 4096);
+	uint32_t *ptr;
+	const int dword_width = width / sizeof(*ptr);
+
+	ptr = xe_bo_mmap_ext(fd, handle, sz, PROT_READ);
+
+	check_buf_default(ptr, dword_width, height, threads, shader_type, sip_type);
 
 	munmap(ptr, sz);
 }
@@ -342,7 +351,7 @@ static void test_sip(enum shader_type shader_type, enum sip_type sip_type,
 	intel_bb_sync(ibb);
 	igt_assert_lt_u64(igt_nsec_elapsed(&ts), timeout);
 
-	check_buf(fd, handle, width, height, threads, shader_type, sip_type, COLOR_C4);
+	check_buf(fd, handle, width, height, threads, shader_type, sip_type);
 
 	gem_close(fd, handle);
 	intel_bb_destroy(ibb);

-- 
2.55.0

