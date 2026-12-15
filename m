Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9984C606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GMRk3V2k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 531E21120AB;
	Tue, 15 Dec 2026 16:05:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF9C510ED0B
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349661; x=1828885661;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=CLRE8+IjBUv+xWAWPo/GRGVB1y3V7QWRJO/vwwf3KAI=;
 b=GMRk3V2kcjHiU+dDTg11AZJ1aMW5xRyYkDSeqQerXXi3VJoKy3Rf5zP0
 /eEU/Ef4bxtN+kiio1X29mql5R/0Ot5ddgG+ANaJsBbf01Q7l/OHs6WB/
 UV0dyqQXlOZ6e+wpNDJ6t6DPUcg/y5If14tAjK9WjV88AV6dIq0snBelh
 HYfY1G8vOpUCfz5GUu+YpwbKW2sEwwWpl+p9FjrhAU07tfXLxC4TZ6TaH
 S6ojTfIIjaeDNwjN395OF5ZAU1HRlH69SLbSTjWKcv3V5tBLG8JV9vwR8
 arzIUw64mnZuHVXi0e3MEbQPqAWfB8g/AzDxe01OfVyejuuEx5kJ6cOzk A==;
X-CSE-ConnectionGUID: YfEhDz2SQdyYK4mPVA/ZlQ==
X-CSE-MsgGUID: QNIhdbPOQJSrN1+dPCxSIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663540"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663540"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:40 -0800
X-CSE-ConnectionGUID: kR6LUL32RsuCkIBLcIkvHg==
X-CSE-MsgGUID: B3HBWf9STpGxlgcWqmSeYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970261"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:39 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Tue, 15 Dec 2026 16:45:23 +0100
Subject: [PATCH v2 17/17] lib/gpgpu_shader: Avoid overwriting shader
 registers in SIP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-xe3p_lib_changes-v2-17-7127568e9f02@intel.com>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
In-Reply-To: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=7989;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=JoApc0EEqnapYjuomp5zNRitDKrDrSf9R4mrbXzEbPo=;
 b=kA0DAAoBI2Kyk94Q/dcByyZiAGshYIuh98IjqB36hlc7QdZjzQpT0AzSKuHv5fkZhZ7J4Ly0A
 YkBswQAAQoAHRYhBPyoRDE03b9d4X8DTSNispPeEP3XBQJrIWCLAAoJECNispPeEP3XyOoL/16v
 4B9if6ISAjGTKuMnf4BgI0Cmfz7d+5g2OMkQ+9eoAdDM9hxeOCAy5va8p1VhSG6qKvec3IPxv9z
 BZaU2exwhFlKeX3DKt7CgRCFdIHnQ1Cv3vfNqaf9tCxYb6b+TQiUs8Rlx0KW8WmGUy2mVnayP7Z
 JmwWM5XvgNGAWckw1YxfEUvPllDH70NfchmRIqxRii5t1srU/pPAM+G88xSPaBRHsCfXl9rzIrc
 cXf2Q9meWgieBv+KkYde8W63Ps1S89LnuFNpFhpEqYu3i44AQVrWAMUyh7qCdoWrKrz26WZZXGh
 k6qrQfUBEk319Bm3xq96+6SsL9pwBSYyBl4InUfyopjvzlsfp4FBMUdcseA8Tib9N+U41q/p30Z
 mfrLnCzr0xpuFzaFohFxIFbXfBHAGQfO7Kn7gBth+IlR2/brInocsAvrgV6rFw8Ll8GPNnW3uJa
 NpOtWTDd7zfyaB+lV+SzFYf41k9Hj7sOq5JbJWr6U9LIMWDSHdGny/WvB2ZA==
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

From: Jakub Legowski <jakub.legowski@intel.com>

The SIP reuses r4/r5, which the application shader uses
to calculate store addresses and hold payload data. If an
asynchronous interrupt occurs during address calculation, SIP
overwrites values still needed by the shader after resume.

The SIP epilogue also overwrites f0.0, potentially changing
the outcome of a pending conditional branch in the shader.

Use r6/r7 for SIP AIP stores and f1.0 for the end of SIP
to avoid these register collisions.

Signed-off-by: Jakub Legowski <jakub.legowski@intel.com>
Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c                   |  6 +--
 lib/gpgpu_shader.c.gen.iga64_codes.c | 94 ++++++++++++++++++------------------
 2 files changed, 50 insertions(+), 50 deletions(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 7162c8c77117..c6b43b086d53 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -756,9 +756,9 @@ void gpgpu_shader__write_aip(struct gpgpu_shader *shdr, uint32_t y_offset)
 {
 	emit_iga64_code(shdr, media_block_write_aip, R"(
 // Payload
-(W)	mov(1)		r5.0:ud		cr0.2:ud
-	SET_THREAD_SPACE_ADDR(r4, 0, ARG(0):ud, 4)
-(W)	STORE_SPACE_DW(r4, r5)
+(W)	mov(1)		r7.0:ud		cr0.2:ud
+	SET_THREAD_SPACE_ADDR(r6, 0, ARG(0):ud, 4)
+(W)	STORE_SPACE_DW(r6, r7)
 	)", y_offset);
 }
 
diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
index d21f23d7c762..3ce94b593d7b 100644
--- a/lib/gpgpu_shader.c.gen.iga64_codes.c
+++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
@@ -423,79 +423,79 @@ struct iga64_template const iga64_code_write_aip[] = {
 
 struct iga64_template const iga64_code_media_block_write_aip[] = {
 	{ .gfx_ver = 3500, .size = 52, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008020, 0x00000000,
-		0x80000961, 0x04050330, 0x00000104, 0x00000000,
-		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
-		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
-		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
-		0x80000069, 0x04558220, 0x02000014, 0x00000002,
-		0x80001940, 0x04558220, 0x02000454, 0x00000000,
-		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
-		0x80000061, 0x04754220, 0x00000000, 0x00000003,
-		0x80032033, 0x00000000, 0xf002040c, 0x8007050c,
+		0x80000961, 0x07050220, 0x00008020, 0x00000000,
+		0x80000961, 0x06050330, 0x00000104, 0x00000000,
+		0x80000040, 0x06258220, 0x06000124, 0xffffffff,
+		0x80000040, 0x06358220, 0x06000134, 0xffffffff,
+		0x80000040, 0x06458220, 0x06000124, 0xffffffff,
+		0x80000069, 0x06558220, 0x02000014, 0x00000002,
+		0x80001940, 0x06558220, 0x02000654, 0x00000000,
+		0x80000040, 0x06658220, 0x02000064, 0xc0ded000,
+		0x80000061, 0x06754220, 0x00000000, 0x00000003,
+		0x80032033, 0x00000000, 0xf002060c, 0x8007070c,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008020, 0x00000000,
-		0x80000969, 0x04058220, 0x02000014, 0x00000002,
-		0x80001940, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
-		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
-		0x80001940, 0x04050330, 0x02000104, 0x00000404,
-		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
+		0x80000961, 0x07050220, 0x00008020, 0x00000000,
+		0x80000969, 0x06058220, 0x02000014, 0x00000002,
+		0x80001940, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06158220, 0x02000064, 0xc0ded000,
+		0x8000195b, 0x06040220, 0x02020604, 0x01240614,
+		0x80001940, 0x06050330, 0x02000104, 0x00000604,
+		0x80032031, 0x00000000, 0xfb08060c, 0x00a0070c,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008040, 0x00000000,
-		0x80000969, 0x04058220, 0x02000024, 0x00000002,
-		0x80001940, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
-		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
-		0x80001940, 0x04050330, 0x02000104, 0x00000404,
-		0x80009031, 0x00000000, 0xfb08040c, 0x00a0050c,
+		0x80000961, 0x07050220, 0x00008040, 0x00000000,
+		0x80000969, 0x06058220, 0x02000024, 0x00000002,
+		0x80001940, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
+		0x8000195b, 0x06040220, 0x02020604, 0x01440624,
+		0x80001940, 0x06050330, 0x02000104, 0x00000604,
+		0x80009031, 0x00000000, 0xfb08060c, 0x00a0070c,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008020, 0x00000000,
-		0x80000969, 0x04058220, 0x02000014, 0x00000002,
-		0x80001940, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
-		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
-		0x80001940, 0x04050330, 0x02000104, 0x00000404,
-		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
+		0x80000961, 0x07050220, 0x00008020, 0x00000000,
+		0x80000969, 0x06058220, 0x02000014, 0x00000002,
+		0x80001940, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06158220, 0x02000064, 0xc0ded000,
+		0x8000195b, 0x06040220, 0x02020604, 0x01240614,
+		0x80001940, 0x06050330, 0x02000104, 0x00000604,
+		0x80032031, 0x00000000, 0xfb08060c, 0x00a0070c,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 1250, .size = 48, .code = (const uint32_t []) {
-		0x80000961, 0x05050220, 0x00008040, 0x00000000,
-		0x80030961, 0x04054220, 0x00000000, 0x00000000,
-		0x80000069, 0x04058220, 0x02000024, 0x00000002,
-		0x80001940, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
-		0x80000061, 0x04454220, 0x00000000, 0x00000003,
-		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
+		0x80000961, 0x07050220, 0x00008040, 0x00000000,
+		0x80030961, 0x06054220, 0x00000000, 0x00000000,
+		0x80000069, 0x06058220, 0x02000024, 0x00000002,
+		0x80001940, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
+		0x80000061, 0x06454220, 0x00000000, 0x00000003,
+		0x80000061, 0x06850220, 0x000000a4, 0x00000000,
 		0x80001901, 0x00010000, 0x00000000, 0x00000000,
-		0x80004031, 0x00000000, 0xc0000414, 0x02a00000,
+		0x80004031, 0x00000000, 0xc0000614, 0x02a00000,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000901, 0x00010000, 0x00000000, 0x00000000,
 	}},
 	{ .gfx_ver = 0, .size = 44, .code = (const uint32_t []) {
-		0x80000161, 0x05050220, 0x00008040, 0x00000000,
-		0x80030161, 0x04054220, 0x00000000, 0x00000000,
-		0x80000069, 0x04058220, 0x02000024, 0x00000002,
-		0x80000140, 0x04058220, 0x02000404, 0x00000000,
-		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
-		0x80000061, 0x04454220, 0x00000000, 0x00000003,
-		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
-		0x80009031, 0x00000000, 0xc0000414, 0x02a00000,
+		0x80000161, 0x07050220, 0x00008040, 0x00000000,
+		0x80030161, 0x06054220, 0x00000000, 0x00000000,
+		0x80000069, 0x06058220, 0x02000024, 0x00000002,
+		0x80000140, 0x06058220, 0x02000604, 0x00000000,
+		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
+		0x80000061, 0x06454220, 0x00000000, 0x00000003,
+		0x80000061, 0x06850220, 0x000000a4, 0x00000000,
+		0x80009031, 0x00000000, 0xc0000614, 0x02a00000,
 		0x80000001, 0x00010000, 0x20000000, 0x00000000,
 		0x80000001, 0x00010000, 0x30000000, 0x00000000,
 		0x80000101, 0x00010000, 0x00000000, 0x00000000,

-- 
2.55.0

