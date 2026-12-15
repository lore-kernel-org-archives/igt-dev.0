Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAADC606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 12:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nz633vPQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F12A10E67B;
	Tue, 15 Dec 2026 12:34:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9FD110E0CE
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 12:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797337620; x=1828873620;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Tj4GIEyU8AgZLy8UP3XnNonvSQet69Xk9JoRbFJHeGw=;
 b=nz633vPQwIVkgCwpu7MNwrwPR3SRMYWX3ozyNI+v89VxlMwNROxiatp9
 FfzCVkiKQ3QnQ6c1cxl8B9reCu+krxXKmnmB0NIi4TGA2DKJYi5cAc/5B
 sX8dCDH+xvma6UYd6Hfl8Y7npP/T/YyCzj16p6uswneZN6E7eSUhfXL7U
 Jg5pVLOAYnMfrupqjEqzY917h/y6cI8ZG7xc9sGtiSVgpmsvC3zA7tPEh
 szT50+HMefUebih8CntwvzmDlJ4g8fB4PW1wGueStH8bWjiD4+giFENYD
 9Z5911kUIqXugP940jLmDE7FwxNV8ibhZqJpnZkzw2VDJdMAYjugpYkFL w==;
X-CSE-ConnectionGUID: zI2y4NMrTCmnXd6e5UD2XA==
X-CSE-MsgGUID: bLrJ1scJSoiomd9bAI9VRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="140817"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="140817"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:27:00 -0800
X-CSE-ConnectionGUID: 0TFItUuvSh2l+7nKyNhGfg==
X-CSE-MsgGUID: pi9mTdv0Ty6+ezHE/0MpLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17058339"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.110])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:58 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH i-g-t 7/7] tools/intel_vbt_decode: add indent parameter to
 hex_dump()
Date: Tue, 15 Dec 2026 14:26:24 +0200
Message-ID: <0f3c4780da3825f8ce8cfc57235f5135e936d6df.1797337500.git.jani.nikula@intel.com>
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

The hex_dump() function is used in different indentation contexts, but
with the same indent. Pass the indent level to the function, and fix the
indent levels.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 tools/intel_vbt_decode.c | 32 +++++++++++++++++---------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
index 0e4a57338c10..598778c27ddd 100644
--- a/tools/intel_vbt_decode.c
+++ b/tools/intel_vbt_decode.c
@@ -89,14 +89,22 @@ struct edid {
 	/* ... */
 } __packed;
 
-static void hex_dump(const void *data, uint32_t size)
+static void print_indent(int indent)
+{
+	for (int i = 0; i < indent; i++)
+		putchar('\t');
+}
+
+static void hex_dump(int indent, const void *data, uint32_t size)
 {
 	int i;
 	const uint8_t *p = data;
 
 	for (i = 0; i < size; i++) {
-		if (i % 16 == 0)
-			printf("\t%04x: ", i);
+		if (i % 16 == 0) {
+			print_indent(indent);
+			printf("%04x: ", i);
+		}
 		printf("%02x", p[i]);
 		if (i % 16 == 15) {
 			if (i + 1 < size)
@@ -110,12 +118,6 @@ static void hex_dump(const void *data, uint32_t size)
 	printf("\n\n");
 }
 
-static void print_indent(int indent)
-{
-	for (int i = 0; i < indent; i++)
-		putchar('\t');
-}
-
 __attribute__((__format__(printf, 3, 4)))
 static void field(int indent, const char *title, const char *format, ...)
 {
@@ -3301,11 +3303,11 @@ static void dump_rgb_palette(struct context *context,
 	field(1, "Is enabled", "%s (0x%02x)", YESNO(pal->is_enabled), pal->is_enabled);
 
 	heading(1, "Red");
-	hex_dump(pal->red, sizeof(pal->red));
+	hex_dump(2, pal->red, sizeof(pal->red));
 	heading(1, "Green");
-	hex_dump(pal->green, sizeof(pal->green));
+	hex_dump(2, pal->green, sizeof(pal->green));
 	heading(1, "Blue");
-	hex_dump(pal->blue, sizeof(pal->blue));
+	hex_dump(2, pal->blue, sizeof(pal->blue));
 }
 
 #define KB(x) ((x) * 1024)
@@ -3910,7 +3912,7 @@ struct dumper dumpers[] = {
 
 static void hex_dump_block(const struct bdb_block *block)
 {
-	hex_dump(block->data, 3 + block->size);
+	hex_dump(1, block->data, 3 + block->size);
 }
 
 static bool dump_section(struct context *context, int section_id)
@@ -3996,7 +3998,7 @@ static void dump_headers(struct context *context)
 
 	printf("VBT header:\n");
 	if (context->hexdump)
-		hex_dump(vbt, vbt->header_size);
+		hex_dump(1, vbt, vbt->header_size);
 
 	field(1, "VBT signature", "\"%.*s\"", (int)sizeof(vbt->signature), vbt->signature);
 	field(1, "VBT version", "0x%04x (%d.%d)",
@@ -4016,7 +4018,7 @@ static void dump_headers(struct context *context)
 
 	printf("BDB header:\n");
 	if (context->hexdump)
-		hex_dump(bdb, bdb->header_size);
+		hex_dump(1, bdb, bdb->header_size);
 
 	field(1, "BDB signature", "\"%.*s\"", (int)sizeof(bdb->signature), bdb->signature);
 	field(1, "BDB version", "%d", bdb->version);
-- 
2.47.3

