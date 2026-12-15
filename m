Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88742606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 12:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cCXoFYNs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4021C10FE56;
	Tue, 15 Dec 2026 12:31:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A86A10E298
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 12:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797337616; x=1828873616;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MZDQxTwFUHeVTvem1KHFS1/zMz+sTkhQMCdCl7wD660=;
 b=cCXoFYNsUZtJxxJAxmEnoCCCSYEJdUSUTrDfm8dbU928g4gOCxCVlHEu
 K7vC1J+u49BcxcOg50XijWdGeTv/LTD43hxToYFIGTgPk7PqgoO7e6/df
 3JUVTrnQhcDvucUnP109W5BT7oPj6LSUH3f0fR6LTpQGTOWO4jAvlY1rc
 LrbggM/7cqAqbUNzbQzutGetTAmJ+fOypyoXIJ3MQywO2Sa4yhLfXkFW+
 RfqWlnKI4JOorc3lToY2HZnSwBQwugFCQrC4xk+h7yMNLxyL756WYwoUZ
 4PfT4VWpCMOC6QJY9BhB571ZR2psolqWrsq0LzlaQZLiJMFsp0OZOPpGj w==;
X-CSE-ConnectionGUID: Ue5U3En4QiKde0/1Ac0AWg==
X-CSE-MsgGUID: dFFpxe+iRvWj6Fv0giBRLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6423522"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6423522"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:56 -0800
X-CSE-ConnectionGUID: LwBTqknaTwKHrGntv4ZmXA==
X-CSE-MsgGUID: mKsF7/uhRm+DuNbu2FqTiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16796021"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.110])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:54 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH i-g-t 6/7] tools/intel_vbt_decode: pass indent to
 print_detail_timing_data() and dump_pnp_id()
Date: Tue, 15 Dec 2026 14:26:23 +0200
Message-ID: <89ef6fb8889757e4bed1f8a0b3c8aff43edf4dd8.1797337500.git.jani.nikula@intel.com>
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

The print_detail_timing_data() and dump_pnp_id() functions are used in
different indentation contexts, but with the same indent. Pass the
indent level to the functions, and fix the indent levels.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 tools/intel_vbt_decode.c | 40 ++++++++++++++++++++--------------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
index 9172588dca30..0e4a57338c10 100644
--- a/tools/intel_vbt_decode.c
+++ b/tools/intel_vbt_decode.c
@@ -1705,7 +1705,7 @@ static void dump_lfp_data_ptrs(struct context *context,
 }
 
 static void
-print_detail_timing_data(const struct bdb_edid_dtd *dvo_timing)
+print_detail_timing_data(int indent, const struct bdb_edid_dtd *dvo_timing)
 {
 	int display, sync_start, sync_end, total;
 
@@ -1716,10 +1716,10 @@ print_detail_timing_data(const struct bdb_edid_dtd *dvo_timing)
 				 dvo_timing->hsync_pulse_width_lo);
 	total = display +
 		((dvo_timing->hblank_hi << 8) | dvo_timing->hblank_lo);
-	field(3, "hdisplay", "%d", display);
-	field(3, "hsync", "[%d, %d] %s",
+	field(indent, "hdisplay", "%d", display);
+	field(indent, "hsync", "[%d, %d] %s",
 	      sync_start, sync_end, dvo_timing->hsync_positive ? "+sync" : "-sync");
-	field(3, "htotal", "%d", total);
+	field(indent, "htotal", "%d", total);
 
 	display = (dvo_timing->vactive_hi << 8) | dvo_timing->vactive_lo;
 	sync_start = display + ((dvo_timing->vsync_off_hi << 8) |
@@ -1728,12 +1728,12 @@ print_detail_timing_data(const struct bdb_edid_dtd *dvo_timing)
 				 dvo_timing->vsync_pulse_width_lo);
 	total = display +
 		((dvo_timing->vblank_hi << 8) | dvo_timing->vblank_lo);
-	field(3, "vdisplay", "%d", display);
-	field(3, "vsync", "[%d, %d] %s",
+	field(indent, "vdisplay", "%d", display);
+	field(indent, "vsync", "[%d, %d] %s",
 	      sync_start, sync_end, dvo_timing->vsync_positive ? "+sync" : "-sync");
-	field(3, "vtotal", "%d", total);
+	field(indent, "vtotal", "%d", total);
 
-	field(3, "clock", "%d", dvo_timing->clock * 10);
+	field(indent, "clock", "%d", dvo_timing->clock * 10);
 }
 
 static char *decode_pnp_id(u16 mfg_name, char str[4])
@@ -1748,15 +1748,15 @@ static char *decode_pnp_id(u16 mfg_name, char str[4])
 	return str;
 }
 
-static void dump_pnp_id(const struct bdb_edid_pnp_id *pnp_id)
+static void dump_pnp_id(int indent, const struct bdb_edid_pnp_id *pnp_id)
 {
 	char mfg[4];
 
-	field(3, "Mfg name", "%s (0x%x)", decode_pnp_id(pnp_id->mfg_name, mfg), pnp_id->mfg_name);
-	field(3, "Product code", "%u", pnp_id->product_code);
-	field(3, "Serial", "%u", pnp_id->serial);
-	field(3, "Mfg week", "%d", pnp_id->mfg_week);
-	field(3, "Mfg year", "%d", 1990 + pnp_id->mfg_year);
+	field(indent, "Mfg name", "%s (0x%x)", decode_pnp_id(pnp_id->mfg_name, mfg), pnp_id->mfg_name);
+	field(indent, "Product code", "%u", pnp_id->product_code);
+	field(indent, "Serial", "%u", pnp_id->serial);
+	field(indent, "Mfg week", "%d", pnp_id->mfg_week);
+	field(indent, "Mfg year", "%d", 1990 + pnp_id->mfg_year);
 }
 
 static void dump_lfp_data(struct context *context,
@@ -1795,10 +1795,10 @@ static void dump_lfp_data(struct context *context,
 		field(3, "PFIT", "0x%08lx", (unsigned long)fp_timing->pfit_reg_val);
 
 		heading(2, "DVO timing");
-		print_detail_timing_data(dvo_timing);
+		print_detail_timing_data(3, dvo_timing);
 
 		heading(2, "PnP ID");
-		dump_pnp_id(pnp_id);
+		dump_pnp_id(3, pnp_id);
 
 		if (!ptrs->panel_name.table_size)
 			continue;
@@ -2291,7 +2291,7 @@ static void dump_oem_custom(struct context *context,
 		field(2, "Refresh rate", "%d", m->refresh_rate);
 
 		heading(2, "DTD");
-		print_detail_timing_data(&m->dtd);
+		print_detail_timing_data(3, &m->dtd);
 
 		if (oem->entry_size >= 28)
 			field(2, "Display flags 2", "%s (0x%04x)",
@@ -2471,7 +2471,7 @@ static void dump_efp_dtd(struct context *context,
 
 	for (int n = 0; n < ARRAY_SIZE(efp->dtd); n++) {
 		heading(1, "EFP DTD #%d", n + 1);
-		print_detail_timing_data(&efp->dtd[n]);
+		print_detail_timing_data(2, &efp->dtd[n]);
 	}
 }
 
@@ -2611,7 +2611,7 @@ static void dump_sdvo_lvds_dtd(struct context *context,
 
 	for (int n = 0; n < ARRAY_SIZE(t->dtd); n++) {
 		heading(1, "SDVO Panel %d%s", n, sdvo_panel_str(context, n));
-		print_detail_timing_data(&t->dtd[n]);
+		print_detail_timing_data(2, &t->dtd[n]);
 	}
 }
 
@@ -2622,7 +2622,7 @@ static void dump_sdvo_lvds_pnp_id(struct context *context,
 
 	for (int n = 0; n < ARRAY_SIZE(t->pnp_id); n++) {
 		heading(1, "SDVO Panel %d%s", n, sdvo_panel_str(context, n));
-		dump_pnp_id(&t->pnp_id[n]);
+		dump_pnp_id(2, &t->pnp_id[n]);
 	}
 }
 
-- 
2.47.3

