Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481AB606A329
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CXxXDtCg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 011F810ECF3;
	Fri, 11 Dec 2026 14:39:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC32011344B
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999666; x=1828535666;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=xWo7TpnAdxs6pc9vIFN7o5vG9TOG6IAGTTetQhUa6Zk=;
 b=CXxXDtCgv7tuokIwE38vXU+Ntr88Obw34Stwi2BcpeSJlX960N3dm/QI
 h+t7k4wBZtdscoutIRWL3oPp/YuUeSh4uwCYVhGIPznUB0ljf8CVfXuCZ
 Hos6c/6wUNlRxyYEM2/sPegscOWV18/jcDbxRvoaDUdCVomeJnjTqF5tA
 Ja2Ifsdj9kjz87ghqaRIFBfOx4D9ZeHUJLn4dPm/1kcwaAi5EBxL+tTf4
 Myf350ky7r7vocQIaRS1SRMlqinnwAOSJpe/HpdpoUvbKlFCaI7h4s4LH
 X7ROFwtjbxcLTuY94W4ZlXoPzKIJbcff7bBxFHQfocl4/s58GjdtNQGIc w==;
X-CSE-ConnectionGUID: jjJw5FxkT+mV1UN8PZsEhQ==
X-CSE-MsgGUID: VJ66HxvnTHKmjJid7KH/MA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899752"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899752"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:45 -0800
X-CSE-ConnectionGUID: 87sS8dnUTTmj9cUKUwyx7w==
X-CSE-MsgGUID: tefc9/e4Ql65iV3SYl9wtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379571"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:43 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Fri, 11 Dec 2026 15:31:07 +0100
Subject: [PATCH 15/16] lib/gpgpu_shader: add number_of_barriers for
 thread-group barrier support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-xe3p_lib_changes-v1-15-93a5a8f34274@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1851;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=GrZ8ltlItceCTGIxhLKlLHg0fGxhscz/XaaQhU6Ge70=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrHAk21yaaNEqEljP2o9XgHuMd9muu27GiaAI6V
 7a1B5xYn/mJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxwJNgAKCRAjYrKT3hD9
 1xkkDACx1Ky54xLOO45jL+HHqNiZ2s4nzF5I1Ph+P6fUaRFjmP7+EdUuDVCxU+n/HCYaQJl++gW
 NAruXTA1Zh+KBMk3w98DBCLyOt1uDLPAWC1AU+q+dKeWKsx8TAESW8lHR4QudqDi8w5J96FSf0y
 0xqzOy3xFSQuKx7vqs/BUmh59KBpNOqfI53INmZf046W5fMuW8fIxoV8UbiSBl5FbajOlKEppBJ
 HZ5JPYW6YM0X+oWAYe2nnygdjRfe9oBzWGO2iwc0RK4ZNGPcDrtwgKAu9SA38WH5SlvSnyPpK4y
 UDnrwCeHo/9e4veoGzDOtA07QkUg48MNZMxFa5CsLJCM639wdWtz/f2i8I/hASa0DlevCJKLJEU
 u6GClXA/qqCW6uJaLgjBgmVs5PVjfppuJPvFtYnmlos23ybxwafaY6tYvzPaGkzQPvErJ+f78E3
 LKZUpgjlyZGjA8hxwFuNDAqwfg36C7riYtaLxTw+CDXNxyZ6RxX+X9XtnPMMYzeU8iIIo=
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

Add a number_of_barriers field to struct gpgpu_shader holding a plain
barrier count, and translate it to the arch-dependent BARRIER_SIZE enum
in xe3p_fill_interface_descriptor() via idd2_set_number_of_barriers().
Defaults to 0 (no barriers) from gpgpu_shader_create().

Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
---
 lib/gpgpu_shader.h |  1 +
 lib/gpu_cmds.c     | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
index 372ee95ca2b5..9813fb5d5629 100644
--- a/lib/gpgpu_shader.h
+++ b/lib/gpgpu_shader.h
@@ -38,6 +38,7 @@ struct gpgpu_shader {
 	int grfs_per_thread;
 	int slm_size;
 	bool bb_sync;
+	uint32_t number_of_barriers;
 };
 
 struct iga64_template {
diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
index 066ab0e64075..a65f080bd354 100644
--- a/lib/gpu_cmds.c
+++ b/lib/gpu_cmds.c
@@ -950,6 +950,16 @@ static void idd2_set_grfs_per_thread(struct xe3p_interface_descriptor_data *idd,
 		( 0,  1,  2,  3,  4,  5,   7,   9,  15));
 }
 
+/* bspec: 55400 */
+static void idd2_set_number_of_barriers(struct xe3p_interface_descriptor_data *idd,
+					const struct gpgpu_shader *shdr)
+{
+	igt_assert_lte(shdr->number_of_barriers, 32);
+	idd->dw05.number_of_barriers = lookup_lower_bound(shdr->number_of_barriers,
+		(0, 1, 2, 4, 8, 16, 24, 32),
+		(0, 1, 2, 3, 4,  5,  6,  7));
+}
+
 /* bspec: 75546 */
 static void idd2_set_slm_size(struct xe3p_interface_descriptor_data *idd,
 		     const struct gpgpu_shader *shdr)
@@ -985,6 +995,7 @@ xe3p_fill_interface_descriptor(struct intel_bb *ibb,
 		idd2_set_grfs_per_thread(idd, shdr);
 
 	idd->dw05.number_of_threads_in_gpgpu_thread_group = shdr->num_threads_in_tg;
+	idd2_set_number_of_barriers(idd, shdr);
 
 	if (shdr->slm_size)
 		idd2_set_slm_size(idd, shdr);

-- 
2.55.0

