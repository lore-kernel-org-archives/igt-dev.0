Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16271606A32C
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hF4IvGcm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C040B11272E;
	Wed, 16 Dec 2026 10:40:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F12B8112729
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797417331; x=1828953331;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=VBxCuSAa2d2CI7M4X/cZV8RTw0tlIzMDWOOnVk8zvM8=;
 b=hF4IvGcmygOAbQgNdvtqJPr8ullFOCyRJxKJ1q3pagNArqPYHpvge5we
 LZplvr9p4L1GxgLrnqaXlnI9GqVUze1FX3tPPNYrCDmHxz+xbQ/9AEf/H
 a8pqmIgJofWuaLSEacfSBNfbSXAXcs6cZBEatzm5+KzPwFlfKiwAsgI1n
 01jXB8Bg8KGOrUvToo2zWtD1Ihnslshig0Nrbygx2szmLabOvGcE4Wo0R
 2wZWtYsHrkMS2ieoWqvw09q3Uz7FjGcyKIdF2xLtfdQhAz55mYxgnIz9l
 z1nnTSJwbBC+VeOPkSr3ONClnbHUzlLLluMWDcoNFaebhNYcwFYgBRFTN Q==;
X-CSE-ConnectionGUID: 8pbISwihQbe+3KdFEF+Anw==
X-CSE-MsgGUID: oc+ZR9V8Se6WSjNftxWaxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6415572"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6415572"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:31 -0800
X-CSE-ConnectionGUID: SjpfK6ycQ2yxiRmMW70C0w==
X-CSE-MsgGUID: 3/EPDGP1Q2aYsNdpIEpu7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17101566"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:29 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 anshuman.gupta@intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v4 4/4] tests/intel/xe_err_injection: add CPER section
 descriptor validation
Date: Wed, 16 Dec 2026 16:05:00 +0530
Message-Id: <20261216103500.2583912-5-ravi.kishore.koppuravuri@intel.com>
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

Add cper-section-descriptor test to validate the CPER section
offset, length, revision, section type GUID, and section severity
fields.

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
v4:
  - Move the common CPER record capture functionality out of the subtests into
    a get_cper_raw_bytes() helper (Soham)
  - Compare the section_type GUID as a string against 
    INTEL_CPER_SECTION_ACCEL_GENERIC_STR instead of hard-coded byte array (Soham)
  - Release acquired resources on error paths before asserting on failure (Soham)
  - Replace numeric constants with macros
  - Align all assert messages to a common pattern
  - Cosmetic changes (Soham)
v3:
  - Cosmetic changes
---
 tests/intel/xe_cper.h          |  10 +++
 tests/intel/xe_err_injection.c | 121 +++++++++++++++++++++++++++++++++
 2 files changed, 131 insertions(+)

diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
index bb46f104d..d57466abd 100644
--- a/tests/intel/xe_cper.h
+++ b/tests/intel/xe_cper.h
@@ -29,6 +29,7 @@
 #define CPER_RECORD_SIG			0x52455043U  /* "CPER" */
 #define CPER_RECORD_SIG_END		0xFFFFFFFFU
 #define CPER_RECORD_REVISION		0x0100U
+#define CPER_SECTION_REVISION		0x0100U
 
 /* Byte offsets of CPER record header fields */
 #define CPER_RECORD_SIG_OFFSET		0U
@@ -38,6 +39,13 @@
 #define CPER_RECORD_SEVERITY_OFFSET	12U
 #define CPER_RECORD_LENGTH_OFFSET	20U
 
+/* Byte offsets of the first section descriptor fields, which follows the record header */
+#define CPER_SECDESC_SEC_OFFSET	128U
+#define CPER_SECDESC_SEC_LENGTH_OFFSET	132U
+#define CPER_SECDESC_REVISION_OFFSET	136U
+#define CPER_SECDESC_TYPE_OFFSET	144U
+#define CPER_SECDESC_SEVERITY_OFFSET	176U
+
 /**
  * CPER error_severity values (UEFI spec Table N-3)
  * CPER_SEV_RECOVERABLE == 0
@@ -60,5 +68,7 @@
  */
 #define CPER_RECORD_HEADER_SIZE		128U
 #define CPER_SECTION_DESC_SIZE		72U
+#define CPER_UUID_SIZE			16U
+#define CPER_GUID_STR_SIZE		37U
 
 #endif /* XE_CPER_H */
diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index d325d5c50..4e986066a 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -886,6 +886,18 @@ static uint32_t byte_arr_get_u32le(const uint8_t *byte_arr, size_t len, size_t o
 	return word_val;
 }
 
+static void cper_guid_to_str(const uint8_t guid[CPER_UUID_SIZE],
+			     char guid_str[CPER_GUID_STR_SIZE])
+{
+	snprintf(guid_str, CPER_GUID_STR_SIZE,
+		 "%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-"
+		 "%02x%02x%02x%02x%02x%02x",
+		 guid[3], guid[2], guid[1], guid[0],
+		 guid[5], guid[4], guid[7], guid[6],
+		 guid[8], guid[9], guid[10], guid[11], guid[12], guid[13],
+		 guid[14], guid[15]);
+}
+
 /**
  * get_cper_raw_bytes - trigger a CPER dump by querying the error counter,
  * capture the xe_error_cper trace event and decode its cper_raw field. The
@@ -1078,6 +1090,107 @@ static void test_cper_validate_record_header(int drm_fd)
 		 sig, rev, sec_cnt, sev, rec_len);
 }
 
+/**
+ * SUBTEST: cper_validate_section_desc
+ * Description: Validate the CPER section descriptor fields in the
+ *		xe_error_cper tracefs event.
+ */
+
+/**
+ * test_cper_validate_section_desc - get the raw CPER record with
+ * get_cper_raw_bytes() and validate its first section descriptor, which
+ * immediately follows the record header:
+ *   bytes 128-131: section_offset >= CPER_RECORD_HEADER_SIZE + section_count *
+ *                  CPER_SECTION_DESC_SIZE and < record_length
+ *   bytes 132-135: section_length > 0, section_offset + section_length <=
+ *                  record_length
+ *   bytes 136-137: revision == 0x0100
+ *   bytes 144-159: section_type GUID == INTEL_CPER_SECTION_ACCEL_GENERIC_STR
+ *   bytes 176-179: section_severity == CPER_SEV_CORRECTED and equal to the
+ *                  record error_severity
+ */
+static void test_cper_validate_section_desc(int drm_fd)
+{
+	uint32_t sec_off, sec_len, sec_sev, rec_len, rec_sev, min_len;
+	char actual_guid_string[CPER_GUID_STR_SIZE];
+	uint8_t actual_guid[CPER_UUID_SIZE];
+	uint16_t sec_rev, sec_cnt;
+	uint8_t *byte_arr;
+	size_t len;
+
+	byte_arr = get_cper_raw_bytes(drm_fd, &len);
+
+	if (len < CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE) {
+		free(byte_arr);
+		igt_assert_f(false, "cper_raw too short: got %zu bytes, min %u\n",
+			     len, CPER_RECORD_HEADER_SIZE + CPER_SECTION_DESC_SIZE);
+	}
+
+	/* Decode all fields */
+	rec_len = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_LENGTH_OFFSET);
+	rec_sev = byte_arr_get_u32le(byte_arr, len, CPER_RECORD_SEVERITY_OFFSET);
+	sec_cnt = byte_arr_get_u16le(byte_arr, len, CPER_RECORD_SEC_COUNT_OFFSET);
+	sec_off = byte_arr_get_u32le(byte_arr, len, CPER_SECDESC_SEC_OFFSET);
+	sec_len = byte_arr_get_u32le(byte_arr, len, CPER_SECDESC_SEC_LENGTH_OFFSET);
+	sec_rev = byte_arr_get_u16le(byte_arr, len, CPER_SECDESC_REVISION_OFFSET);
+	memcpy(actual_guid, &byte_arr[CPER_SECDESC_TYPE_OFFSET], CPER_UUID_SIZE);
+	sec_sev = byte_arr_get_u32le(byte_arr, len, CPER_SECDESC_SEVERITY_OFFSET);
+	free(byte_arr);
+
+	cper_guid_to_str(actual_guid, actual_guid_string);
+
+	/* section_count: bytes 10-11 */
+	igt_assert_f(sec_cnt >= 1,
+		     "CPER section_count too small: got %u, min 1\n", sec_cnt);
+
+	/* Section bodies start after all section descriptors */
+	min_len = CPER_RECORD_HEADER_SIZE + sec_cnt * CPER_SECTION_DESC_SIZE;
+
+	/* record_length for bounds check */
+	igt_assert_f(rec_len >= min_len,
+		     "CPER record_length too small: got %u, min %u\n",
+		     rec_len, min_len);
+	igt_assert_f(rec_len <= len,
+		     "CPER record_length too large (truncated record): got %u, max %zu\n",
+		     rec_len, len);
+
+	/* section_offset: bytes 128-131 */
+	igt_assert_f(sec_off >= min_len,
+		     "CPER section_offset too small: got %u, min %u\n",
+		     sec_off, min_len);
+	igt_assert_f(sec_off < rec_len,
+		     "CPER section_offset too large: got %u, max %u\n",
+		     sec_off, rec_len - 1);
+
+	/* section_length: bytes 132-135 */
+	igt_assert_f(sec_len > 0,
+		     "CPER section_length too small: got %u, min 1\n", sec_len);
+	igt_assert_f(sec_len <= rec_len - sec_off,
+		     "CPER section_length too large: got %u, max %u\n",
+		     sec_len, rec_len - sec_off);
+
+	/* revision: bytes 136-137 */
+	igt_assert_f(sec_rev == CPER_SECTION_REVISION,
+		     "CPER section revision mismatch: got 0x%04x, expected 0x%04x\n",
+		     sec_rev, CPER_SECTION_REVISION);
+
+	/* section_type GUID: bytes 144-159 */
+	igt_assert_f(!strcmp(actual_guid_string, INTEL_CPER_SECTION_ACCEL_GENERIC_STR),
+		     "CPER section_type GUID mismatch: got %s, expected %s\n",
+		     actual_guid_string, INTEL_CPER_SECTION_ACCEL_GENERIC_STR);
+
+	/* section_severity: bytes 176-179 */
+	igt_assert_f(sec_sev == CPER_SEV_CORRECTED,
+		     "CPER section_severity mismatch: got %u, expected %u\n",
+		     sec_sev, CPER_SEV_CORRECTED);
+	igt_assert_f(sec_sev == rec_sev,
+		     "CPER section_severity mismatch with record error_severity: got %u, expected %u\n",
+		     sec_sev, rec_sev);
+
+	igt_info("CPER section descriptor OK: sec_off=%u sec_len=%u rev=0x%04x sev=%u GUID=%s\n",
+		 sec_off, sec_len, sec_rev, sec_sev, actual_guid_string);
+}
+
 enum xe_err_injection_type {
 	XE_CORE_COMPUTE_UNCORR_ERR_INJ,
 	XE_CORE_COMPUTE_UNCORR_ERR_INJ_POST_RECOVERY_WL,
@@ -1112,6 +1225,7 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
 enum xe_cper_test {
 	XE_CPER_VALIDATE_TRACEFS_EVENT,
 	XE_CPER_VALIDATE_RECORD_HEADER,
+	XE_CPER_VALIDATE_SECTION_DESC,
 };
 
 static void run_cper_test(enum xe_cper_test test, int fd)
@@ -1123,6 +1237,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
 	case XE_CPER_VALIDATE_RECORD_HEADER:
 		test_cper_validate_record_header(fd);
 		break;
+	case XE_CPER_VALIDATE_SECTION_DESC:
+		test_cper_validate_section_desc(fd);
+		break;
 	default:
 		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
 	}
@@ -1182,6 +1299,10 @@ int igt_main()
 	igt_subtest("cper_validate_record_header")
 		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, fd);
 
+	igt_describe("Validate the CPER section descriptor fields in the xe_error_cper tracefs event.");
+	igt_subtest("cper_validate_section_desc")
+		run_cper_test(XE_CPER_VALIDATE_SECTION_DESC, fd);
+
 	igt_fixture() {
 		xe_mmio_access_fini(&mmio);
 		drm_close_driver(fd);
-- 
2.34.1

