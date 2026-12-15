Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC298606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ifOBX5Hm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84ED710ECD7;
	Tue, 15 Dec 2026 15:57:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FD6A112078
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349649; x=1828885649;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=d8TcBntbk6+Ih1vUQDfXvDVZdLSqPFvZQ/AhhJk2il0=;
 b=ifOBX5HmJMe4v9PbGUUXjyG69Qw0dZSBUrxmqp9ZMDnxMkk/rhkXnlAv
 nVpWbvIGJ4GmW684NSJJaqaGDPDFIblc9YWwyJf+dTcTTuW5k4o0RoSOl
 Lo1snMAZxkU0rCFoO0YOWscST5Hf6e/oeGhjt3lDyNZOWsRtrz+YV8VQP
 Oz5vdvRMP+nPxu/GpKgTo065z5X3vzYfNtZJcfPXblZQqmMIu0Ii2rH1B
 ZC07BfusJEWhN96VQR9ZTbk3ppAbbBbclH8yCdUUUXhNskletSN7KWBI9
 Mb+p9+qNjFHn671uVn9keC4GabBSsYbLvohYRsCuPmbmD1NOL+moSSTMZ A==;
X-CSE-ConnectionGUID: 3WLL1HpDR8u/8pYwEmSK9w==
X-CSE-MsgGUID: QlbOfnvDSRu1l1fvUriWvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663532"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663532"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:28 -0800
X-CSE-ConnectionGUID: rfYOUpxiRdeIOiqvYmrn/g==
X-CSE-MsgGUID: U9Scep3oTjqUcFZJaGXIIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970205"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:27 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:16 +0100
Subject: [PATCH v2 10/17] lib/gpgpu_shader: Define breakpoint bit as a
 macro
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-10-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Kolanupaka Naveena <kolanupaka.naveena@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1088;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=9AzMayiJxUwzRBIte7uR8OErZsac4QXJ5GutzICryVM=;
 b=kA0DAAoBI2Kyk94Q/dcByyZiAGshYIig5wgVyZbdeT3nAcag/KOdkfjDgH16pU5HmjsudUKDT
 4kBswQAAQoAHRYhBPyoRDE03b9d4X8DTSNispPeEP3XBQJrIWCIAAoJECNispPeEP3X/U8MAJ4Z
 5IEyBh3A5TxRzXmf3oyZ9wkpxLsK6zQMUxyrx+WKzQ0R8DwWkHAqMKtciqe+0fvGmh+i5YvFMn/
 JfcwaUKccGuJX0V4oeCJRn9KsYilMU3Xgx8JRm8IVxjnWw8Ifx3aHOD2ZsBJKqd7K+bG+qQZ63e
 3W8SQuaAG3JzcLtXhL4t0zQVXoQQwvNELCtg+gJwrFWzpfl8JLhiMlBTa+k4ErFNI8omIU0O7kS
 yWqhH35+EG0jUuehhEYl9opThXNBqrb79h8KRPFehXTPO37CetOTJJtijI+3s681JSCyxSP+h3d
 U1MeeKBpYyHSLCAbV5lttBCWSYAfWwKzMAfZDT6XDmErfVuXz10Y5v9zy7jeF/EyhSx480XM6Ot
 S5OLKNusHLZRP1NLAZQuwA+AbN/uXLVGn1pId0Mho1m1wmA4PlB0Uc9BUVIJbbv52qVtsiK0nAf
 aW9q+BQWcCMbH634fAVJfCLkPZtd0tgi4WSychfgqaVG5ZctksnsmqfATfPw==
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

From: Kolanupaka Naveena <kolanupaka.naveena@intel.com>

Introduce a macro to improve code maintainability.

Signed-off-by: Kolanupaka Naveena <kolanupaka.naveena@intel.com>
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
---
 lib/gpgpu_shader.c | 2 +-
 lib/gpgpu_shader.h | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index aaa4f991c839..2ad8b35488b8 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -504,7 +504,7 @@ uint32_t gpgpu_shader__get_max_threads_in_tg(struct gpgpu_shader *shdr)
 void gpgpu_shader__breakpoint_on(struct gpgpu_shader *shdr, uint32_t cmd_no)
 {
 	igt_assert(cmd_no < shdr->size / 4);
-	shdr->instr[cmd_no][0] |= 1<<30;
+	shdr->instr[cmd_no][0] |= GENISA_BF_DBG_EXCEPTION;
 }
 
 /**
diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
index 8c90221124c0..4b343799f709 100644
--- a/lib/gpgpu_shader.h
+++ b/lib/gpgpu_shader.h
@@ -10,6 +10,8 @@
 #include <stdint.h>
 #include <stdlib.h>
 
+#define GENISA_BF_DBG_EXCEPTION		REG_BIT(30)
+
 struct intel_bb;
 struct intel_buf;
 

-- 
2.55.0

