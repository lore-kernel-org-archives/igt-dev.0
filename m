Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9843E606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lMGh3/Xs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 539A410E8BE;
	Thu, 10 Dec 2026 14:14:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70814112B35
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 14:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911942; x=1828447942;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=tNO9SNYqJaBCHGXshi3wPZxRs7IibhFsjiD7u1fju8M=;
 b=lMGh3/XsohYNkDc2XXQEuZDB40E10l8l/6maIxeniOap8PjByriYp2QI
 P1euyzJiQoJp2UsaweL2FQjqr/1ch0Yr0My5IG7vCvRFD5xh9Uzt/J0dv
 SRyTscpPtLY/unS1u06kX8q8ieZziCIByaXf9PnKlzmEeSG6h6Nz5bfiD
 DT1317QtstZtvi7ISH9ts2XuozozrRhNKhXp/B0lGDTYWMcZDAVIRvrtw
 H9O8vM8DL/Fu+5nZkLAdyoLANzZOMbL6a3wtwfJuozKyPnnte7aAY4llp
 CTmQVSsZEOpwgzmSAhcPLgOCDvTRvZOXWiicTqMLLMKMa8vD+Qbf/+vZC A==;
X-CSE-ConnectionGUID: sZzXtl+tRTWO4PuKLLPI/A==
X-CSE-MsgGUID: vXDnwuDYQw20Yc+SbDxAlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5803174"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5803174"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:21 -0800
X-CSE-ConnectionGUID: qxRQcHN0Sda/QMRNLUGBnQ==
X-CSE-MsgGUID: /9wRKumMT8aGTXzaeJR9EA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15484724"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:19 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Thu, 10 Dec 2026 15:10:19 +0100
Subject: [PATCH v2 1/8] scripts/generate_iga64_codes: add custom IGA64
 flags support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-xe_exec_sip_xe3p-v2-1-73bd14f204a2@intel.com>
References: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
In-Reply-To: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1276;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=gSR7JoZzV25lM/fBz0NuBTj6TsBgn3X4RZZEQg2wnq0=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrGrLMOix9OmrLvz2sJkqBbOVxvHSHOzzjmFLuP
 BBZqFppxFCJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxqyzAAKCRAjYrKT3hD9
 15U/C/9iqT6X3fM5WdkcjT92csYZa8tFpn+dVOcv4iTYq1YUkwbQAJK/oxgHB1ZW9HMi5VHvIO6
 TfTTTajUu8RjLAxZ9NoWjqlcfh1hk82DAsLjqFt5jgwb0z4UCD8ahMytT+hD6vIa8RMkeTr0+oa
 9hDT+G8+7zNGtv5mZtSM1FS+KSqDaS9lnB68myntN4O8j+yGRlC372fAxCP70Ckes7Z+uxIRKIb
 SAYfrABAHeShXSCdj6otSp3VC2/qD2gflhuLuqFp3hueOhzBfWQ0ne+gGfnh3IOKlkxDDVgMmDq
 sg7igNsQVNP+TEs0DpGelfbORnbCfiIz2F6qsjpZ8ZUVVUKqKB63YaEQEJcbMTgKLpCyr68Ccw7
 Meml4ZdWqtp3lQm6rJ1fH5hmBCja+yBreBcqwQk3lZjgWs93WuENSPhNy7vymp7V33g8EbF0926
 v82WMS3VOwDV7pIKZbYqqoJfoez4C14VP+oQU8cowqzjAMZNwdEk4QWUTqB9wSXzo+60o=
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

Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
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

