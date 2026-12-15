Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FDA606A321
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nNYG1PNm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BD65112099;
	Tue, 15 Dec 2026 16:02:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3D6610ED0B
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349634; x=1828885634;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=dcSNKlYzDzjbQvavYRVreRiR762YA9MuuxgtpNWumWQ=;
 b=nNYG1PNm7u7aWT5N4lBO87e2KGDpXdc7XkwOYV+201syOF1lPnLSs+Ap
 p12RUXnGQ50F1hC2xGuppXn0oJfz9joTI7zeEQ8sr6IuIgxcgqOjEFpx3
 /yOLCBXkNvxGy7LWG2u7iOUQOLIAHttQ1ZbdQoyNxbmXwGmOgdQk02oXU
 kOkElt89NgzHoO3XiEfubnezeCbJ2+97Zokdt9NDALBNrFT3zfZUiPu1r
 hHXqlScdw04xvk7sEaMRBq52+auwn9eNcRtRnPXacKABOUGICEA7gCpze
 sxgA8L6Ym1Wzdc9cbXtwFCbZggZBWGWFNoW2rNhqlwX2snob1mg24Oiid w==;
X-CSE-ConnectionGUID: u5enSinARdKaSctI9tyn0Q==
X-CSE-MsgGUID: NbV/bGNbRBu4LoNRvCF9+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663519"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663519"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:13 -0800
X-CSE-ConnectionGUID: 7UfuvX0gSBSsEi1OtO8FyA==
X-CSE-MsgGUID: Z82yMYRWRRyKkx4NRbL8Dw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970137"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:12 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:07 +0100
Subject: [PATCH v2 01/17] lib/gpgpu_shader: remove VRT dependency in EOT shader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-1-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=4278;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=dcSNKlYzDzjbQvavYRVreRiR762YA9MuuxgtpNWumWQ=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrIWCEbKPMDk9rM6Y7o86y68i4jZ/7zNZYngtDj
 pzgiEqCwJWJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayFghAAKCRAjYrKT3hD9
 10CGC/99D2T8UWTdmxvVINRlu5w26oaeGspQBzro/KoGQPUdeKTQb9SZUKMqNCtsX3KNSLus+L7
 Ak+cKu91S/x3Kan29jYQdjdAOOhhWqo5dNzwzzbjx/132SrAfyzXyv3iULITaQxDsrwnJjLOmYN
 LVfqmPt/4i/QDCHsWNGa+AHg156jHnFI3+VFlAQxtG+nBlkdRONxg8Mvm8lSRVkozFwYEmbG+ka
 ADjNGHKzOZudfSYP8DNHkrylTs37yzFY32R6wzxQs9OUdv0/ZwnfJCXbzDcfKgiGjYj5YOlnSba
 Ixnl09EXL48y5BCGoCuQmT0aSSdJlHMon/HLrWxPOt5N4Mxq+EewGXt3JMUI2wpK2DsqE+pixBJ
 CbT7sxAalGebTbY6gqBCpLOlu9V0oSosQV9PXNWuy+hD3/OIThkrxgAqm4S1DHkNsVnmVN1Clq8
 hzAnNQgWnmAUeWAODOIOAjr3uRHMtFxjNG4QcbhL92fH8dhsQWKJIjnOm+C3eqy17xuvE=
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

r112+ HW workaround is required only for xe and xe2 platforms,
on the other side variable registers (VRT) are present since xe3.
So for xe3 we can drop the workaround. It allows to remove VRT dependency.
While at it the code can be simplified.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c                   | 24 ++++++++++--------------
 lib/gpgpu_shader.c.gen.iga64_codes.c | 33 +++++----------------------------
 2 files changed, 15 insertions(+), 42 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index e153c362f3a7..c0f7214e4874 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -579,24 +579,20 @@ void gpgpu_shader__nop(struct gpgpu_shader *shdr)
  */
 void gpgpu_shader__eot(struct gpgpu_shader *shdr)
 {
-	if (shdr->vrt == VRT_96)
-		emit_iga64_code(shdr, eot_vrt, R"(
-(W)	mov(8)		r80.0:ud	r0.0<8;8,1>:ud
-(W)	send.gtwy(8)	null		r80	src1_null	0	0x02000000	{EOT}
-		)");
-	else
-		emit_iga64_code(shdr, eot, R"(
+	emit_iga64_code(shdr, eot, R"(
+#if GFX_VER >= 3500
+(W)	sendg.gtwy(1)	null		r0:1	null		0x0		{EOT}
+#elif GFX_VER >= 3000
+(W)	send.gtwy(8)	null		r0	null		0		0x02000000	{EOT}
+#elif GFX_VER >= 1250
+// On xe1-2 platforms only r112+ registers can be used for EOT, bspec: 56815(xe2), 47443(xe)
 (W)	mov(8)		r112.0:ud	r0.0<8;8,1>:ud
-#if GFX_VER < 1250
-(W)	send.ts(16)	null		r112	null		0x10000000	0x02000010	{EOT,@1}
-
-#elif GFX_VER <= 3000
 (W)	send.gtwy(8)	null		r112	src1_null	0		0x02000000	{EOT}
-
 #else
-(W)	sendg.gtwy(1)	null		r0:1	null:0		0x0		{EOT}
+(W)	mov(8)		r112.0:ud	r0.0<8;8,1>:ud
+(W)	send.ts(16)	null		r112	null		0x10000000	0x02000010	{EOT,@1}
 #endif
-		)");
+	)");
 }
 
 /**
diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
index f70e62f2cc34..18ad7e5fb34f 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS fdc82d36ed261f1600eee32c6f881a54
+#define MD5_SUM_IGA64_ASMS 5d2c3c78d62dc5f3fa13ae55aa5a464c
 
 struct iga64_template const iga64_code_read_a64_d32[] = {
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
@@ -847,10 +847,12 @@ struct iga64_template const iga64_code_jump[] = {
 };
 
 struct iga64_template const iga64_code_eot[] = {
-	{ .gfx_ver = 3500, .size = 8, .code = (const uint32_t []) {
-		0x800c0061, 0x70050220, 0x00460005, 0x00000000,
+	{ .gfx_ver = 3500, .size = 4, .code = (const uint32_t []) {
 		0x8000c033, 0x00000001, 0x3000000c, 0x00000000,
 	}},
+	{ .gfx_ver = 3000, .size = 4, .code = (const uint32_t []) {
+		0x800cc031, 0x00000004, 0x3000000c, 0x00000000,
+	}},
 	{ .gfx_ver = 2000, .size = 8, .code = (const uint32_t []) {
 		0x800c0061, 0x70050220, 0x00460005, 0x00000000,
 		0x800f2031, 0x00000004, 0x3000700c, 0x00000000,
@@ -875,31 +877,6 @@ struct iga64_template const iga64_code_eot[] = {
 	}}
 };
 
-struct iga64_template const iga64_code_eot_vrt[] = {
-	{ .gfx_ver = 2000, .size = 8, .code = (const uint32_t []) {
-		0x800c0061, 0x50050220, 0x00460005, 0x00000000,
-		0x800f2031, 0x00000004, 0x3000500c, 0x00000000,
-	}},
-	{ .gfx_ver = 1270, .size = 12, .code = (const uint32_t []) {
-		0x80030061, 0x50050220, 0x00460005, 0x00000000,
-		0x80001901, 0x00010000, 0x00000000, 0x00000000,
-		0x80034031, 0x00000004, 0x3000500c, 0x00000000,
-	}},
-	{ .gfx_ver = 1260, .size = 8, .code = (const uint32_t []) {
-		0x800c0061, 0x50050220, 0x00460005, 0x00000000,
-		0x800f2031, 0x00000004, 0x3000500c, 0x00000000,
-	}},
-	{ .gfx_ver = 1250, .size = 12, .code = (const uint32_t []) {
-		0x80030061, 0x50050220, 0x00460005, 0x00000000,
-		0x80001901, 0x00010000, 0x00000000, 0x00000000,
-		0x80034031, 0x00000004, 0x3000500c, 0x00000000,
-	}},
-	{ .gfx_ver = 0, .size = 8, .code = (const uint32_t []) {
-		0x80030061, 0x50050220, 0x00460005, 0x00000000,
-		0x80039031, 0x00000004, 0x3000500c, 0x00000000,
-	}}
-};
-
 struct iga64_template const iga64_code_nop[] = {
 	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
 		0x00000060, 0x00000000, 0x00000000, 0x00000000,

-- 
2.55.0

