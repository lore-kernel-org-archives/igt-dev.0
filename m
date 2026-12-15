Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C17C606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 12:33:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=npIGFsPI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1381910E200;
	Tue, 15 Dec 2026 12:33:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C69D10E0CE
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 12:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797337606; x=1828873606;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pjq/q03HSUFZhF6l8lZrAabPn/Fe2jlo9llMpqaY7x4=;
 b=npIGFsPITTiDjnFRxAvv8Wrwjx7WYnp1/nOB6/FzTHAXNEsFLY99xSft
 PWDkXjtfbfstJ4RhD6O/OBFyRr9jGYP5Dd3XhpY46g0Rw/uCZiiFyIn8T
 JktevIGP5DglIoI6uOtkaY4eqwIcp0loQgiHATvVAP/cZLpSqhxuGN8Uj
 GFPSwE5ubsI0DMBC0i2Z07XhlrQhAkHv3tAfgSfYayY/wrNJ63eZ8oFNo
 7HE9L6Qx7PPBA2ymxPN9evPoiLus+ZfpcbIerVi8Wq5W/WVa+RbOosG77
 QAJkJHJ+2Oj6mnTUANjUElGJqYc+CuvGqHLg10u9gIDQmg3GKi3T02h7a w==;
X-CSE-ConnectionGUID: GBa6atlFTi+/U6f8FanAHA==
X-CSE-MsgGUID: Q4tBpggoSqe9e1uUTQNTzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="140782"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="140782"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:46 -0800
X-CSE-ConnectionGUID: oJQ1eKV+Te6DzgNqE0LrJg==
X-CSE-MsgGUID: v/BD0AyqTuikR/qcpeWelQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17058309"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.110])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:45 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH i-g-t 4/7] tools/intel_vbt_decode: add
 videomode_color_format() and dual_link_mode() helpers
Date: Tue, 15 Dec 2026 14:26:21 +0200
Message-ID: <acd308a09e0edc0c6923b27805c5de57e65e89ea.1797337500.git.jani.nikula@intel.com>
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

Add videomode_color_format() and dual_link_mode() for returning the
strings for what is obvious from their names. This is to unify the field
printing to help the subsequent changes.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 tools/intel_vbt_decode.c | 53 ++++++++++++++++++++++++++--------------
 1 file changed, 35 insertions(+), 18 deletions(-)

diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
index cb0b483663ba..e853a2bb13ed 100644
--- a/tools/intel_vbt_decode.c
+++ b/tools/intel_vbt_decode.c
@@ -2860,6 +2860,38 @@ static void dump_fixed_set_mode(struct context *context,
 	printf("\tY Res: %d\n", f->y_res);
 }
 
+static const char *videomode_color_format(int format)
+{
+	switch (format) {
+	case 0:
+		return "Not supported";
+	case PIXEL_FORMAT_RGB565:
+		return "RGB565";
+	case PIXEL_FORMAT_RGB666:
+		return "RGB666";
+	case PIXEL_FORMAT_RGB666_LOOSELY_PACKED:
+		return "RGB666 Loosely Packed";
+	case PIXEL_FORMAT_RGB888:
+		return "RGB888";
+	default:
+		return "Unknown";
+	}
+}
+
+static const char *dual_link_mode(int dual_link)
+{
+	switch (dual_link) {
+	case DUAL_LINK_NOT_SUPPORTED:
+		return "Not supported";
+	case DUAL_LINK_FRONT_BACK:
+		return "Front Back mode";
+	case DUAL_LINK_PIXEL_ALT:
+		return "Pixel Alternative Mode";
+	default:
+		return "Unknown";
+	}
+}
+
 static void dump_mipi_config(struct context *context,
 			     const struct bdb_block *block)
 {
@@ -2879,17 +2911,8 @@ static void dump_mipi_config(struct context *context,
 		printf("\t\t\tBTA disable: %s\n", config->bta_disable ? "Disabled" : "Enabled");
 		printf("\t\t\tPanel Rotation: %d degrees\n", config->rotation * 90);
 
-		printf("\t\t\tVideo Mode Color Format: ");
-		if (config->videomode_color_format == 0)
-			printf("Not supported\n");
-		else if (config->videomode_color_format == 1)
-			printf("RGB565\n");
-		else if (config->videomode_color_format == 2)
-			printf("RGB666\n");
-		else if (config->videomode_color_format == 3)
-			printf("RGB666 Loosely Packed\n");
-		else if (config->videomode_color_format == 4)
-			printf("RGB888\n");
+		printf("\t\t\tVideo Mode Color Format: %s\n",
+		       videomode_color_format(config->videomode_color_format));
 		printf("\t\t\tPPS GPIO Pins: %s \n",
 		       config->pwm_blc ? "Using SOC" : "Using PMIC");
 		printf("\t\t\tCABC Support: %s\n",
@@ -2907,13 +2930,7 @@ static void dump_mipi_config(struct context *context,
 		printf("\t\tPort Desc\n");
 		printf("\t\t\tPixel overlap: %d\n", config->pixel_overlap);
 		printf("\t\t\tLane Count: %d\n", config->lane_cnt + 1);
-		printf("\t\t\tDual Link Support: ");
-		if (config->dual_link == 0)
-			printf("not supported\n");
-		else if (config->dual_link == 1)
-			printf("Front Back mode\n");
-		else
-			printf("Pixel Alternative Mode\n");
+		printf("\t\t\tDual Link Support: %s\n", dual_link_mode(config->dual_link));
 
 		printf("\t\tDphy Flags\n");
 		printf("\t\t\tClock Stop: %s\n",
-- 
2.47.3

