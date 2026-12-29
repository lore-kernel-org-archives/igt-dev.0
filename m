Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A28C606A335
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nZq65b50
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6C5A10F315;
	Tue, 29 Dec 2026 16:24:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3829E10F7DB
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 16:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798561202; x=1830097202;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=d2SvprE67z3TeEK+VYm/l/uvrXtuWBaBXLzEmIDrAco=;
 b=nZq65b501Uz2JmnmNTac0Pev9xALV+F9CdAmNNuZsJVWZ8beeOhHwuKW
 e8NvMt6tngMzvwjwqwgMmBGqyFsUHWud2/QpD9vvXCkOB/GoOokermYCy
 ulUKB2ENRU7Ks1j2OJgUjRzZDwzkG8MwGgJLAli46UmTYdP+dsUEpG52J
 gp4zHn+jsEJu4qKswH7XEabsEnUeZPg9IdLKOHp8sZrt8+5QqE9z0eFha
 P71t1MWGAzLdnnatAaSiTx9OxdNhnuhAvLGM045C300gdgPJQPiCJeq3K
 Lo4RHyWInB8w0I33vScjsWoH7uUXJfVC65vkEfKxZp4fJLyDAJub8hQnD Q==;
X-CSE-ConnectionGUID: lXZXV/7zT/Gu9Bf1/g4f/w==
X-CSE-MsgGUID: Nf5d9ACvTx+6qfYPl8DG7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7532778"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7532778"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:20:01 -0800
X-CSE-ConnectionGUID: uDM+8eoyRAeChEojCsbdUQ==
X-CSE-MsgGUID: XKgzVj/6QOeqlMQoR7c/nA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20358067"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:59 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t v2 7/9] tests/intel/xe_sriov_vgpu_profiles: Add profile
 selection and lifecycle tests
Date: Tue, 29 Dec 2026 17:19:17 +0100
Message-ID: <20261229161920.209569-8-marcin.bernatowicz@linux.intel.com>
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

Add tests of the VGPU profile lifecycle and of the provisioning_mode
attribute handling:

 - a profile in use can't be replaced or deleted, but can be extended,
   also if the import was opened before the profile was selected
 - switching directly between profiles, selecting the same profile
   again, and selecting a profile over manually enabled VFs or in the
   custom mode, where it releases the resources provisioned manually
 - selecting unknown or malformed profile names is rejected without any
   impact on the current configuration
 - the auto mode and manual changes of the number of VFs are refused
   while VFs are enabled using a profile
 - the custom mode is accepted while VFs are enabled using a profile,
   after which the profile is not in use and the VFs resources are kept
   when the VFs are disabled
 - repeated profile enable/disable cycles

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
v2:
  - Add profile-in-use-after-import-open and
    custom-mode-while-profile-active (Piotr)
  - Re-select the same profile in switch-profile (Piotr)
  - Make select-from-custom-mode also check manual provisioning is released
    (Piotr)
---
 tests/intel/xe_sriov_vgpu_profiles.c | 412 +++++++++++++++++++++++++++
 1 file changed, 412 insertions(+)

diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
index ab424c6ad..b2743b96a 100644
--- a/tests/intel/xe_sriov_vgpu_profiles.c
+++ b/tests/intel/xe_sriov_vgpu_profiles.c
@@ -39,6 +39,8 @@ IGT_TEST_DESCRIPTION("Xe tests for SR-IOV VGPU profiles");
 
 #define PROFILE_1VF	"igt_vgpu_1"
 #define PROFILE_MULTI	"igt_vgpu_multi"
+/* each cycle takes a few seconds, keep the whole test below 20s */
+#define PROFILE_CYCLES	4
 #define KEEP_PROFILE	"igt_vgpu_keep"
 
 static uint16_t pf_devid;
@@ -1077,6 +1079,364 @@ static void profile_vf_probe(int pf)
 	assert_profile_released(pf, &def);
 }
 
+/*
+ * Import two different profiles, the second one for as many VFs as possible
+ * up to 2, so these tests also work if just 1 VF is available.
+ */
+static void init_two_profiles(int pf, struct xe_vgpu_profile_def defs[2])
+{
+	unsigned int num_vfs = min(2u, igt_sriov_get_total_vfs(pf));
+
+	init_provision_def(pf, &defs[0], PROFILE_1VF, 1, false);
+	init_provision_def(pf, &defs[1], PROFILE_MULTI, num_vfs, true);
+	import_def(pf, defs, 2);
+}
+
+/**
+ * SUBTEST: profile-in-use-protected
+ * Description: Verify that VGPU profile used by VFs can't be replaced or deleted
+ */
+static void profile_in_use_protected(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
+	const char * const more[] = { PROFILE_1VF, PROFILE_MULTI, "igt_more" };
+	struct xe_vgpu_blob blob;
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	assert_profile_applied(pf, &defs[1]);
+
+	/* can't replace nor delete */
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_delete_all(pf), -EBUSY);
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	add_simple_profile(&blob, "igt_other", 1);
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -EBUSY);
+	xe_vgpu_blob_fini(&blob);
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+	assert_profile_applied(pf, &defs[1]);
+
+	/* but adding new ones is fine */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	add_simple_profile(&blob, "igt_more", 1);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
+	xe_vgpu_blob_fini(&blob);
+	assert_profiles(pf, more, ARRAY_SIZE(more));
+	assert_profile_applied(pf, &defs[1]);
+
+	/* once VFs are gone, the profiles are free to go */
+	igt_sriov_disable_vfs(pf);
+	assert_profile_released(pf, &defs[1]);
+	xe_sriov_pf_vgpu_profiles_delete_all(pf);
+	assert_profiles(pf, NULL, 0);
+}
+
+/**
+ * SUBTEST: profile-in-use-after-import-open
+ * Description: Verify that VGPU profiles are not replaced nor deleted by the
+ *		import that was opened when no profile was in use, if one is
+ *		selected before the import is closed
+ */
+static void profile_in_use_after_import_open(int pf)
+{
+	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
+	struct xe_vgpu_profile_def defs[2];
+	int fd, ret, err;
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	/* nothing is in use yet, so the driver accepts the file opened to replace profiles */
+	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, true);
+	igt_assert_fd(fd);
+
+	/* the profile is used by the time it is closed, which would delete all profiles */
+	ret = __xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
+	err = __xe_sriov_pf_vgpu_profiles_import_close(fd);
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(err, -EBUSY);
+
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+	assert_profile_applied(pf, &defs[0]);
+
+	igt_sriov_disable_vfs(pf);
+	assert_profile_released(pf, &defs[0]);
+}
+
+/**
+ * SUBTEST: switch-profile
+ * Description: Verify that VFs can be reconfigured by selecting another VGPU
+ *		profile, including the one that is already selected
+ */
+static void switch_profile(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	assert_profile_applied(pf, &defs[1]);
+
+	/* VFs not assigned, so they are disabled and reconfigured */
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
+	assert_profile_applied(pf, &defs[0]);
+
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	assert_profile_applied(pf, &defs[1]);
+
+	/* the same profile again goes through the whole reconfiguration */
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	assert_profile_applied(pf, &defs[1]);
+
+	igt_sriov_disable_vfs(pf);
+	assert_profile_released(pf, &defs[1]);
+}
+
+/**
+ * SUBTEST: select-over-manual-vfs
+ * Description: Verify that VGPU profile can be selected over manually enabled VFs
+ */
+static void select_over_manual_vfs(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	igt_sriov_enable_vfs(pf, defs[1].num_vfs);
+	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
+	assert_profile_applied(pf, &defs[0]);
+
+	igt_sriov_disable_vfs(pf);
+	assert_profile_released(pf, &defs[0]);
+}
+
+/**
+ * SUBTEST: select-from-custom-mode
+ * Description: Verify that VGPU profile can be selected in the custom mode,
+ *		and that it releases the resources provisioned manually
+ */
+static void select_from_custom_mode(int pf)
+{
+	const char *attr = xe_sriov_shared_res_attr_name(XE_SRIOV_SHARED_RES_CONTEXTS, 1);
+	struct xe_vgpu_profile_def defs[2];
+	unsigned int last_vf = igt_sriov_get_total_vfs(pf);
+	unsigned int gt;
+	uint32_t ctxs;
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_CUSTOM);
+	assert_mode(pf, XE_SRIOV_PF_MODE_CUSTOM);
+
+	/*
+	 * Provision the last VF, which is not covered by the profile, if possible.
+	 * Read the quota directly, as the helpers expect that only enabled VFs are provisioned.
+	 */
+	xe_for_each_gt(pf, gt) {
+		igt_assert_eq(__xe_sriov_pf_debugfs_set_u32(pf, last_vf, gt, attr, 64), 0);
+		igt_assert_eq(__xe_sriov_pf_debugfs_get_u32(pf, last_vf, gt, attr, &ctxs), 0);
+		igt_assert_eq(ctxs, 64);
+	}
+
+	/* the helpers used to check the profile would notice leftovers in other VFs */
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	assert_profile_applied(pf, &defs[1]);
+	if (last_vf > defs[1].num_vfs)
+		xe_for_each_gt(pf, gt) {
+			igt_assert_eq(__xe_sriov_pf_debugfs_get_u32(pf, last_vf, gt, attr, &ctxs),
+				      0);
+			igt_assert_eq(ctxs, 0);
+		}
+
+	igt_sriov_disable_vfs(pf);
+	assert_profile_released(pf, &defs[1]);
+}
+
+/**
+ * SUBTEST: select-unknown-profile
+ * Description: Verify that selecting unknown profile is rejected, and that it
+ *		doesn't change the current configuration
+ */
+static void select_unknown_profile(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	/* nothing enabled yet */
+	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, "igt_unknown"), -EINVAL);
+	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
+
+	/* and the working configuration is not disturbed */
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	assert_profile_applied(pf, &defs[1]);
+	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, "igt_unknown"), -EINVAL);
+	assert_profile_applied(pf, &defs[1]);
+
+	igt_sriov_disable_vfs(pf);
+}
+
+/**
+ * SUBTEST: select-invalid-mode-names
+ * Description: Verify that invalid provisioning mode names are rejected
+ */
+static void select_invalid_mode_names(int pf)
+{
+	static const char * const invalid[] = {
+		"\n",
+		"igt_unknown",
+		"IGT_VGPU_1",		/* names are case sensitive */
+		PROFILE_1VF " ",
+		PROFILE_1VF "\n" PROFILE_MULTI,
+		"A234567890123456",	/* 16 characters */
+		"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
+		"profile",
+		"-",
+	};
+	struct xe_vgpu_profile_def defs[2];
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(invalid); i++) {
+		igt_debug("mode name: '%s'\n", invalid[i]);
+		igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, invalid[i]), -EINVAL);
+		assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+		igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
+	}
+
+	/* a name followed by a newline is fine, as echo adds it */
+	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF "\n"), 0);
+	assert_profile_applied(pf, &defs[0]);
+	igt_sriov_disable_vfs(pf);
+}
+
+/**
+ * SUBTEST: auto-mode-refused-while-profile-active
+ * Description: Verify that VGPU profile can't be dropped by switching to the
+ *		auto mode while VFs are enabled
+ */
+static void auto_mode_refused_while_profile_active(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO), -EBUSY);
+	assert_profile_applied(pf, &defs[1]);
+
+	igt_sriov_disable_vfs(pf);
+	assert_profile_released(pf, &defs[1]);
+}
+
+/**
+ * SUBTEST: custom-mode-while-profile-active
+ * Description: Verify that the custom mode can be selected while VFs are
+ *		enabled using VGPU profile, that the profile is then not in use,
+ *		and that VFs resources are kept when VFs are disabled
+ */
+static void custom_mode_while_profile_active(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+	struct xe_sriov_provisioned_range *ranges;
+	enum xe_sriov_shared_res res;
+	unsigned int gt;
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	assert_profile_applied(pf, &defs[1]);
+
+	/* unlike the auto mode, the custom mode is allowed while VFs are enabled */
+	xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_CUSTOM);
+	assert_mode(pf, XE_SRIOV_PF_MODE_CUSTOM);
+	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), defs[1].num_vfs);
+
+	/* the profile is not in use anymore, so profiles can be deleted */
+	xe_sriov_pf_vgpu_profiles_delete_all(pf);
+	assert_profiles(pf, NULL, 0);
+
+	/* VFs resources are not released in the custom mode ... */
+	igt_sriov_disable_vfs(pf);
+	assert_mode(pf, XE_SRIOV_PF_MODE_CUSTOM);
+	xe_for_each_gt(pf, gt)
+		xe_sriov_for_each_provisionable_shared_res(res, pf, gt)
+			igt_assert_eq(xe_sriov_pf_debugfs_read_check_ranges(pf, res, gt, &ranges,
+									    defs[1].num_vfs), 0);
+
+	/* ... but they are, when back to the auto mode */
+	xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO);
+	xe_for_each_gt(pf, gt)
+		xe_sriov_for_each_provisionable_shared_res(res, pf, gt)
+			igt_assert_eq(xe_sriov_pf_debugfs_read_check_ranges(pf, res, gt, &ranges,
+									    0), 0);
+}
+
+/**
+ * SUBTEST: numvfs-change-refused-while-profile-active
+ * Description: Verify that the number of VFs can't be changed manually while
+ *		VFs are enabled using VGPU profile
+ */
+static void numvfs_change_refused_while_profile_active(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+	int sysfs, ret;
+
+	/* changing the number of VFs to a different one needs at least 2 VFs */
+	igt_require(igt_sriov_get_total_vfs(pf) >= 2);
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+
+	sysfs = igt_sysfs_open(pf);
+	igt_assert_fd(sysfs);
+	ret = igt_sysfs_printf(sysfs, "device/sriov_numvfs", "%u", 1);
+	close(sysfs);
+	igt_assert_eq(ret, -EBUSY);
+	assert_profile_applied(pf, &defs[1]);
+
+	igt_sriov_disable_vfs(pf);
+	assert_profile_released(pf, &defs[1]);
+}
+
+/**
+ * SUBTEST: profile-enable-disable-cycles
+ * Description: Verify that VGPU profile can be repeatedly enabled and disabled
+ */
+static void profile_enable_disable_cycles(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	for (unsigned int i = 0; i < PROFILE_CYCLES; i++) {
+		xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+		assert_profile_applied(pf, &defs[1]);
+		igt_sriov_disable_vfs(pf);
+		assert_profile_released(pf, &defs[1]);
+
+		xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
+		assert_profile_applied(pf, &defs[0]);
+		igt_sriov_disable_vfs(pf);
+		assert_profile_released(pf, &defs[0]);
+	}
+}
+
 static bool extended_scope;
 
 static int opts_handler(int opt, int opt_index, void *data)
@@ -1230,6 +1590,58 @@ int igt_main_args("", long_opts, help_str, opts_handler, NULL)
 	igt_subtest("provision-profile-vf-probe")
 		profile_vf_probe(pf);
 
+	igt_describe("Verify that VGPU profile used by VFs can't be replaced or deleted");
+	igt_subtest("profile-in-use-protected")
+		profile_in_use_protected(pf);
+
+	igt_describe("Verify that VGPU profiles are not replaced nor deleted by the import opened "
+		     "when no profile was in use, if one is selected before it is closed");
+	igt_subtest("profile-in-use-after-import-open")
+		profile_in_use_after_import_open(pf);
+
+	igt_describe("Verify that VFs can be reconfigured by selecting another VGPU profile, "
+		     "including the one that is already selected");
+	igt_subtest("switch-profile")
+		switch_profile(pf);
+
+	igt_describe("Verify that VGPU profile can be selected over manually enabled VFs");
+	igt_subtest("select-over-manual-vfs")
+		select_over_manual_vfs(pf);
+
+	igt_describe("Verify that VGPU profile can be selected in the custom mode, and that it "
+		     "releases the resources provisioned manually");
+	igt_subtest("select-from-custom-mode")
+		select_from_custom_mode(pf);
+
+	igt_describe("Verify that selecting unknown profile is rejected, and that it doesn't change "
+		     "the current configuration");
+	igt_subtest("select-unknown-profile")
+		select_unknown_profile(pf);
+
+	igt_describe("Verify that invalid provisioning mode names are rejected");
+	igt_subtest("select-invalid-mode-names")
+		select_invalid_mode_names(pf);
+
+	igt_describe("Verify that VGPU profile can't be dropped by switching to the auto mode while "
+		     "VFs are enabled");
+	igt_subtest("auto-mode-refused-while-profile-active")
+		auto_mode_refused_while_profile_active(pf);
+
+	igt_describe("Verify that the custom mode can be selected while VFs are enabled using VGPU "
+		     "profile, that the profile is then not in use, and that VFs resources are kept "
+		     "when VFs are disabled");
+	igt_subtest("custom-mode-while-profile-active")
+		custom_mode_while_profile_active(pf);
+
+	igt_describe("Verify that the number of VFs can't be changed manually while VFs are enabled "
+		     "using VGPU profile");
+	igt_subtest("numvfs-change-refused-while-profile-active")
+		numvfs_change_refused_while_profile_active(pf);
+
+	igt_describe("Verify that VGPU profile can be repeatedly enabled and disabled");
+	igt_subtest("profile-enable-disable-cycles")
+		profile_enable_disable_cycles(pf);
+
 	igt_fixture() {
 		restore_defaults(pf);
 		if (autoprobe)
-- 
2.53.0

