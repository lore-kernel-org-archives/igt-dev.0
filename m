Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CF3606A321
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nMzhmJZ1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E61B10ECFB;
	Tue, 15 Dec 2026 16:00:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6ABF10ED2A
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349656; x=1828885656;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=lFZidWFp6MftkkC2jtDd6FcyzsHjgHSHSEImRYZ2tX8=;
 b=nMzhmJZ1AMBINYWMQ1QrrrkIdNsFJDAUmPRPEH5b9dfa3RQh1yehyNcj
 2UZjZfBofIFVqPdAovpydr21934ednjuiWz2oZ/OOZfmi78itDhe8uy2o
 Pk354P4HloH/IdUqvwJMMpbekzz4n+ZVGqx5s2cT3bThnAFlbLv63HPwh
 UANurQ75q4zF9TFsqGsxiZfub1BPwzt15zwE0cBTK8xndp8C8gO0SorP6
 WUi5my9W9as0xoVXqsvYs7GbDlFQfApT/dcDgTMosJ6oyGHaonwAqpCNq
 8h61yH+C8XGXvhjqdWkuy6sJbzi4c/kTlSoWX/GFhNMc/KvFRCgODzePo A==;
X-CSE-ConnectionGUID: Dt8ZLAPhRqKdvffWTfL/Yw==
X-CSE-MsgGUID: gbXyr0aMS/ewXkqFF9K5sA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663536"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663536"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:35 -0800
X-CSE-ConnectionGUID: njF45zZ2R/Oil0ZHLeseUQ==
X-CSE-MsgGUID: 9TCFnK8ISkm1b5jl1rYHYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970234"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:34 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:20 +0100
Subject: [PATCH v2 14/17] lib/gpgpu_shader: do not add sync.nop after nop
 instruction
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-14-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1961;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=lFZidWFp6MftkkC2jtDd6FcyzsHjgHSHSEImRYZ2tX8=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrIWCKUU3zuwC61GjR5Ylz4vmDtxn03lrWoA2zN
 mWZXtXBiDSJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayFgigAKCRAjYrKT3hD9
 1/ORC/9zHqNZdgcesmBhaZRcsZWom/+2xpKh3oPptRwo2E1gClVZtKPDJQrgmN6Ig9zmhcUETz0
 QUyGf05tQb4MZn77HlEMyzdJNeQRLqP45YyIv8ancfPWnQ5kreQ/6V70IIGu1PWSF1InZmbxpO7
 GU5HdpaB2sJFIyEy7E7VzcJOTn2Bc0n5vTlMHRRWePlk7IgAPXD6L+59L+XTv2Bhzjy658NcCkB
 AM+oSPe6vccS/5EUkqiEU6e2mYy9nzXeSVqXn9khSsIDA4jHn61st2rPaWEbqfyZEJ9KBsRdKA8
 ZK5r9e3A74mdxWZ/JcGQkzu8VieLkUgmjJrv6GNtRe+xsZa9Mbj4u81xphbEQ8AcvYTm2np7CVC
 VA9wJxCFPAHnhIW8K3TdueBBAxfufGvkb15UnHUTiBBJZ/+1Uw59CDCrfFY/ltfDnUC4sp06CkN
 kP8q/eapNk4kxji1Gf2LHTETbRA0AJdKBpYd3A289wyRzxP91JbPheo38W5qTt5Ok91Ns=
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

Compiler sometimes adds synchronization instruction (sync.nop)
at the end of the assembly snippet with default compilation
options.
We do not need this, and it can affect tests as they often assumes
that nop snipped is single instruction.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c                   | 1 +
 lib/gpgpu_shader.c.gen.iga64_codes.c | 9 ++-------
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 5a06892b30f7..5a4cae9d0bf1 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -546,6 +546,7 @@ void gpgpu_shader__wait(struct gpgpu_shader *shdr)
 void gpgpu_shader__nop(struct gpgpu_shader *shdr)
 {
 	emit_iga64_code(shdr, nop, R"(
+#define IGA64_FLAGS ""
 (W)	nop
 	)");
 }
diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
index a260c4b4aa6e..d21f23d7c762 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 3791fa469435fc603dc142cdf9c7470d
+#define MD5_SUM_IGA64_ASMS 1eec31cce25b96a006139844fecc05fc
 
 struct iga64_template const iga64_code_read_a64_d32[] = {
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
@@ -753,13 +753,8 @@ struct iga64_template const iga64_code_eot[] = {
 };
 
 struct iga64_template const iga64_code_nop[] = {
-	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
-		0x00000060, 0x00000000, 0x00000000, 0x00000000,
-		0x80000901, 0x00010000, 0x00000000, 0x00000000,
-	}},
-	{ .gfx_ver = 0, .size = 8, .code = (const uint32_t []) {
+	{ .gfx_ver = 0, .size = 4, .code = (const uint32_t []) {
 		0x00000060, 0x00000000, 0x00000000, 0x00000000,
-		0x80000101, 0x00010000, 0x00000000, 0x00000000,
 	}}
 };
 

-- 
2.55.0

