Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277B8606A31D
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 16:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cd3N8ECQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3CD110E3C3;
	Mon,  7 Dec 2026 16:54:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D6FB10F4B9
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 16:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796662006; x=1828198006;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=sof4e7rF6ErnZioinyHJHqLIHEfWGlp5uCWTVqcZrOA=;
 b=cd3N8ECQ0NbOT4frjfJZrYTQDXoOEJu86OPoFI0wpsw4DRSGQhvtQajO
 VU2PHA3fs6tTadfMitCaH7CykoHDWELQVzXe+35aDh0+0LAmos4bKO4Qx
 CbqUY0v5jWxtlrpMj/KO8+jw+y3k5ReAZIc02K4Z3GSddeKTqKwCXSGg2
 A1zO/lF0lmeDS6zOtP+/z0d1AA7igW7jV4VcoxOgQ1hCEe07uzGnsQOqW
 CdCJVjiu5w4WAsfIe7Peu+uIVsSSzhA2rvBWRpwxq+xI4LjZYcJ3cuNhB
 td3SW6mnyKqs3ymC2kfkpYrUrXITfBRNTBeI35B9KwOpdzr+qo/ft87Do Q==;
X-CSE-ConnectionGUID: RXVwPPRVTwGbY3kPRONxNg==
X-CSE-MsgGUID: T6CxS9JIRe+VdAsPrATw/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5598170"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5598170"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:45 -0800
X-CSE-ConnectionGUID: LX456J/dTjue38opuj6Ycg==
X-CSE-MsgGUID: r9SB5uX4QISIGEDv+SZpQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15208290"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:43 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Mon, 07 Dec 2026 17:44:37 +0100
Subject: [PATCH 6/8] tests/intel/xe_exec_sip: simplify illegal assembly
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xe_exec_sip_xe3p-v1-6-245f870905be@intel.com>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=2697;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=AG1TrkQf0N83oE9eF2/xQ3Ta5ANyWeSZ7zZcN83vzX4=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrFuJ0vrWkRCMhfRx+00kzbJSVZRVF+36LlWE9t
 qR3SzrkD+eJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxbidAAKCRAjYrKT3hD9
 17dfDACKej4tiAej1Vs+bFIdi8NAWNnfqZpANwKcWORJLEXlWE6nOjT2/5Py37Km3K0KBUsHaeE
 joPCSCcsy4OeThovOXAtn9cPQH3PP/OdevVFZeb54tQ82vZ5bwoN+19vDiT90ztXAa467Pd8MNi
 adcrT9f5IFBwCUAb4JeEcPZfIbWKOnsHydLcezJL2TSA69tWwPA8kwAnRq2ozAUDbsiQMTZg8qS
 pej5Am2OnYf6IyQIsvaki6T39x2BK7099rdh8ttxEwzrtlRBTJJXTK2bTQDfIhC3Yq4GLcWzRLg
 5BnP4mV2TXVPr6WZFSxr5p8p0uyS+FoGZ8Td8rrwWXvOclrhbgXcK1I2uF2z5iTxLkZWnXvjvee
 qLB4dypPXAxpTw90EqD2waumCtbLuqUj3d6xhms5gOS2Rv+KYWy9RF84UWis+t8uCbe/jj509Z6
 osiqkpaBpPfFHO9VqhYJ/2fApq5CO4TP2olKcZUNWIRWeTqDYeKDh8Xq2gHEvIScFgBMk=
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

