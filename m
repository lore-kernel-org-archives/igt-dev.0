Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F62606A32F
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fCyn0WKa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A92811240C;
	Wed,  9 Dec 2026 16:11:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F051112408
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 16:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796832614; x=1828368614;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yZ9Fd7c2fTXOe8Z8YUuxxvkMBJIYnFKDlINzU5ZV8kY=;
 b=fCyn0WKajtRPMZjeO1T6extcgW7UYmlwlOQCf1EO+xUr5IhQMaWH6eV3
 VXDVUHRa6QU1KKm2fTyjJ/dthEyRd3xN17dkaIEvHwemDwJYRPcKHY5OG
 xb0ZJ8UW4taTkzy/7oIdfI9m5RnGGBE0VORkD89yBowU87LGgF9DyuacV
 jcgOcmuz97mlpbcMbnMUVW3VnBH83cjYvl3OsKbgYczZfPfGHrkP2BCtm
 E2ai5UoMBU3gZhF1ZqXPlvx6fpWW9B11toL7V439eftVOZ/71Nn8OfQ2l
 FEvD8jTkioK5dgDhgx5l/z+GG/DR1yxhNHUZLi7FOeC0xGII77mim3NoV g==;
X-CSE-ConnectionGUID: beGHMI9RSPeS+va6BRpD/Q==
X-CSE-MsgGUID: G0A9yh8XS+C3vjJl/FdrOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5849380"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5849380"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 08:10:13 -0800
X-CSE-ConnectionGUID: P8Mbr+yGQnqRc9oMY9wmbg==
X-CSE-MsgGUID: DOPWf/kqR86pjuSrYg6Pbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15440804"
Received: from lab-ah.igk.intel.com ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 08:10:11 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>,
 Jakub Legowski <jakub.legowski@intel.com>,
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Subject: [PATCH v2 5/8] lib/gpgpu_shader: remove explicit suppress breakpoint
 param
Date: Wed,  9 Dec 2026 17:07:51 +0100
Message-ID: <20261209-xe_exec_sip_xe3p-v2-5-85e045f6fe3e@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209-xe_exec_sip_xe3p-v2-0-85e045f6fe3e@intel.com>
References: <20261209-xe_exec_sip_xe3p-v2-0-85e045f6fe3e@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=7085; i=andrzej.hajda@intel.com;
 h=from:subject:message-id; bh=NJtGyRKBo+4DcBOWZwmMfrH45nKt4jemXecvxvyCeqM=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrGXx+QUCnAUx+HaKWSTUYknBGXefiodHmBAwFV
 jzITvjInmqJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxl8fgAKCRAjYrKT3hD9
 13ASC/9HWhPUWoqbxqk3ZhANfyzpawzyjsgkZTZE8TqZcfAO0gOQRZ9L1Q94q34b6SgNAZTZo/z
 UD/6nUWyVhXXZz4F8syYg6//2V32XHMFRBr/x+uLl5/sIoinji7YEK0nMDOPe573LU3Vh3CqI0t
 pjiKA9VocaoWu0gqrwpAT9G72KPy9lIIPSpyL+k0/8izP7V/wGyohVJnfhEo2Ff1FpvflHyFUxH
 ge0IXXBw6zM3wrP4MQ24ZqtOC39D0OU2QZmVU3FY8jfrdgtCHDqJGvggtntIcQdsJd9jHtQdadY
 yeJw+qBekXCdxb/2yM4z26twnKU9xE/BCsoweukc8c8C0vSNU8eCYP/VvDeWZk6x4p3WiltifqB
 vZ3rpbJDWlA8PAONVadG8upXjwIWt51ZeCZkYq8BnTxUBo58fgTsTrW5gEoThj36B0AV+bUb+UF
 DHuYTNsYfNmDvRhpILtfJf97BDieHJVSzPDCKwTWPq+QLYx9tPEBzuvxeK7syUD0GEod8=
X-Developer-Key: i=andrzej.hajda@intel.com; a=openpgp;
 fpr=FCA8443134DDBF5DE17F034D2362B293DE10FDD7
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove explicit suppress breakpoint param, instead
dynamically enable breakpoint suppression in sip code
if breakpoint status is set.

Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c                   | 23 ++++++-----------
 lib/gpgpu_shader.c.gen.iga64_codes.c | 48 +++++++++++++++++++-----------------
 lib/gpgpu_shader.h                   |  3 +--
 tests/intel/xe_exec_sip.c            |  2 +-
 4 files changed, 36 insertions(+), 40 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 4f0396df3095..e153c362f3a7 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -877,28 +877,21 @@ void gpgpu_shader__write_on_exception(struct gpgpu_shader *shdr, uint32_t value,
 /**
  * gpgpu_shader__end_system_routine:
  * @shdr: shader to be modified
- * @breakpoint_suppress: breakpoint suppress flag
  *
  * Return from system routine. To prevent infinite jumping to the system
- * routine on a breakpoint, @breakpoint_suppress flag has to be set.
+ * routine on a breakpoint suppress breakpoint.
  */
-void gpgpu_shader__end_system_routine(struct gpgpu_shader *shdr,
-				      bool breakpoint_suppress)
+void gpgpu_shader__end_system_routine(struct gpgpu_shader *shdr)
 {
-	/*
-	 * set breakpoint suppress bit to avoid an endless loop
-	 * when sip was invoked by a breakpoint
-	 */
-	if (breakpoint_suppress)
-		emit_iga64_code(shdr, breakpoint_suppress, R"(
-(W)	or(1)		cr0.0:ud	cr0.0:ud	0x8000:ud
-		)");
-
 	emit_iga64_code(shdr, end_system_routine, R"(
-(W)	and(1)		cr0.1:ud	cr0.1:ud	ARG(0):ud
+(W)	mov(1)		f1.0:ud		0x0:ud
+(W)	and(1)(ne)f1.0	null:ud		cr0.1:ud	0x80000000:ud
+(W&f1.0)or(1)		cr0.0:ud	cr0.0:ud	0x8000:ud
+// clear all exceptions, except read only bit
+(W)	and(1)		cr0.1:ud	cr0.1:ud	0x047fffff:ud
 // return to an application
 (W)	and(1)		cr0.0:ud	cr0.0:ud	0x7FFFFFFD:ud
-	)", 0x7fffff | (1 << 26)); /* clear all exceptions, except read only bit */
+	)"); /* clear all exceptions, except read only bit */
 }
 
 /**
diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
index cb36998670db..f70e62f2cc34 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 0c79cb03ae27f62406e222cb2f485de6
+#define MD5_SUM_IGA64_ASMS fdc82d36ed261f1600eee32c6f881a54
 
 struct iga64_template const iga64_code_read_a64_d32[] = {
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
@@ -153,44 +153,48 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
 };
 
 struct iga64_template const iga64_code_end_system_routine[] = {
-	{ .gfx_ver = 2000, .size = 12, .code = (const uint32_t []) {
-		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
+	{ .gfx_ver = 2000, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x31014220, 0x00000000, 0x00000000,
+		0x80400965, 0x00018220, 0x22008010, 0x80000000,
+		0x84400966, 0x80018220, 0x02008000, 0x00008000,
+		0x80000965, 0x80118220, 0x02008010, 0x047fffff,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
-	{ .gfx_ver = 1270, .size = 12, .code = (const uint32_t []) {
-		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
+	{ .gfx_ver = 1270, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x31014220, 0x00000000, 0x00000000,
+		0x80800965, 0x00018220, 0x22008020, 0x80000000,
+		0x81800966, 0x80018220, 0x02008000, 0x00008000,
+		0x80000965, 0x80218220, 0x02008020, 0x047fffff,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
-	{ .gfx_ver = 1260, .size = 12, .code = (const uint32_t []) {
-		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
+	{ .gfx_ver = 1260, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x31014220, 0x00000000, 0x00000000,
+		0x80400965, 0x00018220, 0x22008010, 0x80000000,
+		0x84400966, 0x80018220, 0x02008000, 0x00008000,
+		0x80000965, 0x80118220, 0x02008010, 0x047fffff,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
-	{ .gfx_ver = 1250, .size = 12, .code = (const uint32_t []) {
-		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
+	{ .gfx_ver = 1250, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x31014220, 0x00000000, 0x00000000,
+		0x80800965, 0x00018220, 0x22008020, 0x80000000,
+		0x81800966, 0x80018220, 0x02008000, 0x00008000,
+		0x80000965, 0x80218220, 0x02008020, 0x047fffff,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
-	{ .gfx_ver = 0, .size = 12, .code = (const uint32_t []) {
-		0x80000165, 0x80218220, 0x02008020, 0xc0ded000,
+	{ .gfx_ver = 0, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x31014220, 0x00000000, 0x00000000,
+		0x80800165, 0x00018220, 0x22008020, 0x80000000,
+		0x81800166, 0x80018220, 0x02008000, 0x00008000,
+		0x80000165, 0x80218220, 0x02008020, 0x047fffff,
 		0x80000165, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000101, 0x00010000, 0x00000000, 0x00000000,
 	}}
 };
 
-struct iga64_template const iga64_code_breakpoint_suppress[] = {
-	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
-		0x80000966, 0x80018220, 0x02008000, 0x00008000,
-		0x80000901, 0x00010000, 0x00000000, 0x00000000,
-	}},
-	{ .gfx_ver = 0, .size = 8, .code = (const uint32_t []) {
-		0x80000166, 0x80018220, 0x02008000, 0x00008000,
-		0x80000101, 0x00010000, 0x00000000, 0x00000000,
-	}}
-};
-
 struct iga64_template const iga64_code_write_on_exception[] = {
 	{ .gfx_ver = 3500, .size = 64, .code = (const uint32_t []) {
 		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
index d55bd8c364f7..082cadd3e3ed 100644
--- a/lib/gpgpu_shader.h
+++ b/lib/gpgpu_shader.h
@@ -97,8 +97,7 @@ void gpgpu_shader__common_target_write_u32(struct gpgpu_shader *shdr,
 				     uint32_t y_offset, uint32_t value);
 void gpgpu_shader__clear_exception(struct gpgpu_shader *shdr, uint32_t value);
 void gpgpu_shader__set_exception(struct gpgpu_shader *shdr, uint32_t value);
-void gpgpu_shader__end_system_routine(struct gpgpu_shader *shdr,
-				      bool breakpoint_suppress);
+void gpgpu_shader__end_system_routine(struct gpgpu_shader *shdr);
 void gpgpu_shader__end_system_routine_step_if_eq(struct gpgpu_shader *shdr,
 						 uint32_t dw_offset,
 						 uint32_t value);
diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
index 024c594f5df3..b7cc91e79fd4 100644
--- a/tests/intel/xe_exec_sip.c
+++ b/tests/intel/xe_exec_sip.c
@@ -133,7 +133,7 @@ static struct gpgpu_shader *get_sip(int fd, enum sip_type sip_type, unsigned int
 		break;
 	}
 
-	gpgpu_shader__end_system_routine(sip, false);
+	gpgpu_shader__end_system_routine(sip);
 
 	return sip;
 }

-- 
2.55.0

