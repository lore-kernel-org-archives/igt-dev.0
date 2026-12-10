Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BA8606A325
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FlZ57wiH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56E8B112B2B;
	Thu, 10 Dec 2026 14:17:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AABB4112B39
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 14:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911951; x=1828447951;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=/I3eehG/rCIMC1rc9MiAHB7X9tsOMn6XEtwzDBDYC9U=;
 b=FlZ57wiH03fY/vK3YdARFBXVYPJ8Li8EbReRjjI2MitrR0gEWoFfE9D6
 +mCKvQff5dsM32/LahI7FwPSuEiDOB5XCwwoavPHpQzOh59cM0cPOlkpF
 QbdpYBl+hfWC4OVmKDR/Gx8JEa3b97LW7w5fUVJ0x6epkxCTbcsJVy6T7
 JzwzCuIxW/Jt7xDYyMPUXs0MK77wrui6/xRONL5d8XOt0ifVilxBbrsSm
 HlNZLfe+xJ3/yoIbUunXBU84spEZQI6n/MCi+y0PKYvJt/fllfVwi7dTw
 eG+IMGKZIG96lvI4uXVRd3YsjJs+pQur6GU0IsWQEXRB0ddvRDYDIMGFT w==;
X-CSE-ConnectionGUID: UgZHh2HvQA6Z2x9KJzuQnw==
X-CSE-MsgGUID: jldAGnk/TBKxdcuJMKUFjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5803189"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5803189"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:29 -0800
X-CSE-ConnectionGUID: fKjfgNuxTaWLBpXZOGilUg==
X-CSE-MsgGUID: w/wdeRcDR7+Nk41uUCZCMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15484748"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:27 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Thu, 10 Dec 2026 15:10:24 +0100
Subject: [PATCH v2 6/8] tests/intel/xe_exec_sip: simplify illegal assembly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-xe_exec_sip_xe3p-v2-6-73bd14f204a2@intel.com>
References: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
In-Reply-To: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=2766;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=3Xm8KNin7YCUq/7kuXEx5W1xnPyEnQySp+DQSR7Kgvw=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrGrLO59pTX6rx+aZpos/cqaibFLTj3usN/MXcV
 beZtKmc4MiJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxqyzgAKCRAjYrKT3hD9
 16xfC/9Azoyz6tGZSBRSG0jZfpGlDmSv+bTGFDbqTtFDW6+6pUPP8YEkuF5yf0E22iH7UEP8/cU
 4/sszD3mnxfcFNwrGz3a5V33gakWK8DxQclNtkoat9fkXmRpLZm1bMSrwYJq+N7W4chuumf/Giw
 fMXRDBe1Q8dHUz5QDhXMpiohemRlYsUptMulIWh0SulUg8eoucfDojrAMpR2PZgk2/LHmfl7K6A
 n1GmMrC/6pE9jAYKtt+OLfimt5lqN34BOko2/rmIpjMNRn3YB4uSNC+k6zscpsR8u663Ih8TmY0
 s5peT+Dhxxf4QqsMepj3ppRiNRGSWpqclH8gJv52dp+8onsUD8Yh3T5sV2tj6norbr6mu557yHf
 lKTrtVNBZ+fi5KPOZ/ccPuUiAct0N8bR6twM40WPsdDwb3kZoN8Pu+bF3Ytx5R6x3MYyWZ67QZX
 tJDlayNkByiGq71RSvohCvZji4jhIs2fSsYR7UR72KIKTKM8FoeNI2pUIgJicpmlf9kvY=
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

It makes the code more readable and smaller.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/meson.build                             |  2 +-
 tests/intel/xe_exec_sip.c                   |  7 +++----
 tests/intel/xe_exec_sip.c.gen.iga64_codes.c | 17 +++++++++++++++++
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/lib/meson.build b/lib/meson.build
index 3848db03b73b..c34917bf2e79 100644
--- a/lib/meson.build
+++ b/lib/meson.build
@@ -284,7 +284,7 @@ lib_version = vcs_tag(input : 'version.h.in', output : 'version.h',
 		      fallback : 'NO-GIT',
 		      command : vcs_command )
 
-iga64_assembly_sources = [ 'gpgpu_shader.c', 'gpgpu_fill.c', '../tests/intel/xe_prefetch_fault.c']
+iga64_assembly_sources = [ 'gpgpu_shader.c', 'gpgpu_fill.c', '../tests/intel/xe_exec_sip.c', '../tests/intel/xe_prefetch_fault.c']
 libiga64_asms = static_library('iga64_asms',
 	iga64_assembly_sources,
 	include_directories: inc,
diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
index b7cc91e79fd4..d657665ea1c8 100644
--- a/tests/intel/xe_exec_sip.c
+++ b/tests/intel/xe_exec_sip.c
@@ -98,10 +98,9 @@ static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
 				   0 : ILLEGAL_OPCODE_ENABLE;
 		gpgpu_shader__write_on_exception(shader, SHADER_CANARY2, 1, 0,
 						 ILLEGAL_OPCODE_ENABLE, expected_cr0_bit);
-		gpgpu_shader__nop(shader);
-		gpgpu_shader__nop(shader);
-		/* modify second nop, set only opcode bits[6:0] */
-		shader->instr[gpgpu_shader_last_instr(shader)][0] = 0x7f;
+		emit_iga64_code(shader, xe_exec_sip_illegal, R"(
+		illegal
+		)");
 		/* SIP should clear exception bit, negative check */
 		gpgpu_shader__write_on_exception(shader, SHADER_CANARY2, 0, 0,
 						 ILLEGAL_OPCODE_STATUS, ILLEGAL_OPCODE_STATUS);
diff --git a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
new file mode 100644
index 000000000000..98ef25c3fbdd
--- /dev/null
+++ b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: MIT
+// Generated using Intel Graphics Assembler 1.1.0-int
+
+#include "gpgpu_shader.h"
+
+#define MD5_SUM_IGA64_ASMS 446091a941789fe807f9a07ba45a7855
+
+struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
+	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
+		0x00000000, 0x00000000, 0x00000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 0, .size = 8, .code = (const uint32_t []) {
+		0x00000000, 0x00000000, 0x00000000, 0x00000000,
+		0x80000101, 0x00010000, 0x00000000, 0x00000000,
+	}}
+};

-- 
2.55.0

