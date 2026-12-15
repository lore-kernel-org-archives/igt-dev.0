Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C32606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=atU510LR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3468710E578;
	Tue, 15 Dec 2026 10:31:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1E7810FD82
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797330614; x=1828866614;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=54JaXE7DxoIC41K4FzjsHkoyTXZJT/9SUE6Bp2QNnAA=;
 b=atU510LRh+S3rVuwbJ5J5buURjvc4ysLz64PFcqoZ9sE0+H7a9bqDan1
 bfAdX9HOuJtaJVFs6G7/Bl3yPFR5MSOFz+ffzcRLTCP+8DJ63yJE3cRvz
 bztIYaMNWAkLU6YbbJ3MNG4KOvpp+YzUt6g4iVcW9JtscSfDOo76MqBHt
 86Z2bJVqCZDu3nYzjvADRmisuDk9WmmpuKkUlBoAGdqioPB1cvBEO7QuQ
 z+3KFJyS90uRB/gY3u+Wbip71htMqZAi/UIEpT+VjXvzpiaZkqNpqj0Ao
 AV4q5dhNz3RQKrdfnM1Nikp2naFYWcxuzKGG/ecYXyd+7Mypag4z8HIMe A==;
X-CSE-ConnectionGUID: NrkNd1OkTxmVITAAlyE/Hw==
X-CSE-MsgGUID: wPZC6DSJQy6caQGOxPabbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6281329"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6281329"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:30:14 -0800
X-CSE-ConnectionGUID: DcLvuHhaSP6GebgX/4Fdug==
X-CSE-MsgGUID: dPgonZs8SPSichD4BQ5cuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16885974"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.110])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:30:13 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH i-g-t] tools/intel_vbt_decode: decode panel PnP ID date
 properly
Date: Tue, 15 Dec 2026 12:30:09 +0200
Message-ID: <20261215103009.1584729-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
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

Decode the PnP ID date according to spec.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 tools/intel_vbt_decode.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
index 9451a77318ae..0ecb65ad2b74 100644
--- a/tools/intel_vbt_decode.c
+++ b/tools/intel_vbt_decode.c
@@ -1757,14 +1757,20 @@ static char *decode_pnp_id(u16 mfg_name, char str[4])
 
 static void dump_pnp_id(const struct bdb_edid_pnp_id *pnp_id)
 {
+	int week = pnp_id->mfg_week;
+	int year = pnp_id->mfg_year + 1990;
 	char mfg[4];
 
-	printf("\t\t  Mfg name: %s (0x%x)\n",
+	printf("\t\t  Manufacturer name: %s (0x%x)\n",
 	       decode_pnp_id(pnp_id->mfg_name, mfg), pnp_id->mfg_name);
 	printf("\t\t  Product code: %u\n", pnp_id->product_code);
-	printf("\t\t  Serial: %u\n", pnp_id->serial);
-	printf("\t\t  Mfg week: %d\n", pnp_id->mfg_week);
-	printf("\t\t  Mfg year: %d\n", 1990 + pnp_id->mfg_year);
+	printf("\t\t  Serial number: %u\n", pnp_id->serial);
+	if (week == 0xff)
+		printf("\t\t  Model year: %d\n", year);
+	else if (!week)
+		printf("\t\t  Year of manufacture: %d\n", year);
+	else
+		printf("\t\t  Week/year of manufacture: %d/%d\n", week, year);
 }
 
 static void dump_lfp_data(struct context *context,
-- 
2.47.3

