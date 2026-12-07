Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DB9606A31F
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 16:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AC5vNiXM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC11210F4B9;
	Mon,  7 Dec 2026 16:49:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6563710F4BC
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 16:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796662000; x=1828198000;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=NPUi2QO1e+drsAd6j4JmbpY68hGci5C/Bjbsme+GtVM=;
 b=AC5vNiXMJAw2XPmr28zR/bfymxZv0zUWgsslWBbjnn9TCyr09zdBkepX
 C/Z+ha7+reM/PEVJ+88dKv/dZArbEdv7rmYXE1BWxfM8dtkwWnPj5BNBf
 4zsc5jFYYfXNXL2jAAvBtePxQFD1mb5g42y5yvYGBRZyUHbXYnnptz/sN
 AB98NiJJCBesTt1YPXb6pXXQS2qIC+sDrm4/nYMJhC42Dr2vbR23f3qdr
 l2mQ6Bso7JpyhZVL7JuQHYiht/OMOmnbv/HjjLn4BwKjWb+rtf4BLTiyE
 5N6LqqXqF7ECPFDpSiqfBv3C4RNvlUAaXG0NjcrqF1Cn03gDTORy68FjB Q==;
X-CSE-ConnectionGUID: YH+Y5l/0SZSUujUEVcEfaQ==
X-CSE-MsgGUID: eVRWtE6OQQGXIxTTZao3oQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5598161"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5598161"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:40 -0800
X-CSE-ConnectionGUID: ILHkw1Q4RKK853MzHDyEsg==
X-CSE-MsgGUID: OIP1lW48R6y29RRNbYW9fA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15208277"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:38 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Mon, 07 Dec 2026 17:44:34 +0100
Subject: [PATCH 3/8] lib/gpgpu_shader: replace igt_require with igt_assert
 in emit_iga64_code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xe_exec_sip_xe3p-v1-3-245f870905be@intel.com>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=838;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=VaEcoxmCL0PcC90CUV0XFUi9kuY5eXhbayEYm0HCnE4=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrFuJzu8oSntKthijpyvLblIRbakZLjlJFpO06K
 Ecj0V90o3aJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxbicwAKCRAjYrKT3hD9
 1z8GDACbEzxWYlzRwVS1UR3CD4mfjmekWvrhjVxPUNr/y38PqwKnk4OQum48spvH90p4amFleJN
 4b3dIV746Yc3FFoy11fyU9WOpoIXmNlDXTcDDLrQihbLHY/KPJSnVVeUhFso7jyKSp9xvWFsmPn
 T1KOeD8rMrdFkVFwEILxWv+Mb6l1Mg4qehpkzDpO7KOexJ7zpyfY1+ni4eghXivBP54cEHYBHkw
 28TX8b4Y2Lrpg4arKoj1jbOWgi9Oyn2FSEIlRCCNlFpSvo4Np6VBz7wGcWYPmR2Ja88WpprEI3L
 dnLJVzGkDa16xaihvaWEVFWWR2FPHLchXvvY1fwTspOpo3oJxtglFsEBryi0p+lPDVrNoIc1KPf
 aPUDjO+GLMvDypIo0QCqHfcMm/6Ac7PdnZRmhl7TssBZzqQpkxsLEmo8QJx8WYNPXrqNzWeLYeh
 mrfizpWa2xNXmSBjxufZG7I66ab1RxYREGnlmiEBojfbeTj4QI7JQnNircUF6tX3FGuqI=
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

In case emit_iga64_code is used multiple times in the test, igt_require
spams debug log with redundant messages.
Replacing it with assert allows to keep the log smaller.

Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index cf37d6c9a7c4..17b59c5aa04a 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -46,8 +46,7 @@ __emit_iga64_code(struct gpgpu_shader *shdr, struct iga64_template const *tpls,
 {
 	uint32_t *ptr;
 
-	igt_require_f(shdr->gfx_ver >= SUPPORTED_GFX_VER,
-		      "No available shader templates for platforms older than XeLP\n");
+	igt_assert(shdr->gfx_ver >= SUPPORTED_GFX_VER);
 
 	while (shdr->gfx_ver < tpls->gfx_ver)
 		tpls++;

-- 
2.55.0

