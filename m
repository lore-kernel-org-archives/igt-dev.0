Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A05E606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ap7h5e5v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 101BB1126DF;
	Wed, 16 Dec 2026 10:19:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C09821126DD
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416079; x=1828952079;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=KY9AuY21xkKyUBv90i4awBb0CdNXKiSS8tShVDwVyLg=;
 b=Ap7h5e5vlGe5BvtQcK/IOvXrj6z0fnZ1TYb33TrbzhoW10fl0A4j5R9k
 BiS+wZIWvZ0m7KTWWkJJ7iwjQkRS9cZNDXNCu4ZLE8K7MjWaH7agfXz1s
 mpa3MnfNGq5MVCvL2q3hlmpalXfQ0CJBG8zKfTqaSgJpCJiQk6hTYl1bV
 VLkA4Yz/lPqnpTDzlnJfRCn7Bulg7s5p6wxDU6UAJo49SSqb0JI5XFNmN
 /RDFu+r6whwwrXgfJEPkXvEqOx+L8rzt19YwuOBHfB5Y2PwFPg/IPLch0
 /95sB2zQZaY6ZQ1lI64rS06F8B/mM6rips3w4c5KWc8nNZLmnM2yXmo1o w==;
X-CSE-ConnectionGUID: spsmlMvAQqqR0k5gOzfE0A==
X-CSE-MsgGUID: vCwYeen0RyKtaiv+YN6j3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422215"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422215"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:38 -0800
X-CSE-ConnectionGUID: lGF9dr4OQL+RjuMv6ZZwCg==
X-CSE-MsgGUID: aAZsOhJxTMWDxTlMBVF+jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097096"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:35 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:08 +0100
Subject: [PATCH v3 09/17] lib/gpgpu_shader: Fix asm args in
 gpgpu_shader__end_system_routine_step_if_eq
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-xe3p_lib_changes-v3-9-3d40ec2f4e17@intel.com>
References: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
In-Reply-To: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Maciej Patelczyk <maciej.patelczyk@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=6962;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=WeWWbE+UxqPEQLIIH+v3BHGiOEMJIdhoBrkjLHrd9vM=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQG2cCS64fkRv5ucv7KThKagnzV48nG/mJmL
 reQ+LatGTqJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkBgAKCRAjYrKT3hD9
 1w7mC/97C2p2LAEJ8Fe6cIk4hHNUZb5DMakcKYVpkwoQ7/5MxFCRcSNyrvqSmNKpJZi+KH9/DzF
 i1jjyPyk56QPL5H5KIGJ+2K4JdXgVuQbP4wNZjhB5hIQ4pxH0n/s0ANgPl7ezhu6EeRmDGEQkTw
 8eDg4vIDYN6usZzwAQKOBgR9lksIIDkDMHXoExTNhQCxuC/TSajCpJLbDNt5IgjV3xeHOAfPTRW
 5inRsBQ6PcK83blEWbmQ/KgOaWTU52jcFHG5FfVZcbEFMDUyi5DXF2VgyPRdJcfZZDCNE/mnLQc
 srDqsLx62fjJ5/jxpSKUvVcAQ+gxpbanl5soVIYK7BZUhCF40sTC9A9s2n0dY3B9BJXEx70ANnk
 WJyeKIYWY5u9Jf8QeWkHa7ApkuLAFuuD6+t1SGs/npFl8b2YGy/SGT2Tb6fRvkU56HtLrSx03Jv
 +KbqLOtvqPu+3GhOiD+MJCAGdulqU/NHgzlHQZX/Dquoi4bVayQWelwSPMRoWSuiHKiB8=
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

From: Maciej Patelczyk <maciej.patelczyk@intel.com>

To avoid further confusion let's use the same order of args in the function
and in the assembly.

Signed-off-by: Maciej Patelczyk <maciej.patelczyk@intel.com>
[ahajda: fixed arguments order, instead of the code]
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c                   |  9 +++++----
 lib/gpgpu_shader.c.gen.iga64_codes.c | 26 +++++++++++++-------------
 2 files changed, 18 insertions(+), 17 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 07cacbd2a911..2f57d6b3cc1f 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -880,17 +880,18 @@ void gpgpu_shader__end_system_routine_step_if_eq(struct gpgpu_shader *shdr,
 {
 	emit_iga64_code(shdr, end_system_routine_step_if_eq, R"(
 (W)	or(1)		cr0.0:ud	cr0.0:ud	0x8000:ud
-(W)	and(1)		cr0.1:ud	cr0.1:ud	ARG(0):ud
+(W)	and(1)		cr0.1:ud	cr0.1:ud	ARG(2):ud
 	SET_SHARED_SPACE_ADDR(r30, ARG(0):ud, 4)
 (W)	LOAD_SPACE_DW(r31, r30)
 // clear the flag register
 (W)	mov(1)		f0.0:ud		0x0:ud
-(W)	cmp(1)(ne)f0.0	null:ud		r31.0:ud	ARG(2):ud
+(W)	cmp(1)(ne)f0.0	null:ud		r31.0:ud	ARG(1):ud
 (W&f0.0)and(1)		cr0.1:ud	cr0.1:ud	ARG(3):ud
 // return to an application
 (W)	and(1)		cr0.0:ud	cr0.0:ud	0x7FFFFFFD:ud
-	)", 0x807fffff, /* leave breakpoint exception */
-	y_offset, value, 0x7fffff /* clear all exceptions */ );
+	)", y_offset, value,
+	0x807fffff, /* leave breakpoint exception */
+	0x7fffff /* clear all exceptions */ );
 }
 
 /**
diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
index 4c4f9a2b2df5..6fbabb86fcd8 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 367f3a0238eba78744aa7209277db8bc
+#define MD5_SUM_IGA64_ASMS b695279316f790e0c7c0ba9a6427e970
 
 struct iga64_template const iga64_code_read_a64_d32[] = {
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
@@ -46,7 +46,7 @@ struct iga64_template const iga64_code_write_a64_d32[] = {
 struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
 	{ .gfx_ver = 3500, .size = 60, .code = (const uint32_t []) {
 		0x80000966, 0x80018220, 0x02008000, 0x00008000,
-		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
+		0x80000965, 0x80118220, 0x02008010, 0xc0ded002,
 		0x80000961, 0x1e050330, 0x00000104, 0x00000000,
 		0x80000040, 0x1e258220, 0x06000124, 0xffffffff,
 		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
@@ -56,51 +56,51 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
 		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
 		0x80032033, 0x1f000002, 0xf0021e0c, 0x80030000,
 		0x80000061, 0x30014220, 0x00000000, 0x00000000,
-		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
+		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
 		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
 		0x80000966, 0x80018220, 0x02008000, 0x00008000,
-		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
+		0x80000965, 0x80118220, 0x02008010, 0xc0ded002,
 		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
 		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
 		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
 		0x80000061, 0x30014220, 0x00000000, 0x00000000,
-		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
+		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
 		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 1270, .size = 44, .code = (const uint32_t []) {
 		0x80000966, 0x80018220, 0x02008000, 0x00008000,
-		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
+		0x80000965, 0x80218220, 0x02008020, 0xc0ded002,
 		0x80000941, 0x1e058220, 0x02000144, 0xc0ded000,
 		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
 		0x80005101, 0x00010000, 0x00000000, 0x00000000,
 		0x80004031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
 		0x80000061, 0x30014220, 0x00000000, 0x00000000,
-		0x80002070, 0x00018220, 0x22001f04, 0xc0ded002,
+		0x80002070, 0x00018220, 0x22001f04, 0xc0ded001,
 		0x81000965, 0x80218220, 0x02008020, 0xc0ded003,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
 		0x80000966, 0x80018220, 0x02008000, 0x00008000,
-		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
+		0x80000965, 0x80118220, 0x02008010, 0xc0ded002,
 		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
 		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
 		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
 		0x80000061, 0x30014220, 0x00000000, 0x00000000,
-		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
+		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
 		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 1250, .size = 52, .code = (const uint32_t []) {
 		0x80000966, 0x80018220, 0x02008000, 0x00008000,
-		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
+		0x80000965, 0x80218220, 0x02008020, 0xc0ded002,
 		0x80030961, 0x1e054220, 0x00000000, 0x00000000,
 		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
 		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
@@ -108,21 +108,21 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
 		0x80001901, 0x00010000, 0x00000000, 0x00000000,
 		0x80004031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
 		0x80000061, 0x30014220, 0x00000000, 0x00000000,
-		0x80002070, 0x00018220, 0x22001f04, 0xc0ded002,
+		0x80002070, 0x00018220, 0x22001f04, 0xc0ded001,
 		0x81000965, 0x80218220, 0x02008020, 0xc0ded003,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 0, .size = 48, .code = (const uint32_t []) {
 		0x80000166, 0x80018220, 0x02008000, 0x00008000,
-		0x80000165, 0x80218220, 0x02008020, 0xc0ded000,
+		0x80000165, 0x80218220, 0x02008020, 0xc0ded002,
 		0x80030161, 0x1e054220, 0x00000000, 0x00000000,
 		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
 		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
 		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
 		0x80009031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
 		0x80000061, 0x30014220, 0x00000000, 0x00000000,
-		0x80002070, 0x00018220, 0x22001f04, 0xc0ded002,
+		0x80002070, 0x00018220, 0x22001f04, 0xc0ded001,
 		0x81000165, 0x80218220, 0x02008020, 0xc0ded003,
 		0x80000165, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000101, 0x00010000, 0x00000000, 0x00000000,

-- 
2.55.0

