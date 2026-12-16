Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15458606A695
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mN3SS1i/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E3F810EC08;
	Wed, 16 Dec 2026 10:31:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD2A81126D8
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416092; x=1828952092;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=w1I2gbYi+s8aCxprJ/7blNUMCqidqgK+Fv3cB1x9TFY=;
 b=mN3SS1i/uNDPqqcDLrc10eV0D4AyrfWLlk03Q6HRMdgJYErMgoZbnKEE
 t5KNJcYTmE/VSAlRAPetnuctCNoeT+UkwfTT7Q15/Q/8KTib16459pYOS
 ADwh3gfCC5EvI8JfpJmkFGWY5pjebBHZmoNqFsdvjKyMiWwI7sjq5wIc4
 i7vw9E5HFjkgjUEWkYdcuhXwDJKX+BAyBSKxS/NmvSnhVccwruoYfHRYU
 S/NJNwAVXHBS+FwWS8jRfJGSsQoHTq2d2c9tbI+h/BAQDlwLql1OJlurI
 37hlOVQBJo4o29VcvNu4kK2iUrYea/YLE/cApzH8hZcYoKbD/jdzidUIn A==;
X-CSE-ConnectionGUID: BSaBQQOSTLWJwEG0il/Cfw==
X-CSE-MsgGUID: GvZe6/zGRDuWrC9CMx2ycQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422252"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422252"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:51 -0800
X-CSE-ConnectionGUID: h9q2haCTRCijsVWrOWTD6g==
X-CSE-MsgGUID: hnKyZgZfREaVA3mBio5xOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097176"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:49 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:16 +0100
Subject: [PATCH v3 17/17] lib/gpgpu_shader: Avoid overwriting shader
 registers in SIP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-xe3p_lib_changes-v3-17-3d40ec2f4e17@intel.com>
References: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
In-Reply-To: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=8159;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=7MnPf6Jn9fidIJYUAPmMvEiK9qmCJQSrn+5VCL1gG2w=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQJnNc8Nkcw2hSq5WGXX33w7/it1Z4KwygTj
 TjYyF3XEk+JAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkCQAKCRAjYrKT3hD9
 19N9C/wKGW7SwSyZOLOtNRN4hGS9BLxExQpuI+Cp9QOvi8T4W+bJ0lixExer88vVlgYvdm4L8uF
 pBujV98TTQW2+rZqyGv1zcDE3pUqihFKvS1Ib+gWxb3TKuzud3HtOO/znj0LAx7DXWlkV/sHVi3
 D62UqT5jzHXq5DnY3pBubb7HgVqlUWQPhom8Yht2n4IBklKrWSfb8U0lrarHLFX/8TOy4rfs8XW
 lUYM5HxexwMrTFDuKwETnaSHsq58H4m5zgnUUN1xqXRlJMmOY5w9brrLKQ/LW2BxvTuV5tH91GG
 vg5wnl9C3HA0UfXUJZRItrcaEfNFR73pTgUvOZ5AeWko7JkwCwJL+zFULDgPhyxYIh8p17Tzy10
 TryK+nui9N3hYyYkgak8Vo+PA3PnZ+PoF63IVNRLlpdNHzAVWHp2wHETRqc2PqLiqww8qM+OvA6
 eVSZ2rfGf+I6YTQ5tfXbr7sqcZobFJpvLofv4p6eBddErHA2wBqF0fWjH0ea77o33ccsM=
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

From: Jakub Legowski <jakub.legowski@intel.com>

The SIP reuses r4/r5, which the application shader uses
to calculate store addresses and hold payload data. If an
asynchronous interrupt occurs during address calculation, SIP
overwrites values still needed by the shader after resume.

Use r6/r7 for SIP AIP stores for the end of SIP to avoid
these register collisions.

Signed-off-by: Jakub Legowski <jakub.legowski@intel.com>
Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c                   |  6 +--
 lib/gpgpu_shader.c.gen.iga64_codes.c | 96 ++++++++++++++++++------------------
 2 files changed, 51 insertions(+), 51 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 17e811f68a2f..ae6afad5528d 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -756,9 +756,9 @@ void gpgpu_shader__write_aip(struct gpgpu_shader *shdr, uint32_t y_offset)
 {
 	emit_iga64_code(shdr, media_block_write_aip, R"(
 // Payload
-(W)	mov(1)		r5.0:ud		cr0.2:ud
-	SET_THREAD_SPACE_ADDR(r4, 0, ARG(0):ud, 4)
-(W)	STORE_SPACE_DW(r4, r5)
+(W)	mov(1)		r7.0:ud		cr0.2:ud
+	SET_THREAD_SPACE_ADDR(r6, 0, ARG(0):ud, 4)
+(W)	STORE_SPACE_DW(r6, r7)
 	)", y_offset);
 }
 
diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
index 9c175135f25a..8d7632f76c17 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 6b0b6d240086adcb6ac96a61f002839e
+#define MD5_SUM_IGA64_ASMS e614c67e34672da2dd56b810318b1948
 
 struct iga64_template const iga64_code_read_a64_d32[] = {
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
@@ -423,79 +423,79 @@ struct iga64_template const iga64_code_write_aip[] = {
 
 struct iga64_template const iga64_code_media_block_write_aip[] = {
 	{ .gfx_ver = 3500, .size = 52, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008020, 0x00000000,
-		0x80000961, 0x04050330, 0x00000104, 0x00000000,
-		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
-		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
-		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
-		0x80000069, 0x04558220, 0x02000014, 0x00000002,
-		0x80001940, 0x04558220, 0x02000454, 0x00000000,
-		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
-		0x80000061, 0x04754220, 0x00000000, 0x00000003,
-		0x80032033, 0x00000000, 0xf002040c, 0x8007050c,
+		0x80000961, 0x07050220, 0x00008020, 0x00000000,
+		0x80000961, 0x06050330, 0x00000104, 0x00000000,
+		0x80000040, 0x06258220, 0x06000124, 0xffffffff,
+		0x80000040, 0x06358220, 0x06000134, 0xffffffff,
+		0x80000040, 0x06458220, 0x06000124, 0xffffffff,
+		0x80000069, 0x06558220, 0x02000014, 0x00000002,
+		0x80001940, 0x06558220, 0x02000654, 0x00000000,
+		0x80000040, 0x06658220, 0x02000064, 0xc0ded000,
+		0x80000061, 0x06754220, 0x00000000, 0x00000003,
+		0x80032033, 0x00000000, 0xf002060c, 0x8007070c,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008020, 0x00000000,
-		0x80000969, 0x04058220, 0x02000014, 0x00000002,
-		0x80001940, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
-		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
-		0x80001940, 0x04050330, 0x02000104, 0x00000404,
-		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
+		0x80000961, 0x07050220, 0x00008020, 0x00000000,
+		0x80000969, 0x06058220, 0x02000014, 0x00000002,
+		0x80001940, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06158220, 0x02000064, 0xc0ded000,
+		0x8000195b, 0x06040220, 0x02020604, 0x01240614,
+		0x80001940, 0x06050330, 0x02000104, 0x00000604,
+		0x80032031, 0x00000000, 0xfb08060c, 0x00a0070c,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008040, 0x00000000,
-		0x80000969, 0x04058220, 0x02000024, 0x00000002,
-		0x80001940, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
-		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
-		0x80001940, 0x04050330, 0x02000104, 0x00000404,
-		0x80009031, 0x00000000, 0xfb08040c, 0x00a0050c,
+		0x80000961, 0x07050220, 0x00008040, 0x00000000,
+		0x80000969, 0x06058220, 0x02000024, 0x00000002,
+		0x80001940, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
+		0x8000195b, 0x06040220, 0x02020604, 0x01440624,
+		0x80001940, 0x06050330, 0x02000104, 0x00000604,
+		0x80009031, 0x00000000, 0xfb08060c, 0x00a0070c,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008020, 0x00000000,
-		0x80000969, 0x04058220, 0x02000014, 0x00000002,
-		0x80001940, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
-		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
-		0x80001940, 0x04050330, 0x02000104, 0x00000404,
-		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
+		0x80000961, 0x07050220, 0x00008020, 0x00000000,
+		0x80000969, 0x06058220, 0x02000014, 0x00000002,
+		0x80001940, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06158220, 0x02000064, 0xc0ded000,
+		0x8000195b, 0x06040220, 0x02020604, 0x01240614,
+		0x80001940, 0x06050330, 0x02000104, 0x00000604,
+		0x80032031, 0x00000000, 0xfb08060c, 0x00a0070c,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 1250, .size = 48, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008040, 0x00000000,
-		0x80030961, 0x04054220, 0x00000000, 0x00000000,
-		0x80000069, 0x04058220, 0x02000024, 0x00000002,
-		0x80001940, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
-		0x80000061, 0x04454220, 0x00000000, 0x00000003,
-		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
+		0x80000961, 0x07050220, 0x00008040, 0x00000000,
+		0x80030961, 0x06054220, 0x00000000, 0x00000000,
+		0x80000069, 0x06058220, 0x02000024, 0x00000002,
+		0x80001940, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
+		0x80000061, 0x06454220, 0x00000000, 0x00000003,
+		0x80000061, 0x06850220, 0x000000a4, 0x00000000,
 		0x80001901, 0x00010000, 0x00000000, 0x00000000,
-		0x80004031, 0x00000000, 0xc0000414, 0x02a00000,
+		0x80004031, 0x00000000, 0xc0000614, 0x02a00000,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 0, .size = 44, .code = (const uint32_t []) {
-		0x80000161, 0x05050220, 0x00008040, 0x00000000,
-		0x80030161, 0x04054220, 0x00000000, 0x00000000,
-		0x80000069, 0x04058220, 0x02000024, 0x00000002,
-		0x80000140, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
-		0x80000061, 0x04454220, 0x00000000, 0x00000003,
-		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
-		0x80009031, 0x00000000, 0xc0000414, 0x02a00000,
+		0x80000161, 0x07050220, 0x00008040, 0x00000000,
+		0x80030161, 0x06054220, 0x00000000, 0x00000000,
+		0x80000069, 0x06058220, 0x02000024, 0x00000002,
+		0x80000140, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
+		0x80000061, 0x06454220, 0x00000000, 0x00000003,
+		0x80000061, 0x06850220, 0x000000a4, 0x00000000,
+		0x80009031, 0x00000000, 0xc0000614, 0x02a00000,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000101, 0x00010000, 0x00000000, 0x00000000,

-- 
2.55.0

