Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A79606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VwCpA1S2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23CDD10E240;
	Wed, 16 Dec 2026 10:37:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C865112729
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797417323; x=1828953323;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Mz0i0fz6Yi5nV9qCYrhOj49odUHRz96UVVztybyGb7I=;
 b=VwCpA1S28VKHPZ4mgQCs9i3OHkI5lItQovxGJ7aL8fSt/oRdALXq7V2e
 kdctUfKI0HLi1hzkfDu95Hz3L/5MSvnXtusYTHZo/SmeudFACySFX64gs
 jO1CK+zF/kYrmJ9RDyVuaA8fsRLQlreZlwuak/7VMVqet7pfesxwPdUME
 PL3/cyfp7t62CpJi2O5RxKoHK3zsQ0VIq+u/pxw+OV+ZD/dt2KGcyRkAX
 V9dNKBHKIbbpAPdw97337yz6UfCQaMIUn460U0NVJGRRVXa+ROE0EfXvL
 tCeHeel7EBd3hkWFLn+0wrATUyniv5BXmTbNZhhoKv4cZe4YgKK5tPUdd g==;
X-CSE-ConnectionGUID: aQvN4Oh2Q1iEvPhCXKmK3A==
X-CSE-MsgGUID: 9W89lVBVTuKivsvrq48hgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6415564"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6415564"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:23 -0800
X-CSE-ConnectionGUID: p8kmqRhkTtW4CSoNcD9fdA==
X-CSE-MsgGUID: uYVIUa/dSTyI7VGOA/tdSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17101526"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:21 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: soham.purkait@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 anshuman.gupta@intel.com, raag.jadav@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v4 1/4] tests/intel/xe_err_injection: add CPER tracefs event
 format validation
Date: Wed, 16 Dec 2026 16:04:57 +0530
Message-Id: <20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
References: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v4:
  - Removed redundant macro TRACEFS_TRACE_CLEAR (Soham)
  - Replaced is_dir_exist() with access() (Soham)
  - Handled error handling scenarios before asserting on failure (Soham)
  - Created assert_attr_value() and get_cper_on_query_path() to avoid code redundancy (Soham)
  - Cosmetic changes (Soham & Kamil)

v3:
  - Introduced validation of configuring cper_on_query sysfs entry for CPER records
---
 tests/intel/xe_cper.h          |  19 ++++
 tests/intel/xe_err_injection.c | 196 +++++++++++++++++++++++++++++++++
 2 files changed, 215 insertions(+)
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
diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index 78974ee3c..8ccfc476f 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -13,18 +13,23 @@
  */
 
 #include <fcntl.h>
+#include <limits.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
 #include <time.h>
 #include <unistd.h>
+#include <sys/types.h>
+#include <sys/stat.h>
 
 #include "igt.h"
+#include "lib/igt_device.h"
 #include "lib/igt_drm_ras_nl.h"
 #include "lib/intel_chipset.h"
 #include "lib/intel_reg.h"
 #include "lib/intel_compute.h"
 
+#include "xe_cper.h"
 #include "xe_drm.h"
 #include "xe/xe_ioctl.h"
 #include "xe/xe_mmio.h"
@@ -539,6 +544,178 @@ static void require_cri_gpu(int fd)
 		      "This test requires CRI GPU, but found device ID 0x%04x\n", dev_id);
 }
 
+/* ========== CPER (Common Platform Error Record) helper functions ========== */
+/**
+ * configure_xe_cper_tracefs - enable / disable the xe_error_cper trace event
+ */
+static void configure_xe_cper_tracefs(bool state)
+{
+	const char val = state ? '1' : '0';
+	ssize_t ret;
+	int fd;
+
+	fd = open(XE_CPER_ENABLE, O_WRONLY);
+	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", XE_CPER_ENABLE,
+		     strerror(errno));
+	ret = write(fd, &val, 1);
+	close(fd);
+	igt_assert_f(ret == 1, "Failed to write '%c' to %s: %s\n", val,
+		     XE_CPER_ENABLE, ret < 0 ? strerror(errno) : "short write");
+	igt_info("Trace event %sabled: %s\n", state ? "en" : "dis", XE_CPER_ENABLE);
+}
+
+/**
+ * tracefs_clear_trace - wipe the trace ring buffer
+ */
+static void tracefs_clear_trace(void)
+{
+	int fd = open(TRACEFS_TRACE, O_WRONLY | O_TRUNC);
+
+	igt_assert_f(fd >= 0, "Cannot clear trace buffer %s: %s\n", TRACEFS_TRACE,
+		     strerror(errno));
+	close(fd);
+	igt_info("Cleared trace buffer: %s\n", TRACEFS_TRACE);
+}
+
+/**
+ * get_cper_on_query_path - build the sysfs path of the device's cper_on_query attribute
+ */
+static void get_cper_on_query_path(int drm_fd, char *path, size_t size)
+{
+	char pci_slot_name[NAME_MAX];
+
+	igt_device_get_pci_slot_name(drm_fd, pci_slot_name);
+	snprintf(path, size, "/sys/bus/pci/devices/%s/cper_on_query", pci_slot_name);
+}
+
+/**
+ * configure_xe_cper_on_query - enable or disable the device's cper_on_query sysfs attribute
+ */
+static void configure_xe_cper_on_query(int drm_fd, bool state)
+{
+	const char val = state ? '1' : '0';
+	char path[PATH_MAX];
+	ssize_t ret;
+	int fd;
+
+	get_cper_on_query_path(drm_fd, path, sizeof(path));
+
+	fd = open(path, O_WRONLY);
+	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", path, strerror(errno));
+
+	ret = write(fd, &val, 1);
+	close(fd);
+	igt_assert_f(ret == 1, "Failed to %s cper_on_query at %s: %s\n",
+		     state ? "enable" : "disable", path,
+		     ret < 0 ? strerror(errno) : "short write");
+
+	igt_info("%sabled: %s\n", state ? "en" : "dis", path);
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
+ * assert_attr_value - assert the first character of a tracefs/sysfs attribute
+ */
+static void assert_attr_value(const char *path, char expected)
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
+	igt_assert_f(val == expected, "%s: expected '%c', got '%c'\n", path, expected, val);
+}
+
+/**
+ * SUBTEST: cper_validate_tracefs_event
+ * Description: Verify that the xe_error_cper tracefs event exists, that its
+ *		format has the expected fields (dev, platform_id, fru_id, sev,
+ *		ihdr_raw, cper_len, cper), and that it can be enabled and
+ *		disabled.
+ */
+
+/**
+ * test_cper_validate_tracefs_event - verify the tracefs event directory and format
+ * file contain the expected field names emitted by the xe_error_cper
+ * TRACE_EVENT definition (TP_STRUCT__entry fields).
+ */
+static void test_cper_validate_tracefs_event(int drm_fd)
+{
+	static const char * const fields[] = {
+		"dev", "platform_id", "fru_id", "sev", "ihdr_raw", "cper_len", "cper",
+	};
+	char cper_on_query_path[PATH_MAX];
+	char buf[4096] = { 0 };
+	ssize_t n;
+	int fd;
+
+	igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0,
+		      "xe_error_cper trace event not present at %s\n"
+		      "(kernel xe driver may not have CONFIG_TRACING enabled)\n",
+		      XE_CPER_EVENT_DIR);
+
+	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
+	igt_require_f(access(cper_on_query_path, F_OK) == 0,
+		      "cper_on_query sysfs attribute not present at %s\n", cper_on_query_path);
+
+	fd = open(XE_CPER_FORMAT, O_RDONLY);
+	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", XE_CPER_FORMAT,
+		     strerror(errno));
+	n = read(fd, buf, sizeof(buf) - 1);
+	close(fd);
+	igt_assert_f(n > 0, "Empty format file at %s\n", XE_CPER_FORMAT);
+	buf[n] = '\0';
+
+	/* Verify that all TP_STRUCT__entry fields are present in the format */
+	for (size_t i = 0; i < ARRAY_SIZE(fields); i++)
+		igt_assert_f(format_has_field(buf, fields[i]),
+			     "Missing '%s' field in xe_error_cper format\n", fields[i]);
+
+	igt_info("xe_error_cper tracefs format verified:\n"
+		     "Below is the content of %s:\n"
+		     "=========================================\n"
+		     "%s"
+		     "=========================================\n"
+		     "\n", XE_CPER_FORMAT, buf);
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
+}
+
 enum xe_err_injection_type {
 	XE_CORE_COMPUTE_UNCORR_ERR_INJ,
 	XE_CORE_COMPUTE_UNCORR_ERR_INJ_POST_RECOVERY_WL,
@@ -570,6 +747,21 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
 	}
 }
 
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
+		igt_info("Invalid CPER test specified\n");
+	}
+}
+
 int igt_main()
 {
 	int fd;
@@ -616,6 +808,10 @@ int igt_main()
 	igt_subtest("inject_core_compute_corr_error_once")
 		inject_error(XE_CORE_COMPUTE_CORR_ERR_INJ_ONCE, &mmio, fd);
 
+	igt_describe("Validate the xe_error_cper tracefs event, its format, and enable toggles.");
+	igt_subtest("cper_validate_tracefs_event")
+		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, fd);
+
 	igt_fixture() {
 		xe_mmio_access_fini(&mmio);
 		drm_close_driver(fd);
-- 
2.34.1

