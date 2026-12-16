Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4107606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hpecRx/l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57611112716;
	Wed, 16 Dec 2026 10:29:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 149801126BB
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416089; x=1828952089;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=V/BtLqP4XLaHCHDhr2RhUh31NIkvRBLc7PK42Lzt5gM=;
 b=hpecRx/lW0/yjj9mfK12XWSohNF2FVrZjT8om7tnFCdkk+V9YANZKGqC
 YNCHiJcuhDbWvOEER31NMu3E+nvC7aa+AO64e97CyHMUbUBU4YYit752m
 RjWgVFTX7Nm90Zcaz3tDU/P0Y3YYUKbUGk+Fy3VKX+8Q+f7wSiqoIqREN
 Cdjc5HrH6/gUCu0TRjbZbx4Wek+fB0JjIcoZCTXxS2g9Wh7iTb1IqnFSj
 ouRv0AgUY8uhzx25MRy7EFOcmC9rz76y8snGrvx6oWow/r1gygcRM6SHg
 mezOZQz1Aho0P0z2YCax/OHY7YdECUrZAbPt03gCYkRaOpRBgTS2yXKbp g==;
X-CSE-ConnectionGUID: SYm42CD4Sn2fn3a6454q2Q==
X-CSE-MsgGUID: 4VzgGvhYRieCOjIqOcwMbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422245"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422245"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:48 -0800
X-CSE-ConnectionGUID: LbDoW2hIR7iURYoAzYlC9g==
X-CSE-MsgGUID: HiUhv7yGQJWDPuPxHjH4kw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097152"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:45 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:14 +0100
Subject: [PATCH v3 15/17] lib/gpgpu_shader: assign num_threads_in_tg in
 fill_interface_descriptor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-xe3p_lib_changes-v3-15-3d40ec2f4e17@intel.com>
References: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
In-Reply-To: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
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
 bh=8lHw15Hac4/Jn6aDBb6QeuMuRZzVmzyB9SARwcyqXzE=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQIKB8mIKMj6y/G0NAPVlbZIxljxWdI7gu0W
 5A9G+34RpWJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkCAAKCRAjYrKT3hD9
 124EC/4kqHJ/qaOLsnxAg3v2JChxI/mU7M5Q0Rioju0Bua6MOSbdx1oof4kFBAjooU5xqjFedX1
 ug93DVEGVf3iisvXhxhYAz2Z0zbDer/uluf0hgVDq0kF6z3Iix2l72y2DwLJtr/K19/1QyZwtcS
 E6Fh9Zd/W6fAopWqMn6I+cip5d/kZNKFWzQy6b172OrS9RtIq9DL0f6nM2erIpEGaHvZlE1AUWX
 2c3KeWJdgcf+VGZQDXVgchhuk7DWe/2JiBgtSCf3OpR0gAH3CA7Oy3Jc80rVTLeC/VnvzIsQ9kF
 uw6yZuyGzCWuZwcfATwVvEMX2kY+PnSEX7DxsYG7/T64nsnSB5beccV8dJw4wkvMYl4+i2oRSg2
 grIPpkJKskqQ6mwnULL0wBP0WbSfTG4/hMG/vyGn5U+es0F3H8m4M0ASsXuPCQciKnmZEYkmFB9
 g0Z9/qoTcKqHAO+aaXSncxLYMfDcox+bf9Ld2IRbdytPYWNH0JAgEpui9N+lAL5wKst/0=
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
index f211ea320c24..17e811f68a2f 100644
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

