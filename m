Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73168606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OlRpppsr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B80B10F7E9;
	Tue, 29 Dec 2026 16:29:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EF4C10F7DC
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 16:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798561207; x=1830097207;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sxt7EKhwrBVLjPol38zKUtHShBScmdpak9qNfCjmkvs=;
 b=OlRpppsrXhomEENcIvv3efPNvyFgWbBpbrsEHcyVHcUfCwHxConzbcfl
 Zzfj02jZzNMJ4wB1jCQHfgl/To9NpjlJI7sGnTq3XtaQifP++W9hHkIZ7
 n+seTiI5HH2xnky3o9VqvMtXM6IdM9KBM5oeew8aSusFRuunBl0PsPtaZ
 spc2TCeVRg265qXSn8ODrLrbmAVVwIDGtCdL16koxIPNpFhAaEoV9KDIS
 wslunai55ExiyMbvSy1jC/jEnXCoz2/QWM8Ix6qpFvhJszTT92lNR2c+l
 FtV4OhujIkrLQcEupu6TWD0HAgl03nLuZR2i8sjo/2ORlYvfOzR9od7La g==;
X-CSE-ConnectionGUID: 10BkvyRITeKwk8csOvvS9w==
X-CSE-MsgGUID: TPws0GcxRl+TD5xJ1r7qkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7532785"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7532785"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:20:06 -0800
X-CSE-ConnectionGUID: NIhAhCpATvCXMoImOHxnbQ==
X-CSE-MsgGUID: G/ZW2YizSMKCw6x2tgaQhw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20358139"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:20:04 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t v2 8/9] tests/intel/xe_sriov_vgpu_profiles: Add profile
 selection failure tests
Date: Tue, 29 Dec 2026 17:19:18 +0100
Message-ID: <20261229161920.209569-9-marcin.bernatowicz@linux.intel.com>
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

Add tests for the failures of the VGPU profile selection that can only
be detected when the VFs are provisioned:

 - a profile that needs more GGTT, VRAM, contexts or doorbells than the
   device has is rejected and doesn't leave any partial configuration,
   so the auto-provisioning still works
 - a profile that passes the size checks, but can't be allocated for all
   its VFs, is rejected and the resources allocated for some of the VFs
   are released
 - a profile that fails while VFs are enabled using another profile
   leaves the auto mode, without VFs and without any resources
 - a profile can't be selected while enabling VFs is locked down

The oversize profiles are valid from the blob point of view, and are
imported successfully.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
v2:
  - Lockdown test: close the fd before asserting, expect -EPERM (Piotr)
  - Add select-profile-failing-allocation and
    select-failing-profile-over-active-profile (Piotr)
---
 tests/intel/xe_sriov_vgpu_profiles.c | 214 +++++++++++++++++++++++++++
 1 file changed, 214 insertions(+)

diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
index b2743b96a..f24e3b052 100644
--- a/tests/intel/xe_sriov_vgpu_profiles.c
+++ b/tests/intel/xe_sriov_vgpu_profiles.c
@@ -1437,6 +1437,186 @@ static void profile_enable_disable_cycles(int pf)
 	}
 }
 
+/**
+ * SUBTEST: select-oversize-profile
+ * Description: Verify that VGPU profile requiring more resources than
+ *		available is rejected when selected, and leaves clean state
+ */
+static void select_oversize_profile(int pf, enum xe_sriov_shared_res res)
+{
+	struct xe_vgpu_profile_def def;
+	struct xe_vgpu_profile_def good;
+	const char *name = "igt_oversize";
+	int ret, expected;
+
+	reset_state(pf);
+
+	init_provision_def(pf, &good, PROFILE_1VF, 1, false);
+	init_def(&def, name, 1);
+	def.vf.ggtt_size = good.vf.ggtt_size;
+	def.vf.vram_size = good.vf.vram_size;
+	def.vf.num_ctxs = good.vf.num_ctxs;
+	def.vf.num_dbs = good.vf.num_dbs;
+	/* the driver checks GGTT and VRAM sizes upfront, other resources fail later */
+	expected = ERR_ANY;
+	switch (res) {
+	case XE_SRIOV_SHARED_RES_GGTT:
+		def.vf.ggtt_size = 4ull * SZ_1G;
+		expected = -E2BIG;
+		break;
+	case XE_SRIOV_SHARED_RES_LMEM:
+		def.vf.vram_size = (uint64_t)SZ_1G << 20; /* 1 PiB */
+		expected = -E2BIG;
+		break;
+	case XE_SRIOV_SHARED_RES_CONTEXTS:
+		def.vf.num_ctxs = UINT32_MAX;
+		break;
+	case XE_SRIOV_SHARED_RES_DOORBELLS:
+		def.vf.num_dbs = UINT32_MAX;
+		break;
+	}
+	import_def(pf, &def, 1);
+
+	ret = __xe_sriov_pf_provisioning_mode_set(pf, name);
+	if (expected == ERR_ANY)
+		igt_assert_lt(ret, 0);
+	else
+		igt_assert_eq(ret, expected);
+	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
+	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+	igt_assert(xe_sriov_pf_vgpu_profile_exists(pf, name));
+
+	/* no leftovers, auto-provisioning still works */
+	igt_sriov_enable_vfs(pf, 1);
+	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 1);
+	igt_sriov_disable_vfs(pf);
+}
+
+/* VFs configuration of the failed profile selection must be released */
+static void assert_nothing_provisioned(int pf)
+{
+	struct xe_sriov_provisioned_range *ranges;
+	enum xe_sriov_shared_res res;
+	unsigned int gt;
+
+	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
+	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+	xe_for_each_gt(pf, gt)
+		xe_sriov_for_each_provisionable_shared_res(res, pf, gt)
+			igt_assert_eq(xe_sriov_pf_debugfs_read_check_ranges(pf, res, gt, &ranges,
+									    0), 0);
+}
+
+/*
+ * The driver rejects upfront profiles with the VF GGTT size over GUC_GGTT_TOP
+ * divided by the number of VFs, see pf_check_profile_sizes().
+ */
+#define GUC_GGTT_TOP	0xFEE00000ull
+
+/**
+ * SUBTEST: select-profile-failing-allocation
+ * Description: Verify that VGPU profile with sizes that pass the upfront check,
+ *		but can't be allocated for all VFs, is rejected and that the
+ *		resources allocated for some of the VFs are released
+ */
+static void select_profile_failing_allocation(int pf)
+{
+	struct xe_vgpu_profile_def def;
+	const char *name = "igt_nofit";
+	int ret;
+
+	igt_require(igt_sriov_get_total_vfs(pf) >= 2);
+	reset_state(pf);
+
+	/* the PF uses part of the GGTT, so each of 2 VFs can't get the half of all of it */
+	init_provision_def(pf, &def, name, 2, false);
+	def.vf.ggtt_size = GUC_GGTT_TOP / 2;
+	import_def(pf, &def, 1);
+
+	ret = __xe_sriov_pf_provisioning_mode_set(pf, name);
+	igt_debug("selecting %s: %d (%s)\n", name, ret, ret ? strerror(abs(ret)) : "success");
+	igt_assert_lt(ret, 0);
+	/* this must come from the allocation, not from the upfront check */
+	igt_assert_neq(ret, -E2BIG);
+	assert_nothing_provisioned(pf);
+	igt_assert(xe_sriov_pf_vgpu_profile_exists(pf, name));
+
+	/* auto-provisioning still works */
+	igt_sriov_enable_vfs(pf, 2);
+	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 2);
+	igt_sriov_disable_vfs(pf);
+}
+
+/**
+ * SUBTEST: select-failing-profile-over-active-profile
+ * Description: Verify that failing to select VGPU profile while VFs are enabled
+ *		using another one leaves the auto mode, without VFs and without
+ *		any resources provisioned
+ */
+static void select_failing_profile_over_active_profile(int pf)
+{
+	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI, "igt_oversize" };
+	struct xe_vgpu_profile_def defs[2], bad;
+	struct xe_vgpu_blob blob;
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	init_def(&bad, names[2], 1);
+	bad.vf.ggtt_size = 4ull * SZ_1G;
+	xe_vgpu_blob_add_profile(&blob, &bad);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
+	xe_vgpu_blob_fini(&blob);
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
+	assert_profile_applied(pf, &defs[1]);
+
+	/* running VFs are disabled first, so there is no way back to the previous profile */
+	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, names[2]), -E2BIG);
+	assert_nothing_provisioned(pf);
+	assert_profile_released(pf, &defs[1]);
+	assert_profiles(pf, names, ARRAY_SIZE(names));
+}
+
+/**
+ * SUBTEST: select-refused-during-lockdown
+ * Description: Verify that VGPU profile can't be selected while VFs enabling
+ *		is locked down
+ */
+static void select_refused_during_lockdown(int pf)
+{
+	struct xe_vgpu_profile_def defs[2];
+	int dirfd, fd, ret, num_vfs;
+
+	igt_require(igt_debugfs_exists(pf, "sriov/lockdown_vfs_enabling", O_RDONLY));
+
+	reset_state(pf);
+	init_two_profiles(pf, defs);
+
+	dirfd = igt_debugfs_dir(pf);
+	igt_assert_fd(dirfd);
+	/* the lockdown lasts as long as the file is open */
+	fd = openat(dirfd, "sriov/lockdown_vfs_enabling", O_RDONLY);
+	close(dirfd);
+	igt_assert_fd(fd);
+
+	ret = __xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
+	num_vfs = igt_sriov_get_enabled_vfs(pf);
+	/* close it before any assert, as the lockdown would affect all other subtests */
+	close(fd);
+
+	igt_assert_eq(ret, -EPERM);
+	igt_assert_eq(num_vfs, 0);
+	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+
+	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
+	assert_profile_applied(pf, &defs[0]);
+	igt_sriov_disable_vfs(pf);
+}
+
 static bool extended_scope;
 
 static int opts_handler(int opt, int opt_index, void *data)
@@ -1642,6 +1822,40 @@ int igt_main_args("", long_opts, help_str, opts_handler, NULL)
 	igt_subtest("profile-enable-disable-cycles")
 		profile_enable_disable_cycles(pf);
 
+	igt_describe("Verify that VGPU profile requiring more resources than available is "
+		     "rejected when selected, and leaves clean state");
+	igt_subtest_with_dynamic("select-oversize-profile") {
+		enum xe_sriov_shared_res res;
+		unsigned int done = 0, gt;
+
+		/* provisionable depends on the GT, but we want each resource just once */
+		xe_for_each_gt(pf, gt) {
+			xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
+				if (done & BIT(res))
+					continue;
+				done |= BIT(res);
+
+				igt_dynamic(xe_sriov_shared_res_to_string(res))
+					select_oversize_profile(pf, res);
+			}
+		}
+	}
+
+	igt_describe("Verify that VGPU profile with sizes that can't be allocated for all VFs is "
+		     "rejected, and that resources allocated for some of VFs are released");
+	igt_subtest("select-profile-failing-allocation")
+		select_profile_failing_allocation(pf);
+
+	igt_describe("Verify that failing to select VGPU profile while VFs are enabled using "
+		     "another one leaves the auto mode without VFs and without any resources "
+		     "provisioned");
+	igt_subtest("select-failing-profile-over-active-profile")
+		select_failing_profile_over_active_profile(pf);
+
+	igt_describe("Verify that VGPU profile can't be selected while VFs enabling is locked down");
+	igt_subtest("select-refused-during-lockdown")
+		select_refused_during_lockdown(pf);
+
 	igt_fixture() {
 		restore_defaults(pf);
 		if (autoprobe)
-- 
2.53.0

