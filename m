Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3F0606A322
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ENqDW8hh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D54211272E;
	Wed, 16 Dec 2026 10:27:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A4251126D8
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416086; x=1828952086;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=uRb+58NyiVdT0nfTOGW217UKHPg3fNXyzfG21+6cJrk=;
 b=ENqDW8hhjvTacz7HxJN5+wo9cnekhAZKcWoWpznpFVEo34RcL/qc4ydU
 744MGfWZAdr/v9TVRoKSnN6CDzigAOJBbpZJlJ2SrlsRxjyi9s3+WosrA
 Yv4XaqppdLmgwTGBLoLAG+dgkY8falKJIM/DhFGkI8hckbK7sDIlyx6ij
 Jx9DDjRhjcY0o5E8SxHuXxqZVKaFZ59/9hYG9KVmD4m8tMj1Meo2Ef1l/
 DkSSuKUCmbu+NkTSk4MGsF33hiqNmj1D7VwgoNqanWQYhfkZfZTa/yQRq
 b9B5Zn9PK/kxgKI2E3k9UlgVfOOpnlF9aSTV/k/3n/xvdYs62FamjCwLi A==;
X-CSE-ConnectionGUID: gEhT4CrlSLW3FeY+57QqTg==
X-CSE-MsgGUID: ZAqzmvSfSiyuPFQeDiOwtw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422238"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422238"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:44 -0800
X-CSE-ConnectionGUID: CoV69ZMKT5KAJXTfhNR1NA==
X-CSE-MsgGUID: iUgqtv6YQdOM0hEBxCTCUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097127"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:42 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:12 +0100
Subject: [PATCH v3 13/17] lib/gpgpu_shader: Add bb_sync to gpgpu_shader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-xe3p_lib_changes-v3-13-3d40ec2f4e17@intel.com>
References: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
In-Reply-To: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1535;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=tw2Sw+jPxd6PgTtPuQqp1OT6QVZbN8YIqHqJObNrmmE=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQH4yy6fwZCYfZcMsZjtSufJ8Qk7PZCeNmu7
 KCTKa7FDQSJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkBwAKCRAjYrKT3hD9
 17r+DACTx7iajEmsLFopKuLEjKMoDS2IKftWwY6l548yOqr3Rm7zyLGyYfbIPujXDuQOrz9M1y1
 fnkUJ5oktxDmwJMgl1u8/kZRmtJyaNKMh0z5SCwanjG80RSDHDecWmEdgZzMZT4AMTzHAEFPTLW
 zGjDsEH/tnORyTctBy5EnlDvKHQNbU8yeFuu7KZMzNRVjntjdmn6WpcudS6vJpNVShUBqe9EyvG
 RB31uMQeJg4ec0GQmAxjYEX19q/tp+iEtEznEBMdOufP3V5sQPS53s8U8uVmfenTEgnSVH8HpW6
 FsZYeclzZLpf6mfwU+l+nGYZcyX3i305GfNse9Gm4oNGY2SUWr5yEKncj6is6Vpg/XEsCdjWp2l
 NOBhHpeqw/66N2o0XoOnDiKBkblUdVV5t7hfpyZLIkX8/INL3orRc64OZ6yJbVakdddbEaAk2Tl
 cXD1iPRFV7T9yYMWOA1TLmqUvfKM7QjaDPC16EsRSCdQkZfI6LhYmaqx4k0IYw0oDzUvw=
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

From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

Some tests needs bb_sync control to avoid blocking
of intel_bb_sync inside intel_bb_exec.

Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
---
 lib/gpgpu_shader.c | 3 ++-
 lib/gpgpu_shader.h | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index f8a091359d07..85838fe6d053 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -262,7 +262,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
 
 	engine = explicit_engine ? ring : I915_EXEC_DEFAULT;
 
-	intel_bb_exec(ibb, intel_bb_offset(ibb), engine | I915_EXEC_NO_RELOC, true);
+	intel_bb_exec(ibb, intel_bb_offset(ibb), engine | I915_EXEC_NO_RELOC, shdr->bb_sync);
 }
 
 static void gpgpu_alloc_gpu_addr(struct intel_bb *ibb, struct intel_buf *target)
@@ -338,6 +338,7 @@ struct gpgpu_shader *gpgpu_shader_create(int fd)
 	shdr->large_grf_mode = false;
 	shdr->simd_size = 16;  /* Default SIMD size */
 	shdr->hw_local_id_generation = false;
+	shdr->bb_sync = true;
 	igt_assert(shdr->code);
 
 	return shdr;
diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
index 5318660efb62..372ee95ca2b5 100644
--- a/lib/gpgpu_shader.h
+++ b/lib/gpgpu_shader.h
@@ -37,6 +37,7 @@ struct gpgpu_shader {
 	bool hw_local_id_generation;
 	int grfs_per_thread;
 	int slm_size;
+	bool bb_sync;
 };
 
 struct iga64_template {

-- 
2.55.0

