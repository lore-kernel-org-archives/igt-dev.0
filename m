Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1E6606A686
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NkHDIlsR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 588FD10E8BE;
	Thu, 10 Dec 2026 14:19:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EF40112B3D
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 14:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911946; x=1828447946;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=EQ6yYfpox4+NipWcddgADEuENBBYRklyetmzVsjEWro=;
 b=NkHDIlsRVxEYuh2f9f+abSvRDvOU0BFVldt+Omnf9x0Lmuo2kvbsY3p7
 esqm0y8FkTfcJy66dFjBCpa8oRe7Al9AkOpdG1NDFBqMLxvbHrKvoH7g4
 ivPh73BxQ7L4rXYDmZRyLLSOxQKCcpgBADk45G/AJhdT3L8kOFvW1UXnx
 EagaQXIOk6Stj75NR7bisRIQY0F2w3a+3KtOzQs7+NYzTSOX46TPyLxmc
 2yOGeZIPiO+8QvtiDoF6C3LAtLVZbc5RnYJvK8Jovi2GzKacCnpun/v0g
 sfr1yWPFjdztznKyBHuSxZhOC9aBeI7k5OuyH7D500DQ5DwHQp4J/owpB g==;
X-CSE-ConnectionGUID: GFyA5v7VTMS97InwQc9avw==
X-CSE-MsgGUID: IbuyHfWcQ1SzPu3K2+rJ5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5803180"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5803180"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:24 -0800
X-CSE-ConnectionGUID: AflWLOcyQ4ihRFUItEojkg==
X-CSE-MsgGUID: oEjbKLrJRieDfZbTc/wJkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15484733"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:22 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Thu, 10 Dec 2026 15:10:21 +0100
Subject: [PATCH v2 3/8] lib/gpgpu_shader: replace igt_require with
 igt_assert in emit_iga64_code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-xe_exec_sip_xe3p-v2-3-73bd14f204a2@intel.com>
References: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
In-Reply-To: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=907;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=NSkCV7nFodHq9/t81JtCDGA+hhuuYOm6UV7XD/aO7T8=;
 b=kA0DAAoBI2Kyk94Q/dcByyZiAGsass2hkXV4IxO2ZAufV1QYxa6JXKTRZoF72V+uxZhkgc6AM
 IkBswQAAQoAHRYhBPyoRDE03b9d4X8DTSNispPeEP3XBQJrGrLNAAoJECNispPeEP3XdWUL/1Wi
 sGeRURJC55N5Ik710yFw44S9Lq6lOmimYlrXjweYLxjdbyHbZKyOMwjiSTHFDvBbx+hwqDr4c8A
 UAo3pC4B5uCiZf59ZSuCPSw8kgXzUSj36g3FN36daP4hrVpBeabaEJkYG0nT6ApPI+mr94jFkH9
 EdcchKl1dO+avSQTkZMhuYXu/K4zCFCXUIbRZQ6n7XQNpSm9x+BWoHxqcwjxOraiSNOwDkKQZiY
 qEQz3AK6ZeOHRfT8MtN8SlBePjGyTkDdAUn/w2+SGaVimUdTjC6QZwdbHAVL7VofNop0tq6KQAX
 M/P1RI6eoNiORkoyXUOyqT8Ibp0PwB1rGfMMePmVZvBYPMkU7oDqeMMMgMtfE7cYoYuBoHRcWca
 EGsJJDj0O0QfNJsCJPgz8nbi40q4+zRRItPULMk60yZcN07tV+5T4ka9YVeOcYfaUyRk76Nmg94
 o/uKEkXqLAxnShu9dvjBg4s/hHsm3mXtExdSYkzwEp2RW9NWOz+xTXC0N9CA==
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

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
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

