Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A87606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 11:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h6Hnmlex
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 388EB10FA51;
	Tue, 22 Dec 2026 11:00:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A51010EADB
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 10:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797936894; x=1829472894;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/cpcQaINjS96gnmJqsQxbM97hsIIZrABcuLVq86HT4w=;
 b=h6HnmlexFuGQw+4WkkdJXrIpXJ/jIUSKNeQx4gHFKtQ9eiNJ5/Mn6d5U
 08r0IZ+LMiKzoxl0BC7/avmmCkGm26SSEdO3pdy2eazQldua3EMDjJxDR
 wkQUudDkpcTXXfJiN0QMds/NPAaKq5nDSFT1QxCw+VVf/kzp8mGQvTLag
 Qd8D8mI+fjrGWR1MSmYOUXSXZTCvfLnzqOCxaWLcdsYHODmC17Bp4uNww
 quXGdeMdxF1ylMHRIpIo6vG8b/pRbG3D2eJATF5z8n8N+rmO9RS6pvuzk
 j9fgCMS1t6yzSC48ke6FKouBxlYpgnQmRzdqXnrDWaxrkqqYYp47XdffV Q==;
X-CSE-ConnectionGUID: E21iPqTTTpCioY73B0Dulw==
X-CSE-MsgGUID: t5V0ioHhStqceUCxSaf9Qg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6940624"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6940624"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:54:53 -0800
X-CSE-ConnectionGUID: ZD1cDyXFSVemEXMgGET7Jg==
X-CSE-MsgGUID: d9+U7COeSEOqQv3uFHgrFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19340062"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:54:52 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t 3/9] lib/xe/xe_sriov_vgpu_profiles: Add PF VGPU profiles
 debugfs helpers
Date: Tue, 22 Dec 2026 11:54:28 +0100
Message-ID: <20261222105434.1358881-4-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add helpers for the Xe PF debugfs attributes related to VGPU profiles:

 - sriov/profiles_import: write-only, the blob is imported once the
   last reference to the file is closed and the result is reported by
   close(), so the import helpers report the first error from open(),
   write() or close(). Opening with O_TRUNC replaces all profiles,
   which is exposed as the @replace flag, and an empty replace deletes
   them all.
 - sriov/profiles_info: details about available profiles, with a helper
   to get the number of profiles.
 - sriov/provisioning_mode: list of available modes (auto, custom and
   VGPU profile names) with the active one selected, plus helpers to
   select a mode or enable a VGPU profile.

The helpers come in the usual flavors: '__' variants that return
-errno, and throwing variants that assert.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 lib/meson.build                 |   1 +
 lib/xe/xe_sriov_vgpu_profiles.c | 289 ++++++++++++++++++++++++++++++++
 lib/xe/xe_sriov_vgpu_profiles.h |  38 +++++
 3 files changed, 328 insertions(+)
 create mode 100644 lib/xe/xe_sriov_vgpu_profiles.c
 create mode 100644 lib/xe/xe_sriov_vgpu_profiles.h

diff --git a/lib/meson.build b/lib/meson.build
index f041908d8..dabf7dfdb 100644
--- a/lib/meson.build
+++ b/lib/meson.build
@@ -141,6 +141,7 @@ lib_sources = [
 	'xe/xe_sriov_debugfs.c',
 	'xe/xe_sriov_provisioning.c',
 	'xe/xe_sriov_vgpu_blob.c',
+	'xe/xe_sriov_vgpu_profiles.c',
 	'xe/xe_util.c',
 	'xe/xe_wa.c',
 
diff --git a/lib/xe/xe_sriov_vgpu_profiles.c b/lib/xe/xe_sriov_vgpu_profiles.c
new file mode 100644
index 000000000..b577946f9
--- /dev/null
+++ b/lib/xe/xe_sriov_vgpu_profiles.c
@@ -0,0 +1,289 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "igt_core.h"
+#include "igt_debugfs.h"
+#include "igt_sysfs.h"
+#include "igt_sysfs_choice.h"
+#include "xe/xe_sriov_vgpu_blob.h"
+#include "xe/xe_sriov_vgpu_profiles.h"
+
+/**
+ * SECTION:xe_sriov_vgpu_profiles
+ * @short_description: PF VGPU profiles debugfs helpers
+ * @title: Xe SR-IOV VGPU profiles
+ * @include: xe/xe_sriov_vgpu_profiles.h
+ *
+ * Helpers for the Xe PF debugfs attributes used to import VGPU profiles
+ * (sriov/profiles_import), list them (sriov/profiles_info) and to select
+ * the provisioning mode or the VGPU profile (sriov/provisioning_mode).
+ */
+
+#define PROFILES_IMPORT		"sriov/profiles_import"
+#define PROFILES_INFO		"sriov/profiles_info"
+#define PROVISIONING_MODE	"sriov/provisioning_mode"
+
+/**
+ * xe_sriov_pf_vgpu_profiles_supported - Check if PF supports VGPU profiles
+ * @pf: PF device file descriptor
+ *
+ * Return: true if all VGPU profiles debugfs attributes are available.
+ */
+bool xe_sriov_pf_vgpu_profiles_supported(int pf)
+{
+	return igt_debugfs_exists(pf, PROFILES_IMPORT, O_WRONLY) &&
+	       igt_debugfs_exists(pf, PROFILES_INFO, O_RDONLY) &&
+	       igt_debugfs_exists(pf, PROVISIONING_MODE, O_RDWR);
+}
+
+/**
+ * __xe_sriov_pf_vgpu_profiles_import - Import VGPU profiles from a buffer
+ * @pf: PF device file descriptor
+ * @buf: the blob
+ * @len: size of the blob in bytes
+ * @replace: replace all available profiles instead of appending
+ *
+ * The driver imports the profiles when the last reference to the open file
+ * is closed, and reports the outcome from close(), so errors from open(),
+ * write() and close() are all reported by this helper.
+ * With @replace the file is opened with O_TRUNC, and an empty @buf (with
+ * @len equal 0) deletes all available profiles.
+ *
+ * Return: 0 on success, -errno of the first failing step otherwise.
+ */
+int __xe_sriov_pf_vgpu_profiles_import(int pf, const void *buf, size_t len, bool replace)
+{
+	const char *p = buf;
+	int dirfd, fd, ret = 0;
+
+	dirfd = igt_debugfs_dir(pf);
+	igt_assert_fd(dirfd);
+
+	fd = openat(dirfd, PROFILES_IMPORT, O_WRONLY | (replace ? O_TRUNC : 0));
+	close(dirfd);
+	if (fd < 0)
+		return -errno;
+
+	while (len) {
+		ssize_t n = write(fd, p, len);
+
+		if (n < 0) {
+			ret = -errno;
+			break;
+		}
+		p += n;
+		len -= n;
+	}
+
+	if (close(fd) && !ret)
+		ret = -errno;
+
+	return ret;
+}
+
+/**
+ * __xe_sriov_pf_vgpu_profiles_import_blob - Import VGPU profiles from a blob
+ * @pf: PF device file descriptor
+ * @blob: the blob built using xe_sriov_vgpu_blob helpers
+ * @replace: replace all available profiles instead of appending
+ *
+ * See __xe_sriov_pf_vgpu_profiles_import().
+ *
+ * Return: 0 on success, -errno otherwise.
+ */
+int __xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
+					    bool replace)
+{
+	return __xe_sriov_pf_vgpu_profiles_import(pf, blob->dw, xe_vgpu_blob_size(blob),
+						  replace);
+}
+
+/**
+ * xe_sriov_pf_vgpu_profiles_import_blob - Import VGPU profiles from a blob
+ * @pf: PF device file descriptor
+ * @blob: the blob built using xe_sriov_vgpu_blob helpers
+ * @replace: replace all available profiles instead of appending
+ *
+ * A throwing version of __xe_sriov_pf_vgpu_profiles_import_blob().
+ */
+void xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
+					   bool replace)
+{
+	int ret = __xe_sriov_pf_vgpu_profiles_import_blob(pf, blob, replace);
+
+	igt_assert_f(!ret, "VGPU profiles import failed (%s)\n", strerror(-ret));
+}
+
+/**
+ * __xe_sriov_pf_vgpu_profiles_delete_all - Delete all VGPU profiles
+ * @pf: PF device file descriptor
+ *
+ * Return: 0 on success, -errno otherwise (-EBUSY if any profile is in use).
+ */
+int __xe_sriov_pf_vgpu_profiles_delete_all(int pf)
+{
+	return __xe_sriov_pf_vgpu_profiles_import(pf, NULL, 0, true);
+}
+
+/**
+ * xe_sriov_pf_vgpu_profiles_delete_all - Delete all VGPU profiles
+ * @pf: PF device file descriptor
+ *
+ * A throwing version of __xe_sriov_pf_vgpu_profiles_delete_all().
+ */
+void xe_sriov_pf_vgpu_profiles_delete_all(int pf)
+{
+	int ret = __xe_sriov_pf_vgpu_profiles_delete_all(pf);
+
+	igt_assert_f(!ret, "Failed to delete VGPU profiles (%s)\n", strerror(-ret));
+}
+
+/**
+ * xe_sriov_pf_vgpu_profiles_info - Read the VGPU profiles details
+ * @pf: PF device file descriptor
+ *
+ * Return: newly allocated text from the profiles_info attribute, which the
+ * caller must free(). Asserts on failure.
+ */
+char *xe_sriov_pf_vgpu_profiles_info(int pf)
+{
+	char *info;
+	int dirfd;
+
+	dirfd = igt_debugfs_dir(pf);
+	igt_assert_fd(dirfd);
+	info = igt_sysfs_get(dirfd, PROFILES_INFO);
+	close(dirfd);
+	igt_assert(info);
+
+	return info;
+}
+
+/**
+ * xe_sriov_pf_vgpu_profiles_count - Get the number of available VGPU profiles
+ * @pf: PF device file descriptor
+ *
+ * Return: the number of profiles reported by profiles_info.
+ */
+int xe_sriov_pf_vgpu_profiles_count(int pf)
+{
+	char *info = xe_sriov_pf_vgpu_profiles_info(pf);
+	unsigned int count;
+	int ret;
+
+	ret = sscanf(info, "Number of profiles: %u", &count);
+	igt_assert_f(ret == 1, "Unexpected profiles_info format:\n%s\n", info);
+	free(info);
+
+	return count;
+}
+
+/**
+ * __xe_sriov_pf_provisioning_mode_read - Read the available provisioning modes
+ * @pf: PF device file descriptor
+ * @choice: where to store the parsed modes
+ *
+ * The modes always include "auto" and "custom", followed by names of all
+ * available VGPU profiles. The active mode is marked as selected.
+ *
+ * The result is limited by the size of &struct igt_sysfs_choice, which can
+ * hold the maximum number of VGPU profiles.
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int __xe_sriov_pf_provisioning_mode_read(int pf, struct igt_sysfs_choice *choice)
+{
+	int dirfd, ret;
+
+	dirfd = igt_debugfs_dir(pf);
+	igt_assert_fd(dirfd);
+	ret = igt_sysfs_choice_read(dirfd, PROVISIONING_MODE, choice);
+	close(dirfd);
+
+	return ret;
+}
+
+/**
+ * xe_sriov_pf_provisioning_mode_active - Get the active provisioning mode
+ * @pf: PF device file descriptor
+ * @choice: storage for the parsed modes, it owns the returned string
+ *
+ * Return: name of the active mode (auto, custom or the VGPU profile name),
+ * valid as long as @choice is. Asserts on failure.
+ */
+const char *xe_sriov_pf_provisioning_mode_active(int pf, struct igt_sysfs_choice *choice)
+{
+	const char *active;
+
+	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, choice), 0);
+	active = igt_sysfs_choice_selected(choice);
+	igt_assert(active);
+
+	return active;
+}
+
+/**
+ * xe_sriov_pf_vgpu_profile_exists - Check if the VGPU profile is available
+ * @pf: PF device file descriptor
+ * @name: profile name
+ *
+ * Return: true if @name is listed among available provisioning modes.
+ */
+bool xe_sriov_pf_vgpu_profile_exists(int pf, const char *name)
+{
+	struct igt_sysfs_choice choice;
+
+	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, &choice), 0);
+
+	return igt_sysfs_choice_find(&choice, name) >= 0;
+}
+
+/**
+ * __xe_sriov_pf_provisioning_mode_set - Select the provisioning mode or profile
+ * @pf: PF device file descriptor
+ * @mode: "auto", "custom" or the name of a VGPU profile
+ *
+ * Selecting a VGPU profile disables any enabled VFs (if not assigned) and
+ * enables the number of VFs defined by the profile, provisioned accordingly.
+ *
+ * Return: 0 on success, -errno otherwise.
+ */
+int __xe_sriov_pf_provisioning_mode_set(int pf, const char *mode)
+{
+	int dirfd, ret;
+	size_t len = strlen(mode);
+
+	dirfd = igt_debugfs_dir(pf);
+	igt_assert_fd(dirfd);
+	ret = igt_sysfs_write(dirfd, PROVISIONING_MODE, mode, len);
+	close(dirfd);
+
+	if (ret < 0)
+		return ret;
+
+	return ret == (int)len ? 0 : -EIO;
+}
+
+/**
+ * xe_sriov_pf_provisioning_mode_set - Select the provisioning mode or profile
+ * @pf: PF device file descriptor
+ * @mode: "auto", "custom" or the name of a VGPU profile
+ *
+ * A throwing version of __xe_sriov_pf_provisioning_mode_set().
+ */
+void xe_sriov_pf_provisioning_mode_set(int pf, const char *mode)
+{
+	int ret = __xe_sriov_pf_provisioning_mode_set(pf, mode);
+
+	igt_assert_f(!ret, "Failed to select provisioning mode '%s' (%s)\n",
+		     mode, strerror(-ret));
+}
diff --git a/lib/xe/xe_sriov_vgpu_profiles.h b/lib/xe/xe_sriov_vgpu_profiles.h
new file mode 100644
index 000000000..adb1ac3ac
--- /dev/null
+++ b/lib/xe/xe_sriov_vgpu_profiles.h
@@ -0,0 +1,38 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef __XE_SRIOV_VGPU_PROFILES_H__
+#define __XE_SRIOV_VGPU_PROFILES_H__
+
+#include <stdbool.h>
+#include <stddef.h>
+
+/* Provisioning modes always available, VGPU profile names are the other ones */
+#define XE_SRIOV_PF_MODE_AUTO	"auto"
+#define XE_SRIOV_PF_MODE_CUSTOM	"custom"
+
+struct igt_sysfs_choice;
+struct xe_vgpu_blob;
+
+bool xe_sriov_pf_vgpu_profiles_supported(int pf);
+
+int __xe_sriov_pf_vgpu_profiles_import(int pf, const void *buf, size_t len, bool replace);
+int __xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
+					    bool replace);
+void xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
+					   bool replace);
+int __xe_sriov_pf_vgpu_profiles_delete_all(int pf);
+void xe_sriov_pf_vgpu_profiles_delete_all(int pf);
+
+char *xe_sriov_pf_vgpu_profiles_info(int pf);
+int xe_sriov_pf_vgpu_profiles_count(int pf);
+bool xe_sriov_pf_vgpu_profile_exists(int pf, const char *name);
+
+int __xe_sriov_pf_provisioning_mode_read(int pf, struct igt_sysfs_choice *choice);
+const char *xe_sriov_pf_provisioning_mode_active(int pf, struct igt_sysfs_choice *choice);
+int __xe_sriov_pf_provisioning_mode_set(int pf, const char *mode);
+void xe_sriov_pf_provisioning_mode_set(int pf, const char *mode);
+
+#endif /* __XE_SRIOV_VGPU_PROFILES_H__ */
-- 
2.53.0

