Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71675606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 12:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J324eAau
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29AA710E0CE;
	Tue, 15 Dec 2026 12:29:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69AF810FE6A
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 12:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797337603; x=1828873603;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=f5ltvB5CjmzxYgEMK6kQ2My46jSLV6ApMBK6A40arBc=;
 b=J324eAauJkmM5blMjoRt/rULgwOQx+giNCFV9N90f/8KoNadQMhPVsU7
 9s/gxjgooNW4HIN6qTuxVpmvlZKumvMHgOsRv/iMulNwHB/YkOqeWNKE3
 qXIc+p7tHqB6JT7i6zSGrx0/1pYGV69PR9DY6zYX/LlfIxgTs8EiAXsPa
 6DxAiEA/Rjg2dHikgKl4CMa03eLYSFMpzFdz5aJx9hrZpucDopfvgXsuZ
 OG7QIc/HYqgRCnUJw9y2lVR0/C3mzFObJ/O+hCdW0wJl0zr/qzMlc+FKb
 PVatetyBz1vIzCgKX3A5fst52SBetEshXJK0BTXitNFWG8N5Dp92eZ9m1 w==;
X-CSE-ConnectionGUID: e00RBPEqRrqkY++Mow0dDA==
X-CSE-MsgGUID: qm8aJGc5RGCTXrg00npKXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6423499"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6423499"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:42 -0800
X-CSE-ConnectionGUID: 5nWWn/GqSpaAPEseAcjDhw==
X-CSE-MsgGUID: 1uunpiOgQtyyotH4WU8zUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16795994"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.110])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:40 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH i-g-t 3/7] tools/intel_vbt_decode: unify eDP data rate
 override printing
Date: Tue, 15 Dec 2026 14:26:20 +0200
Message-ID: <b4c0cdbc1574434619dc2aad4c226e6355f66dc2.1797337500.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797337500.git.jani.nikula@intel.com>
References: <cover.1797337500.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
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

The eDP data rate override is printed differently depending on whether
there's a value or not. Always print it the same way, with the "(none)"
on the following line like the values would be.

This is primarily to help subsequent changes.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 tools/intel_vbt_decode.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
index 81865a44f45d..cb0b483663ba 100644
--- a/tools/intel_vbt_decode.c
+++ b/tools/intel_vbt_decode.c
@@ -1143,13 +1143,12 @@ static void dump_edp_data_rate_override(uint32_t edp_data_rate_override)
 
 	edp_data_rate_override &= BDB_263_VBT_EDP_RATES_MASK;
 
-	printf("\t\teDP data rate override:");
+	printf("\t\teDP data rate override:\n");
 
 	if (!edp_data_rate_override) {
-		printf(" (none)\n");
+		printf("\t\t\t(none)\n");
 		return;
 	}
-	printf("\n");
 
 	for (i = 0; i < BDB_263_VBT_EDP_NUM_RATES; i++)
 		if (link_rates[i][0] & edp_data_rate_override)
-- 
2.47.3

