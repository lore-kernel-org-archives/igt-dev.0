Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C88606A321
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lnjYuThG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AA1810ECDF;
	Tue, 15 Dec 2026 15:52:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5456A10ED0B
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349654; x=1828885654;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=kc3ry58nLzlYKPQkebqv6N6Dwy5otOzXm5PRElKNl5I=;
 b=lnjYuThGWXp+ty3Y+EOJV4RIhoIOvMOrX1IYy0ZaZI1wRCP4y1Jl8E7k
 AhdjFz+HVJepuHOQj3PdExVbabs87zCVCKZfeEJoP1AXNYv4RamBtDmDy
 PlPV491NnB0qfMBUp4Qg3GEga9UtQopagh5g010GnckQqopFE6obWphLj
 Z2wFoEH1k1GwnRq04+p2EUNrXQW5ibcq+WvuyY6QDf4ODy+4/bzzlKCdW
 WvKTSC3aFnA9XQ0/NNhDVss3mqkdh+gY1I0E0RsLOkjRKy7lP4IkCHut1
 fDzOgwlOAcN7qa8eslfxSjElkZcbdKim3RQaQDAE4oIUUWdjRg0dpVRNh w==;
X-CSE-ConnectionGUID: TjvnMdquStmSBZTvnWl0Og==
X-CSE-MsgGUID: TmoYKLuGTMahGZ0O6diT+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663535"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663535"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:33 -0800
X-CSE-ConnectionGUID: FlO601YISQyenX1JAyXY2A==
X-CSE-MsgGUID: iUJpe2ZXRTymsRuU8BJftg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970222"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:32 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:19 +0100
Subject: [PATCH v2 13/17] lib/gpgpu_shader: Add bb_sync to gpgpu_shader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-xe3p_lib_changes-v2-13-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1410;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=4ucPV4v2flqk2+pcx7krZMVy25uHIM0oGBFMZlzm4fY=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrIWCJFqRifJaNimX4yVMdEC64BEsiNEYA+B9KM
 JaB8GoDQOaJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayFgiQAKCRAjYrKT3hD9
 15gKDACLOEiuoJkIGmH0e/TaELAB23qRdkxlKPoOEqzklZl43Rh4KguhqN5LYDSu11LQ8LjdJtn
 Euo5iZt+JxMKEsAIefBnKgp8l8GLZP4uJPYtsTe893xJ9iIprdCKxjZLzjPGCFYR/x3Aqnz14vu
 rocbYVpUf8HDDYiM99c5/34tuDvtpo0P7XpDJppAu5XwpDgAYDJEfJdDZV2qgn29uIr86uH45LK
 ZnoHgc8XONoGrzA03FtPtkq8k02YDSU/bKjFcWbGZe0vEpoBKpm6ybyjBR0hlOvgnVrZQeIzByW
 OAEiw+H1pb+3ZMQX1NjMIPWO3AzOMAsyuFAgD2c9sT9v0yaFuL5aTl909SuXFTop9BCzRQtIeJB
 cztsWyCHClTpvoNdGejNhqYRPp1Cnft/MB0gBPu4GJRVh9M6XU2GEIq2ufqyyJbM2nC/8JzCU55
 UCBU3uiwYTspaIWxJGUTf99MOVP+9AwsEmJEqyy0s5ZAH98QK8rVzcIL4C134DehyYQzo=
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

From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

Some tests needs bb_sync control to avoid blocking
of intel_bb_sync inside intel_bb_exec.

Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
---
 lib/gpgpu_shader.c | 3 ++-
 lib/gpgpu_shader.h | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index b294bd622591..5a06892b30f7 100644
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

