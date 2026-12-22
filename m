Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921D7606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 11:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kPtnzkGA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 490A410E32E;
	Tue, 22 Dec 2026 11:03:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81F8210EADB
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 10:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797936911; x=1829472911;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4o0pqmjDycxVjaSn/li4DBTug4YzyD5H2pOUhq9igtU=;
 b=kPtnzkGAHVHD3TYDpgBrtbarKC4jSWH8pIqKDHhd8eCX55F5sqQpraaY
 +PymJjv3kjIn6zu6F7C/TKD4BPg5RYufHBGH2Ez6ePAaklPK/08/pXYG4
 iUUD+MuqU1boIYJUWnEj9/C14Y4e2VxjHGwZpNU1AqJTm9o6ew3jbVM5O
 eA1qntpgVNWy/0bq5bCVWFxRlejPizXSTzms9wNmv1bZwUdyUhHmhX61a
 PfPgiPMspDUU2vjZvJOysd6+pUrEPSJyMkB3T/0VLMGh1btp/2YPEEbE1
 4iByh3tztoT/1UAPrYwSfh/QFsj7jX9FZYX1QYWjvIjKnNt6hGSQQ1v6T Q==;
X-CSE-ConnectionGUID: LRagfXxHShSmKqcGPaRDJQ==
X-CSE-MsgGUID: 1PblTRTnTXGY1syYzCSNVw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6940630"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6940630"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:55:11 -0800
X-CSE-ConnectionGUID: yKjKSoHHTBqVhwOIpn+m9Q==
X-CSE-MsgGUID: jTNZUt1rRQ2kZk0XgosR9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19340100"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:55:09 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t 7/9] tests/intel/xe_sriov_vgpu_profiles: Add profile
 selection and lifecycle tests
Date: Tue, 22 Dec 2026 11:54:32 +0100
Message-ID: <20261222105434.1358881-8-marcin.bernatowicz@linux.intel.com>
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

Add tests of the VGPU profile lifecycle and of the provisioning_mode
attribute handling:

 - a profile in use can't be replaced or deleted, but can be extended
 - switching directly between profiles, and selecting a profile over
   manually enabled VFs or in the custom mode
 - selecting unknown or malformed profile names is rejected without any
   impact on the current configuration
 - the auto mode and manual changes of the number of VFs are refused
   while VFs are enabled using a profile
 - repeated profile enable/disable cycles

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 tests/intel/xe_sriov_vgpu_profiles.c | 296 +++++++++++++++++++++++++++
 1 file changed, 296 insertions(+)

diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
index 8fd122f9a..603738133 100644
--- a/tests/intel/xe_sriov_vgpu_profiles.c
+++ b/tests/intel/xe_sriov_vgpu_profiles.c
@@ -38,6 +38,8 @@ IGT_TEST_DESCRIPTION("Xe tests for SR-IOV VGPU profiles");
 
 #define PROFILE_1VF	"igt_vgpu_1"
 #define PROFILE_MULTI	"igt_vgpu_multi"
+/* each cycle takes a few seconds, keep the whole test below 20s */
+#define PROFILE_CYCLES	4
 #define KEEP_PROFILE	"igt_vgpu_keep"
 
 static uint16_t pf_devid;
@@ -877,6 +879,261 @@ static void provision_profile(int pf, unsigned int num_vfs)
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
+ * SUBTEST: switch-profile
+ * Description: Verify that VFs can be reconfigured by selecting another VGPU profile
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
+ * Description: Verify that VGPU profile can be selected in the custom mode
+ */
+static void select_from_custom_mode(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_CUSTOM);
+	assert_mode(pf, XE_SRIOV_PF_MODE_CUSTOM);
+
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	assert_profile_applied(pf, &defs[1]);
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
@@ -1010,6 +1267,45 @@ int igt_main_args("", long_opts, help_str, opts_handler, NULL)
 		}
 	}
 
+	igt_describe("Verify that VGPU profile used by VFs can't be replaced or deleted");
+	igt_subtest("profile-in-use-protected")
+		profile_in_use_protected(pf);
+
+	igt_describe("Verify that VFs can be reconfigured by selecting another VGPU profile");
+	igt_subtest("switch-profile")
+		switch_profile(pf);
+
+	igt_describe("Verify that VGPU profile can be selected over manually enabled VFs");
+	igt_subtest("select-over-manual-vfs")
+		select_over_manual_vfs(pf);
+
+	igt_describe("Verify that VGPU profile can be selected in the custom mode");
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

