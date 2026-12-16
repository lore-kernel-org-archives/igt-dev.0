Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D0A2606A338
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i/pPBXfo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46FB310FB8B;
	Wed, 16 Dec 2026 10:39:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B1BC11272A
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797417329; x=1828953329;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=k/VYH0qk5FMkh+o7KDDg51nf7iEdLfUGYwDHLp3tWgk=;
 b=i/pPBXfo3eQ5xlsLwVKDyVa+u3QZL50rqNepzL6Xn5hoqX6PDnUk0eHI
 FJtCDbh4Euqo1dm35ZwSYb4xzBgObduMIKgvA7rsq5kAhc72UPGt3gB0M
 6yFL4SwBEr8LXSxytM/4cmOGsidy2DNjyZkJz6BzMzk6ygwLkTjJJbeX7
 mAo1tH3qVI8yb8TBITwyjm+2YJLTi6d1nE2tUMNAzLUAmcxp/x6YXc9Mn
 hOXVeAf1maLeTQmft7oMOKS8mqJUsdst6np70qVAWgt9fxSOSFvJbajnz
 N6wKWoUIyCxSqS5v9gPl7dP6+bYaMSi+m8P8vkPTHRH1/4qwGyXS9X8OE Q==;
X-CSE-ConnectionGUID: lvuGaN1dRgWw5oUjwKkXEQ==
X-CSE-MsgGUID: kWoca72WQAOayWAoZdRiEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6415571"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6415571"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:28 -0800
X-CSE-ConnectionGUID: zUTpPHViQJaFYQKEptBNqA==
X-CSE-MsgGUID: XZr1N6cKSnm9xXlO3xSAig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17101552"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:26 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 anshuman.gupta@intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v4 3/4] tests/intel/xe_err_injection: add CPER record header
 validation
Date: Wed, 16 Dec 2026 16:04:59 +0530
Message-Id: <20261216103500.2583912-4-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
References: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 tests/intel/xe_cper.h          |  36 +++++++++
 tests/intel/xe_err_injection.c | 135 ++++++++++++++++++++++++++++++++-
 2 files changed, 170 insertions(+), 1 deletion(-)

diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
index 3ab780611..bb46f104d 100644
--- a/tests/intel/xe_cper.h
+++ b/tests/intel/xe_cper.h
@@ -25,4 +25,40 @@
 /* Max size of a parsed trace event field value, including '\0' */
 #define CPER_FIELD_VAL_SIZE		512
 
+/* Standard UEFI CPER record header signature: "CPER" in little-endian */
+#define CPER_RECORD_SIG			0x52455043U  /* "CPER" */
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
+ * CPER_SEV_RECOVERABLE == 0
+ * CPER_SEV_FATAL == 1
+ * CPER_SEV_CORRECTED == 2
+ * CPER_SEV_INFORMATIONAL == 3
+ */
+#define CPER_SEV_CORRECTED		2U
+
+/* Intel Accelerator section type GUID string representation */
+#define INTEL_CPER_SECTION_ACCEL_GENERIC_STR \
+	"ea9d8f84-4258-5227-8028-b9b13e6d58b0"
+
+/**
+ * CPER Sizes from the spec
+ * CPER_RECORD_HEADER_SIZE		128U
+ * CPER_SECTION_DESC_SIZE		72U
+ * CPER_INTEL_PUB_HDR_SIZE		328U
+ * CPER_UUID_SIZE		16U
+ */
+#define CPER_RECORD_HEADER_SIZE		128U
+#define CPER_SECTION_DESC_SIZE		72U
+
 #endif /* XE_CPER_H */
diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index c00b06a21..d325d5c50 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -886,6 +886,54 @@ static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t o
 	return word_val;
 }
 
+/**
+ * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
+ * capture the xe_error_cper trace event and decode its cper_raw field. The
+ * byte count is stored in @len. Caller must free() the returned array.
+ */
+static uint8_t *get_cper_raw_bytes(int drm_fd, size_t *len)
+{
+	const char *cper_raw;
+	uint8_t *byte_arr;
+	char *event_line;
+	int counter;
+
+	igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0,
+		      "xe_error_cper trace event not present at %s\n"
+		      "(kernel xe driver may not have CONFIG_TRACING enabled)\n",
+		      XE_CPER_EVENT_DIR);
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
+	cper_raw = parse_cper_event_field(event_line, "cper_raw");
+	if (!cper_raw) {
+		free(event_line);
+		igt_assert_f(false, "cper_raw field not found in trace event\n");
+	}
+
+	byte_arr = hexbuf_to_byte_arr(cper_raw, len);
+	free(event_line);
+	igt_assert_f(byte_arr, "Malformed cper_raw hex dump in trace event\n");
+
+	return byte_arr;
+}
+
 /**
  * SUBTEST: cper_validate_tracefs_event
  * Description: Verify that the xe_error_cper tracefs event exists, that its
@@ -953,6 +1001,83 @@ static void test_cper_validate_tracefs_event(int drm_fd)
 	assert_attr_value(cper_on_query_path, '0');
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
+	uint32_t sig, sig_end, rec_len, sev;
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
+	igt_assert_f(rec_len >= CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE,
+		     "CPER record_length too small: got %u, min %u\n",
+		     rec_len, CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE);
+	igt_assert_f(rec_len <= len,
+		     "CPER record_length too large (truncated record): got %u, max %zu\n",
+		     rec_len, len);
+
+	igt_info("CPER record header OK: sig=0x%08x rev=0x%04x sec_cnt=%u sev=%u rec_len=%u\n",
+		 sig, rev, sec_cnt, sev, rec_len);
+}
+
 enum xe_err_injection_type {
 	XE_CORE_COMPUTE_UNCORR_ERR_INJ,
 	XE_CORE_COMPUTE_UNCORR_ERR_INJ_POST_RECOVERY_WL,
@@ -986,6 +1111,7 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
 
 enum xe_cper_test {
 	XE_CPER_VALIDATE_TRACEFS_EVENT,
+	XE_CPER_VALIDATE_RECORD_HEADER,
 };
 
 static void run_cper_test(enum xe_cper_test test, int fd)
@@ -994,8 +1120,11 @@ static void run_cper_test(enum xe_cper_test test, int fd)
 	case XE_CPER_VALIDATE_TRACEFS_EVENT:
 		test_cper_validate_tracefs_event(fd);
 		break;
+	case XE_CPER_VALIDATE_RECORD_HEADER:
+		test_cper_validate_record_header(fd);
+		break;
 	default:
-		igt_info("Invalid CPER test specified\n");
+		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
 	}
 }
 
@@ -1049,6 +1178,10 @@ int igt_main()
 	igt_subtest("cper_validate_tracefs_event")
 		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, fd);
 
+	igt_describe("Validate the CPER record header fields in the xe_error_cper tracefs event.");
+	igt_subtest("cper_validate_record_header")
+		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, fd);
+
 	igt_fixture() {
 		xe_mmio_access_fini(&mmio);
 		drm_close_driver(fd);
-- 
2.34.1

