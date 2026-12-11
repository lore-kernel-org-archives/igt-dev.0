Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA82606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F/lwZKIs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1110410E0A9;
	Fri, 11 Dec 2026 14:49:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39E821133C2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999663; x=1828535663;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=6qK/2e2Klyg+jB7Q6zLAHrlbGJSZJ+yCWnIGQT5YYlo=;
 b=F/lwZKIsRgvWGBWLBDZW/alkhD92GSXEfpEmeNFDEVErdBf27z7BcyoM
 RMfAnXNbnxPBiflVEdnAzMCi4V/iwFiUbj5kRPP8Ppf2gVZyfvIplz5FD
 hkUryeEaTiIQYlhUWGIWksKUFv4NOA4MLIwN6FBJanjubtI9YFtXMxxGx
 C2gqiMuwV/i3nEeeWvcLcvFRrSrt4C+lCA7/TyJVmX1DdUH4GtIq6qCZX
 dnY4h9BBMslgSeL79MkJQoG6VfUwKoEvFydeLLH66cLiQIAILcGZaFWtL
 t1urgTl+agVHJSV7KcmL3Ts5m6o1d9lJHD7r5VAOkjAk8Lml6Rn7e607P Q==;
X-CSE-ConnectionGUID: 9d/z9WkNQJGj0GGJSHxdPA==
X-CSE-MsgGUID: gG+zP3G3TEOSVzIN5VKw4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899747"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899747"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:40 -0800
X-CSE-ConnectionGUID: krB74ccoT72bpibN/StDsQ==
X-CSE-MsgGUID: wsnM0H9+T82TGmakMbTGMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379558"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:38 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Fri, 11 Dec 2026 15:31:04 +0100
Subject: [PATCH 12/16] lib/gpgpu_shader: Add bb_sync to gpgpu_shader
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-xe3p_lib_changes-v1-12-93a5a8f34274@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
In-Reply-To: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1380;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=jV00QO278YBIa7Wdq6KldvLAMhibSbJEjrAbLKaI8U8=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrHAk1fUfMbBJZiqJilWLc3uxhwm7Viqg5HW+nc
 wUkMly3j/iJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxwJNQAKCRAjYrKT3hD9
 10QZC/4tKmX7u7NWEMjpQ0lEXGV/1iLl9UNJ7/f0dCGWsXP7IADMC5K8VCtouvNfI6BVDq9SvE4
 koISYTDGoSjmg5gNJy+sRjUJCwtXm/R4gD7UOadT9DAWsMtKVyMO7wwaZNKyfzVCCTDoWwXKDGm
 aMjxUvStRpK5x9sA2zzSf/K9UDoAKMhUW6h88MsKCBCHaDX2yMXxlGvsAiqbXDDSKSCVLG+t/s8
 fsNFXZZkPLOWcgyNQjF5kAlu93Y6PeL5P+2PK5EtL1XfBh9HFJGU4NuT6JDQbQsjClYUJsxyn/V
 W5EWeY6z4H9WwfPHSGiB8P1uZ9x0jinH5ni7nuuJ7DE6DVLUmefGCBptLy6Uz8evyOq53h6cXei
 swVW8ngBR6O2ZUBkXRfkPwD/oB/j8+jj+nnpGJxUjKKrRWWHG2NBrKBZq6UbQnPK2CYBcTN5ubw
 oV0SLT1VVvUIAAztpsjp+WVNxIYZuHYK0MPV+FHaKpo/atGBAbm7PQApATQAOfyMkmcCI=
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

From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

Some tests needs bb_sync control to avoid blocking
of intel_bb_sync inside intel_bb_exec.

Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
---
 lib/gpgpu_shader.c | 3 ++-
 lib/gpgpu_shader.h | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index e9c36ce89dbb..91c08ecc4c0d 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -262,7 +262,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
 
 	engine = explicit_engine ? ring : I915_EXEC_DEFAULT;
 
-	intel_bb_exec(ibb, engine | I915_EXEC_NO_RELOC, false, true);
+	intel_bb_exec(ibb, engine | I915_EXEC_NO_RELOC, false, shdr->bb_sync);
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

