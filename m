Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE37606A687
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 16:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ifVO8MGp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01D7710F4B9;
	Mon,  7 Dec 2026 16:52:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD70F10F4B8
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 16:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796661997; x=1828197997;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=NEGvzK4kOXFz4YSeQGmT+8ldWs5Iedr1UQsGGjbJm6M=;
 b=ifVO8MGpWA5XWVTck4QokNPv3MHoFoTkl0n3qgqkdF3BaPmhBBbDoJFq
 cOc0QCp+BcejUsVLxFY+6Qc/uYTXQslDIrPSjzNfn0PviS5A+MdMa86++
 6QeZO+k7c11EkUk4hwivC+R5NyKIJltFin1E6e/HOzc0rwd+O+KI0ipjy
 jaaGt9Pw1zMIqB1SW/4KMz73D3YmkKl33ee/1GKzxL52cREKdmFRFLrwm
 D48XoBXSuZ9aAym/lB5VOX+iiuzfCchsvn0d1+6xIroSn4KNR0L4G4iVD
 ARofDLaAntvFrAbNwpqlCptB9HmnPnrk4kWeZQZSj/67afsIpaq18Mfe8 g==;
X-CSE-ConnectionGUID: 8yFez7LOTsyBUr/L77wVOw==
X-CSE-MsgGUID: LhJf5XZUSPKQP+j9oMdWeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5598157"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5598157"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:36 -0800
X-CSE-ConnectionGUID: CvlBygshTumz8ugzjBDWsA==
X-CSE-MsgGUID: c8jMXI5+R8+8ctdgNIvK4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15208263"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:35 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Mon, 07 Dec 2026 17:44:32 +0100
Subject: [PATCH 1/8] scripts/generate_iga64_codes: add custom IGA64 flags
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xe_exec_sip_xe3p-v1-1-245f870905be@intel.com>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1212;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=hcaCy5HMLDNDwHcCvACfUqd+oYic456F3tqtRtfJ9Ug=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrFuJy5uIezrn7Uth9aiPX/V9egCHQM6Ts+GiSO
 pIcEfg9jp+JAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxbicgAKCRAjYrKT3hD9
 1w4AC/9nN6q3oyyIzkG+80Q7Uw3UUR/0t8TIwKCSl9SxD7T5fYjII3x840lNeJIipMMLv8j1aKK
 zlGuVfFb3XcbPYyESGcwcUZ187Qtrout8uTs8++pIk3KGJFns/ZOXInO2hyEcayp4gxRvweR2aq
 PD1onvMlq1uki3fLdBgaz0E5bp0PpzPzb42tRVyzJ5GMJ15OS4F5ASKT7nhNe46iwRUeEuBe443
 UtD74ZgtIrAvt3Jrb59K81yUDDVNuSRx34n+FUsG9fhH4FONBLn9kaF/aeUaDasTAaso8AdW69V
 sMbceKHMhp5KOdtqR9jIRtOZC/YtIoa95bzS2wLfmcv0a1TWCjGZhD7lkeIrxn+uyI7yR8Ii4H5
 o7Otj4gvM4XD9vLwspKT3Eo4hNBT6CKCQJBpF/7RBWPFwThcKHkymIm+kupzdVbVWj8jrEBEQYr
 +7B5/tIKUNXNmCpCJgIuvbzOg/3Fud/TwZKePat+kmOIBYVo8jYRWwRc9OqaP0UybQ10A=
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

In some cases GPU shaders require custom compile flags instead
of default "-Xauto-deps".
It can be achieved by adding '#define IGA64_FLAGS "..."' to the asm.

Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 scripts/generate_iga64_codes | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/scripts/generate_iga64_codes b/scripts/generate_iga64_codes
index 6b0984c16f83..e07065db9e5c 100755
--- a/scripts/generate_iga64_codes
+++ b/scripts/generate_iga64_codes
@@ -97,10 +97,11 @@ EOF
 
 # Compiles assembly to binary representation sent to stdout.
 compile_iga64() {
+    flags=$(grep -oP '(?<=#define IGA64_FLAGS ")[^"]*' <<< "$asm_body") || flags="-Xauto-deps"
     cmd="cpp -P - -o $WD/$asm_name.$gen_name.asm"
     cmd+=" -DGFX_VER=$gfx_ver -D'ARG(n)=$IGA64_ARG0 + n' -imacros $IGT_SRCDIR/lib/iga64_macros.h"
     eval "$cmd" <<<"$asm_body" || die "cpp error for $asm_name.$gen_name\ncmd: $cmd"
-    cmd="iga64 -Xauto-deps -Wall -p=$gen_name"
+    cmd="iga64 $flags -Wall -p=$gen_name"
     cmd+=" $WD/$asm_name.$gen_name.asm"
     [ -n "$SHOW_CMD" ] && warn "$cmd"
     eval "$cmd" || die "iga64 error for $asm_name.$gen_name\ncmd: $cmd"

-- 
2.55.0

