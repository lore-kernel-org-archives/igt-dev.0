Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6C3606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UEAE2y+n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02EED10F7FF;
	Tue, 29 Dec 2026 16:28:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3D3310F7DB
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 16:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798561196; x=1830097196;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+TIxhvR5uZQHMx7sjVuizCavZW/u0jM4Hjqd64wEHKI=;
 b=UEAE2y+n81S7kFXbEJZNFq+qJT2ZKWmPP2kjIfTXNdf/cBUxWsuxEmCC
 DKERUS/ZfAkYJJP1Jws8WDVonBweVcxf4qyaF6iiWNx4jHrfjTrP6sUOu
 Fb5nhPiAZuJAYo59Rexd0qpeZ1Q3H4nLrWwvA6eZhY2NZlCOM2OUqDcS+
 SUYzUBIfV6BHyaxreKu14OU9q8x/s+rg5BroAZpUHGriIiKa3aeQNuf4q
 Rdt3mlwE+tPBr6oONZlOtGE7TkEAteC/Ak6873SMIR2z8F2lHkEEDTb5t
 HR9wRxPeyD6E3BWONrps9wjoy8nlyLKQ0sKPGEsPRdyvqSKf2Xn7a7dp+ Q==;
X-CSE-ConnectionGUID: HgMNkt8rSheQ6uqlveWxaw==
X-CSE-MsgGUID: xd6ltfGdS7OexYWMb+epmg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7407924"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7407924"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:56 -0800
X-CSE-ConnectionGUID: ZcjwaY/URyCQogTMgrLg3A==
X-CSE-MsgGUID: jnk7I1ekT/eODOrD90fKng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="22226812"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:54 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t v2 6/9] tests/intel/xe_sriov_vgpu_profiles: Add VGPU
 profile provisioning test
Date: Tue, 29 Dec 2026 17:19:16 +0100
Message-ID: <20261229161920.209569-7-marcin.bernatowicz@linux.intel.com>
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

Add a test that selects a VGPU profile using the provisioning_mode
attribute and verifies that the VFs are enabled and provisioned as
defined by the profile: the number of VFs, contexts, doorbells, GGTT and
VRAM sizes, and the execution quantum, preemption timeout and scheduling
priority of the VFs and of the PF. After VFs are disabled the test
verifies that the resources are released, the PF and VFs scheduling
parameters are back to defaults, the mode is back to auto, and that the
profile is still available.

The profile sizes are not hardcoded but derived from what the
auto-provisioning assigns to each VF, to be valid on any platform, also
with many tiles. The test is run for 1 VF, for all the VFs and for a
random number of VFs in between, and for each number of VFs with
--extended. Profiles for more than 1 VF also use non-default scheduling
parameters, including the high PF priority.

Add also a test that probes the VF provisioned using a profile, and
compares the resources that it reports with the ones from the profile.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
v2:
  - Compute VRAM from the smallest per-tile quota times the tile count
    (Piotr)
  - Set PF priority to high in the distinct profile; always check doorbells
  - Check VF EQ/PT and priority after release
  - Add provision-profile-vf-probe (Piotr)
---
 tests/intel/xe_sriov_vgpu_profiles.c | 311 ++++++++++++++++++++++++++-
 1 file changed, 310 insertions(+), 1 deletion(-)

diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
index 4907fadc2..ab424c6ad 100644
--- a/tests/intel/xe_sriov_vgpu_profiles.c
+++ b/tests/intel/xe_sriov_vgpu_profiles.c
@@ -822,7 +822,285 @@ static void import_profiles_limit(int pf)
 	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
 }
 
-int igt_main()
+struct vgpu_sizes {
+	uint64_t ggtt;
+	uint64_t vram;
+	uint32_t ctxs;
+	uint32_t dbs;
+};
+
+/*
+ * Profile sizes that are valid on any platform: take what the auto-provisioning
+ * gives to each of @num_vfs VFs.
+ */
+static void get_valid_sizes(int pf, unsigned int num_vfs, struct vgpu_sizes *sizes)
+{
+	uint64_t vram_tile = 0;
+	unsigned int gt;
+
+	restore_defaults(pf);
+	*sizes = (struct vgpu_sizes) { .ctxs = UINT32_MAX, .dbs = UINT32_MAX };
+
+	igt_sriov_enable_vfs(pf, num_vfs);
+	xe_for_each_gt(pf, gt) {
+		uint64_t q;
+
+		q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_CONTEXTS, 1, gt);
+		sizes->ctxs = min_t(uint64_t, sizes->ctxs, q);
+		q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_DOORBELLS, 1, gt);
+		sizes->dbs = min_t(uint64_t, sizes->dbs, q);
+
+		if (xe_sriov_is_shared_res_provisionable(pf, XE_SRIOV_SHARED_RES_GGTT, gt)) {
+			q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_GGTT, 1, gt);
+			sizes->ggtt = sizes->ggtt ? min(sizes->ggtt, q) : q;
+		}
+		if (xe_sriov_is_shared_res_provisionable(pf, XE_SRIOV_SHARED_RES_LMEM, gt)) {
+			q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_LMEM, 1, gt);
+			vram_tile = vram_tile ? min(vram_tile, q) : q;
+		}
+	}
+	/*
+	 * The driver splits the profile VRAM size evenly between tiles, but the
+	 * auto-provisioning doesn't give the same to each of them, as the PF uses
+	 * more on some tiles. Use the smallest quota, which is also aligned.
+	 */
+	sizes->vram = vram_tile * xe_tiles_count(pf);
+	igt_sriov_disable_vfs(pf);
+	restore_defaults(pf);
+
+	igt_debug("%u VFs: ggtt=%" PRIu64 " vram=%" PRIu64 " ctxs=%u dbs=%u\n",
+		  num_vfs, sizes->ggtt, sizes->vram, sizes->ctxs, sizes->dbs);
+	igt_require(sizes->ggtt && sizes->ctxs);
+}
+
+static void init_provision_def(int pf, struct xe_vgpu_profile_def *def, const char *name,
+			       unsigned int num_vfs, bool distinct_pf_and_prio)
+{
+	struct vgpu_sizes sizes;
+
+	get_valid_sizes(pf, num_vfs, &sizes);
+	init_def(def, name, num_vfs);
+	def->vf.ggtt_size = sizes.ggtt;
+	def->vf.vram_size = sizes.vram;
+	def->vf.num_ctxs = sizes.ctxs;
+	def->vf.num_dbs = sizes.dbs;
+	if (distinct_pf_and_prio) {
+		def->pf.eq = 20;
+		def->pf.pt = 20000;
+		def->vf.eq = 10;
+		def->vf.pt = 10000;
+		def->vf.priority = XE_SRIOV_SCHED_PRIORITY_NORMAL;
+		/* only the PF can use the high priority, and it is applied after the VFs */
+		def->pf.priority = XE_SRIOV_SCHED_PRIORITY_HIGH;
+	}
+}
+
+static void import_def(int pf, const struct xe_vgpu_profile_def *defs, unsigned int n)
+{
+	struct xe_vgpu_blob blob;
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	for (unsigned int i = 0; i < n; i++)
+		xe_vgpu_blob_add_profile(&blob, &defs[i]);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
+	xe_vgpu_blob_fini(&blob);
+}
+
+static void assert_sched_priority(int pf, unsigned int vf_num, enum xe_sriov_sched_priority want)
+{
+	unsigned int mask;
+
+	if (!xe_sriov_admin_is_present(pf))
+		return;
+
+	igt_assert_eq(xe_sriov_admin_get_sched_priority(pf, vf_num, &mask), want);
+}
+
+static void assert_quota(int pf, enum xe_sriov_shared_res res, unsigned int vf,
+			 unsigned int gt, uint64_t expected)
+{
+	igt_assert_eq_u64(xe_sriov_pf_get_provisioned_quota(pf, res, vf, gt), expected);
+}
+
+/* the quota of the shared resource that VF gets when the profile is applied */
+static uint64_t profile_quota(int pf, const struct xe_vgpu_profile_def *def,
+			      enum xe_sriov_shared_res res)
+{
+	switch (res) {
+	case XE_SRIOV_SHARED_RES_CONTEXTS:
+		return def->vf.num_ctxs;
+	case XE_SRIOV_SHARED_RES_DOORBELLS:
+		return def->vf.num_dbs;
+	case XE_SRIOV_SHARED_RES_GGTT:
+		return def->vf.ggtt_size;
+	case XE_SRIOV_SHARED_RES_LMEM:
+		/*
+		 * The profile VRAM size is the total size, split between tiles.
+		 * The driver rounds it up to the multiple of the number of tiles
+		 * and the LMTT alignment, so this relies on sizes taken from the
+		 * quotas that are already aligned, see get_valid_sizes().
+		 */
+		return def->vf.vram_size / xe_tiles_count(pf);
+	}
+
+	igt_assert(0);
+	return 0;
+}
+
+static void assert_profile_applied(int pf, const struct xe_vgpu_profile_def *def)
+{
+	enum xe_sriov_shared_res res;
+	unsigned int gt;
+
+	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), def->num_vfs);
+	assert_mode(pf, def->name);
+
+	xe_for_each_gt(pf, gt) {
+		igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, 0, gt), def->pf.eq);
+		igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, 0, gt), def->pf.pt);
+	}
+	assert_sched_priority(pf, 0, def->pf.priority);
+
+	for_each_sriov_enabled_vf(pf, vf) {
+		xe_for_each_gt(pf, gt) {
+			xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
+				assert_quota(pf, res, vf, gt, profile_quota(pf, def, res));
+			}
+			igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, vf, gt), def->vf.eq);
+			igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, vf, gt), def->vf.pt);
+		}
+		assert_sched_priority(pf, vf, def->vf.priority);
+	}
+}
+
+static void assert_profile_released(int pf, const struct xe_vgpu_profile_def *def)
+{
+	struct xe_sriov_provisioned_range *ranges;
+	enum xe_sriov_shared_res res;
+	unsigned int gt;
+
+	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
+	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+	/* VGPU profiles are kept, only VFs configuration goes away */
+	igt_assert(xe_sriov_pf_vgpu_profile_exists(pf, def->name));
+
+	xe_for_each_gt(pf, gt) {
+		xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
+			igt_assert_eq(xe_sriov_pf_debugfs_read_check_ranges(pf, res, gt,
+									    &ranges, 0), 0);
+		}
+		/* PF scheduling parameters are back to defaults */
+		igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, 0, gt), 0);
+		igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, 0, gt), 0);
+	}
+	assert_sched_priority(pf, 0, XE_SRIOV_SCHED_PRIORITY_LOW);
+
+	/* and so are the VFs ones */
+	for (unsigned int vf = 1; vf <= def->num_vfs; vf++) {
+		xe_for_each_gt(pf, gt) {
+			igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, vf, gt), 0);
+			igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, vf, gt), 0);
+		}
+		assert_sched_priority(pf, vf, XE_SRIOV_SCHED_PRIORITY_LOW);
+	}
+}
+
+/**
+ * SUBTEST: provision-profile
+ * Description: Verify that selecting a VGPU profile enables VFs provisioned
+ *		as defined by the profile, and that disabling VFs releases them
+ */
+static void provision_profile(int pf, unsigned int num_vfs)
+{
+	struct xe_vgpu_profile_def def;
+	char name[XE_VGPU_KLV_NAME_MAX_CHARS + 1];
+
+	reset_state(pf);
+
+	snprintf(name, sizeof(name), "igt_vgpu_%u", num_vfs);
+	/* profiles for many VFs also use non-default PF and VFs scheduling parameters */
+	init_provision_def(pf, &def, name, num_vfs, num_vfs > 1);
+	import_def(pf, &def, 1);
+	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
+
+	xe_sriov_pf_provisioning_mode_set(pf, def.name);
+	assert_profile_applied(pf, &def);
+
+	igt_sriov_disable_vfs(pf);
+	assert_profile_released(pf, &def);
+}
+
+/**
+ * SUBTEST: provision-profile-vf-probe
+ * Description: Verify that VF provisioned using a VGPU profile can be probed
+ *		by the driver, and that it sees the resources defined by the profile
+ */
+static void profile_vf_probe(int pf)
+{
+	struct xe_vgpu_profile_def def;
+	enum xe_sriov_shared_res res;
+	unsigned int gt;
+	int vf_fd, fails = 0;
+
+	reset_state(pf);
+
+	init_provision_def(pf, &def, "igt_vgpu_probe", 1, true);
+	import_def(pf, &def, 1);
+	xe_sriov_pf_provisioning_mode_set(pf, def.name);
+	assert_profile_applied(pf, &def);
+
+	/* VFs can be bound only if autoprobe is enabled, but that is not needed in other tests */
+	igt_sriov_enable_driver_autoprobe(pf);
+	igt_sriov_bind_vf_drm_driver(pf, 1);
+	vf_fd = igt_sriov_open_vf_drm_device(pf, 1);
+	igt_assert_fd(vf_fd);
+
+	xe_for_each_gt(pf, gt) {
+		xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
+			uint64_t queried = xe_sriov_vf_debugfs_get_selfconfig(vf_fd, res, gt);
+			uint64_t expected = profile_quota(pf, &def, res);
+
+			if (igt_debug_on_f(queried != expected,
+					   "%s selfconfig %" PRIu64 " expected %" PRIu64 " on gt%u\n",
+					   xe_sriov_shared_res_to_string(res), queried,
+					   expected, gt))
+				fails++;
+		}
+	}
+
+	/* the open VF would block disabling VFs, so check the results later */
+	close(vf_fd);
+	igt_sriov_disable_vfs(pf);
+	igt_sriov_disable_driver_autoprobe(pf);
+	igt_fail_on_f(fails, "VF selfconfig doesn't match the VGPU profile\n");
+	assert_profile_released(pf, &def);
+}
+
+static bool extended_scope;
+
+static int opts_handler(int opt, int opt_index, void *data)
+{
+	switch (opt) {
+	case 'e':
+		extended_scope = true;
+		break;
+	default:
+		return IGT_OPT_HANDLER_ERROR;
+	}
+
+	return IGT_OPT_HANDLER_SUCCESS;
+}
+
+static const struct option long_opts[] = {
+	{ .name = "extended", .has_arg = false, .val = 'e', },
+	{}
+};
+
+static const char help_str[] =
+	"  --extended\tRun the extended test scope\n";
+
+int igt_main_args("", long_opts, help_str, opts_handler, NULL)
 {
 	struct igt_sysfs_choice choice;
 	bool autoprobe;
@@ -921,6 +1199,37 @@ int igt_main()
 	igt_subtest("import-profiles-limit")
 		import_profiles_limit(pf);
 
+	igt_describe("Verify that selecting a VGPU profile enables VFs provisioned as defined by the "
+		     "profile, and that disabling VFs releases them");
+	igt_subtest_with_dynamic("provision-profile") {
+		unsigned int total_vfs = igt_sriov_get_total_vfs(pf);
+
+		if (extended_scope) {
+			for_each_sriov_num_vfs(pf, num_vfs)
+				igt_dynamic_f("numvfs-%u", num_vfs)
+					provision_profile(pf, num_vfs);
+		} else {
+			/* the smallest and the biggest number of VFs, and one in between */
+			igt_dynamic("numvfs-1")
+				provision_profile(pf, 1);
+
+			if (total_vfs > 1)
+				igt_dynamic("numvfs-all")
+					provision_profile(pf, total_vfs);
+
+			for_random_sriov_vf_in_range(pf, 2, total_vfs - 1, num_vfs)
+				igt_dynamic("numvfs-random") {
+					igt_debug("numvfs=%u\n", num_vfs);
+					provision_profile(pf, num_vfs);
+				}
+		}
+	}
+
+	igt_describe("Verify that VF provisioned using a VGPU profile can be probed by the driver, "
+		     "and that it sees the resources defined by the profile");
+	igt_subtest("provision-profile-vf-probe")
+		profile_vf_probe(pf);
+
 	igt_fixture() {
 		restore_defaults(pf);
 		if (autoprobe)
-- 
2.53.0

