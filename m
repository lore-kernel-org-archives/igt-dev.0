Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83824606A322
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nVwmpwrf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E115112716;
	Wed, 16 Dec 2026 10:30:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73ACD1126C6
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416091; x=1828952091;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=4H2sAazAJoCgZfrlqs/EbOaRc7sM0STG0SnilSaH/mU=;
 b=nVwmpwrfHZzF+tWf/NHPqGNFyBiy7PBLbkk87OTS/F1NNuKEqHVhF0+p
 u5aHyZZ62gQNnnHndFSdxy2xvZe3l9DuiKRnE9c52DMH8/U6C5k69k8BR
 uVH4t+2qcc99I7+p759/2ZuSKKI9UdGzmpTdjbKPpM/HrlyUqnojS6Ld/
 zJAYgrcdi561vMfP9XUUltGHcC7maYadeTJD7B3iis+djhZMJa6TXlgcK
 OrH9PJjRZogIbw40PavQcL5ig41hy4ruXDkzVJNktBonSqk/Qn8moXijl
 GadGP8de/v49Mg5EqzYLfCTgIiBpXp9Cy/WiLh5hEqQ3Yx3DY2pSonu5R g==;
X-CSE-ConnectionGUID: wOvM1HCaS4q3R6v85CqNOQ==
X-CSE-MsgGUID: sjMTABjLQBuKWfDhB2kByw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422249"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422249"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:49 -0800
X-CSE-ConnectionGUID: YnZsZPJdRwaTGcHjUwn2Vw==
X-CSE-MsgGUID: FjzXanWzRku6LaRN1DZnXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097167"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:47 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:15 +0100
Subject: [PATCH v3 16/17] lib/gpgpu_shader: add number_of_barriers for
 thread-group barrier support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-xe3p_lib_changes-v3-16-3d40ec2f4e17@intel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1920;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=HcKjME78qtA8DbKV3PSO4HOj8QCcQRlgUc1x59fttlo=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQJROq2lDLSj516XFCYA9GTLlZC5fWZ4RwFX
 HAqcJ+N3a+JAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkCQAKCRAjYrKT3hD9
 1yJPC/9yMU6WEt3LXf/SM/fuQcM5yuw+T3Fx1tWVNVlXekt+lfpQZ4TkF+2WgY4/G7cfw7PUXp9
 MRZ01d26A1fk6/NSNkJruEZrjVEDJuYQCNQQIIcRtU2c6vZwC6IPM7i0KM6wEOHgZhiER8ocyzl
 i3VB5S5Re7dBMlUoF95tByEZlcJZFqlmT6Ph1w6dts/Lotfj/gyG/32/Vz/YJ3Ble7kNv8o5xvN
 su5MBWh+f3wyeoUD2qsQvudM0xOj+U3R6MktkT2nHqOvSeESNOb/EeAGz2rUI+C8TET1a3uZC8n
 L7tLWU4nlx/Zw/AbUlTUo+rIi0BZFTRrp15npz1GNC5PKN+NfrT3YQtZj5GjCuHNxff/wgX7/Cb
 qvxtTInCLN8TVR4yN+k4ni9Zaw9Yn8ZaG1Zzq8RR+tnyt1qIxjmCj+s5ikg8C4Nuo4exE6ucwkA
 zVpg8/7Ka6Ai2cqhFANj2El41RGYrAH9Vrl+GEaZ9TThqIe3NPt4h/klGjeZLM1wiJl48=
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

