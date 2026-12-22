Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BA9606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 11:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jEUMDOId
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0641410EB2B;
	Tue, 22 Dec 2026 11:01:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD72110EADB
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 10:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797936902; x=1829472902;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=g5DwsfQGAD0cA6GpM8QBszHlu01X6naWNvz4BJmtMcQ=;
 b=jEUMDOIdFxyi8PAs0swbAUzaJw2cLBe6854wHIs/mMj2fwIGbFnzE+M/
 Uaz95bU5onRZ2PLOE5JsinYmavAEHf9uhH76lbZeKB8hlS2CJxJMlrwGI
 mnwc0C3vixpSSlEZGzG42H9elmaZ/c+hkAe5C5QdYqG7RQ8QUPpv9qHyd
 1V3fvJZvcWi10nSEr+tvcBtG3qeb1kbCEN7/XSgHHVj/dhRFz9RnfbtOz
 kYMjv8M8MMnG3nOQYFfVbU24xDdeeJA3PIkPY1xI48BOgRpJMEBZZRnY4
 swCfLQo4QQ9I3Fg+axSLUtLeARZocQRVnsN8BMSeZHsh3yOnnR7noMY/n w==;
X-CSE-ConnectionGUID: B70YoiwjRyWbc4JdLFCUjQ==
X-CSE-MsgGUID: scD7vmrdTeOTDxbVlcJIjA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6940628"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6940628"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:55:02 -0800
X-CSE-ConnectionGUID: mGarKnO8Q4Cz7lIuqIinOg==
X-CSE-MsgGUID: gjlc03F+TiiC2CdRmghrmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19340084"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:55:00 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t 5/9] tests/intel/xe_sriov_vgpu_profiles: Add invalid
 blobs and limits tests
Date: Tue, 22 Dec 2026 11:54:30 +0100
Message-ID: <20261222105434.1358881-6-marcin.bernatowicz@linux.intel.com>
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

Add negative tests for the VGPU profiles import, to verify that the
driver rejects invalid blobs, and that the import is all or nothing:
no profile from the rejected blob is imported and the
already available profiles are kept, both when appending and when
replacing.

The import-invalid-blob subtest is table driven and covers, among
others, a missing or unsupported blob version, reserved or malformed
profile names, missing required KLVs, out of range values, duplicated
KLVs, invalid device IDs and descriptions, truncated, odd sized and
oversized blobs.

Add also tests of the empty blobs and of the limit of the number of
profiles that can be available at the same time.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 tests/intel/xe_sriov_vgpu_profiles.c | 298 +++++++++++++++++++++++++++
 1 file changed, 298 insertions(+)

diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
index b3a12182c..b965c550c 100644
--- a/tests/intel/xe_sriov_vgpu_profiles.c
+++ b/tests/intel/xe_sriov_vgpu_profiles.c
@@ -411,6 +411,284 @@ static void import_max_name_length(int pf)
 	assert_profiles(pf, names, ARRAY_SIZE(names));
 }
 
+/**
+ * SUBTEST: import-empty-blobs
+ * Description: Verify behavior of empty blobs and blobs with only version
+ */
+static void import_empty_blobs(int pf)
+{
+	const char * const keep[] = { KEEP_PROFILE };
+	struct xe_vgpu_blob blob;
+
+	reset_state(pf);
+	import_simple(pf, false, keep, ARRAY_SIZE(keep));
+
+	/* nothing to append */
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import(pf, NULL, 0, false), 0);
+	assert_profiles(pf, keep, ARRAY_SIZE(keep));
+
+	/* only the version: no profiles, nothing to append */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), 0);
+	assert_profiles(pf, keep, ARRAY_SIZE(keep));
+
+	/* but non-empty blob without applicable profile can't delete existing ones */
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -ENOENT);
+	assert_profiles(pf, keep, ARRAY_SIZE(keep));
+	xe_vgpu_blob_fini(&blob);
+}
+
+/*
+ * Expected errno of the import, or ERR_ANY if it only has to fail. The exact error
+ * is checked where it has a well defined meaning, not for every validation done by
+ * the driver.
+ */
+#define ERR_ANY		INT_MAX
+
+enum special_blob {
+	SPECIAL_NONE,
+	SPECIAL_NO_VERSION,
+	SPECIAL_MAJOR_2,
+	SPECIAL_DUP_PROFILE,
+	SPECIAL_GOOD_THEN_BAD,
+	SPECIAL_TRUNCATED,
+	SPECIAL_ODD_SIZE,
+	SPECIAL_OVERSIZE,
+};
+
+enum tweak {
+	TWEAK_NONE,
+	TWEAK_ZERO_VFS,
+	TWEAK_TOO_MANY_VFS,
+	TWEAK_ZERO_GGTT,
+	TWEAK_ZERO_CTXS,
+	TWEAK_ZERO_VRAM,
+	TWEAK_VF_PRIO_HIGH,
+	TWEAK_PF_PRIO_INVALID,
+	TWEAK_DESC_NON_PRINTABLE,
+	TWEAK_DESC_TOO_LONG,
+};
+
+struct invalid_blob {
+	const char *test;
+	int err;
+	const char *name;
+	unsigned int flaws;
+	enum tweak tweak;
+	enum special_blob special;
+	bool needs_vram;
+};
+
+static const struct invalid_blob invalid_blobs[] = {
+	{ "no-version",		-EPROTO,	"igt_bad", .special = SPECIAL_NO_VERSION },
+	{ "unsupported-major",	-EPROTONOSUPPORT, "igt_bad", .special = SPECIAL_MAJOR_2 },
+	{ "duplicated-profile",	-EEXIST,	"igt_bad", .special = SPECIAL_DUP_PROFILE },
+	{ "valid-then-invalid",	ERR_ANY,	"igt_bad", .special = SPECIAL_GOOD_THEN_BAD },
+	{ "truncated",		ERR_ANY,	"igt_bad", .special = SPECIAL_TRUNCATED },
+	{ "odd-size",		-EINVAL,	"igt_bad", .special = SPECIAL_ODD_SIZE },
+	{ "oversize",		-EFBIG,		"igt_bad", .special = SPECIAL_OVERSIZE },
+	{ "reserved-name-auto",	ERR_ANY,	XE_SRIOV_PF_MODE_AUTO },
+	{ "reserved-name-custom", ERR_ANY,	XE_SRIOV_PF_MODE_CUSTOM },
+	{ "reserved-name-profile", ERR_ANY,	"profile" },
+	{ "name-with-space",	ERR_ANY,	"has space" },
+	{ "name-with-dash",	ERR_ANY,	"a-b" },
+	{ "name-not-ascii",	ERR_ANY,	"caf\xc3\xa9" },
+	{ "name-empty",		ERR_ANY,	"" },
+	{ "name-16-chars",	-ENAMETOOLONG,	"A234567890123456" },
+	{ "name-too-long",	-ENAMETOOLONG,	"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" },
+	{ "missing-name",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_NAME },
+	{ "missing-devids",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_DEVIDS },
+	{ "missing-num-vfs",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_NUM_VFS },
+	{ "missing-pf-config",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_PF_CONFIG },
+	{ "missing-vf-config",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_VF_CONFIG },
+	{ "missing-vf-exec-quantum", -ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_VF_EQ },
+	{ "missing-vf-contexts", -ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_VF_CTXS },
+	{ "missing-vf-vram",	-ENOKEY,	"igt_bad", XE_VGPU_FLAW_OMIT_VF_VRAM,
+	  .needs_vram = true },
+	{ "zero-num-vfs",	-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_VFS },
+	{ "too-many-vfs",	-ERANGE,	"igt_bad", .tweak = TWEAK_TOO_MANY_VFS },
+	{ "zero-ggtt",		-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_GGTT },
+	{ "zero-contexts",	-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_CTXS },
+	{ "zero-vram",		-ERANGE,	"igt_bad", .tweak = TWEAK_ZERO_VRAM,
+	  .needs_vram = true },
+	{ "vf-priority-high",	-ERANGE,	"igt_bad", .tweak = TWEAK_VF_PRIO_HIGH },
+	{ "pf-priority-invalid", -ERANGE,	"igt_bad", .tweak = TWEAK_PF_PRIO_INVALID },
+	{ "duplicated-name-klv", ERR_ANY,	"igt_bad", XE_VGPU_FLAW_DUP_NAME },
+	{ "duplicated-vf-klv",	ERR_ANY,	"igt_bad", XE_VGPU_FLAW_DUP_VF_EQ },
+	{ "devid-reserved-bits", ERR_ANY,	"igt_bad", XE_VGPU_FLAW_DEVID_MBZ },
+	{ "desc-non-printable",	ERR_ANY,	"igt_bad", .tweak = TWEAK_DESC_NON_PRINTABLE },
+	{ "desc-too-long",	ERR_ANY,	"igt_bad", .tweak = TWEAK_DESC_TOO_LONG },
+};
+
+static void apply_tweak(struct xe_vgpu_profile_def *def, enum tweak tweak)
+{
+	static char long_desc[XE_VGPU_KLV_DESC_MAX_CHARS + 2];
+
+	switch (tweak) {
+	case TWEAK_NONE:
+		break;
+	case TWEAK_ZERO_VFS:
+		def->num_vfs = 0;
+		break;
+	case TWEAK_TOO_MANY_VFS:
+		/* more than any device can support, not just more than max_vfs */
+		def->num_vfs = UINT16_MAX;
+		break;
+	case TWEAK_ZERO_GGTT:
+		def->vf.ggtt_size = 0;
+		break;
+	case TWEAK_ZERO_CTXS:
+		def->vf.num_ctxs = 0;
+		break;
+	case TWEAK_ZERO_VRAM:
+		def->vf.vram_size = 0;
+		break;
+	case TWEAK_VF_PRIO_HIGH:
+		def->vf.priority = XE_SRIOV_SCHED_PRIORITY_HIGH;
+		break;
+	case TWEAK_PF_PRIO_INVALID:
+		def->pf.priority = XE_SRIOV_SCHED_PRIORITY_HIGH + 1;
+		break;
+	case TWEAK_DESC_NON_PRINTABLE:
+		def->desc = "bad\x01 description";
+		break;
+	case TWEAK_DESC_TOO_LONG:
+		memset(long_desc, 'd', sizeof(long_desc) - 1);
+		def->desc = long_desc;
+		break;
+	}
+}
+
+static void build_invalid_blob(struct xe_vgpu_blob *blob, const struct invalid_blob *c)
+{
+	const uint8_t major = c->special == SPECIAL_MAJOR_2 ? 2 : XE_VGPU_BLOB_VERSION_MAJOR;
+	struct xe_vgpu_profile_def def;
+
+	init_def(&def, c->name, 1);
+	apply_tweak(&def, c->tweak);
+
+	xe_vgpu_blob_init(blob);
+	if (c->special != SPECIAL_NO_VERSION)
+		xe_vgpu_blob_add_version(blob, major, XE_VGPU_BLOB_VERSION_MINOR);
+
+	switch (c->special) {
+	case SPECIAL_GOOD_THEN_BAD:
+		/* the second profile is invalid: reserved name */
+		add_simple_profile(blob, "igt_good", 1);
+		def.name = XE_SRIOV_PF_MODE_AUTO;
+		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
+		break;
+	case SPECIAL_DUP_PROFILE:
+		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
+		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
+		break;
+	case SPECIAL_TRUNCATED:
+		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
+		blob->len -= 2;
+		break;
+	case SPECIAL_OVERSIZE: {
+		uint32_t zero[256] = {};
+
+		while (xe_vgpu_blob_size(blob) <= XE_VGPU_BLOB_MAX_SIZE)
+			xe_vgpu_blob_add_dwords(blob, zero, ARRAY_SIZE(zero));
+		break;
+	}
+	default:
+		xe_vgpu_blob_add_profile_flawed(blob, &def, c->flaws);
+		break;
+	}
+}
+
+static int import_invalid(int pf, const struct invalid_blob *c, bool replace)
+{
+	struct xe_vgpu_blob blob;
+	size_t size;
+	int ret;
+
+	build_invalid_blob(&blob, c);
+	size = xe_vgpu_blob_size(&blob);
+	/* not a multiple of dword */
+	if (c->special == SPECIAL_ODD_SIZE)
+		size -= 2;
+	ret = __xe_sriov_pf_vgpu_profiles_import(pf, blob.dw, size, replace);
+	xe_vgpu_blob_fini(&blob);
+
+	return ret;
+}
+
+/**
+ * SUBTEST: import-invalid-blob
+ * Description: Verify that malformed or invalid blobs are rejected with
+ *		expected error and without any change to available VGPU profiles
+ */
+static void import_invalid_blob(int pf, const struct invalid_blob *c)
+{
+	const char * const keep[] = { KEEP_PROFILE };
+
+	for (int replace = 0; replace <= 1; replace++) {
+		int ret;
+
+		reset_state(pf);
+		import_simple(pf, false, keep, ARRAY_SIZE(keep));
+
+		ret = import_invalid(pf, c, replace);
+		igt_debug("%s: %s -> %d (%s)\n", c->test, replace ? "replace" : "append", ret,
+			  ret ? strerror(abs(ret)) : "success");
+		if (c->err == ERR_ANY)
+			igt_assert_f(ret < 0, "import unexpectedly succeeded\n");
+		else
+			igt_assert_eq(ret, c->err);
+
+		/* all or nothing */
+		assert_profiles(pf, keep, ARRAY_SIZE(keep));
+	}
+}
+
+/**
+ * SUBTEST: import-profiles-limit
+ * Description: Verify that the number of VGPU profiles is limited
+ */
+static void import_profiles_limit(int pf)
+{
+	struct xe_vgpu_blob blob;
+	char names[XE_VGPU_PROFILES_MAX + 1][16];
+	const char *ptrs[XE_VGPU_PROFILES_MAX + 1];
+
+	for (unsigned int i = 0; i <= XE_VGPU_PROFILES_MAX; i++) {
+		snprintf(names[i], sizeof(names[i]), "igt_p%u", i);
+		ptrs[i] = names[i];
+	}
+
+	reset_state(pf);
+
+	/* the maximum number in the single blob */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	for (unsigned int i = 0; i < XE_VGPU_PROFILES_MAX; i++)
+		add_simple_profile(&blob, names[i], 1);
+	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
+	xe_vgpu_blob_fini(&blob);
+	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
+
+	/* one more, appended */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	add_simple_profile(&blob, names[XE_VGPU_PROFILES_MAX], 1);
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), -ENOSPC);
+	xe_vgpu_blob_fini(&blob);
+	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
+
+	/* too many in the single blob, replacing */
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	for (unsigned int i = 0; i <= XE_VGPU_PROFILES_MAX; i++)
+		add_simple_profile(&blob, names[i], 1);
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -ENOSPC);
+	xe_vgpu_blob_fini(&blob);
+	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
+}
+
 int igt_main()
 {
 	bool autoprobe;
@@ -475,6 +753,26 @@ int igt_main()
 	igt_subtest("import-max-name-length")
 		import_max_name_length(pf);
 
+	igt_describe("Verify behavior of empty blobs and blobs with only version");
+	igt_subtest("import-empty-blobs")
+		import_empty_blobs(pf);
+
+	igt_describe("Verify that malformed or invalid blobs are rejected with expected error and "
+		     "without any change to available VGPU profiles");
+	igt_subtest_with_dynamic("import-invalid-blob") {
+		for (unsigned int i = 0; i < ARRAY_SIZE(invalid_blobs); i++) {
+			if (invalid_blobs[i].needs_vram && !xe_has_vram(pf))
+				continue;
+
+			igt_dynamic(invalid_blobs[i].test)
+				import_invalid_blob(pf, &invalid_blobs[i]);
+		}
+	}
+
+	igt_describe("Verify that the number of VGPU profiles is limited");
+	igt_subtest("import-profiles-limit")
+		import_profiles_limit(pf);
+
 	igt_fixture() {
 		restore_defaults(pf);
 		if (autoprobe)
-- 
2.53.0

