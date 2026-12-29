Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5922F606A508
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eRyrZnKA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DBA810EBCD;
	Tue, 29 Dec 2026 16:23:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DDD310F7DB
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 16:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798561186; x=1830097186;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=BishO/8djgM6ZYZ/8qafTrXUMwSSsz8ULqYPb4lXf4M=;
 b=eRyrZnKAg4bt5FahP7bF0K2KpCZciyXm7IyZsBVX7U8pmC1NPMOWErYL
 501imMVw7xSolsregSdEVccZV3VIZqrd8rtDqTTVTALviEgy4wYkaUw/f
 Iz5nEFiStbB/+U2YzO6gqjmutXfX4b2R492ZTVFWVyPRlfNse+sMDjxGA
 0oNyYSdXAQpP9V0pDYsW9coSoqvrkr7MN2hgHxu1EwBLhBsQD5574WTea
 fuZoZKn5eoiFIrnEQMPfF4ao3LLewRmRxPmhBao2ixfMeoiJduwID+KGg
 HO0VspK9um01VlOQH3+/n+/Y2yMKmaNWVqb7ph7Wcx15EM6grNyVD517j w==;
X-CSE-ConnectionGUID: V+V/EYptS5mstYSIPB3eww==
X-CSE-MsgGUID: k3xnQXNsTgWcvzYvMUdpDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7407915"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7407915"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:46 -0800
X-CSE-ConnectionGUID: zzu5uv41Q6KbH1bNF6JanQ==
X-CSE-MsgGUID: wupnYiY7SueTJTqKmYe2Jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="22226794"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:44 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t v2 4/9] tests/intel/xe_sriov_vgpu_profiles: Add VGPU
 profiles import tests
Date: Tue, 29 Dec 2026 17:19:14 +0100
Message-ID: <20261229161920.209569-5-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new test for the Xe PF VGPU profiles, starting with the import of
valid profiles using the profiles_import debugfs attribute.

The tests build the blobs using the xe_sriov_vgpu_blob helpers and check
the result using the profiles_info and provisioning_mode attributes:

 - import-basic: valid profiles are imported and listed
 - import-append: profiles are appended, duplicates are rejected
 - import-replace: profiles can replace the available ones
 - import-delete-all: profiles can be deleted, using an empty file or
   a single newline, as written by echo
 - import-other-device-skipped: profiles for other devices are skipped
   and can't replace profiles of this device
 - import-multiple-sections: concatenated blobs with different minor
   versions
 - import-unknown-klv-ignored: unknown KLVs are ignored
 - import-multiple-writes: a blob written in many steps is imported
   as a whole, when the file is closed
 - import-shared-file: if the open file is shared by many descriptors,
   the profiles are imported when the last one is closed
 - import-multiple-devids, import-optional-fields (with all KLVs that
   the driver doesn't require omitted) and import-max-name-length:
   corner cases of the profile definition

The tests replace and delete VGPU profiles, so they are skipped if any
profile is already available on the device, or if the custom
provisioning mode is active, as it would be lost. VFs drivers autoprobe
is disabled for the test duration.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
v2:
  - Require the auto provisioning mode in the fixture, drop the redundant
    restore_auto_provisioning call (Piotr)
  - Make import-optional-fields omit all optional KLVs and check zero values
    (Piotr)
  - Add import-multiple-writes and import-shared-file (Piotr)
---
 tests/intel/xe_sriov_vgpu_profiles.c | 586 +++++++++++++++++++++++++++
 tests/meson.build                    |   1 +
 2 files changed, 587 insertions(+)
 create mode 100644 tests/intel/xe_sriov_vgpu_profiles.c

diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
new file mode 100644
index 000000000..d985fac48
--- /dev/null
+++ b/tests/intel/xe_sriov_vgpu_profiles.c
@@ -0,0 +1,586 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <fcntl.h>
+#include <limits.h>
+#include <stdio.h>
+#include <string.h>
+
+#include "igt.h"
+#include "igt_debugfs.h"
+#include "igt_sriov_device.h"
+#include "igt_sysfs.h"
+#include "igt_sysfs_choice.h"
+#include "intel_chipset.h"
+#include "xe/xe_query.h"
+#include "xe/xe_sriov_admin.h"
+#include "xe/xe_sriov_debugfs.h"
+#include "xe/xe_sriov_provisioning.h"
+#include "xe/xe_sriov_vgpu_blob.h"
+#include "xe/xe_sriov_vgpu_profiles.h"
+
+/**
+ * TEST: xe_sriov_vgpu_profiles
+ * Category: Core
+ * Mega feature: SR-IOV
+ * Sub-category: provisioning
+ * Functionality: VGPU profiles
+ * Description: Examine behavior of the SR-IOV VGPU profiles imported by the PF
+ *		driver using a binary blob and used to provision VFs.
+ *		Note that these tests are skipped if any VGPU profile is already
+ *		available on the tested device, as they would delete it, or if
+ *		the custom provisioning mode is active, as they would reset it.
+ * Run type: FULL
+ */
+
+IGT_TEST_DESCRIPTION("Xe tests for SR-IOV VGPU profiles");
+
+#define PROFILE_1VF	"igt_vgpu_1"
+#define PROFILE_MULTI	"igt_vgpu_multi"
+#define KEEP_PROFILE	"igt_vgpu_keep"
+
+static uint16_t pf_devid;
+static const uint16_t other_devids[] = { 0x1234, 0x5678 };
+
+static void init_def(struct xe_vgpu_profile_def *def, const char *name, uint32_t num_vfs)
+{
+	*def = (struct xe_vgpu_profile_def) {
+		.name = name,
+		.desc = "IGT test profile",
+		.devids = &pf_devid,
+		.num_devids = 1,
+		.num_vfs = num_vfs,
+		.vf = {
+			.eq = 20,
+			.pt = 20000,
+			.ggtt_size = SZ_64M,
+			.vram_size = SZ_256M,
+			.num_ctxs = 256,
+			.num_dbs = 8,
+		},
+	};
+}
+
+static void add_simple_profile(struct xe_vgpu_blob *blob, const char *name, uint32_t num_vfs)
+{
+	struct xe_vgpu_profile_def def;
+
+	init_def(&def, name, num_vfs);
+	xe_vgpu_blob_add_profile(blob, &def);
+}
+
+static void import_simple(int pf, bool replace, const char * const *names, unsigned int n)
+{
+	struct xe_vgpu_blob blob;
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	for (unsigned int i = 0; i < n; i++)
+		add_simple_profile(&blob, names[i], 1);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, replace);
+	xe_vgpu_blob_fini(&blob);
+}
+
+/* verify the available profiles are exactly @names, in the same order */
+static void assert_profiles(int pf, const char * const *names, unsigned int n)
+{
+	struct igt_sysfs_choice choice;
+
+	igt_assert_eq(xe_sriov_pf_vgpu_profiles_count(pf), n);
+	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, &choice), 0);
+	igt_assert_eq(choice.num_tokens, n + 2);
+	igt_assert_f(!strcmp(choice.tokens[0], XE_SRIOV_PF_MODE_AUTO),
+		     "'%s'\n", choice.tokens[0]);
+	igt_assert_f(!strcmp(choice.tokens[1], XE_SRIOV_PF_MODE_CUSTOM),
+		     "'%s'\n", choice.tokens[1]);
+	for (unsigned int i = 0; i < n; i++)
+		igt_assert_f(!strcmp(choice.tokens[i + 2], names[i]),
+			     "profile #%u is '%s', expected '%s'\n",
+			     i, choice.tokens[i + 2], names[i]);
+}
+
+static void assert_mode(int pf, const char *expected)
+{
+	struct igt_sysfs_choice choice;
+	const char *active = xe_sriov_pf_provisioning_mode_active(pf, &choice);
+
+	igt_assert_f(!strcmp(active, expected), "active mode '%s', expected '%s'\n",
+		     active, expected);
+}
+
+static void restore_defaults(int pf)
+{
+	igt_sriov_disable_vfs(pf);
+	/* VFs are gone, so this can't fail, but the mode may be already auto */
+	__xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO);
+	__xe_sriov_pf_vgpu_profiles_delete_all(pf);
+}
+
+static void exit_cleanup(int pf, int sig, void *data)
+{
+	/* VFs are already disabled by the SR-IOV exit handler */
+	__xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO);
+	__xe_sriov_pf_vgpu_profiles_delete_all(pf);
+}
+
+static void reset_state(int pf)
+{
+	restore_defaults(pf);
+	assert_profiles(pf, NULL, 0);
+	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+}
+
+/**
+ * SUBTEST: import-basic
+ * Description: Verify that valid VGPU profiles can be imported and are listed
+ */
+static void import_basic(int pf)
+{
+	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
+	/* don't assume more than 1 VF is available, limited by platform or max_vfs */
+	uint32_t vfs_2nd = min(2u, igt_sriov_get_total_vfs(pf));
+	struct xe_vgpu_blob blob;
+	char devid[16], vfs[32];
+	char *info;
+
+	reset_state(pf);
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	add_simple_profile(&blob, PROFILE_1VF, 1);
+	add_simple_profile(&blob, PROFILE_MULTI, vfs_2nd);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
+	xe_vgpu_blob_fini(&blob);
+
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+
+	info = xe_sriov_pf_vgpu_profiles_info(pf);
+	igt_debug("%s\n", info);
+	snprintf(devid, sizeof(devid), "%#06x", pf_devid);
+	igt_assert(strstr(info, "Name: " PROFILE_1VF));
+	igt_assert(strstr(info, "Name: " PROFILE_MULTI));
+	snprintf(vfs, sizeof(vfs), "Number of VFs: %u", vfs_2nd);
+	igt_assert_f(strstr(info, vfs), "'%s' not found\n", vfs);
+	igt_assert(strstr(info, "Description: IGT test profile"));
+	igt_assert_f(strstr(info, devid), "device id %s not found\n", devid);
+	free(info);
+}
+
+/**
+ * SUBTEST: import-append
+ * Description: Verify that imported VGPU profiles are appended to the already
+ *		available ones, and that duplicated names are rejected
+ */
+static void import_append(int pf)
+{
+	const char * const first[] = { PROFILE_1VF };
+	const char * const both[] = { PROFILE_1VF, PROFILE_MULTI };
+	struct xe_vgpu_blob blob;
+
+	reset_state(pf);
+
+	import_simple(pf, false, first, ARRAY_SIZE(first));
+	assert_profiles(pf, first, ARRAY_SIZE(first));
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	add_simple_profile(&blob, PROFILE_MULTI, 1);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
+	xe_vgpu_blob_fini(&blob);
+	assert_profiles(pf, both, ARRAY_SIZE(both));
+
+	/* duplicated name: whole blob rejected, nothing changes */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	add_simple_profile(&blob, "igt_new", 1);
+	add_simple_profile(&blob, PROFILE_1VF, 1);
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), -EEXIST);
+	xe_vgpu_blob_fini(&blob);
+	assert_profiles(pf, both, ARRAY_SIZE(both));
+}
+
+/**
+ * SUBTEST: import-replace
+ * Description: Verify that imported VGPU profiles can replace all available ones
+ */
+static void import_replace(int pf)
+{
+	const char * const old[] = { PROFILE_1VF, PROFILE_MULTI };
+	const char * const new[] = { "igt_new_a", "igt_new_b", PROFILE_1VF };
+
+	reset_state(pf);
+
+	import_simple(pf, false, old, ARRAY_SIZE(old));
+	assert_profiles(pf, old, ARRAY_SIZE(old));
+
+	/* the same name as already available is fine when replacing */
+	import_simple(pf, true, new, ARRAY_SIZE(new));
+	assert_profiles(pf, new, ARRAY_SIZE(new));
+}
+
+/**
+ * SUBTEST: import-delete-all
+ * Description: Verify that all VGPU profiles can be deleted
+ */
+static void import_delete_all(int pf)
+{
+	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
+
+	reset_state(pf);
+
+	/* nothing to delete */
+	xe_sriov_pf_vgpu_profiles_delete_all(pf);
+	assert_profiles(pf, NULL, 0);
+
+	import_simple(pf, false, names, ARRAY_SIZE(names));
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+	xe_sriov_pf_vgpu_profiles_delete_all(pf);
+	assert_profiles(pf, NULL, 0);
+
+	/* a single newline works too, as it is what 'echo > file' writes */
+	import_simple(pf, false, names, ARRAY_SIZE(names));
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import(pf, "\n", 1, true), 0);
+	assert_profiles(pf, NULL, 0);
+}
+
+/**
+ * SUBTEST: import-other-device-skipped
+ * Description: Verify that VGPU profiles for other devices are skipped, and
+ *		that they can't replace profiles of this device
+ */
+static void import_other_device_skipped(int pf)
+{
+	const char * const keep[] = { KEEP_PROFILE };
+	const char * const mixed[] = { KEEP_PROFILE, "igt_ours" };
+	struct xe_vgpu_profile_def def;
+	struct xe_vgpu_blob blob;
+
+	reset_state(pf);
+	import_simple(pf, false, keep, ARRAY_SIZE(keep));
+
+	/* only profile for other device: nothing to import, but it is not an error */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	init_def(&def, "igt_other", 1);
+	def.devids = other_devids;
+	def.num_devids = ARRAY_SIZE(other_devids);
+	xe_vgpu_blob_add_profile(&blob, &def);
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), 0);
+	assert_profiles(pf, keep, ARRAY_SIZE(keep));
+
+	/* but it can't be used to replace (delete) our profiles by mistake */
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -ENOENT);
+	assert_profiles(pf, keep, ARRAY_SIZE(keep));
+	xe_vgpu_blob_fini(&blob);
+
+	/* mixed: only applicable profiles are imported */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	init_def(&def, "igt_other", 1);
+	def.devids = other_devids;
+	def.num_devids = ARRAY_SIZE(other_devids);
+	xe_vgpu_blob_add_profile(&blob, &def);
+	add_simple_profile(&blob, "igt_ours", 1);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
+	xe_vgpu_blob_fini(&blob);
+	assert_profiles(pf, mixed, ARRAY_SIZE(mixed));
+}
+
+/**
+ * SUBTEST: import-multiple-sections
+ * Description: Verify that a blob made of concatenated blobs with different
+ *		minor versions can be imported
+ */
+static void import_multiple_sections(int pf)
+{
+	const char * const names[] = { "igt_sec_a", "igt_sec_b" };
+	struct xe_vgpu_blob blob;
+
+	reset_state(pf);
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, 0);
+	add_simple_profile(&blob, names[0], 1);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, 7);
+	add_simple_profile(&blob, names[1], 1);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
+	xe_vgpu_blob_fini(&blob);
+
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+}
+
+/**
+ * SUBTEST: import-unknown-klv-ignored
+ * Description: Verify that unknown KLVs are ignored if the blob major version matches
+ */
+static void import_unknown_klv_ignored(int pf)
+{
+	const char * const names[] = { "igt_unknown" };
+	struct xe_vgpu_profile_def def;
+	struct xe_vgpu_blob blob;
+
+	reset_state(pf);
+
+	xe_vgpu_blob_init(&blob);
+	/* newer minor version */
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, 3);
+	init_def(&def, names[0], 1);
+	xe_vgpu_blob_add_profile_flawed(&blob, &def, XE_VGPU_FLAW_UNKNOWN_KLV);
+	/* and an unknown top level KLV */
+	xe_vgpu_blob_add_klv(&blob, 0xf0fe, (uint32_t[]){ 0xdeadbeef }, 1);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
+	xe_vgpu_blob_fini(&blob);
+
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+}
+
+/**
+ * SUBTEST: import-multiple-devids
+ * Description: Verify that profile applicable to many devices can be imported
+ */
+static void import_multiple_devids(int pf)
+{
+	const char * const names[] = { "igt_multi" };
+	const uint16_t devids[] = { 0x1234, pf_devid, 0x5678 };
+	struct xe_vgpu_profile_def def;
+	struct xe_vgpu_blob blob;
+
+	reset_state(pf);
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	init_def(&def, names[0], 1);
+	def.devids = devids;
+	def.num_devids = ARRAY_SIZE(devids);
+	xe_vgpu_blob_add_profile(&blob, &def);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
+	xe_vgpu_blob_fini(&blob);
+
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+}
+
+/**
+ * SUBTEST: import-optional-fields
+ * Description: Verify that optional VGPU profile KLVs can be omitted (the
+ *		description, the PF and VF scheduling priority, the VF number of
+ *		doorbells, and the VF VRAM size without VRAM), and that zero
+ *		execution quantum, preemption timeout and doorbells are accepted
+ */
+static void import_optional_fields(int pf)
+{
+	const char * const names[] = { "igt_optional" };
+	struct xe_vgpu_profile_def def;
+	struct xe_vgpu_blob blob;
+	char *info;
+
+	reset_state(pf);
+
+	/* all KLVs that the driver doesn't need are omitted */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	init_def(&def, names[0], 1);
+	def.desc = NULL;
+	def.omit = XE_VGPU_OMIT_OPTIONAL;
+	/* the VF VRAM size is required only if there is VRAM to share */
+	if (!xe_has_vram(pf))
+		def.omit |= XE_VGPU_OMIT_VF_VRAM;
+	xe_vgpu_blob_add_profile(&blob, &def);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
+	xe_vgpu_blob_fini(&blob);
+
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+	info = xe_sriov_pf_vgpu_profiles_info(pf);
+	igt_debug("%s\n", info);
+	igt_assert(strstr(info, "Description: (none)"));
+	free(info);
+
+	/* zero values of the other KLVs are valid too */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	init_def(&def, names[0], 1);
+	def.vf.eq = 0;
+	def.vf.pt = 0;
+	def.vf.num_dbs = 0;
+	xe_vgpu_blob_add_profile(&blob, &def);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
+	xe_vgpu_blob_fini(&blob);
+
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+}
+
+/**
+ * SUBTEST: import-max-name-length
+ * Description: Verify that the longest allowed VGPU profile name can be imported
+ */
+static void import_max_name_length(int pf)
+{
+	const char * const names[] = { "A23456789012345" };
+
+	igt_assert_eq(strlen(names[0]), XE_VGPU_KLV_NAME_MAX_CHARS);
+	reset_state(pf);
+
+	import_simple(pf, true, names, ARRAY_SIZE(names));
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+}
+
+/**
+ * SUBTEST: import-multiple-writes
+ * Description: Verify that a VGPU profiles blob written in many steps is
+ *		imported as a whole when the file is closed
+ */
+static void import_multiple_writes(int pf)
+{
+	const char * const names[] = { "igt_first", "igt_second" };
+	struct xe_vgpu_blob blob;
+	const uint8_t *data;
+	size_t size, chunk;
+	int fd;
+
+	reset_state(pf);
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	for (unsigned int i = 0; i < ARRAY_SIZE(names); i++)
+		add_simple_profile(&blob, names[i], 1);
+	data = (const uint8_t *)blob.dw;
+	size = xe_vgpu_blob_size(&blob);
+
+	/* split in the middle of KLVs, as the driver can't see the boundaries */
+	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, true);
+	igt_assert_fd(fd);
+	for (size_t pos = 0; pos < size; pos += chunk) {
+		chunk = min_t(size_t, 12, size - pos);
+		igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_write(fd, data + pos, chunk), 0);
+		/* nothing is imported until the file is closed */
+		assert_profiles(pf, NULL, 0);
+	}
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_close(fd), 0);
+	xe_vgpu_blob_fini(&blob);
+
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+}
+
+/**
+ * SUBTEST: import-shared-file
+ * Description: Verify that VGPU profiles are imported when the last file
+ *		descriptor of the open file is closed, and not earlier
+ */
+static void import_shared_file(int pf)
+{
+	const char * const names[] = { "igt_shared" };
+	struct xe_vgpu_blob blob;
+	int fd, dup_fd;
+
+	reset_state(pf);
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	add_simple_profile(&blob, names[0], 1);
+
+	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, false);
+	igt_assert_fd(fd);
+	dup_fd = dup(fd);
+	igt_assert_fd(dup_fd);
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_write(fd, blob.dw,
+							       xe_vgpu_blob_size(&blob)), 0);
+	xe_vgpu_blob_fini(&blob);
+
+	/* the file is still open, so the import must wait */
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_close(fd), 0);
+	assert_profiles(pf, NULL, 0);
+
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_close(dup_fd), 0);
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+}
+
+int igt_main()
+{
+	struct igt_sysfs_choice choice;
+	bool autoprobe;
+	int pf;
+
+	igt_fixture() {
+		pf = drm_open_driver(DRIVER_XE);
+		igt_require(igt_sriov_is_pf(pf));
+		igt_require(igt_sriov_get_enabled_vfs(pf) == 0);
+		igt_require(xe_sriov_pf_vgpu_profiles_supported(pf));
+		/* tests replace and delete all profiles, don't destroy existing ones */
+		igt_require_f(xe_sriov_pf_vgpu_profiles_count(pf) == 0,
+			      "VGPU profiles already imported\n");
+		/* ... and don't lose manual provisioning, as it is released on exit */
+		igt_require_f(!strcmp(xe_sriov_pf_provisioning_mode_active(pf, &choice),
+				      XE_SRIOV_PF_MODE_AUTO),
+			      "Not in the %s provisioning mode\n", XE_SRIOV_PF_MODE_AUTO);
+		pf_devid = intel_get_drm_devid(pf);
+		autoprobe = igt_sriov_is_driver_autoprobe_enabled(pf);
+		igt_sriov_install_exit_handler(pf, exit_cleanup, NULL);
+		/* we don't need VFs drivers, and they would only slow us down */
+		igt_sriov_disable_driver_autoprobe(pf);
+	}
+
+	igt_describe("Verify that valid VGPU profiles can be imported and are listed");
+	igt_subtest("import-basic")
+		import_basic(pf);
+
+	igt_describe("Verify that imported VGPU profiles are appended to the already available ones, "
+		     "and that duplicated names are rejected");
+	igt_subtest("import-append")
+		import_append(pf);
+
+	igt_describe("Verify that imported VGPU profiles can replace all available ones");
+	igt_subtest("import-replace")
+		import_replace(pf);
+
+	igt_describe("Verify that all VGPU profiles can be deleted");
+	igt_subtest("import-delete-all")
+		import_delete_all(pf);
+
+	igt_describe("Verify that VGPU profiles for other devices are skipped, and that they can't "
+		     "replace profiles of this device");
+	igt_subtest("import-other-device-skipped")
+		import_other_device_skipped(pf);
+
+	igt_describe("Verify that a blob made of concatenated blobs with different minor versions can "
+		     "be imported");
+	igt_subtest("import-multiple-sections")
+		import_multiple_sections(pf);
+
+	igt_describe("Verify that unknown KLVs are ignored if the blob major version matches");
+	igt_subtest("import-unknown-klv-ignored")
+		import_unknown_klv_ignored(pf);
+
+	igt_describe("Verify that profile applicable to many devices can be imported");
+	igt_subtest("import-multiple-devids")
+		import_multiple_devids(pf);
+
+	igt_describe("Verify that optional VGPU profile fields can be omitted, and that zero execution "
+		     "quantum and preemption timeout are accepted");
+	igt_subtest("import-optional-fields")
+		import_optional_fields(pf);
+
+	igt_describe("Verify that the longest allowed VGPU profile name can be imported");
+	igt_subtest("import-max-name-length")
+		import_max_name_length(pf);
+
+	igt_describe("Verify that a VGPU profiles blob written in many steps is imported as a "
+		     "whole when the file is closed");
+	igt_subtest("import-multiple-writes")
+		import_multiple_writes(pf);
+
+	igt_describe("Verify that VGPU profiles are imported when the last file descriptor of "
+		     "the open file is closed, and not earlier");
+	igt_subtest("import-shared-file")
+		import_shared_file(pf);
+
+	igt_fixture() {
+		restore_defaults(pf);
+		if (autoprobe)
+			igt_sriov_enable_driver_autoprobe(pf);
+		igt_sriov_clear_exit_handler();
+		drm_close_driver(pf);
+	}
+}
diff --git a/tests/meson.build b/tests/meson.build
index e45a958e7..5b2f8bb08 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -351,6 +351,7 @@ intel_xe_progs = [
 	'xe_sriov_ggtt',
 	'xe_sriov_mmio_regs',
 	'xe_sriov_vfio',
+	'xe_sriov_vgpu_profiles',
 	'xe_sriov_scheduling',
         'xe_survivability',
 	'xe_sriov_vram',
-- 
2.53.0

