Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B23B606A31D
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 16:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DnhmW4C3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3C8010F4B9;
	Mon,  7 Dec 2026 16:50:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D91C10F4B8
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 16:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796662003; x=1828198003;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=jCOloB4tAUwKSFREH3VVJQ6k8xYViZzVR5L11IsB1Jw=;
 b=DnhmW4C3D9qwEoSloF08Mn+4Dehobuc32/RwZG508SoKFrucp0mQP2r3
 d69qswVmsi6cjK2gLQwzG6LrZAWT/IBowiHiZuKGXpI35agHZmsdNhafE
 IkY80Js2H2KAPuFyXJvQbiky0thwlgmTCpFTdp3WEUDGlc1gnCMUC0dj1
 Exoj/nV+btA71Qe3aDCuTJuAmM5EkacRZK733wpOWHyisPdiVD7dDa3hJ
 10v7yHTZFWTJlrpJRJU7OI33UFWZBJKDYf+b2OCkLHLMMj6/0R0O4IIbL
 TpZ0DjSZIsv9yHXq3ujJpHO5SGBaJB1mHkcywEpMBn9ZpgmaLYRkrYyGv A==;
X-CSE-ConnectionGUID: H4NTxZHnSv2L8yjbpxNEcg==
X-CSE-MsgGUID: iFveH4q2RbGD75jrrYNeFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5598166"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5598166"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:43 -0800
X-CSE-ConnectionGUID: WhYG2zKZR8KKEo5wAM2V8w==
X-CSE-MsgGUID: cYX14x7NScGbTDbxbx8isA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15208284"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:42 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Mon, 07 Dec 2026 17:44:36 +0100
Subject: [PATCH 5/8] lib/gpgpu_shader: remove explicit suppress breakpoint
 param
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xe_exec_sip_xe3p-v1-5-245f870905be@intel.com>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=7085;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=YYxA2fYHpDfOVqJUz7ShkwnJ1YBLDtJ6zB79Lj0++L0=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrFuJzs2N/2IQCwAqn7KPX11qdrS3w58vJib0/E
 s6NPS84pwKJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxbicwAKCRAjYrKT3hD9
 1yEAC/4576a+Blvaf48kI+IWozVy7WrrTpy6FZFGQRHRiICNtf3BeI4ZX9cycS1atcKTi6CdCy8
 uU4GQd0YHzXFTLE9Jr+gaLP8UBB3UWeEcZT1nafLGH7YckgC0yT9kI+HsGQe7cYZT7ZvlJhE1FD
 6q6Rg8xudRkS6icbZl+9bPMRwh4PbsCaRuzNhqgDLIzuax5uMsP68rz+fmMxc/9tnqZr1T0FJ6F
 vGhi7O6NpFOBiyS5qIrkPouWEyU2Qp6oBzEGPV0ylDWJiHwD/LeP/TNf1h3FtyKubG2HwmFR5s9
 61x4433vVEdLqntdVuM6ZAGuJid1VWa/8AfzeVT5E/76macX+deH2yqsPfdrctBzrxqw6r7n27V
 bxDq6DES7jXI1UrMIEKnRFiNnH1F6MOD7bnthQVLSf5ZY5Ket2nmUMiZHfaAWm4EZIzAXJ9gdui
 Gm7knaGvHcFj+UR6IQDDXRg+30xxhvZK4gXJE+LfJcrL7BSYobzjmnZkGJuUe1IUtdL8w=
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
index 4f0396df3095..d6f16a790522 100644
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
+(W)	mov(1)		f0.0:ud		0x0:ud
+(W)	and(1)(ne)f0.0	null:ud		cr0.1:ud	0x80000000:ud
+(W&f0.0)or(1)		cr0.0:ud	cr0.0:ud	0x8000:ud
+// clear all exceptions, except read only bit
+(W)	and(1)		cr0.1:ud	cr0.1:ud	0x047fffff:ud
 // return to an application
 (W)	and(1)		cr0.0:ud	cr0.0:ud	0x7FFFFFFD:ud
-	)", 0x7fffff | (1 << 26)); /* clear all exceptions, except read only bit */
+	)"); /* clear all exceptions, except read only bit */
 }
 
 /**
diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
index cb36998670db..1530c342361c 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 0c79cb03ae27f62406e222cb2f485de6
+#define MD5_SUM_IGA64_ASMS 497990eba0cb85ea6a016b9f728f0070
 
 struct iga64_template const iga64_code_read_a64_d32[] = {
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
@@ -153,44 +153,48 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
 };
 
 struct iga64_template const iga64_code_end_system_routine[] = {
-	{ .gfx_ver = 2000, .size = 12, .code = (const uint32_t []) {
-		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
+	{ .gfx_ver = 2000, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x30014220, 0x00000000, 0x00000000,
+		0x80000965, 0x00018220, 0x22008010, 0x80000000,
+		0x84000966, 0x80018220, 0x02008000, 0x00008000,
+		0x80000965, 0x80118220, 0x02008010, 0x047fffff,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
-	{ .gfx_ver = 1270, .size = 12, .code = (const uint32_t []) {
-		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
+	{ .gfx_ver = 1270, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x30014220, 0x00000000, 0x00000000,
+		0x80000965, 0x00018220, 0x22008020, 0x80000000,
+		0x81000966, 0x80018220, 0x02008000, 0x00008000,
+		0x80000965, 0x80218220, 0x02008020, 0x047fffff,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
-	{ .gfx_ver = 1260, .size = 12, .code = (const uint32_t []) {
-		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
+	{ .gfx_ver = 1260, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x30014220, 0x00000000, 0x00000000,
+		0x80000965, 0x00018220, 0x22008010, 0x80000000,
+		0x84000966, 0x80018220, 0x02008000, 0x00008000,
+		0x80000965, 0x80118220, 0x02008010, 0x047fffff,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
-	{ .gfx_ver = 1250, .size = 12, .code = (const uint32_t []) {
-		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
+	{ .gfx_ver = 1250, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x30014220, 0x00000000, 0x00000000,
+		0x80000965, 0x00018220, 0x22008020, 0x80000000,
+		0x81000966, 0x80018220, 0x02008000, 0x00008000,
+		0x80000965, 0x80218220, 0x02008020, 0x047fffff,
 		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
-	{ .gfx_ver = 0, .size = 12, .code = (const uint32_t []) {
-		0x80000165, 0x80218220, 0x02008020, 0xc0ded000,
+	{ .gfx_ver = 0, .size = 24, .code = (const uint32_t []) {
+		0x80000061, 0x30014220, 0x00000000, 0x00000000,
+		0x80000165, 0x00018220, 0x22008020, 0x80000000,
+		0x81000166, 0x80018220, 0x02008000, 0x00008000,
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

