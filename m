Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD5D606A687
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bpbyj9DP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2FC611271A;
	Wed, 16 Dec 2026 10:32:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 406291126DF
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416081; x=1828952081;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=8xVzSV7TDYdWXbyiRCTRa8SsEHUK3psXs7Kwbllhs3k=;
 b=Bpbyj9DPhrE2FFZ59KMOtk0umD1jMxfuC5qhPh0/B4x3gbep7QHbq+g6
 AUy5Um38/DXP3dHdLe6nFcSDxWnfZSz49osrtr7idEw8FR+/K2VnAOj8/
 jukrOritx6xzrnXuhHzlc1OCgo3+VTDRPMTCCARJRHLskxL9yzqaPQUYA
 HhQeevqa0+juYWxDL05T3u/fcYo2Qy7fG5LwQES+/y+xUJQSES2vHEeJG
 YuzDlNWbERdDK1mG2NGfaLq6U23S5IiliOobO3iduryjL0liAoLjZbatY
 +GY7+BfWHwN3ChGHAqG2ST3A6dBpcfuD4N2WQHquNmcEn5S/alY0iavTN Q==;
X-CSE-ConnectionGUID: oa/VpRNoRKWKRh62/wYyLQ==
X-CSE-MsgGUID: yVcmysJ0S9ym6aishRWHEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422222"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422222"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:39 -0800
X-CSE-ConnectionGUID: 8HJe1vw2SSmjmzu2Kml6fg==
X-CSE-MsgGUID: K7RLitIvQ7uKojAj0Afrag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097102"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:37 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Wed, 16 Dec 2026 11:12:09 +0100
Subject: [PATCH v3 10/17] lib/gpgpu_shader: Define breakpoint bit as a
 macro
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-xe3p_lib_changes-v3-10-3d40ec2f4e17@intel.com>
References: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
In-Reply-To: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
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
 bh=J1TWuI1cRc7Mnpvwafu+/tfkmFQUQ8zZtAmt6odpDgM=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQGRvsClMb+1TekDh7q/q8aY0l6Vlg0GQg+g
 z7BsdSZ3beJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkBgAKCRAjYrKT3hD9
 167bDACLpc9l3vC0Sz2PobjkrzhlUk2DCW6khuT43dtv+AuOfcQlWHFneJW/AC7aFsvfi+BiPD7
 NXB9AVX+aJZL8GvQz49PQTqkHrFlrqo7Cf/mxTanezrpjyHcJM8WofkROhegPzlckgCc5KgAWaW
 Pu1lvrm+gfwCArsgotu75l8CetcQAjRxmGQknhGdFO3jrVuygGKyrZm8LLAdxMJN9qEnkS8nU+J
 DWmnXbxXpQhJ2VnUP2V1UZhcrT0Oeu7O/GFJ097iMYGcCu+oarecvKQlvurB2b3WUaZysau+HpJ
 VWA2cbeZg08diUt+RcFXLxfK/qbcXdKhOEzy/ReJODRtTGk//1I7Oac1dwjOZzlcO5Q8t3dzTvf
 3dtb1HK7QQ9AUEzNOE2f0Chm+0BYYnx5aItjXC9fQxviwCqAC5lQsG2K/ld2z7dy6hpBw2YvmRq
 XDeW8afyOgnqxNySxslZLP5Rgsnm2+HaNbDJJk2AaNSfZd2SMBf+sD0xatCe7GmO49Zew=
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

From: Kolanupaka Naveena <kolanupaka.naveena@intel.com>

Introduce a macro to improve code maintainability.

Signed-off-by: Kolanupaka Naveena <kolanupaka.naveena@intel.com>
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
---
 lib/gpgpu_shader.c | 2 +-
 lib/gpgpu_shader.h | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 2f57d6b3cc1f..e44ec6ec9d94 100644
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

