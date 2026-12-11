Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6E4606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e3QgWa/Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64B7710E9A8;
	Fri, 11 Dec 2026 14:43:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EBFD113450
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999650; x=1828535650;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=ylgJBYIyc6ZHbpkyzwZwFRyEhdsTsHTlHbxovD/sLbs=;
 b=e3QgWa/YoiP/f8fFcW+f/WdFSB6IHI/5UkNfRl7b4Dy912FkF3Ek7bMr
 CoH6t5W/E57wmUvXnUTwBXCrw+UiqlChWWwca91hoFPgr3vWrH9P5NV39
 PTe2DivkuNI6TeyhPq85Xm/uWUHGFT60NJYVM2LYuGoIPmugUdmLlK2QS
 m8BY+FWFvjJPozc9MaCDPLYTp6okxceErVDt4pqFPVWrjHgs0bZbMiOuw
 rAVHEyWOXiw8OvGZslQJYz+bQbhKsc4KkkkE7YbO+pTPP7OSqvIo8uZy+
 /17jDb/RhNTxAOEOR7XO/ZVRrR6rydNx0wSbM6bDD14UExJ2rdhecLJA4 g==;
X-CSE-ConnectionGUID: ATbTKaxBQbeQS1I7VIgMHA==
X-CSE-MsgGUID: skrbHXaSTfGGZgIhvYWvQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899709"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899709"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:28 -0800
X-CSE-ConnectionGUID: Y3mLlZImTWCbe8vmGyD90A==
X-CSE-MsgGUID: Q2ISzvXsQm2GfihXQGXpJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379521"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:26 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Fri, 11 Dec 2026 15:30:57 +0100
Subject: [PATCH 05/16] lib/iga64_macros: fix caching policy for load/store
 on xe2 platforms
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-xe3p_lib_changes-v1-5-93a5a8f34274@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
In-Reply-To: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=15905;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=UQygW05fdc4nw4QrSPu9Ytg4/w5HTU5PG1gTe/HltbI=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrHAkyIQXDvN9fDY19kLG17Omo2wvN9ixOMmUe8
 l6KONTdQr6JAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxwJMgAKCRAjYrKT3hD9
 17ICDACLFZc1nEIkolTdvqZENHnR9c7DqS3A43qhIMzD0EvE9Be1eV2vfRen254N5P6IfpaZ98Q
 ifnidZbFIqx7nyW2fXKorGhBo0Lwu25I/YWUoX0pTAvYDiL4H5ao1KO1GGjJkqUQewkpwqvyDhX
 W/bQ5Yh4SQtE9L4Z5vcryGjK1VPq+wYTmBjJ2lIMbuuUs4yVcf86ci2L2CMBpaDG3gQVX3RTxC2
 kURXCeoVLox2MKnrLG1oDAwLhqTpAzZTQ6Oj6Nm+JbBG+p1FdeNFmm1KJwo3Lq6tK72rGYRG2jB
 cbyiICyR+NQPS+gK3oQqdE3oRxAdlsaxuMzGAj0epiO8XyXljizwoQJ7tsy9lqG+tRPt0Tx8SgE
 lG2fNNuD4funvv7H2hVmUtPZfopNIF55KEwgoNIAi9LWOFQah1gVjGMFW2BbgzMJTx4YSe00Vfp
 WG768uVBGURoNTmqjWZ5VmDaS/FELu6eNIXIdY0XVhX4r9cUzXc5svM6HdGA0iO7SM5yE=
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

Xe2 platforms used default caching policy. It prevented workload
for detecting changes in debug surface made by userspace.
Enforce uncached accesses as in other platforms.

Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_fill.c.gen.iga64_codes.c                |   2 +-
 lib/gpgpu_shader.c.gen.iga64_codes.c              |  14 +-
 lib/iga64_macros.h                                |   4 +-
 tests/intel/xe_eudebug_online.c.gen.iga64_codes.c | 185 ++++++++++++++++++++++
 tests/intel/xe_exec_sip.c.gen.iga64_codes.c       |   2 +-
 tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c |   9 +-
 6 files changed, 199 insertions(+), 17 deletions(-)

diff --git a/lib/gpgpu_fill.c.gen.iga64_codes.c b/lib/gpgpu_fill.c.gen.iga64_codes.c
index b10e1544ba66..f54c32afaa25 100644
--- a/lib/gpgpu_fill.c.gen.iga64_codes.c
+++ b/lib/gpgpu_fill.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 2d1cdb2fd7d6e9b7f605a91a9d431c9d
+#define MD5_SUM_IGA64_ASMS 6bc130f820f6031eb017bb5945f612c0
 
 struct iga64_template const iga64_code_xe3p_gpgpu_fill[] = {
 	{ .gfx_ver = 3500, .size = 144, .code = (const uint32_t []) {
diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
index 18ad7e5fb34f..25621f9366a9 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 5d2c3c78d62dc5f3fa13ae55aa5a464c
+#define MD5_SUM_IGA64_ASMS 2e95a2f5bfc69c6a74f2fb4569ba3fc4
 
 struct iga64_template const iga64_code_read_a64_d32[] = {
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
@@ -85,7 +85,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
 		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
 		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
 		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
-		0x80032031, 0x1f0c0000, 0xd0061e8c, 0x04000000,
+		0x80032031, 0x1f0c0000, 0xd0061e8c, 0x04800000,
 		0x80000061, 0x30014220, 0x00000000, 0x00000000,
 		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
 		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
@@ -242,7 +242,7 @@ struct iga64_template const iga64_code_write_on_exception[] = {
 		0x80000965, 0x03058220, 0x02008010, 0xc0ded003,
 		0x80000961, 0x30014220, 0x00000000, 0x00000000,
 		0x80001a70, 0x00018220, 0x12000304, 0xc0ded004,
-		0x84032031, 0x00000000, 0xd00e0494, 0x04000000,
+		0x84032031, 0x00000000, 0xd00e0494, 0x04800000,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
@@ -399,7 +399,7 @@ struct iga64_template const iga64_code_media_block_write[] = {
 		0x80001940, 0x04558220, 0x02000454, 0x00000000,
 		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
 		0x80000061, 0x04754220, 0x00000000, 0x00000003,
-		0x80032031, 0x00000000, 0xd00e0494, 0x04000000,
+		0x80032031, 0x00000000, 0xd00e0494, 0x04800000,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
@@ -521,7 +521,7 @@ struct iga64_template const iga64_code_media_block_write_aip[] = {
 		0x80001940, 0x04558220, 0x02000454, 0x00000000,
 		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
 		0x80000061, 0x04754220, 0x00000000, 0x00000003,
-		0x80032031, 0x00000000, 0xd00e0494, 0x04000000,
+		0x80032031, 0x00000000, 0xd00e0494, 0x04800000,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
@@ -629,7 +629,7 @@ struct iga64_template const iga64_code_common_target_write[] = {
 		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
 		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
 		0x80000061, 0x1e754220, 0x00000000, 0x0000000f,
-		0x80032031, 0x00000000, 0xd00e1e94, 0x04000000,
+		0x80032031, 0x00000000, 0xd00e1e94, 0x04800000,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
@@ -781,7 +781,7 @@ struct iga64_template const iga64_code_jump_dw_neq[] = {
 		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
 		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
 		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
-		0x80032031, 0x1f0c0000, 0xd0061e8c, 0x04000000,
+		0x80032031, 0x1f0c0000, 0xd0061e8c, 0x04800000,
 		0x80000061, 0x30014220, 0x00000000, 0x00000000,
 		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
 		0x84000020, 0x00004000, 0x00000000, 0xffffff90,
diff --git a/lib/iga64_macros.h b/lib/iga64_macros.h
index 17acac4d0ed8..79d585cb683c 100644
--- a/lib/iga64_macros.h
+++ b/lib/iga64_macros.h
@@ -76,8 +76,8 @@
 #define SET_SHARED_SPACE_ADDR(dst, y, width) SET_SHARED_MEDIA_A2DBLOCK_PAYLOAD(dst, y, width)
 #define SET_THREAD_SPACE_ADDR(dst, x, y, width) SET_THREAD_MEDIA_A2DBLOCK_PAYLOAD(dst, x, y, width)
 #if GFX_VER < 3000
-#define LOAD_SPACE_DW(dst, src) send.tgm (1)	dst	src	null:0	0x0	0x62100003
-#define STORE_SPACE_DW(dst, src) send.tgm (1)	null	dst	null:0	0x0	0x64000007
+#define LOAD_SPACE_DW(dst, src) send.tgm (1)	dst	src	null:0	0x0	0x62120003 // load_block2d.tgm.d32.a32.uc.uc  bti[0][A]
+#define STORE_SPACE_DW(dst, src) send.tgm (1)	null	dst	null:0	0x0	0x64020007 // store_block2d.tgm.d32.a32.uc.uc  bti[0][A]
 #elif GFX_VER < 3500
 #define LOAD_SPACE_DW(dst, src) send.ugm (1)	dst	src	null:0	0x0	0x2120003
 #define STORE_SPACE_DW(dst, src) send.ugm (1)	null	dst	src:1	0x0	0x2020007
diff --git a/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c b/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
new file mode 100644
index 000000000000..9b97c8ef8ec8
--- /dev/null
+++ b/tests/intel/xe_eudebug_online.c.gen.iga64_codes.c
@@ -0,0 +1,185 @@
+// SPDX-License-Identifier: MIT
+// Generated using Intel Graphics Assembler 1.1.0-int
+
+#include "gpgpu_shader.h"
+
+#define MD5_SUM_IGA64_ASMS 30e6842da49b20a25956f297e7d6ed6b
+
+struct iga64_template const iga64_code_store_sr0_0[] = {
+	{ .gfx_ver = 3500, .size = 52, .code = (const uint32_t []) {
+		0x00000961, 0x05050220, 0x00007000, 0x00000000,
+		0x80000961, 0x04050330, 0x00000104, 0x00000000,
+		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
+		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
+		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
+		0x80000069, 0x04558220, 0x02000014, 0x00000002,
+		0x80001940, 0x04558220, 0x02000454, 0x00000000,
+		0x80000040, 0x04658220, 0x02000064, 0x00000000,
+		0x80000061, 0x04754220, 0x00000000, 0x00000003,
+		0x00032033, 0x00000000, 0xf002040c, 0x8007050c,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 3000, .size = 52, .code = (const uint32_t []) {
+		0x00000961, 0x05050220, 0x00007000, 0x00000000,
+		0x80000961, 0x04050330, 0x00000104, 0x00000000,
+		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
+		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
+		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
+		0x80000069, 0x04558220, 0x02000014, 0x00000002,
+		0x80001940, 0x04558220, 0x02000454, 0x00000000,
+		0x80000040, 0x04658220, 0x02000064, 0x00000000,
+		0x80000061, 0x04754220, 0x00000000, 0x00000003,
+		0x00032031, 0x00000000, 0xf00e040c, 0x0080050c,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
+		0x00000961, 0x05050220, 0x00007000, 0x00000000,
+		0x800c0961, 0x04054220, 0x00000000, 0x00000000,
+		0x80000069, 0x04558220, 0x02000014, 0x00000002,
+		0x80001940, 0x04558220, 0x02000454, 0x00000000,
+		0x80000040, 0x04658220, 0x02000064, 0x00000000,
+		0x80000061, 0x04754220, 0x00000000, 0x00000003,
+		0x00032031, 0x00000000, 0xd00e0494, 0x04800000,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 0, .size = 0, .code = (const uint32_t []) {
+
+	}}
+};
+
+struct iga64_template const iga64_code_pagefault_one_of_many[] = {
+	{ .gfx_ver = 3500, .size = 44, .code = (const uint32_t []) {
+		0x000c0061, 0x1e054330, 0x00000000, 0x00000000,
+		0x00000061, 0x1e054330, 0x00000123, 0x45678000,
+		0x00000061, 0x1e254220, 0x00000000, 0x0000003f,
+		0x00000061, 0x1e454220, 0x00000000, 0x0000003f,
+		0x00000061, 0x1e754220, 0x00000000, 0x00000003,
+		0x0000005b, 0x14060220, 0x02020014, 0x01440064,
+		0x00001970, 0x00018220, 0x12001404, 0xc0ded000,
+		0x04032031, 0x1f0c0000, 0xf8061e0c, 0x00a00000,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 2000, .size = 44, .code = (const uint32_t []) {
+		0x000c0061, 0x1e054330, 0x00000000, 0x00000000,
+		0x00000061, 0x1e054330, 0x00000123, 0x45678000,
+		0x00000061, 0x1e254220, 0x00000000, 0x0000003f,
+		0x00000061, 0x1e454220, 0x00000000, 0x0000003f,
+		0x00000061, 0x1e754220, 0x00000000, 0x00000003,
+		0x0000005b, 0x14040220, 0x02020014, 0x01440064,
+		0x00001970, 0x00018220, 0x12001404, 0xc0ded000,
+		0x04032031, 0x1f0c0000, 0xf8061e0c, 0x00a00000,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 0, .size = 0, .code = (const uint32_t []) {
+
+	}}
+};
+
+struct iga64_template const iga64_code_e64b_store_arf[] = {
+	{ .gfx_ver = 3500, .size = 96, .code = (const uint32_t []) {
+		0x80000061, 0x60010330, 0x00000104, 0x00000000,
+		0x800c0061, 0x0a054330, 0x00000000, 0x00000000,
+		0x800c0061, 0x0b054330, 0x00000000, 0x00000000,
+		0x80000961, 0x0a050220, 0x00008010, 0x00000000,
+		0x80000961, 0x0a150220, 0x00008020, 0x00000000,
+		0x80000961, 0x0a250220, 0x00008030, 0x00000000,
+		0x80000961, 0x0a350220, 0x00005010, 0x00000000,
+		0x80000061, 0x0a450220, 0x0000f040, 0x00000000,
+		0x80000061, 0x0a554220, 0x00000000, 0x00000001,
+		0x80000061, 0x0a654220, 0x00000000, 0x00000000,
+		0x80000961, 0x0a750220, 0x00007000, 0x00000000,
+		0x800c0961, 0x14054330, 0x00000000, 0x00000000,
+		0x80000041, 0x14050220, 0x02000064, 0x00100144,
+		0x80001940, 0x14050220, 0x02001404, 0x00100014,
+		0x80001941, 0x14058220, 0x02001404, 0x00000020,
+		0x80032033, 0x00000004, 0xf002140c, 0x96040a0c,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000001, 0x00010000, 0xf0000000, 0x00000000,
+		0x8000c033, 0x0b000006, 0xf002140c, 0x96000000,
+		0x80000061, 0x30014220, 0x00000000, 0x00000000,
+		0x80008070, 0x00018220, 0x12000b64, 0x00000000,
+		0x84000020, 0x00004000, 0x00000000, 0xffffffc0,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 0, .size = 0, .code = (const uint32_t []) {
+
+	}}
+};
+
+struct iga64_template const iga64_code_e64b_atomic_write_page_fault[] = {
+	{ .gfx_ver = 3500, .size = 44, .code = (const uint32_t []) {
+		0x80000061, 0x60014220, 0x00000000, 0xc0ded000,
+		0x80000061, 0x60114220, 0x00000000, 0xc0ded001,
+		0x800c0061, 0x14054330, 0x00000000, 0x00000000,
+		0x80000061, 0x14054220, 0x00000000, 0xdeadbeaf,
+		0x800c0061, 0x1e054330, 0x00000000, 0x00000000,
+		0x800c0061, 0x1f054330, 0x00000000, 0x00000000,
+		0x800c1b61, 0x20050220, 0x00001404, 0x00000000,
+		0x80012033, 0x00000004, 0xf0021e14, 0x900b200c,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 0, .size = 0, .code = (const uint32_t []) {
+
+	}}
+};
+
+struct iga64_template const iga64_code_e64b_atomic_read_page_fault[] = {
+	{ .gfx_ver = 3500, .size = 32, .code = (const uint32_t []) {
+		0x80000061, 0x60014220, 0x00000000, 0xc0ded000,
+		0x80000061, 0x60114220, 0x00000000, 0xc0ded001,
+		0x800c0061, 0x1e054330, 0x00000000, 0x00000000,
+		0x800c0061, 0x1f054330, 0x00000000, 0x00000000,
+		0x80012033, 0x20000006, 0xf0021e14, 0x900a0000,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 0, .size = 0, .code = (const uint32_t []) {
+
+	}}
+};
+
+struct iga64_template const iga64_code_e64b_write_page_fault[] = {
+	{ .gfx_ver = 3500, .size = 36, .code = (const uint32_t []) {
+		0x80000061, 0x60014220, 0x00000000, 0xc0ded000,
+		0x80000061, 0x60114220, 0x00000000, 0xc0ded001,
+		0x800c0061, 0x14054330, 0x00000000, 0x00000000,
+		0x80000061, 0x14054220, 0x00000000, 0xdeadbeaf,
+		0x800c0061, 0x1e054330, 0x00000000, 0x00000000,
+		0x80012033, 0x00000004, 0xf0021e0c, 0x9404140c,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 0, .size = 0, .code = (const uint32_t []) {
+
+	}}
+};
+
+struct iga64_template const iga64_code_e64b_read_page_fault[] = {
+	{ .gfx_ver = 3500, .size = 28, .code = (const uint32_t []) {
+		0x80000061, 0x60014220, 0x00000000, 0xc0ded000,
+		0x80000061, 0x60114220, 0x00000000, 0xc0ded001,
+		0x800c0061, 0x1e054330, 0x00000000, 0x00000000,
+		0x80012033, 0x1f000006, 0xf0021e0c, 0x9c000000,
+		0x80000001, 0x00010000, 0x20000000, 0x00000000,
+		0x80000001, 0x00010000, 0x30000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 0, .size = 0, .code = (const uint32_t []) {
+
+	}}
+};
diff --git a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
index 0c4ac68703ba..8d6be234331e 100644
--- a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
+++ b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS fdb3ae17244425efcb12e3fda0679efa
+#define MD5_SUM_IGA64_ASMS f580d50b24d551b8ef2f5f1fa0ad7d43
 
 struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
 	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
diff --git a/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c b/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
index fe0edfe866b7..8ed55e2dc758 100644
--- a/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
+++ b/tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS ba37a1e020e016887839753e42d4eb01
+#define MD5_SUM_IGA64_ASMS c9681e16fe48f96df83a486d696d0af3
 
 struct iga64_template const iga64_code_xe_l2_prefetch_fault_prefetch[] = {
 	{ .gfx_ver = 3500, .size = 28, .code = (const uint32_t []) {
@@ -21,14 +21,11 @@ struct iga64_template const iga64_code_xe_l2_prefetch_fault_prefetch[] = {
 };
 
 struct iga64_template const iga64_code_xe_prefetch_fault_prefetch[] = {
-	{ .gfx_ver = 3500, .size = 28, .code = (const uint32_t []) {
+	{ .gfx_ver = 3500, .size = 16, .code = (const uint32_t []) {
 		0x80000061, 0x60014220, 0x00000000, 0xc0ded000,
 		0x80000061, 0x60114220, 0x00000000, 0xc0ded001,
 		0x800c0061, 0x1e054330, 0x00000000, 0x00000000,
-		0x80012033, 0x00000004, 0xf0091e0c, 0x9c000000,
-		0x80000001, 0x00010000, 0x20000000, 0x00000000,
-		0x80000001, 0x00010000, 0x30000000, 0x00000000,
-		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+		0x80012533, 0x00000004, 0xf0091e0c, 0x9c000000,
 	}},
 	{ .gfx_ver = 0, .size = 0, .code = (const uint32_t []) {
 

-- 
2.55.0

