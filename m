Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1539F606A32D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:01:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bt0AxRIJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD64811207C;
	Tue, 15 Dec 2026 16:01:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA49B10ED0F
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349658; x=1828885658;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=3T18Cq7B6GvQcHnBcRjkCxILS99gD/LEdfpLDrqIw64=;
 b=bt0AxRIJjMvH4UqjRL2TgMlNxgq2QrjNFM9h7wqUV6J2sqjZkgRFZXUE
 14WAT9hQvcVd+Hk4/UHXplDxAUJ+G6EW7bDhTD4GC9KOOsRweGKtU17YR
 UZgV8EFf0FKeJQfR5fVO2/6932lNsw98EadKFm5slxlyl2kyCn5XC7VVh
 pd0GS3N0cJ62/LEIx1RDa6AUF345jSoI2IOflIDH83tETqH2H+5dQSoiP
 NlTp3oWbBWjtXl2Mljd22wVQNx/5goXobsSmO7na2nlhp0nVX/bmFX196
 RzE8FldoLcFzepc1D76dk/hHCUCIrncm2K/3RapzILbYcjMBatvzadVp0 g==;
X-CSE-ConnectionGUID: AGaG3bHuTAumle/+3w267w==
X-CSE-MsgGUID: 0YCPF4b4Q/2VHLHs6Dso9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663538"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663538"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:37 -0800
X-CSE-ConnectionGUID: kLNlUlN8T9WLa8+8rY6ASg==
X-CSE-MsgGUID: 3cRbl/E2Qq2W4rq+hZtRuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970247"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:36 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:21 +0100
Subject: [PATCH v2 15/17] lib/gpgpu_shader: assign num_threads_in_tg in
 fill_interface_descriptor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-15-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Sanjay Yadav <sanjay.kumar.yadav@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=2357;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=elhBZgGyssRK81tByMhXKdcFL2mqqzZT36vMUAWIMFI=;
 b=kA0DAAoBI2Kyk94Q/dcByyZiAGshYIqjtASYQAYXU5ybfUprilKBsyzD7MQootcM1JhSOep6K
 okBswQAAQoAHRYhBPyoRDE03b9d4X8DTSNispPeEP3XBQJrIWCKAAoJECNispPeEP3Xb4YMAIil
 gu5duHe5X9ze8zKoXGpMbrwePd0keGpxS1DGRAHacXxmchOVhtAtrra1d9ahlg8b94NCjddRB1J
 EiF4t3bycHPRPuakrUyOFEiS2dmp8IEFJMVtqTpkIEN66jyk3FK+xZz8ADJprBELhwryb/ciJx7
 h4ENDy+tJqhxc0t3b7ZPiPF4SiPxepFQVkK7uQoLYmh+6NDoHa98o4AvrB685WLDwpfRBcQ+AF5
 6dncCZZ0IiWcbNP6E2kQ+Ohcg8LEUlGzEhZlP2oMK5UlAnWnFxoauQhthJ3ca5iG7r3gWqD8EYk
 WklU71havW4wkEwn5efBYj4jzx6960aKoxprjFUTrGvbc8voZTbgtGoTFabtUI5kFNKV/6Sd6dU
 j0xJPE34owMEzItqg8V4JscKh3+HyIwYbTiSDIZnzNSiRG3w0m69dW8Cwxf1BZ6/iUUoqX8rb0g
 FcbqGDTdDuzWCC52NHonOKzi+OrIZpA85qR0p5c/jzJTrM1Fk4+kRnuRTj1A==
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

From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>

The number of threads in a thread group was assigned to the interface
descriptor in the per-generation *_gpgpu_execfunc helpers, while the
descriptor fill helpers hardcoded a value of 1. This meant the fill
helpers produced an inconsistent descriptor on their own and the xe3p
path ignored shdr->num_threads_in_tg entirely.

Move the assignment into the corresponding *_fill_interface_descriptor
helpers. Since gpgpu_shader_create() initializes num_threads_in_tg to 1,
the value can be copied unconditionally, so drop the hardcoded 1 in the
xehp and xe3p descriptor fill paths and the redundant assignment in
__xehp_gpgpu_execfunc.

Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
---
 lib/gpgpu_shader.c | 1 -
 lib/gpu_cmds.c     | 8 ++------
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 5a4cae9d0bf1..7162c8c77117 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -175,7 +175,6 @@ __xehp_gpgpu_execfunc(struct intel_bb *ibb,
 
 	xehp_fill_interface_descriptor(ibb, target, shdr, &idd);
 	idd.desc2.illegal_opcode_exception_enable = should_enable_illegal_opcode_exception(shdr);
-	idd.desc5.num_threads_in_tg = shdr->num_threads_in_tg;
 
 	if (sip && sip->size)
 		sip_offset = fill_sip(ibb, sip->instr, 4 * sip->size);
diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
index d2eae0a1c58e..066ab0e64075 100644
--- a/lib/gpu_cmds.c
+++ b/lib/gpu_cmds.c
@@ -938,7 +938,7 @@ xehp_fill_interface_descriptor(struct intel_bb *ibb,
 	idd->desc4.binding_table_entry_count = 0;
 	idd->desc4.binding_table_pointer = (binding_table_offset >> 5);
 
-	idd->desc5.num_threads_in_tg = 1;
+	idd->desc5.num_threads_in_tg = shdr->num_threads_in_tg;
 }
 
 /* bspec: 77779 */
@@ -984,11 +984,7 @@ xe3p_fill_interface_descriptor(struct intel_bb *ibb,
 	if (shdr->grfs_per_thread)
 		idd2_set_grfs_per_thread(idd, shdr);
 
-	/*
-	* For testing purposes, use only one thread per thread group.
-	* This makes it possible to identify threads by thread group id.
-	*/
-	idd->dw05.number_of_threads_in_gpgpu_thread_group = 1;
+	idd->dw05.number_of_threads_in_gpgpu_thread_group = shdr->num_threads_in_tg;
 
 	if (shdr->slm_size)
 		idd2_set_slm_size(idd, shdr);

-- 
2.55.0

