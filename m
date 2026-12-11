Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513FA606A325
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WzfUHEsn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C15A810EC49;
	Fri, 11 Dec 2026 14:38:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7188A113448
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999665; x=1828535665;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=zyVw66oZTDtSYZ5ePlTcghXShCOVsn0Bi5YuvXOtMa4=;
 b=WzfUHEsnSG+PspAbIXdcTCATKMlEA4WF4eOD6nn1o0ELpIRWHW6CJdVx
 qYNDPaR5/t0V9WweL/jUH1o3JrFsY3rMwQXm0BaPpNscYIVfOwaBg66N2
 TpcCAGvLnYj731TBDDo91HAl2+9pJKrsTSh47vf/JvVFmajwxYRbgBJKH
 h6SYzMowYc6zBlPB1GyEDN6oYF8sSKIbusqIYztryeQCnycDoA3317okJ
 J4/kCa52JdttNdNEFpr4J4FJCfQ7I4lMtai1oMiZMPD+rIDHwaDW3XXl5
 2OaboRqJ+q9jpbzObqATI23zYVY4uSC5+k2WE+4qAzqmU1mptFIUM5gr8 g==;
X-CSE-ConnectionGUID: nhWcMD5fQsixiByLNJd6HA==
X-CSE-MsgGUID: n8l9w/bORCu0uEWbaHKvSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899749"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899749"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:42 -0800
X-CSE-ConnectionGUID: HkTud4BVT5OsqqqQdfC5ow==
X-CSE-MsgGUID: AFKrIUnzSZ6417Wl4RIXFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379562"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:39 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Fri, 11 Dec 2026 15:31:05 +0100
Subject: [PATCH 13/16] lib/gpgpu_shader: do not add sync.nop after nop
 instruction
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-xe3p_lib_changes-v1-13-93a5a8f34274@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
In-Reply-To: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1892;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=5/wAicweqpmuxbs9vV5YYVFabmVtzake02Qfo1Y0pE0=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrHAk1qeAeBwNscAasIQpnIq7c9bg9NeKcg0QhU
 80nSSQcIzGJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxwJNQAKCRAjYrKT3hD9
 1yuxC/9YteUKOB7rdT8F4YkLu3KydJGXFIAH0OdPeElv5ofPzCYfG3IODKpOX/+GVXJQ/zbMwGO
 2nlmnHSy/8QzGLaAqYEQ4BQeNMqwJWHAp7EGqSDUzv8UwgWonulaGPVe+MMX17zo5azk3e9KAel
 SGB8kswoALfLrKGvzpFkF+3dWGJK9JN0pJckZxYEbwpR27VyFLQw7Zb1fMmQoZ6g98Al4PYH/Ml
 jmH9sWX61tmaiUxSEc+E9Wx8knD8vLvhQ+inMOm0G66AVeQWBDOZy6ChlCpj7PeY+V0A6x8lSgW
 9QR8AuNwqAXA5GVuRPJPPthChI4SIR62by9j6WFOQvYML0YkufjvJM1m88Lsi8/jLJSffz+uUNB
 AZlenQzKSbriT/e51+GAw6QTwip0UGaCeqGwkw4efZXl2IEsEB8c2mDxroNeeVu+d/1T7MWVuFO
 BEo4Mt8+I8GiSYTZvsxx9Bo3wDUMRXKohztKdDCPx5MIzqABeSarQmu+/aQwZfHAFPKII=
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

Compiler sometimes adds synchronization instruction (sync.nop)
at the end of the assembly snippet with default compilation
options.
We do not need this, and it can affect tests as they often assumes
that nop snipped is single instruction.

Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c                   | 1 +
 lib/gpgpu_shader.c.gen.iga64_codes.c | 9 ++-------
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 91c08ecc4c0d..b7730943beca 100644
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
index b7629e8c4b34..2cc983f688fc 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS db7c9b6abeeffb7891b54c2e682bdac1
+#define MD5_SUM_IGA64_ASMS 4f1e48eeabe8e0bc36f9ca62f5db391c
 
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

