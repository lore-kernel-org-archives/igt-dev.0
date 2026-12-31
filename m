Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E63606A31F
	for <igt-dev@archiver.kernel.org>; Thu, 31 Dec 2026 05:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3qKJiNi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93B4510E0E2;
	Thu, 31 Dec 2026 05:53:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92C6E10F216
 for <igt-dev@lists.freedesktop.org>; Thu, 31 Dec 2026 05:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798696079; x=1830232079;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LcUaopnkZnhrhknI0HFXALOa0FO2KZ3V/hKJtfXssfo=;
 b=c3qKJiNiKo3C1grt0gmk1Ks3HPdtEzfsoJwj+Kgxtw5WuKpX6raTa1kd
 jWCtCjpp+Rk8cUAQp09Q6GU5/jZJRmyc6qVfEAXvNC9q3wdv+U4ALAbCi
 iljfMCnvhxO5BFO68J7xsbgbBIJdKTbnl3ZCfaBfeC9w6yd48xtoP3TrC
 8HlNnPGxcyf4JHj6TKUGyoP/o3n92VRlZOBt+qlO5Q9mhHyJjMXOHMOXC
 Q3A5yaUbQL/lSWarcXnueBbh/rwVTR/eb3D3k7nXFGuqN3swpsZqc8038
 6qPG/mMvUQrpc7KCxla0xk37SVDPhVo7RODtRlfiKr58ewcOQsu74Ig9s Q==;
X-CSE-ConnectionGUID: w5Vt4zuaRki3iYK5KbDGzw==
X-CSE-MsgGUID: 5IfBS4kGRuWCa4qmm0JJVw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522817"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522817"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 21:47:59 -0800
X-CSE-ConnectionGUID: qXQmRxNeQPy4iGCsHaTc7A==
X-CSE-MsgGUID: h+2oJaitQY6zvpG1K90B/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20584082"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 21:47:56 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 anshuman.gupta@intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v7 3/4] tests/intel/xe_ras: add CPER record header validation
Date: Thu, 31 Dec 2026 11:17:19 +0530
Message-Id: <20261231054720.170011-4-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231054720.170011-1-ravi.kishore.koppuravuri@intel.com>
References: <20261231054720.170011-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the cper-validate-record-header test to capture the
XE_CPER_EVENT_NAME trace event and validate the CPER signature,
revision, signature terminator, section count, severity, and record
length.

This queries the error counter over netlink to trigger the CPER dump.
Add the libnl detection in meson.build and define HAVE_LIBNL so the
test can skip when libnl is not available.

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
v7:
  - Skip the test instead of fail when libnl is missing (Soham)
  - Split get_cper_min_record_len() into a pure helper and assert_cper_record_length() (Soham)
  - Assert the CPER record length and free the record on failure (Soham)
  - Read header fields with sizeof(variable) instead of hardcoded sizes (Soham)
v6:
  - Cosmetic changes (Soham)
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
 tests/intel/xe_cper.h |  19 ++++
 tests/intel/xe_ras.c  | 210 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 236 insertions(+), 4 deletions(-)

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
index c7d3fc09d..6a8d575bc 100644
--- a/tests/intel/xe_cper.h
+++ b/tests/intel/xe_cper.h
@@ -23,4 +23,23 @@
 #define CPER_TRACE_BUF_INIT_SIZE	65536
 #define CPER_TRACE_BUF_MAX_SIZE		(16U * 1024 * 1024)
 
+#define CPER_RECORD_SIGNATURE		0x52455043U  /* "CPER" */
+#define CPER_RECORD_SIGNATURE_END	0xFFFFFFFFU
+#define CPER_RECORD_REVISION		0x0100U
+#define CPER_MIN_SECTION_COUNT		1U
+
+/* Byte offsets of CPER record header fields */
+#define CPER_RECORD_SIGNATURE_OFFSET		0U
+#define CPER_RECORD_REVISION_OFFSET		4U
+#define CPER_RECORD_SIGNATURE_END_OFFSET	6U
+#define CPER_RECORD_SECTION_COUNT_OFFSET	10U
+#define CPER_RECORD_SEVERITY_OFFSET		12U
+#define CPER_RECORD_LENGTH_OFFSET		20U
+
+/* CPER error_severity values (UEFI spec Table N-3) */
+#define CPER_SEVERITY_CORRECTED		2U
+
+#define CPER_RECORD_HEADER_SIZE		128U
+#define CPER_SECTION_DESCRIPTOR_SIZE	72U
+
 #endif /* XE_CPER_H */
diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index bce570026..086cd0a37 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -15,6 +15,9 @@
 #include "igt_sysfs.h"
 #include "lib/igt_device.h"
 #include "lib/igt_device_scan.h"
+#ifdef HAVE_LIBNL
+#include "lib/igt_drm_ras_nl.h"
+#endif
 
 #include "xe_cper.h"
 
@@ -565,6 +568,107 @@ static uint32_t byte_arr_get_le(const uint8_t *byte_arr, size_t byte_arr_len, si
 	return word_val;
 }
 
+/* Node ID for error counters */
+#define NODE_ID_CORRECTABLE_ERROR 0
+
+/* Error ID for error counters */
+#define ERROR_ID_CORE_COMPUTE 1
+
+#ifdef HAVE_LIBNL
+static int get_error_counter(uint32_t node_id, uint32_t error_id)
+{
+	struct igt_drm_ras_nl_context ctx;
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
+		igt_warn("%s failed from error command path (ret=%d)\n", __func__, ret);
+		igt_drm_ras_nl_cleanup(&ctx);
+		return ret;
+	}
+
+	/* No need to store error_value separately, just log it */
+	igt_info("%s: node_id=%u error_id=%u value=%u\n",
+		 __func__, ctx.node_id, ctx.error_id, ctx.error_value);
+
+	igt_drm_ras_nl_cleanup(&ctx);
+
+	return 0;
+}
+#else
+static int get_error_counter(uint32_t node_id, uint32_t error_id)
+{
+	return -ENOTSUP;
+}
+#endif
+
+/**
+ * get_cper_record - trigger a CPER dump by querying the error counter,
+ * capture the xe_error_cper trace event and decode its cper_raw field into
+ * the CPER record. The record size is stored in @record_size and is at least
+ * CPER_RECORD_HEADER_SIZE. Caller must free() the returned record.
+ */
+static uint8_t *get_cper_record(int drm_fd, size_t *record_size)
+{
+	char cper_on_query_path[PATH_MAX];
+	const char *cper_raw;
+	char *event_line;
+	uint8_t *record;
+	int ret;
+
+#ifndef HAVE_LIBNL
+	igt_skip("libnl is required to read the error counter\n");
+#endif
+
+	require_cper_support(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
+
+	start_cper_tracing(cper_on_query_path);
+	ret = get_error_counter(NODE_ID_CORRECTABLE_ERROR, ERROR_ID_CORE_COMPUTE);
+	if (ret < 0) {
+		stop_cper_tracing();
+		igt_assert_f(false, "Failed to read error counter (ret=%d)\n", ret);
+	}
+
+	event_line = wait_for_cper_event();
+	if (!event_line) {
+		stop_cper_tracing();
+		igt_assert_f(false,
+			     "No " XE_CPER_EVENT_NAME " trace event received within %d seconds\n",
+			     CPER_EVENT_TIMEOUT_SEC);
+	}
+
+	igt_debug("Captured trace event: %s\n", event_line);
+	stop_cper_tracing();
+
+	/* The format file lists the entry field "cper"; the trace line prints it as "cper_raw=" */
+	cper_raw = parse_cper_event_field(event_line, "cper_raw");
+	if (!cper_raw) {
+		free(event_line);
+		igt_assert_f(false, "cper_raw field not found in trace event\n");
+	}
+
+	ret = hexbuf_to_byte_arr(cper_raw, &record, record_size);
+	free(event_line);
+	igt_assert_f(ret != -ENOMEM, "Failed to allocate memory for cper_raw bytes\n");
+	igt_assert_f(ret == 0, "Malformed cper_raw hex dump\n");
+	if (*record_size < CPER_RECORD_HEADER_SIZE) {
+		free(record);
+		igt_assert_f(false, "CPER record too short: got %zu bytes, min %u\n",
+			     *record_size, CPER_RECORD_HEADER_SIZE);
+	}
+
+	return record;
+}
+
 /**
  * SUBTEST: cper-validate-tracefs-event
  * Description: Validate the xe_error_cper event format and toggles
@@ -637,8 +741,107 @@ static void test_cper_validate_tracefs_event(int drm_fd)
 	restore_cper_attrs(0);
 }
 
+/**
+ * get_cper_min_record_len - minimum CPER record length for @section_count sections
+ * @section_count: section_count from the record header
+ *
+ * The minimum record length is where the section bodies start: the header
+ * plus all section descriptors.
+ */
+static uint32_t get_cper_min_record_len(uint16_t section_count)
+{
+	return CPER_RECORD_HEADER_SIZE + section_count * CPER_SECTION_DESCRIPTOR_SIZE;
+}
+
+/**
+ * assert_cper_record_length - assert the section_count and record_length header
+ * fields are consistent with the captured record
+ * @section_count: section_count from the record header
+ * @record_length: record_length from the record header
+ * @record_size: size of the captured record in bytes
+ */
+static void assert_cper_record_length(uint16_t section_count, uint32_t record_length,
+				      size_t record_size)
+{
+	uint32_t min_len = get_cper_min_record_len(section_count);
+
+	igt_assert_f(section_count >= CPER_MIN_SECTION_COUNT,
+		     "CPER section_count too small: got %u, min %u\n",
+		     section_count, CPER_MIN_SECTION_COUNT);
+
+	igt_assert_f(record_length >= min_len,
+		     "CPER record_length too small: got %u, min %u\n", record_length, min_len);
+	/* The driver traces the whole record as cper_raw, so there are no trailing bytes */
+	igt_assert_f(record_length == record_size,
+		     "CPER record_length mismatch with record size: got %u, expected %zu\n",
+		     record_length, record_size);
+}
+
+/**
+ * SUBTEST: cper-validate-record-header
+ * Description: Validate the CPER record header fields
+ */
+
+/**
+ * test_cper_validate_record_header - get the CPER record with
+ * get_cper_record() and validate its record header fields:
+ *   bytes  0-3:   signature == "CPER" (0x52455043)
+ *   bytes  4-5:   revision  == 0x0100
+ *   bytes  6-9:   signature_end == 0xFFFFFFFF
+ *   bytes 10-11:  section_count >= 1
+ *   bytes 12-15:  error_severity == CPER_SEVERITY_CORRECTED
+ *   bytes 20-23:  record_length >= CPER_RECORD_HEADER_SIZE + section_count *
+ *                 CPER_SECTION_DESCRIPTOR_SIZE, and == record size
+ */
+static void test_cper_validate_record_header(int drm_fd)
+{
+	uint32_t signature, signature_end, record_length, severity;
+	uint16_t revision, section_count;
+	size_t record_size;
+	uint8_t *record;
+
+	record = get_cper_record(drm_fd, &record_size);
+
+	/* Decode all header fields */
+	signature = byte_arr_get_le(record, record_size, CPER_RECORD_SIGNATURE_OFFSET,
+				    sizeof(signature));
+	revision = byte_arr_get_le(record, record_size, CPER_RECORD_REVISION_OFFSET,
+				   sizeof(revision));
+	signature_end = byte_arr_get_le(record, record_size, CPER_RECORD_SIGNATURE_END_OFFSET,
+					sizeof(signature_end));
+	section_count = byte_arr_get_le(record, record_size, CPER_RECORD_SECTION_COUNT_OFFSET,
+					sizeof(section_count));
+	severity = byte_arr_get_le(record, record_size, CPER_RECORD_SEVERITY_OFFSET,
+				   sizeof(severity));
+	record_length = byte_arr_get_le(record, record_size, CPER_RECORD_LENGTH_OFFSET,
+					sizeof(record_length));
+	free(record);
+
+	igt_assert_f(signature == CPER_RECORD_SIGNATURE,
+		     "CPER signature mismatch: got 0x%08x, expected 0x%08x\n",
+		     signature, CPER_RECORD_SIGNATURE);
+
+	igt_assert_f(revision == CPER_RECORD_REVISION,
+		     "CPER revision mismatch: got 0x%04x, expected 0x%04x\n",
+		     revision, CPER_RECORD_REVISION);
+
+	igt_assert_f(signature_end == CPER_RECORD_SIGNATURE_END,
+		     "CPER signature_end mismatch: got 0x%08x, expected 0x%08x\n",
+		     signature_end, CPER_RECORD_SIGNATURE_END);
+
+	assert_cper_record_length(section_count, record_length, record_size);
+
+	igt_assert_f(severity == CPER_SEVERITY_CORRECTED,
+		     "CPER error_severity mismatch: got %u, expected %u\n",
+		     severity, CPER_SEVERITY_CORRECTED);
+
+	igt_info("CPER record header OK: signature=0x%08x revision=0x%04x section_count=%u severity=%u record_length=%u\n",
+		 signature, revision, section_count, severity, record_length);
+}
+
 enum xe_cper_test {
 	XE_CPER_VALIDATE_TRACEFS_EVENT,
+	XE_CPER_VALIDATE_RECORD_HEADER,
 };
 
 static void run_cper_test(enum xe_cper_test test, int fd)
@@ -647,6 +850,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
 	case XE_CPER_VALIDATE_TRACEFS_EVENT:
 		test_cper_validate_tracefs_event(fd);
 		break;
+	case XE_CPER_VALIDATE_RECORD_HEADER:
+		test_cper_validate_record_header(fd);
+		break;
 	default:
 		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
 	}
@@ -678,6 +884,10 @@ int igt_main()
 	igt_subtest("cper-validate-tracefs-event")
 		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, xe);
 
+	igt_describe("Validate the CPER record header fields");
+	igt_subtest("cper-validate-record-header")
+		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, xe);
+
 	igt_fixture()
 		drm_close_driver(xe);
 }
-- 
2.34.1

