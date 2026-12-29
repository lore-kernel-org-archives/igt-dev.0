Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82F0606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FLk/55od
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D29C10F7E9;
	Tue, 29 Dec 2026 16:27:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFC8B10F7DC
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 16:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798561191; x=1830097191;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TtVT9Yq5UjxBQ8ayA92sGjSb7ScnHDUkMkIki1iJ4EA=;
 b=FLk/55odNzxEFDeavPyZpkqFqQt+fMIc+NL9WkjOddHy3s5Zmdgc2xBq
 CDMpa1IB+o5jJe9po3xQzyvU/Czn8rFycFQaAwZ3XeZdmKIP5/Gdjj3s3
 xgffJNPTmiyAU1vYbIAbHvk997XYszR/P5uGNe/AtPy7NlxQgnt65Shw5
 iQj6tOcsMFI7pzbYiEh9zPuVSDms6S3m4w8nzVMU8H2hbK2NvS6vYZuEb
 Znp18hhKodmJ+c4njA+jj5n/Zjooh+nJG1EmSWBIxkQ29/vCEAnVwOgCp
 4k0G1iuh2z0oV3kv/Qf1hnw1km+X0ITj+cGQ4AVjFvo00TUBLLiBjHawD A==;
X-CSE-ConnectionGUID: 2FpYoQ5pRqK7jeP0Qgfg1w==
X-CSE-MsgGUID: bnj4ZT4wTfS9J8qjVbViGw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7407919"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7407919"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:51 -0800
X-CSE-ConnectionGUID: WYke6wvvTduH4VXg6zvg8w==
X-CSE-MsgGUID: 5785nDl1RY6rAz2MFzY6Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="22226808"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:49 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t v2 5/9] tests/intel/xe_sriov_vgpu_profiles: Add invalid
 blobs and limits tests
Date: Tue, 29 Dec 2026 17:19:15 +0100
Message-ID: <20261229161920.209569-6-marcin.bernatowicz@linux.intel.com>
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

Add negative tests for the VGPU profiles import, to verify that the
driver rejects invalid blobs, and that the import is all or nothing:
no profile from the rejected blob is imported and the already available
profiles are kept, both when appending and when replacing.

The import-invalid-blob subtest is table driven and covers, among
others, a missing or unsupported blob version, reserved or malformed
profile names, every required KLV missing, out of range values,
duplicated KLVs, invalid device IDs and descriptions, truncated, odd
sized and oversized blobs, and a blob that goes over the size limit
with the second write, after valid data was already written. The
longest name and description that fit in the KLV are checked without
the terminating NUL, to reach the validation that follows the KLV
decoding. The cases that depend on the device having VRAM are not run
on integrated devices.

Add also tests of the empty blobs and of the limit of the number of
profiles that can be available at the same time.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
v2:
  - Use the omit mask; add missing-pf-exec-quantum,
    missing-pf-preempt-timeout, missing-vf-preempt-timeout and
    missing-vf-ggtt (Piotr)
  - Make name-16-chars expect -ENOTNAM, add desc-too-long and desc-256-chars
    (-EILSEQ) using blobs without NUL (Piotr)
  - Add failed-second-write (Piotr)
---
 tests/intel/xe_sriov_vgpu_profiles.c | 345 +++++++++++++++++++++++++++
 1 file changed, 345 insertions(+)

diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
index d985fac48..4907fadc2 100644
--- a/tests/intel/xe_sriov_vgpu_profiles.c
+++ b/tests/intel/xe_sriov_vgpu_profiles.c
@@ -497,6 +497,331 @@ static void import_shared_file(int pf)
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
+	SPECIAL_WRITE_ERROR,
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
+	unsigned int omit;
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
+	{ "failed-second-write", -EFBIG,	"igt_bad", .special = SPECIAL_WRITE_ERROR },
+	{ "reserved-name-auto",	ERR_ANY,	XE_SRIOV_PF_MODE_AUTO },
+	{ "reserved-name-custom", ERR_ANY,	XE_SRIOV_PF_MODE_CUSTOM },
+	{ "reserved-name-profile", ERR_ANY,	"profile" },
+	{ "name-with-space",	ERR_ANY,	"has space" },
+	{ "name-with-dash",	ERR_ANY,	"a-b" },
+	{ "name-not-ascii",	ERR_ANY,	"caf\xc3\xa9" },
+	{ "name-empty",		ERR_ANY,	"" },
+	/* 16 chars fit in 4 dwords only without the NUL, so the KLV is accepted */
+	{ "name-16-chars",	-ENOTNAM,	"A234567890123456", XE_VGPU_FLAW_NAME_NO_NUL },
+	/* with the NUL, the name takes more dwords than allowed */
+	{ "name-too-long",	-ENAMETOOLONG,	"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" },
+	{ "missing-name",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_NAME },
+	{ "missing-devids",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_DEVIDS },
+	{ "missing-num-vfs",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_NUM_VFS },
+	{ "missing-pf-config",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_PF_CONFIG },
+	{ "missing-vf-config",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_CONFIG },
+	{ "missing-pf-exec-quantum", -ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_PF_EQ },
+	{ "missing-pf-preempt-timeout", -ENOKEY, "igt_bad", .omit = XE_VGPU_OMIT_PF_PT },
+	{ "missing-vf-exec-quantum", -ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_EQ },
+	{ "missing-vf-preempt-timeout", -ENOKEY, "igt_bad", .omit = XE_VGPU_OMIT_VF_PT },
+	{ "missing-vf-ggtt",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_GGTT },
+	{ "missing-vf-contexts", -ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_CTXS },
+	{ "missing-vf-vram",	-ENOKEY,	"igt_bad", .omit = XE_VGPU_OMIT_VF_VRAM,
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
+	/* 255 chars and the NUL fit in 64 dwords, 256 chars need one more */
+	{ "desc-too-long",	-E2BIG,		"igt_bad", .tweak = TWEAK_DESC_TOO_LONG },
+	/* without the NUL 256 chars fit in 64 dwords, but are too long for the driver */
+	{ "desc-256-chars",	-EILSEQ,	"igt_bad", XE_VGPU_FLAW_DESC_NO_NUL,
+	  .tweak = TWEAK_DESC_TOO_LONG },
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
+	def.omit = c->omit;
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
+/*
+ * The valid blob is written first, but the next write fails, so the driver is
+ * expected to import nothing and report the error also when the file is closed.
+ */
+static int import_with_failed_write(int pf, const struct invalid_blob *c, bool replace)
+{
+	static const uint32_t zero[256];
+	struct xe_vgpu_blob blob;
+	int fd, ret, err;
+
+	xe_vgpu_blob_init(&blob);
+	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
+	add_simple_profile(&blob, "igt_good", 1);
+
+	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, replace);
+	igt_assert_fd(fd);
+	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_write(fd, blob.dw,
+							       xe_vgpu_blob_size(&blob)), 0);
+	xe_vgpu_blob_fini(&blob);
+
+	/* the blob is limited, and this is the write that goes over the limit */
+	ret = 0;
+	for (size_t size = 0; !ret && size <= XE_VGPU_BLOB_MAX_SIZE; size += sizeof(zero))
+		ret = __xe_sriov_pf_vgpu_profiles_import_write(fd, zero, sizeof(zero));
+	err = __xe_sriov_pf_vgpu_profiles_import_close(fd);
+
+	igt_assert_eq(ret, c->err);
+	return err;
+}
+
+static int import_invalid(int pf, const struct invalid_blob *c, bool replace)
+{
+	struct xe_vgpu_blob blob;
+	size_t size;
+	int ret;
+
+	if (c->special == SPECIAL_WRITE_ERROR)
+		return import_with_failed_write(pf, c, replace);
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
 	struct igt_sysfs_choice choice;
@@ -576,6 +901,26 @@ int igt_main()
 	igt_subtest("import-shared-file")
 		import_shared_file(pf);
 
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

