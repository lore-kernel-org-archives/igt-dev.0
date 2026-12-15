Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3253606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BJh6Dfmd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B42C1120AF;
	Tue, 15 Dec 2026 16:04:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DC1110E7B5
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349659; x=1828885659;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=bCl5TSG/wl5nQxkdRh6MXEQE9UrohalVz/ckOv8pbhc=;
 b=BJh6DfmdVXphoWyUXIxkkWqGAjbsAoNW+NWKdqDaSrhU2+pxh11+EOWD
 u4sUPwsgh91BN7mVGsBPGHKlFP4LNcNFbQO/z1Cza7ynwVkWgv8pBQyh8
 +JLAkTGs8/leBR1yLeOmfwhM/Ip/Mv8w/uIZF1IRImNj/z+qybAB9kGb+
 8pvT2v7mv2IA8juAEd/LzIHcksurZfxGwkNzuu3kXU3uuAHvsQfgmjWWG
 k5loIg8879mCkVyoujctHRhBD+/ws+CXZgehtB0bz0UUmWm912fI8HD/P
 qAXmvpbjjrh5NbpW/BAY9OkZ76pM5Ql72aGF9ERHmM9iZRTWbDeD/+2rn g==;
X-CSE-ConnectionGUID: Mlq2QpmlSp2YRS+rIo9SHw==
X-CSE-MsgGUID: J7u9HgyHR5C/24ufKOvbCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663539"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663539"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:38 -0800
X-CSE-ConnectionGUID: B8SAG+IlR46h+nRpoeiZdw==
X-CSE-MsgGUID: sQtfhjq2TlqREAd+8kujvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970256"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:37 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:22 +0100
Subject: [PATCH v2 16/17] lib/gpgpu_shader: add number_of_barriers for
 thread-group barrier support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-xe3p_lib_changes-v2-16-7127568e9f02@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1920;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=HcKjME78qtA8DbKV3PSO4HOj8QCcQRlgUc1x59fttlo=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrIWCKAD1rk6AMTqBKs8y0PugroVpGlxK+USDhu
 GE0+2nwRyGJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayFgigAKCRAjYrKT3hD9
 18UGC/9bXgvIjlgKDxCWS7i3obN2tdd818+UzyNXHVJepAK95PwhfAdph4BfAkFLwS4q+DpUBcu
 UBWMtlkbkM1KT8burGLjFrD/Ry4SL/KR/vyLuNjiXXg9+HlP0ZUoBZkG7EznsJDK5lRD5rg5JSd
 G9XBkZrN3QbeKSgllKTe9I3fanDiSm4o+TjRIqBvQP7IGSeWstqzNIlHzKu0Sc5UaK6PLZdXd9E
 fUHHu6ms6JJuU4OslXGOXF6ADDZZe3GXkvN3+fVWE4SP3KsL/Eg70+QPzxlhEmrF7K/P0Vqyag6
 CZN/qpc6vk75yzUwu0/n9YIIfxLn5M0kr9u/mF/qYy6oHeUJuQWh3/ZEwrmTCUK1pAHPYLtVz+6
 K3G5eyDVFUN0re6mqXlElTOejtwbs6fu+KNrUw0GVQNVRoZOXfI5m7Y7cDoHmcMykWpHSYdw0jC
 2w5MGH3xRN2MWRvj+TfRhZoHuV1U7tv3nDR3gQ2d0/aC1fqjdw9MQX4aeRhWbYMyoEIYg=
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

Add a number_of_barriers field to struct gpgpu_shader holding a plain
barrier count, and translate it to the arch-dependent BARRIER_SIZE enum
in xe3p_fill_interface_descriptor() via idd2_set_number_of_barriers().
Defaults to 0 (no barriers) from gpgpu_shader_create().

Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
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

