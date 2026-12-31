Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC01606A31F
	for <igt-dev@archiver.kernel.org>; Thu, 31 Dec 2026 05:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AHq77NOZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7A4510E03C;
	Thu, 31 Dec 2026 05:50:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E522810F200
 for <igt-dev@lists.freedesktop.org>; Thu, 31 Dec 2026 05:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798696070; x=1830232070;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=a4KRzDnt6+Wg5rkgNDrIFOpbWNvfC1B1PMjyw8SPJ4Q=;
 b=AHq77NOZAyb6B/PEsmSjqlUdTWz3HHYxGzf5oPCKLERUWMd8Vss7YJmY
 Pl1APf/1LhBg/Cb5i95ipXR82dm2LPVIup4mem0IyAKaURXuBwqJl5rOC
 72sMccuPb4qz4KlPEc4iG2btIbQsZsfVuDGRoQ8Vn/uBjB3ItrvMLGkKj
 dXOOrj/LJwvdX4+XAGvITcAZ7KHwAppnTEvSGUnw6/+usdgg9yZp4vJqR
 yAS8DPiYcrrp4R3WeRNlVt8yfRZqhmsthNpKkIMtPGNcBUnSqUp1S2DlI
 PnlptuGH0iaBOxGhnGOL1jYNxiStr3EtlkNnivNCYOgpi6HcA379o1N8l w==;
X-CSE-ConnectionGUID: I7lpxZDbSkao1Sc8DssdZA==
X-CSE-MsgGUID: zXCKPRcoSaWmi7UsODkykg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522804"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522804"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 21:47:49 -0800
X-CSE-ConnectionGUID: UCiUYmMQSouaIkWQgFAywg==
X-CSE-MsgGUID: PwuhzSJnSVOczd0hzCiZeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20584051"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 21:47:46 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 anshuman.gupta@intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v7 1/4] tests/intel/xe_ras: add CPER tracefs event format
 validation
Date: Thu, 31 Dec 2026 11:17:17 +0530
Message-Id: <20261231054720.170011-2-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231054720.170011-1-ravi.kishore.koppuravuri@intel.com>
References: <20261231054720.170011-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v7:
  - Register the CPER exit handler only once in save_cper_attrs() (Soham)
  - Move the CPER prerequisite checks into require_cper_support() (Soham)
  - Cosmetic changes (Soham)
v6:
  - Restore CPER attributes without asserting (Soham)
  - Cosmetic changes (Soham)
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
 tests/intel/xe_cper.h |  18 +++
 tests/intel/xe_ras.c  | 277 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 295 insertions(+)
 create mode 100644 tests/intel/xe_cper.h

diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
new file mode 100644
index 000000000..af4cf4d9c
--- /dev/null
+++ b/tests/intel/xe_cper.h
@@ -0,0 +1,18 @@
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
+#define XE_CPER_EVENT_NAME	"xe_error_cper"
+#define XE_CPER_EVENT_DIR	TRACEFS_ROOT "/events/xe/" XE_CPER_EVENT_NAME
+#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR "/enable"
+#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR "/format"
+
+#endif /* XE_CPER_H */
diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
index c98a10f00..6a98c81df 100644
--- a/tests/intel/xe_ras.c
+++ b/tests/intel/xe_ras.c
@@ -4,11 +4,18 @@
  */
 
 #include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <stdio.h>
 #include <string.h>
 #include <unistd.h>
 
 #include "igt.h"
 #include "igt_sysfs.h"
+#include "lib/igt_device.h"
+#include "lib/igt_device_scan.h"
+
+#include "xe_cper.h"
 
 /**
  * TEST: Test Xe RAS (Reliability, Availability, Serviceability) functionality
@@ -48,6 +55,9 @@ static struct {
 	int orig_health;
 } gpu_health_ctx = { .sys_fd = -1, .orig_health = -1 };
 
+static char cper_on_query_attr[PATH_MAX];
+static char cper_enable_orig, cper_on_query_orig;
+
 static void restore_gpu_health(int sig)
 {
 	if (gpu_health_ctx.sys_fd < 0)
@@ -131,6 +141,269 @@ static void test_gpu_health_state(const char *state)
 	free(health);
 }
 
+/**
+ * try_write_attr - write bool to a tracefs/sysfs attribute
+ * @path: attribute path
+ * @state: 1 - true, 0 - false
+ */
+static int try_write_attr(const char *path, bool state)
+{
+	const char val = state ? '1' : '0';
+	ssize_t ret;
+	int fd, err;
+
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -errno;
+
+	ret = write(fd, &val, 1);
+	err = ret < 0 ? -errno : ret != 1 ? -EIO : 0;
+	close(fd);
+	return err;
+}
+
+static void write_attr(const char *path, bool state)
+{
+	int err = try_write_attr(path, state);
+
+	igt_assert_f(!err, "Failed to write '%c' to %s: %s\n",
+		     state ? '1' : '0', path, strerror(-err));
+
+	igt_info("%s: %s\n", path, state ? "enabled" : "disabled");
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
+	char pci_slot_name[PCI_SLOT_NAME_SIZE + 1];
+	int ret;
+
+	igt_device_get_pci_slot_name(drm_fd, pci_slot_name);
+	ret = snprintf(path, size, "/sys/bus/pci/devices/%s/cper_on_query", pci_slot_name);
+	igt_assert_f(ret > 0 && (size_t)ret < size,
+		     "cper_on_query path for %s truncated (size=%zu)\n", pci_slot_name, size);
+}
+
+/**
+ * require_cper_support - skip unless the CPER trace event and the
+ * device's cper_on_query attribute exist
+ * @drm_fd: DRM device fd
+ * @on_query_path: output buffer for the cper_on_query path
+ * @size: size of @on_query_path
+ */
+static void require_cper_support(int drm_fd, char *on_query_path, size_t size)
+{
+	igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0,
+		      XE_CPER_EVENT_NAME " trace event not present at %s\n"
+		      "(kernel xe driver may not have CONFIG_TRACING enabled)\n",
+		      XE_CPER_EVENT_DIR);
+
+	get_cper_on_query_path(drm_fd, on_query_path, size);
+	igt_require_f(access(on_query_path, F_OK) == 0,
+		      "cper_on_query sysfs attribute not present at %s\n", on_query_path);
+}
+
+/*
+ * Match whole field names so that e.g. "cper" is not satisfied by "cper_len".
+ * Fields appear as "field:<type> <name>;" or "field:<type> <name>[<n>];".
+ */
+static bool format_has_field(const char *format, const char *field_name)
+{
+	size_t field_name_len = strlen(field_name);
+	const char *pos = format;
+
+	while ((pos = strstr(pos, field_name))) {
+		if (pos > format && pos[-1] == ' ' &&
+		    (pos[field_name_len] == ';' || pos[field_name_len] == '['))
+			return true;
+		pos += field_name_len;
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
+	int err;
+
+	if (!cper_on_query_orig && !cper_enable_orig)
+		return;
+
+	igt_info("Restoring original CPER attribute values (sig=%d)\n", sig);
+
+	if (cper_on_query_orig) {
+		err = try_write_attr(cper_on_query_attr, cper_on_query_orig == '1');
+		if (err)
+			igt_warn("Failed to restore %s: %s\n", cper_on_query_attr, strerror(-err));
+		cper_on_query_orig = 0;
+	}
+	if (cper_enable_orig) {
+		err = try_write_attr(XE_CPER_ENABLE, cper_enable_orig == '1');
+		if (err)
+			igt_warn("Failed to restore %s: %s\n", XE_CPER_ENABLE, strerror(-err));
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
+	static bool handler_installed;
+
+	/* To avoid saving values left modified by a previous failed subtest as the originals */
+	restore_cper_attrs(0);
+
+	snprintf(cper_on_query_attr, sizeof(cper_on_query_attr), "%s", on_query_path);
+	cper_on_query_orig = read_attr(cper_on_query_attr);
+	cper_enable_orig = read_attr(XE_CPER_ENABLE);
+
+	igt_assert_f(cper_on_query_orig == '0' || cper_on_query_orig == '1',
+		     "%s unexpected value: got '%c', expected '0' or '1'\n",
+		     cper_on_query_attr, cper_on_query_orig);
+	igt_assert_f(cper_enable_orig == '0' || cper_enable_orig == '1',
+		     "%s unexpected value: got '%c', expected '0' or '1'\n",
+		     XE_CPER_ENABLE, cper_enable_orig);
+
+	if (!handler_installed) {
+		igt_install_exit_handler(restore_cper_attrs);
+		handler_installed = true;
+	}
+}
+
+/**
+ * SUBTEST: cper-validate-tracefs-event
+ * Description: Validate the xe_error_cper event format and toggles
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
+	size_t format_len = 0;
+	ssize_t ret;
+	int fd;
+
+	require_cper_support(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
+
+	save_cper_attrs(cper_on_query_path);
+
+	fd = open(XE_CPER_FORMAT, O_RDONLY);
+	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", XE_CPER_FORMAT,
+		     strerror(errno));
+
+	do {
+		ret = read(fd, format_buf + format_len, sizeof(format_buf) - 1 - format_len);
+		if (ret > 0)
+			format_len += ret;
+	} while (ret > 0 && format_len < sizeof(format_buf) - 1);
+	close(fd);
+
+	igt_assert_f(ret >= 0, "Cannot read %s: %s\n", XE_CPER_FORMAT, strerror(errno));
+	igt_assert_f(format_len > 0, "Empty format file at %s\n", XE_CPER_FORMAT);
+	igt_assert_f(format_len < sizeof(format_buf) - 1,
+		     "Format %s larger than %zu bytes\n", XE_CPER_FORMAT, sizeof(format_buf) - 1);
+	format_buf[format_len] = '\0';
+
+	/* Verify that all TP_STRUCT__entry fields are present in the format */
+	for (size_t i = 0; i < ARRAY_SIZE(cper_fields); i++)
+		igt_assert_f(format_has_field(format_buf, cper_fields[i]),
+			     "Missing '%s' field in " XE_CPER_EVENT_NAME " format\n",
+			     cper_fields[i]);
+
+	igt_debug(XE_CPER_EVENT_NAME " tracefs format verified:\n"
+		  "Below is the content of %s:\n"
+		  "=========================================\n"
+		  "%s"
+		  "=========================================\n"
+		  "\n", XE_CPER_FORMAT, format_buf);
+
+	/* Verify xe_error_cper tracefs event can be toggled */
+	write_attr(XE_CPER_ENABLE, true);
+	assert_attr_value(XE_CPER_ENABLE, '1');
+
+	write_attr(XE_CPER_ENABLE, false);
+	assert_attr_value(XE_CPER_ENABLE, '0');
+
+	/* Verify cper_on_query sysfs attribute can be toggled */
+	write_attr(cper_on_query_path, true);
+	assert_attr_value(cper_on_query_path, '1');
+
+	write_attr(cper_on_query_path, false);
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
@@ -153,6 +426,10 @@ int igt_main()
 		restore_gpu_health(0);
 	}
 
+	igt_describe("Validate the xe_error_cper event format and toggles");
+	igt_subtest("cper-validate-tracefs-event")
+		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, xe);
+
 	igt_fixture()
 		drm_close_driver(xe);
 }
-- 
2.34.1

