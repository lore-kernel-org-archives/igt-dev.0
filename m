Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77322606A325
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hhnQNKEW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25D5F10E0A9;
	Fri, 11 Dec 2026 14:48:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1072113456
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999661; x=1828535661;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=zl+7WU3oXe6qGazYTW690scv7k9nK8ugJZsUe9gF3S0=;
 b=hhnQNKEW0vW1c5F4HZuW5DaxCdr6hb/8wfHTgIF44jf9tJca1L85xf1c
 QuvNTDnUkwKAC9vMwflJoXMJkapWMgfC7p1y/5isTFfzKwvMMpwWYZDy6
 f7hL9Kdm2TIF4wA9wy8rM3Td4d6kRCq3H1nhPzUYAiSTMF9ix1bGXMWUh
 UpPPwvRHQfc9j1C1zrgtn7KVQKoaNphwpYuVFdxDLaLP+FSrhyAw8hhc0
 FOodlyBKdR0nUZgYx12gjlR/rufqD1uMqqrqPSfodx9w7hma+fiXFlYyB
 f56h5VUZ/HrrcH0PcywUVUG1LquvRscMxf6U4RYuLGlkL5bIZkg44ycVs w==;
X-CSE-ConnectionGUID: Bn2yuT7fShWB+ve7FdW8Zg==
X-CSE-MsgGUID: 0bKCHxeoRy+zSUSGeVXKRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899750"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899750"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:43 -0800
X-CSE-ConnectionGUID: 2De/+QNkRzqt33aHKPnZZg==
X-CSE-MsgGUID: slnG/5osSn+BVawfX0Fn9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379567"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:41 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Fri, 11 Dec 2026 15:31:06 +0100
Subject: [PATCH 14/16] lib/gpgpu_shader: assign num_threads_in_tg in
 fill_interface_descriptor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-xe3p_lib_changes-v1-14-93a5a8f34274@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
In-Reply-To: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Sanjay Yadav <sanjay.kumar.yadav@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=2288;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=YI5GXTQKrWGsPMJcFVzSctdtwSBzJ8zLhqgKgPNvUJA=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrHAk2FFdl987fwBP5Lo0kEKlnUP3MrzU+OVluS
 Px8iJdT/EeJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxwJNgAKCRAjYrKT3hD9
 13q/DACMdxBIUm1bEAQnUlLB7+qLU91MWHgMkZWRgHpu4BfRLVdiGue/3vI/PAWnroQRW9tqEzh
 GfKApd4zCggHQYhriRLmvGa06F0zIRKQQPN6nbyWugrBhQH8HaVgqbmtxntc4cBNyWN5Y/0Qc50
 8ANotU6U1/92/AzSSzoNVQUOW92eqQs3W4e7vw+pj6KnGn5Di5V3a08aboi4pB9b7DPLHJCDtR/
 i5HQd2PbvrToG3PVB9Nk46QI0E5X+vIe9+roMV9euzlOPYdJeo0LI1DG7aa1Idz+7gqhf1DSOXY
 7tHwjFD3O6zCgGewFUq6klyDZ+P8xnbWC/p7pa6lsyUcFZ0jX5qnMNMt+7Mx/6OmFAn1Fu8eUjE
 0yUX27cDh2RsEU2hHULjFdsKjyF6gCjPobjwM0q6zxsgq+aTm1Jk9xfJBTdbxPZHVoVYE6upMeA
 PKKZ+VP7msKJZl8aRfKF+jAL3Od30KU+ooQnU6qe4DU4tE7nrFZPdUEvsADSDuix+zrYQ=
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
---
 lib/gpgpu_shader.c | 1 -
 lib/gpu_cmds.c     | 8 ++------
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index b7730943beca..b617dd2761a8 100644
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

