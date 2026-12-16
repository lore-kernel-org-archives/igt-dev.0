Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0007606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QRgUaxeD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92DA411271A;
	Wed, 16 Dec 2026 10:28:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A43121126DD
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416087; x=1828952087;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=joe4t+pcPutK4YktL4Fsa302T/d4DKJe05GFYNRrxho=;
 b=QRgUaxeDtSHqf0Jnoggd5ni4EowSs8b/E714eDbT1E/aaxDtdz50uloV
 wL/Ixtd4U+qZoeExTyiFW3MNNWGOEAv33s8FJ+n+SIQvPa/Bared2mc6R
 nqZWPrJApTzL5vacIkR1UTRdSdOrfNWQyNuUNqQDof2r8Lv8Ycl/P4+Hg
 /zQvhjxXzAUA1PhgfUtXc3uKwhBO+y/mKWbzTCQ+p7bvUmXEVqgm97NjP
 p6GWyN+uRq7T8zqjnXpR36LilO6tHO9Cq80tLDjbNzQkJ8RT1pVTJEpoM
 uZXfn5WAVA9uWRiaRVnWlmHba/YDaSfqW+AKQal+lKGkkw5gySnHWAdAG w==;
X-CSE-ConnectionGUID: /mwxOq0HSrSvovZpsWq0eQ==
X-CSE-MsgGUID: F356twNuRWa3TK+GaN4BRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422241"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422241"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:46 -0800
X-CSE-ConnectionGUID: ndtakwUWQdi8td2B58hWiw==
X-CSE-MsgGUID: IP7+wwN/QvOK3+ZNMolLgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097137"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:44 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:13 +0100
Subject: [PATCH v3 14/17] lib/gpgpu_shader: do not add sync.nop after nop
 instruction
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-xe3p_lib_changes-v3-14-3d40ec2f4e17@intel.com>
References: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
In-Reply-To: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1961;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=Z0vG1Ybp+WXv12CITkAPGReI+psJ6RWzWyx38j0nFHs=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQIEgIbuRhrtk7kOxX3ZHsQh3lhibIRn+LdN
 EmrgNfz/oeJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkCAAKCRAjYrKT3hD9
 12KYDACwgR2ehDm7NOFi9htqaDhg+IGEm+i/G3R9+A/5bx3dQoNGODvYiWbLCETlYLi6s3SxLFg
 o2oJYTlSE83sIamSjszrpf6p79xLx1U/vHLT01L6VBG2YSrpVB+mVk+n0jn22ejupG7e/lltzKP
 1XSlyo91ULKu0//lyosWDDp9jonxErk+/fjnvqxXgkKOjFVBMryWvkfL0CasNDVNBpzBxn0tD9B
 j/jWYubV92raFNKW39wWJpoLJgmwuNi6C8u7BydBVPJLD7m/gR/adDjHYsSNw32/BTmdgIFrz2Y
 cvyy0cSafsXA+SBOLN4A/APnvTfKKGQHuUTCY9GOko1PP4N+9iCWGTIEz/2zQ/r0twSgJwmMfUH
 h9/vdeWx9xX38fp3m8hdHVFkveAe7ZUcZDd5+nN7BBI8jBL3qO9CKelA0SCpHZDDfk+iThpt5u7
 Ikb1QKlF5rrPWqPliSSQUKLkUEH8oAoNghJtxEiX9RBjmGNSVfb5SS8swFg6egnpfyy3c=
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
index 85838fe6d053..f211ea320c24 100644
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
index 6fbabb86fcd8..9c175135f25a 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS b695279316f790e0c7c0ba9a6427e970
+#define MD5_SUM_IGA64_ASMS 6b0b6d240086adcb6ac96a61f002839e
 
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

