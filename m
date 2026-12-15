Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67300606A329
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C1j61Q8t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22AD610ECD7;
	Tue, 15 Dec 2026 15:59:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D12D410E7B5
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349653; x=1828885653;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=ERmGRijSql7hMqaCOYfusj6s5fHpqxOLEcMlwdu4UJw=;
 b=C1j61Q8tlxFSH8r+YD4J0zxAwXYKP8920JE0b5VrzxFfrFDZrbBLXKLu
 iBuIr5gvyaeT2iKUQl2BWkGxopEhx0YruJzpqkwIGk/6C+GTRjp5ZE6fq
 u6LVi7NtgTsGtqXe12ema3b2oLJ9YXpRNP6MDuC+ni299Lfg8OSYymebN
 F/+6HeGDELb5wMKSoQt25jaWkf3REesLwaPbjkaQL91x9k3xkd6ZViX6D
 7JM3R0CwQR9lcIr6aNCyjjhWS/VSw9t2kGyEv9L9PhhXATkRcuYtHirU9
 nXUqLFJRqY1s2M3n0rsiv7Gkd7elfeiNj3jjopr2w2BUuo06cWD59vnt4 g==;
X-CSE-ConnectionGUID: BWnIgjM8SNGxN3VJHn3hHw==
X-CSE-MsgGUID: G3196BNXQ4GlVqWcJv6Yzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663534"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663534"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:31 -0800
X-CSE-ConnectionGUID: UrTJhCPoRU22bC8urJrLXQ==
X-CSE-MsgGUID: tSqeU6ahTbqOMA3x9k/kuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970214"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:31 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:18 +0100
Subject: [PATCH v2 12/17] lib/gpgpu_shader: fix arguments in intel_bb_exec call
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-12-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=865;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=ERmGRijSql7hMqaCOYfusj6s5fHpqxOLEcMlwdu4UJw=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrIWCJDi9dlrv7zpRHsgB+ri+jjW0QqQgSjrolc
 JB/9BZW/OyJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayFgiQAKCRAjYrKT3hD9
 13x2C/9As9mrw14qPob3qzbvKS0sEgv0mbQbAZkyLkzC6Fq287+OFML3kIGUzEh3wbUCbW4yM9W
 Nq1LYcpcsXfNmfm+JKDFQvBfYk+i25y2uALbr7wd0enX9SEuQAI4mLuE+o27c+cEqqE5R3KBAJ3
 oLnxo6EDAtyIXo6R4Rd150sJfnISWMeGkjrqAa5qpDNUHsSnKTqffY9eN5JMDeeTgFXGPWNnI4t
 TO3P7jhLTt6axAo5lx3q7n3Kx+5HcXKMp+ZVHKD3r/FYbvS4U+CtrdZ30fa5raKCqjQCeK/LRJQ
 7kg87Lg7/AkbL3ZI2CSgN1qlEKhU7lrL0JsrwuC/owbv6YWWR7urxpRu/O9dNn8Qs0t42h7V+3T
 X9mkh6EVQBDqkVBSq/lPxGRKnWO5ryiKJUewzQbn1OwAR1nXmj8crJMdykCSlKxuT7dXNrHBqTa
 18TKx6vzceM/jyQjxOeZticO/4uYP//MrG+oQlDuWoQ/0anfa9HQj9OIwCFon/7ahuh5w=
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

intel_bb_exec was called with incorrect list of arguments,
which accidentially did not caused build and apparently
run errors.

Suggested-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 2665ad88d17a..b294bd622591 100644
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

