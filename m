Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90B2606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 09:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=StmZ78aA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B37D10E3E4;
	Wed, 23 Dec 2026 09:30:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8066510E17B
 for <igt-dev@lists.freedesktop.org>; Wed, 23 Dec 2026 09:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798018110; x=1829554110;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RbL6rSwmbTBBeneneng6fGrgC29IADO8Q4mDoFtWFuc=;
 b=StmZ78aAcrETSZBuvUNf7JOIk6QZ1cV+I/B27twL+vMTqgYBmDTDNvqs
 Fa8eKA+ZBvKZPxUG9qRU0mlLS33lXJVrMD4aLt0cCUCyHVE/J2XS0pISY
 ql3vLQDRJ5KX/uXf4ZDY36j4RKTV7HOWUBw/0tjDUfWr9R6h+A2cNPbXo
 tEVzoRCltSdovWgRknoHWirL1SUli89U1kLhjyRzN07g5fX+cOIGd0UN6
 Q1RFqsy2Lfms4a6odojeWiS45cXMkwdcaXzF1q6R9gfqfsy1xhdyeWYAq
 QF4cz00Fg0f4Mqxy5rLyxZpKUbg4gjH8TiP0DwKZoTpqNND/loinz2Uqg g==;
X-CSE-ConnectionGUID: 0TSlD4igT7+VnRVub/IyKw==
X-CSE-MsgGUID: T+iGpLrITg2I+T2uF/nhLw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7060721"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7060721"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:28:29 -0800
X-CSE-ConnectionGUID: UQHCtwPsQUOAchMXiYwWUA==
X-CSE-MsgGUID: QF0MOp36R0uz+/YVaWhMAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16097767"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:28:27 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, anshuman.gupta@intel.com,
 mallesh.koujalagi@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v5 1/4] tests/intel/xe_ras: add CPER tracefs event format
 validation
Date: Wed, 23 Dec 2026 14:58:04 +0530
Message-Id: <20261223092807.2672026-2-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
References: <20261223092807.2672026-1-ravi.kishore.koppuravuri@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Add Common Platform Error Record (CPER) tracefs paths and verify the
existence of xe_error_cper event and cper_on_query sysfs entry, exposes
the expected format fields, and supports enable/disable through tracefs
and sysfs

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
v5:
  - Moved the CPER tests from xe_err_injection.c to xe_ras.c (Soham)
  - Added write_attr() and read_attr() as helpers for configure_xe_cper_tracefs(), configure_xe_cper_on_query() and assert_attr_value() (Soham)
  - Saved the original event and cper_on_query values and restored them through an exit handler (Soham)
  - Read the format file in a loop with handling for read errors and buffer increased from 4096 to 8192 bytes (Soham)
  - Cosmetic changes (Soham)
v4:
  - Removed redundant macro TRACEFS_TRACE_CLEAR (Soham)
  - Replaced is_dir_exist() with access() (Soham)
  - Handled error handling scenarios before asserting on failure (Soham)
  - Created assert_attr_value() and get_cper_on_query_path() to avoid code redundancy (Soham)
  - Cosmetic changes (Soham & Kamil)

v3:
  - Introduced validation of configuring cper_on_query sysfs entry for CPER records
---
 tests/intel/xe_cper.h |  19 +++
 tests/intel/xe_ras.c  | 265 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 284 insertions(+)
 create mode 100644 tests/intel/xe_cper.h

diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
new file mode 100644
index 000000000..74003eb2d
--- /dev/null
+++ b/tests/intel/xe_cper.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef XE_CPER_H
+#define XE_CPER_H
+
+/* CPER: Common Platform Error Record, the UEFI-defined format for reporting hardware errors */
+
+/* tracefs paths */
+#define TRACEFS_ROOT		"/sys/kernel/tracing"
+#define XE_CPER_EVENT_DIR	TRACEFS_ROOT "/events/xe/xe_error_cper"
+#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR "/enable"
+#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR "/format"
+#define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
+#define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
+
+#endif /* XE_CPER_H */
diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index c98a10f00..9d634508d 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -4,11 +4,19 @@
  */
 
 #include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <stdio.h>
 #include <string.h>
 #include <unistd.h>
+#include <sys/stat.h>
+#include <sys/types.h>
 
 #include "igt.h"
 #include "igt_sysfs.h"
+#include "lib/igt_device.h"
+
+#include "xe_cper.h"
 
 /**
  * TEST: Test Xe RAS (Reliability, Availability, Serviceability) functionality
@@ -48,6 +56,9 @@ static struct {
 	int orig_health;
 } gpu_health_ctx = { .sys_fd = -1, .orig_health = -1 };
 
+static char cper_on_query_attr[PATH_MAX];
+static char cper_enable_orig, cper_on_query_orig;
+
 static void restore_gpu_health(int sig)
 {
 	if (gpu_health_ctx.sys_fd < 0)
@@ -131,6 +142,256 @@ static void test_gpu_health_state(const char *state)
 	free(health);
 }
 
+/**
+ * write_attr - write bool to a tracefs/sysfs attribute
+ * @path: attribute path
+ * @state: 1 - true, 0 - false
+ */
+static void write_attr(const char *path, bool state)
+{
+	const char val = state ? '1' : '0';
+	ssize_t ret;
+	int fd;
+
+	fd = open(path, O_WRONLY);
+	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", path, strerror(errno));
+
+	ret = write(fd, &val, 1);
+	close(fd);
+	igt_assert_f(ret == 1, "Failed to write '%c' to %s: %s\n", val, path,
+		     ret < 0 ? strerror(errno) : "short write");
+
+	igt_info("%s: %s\n", path, state ? "enabled" : "disabled");
+}
+
+/**
+ * configure_xe_cper_tracefs - enable / disable the xe_error_cper trace event
+ * @state: true to enable the event, false to disable it
+ */
+static void configure_xe_cper_tracefs(bool state)
+{
+	write_attr(XE_CPER_ENABLE, state);
+}
+
+/**
+ * require_cper_tracefs - skip the test if the xe_error_cper trace event is missing
+ */
+static void require_cper_tracefs(void)
+{
+	igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0,
+		      "xe_error_cper trace event not present at %s\n"
+		      "(kernel xe driver may not have CONFIG_TRACING enabled)\n",
+		      XE_CPER_EVENT_DIR);
+}
+
+/**
+ * get_cper_on_query_path - build the sysfs path of the device's cper_on_query attribute
+ * @drm_fd: DRM device fd
+ * @path: output buffer for the path
+ * @size: size of @path
+ */
+static void get_cper_on_query_path(int drm_fd, char *path, size_t size)
+{
+	char pci_slot_name[NAME_MAX];
+	int ret;
+
+	igt_device_get_pci_slot_name(drm_fd, pci_slot_name);
+	ret = snprintf(path, size, "/sys/bus/pci/devices/%s/cper_on_query", pci_slot_name);
+	igt_assert_f(ret > 0 && (size_t)ret < size,
+		     "cper_on_query path for %s truncated (size=%zu)\n", pci_slot_name, size);
+}
+
+/**
+ * configure_xe_cper_on_query - enable or disable the device's cper_on_query sysfs attribute
+ * @drm_fd: DRM device fd
+ * @state: true to enable cper_on_query, false to disable it
+ */
+static void configure_xe_cper_on_query(int drm_fd, bool state)
+{
+	char path[PATH_MAX];
+
+	get_cper_on_query_path(drm_fd, path, sizeof(path));
+	write_attr(path, state);
+}
+
+/*
+ * Match whole field names so that e.g. "cper" is not satisfied by "cper_len".
+ * Fields appear as "field:<type> <name>;" or "field:<type> <name>[<n>];".
+ */
+static bool format_has_field(const char *format, const char *field_name)
+{
+	size_t len = strlen(field_name);
+	const char *pos = format;
+
+	while ((pos = strstr(pos, field_name))) {
+		if (pos > format && pos[-1] == ' ' &&
+		    (pos[len] == ';' || pos[len] == '['))
+			return true;
+		pos += len;
+	}
+
+	return false;
+}
+
+/**
+ * read_attr - read the value of tracefs/sysfs attribute
+ * @path: attribute path
+ *
+ * Returns '1' for enabled, '0' for disabled.
+ */
+static char read_attr(const char *path)
+{
+	ssize_t bytes_read;
+	char val;
+	int fd;
+
+	fd = open(path, O_RDONLY);
+	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", path, strerror(errno));
+	bytes_read = read(fd, &val, 1);
+	close(fd);
+	igt_assert_f(bytes_read == 1, "Failed to read %s: %s\n", path,
+		     bytes_read < 0 ? strerror(errno) : "empty file");
+
+	return val;
+}
+
+/**
+ * assert_attr_value - assert the value of tracefs/sysfs attribute
+ * @path: attribute path
+ * @expected: expected value
+ */
+static void assert_attr_value(const char *path, char expected)
+{
+	char val = read_attr(path);
+
+	igt_assert_f(val == expected, "%s: expected '%c', got '%c'\n", path, expected, val);
+}
+
+/**
+ * restore_cper_attrs - write back the values saved by save_cper_attrs()
+ * @sig: signal number when called as an exit handler, 0 when called directly
+ */
+static void restore_cper_attrs(int sig)
+{
+	if (!cper_on_query_orig && !cper_enable_orig)
+		return;
+
+	igt_info("Restoring original CPER attribute values (sig=%d)\n", sig);
+
+	if (cper_on_query_orig) {
+		write_attr(cper_on_query_attr, cper_on_query_orig == '1');
+		cper_on_query_orig = 0;
+	}
+	if (cper_enable_orig) {
+		write_attr(XE_CPER_ENABLE, cper_enable_orig == '1');
+		cper_enable_orig = 0;
+	}
+}
+
+/**
+ * save_cper_attrs - remember the current event / cper_on_query values and
+ * install an exit handler that restores them if the test aborts midway
+ * @on_query_path: path of the device's cper_on_query attribute
+ */
+static void save_cper_attrs(const char *on_query_path)
+{
+	snprintf(cper_on_query_attr, sizeof(cper_on_query_attr), "%s", on_query_path);
+	cper_on_query_orig = read_attr(cper_on_query_attr);
+	cper_enable_orig = read_attr(XE_CPER_ENABLE);
+	igt_install_exit_handler(restore_cper_attrs);
+}
+
+/**
+ * SUBTEST: cper_validate_tracefs_event
+ * Description: Validate the xe_error_cper tracefs event format and its
+ *		enable/disable toggles.
+ */
+
+/**
+ * test_cper_validate_tracefs_event - verify the tracefs event directory and format
+ * file contain the expected field names emitted by the xe_error_cper
+ * TRACE_EVENT definition (TP_STRUCT__entry fields).
+ */
+static void test_cper_validate_tracefs_event(int drm_fd)
+{
+	static const char * const cper_fields[] = {
+		"dev", "platform_id", "fru_id", "sev", "ihdr_raw", "cper_len", "cper",
+	};
+	char cper_on_query_path[PATH_MAX];
+	char format_buf[8192] = { 0 };
+	size_t len = 0;
+	ssize_t ret;
+	int fd;
+
+	require_cper_tracefs();
+
+	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
+	igt_require_f(access(cper_on_query_path, F_OK) == 0,
+		      "cper_on_query sysfs attribute not present at %s\n", cper_on_query_path);
+
+	save_cper_attrs(cper_on_query_path);
+
+	fd = open(XE_CPER_FORMAT, O_RDONLY);
+	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", XE_CPER_FORMAT,
+		     strerror(errno));
+
+	do {
+		ret = read(fd, format_buf + len, sizeof(format_buf) - 1 - len);
+		if (ret > 0)
+			len += ret;
+	} while (ret > 0 && len < sizeof(format_buf) - 1);
+	close(fd);
+
+	igt_assert_f(ret >= 0, "Cannot read %s: %s\n", XE_CPER_FORMAT, strerror(errno));
+	igt_assert_f(len > 0, "Empty format file at %s\n", XE_CPER_FORMAT);
+	igt_assert_f(len < sizeof(format_buf) - 1,
+		     "Format %s larger than %zu bytes\n", XE_CPER_FORMAT, sizeof(format_buf) - 1);
+	format_buf[len] = '\0';
+
+	/* Verify that all TP_STRUCT__entry fields are present in the format */
+	for (size_t i = 0; i < ARRAY_SIZE(cper_fields); i++)
+		igt_assert_f(format_has_field(format_buf, cper_fields[i]),
+			     "Missing '%s' field in xe_error_cper format\n", cper_fields[i]);
+
+	igt_debug("xe_error_cper tracefs format verified:\n"
+		  "Below is the content of %s:\n"
+		  "=========================================\n"
+		  "%s"
+		  "=========================================\n"
+		  "\n", XE_CPER_FORMAT, format_buf);
+
+	/* Verify enable/disable toggle */
+	configure_xe_cper_tracefs(true);
+	assert_attr_value(XE_CPER_ENABLE, '1');
+
+	configure_xe_cper_tracefs(false);
+	assert_attr_value(XE_CPER_ENABLE, '0');
+
+	/* Verify cper_on_query sysfs attribute can be toggled */
+	configure_xe_cper_on_query(drm_fd, true);
+	assert_attr_value(cper_on_query_path, '1');
+
+	configure_xe_cper_on_query(drm_fd, false);
+	assert_attr_value(cper_on_query_path, '0');
+
+	restore_cper_attrs(0);
+}
+
+enum xe_cper_test {
+	XE_CPER_VALIDATE_TRACEFS_EVENT,
+};
+
+static void run_cper_test(enum xe_cper_test test, int fd)
+{
+	switch (test) {
+	case XE_CPER_VALIDATE_TRACEFS_EVENT:
+		test_cper_validate_tracefs_event(fd);
+		break;
+	default:
+		igt_assert_f(false, "Invalid CPER test specified: %d\n", test);
+	}
+}
+
 int igt_main()
 {
 	int xe;
@@ -153,6 +414,10 @@ int igt_main()
 		restore_gpu_health(0);
 	}
 
+	igt_describe("Validate the xe_error_cper tracefs event format and its enable/disable toggles.");
+	igt_subtest("cper_validate_tracefs_event")
+		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, xe);
+
 	igt_fixture()
 		drm_close_driver(xe);
 }
-- 
2.34.1

