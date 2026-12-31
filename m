Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BB2606A31F
	for <igt-dev@archiver.kernel.org>; Thu, 31 Dec 2026 05:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mH0sg3pw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8936D10E03C;
	Thu, 31 Dec 2026 05:51:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BA1A10F200
 for <igt-dev@lists.freedesktop.org>; Thu, 31 Dec 2026 05:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798696084; x=1830232084;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6soNyIp64AS0nXAAVXh4y2W9aNx0xQNJ9zmO3OWZiAw=;
 b=mH0sg3pwj9qfo1KdRql/OwKERHw6jUYf67FvymqRZM1ZXI8ib/dIZX4X
 f+3n2HQpKgwSy1xTJvDoBuSxRQ6MAeSYRS0YJh5BQNMb8qqx1uRRwbe2b
 YVEHm0qTwdE5NnTQJKkCkBVCPRmpjTStpmwwvsiy2ZH9vMjoxvOIyIz5f
 1wn3eeLas8b+dP6Q7eHOGIyzoE0BQaWfrJRacT8BtkvteQlhVO3JCwK67
 FrNQ17LjQC6P2yS66mRv7TdvOb2xoCpBf0H1tNXMyo1ARQ1ThWnx81MiY
 Wwb6YwXzKdbihRy2LGYJ+SFrGu2z5nsEF5or+G/N1fIICisHI1n4cf+Aw g==;
X-CSE-ConnectionGUID: VzsoeVfYTKGIlPxCMXJjSQ==
X-CSE-MsgGUID: B0WW5ZhIS8ulphRVlbPasQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522821"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522821"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 21:48:04 -0800
X-CSE-ConnectionGUID: XP422bieTeyrsRuomzW7Bg==
X-CSE-MsgGUID: oSFWu9iqT9WaKuevgxRbTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20584101"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 21:48:01 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 anshuman.gupta@intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v7 4/4] tests/intel/xe_ras: add CPER section descriptor
 validation
Date: Thu, 31 Dec 2026 11:17:20 +0530
Message-Id: <20261231054720.170011-5-ravi.kishore.koppuravuri@intel.com>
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

Add cper-validate-section-desc test to validate the CPER section
offset, length, revision, section type GUID, and section severity
fields of all the available sections.

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
v7:
  - define the section descriptor field offsets relative to a descriptor (Soham)
  - Use assert_cper_record_length() and get_cper_min_record_len() for validating
    the record length (Soham)
  - Use sizeof(variable) for field reads (Soham)
  - Free the record before a failing assert in the section loop (Soham)
v6:
  - Verify all section descriptors instead of only the first (Soham)
  - Cosmetic changes (Soham)
v5:
  - Moved the CPER section descriptor test from xe_err_injection.c to xe_ras.c
  - Cosmetic changes (Soham)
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
 tests/intel/xe_cper.h |  15 +++++
 tests/intel/xe_ras.c  | 137 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 152 insertions(+)

diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
index 6a8d575bc..8fd76dcae 100644
--- a/tests/intel/xe_cper.h
+++ b/tests/intel/xe_cper.h
@@ -27,6 +27,7 @@
 #define CPER_RECORD_SIGNATURE_END	0xFFFFFFFFU
 #define CPER_RECORD_REVISION		0x0100U
 #define CPER_MIN_SECTION_COUNT		1U
+#define CPER_SECTION_REVISION		0x0100U
 
 /* Byte offsets of CPER record header fields */
 #define CPER_RECORD_SIGNATURE_OFFSET		0U
@@ -36,10 +37,24 @@
 #define CPER_RECORD_SEVERITY_OFFSET		12U
 #define CPER_RECORD_LENGTH_OFFSET		20U
 
+/* Byte offsets of the fields within a section descriptor */
+#define CPER_SECTION_DESCRIPTOR_SECTION_OFFSET		0U
+#define CPER_SECTION_DESCRIPTOR_SECTION_LENGTH_OFFSET	4U
+#define CPER_SECTION_DESCRIPTOR_REVISION_OFFSET		8U
+#define CPER_SECTION_DESCRIPTOR_TYPE_OFFSET		16U
+#define CPER_SECTION_DESCRIPTOR_SEVERITY_OFFSET		48U
+
 /* CPER error_severity values (UEFI spec Table N-3) */
 #define CPER_SEVERITY_CORRECTED		2U
 
 #define CPER_RECORD_HEADER_SIZE		128U
 #define CPER_SECTION_DESCRIPTOR_SIZE	72U
 
+/* Intel Accelerator section type GUID string representation */
+#define INTEL_CPER_SECTION_ACCEL_GENERIC_STR \
+	"ea9d8f84-4258-5227-8028-b9b13e6d58b0"
+
+#define CPER_GUID_SIZE			16U
+#define CPER_GUID_STR_SIZE		37U
+
 #endif /* XE_CPER_H */
diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index 086cd0a37..ac3f8beaa 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -611,6 +611,26 @@ static int get_error_counter(uint32_t node_id, uint32_t error_id)
 }
 #endif
 
+/**
+ * cper_guid_to_str - format a CPER GUID as a lowercase "8-4-4-4-12" string
+ * @guid: 16-byte GUID as stored in the record
+ * @guid_str: output buffer of CPER_GUID_STR_SIZE bytes
+ *
+ * The first three fields (4, 2 and 2 bytes) are stored little-endian in the
+ * record, so their bytes are reversed. The last two fields are in byte order.
+ */
+static void cper_guid_to_str(const uint8_t guid[CPER_GUID_SIZE],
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
  * get_cper_record - trigger a CPER dump by querying the error counter,
  * capture the xe_error_cper trace event and decode its cper_raw field into
@@ -839,9 +859,119 @@ static void test_cper_validate_record_header(int drm_fd)
 		 signature, revision, section_count, severity, record_length);
 }
 
+/**
+ * assert_free_f - igt_assert_f() that frees @record first, as a failed assert does not return
+ */
+#define assert_free_f(cond, record, fmt...) \
+	do { \
+		bool cond_ok_ = (cond); \
+		if (!cond_ok_) \
+			free(record); \
+		igt_assert_f(cond_ok_, fmt); \
+	} while (0)
+
+/**
+ * SUBTEST: cper-validate-section-descriptor
+ * Description: Validate the CPER section descriptor fields
+ */
+
+/**
+ * test_cper_validate_section_descriptor - get the CPER record with
+ * get_cper_record() and validate each of its section descriptors, which
+ * immediately follow the record header. Byte positions are those of the first
+ * descriptor; each next one is CPER_SECTION_DESCRIPTOR_SIZE bytes further:
+ *   bytes 128-131: section_offset >= CPER_RECORD_HEADER_SIZE + section_count *
+ *                  CPER_SECTION_DESCRIPTOR_SIZE and < record_length
+ *   bytes 132-135: section_length > 0, section_offset + section_length <=
+ *                  record_length
+ *   bytes 136-137: revision == 0x0100
+ *   bytes 144-159: section_type GUID == INTEL_CPER_SECTION_ACCEL_GENERIC_STR
+ *   bytes 176-179: section_severity == CPER_SEVERITY_CORRECTED and equal to the
+ *                  record error_severity
+ */
+static void test_cper_validate_section_descriptor(int drm_fd)
+{
+	uint32_t section_offset, section_length, section_severity;
+	uint32_t record_length, record_severity, min_len;
+	uint16_t section_revision, section_count;
+	char guid_str[CPER_GUID_STR_SIZE];
+	uint8_t guid[CPER_GUID_SIZE];
+	const uint8_t *descriptor;
+	size_t record_size;
+	uint8_t *record;
+	unsigned int i;
+
+	record = get_cper_record(drm_fd, &record_size);
+
+	record_length = byte_arr_get_le(record, record_size, CPER_RECORD_LENGTH_OFFSET,
+					sizeof(record_length));
+	record_severity = byte_arr_get_le(record, record_size, CPER_RECORD_SEVERITY_OFFSET,
+					  sizeof(record_severity));
+	section_count = byte_arr_get_le(record, record_size, CPER_RECORD_SECTION_COUNT_OFFSET,
+					sizeof(section_count));
+
+	assert_cper_record_length(section_count, record_length, record_size);
+	min_len = get_cper_min_record_len(section_count);
+
+	for (i = 0; i < section_count; i++) {
+		/* In bounds: assert_cper_record_length() ensures all descriptors fit */
+		descriptor = record + CPER_RECORD_HEADER_SIZE + i * CPER_SECTION_DESCRIPTOR_SIZE;
+		section_offset = byte_arr_get_le(descriptor, CPER_SECTION_DESCRIPTOR_SIZE,
+						 CPER_SECTION_DESCRIPTOR_SECTION_OFFSET,
+						 sizeof(section_offset));
+		section_length = byte_arr_get_le(descriptor, CPER_SECTION_DESCRIPTOR_SIZE,
+						 CPER_SECTION_DESCRIPTOR_SECTION_LENGTH_OFFSET,
+						 sizeof(section_length));
+		section_revision = byte_arr_get_le(descriptor, CPER_SECTION_DESCRIPTOR_SIZE,
+						   CPER_SECTION_DESCRIPTOR_REVISION_OFFSET,
+						   sizeof(section_revision));
+		section_severity = byte_arr_get_le(descriptor, CPER_SECTION_DESCRIPTOR_SIZE,
+						   CPER_SECTION_DESCRIPTOR_SEVERITY_OFFSET,
+						   sizeof(section_severity));
+		memcpy(guid, &descriptor[CPER_SECTION_DESCRIPTOR_TYPE_OFFSET], CPER_GUID_SIZE);
+		cper_guid_to_str(guid, guid_str);
+
+		assert_free_f(section_offset >= min_len, record,
+			      "CPER section %u: section_offset too small: got %u, min %u\n",
+			      i, section_offset, min_len);
+		assert_free_f(section_offset < record_length, record,
+			      "CPER section %u: section_offset too large: got %u, max %u\n",
+			      i, section_offset, record_length - 1);
+
+		assert_free_f(section_length > 0, record,
+			      "CPER section %u: section_length too small: got %u, min 1\n",
+			      i, section_length);
+		assert_free_f(section_length <= record_length - section_offset, record,
+			      "CPER section %u: section_length too large: got %u, max %u\n",
+			      i, section_length, record_length - section_offset);
+
+		assert_free_f(section_revision == CPER_SECTION_REVISION, record,
+			      "CPER section %u: revision mismatch: got 0x%04x, expected 0x%04x\n",
+			      i, section_revision, CPER_SECTION_REVISION);
+
+		assert_free_f(!strcmp(guid_str, INTEL_CPER_SECTION_ACCEL_GENERIC_STR), record,
+			      "CPER section %u: section_type GUID mismatch: got %s, expected %s\n",
+			      i, guid_str, INTEL_CPER_SECTION_ACCEL_GENERIC_STR);
+
+		assert_free_f(section_severity == CPER_SEVERITY_CORRECTED, record,
+			      "CPER section %u: section_severity mismatch: got %u, expected %u\n",
+			      i, section_severity, CPER_SEVERITY_CORRECTED);
+		assert_free_f(section_severity == record_severity, record,
+			      "CPER section %u: section_severity mismatch with record error_severity: got %u, expected %u\n",
+			      i, section_severity, record_severity);
+
+		igt_info("CPER section %u OK: section_offset=%u section_length=%u revision=0x%04x severity=%u GUID=%s\n",
+			 i, section_offset, section_length, section_revision, section_severity,
+			 guid_str);
+	}
+
+	free(record);
+}
+
 enum xe_cper_test {
 	XE_CPER_VALIDATE_TRACEFS_EVENT,
 	XE_CPER_VALIDATE_RECORD_HEADER,
+	XE_CPER_VALIDATE_SECTION_DESCRIPTOR,
 };
 
 static void run_cper_test(enum xe_cper_test test, int fd)
@@ -853,6 +983,9 @@ static void run_cper_test(enum xe_cper_test test, int fd)
 	case XE_CPER_VALIDATE_RECORD_HEADER:
 		test_cper_validate_record_header(fd);
 		break;
+	case XE_CPER_VALIDATE_SECTION_DESCRIPTOR:
+		test_cper_validate_section_descriptor(fd);
+		break;
 	default:
 		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
 	}
@@ -888,6 +1021,10 @@ int igt_main()
 	igt_subtest("cper-validate-record-header")
 		run_cper_test(XE_CPER_VALIDATE_RECORD_HEADER, xe);
 
+	igt_describe("Validate the CPER section descriptor fields");
+	igt_subtest("cper-validate-section-descriptor")
+		run_cper_test(XE_CPER_VALIDATE_SECTION_DESCRIPTOR, xe);
+
 	igt_fixture()
 		drm_close_driver(xe);
 }
-- 
2.34.1

