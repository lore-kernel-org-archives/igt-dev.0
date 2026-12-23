Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA71A606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 09:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aywjG8M1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7028410E17B;
	Wed, 23 Dec 2026 09:34:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBD3310E177
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 09:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798018114; x=1829554114;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DY4WpvXDmiJYm6d6eC5Imv0s0AZPzu2cszF/WFSvawo=;
 b=aywjG8M1Jc0mPFxtHcRPHVxtsFkAH5rcNKa9hCBDMSLswp7fIqFS4kx9
 GfEq4NmBGX7kPZbR/xxkkjwg0CwBW0w1ZUK/5ziekXMylzng5mLTbuQEE
 KazQx0DU3kNgY6QyZ8kv4arawlBngCVVfc2ChpdP3EXkhJzADWGxmu1h4
 qtObupROgO9TvZP/GPLmHrJx7UjNDH2N95DkW0ypDTqP+duJH4xDlAs3+
 /nP13zYjSAdVCbl88FphTnfXvznpi4Dm8u1LH4u/ICc3MIuj1qP7IsqHQ
 I+3io+xuRSNKod9/DF/S9wM7R3QLKxp5pf4g6oZ4MyosjFpbMNLdiN0jk A==;
X-CSE-ConnectionGUID: +spCVq7UTDWvEsRYqYZ9hg==
X-CSE-MsgGUID: VC0qAkcvSSeooDVVALRvTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7060724"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7060724"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:28:34 -0800
X-CSE-ConnectionGUID: qiIElYaBQxmIAlKinMGvZw==
X-CSE-MsgGUID: tcR+GmDhTt2UiRUgrzHZIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16097803"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:28:32 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, anshuman.gupta@intel.com,
 mallesh.koujalagi@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v5 3/4] tests/intel/xe_ras: add CPER record header validation
Date: Wed, 23 Dec 2026 14:58:06 +0530
Message-Id: <20261223092807.2672026-4-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
References: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the cper-record-header test to capture the xe_error_cper trace
event and validate the CPER signature, revision, signature terminator,
section count, severity, and record length.

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
v5:
  - Moved the CPER record header test from xe_err_injection.c to xe_ras.c
  - Made libnl optional for xe_ras: libnl detection in meson.build now 
    comes before use and sets HAVE_LIBNL in config.h
  - Added get_counter() to xe_ras.c; added guard to check libnl availability in get_cper_raw_bytes()
  - Cosmetic changes (Soham)
v4:
  - Move the common CPER record capture functionality out of the subtests into
    a get_cper_raw_bytes() helper (Soham)
  - Release acquired resources on error paths before asserting on failure (Soham)
  - Replace numeric constants with macros
  - Align all assert messages to a common pattern
  - Cosmetic changes (Soham)

v3:
  - Added support to read the error counter before waiting for the CPER trace event
  - Cosmetic changes
---
 meson.build           |  11 ++-
 tests/intel/xe_cper.h |  40 +++++++--
 tests/intel/xe_ras.c  | 187 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 226 insertions(+), 12 deletions(-)

diff --git a/meson.build b/meson.build
index 820a732ae..74649222e 100644
--- a/meson.build
+++ b/meson.build
@@ -258,6 +258,13 @@ endif
 have = cc.has_function('memfd_create', prefix : '''#include <sys/mman.h>''', args : '-D_GNU_SOURCE')
 config.set10('HAVE_MEMFD_CREATE', have)
 
+libnl = dependency('libnl-3.0', required : false)
+libnl_genl = dependency('libnl-genl-3.0', required : false)
+have_libnl = libnl.found() and libnl_genl.found()
+if have_libnl
+	config.set('HAVE_LIBNL', 1)
+endif
+
 add_project_arguments('-D_GNU_SOURCE', language : 'c')
 add_project_arguments('-include', 'config.h', language : 'c')
 
@@ -408,10 +415,6 @@ endif
 build_testplan = get_option('testplan')
 build_sphinx = get_option('sphinx')
 
-libnl = dependency('libnl-3.0', required : false)
-libnl_genl = dependency('libnl-genl-3.0', required : false)
-have_libnl = libnl.found() and libnl_genl.found()
-
 subdir('scripts')
 
 subdir('lib')
diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
index c3f330915..3591f5624 100644
--- a/tests/intel/xe_cper.h
+++ b/tests/intel/xe_cper.h
@@ -9,18 +9,42 @@
 /* CPER: Common Platform Error Record, the UEFI-defined format for reporting hardware errors */
 
 /* tracefs paths */
-#define TRACEFS_ROOT		"/sys/kernel/tracing"
-#define XE_CPER_EVENT_DIR	TRACEFS_ROOT "/events/xe/xe_error_cper"
-#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR "/enable"
-#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR "/format"
-#define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
-#define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
+#define TRACEFS_ROOT			"/sys/kernel/tracing"
+#define XE_CPER_EVENT_DIR		TRACEFS_ROOT "/events/xe/xe_error_cper"
+#define XE_CPER_ENABLE			XE_CPER_EVENT_DIR "/enable"
+#define XE_CPER_FORMAT			XE_CPER_EVENT_DIR "/format"
+#define TRACEFS_TRACE_PIPE		TRACEFS_ROOT "/trace_pipe"
+#define TRACEFS_TRACE			TRACEFS_ROOT "/trace"
 
 /* Timeout waiting for a trace event to appear (seconds) */
 #define CPER_EVENT_TIMEOUT_SEC		10
 
 /* Initial trace buffer allocation; doubled on demand up to CPER_TRACE_BUF_MAX_SIZE */
-#define CPER_TRACE_BUF_INIT_SIZE		65536
-#define CPER_TRACE_BUF_MAX_SIZE		(16U * 1024 * 1024)
+#define CPER_TRACE_BUF_INIT_SIZE	65536
+#define CPER_TRACE_BUF_MAX_SIZE	(16U * 1024 * 1024)
+
+#define CPER_RECORD_SIG		0x52455043U  /* "CPER" */
+#define CPER_RECORD_SIG_END		0xFFFFFFFFU
+#define CPER_RECORD_REVISION		0x0100U
+
+/* Byte offsets of CPER record header fields */
+#define CPER_RECORD_SIG_OFFSET		0U
+#define CPER_RECORD_REVISION_OFFSET	4U
+#define CPER_RECORD_SIG_END_OFFSET	6U
+#define CPER_RECORD_SEC_COUNT_OFFSET	10U
+#define CPER_RECORD_SEVERITY_OFFSET	12U
+#define CPER_RECORD_LENGTH_OFFSET	20U
+
+/**
+ * CPER error_severity values (UEFI spec Table N-3)
+ * CPER_SEV_RECOVERABLE		0
+ * CPER_SEV_FATAL			1
+ * CPER_SEV_CORRECTED			2
+ * CPER_SEV_INFORMATIONAL		3
+ */
+#define CPER_SEV_CORRECTED		2U
+
+#define CPER_RECORD_HEADER_SIZE	128U
+#define CPER_SECTION_DESC_SIZE		72U
 
 #endif /* XE_CPER_H */
diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index 5925ea698..c242664dc 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -16,6 +16,9 @@
 #include "igt.h"
 #include "igt_sysfs.h"
 #include "lib/igt_device.h"
+#ifdef HAVE_LIBNL
+#include "lib/igt_drm_ras_nl.h"
+#endif
 
 #include "xe_cper.h"
 
@@ -594,6 +597,105 @@ static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t o
 	return byte_arr_get_le(byte_arr, len, offset, 4);
 }
 
+/* Node types for error counters */
+#define NODE_ID_CORRECTABLE_ERROR 0
+
+/* Error types for error counter */
+#define ERROR_ID_CORE_COMPUTE 1
+
+#ifdef HAVE_LIBNL
+static int get_counter(uint32_t node_id, uint32_t error_id)
+{
+	struct igt_drm_ras_nl_context ctx;
+	uint32_t error_value = UINT32_MAX;
+	int ret;
+
+	ret = igt_drm_ras_nl_init(&ctx);
+	if (ret < 0) {
+		igt_warn("Failed to initialize socket for get_error command (ret=%d)\n", ret);
+		return ret;
+	}
+
+	ctx.node_id = node_id;
+	ctx.error_id = error_id;
+
+	ret = igt_drm_ras_nl_get_error_counter(&ctx);
+	if (ret < 0) {
+		igt_warn("get_error_counter failed from error command path (ret=%d)\n", ret);
+		igt_drm_ras_nl_cleanup(&ctx);
+		return ret;
+	} else {
+		error_value = ctx.error_value;
+		igt_info("get_error_counter: node_id=%u error_id=%u value=%u\n",
+			 ctx.node_id, ctx.error_id, ctx.error_value);
+	}
+
+	igt_drm_ras_nl_cleanup(&ctx);
+
+	return error_value;
+}
+#else
+static int get_counter(uint32_t node_id, uint32_t error_id)
+{
+	igt_assert_f(false, "libnl is required to read the error counter\n");
+	return -1;
+}
+#endif
+
+/**
+ * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
+ * capture the xe_error_cper trace event and decode its cper_raw field. The
+ * byte count is stored in @len. Caller must free() the returned array.
+ */
+static uint8_t *get_cper_raw_bytes(int drm_fd, size_t *len)
+{
+	char cper_on_query_path[PATH_MAX];
+	const char *cper_raw;
+	uint8_t *byte_arr;
+	char *event_line;
+	int counter;
+
+#ifndef HAVE_LIBNL
+	igt_assert_f(false, "libnl is required to read the error counter\n");
+#endif
+
+	require_cper_tracefs();
+
+	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
+	igt_require_f(access(cper_on_query_path, F_OK) == 0,
+		      "cper_on_query sysfs attribute not present at %s\n", cper_on_query_path);
+
+	start_cper_tracing(drm_fd);
+	counter = get_counter(NODE_ID_CORRECTABLE_ERROR, ERROR_ID_CORE_COMPUTE);
+	if (counter < 0) {
+		stop_cper_tracing(drm_fd);
+		igt_assert_f(false, "Failed to read error counter (ret=%d)\n", counter);
+	}
+
+	event_line = wait_for_cper_event();
+	if (!event_line) {
+		stop_cper_tracing(drm_fd);
+		igt_assert_f(false,
+			     "No xe_error_cper trace event received within %d seconds\n",
+			     CPER_EVENT_TIMEOUT_SEC);
+	}
+
+	igt_debug("Captured trace event: %s\n", event_line);
+	stop_cper_tracing(drm_fd);
+
+	cper_raw = parse_cper_event_field(event_line, "cper_raw", NULL);
+	if (!cper_raw) {
+		free(event_line);
+		igt_assert_f(false, "cper_raw field not found in trace event\n");
+	}
+
+	byte_arr = hexbuf_to_byte_arr(cper_raw, len);
+	free(event_line);
+	igt_assert_f(byte_arr, "Malformed cper_raw hex dump or allocation failure\n");
+
+	return byte_arr;
+}
+
 /**
  * SUBTEST: cper_validate_tracefs_event
  * Description: Validate the xe_error_cper tracefs event format and its
@@ -670,8 +772,86 @@ static void test_cper_validate_tracefs_event(int drm_fd)
 	restore_cper_attrs(0);
 }
 
+/**
+ * SUBTEST: cper_validate_record_header
+ * Description: Validate the CPER record header fields in the xe_error_cper
+ *		tracefs event.
+ */
+
+/**
+ * test_cper_validate_record_header - get the raw CPER record with
+ * get_cper_raw_bytes() and validate its record header fields:
+ *   bytes  0-3:   signature == "CPER" (0x52455043)
+ *   bytes  4-5:   revision  == 0x0100
+ *   bytes  6-9:   signature_end == 0xFFFFFFFF
+ *   bytes 10-11:  section_count >= 1
+ *   bytes 12-15:  error_severity == CPER_SEV_CORRECTED
+ *   bytes 20-23:  record_length >= CPER_RECORD_HEADER_SIZE + section_count *
+ *                 CPER_SECTION_DESC_SIZE, and <= raw dump length
+ */
+static void test_cper_validate_record_header(int drm_fd)
+{
+	uint32_t sig, sig_end, rec_len, min_len, sev;
+	uint16_t rev, sec_cnt;
+	uint8_t *byte_arr;
+	size_t len;
+
+	byte_arr = get_cper_raw_bytes(drm_fd, &len);
+
+	if (len < CPER_RECORD_HEADER_SIZE) {
+		free(byte_arr);
+		igt_assert_f(false, "CPER raw dump too short: got %zu bytes, min %u\n",
+			     len, CPER_RECORD_HEADER_SIZE);
+	}
+
+	/* Decode all header fields */
+	sig = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SIG_OFFSET);
+	rev = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_REVISION_OFFSET);
+	sig_end = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SIG_END_OFFSET);
+	sec_cnt = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_SEC_COUNT_OFFSET);
+	sev = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SEVERITY_OFFSET);
+	rec_len = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_LENGTH_OFFSET);
+	free(byte_arr);
+
+	/* signature: bytes 0-3 LE == "CPER" */
+	igt_assert_f(sig == CPER_RECORD_SIG,
+		     "CPER signature mismatch: got 0x%08x, expected 0x%08x\n",
+		     sig, CPER_RECORD_SIG);
+
+	/* revision: bytes 4-5 */
+	igt_assert_f(rev == CPER_RECORD_REVISION,
+		     "CPER revision mismatch: got 0x%04x, expected 0x%04x\n",
+		     rev, CPER_RECORD_REVISION);
+
+	/* signature_end: bytes 6-9 */
+	igt_assert_f(sig_end == CPER_RECORD_SIG_END,
+		     "CPER signature_end mismatch: got 0x%08x, expected 0x%08x\n",
+		     sig_end, CPER_RECORD_SIG_END);
+
+	/* section_count: bytes 10-11 */
+	igt_assert_f(sec_cnt >= 1,
+		     "CPER section_count too small: got %u, min 1\n", sec_cnt);
+
+	/* error_severity: bytes 12-15 */
+	igt_assert_f(sev == CPER_SEV_CORRECTED,
+		     "CPER error_severity mismatch: got %u, expected %u\n",
+		     sev, CPER_SEV_CORRECTED);
+
+	/* record_length: bytes 20-23 */
+	min_len = CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE;
+	igt_assert_f(rec_len >= min_len,
+		     "CPER record_length too small: got %u, min %u\n", rec_len, min_len);
+	igt_assert_f(rec_len <= len,
+		     "CPER record_length too large (truncated record): got %u, max %zu\n",
+		     rec_len, len);
+
+	igt_info("CPER record header OK: sig=0x%08x rev=0x%04x sec_cnt=%u sev=%u rec_len=%u\n",
+		 sig, rev, sec_cnt, sev, rec_len);
+}
+
 enum xe_cper_test {
 	XE_CPER_VALIDATE_TRACEFS_EVENT,
+	XE_CPER_VALIDATE_RECORD_HEADER,
 };
 
 static void run_cper_test(enum xe_cper_test test, int fd)
@@ -680,6 +860,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
 	case XE_CPER_VALIDATE_TRACEFS_EVENT:
 		test_cper_validate_tracefs_event(fd);
 		break;
+	case XE_CPER_VALIDATE_RECORD_HEADER:
+		test_cper_validate_record_header(fd);
+		break;
 	default:
 		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
 	}
@@ -711,6 +894,10 @@ int igt_main()
 	igt_subtest("cper_validate_tracefs_event")
 		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, xe);
 
+	igt_describe("Validate the CPER record header fields in the xe_error_cper tracefs event.");
+	igt_subtest("cper_validate_record_header")
+		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, xe);
+
 	igt_fixture()
 		drm_close_driver(xe);
 }
-- 
2.34.1

