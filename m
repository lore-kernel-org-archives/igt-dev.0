Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F644606A329
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LMyLZyKp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07B9810E240;
	Wed, 16 Dec 2026 10:26:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAF3E1126C6
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416084; x=1828952084;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=SCku6GRALH5ClSXCiRo5tUrteWJR1/JUjmRc7QJsXKk=;
 b=LMyLZyKp2cIMr57T9lqCGxUGlZjLg8y4wFnWlGD2jeMQKQhAcLR1fsvx
 5FphiWhmGq8O2UEzM2+reGF2qePBegK23JeHos1y8I8hxe1JGwuqb9QJs
 1tNkNPsjItl7Qv6gJYEWITNOys4RoESOGyrp60YEwqm5Z60iYs9QLGtjC
 PzowVvkXhLrof+BRq/9TKks84XhghaFITg4ZjtADHRA9HFrdy5Wd7R0zs
 c9n67niasXZvxQQRqmH7YMOXBjMiK/OhM2KXlRdYkXaoFvrJXUXnw8CbJ
 rG5CQ/KRSLoqt1Q7XaNpMz4fZRaD+CWJkrs+QAPu+jhtUk/axT0luSKno A==;
X-CSE-ConnectionGUID: Aq2y4CDFR/OfEBDMM36U7Q==
X-CSE-MsgGUID: wm7sdSdpTw+UIlskaO0A2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422233"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422233"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:43 -0800
X-CSE-ConnectionGUID: TmcweMBdQn2JJf8bywJdPQ==
X-CSE-MsgGUID: wyCD1aO0RjuFbALTnVvxpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097117"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:41 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:11 +0100
Subject: [PATCH v3 12/17] lib/gpgpu_shader: fix arguments in intel_bb_exec call
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-xe3p_lib_changes-v3-12-3d40ec2f4e17@intel.com>
References: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
In-Reply-To: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=934;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=9XeZhyFmLFN01+frwN+UGiGvvDkAUIVAO5M9nndKatU=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQHhL/nh8Nb5njDrcWJ2b3R5p+iU/OjFUX43
 xiOwLl7p1yJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkBwAKCRAjYrKT3hD9
 12wQC/4vh2TAAeLlOtk2u5tzO2L1ITOFNgUryKkN8XyenvsCCledfFi4Q0U8+CKmUy8y2bSIESc
 idrsrc3IO3FLFJHYzwB/qcwoYslwnabnaiEOjk78ls2wGer1vFEFQF01Z59VFqpzlRpvwunB4fa
 zhJXqR07GppvSjxGz2IAsuDEUnGLI9A86v3g/G5ubgvxWgkks/+ZVdXOk517LaXCi6naedd/0S8
 P7bZfabPS7XJBO4EFuGcq5IH+bNEcGU8UX+f1YIPHDuNsxF4WuAXmHA7BQ1G9kikCNBe+05Tl4Y
 0c7ElU0X9a0ysQ2cjcELwogDOEut6VxZX0ImRssTEi3pKHJQBqJ6D8VdELctAhql/wd3Ur5V/fq
 38vpS0mH4mSQqi/AINl3WrW9Cn4/4/QiaruKhRb/vlmmcGNAE90p808R7cFHWtAgr35zYq2/2uB
 QIFtfGa0MCsFoaiDcSWIdrPu6wC/w5oI/86/SvRnqB7HF61jf3zvdgzynGN6cNKStycFw=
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

intel_bb_exec was called with incorrect list of arguments,
which accidentially did not caused build and apparently
run errors.

Suggested-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 8caf807b19ae..f8a091359d07 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -262,7 +262,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
 
 	engine = explicit_engine ? ring : I915_EXEC_DEFAULT;
 
-	intel_bb_exec(ibb, engine | I915_EXEC_NO_RELOC, false, true);
+	intel_bb_exec(ibb, intel_bb_offset(ibb), engine | I915_EXEC_NO_RELOC, true);
 }
 
 static void gpgpu_alloc_gpu_addr(struct intel_bb *ibb, struct intel_buf *target)

-- 
2.55.0

