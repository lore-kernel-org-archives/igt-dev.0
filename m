Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0653606A33A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nXQaOYZm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87158112B2B;
	Thu, 10 Dec 2026 14:21:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B46F8112B3A
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 14:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911952; x=1828447952;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=LCw0ngpxl09V+6X1LmzYD6bKW7Uky1AcRqztgF8fTUg=;
 b=nXQaOYZmt7teRzbWo7c33lj6FKqzKYE+1tpiMIEiln/I2X+Gta8Oqd8i
 UDo5eqyqQSeGOxJKJjGMOYNcdK+zu8m2dfDLIuvb3ofHV5SF7jMHNJWCW
 7GptHVMMvP6mbwZF8q4C5TEaYW4va6O6LGiUeh8iwWPnCcovrAsJf3kh2
 JFBzezxx/aEHbqpEKqgv18rO//Z6STeyCqstECl50LHLLHKULZsL/HVMN
 4PY4k4KaTAnQn9XSoru6QJboN3qqLkidxl8dcmWCsIhoIx1HsWT0dlf0a
 cBKSvScPS4zhGljQSFpiWZFwLnAaxzXaEUSsx2cFahcUNbnl8Eq5C6Qpa w==;
X-CSE-ConnectionGUID: mCUOXmjBS4+1rdwvjpLi1Q==
X-CSE-MsgGUID: yXwqaBiXSpKNBL6ASqvakA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5803193"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5803193"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:31 -0800
X-CSE-ConnectionGUID: rImleDgJQBOpwd+JykTeog==
X-CSE-MsgGUID: Xju/uk9ZRhyPXw3V36RaKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15484751"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:29 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Thu, 10 Dec 2026 15:10:25 +0100
Subject: [PATCH v2 7/8] tests/intel/xe_exec_sip: add out-of-band exception
 tests
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-xe_exec_sip_xe3p-v2-7-73bd14f204a2@intel.com>
References: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
In-Reply-To: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=7380;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=DWBsG9FpQjZdsp3/jznzNRb7JH2T5koiSt1mKTLVwfU=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrGrLPDOtSKkxRhYQDILDC3vHOliG2PqnhTr5tk
 nKkFidifz+JAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxqyzwAKCRAjYrKT3hD9
 18vCC/oCPqv9iLxm2R7K21ULjHnHimfPn6VGVDra3uy64U83rMZT4cyScdSXTK+Oe/MihMVcYbk
 DsxD1wCbH5YrPhfR1nEOD21p/Ia2GapeCle10l/bk6rrax+ZoKzfmXAYx3OpoEeZeEkHteYu1qk
 XWqPQfjCnHJgE23LkRYr7BOYgtd1c09dZjnossp47YRMJM+PMQTJlzJkumc19WIV2t5aL8WIqLi
 9nl/JG0RV3aoqtvlWlYvhTmihPNoaqWvWpvw0auUMlhiCamq3knK1genfy7mJ7t1bBZHNh9YhV1
 5T7fYXC10zG1B/cnFdXQudlGIdT4E7bE1Kp2t+A9Y9TCSBba4Mrrfiv1K74UPH/3uwu6ufAYmA9
 3hRWhMkCCq+xeoAXuE2o1kHJGMJ72BnQdKOb90ti53tPIMdkjuOj/JDT4A7lMcLp8tA+0PFLRJo
 JIE4dTZnr1aCsOs7QUdvK1alWNgX8LqsgdKMVy5jUSkxT6jioXOCdEx8JT4aeW2HHlps0=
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

Five functional tests exercising hardware support for out-of-band
access exception handling.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 tests/intel/xe_exec_sip.c                   | 75 ++++++++++++++++++++++++++++-
 tests/intel/xe_exec_sip.c.gen.iga64_codes.c | 15 +++++-
 2 files changed, 87 insertions(+), 3 deletions(-)

diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
index d657665ea1c8..46cd33cd337a 100644
--- a/tests/intel/xe_exec_sip.c
+++ b/tests/intel/xe_exec_sip.c
@@ -40,17 +40,25 @@ enum shader_type {
 	SHADER_INV_INSTR_THREAD_ENABLED,
 	SHADER_INV_INSTR_WALKER_ENABLED,
 	SHADER_WRITE,
+	SHADER_OOB_EXCEPTION_DISABLED,
+	SHADER_OOB_EXCEPTION_THREAD_ENABLED,
+	SHADER_OOB_EXCEPTION_MODE_ENABLED,
 };
 
 enum sip_type {
 	SIP_INV_INSTR,
 	SIP_NULL,
+	SIP_OOB,
 };
 
 /* Control Register cr0.1 bits for exception handling */
+#define OOB_ENABLE BIT(11)
 #define ILLEGAL_OPCODE_ENABLE BIT(12)
+#define OOB_STATUS BIT(27)
 #define ILLEGAL_OPCODE_STATUS BIT(28)
 
+#define STATE_COMPUTE_MODE_ENABLE_OOB BIT(7)
+
 static struct intel_buf *
 create_fill_buf(int fd, int width, int height, uint8_t color)
 {
@@ -70,14 +78,25 @@ create_fill_buf(int fd, int width, int height, uint8_t color)
 	return buf;
 }
 
+static void emit_trigger_oob_exception(struct gpgpu_shader *shdr)
+{
+	igt_require(shdr->gfx_ver >= 3500);
+	emit_iga64_code(shdr, oob_exception, R"(
+(W)	mov(1)		a0.0:uw		0xfffe:uw
+(W)	mov(1)		r[a0.0]:uw	0:uw
+	)");
+}
+
 static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
 {
 	static struct gpgpu_shader *shader;
-	uint32_t expected_cr0_bit;
+	uint32_t expected_cr0_bit, bad;
 
 	shader = gpgpu_shader_create(fd);
 	if (shader_type == SHADER_INV_INSTR_WALKER_ENABLED)
 		shader->illegal_opcode_exception_enable = true;
+	else if (shader_type == SHADER_OOB_EXCEPTION_MODE_ENABLED)
+		shader->exceptions |= STATE_COMPUTE_MODE_ENABLE_OOB;
 
 	gpgpu_shader__write_dword(shader, SHADER_CANARY, 0);
 
@@ -105,6 +124,17 @@ static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
 		gpgpu_shader__write_on_exception(shader, SHADER_CANARY2, 0, 0,
 						 ILLEGAL_OPCODE_STATUS, ILLEGAL_OPCODE_STATUS);
 		break;
+	case SHADER_OOB_EXCEPTION_THREAD_ENABLED:
+		gpgpu_shader__set_exception(shader, OOB_ENABLE);
+		__attribute__ ((fallthrough));
+	case SHADER_OOB_EXCEPTION_DISABLED:
+	case SHADER_OOB_EXCEPTION_MODE_ENABLED:
+		gpgpu_shader__write_dword(shader, SHADER_CANARY, 0);
+		bad = (shader_type == SHADER_OOB_EXCEPTION_DISABLED) ? OOB_ENABLE : 0;
+		gpgpu_shader__write_on_exception(shader, 1, 0, 0, OOB_ENABLE, bad);
+		emit_trigger_oob_exception(shader);
+		gpgpu_shader__write_on_exception(shader, 2, 0, 0, OOB_STATUS, OOB_STATUS);
+		break;
 	}
 
 	gpgpu_shader__eot(shader);
@@ -128,6 +158,10 @@ static struct gpgpu_shader *get_sip(int fd, enum sip_type sip_type, unsigned int
 		/* skip invalid instruction */
 		gpgpu_shader__increase_aip(sip, 16);
 		break;
+	case SIP_OOB:
+		gpgpu_shader__write_dword(sip, SIP_CANARY, y_offset);
+		gpgpu_shader__write_on_exception(sip, 1, 0, y_offset, OOB_STATUS, 0);
+		break;
 	default:
 		break;
 	}
@@ -214,7 +248,8 @@ static void check_buf(int fd, uint32_t handle, int width, int height, int thread
 	else
 		igt_assert_eq(invalidinstr_count, 0);
 
-	if (sip_type == SIP_INV_INSTR && shader_type != SHADER_INV_INSTR_DISABLED)
+	if ((sip_type == SIP_INV_INSTR && shader_type != SHADER_INV_INSTR_DISABLED) ||
+	    (sip_type == SIP_OOB && shader_type != SHADER_OOB_EXCEPTION_DISABLED))
 		igt_assert_f(thread_count == sip_count,
 			     "Thread and SIP count mismatch, %d != %d\n",
 			     thread_count, sip_count);
@@ -255,6 +290,24 @@ xe_sysfs_get_job_timeout_ms(int fd, struct drm_xe_engine_class_instance *eci)
  * SUBTEST: invalidinstr-walker-enabled
  * Description: Verify that we enter SIP after running into an invalid instruction
  *              when exception is enabled from COMPUTE_WALKER.
+ *
+ * SUBTEST: oob-exception-disabled-nosip
+ * Description: Check if an out-of-band access switches OOB status bit.
+ *
+ * SUBTEST: oob-exception-disabled-sip
+ * Description: Check if an out-of-band access does not trigger SIP if OOB exception not enabled.
+ *
+ * SUBTEST: oob-exception-thread-enabled-nosip
+ * Description: Check if an out-of-band access does not try to trigger SIP if the SIP is not present
+ *              but OOB exception is enabled.
+ *
+ * SUBTEST: oob-exception-thread-enabled-sip
+ * Description: Check if an out-of-band access triggers SIP if OOB exception is enabled
+ *              by EU thread.
+ *
+ * SUBTEST: oob-exception-mode-enabled-sip
+ * Description: Check if an out-of-band access triggers SIP if OOB exception is enabled
+ *              by STATE_COMPUTE_MODE command.
  */
 static void test_sip(enum shader_type shader_type, enum sip_type sip_type,
 		     struct drm_xe_engine_class_instance *eci, uint32_t flags)
@@ -337,6 +390,24 @@ int igt_main()
 	test_render_and_compute("invalidinstr-walker-enabled", fd, eci)
 		test_sip(SHADER_INV_INSTR_WALKER_ENABLED, SIP_INV_INSTR, eci, 0);
 
+	test_render_and_compute("oob-exception-disabled-nosip", fd, eci)
+		test_sip(SHADER_OOB_EXCEPTION_DISABLED, SIP_NULL, eci, 0);
+
+	test_render_and_compute("oob-exception-disabled-sip", fd, eci)
+		test_sip(SHADER_OOB_EXCEPTION_DISABLED, SIP_OOB, eci, 0);
+
+	test_render_and_compute("oob-exception-thread-enabled-nosip", fd, eci) {
+		igt_skip_on_f(igt_run_in_simulation(),
+			      "Simulation does not support EU thread hang\n");
+		test_sip(SHADER_OOB_EXCEPTION_THREAD_ENABLED, SIP_NULL, eci, 0);
+	}
+
+	test_render_and_compute("oob-exception-thread-enabled-sip", fd, eci)
+		test_sip(SHADER_OOB_EXCEPTION_THREAD_ENABLED, SIP_OOB, eci, 0);
+
+	test_render_and_compute("oob-exception-mode-enabled-sip", fd, eci)
+		test_sip(SHADER_OOB_EXCEPTION_MODE_ENABLED, SIP_OOB, eci, 0);
+
 	igt_fixture()
 		drm_close_driver(fd);
 }
diff --git a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
index 98ef25c3fbdd..5c3a7851304a 100644
--- a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
+++ b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
@@ -3,7 +3,7 @@
 
 #include "gpgpu_shader.h"
 
-#define MD5_SUM_IGA64_ASMS 446091a941789fe807f9a07ba45a7855
+#define MD5_SUM_IGA64_ASMS 455f26a95f552163a71eac70cf8cbd3f
 
 struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
 	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
@@ -15,3 +15,16 @@ struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
 		0x80000101, 0x00010000, 0x00000000, 0x00000000,
 	}}
 };
+
+struct iga64_template const iga64_code_oob_exception[] = {
+	{ .gfx_ver = 1250, .size = 12, .code = (const uint32_t []) {
+		0x80000061, 0x10014110, 0x00000000, 0xfffefffe,
+		0x80000961, 0x00014118, 0x00000000, 0x00000000,
+		0x80000901, 0x00010000, 0x00000000, 0x00000000,
+	}},
+	{ .gfx_ver = 0, .size = 12, .code = (const uint32_t []) {
+		0x80000061, 0x10014110, 0x00000000, 0xfffefffe,
+		0x80000161, 0x00014118, 0x00000000, 0x00000000,
+		0x80000101, 0x00010000, 0x00000000, 0x00000000,
+	}}
+};

-- 
2.55.0

