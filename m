Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E87F606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MDe0rKhh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C375510E8CC;
	Mon, 30 Nov 2026 01:26:11 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011037.outbound.protection.outlook.com [52.101.57.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E84B10ED3B
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZgeVgiwGp7UFNLTVdu9wqKkbw91lw69Z6Eko96PlpoIUd0DoELsU3u0dWaqNPsUZ1JSOtFsDoqS4PG3TQndFKuAgF/6I0k/OpXqEdu434qIEY6HMpO4hDnXIUYuVDAoRtDm+N6EPECwmuphRXm0FS2e55+/03pnIqF065f3lQrN/iTH5hKvZiFB+W/coQWEUJQ4fgC1+o5OZcQzA96A0Yoo9JweoWzuzmifXJTGPjSolBBtadVWl1+DFIBnqwUsXMG7xKZ5+DgKVAdCOT19IyizE9TKx6D1LtnSO31fhFei3ZZvPLbKK33uQXfB6oAdH+tWCkW5IpQFU9NxwP4nBEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2YuBDb46ch0S6X5UTi7RoVEGX2cXXPZ6KbnPOq8J2s8=;
 b=G+X3F45ohsxq/BCSMENNzL6/gSEQ9/u8k5UTiH6wcHUkdigSeADNV8FOSnN1Pt5dW9PwwDd3HtcXx6B2/nzsVZZlezibRRwOg1yVh/Zd6A95vKRWQFijFv2zDoXEjH68MGaDe06XabyVHI2yeDntFbJvTFACwcHgIffcvimLcFEebC9/oE+/+KZ5pnm+Wltbnr6XpTPJxp2GPsNbWjVaRFZHxy4J7PjA7LTbEszOrb7Jxj4bSiZqlGVvhHFCVanCT3WrpxUMdH0k2PZGE6DTuRQkekzT6RWzc1XSGKNvHFN6fPa4RpOjMw2NM/++XufHZb4DThFMpVrjwR86mWu1Xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2YuBDb46ch0S6X5UTi7RoVEGX2cXXPZ6KbnPOq8J2s8=;
 b=MDe0rKhhwNABhZADCI2ZZhJTuVM9rLipgNGJJZy9PtcU1YMQemioRO3nUvKHigAvrqt+6RYieK8bU5lQGqLBNoO3Mib4fyoZh1UfEMRDbV/DDAgGfO0rLfGhctOl8Weikqm9cuh/E+sAmdmRfwcqjKtlnd5H0bm+giO+xWT+oSE=
Received: from BN9PR03CA0576.namprd03.prod.outlook.com (2603:10b6:408:10d::11)
 by LY0PR12MB320750.namprd12.prod.outlook.com (2603:10b6:404:221::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:23:07 +0000
Received: from LV8PEPF0000005F.namprd02.prod.outlook.com
 (2603:10b6:408:10d:cafe::86) by BN9PR03CA0576.outlook.office365.com
 (2603:10b6:408:10d::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 01:23:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 LV8PEPF0000005F.mail.protection.outlook.com (10.167.245.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 01:23:07 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:07 -0600
Received: from AB350-desktop.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 19:23:06 -0600
From: <vitaly.prosyak@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>, "Claude
 Sonnet 5" <noreply@anthropic.com>
Subject: [PATCH 4/9] tests/amdgpu/amd_fuzzing: add GEM_LIST_HANDLES,
 PROC_OPTIONS, UALINK_HANDLE, PROFILER fuzzing
Date: Sun, 29 Nov 2026 20:17:38 -0500
Message-ID: <20261130012256.65432-4-vitaly.prosyak@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130012256.65432-1-vitaly.prosyak@amd.com>
References: <20261130012256.65432-1-vitaly.prosyak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005F:EE_|LY0PR12MB320750:EE_
X-MS-Office365-Filtering-Correlation-Id: e003a8e8-76e6-4ccd-2bdc-08df4e807d69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|6123799006|261009223027099003|261009221227099003|18002099003|22082099003|3023799007|10067099003|56012099006|261102130727099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: fGqS9CJu27UIhVOdENuKKeSit47r5vlcNoXSWQsgHaIaV2dTATgZoAk47FzFxJRlHUwGVlD5N3/C+6rh+Xzw2puPBksSfGUS+XyClX2nbGuH8jLYeXVKBpI6PHjBq83TXWG4iwulrVs1Bu263zVCIRxkwZppJ2C1debTMUhg1iqvj49HCAWQVD0zyCaWri9m66UUnUhFXA3pETppydBZUpi82B5x+XMu4SNxAcHM+442wgdzS/uouFSCF2+q+VqlytAk/NdWH90YEg10g6Dd2nVrng1PhCTh8+m1DgRV00KKvdf30AFnxE/LW64RZyoR1i/fbYhFTyey3uLCMeYYziWghseth/ftksL795oSZVBUe6TxXbY7dDFLr7M+KbGGX9W6OkHcFiLEZVexbJhqY0+u1snZCdJDm1r5fB5TmAFHBqCZejP7A6y4hPqEVUk5vIhmUOmiwqHk0KgDusPt0tpCzmjH9U/ZhUEFoP31923NseoPPZA+Z0Eaw5D3D0c6NiRDxKVw98EJhxQSFnhmn050L64xT20Xp0AUF0pRCdd+fWMA9sL+Mx6FYjm2gApMh8b+VfUpCZPOpfy3N+X3611F8J3KnfsY1kdoxqNz0hhg8rmiJY5ppSBrFVAXsMZwvyaAQe2tvvcOqJtV21TrIvvgthN46G4N+nWH0NI4PpcA+eS6IibhcTIO81b7OqhmqaSY3UjFPyXdocQ2HEoRrw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(6123799006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VdjZjVc6yphhnsJvKWB+hdqQGVy60PJZ71GpvrCKSaUUrqqekd+kz+8uHdbqK5DugXLTFOW6Mcv7dESoab5l/qWERRh8jYxcz9tYYMPUTuVeRT47spsjaWvrXZqnanoDysv/VgKjK3v4JZL0Vv7zbk7FIKjvoTPpiQC7LYG0hDRGs7R0tY/CgfEqigoBEz5KgLhyCz9B3VV8nboeF9lOiLHWAa9N35qlaAmmW+r1MWsvnS8ISPBA/ClDuO5GkUkG/s5fpeOuxcUah/3U3TVyFMdY/LzGPdQJb7gvFfVZbaV4hZtIk1ZlJIJ0grqR7Qy78A5bok1fNlO55HJrfD+DGMhmmsyJ8WRmRXqxkTMOGtNaiWXl4hTFlFvxRElTHUkgweORIzYlmKF5jYDP1Ro3QchCtmnbKJc6Kk+JJoLvF4NEM0TYcZhO1IBLdFywLv8Z
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:23:07.6319 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e003a8e8-76e6-4ccd-2bdc-08df4e807d69
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB320750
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vitaly Prosyak <vitaly.prosyak@amd.com>

Four KGD ioctls had zero real fuzz coverage despite a prior review
(tests/amdgpu/amd_fuzzing_sdl_coverage.md, 2026-10-05) marking three of
them "Covered"/"Added": grepping amd_fuzzing.c for actual ioctl
invocations (not just #define lines matching the macro name) found
GEM_LIST_HANDLES, PROC_OPTIONS, and UALINK_HANDLE had none at all --
only leftover struct/macro definitions ever landed. PROFILER was not
mentioned in that review at all.

GEM_LIST_HANDLES: query capacity via a zero-sized call (have_valid_bo
guarantees at least one BO, so num_entries>0 is never legitimately
zero here -- verified against amdgpu_gem_list_handles_ioctl()), then
exercise the valid-buffer and invalid-output-pointer (EFAULT) paths.
Also fixes the local fallback struct's field order, which had drifted
from the real layout (used only when installed libdrm headers predate
this ioctl).

PROC_OPTIONS: an unknown op returns -EINVAL unconditionally straight
from amdgpu_proc_options_ioctl()'s dispatch switch, before any
per-option state is touched, so this is a single safe field-case
against a valid KFD_SIGBUS_DELAY baseline.

UALINK_HANDLE: amdgpu_gem_ualink_handle_ioctl() returns -EOPNOTSUPP
up front when UALink hardware is absent (true for this ASIC, and for
every ASIC without the UALink IP block), and -EINVAL for an unknown
op only once UALink is active; ENOTTY is tolerated for kernels old
enough not to register the ioctl at all.

PROFILER: not in IGT's vendored amdgpu_drm.h at all, so struct
drm_amdgpu_profiler_args and its op enum are defined locally
(layout checked against the kernel's real header). Two cases hold
unconditionally, verified directly against amdgpu_profiler_ioctl():
an unknown top-level op always falls to its default -EINVAL case, and
AMDGPU_PROFILER_OP_PMC rejects perfcount_enable > 1 with -EINVAL
before any capability or hardware check runs.
AMDGPU_PROFILER_OP_RESERVE is deliberately not fuzzed here: an invalid
`reserve` value only reaches its own -EINVAL default case after
perfmon_capable()/amdgpu_userq_enabled() checks that depend on
privilege and kernel config, so there's no single expected errno to
assert without guessing.

Runtime-verified on the unified-interface kernel: kgd-ioctl-field-fuzzing
passes with all four new ioctls exercised.

Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Jesse Zhang <jesse.zhang@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 tests/amdgpu/amd_fuzzing.c | 152 +++++++++++++++++++++++++++++++++++--
 1 file changed, 146 insertions(+), 6 deletions(-)

diff --git a/tests/amdgpu/amd_fuzzing.c b/tests/amdgpu/amd_fuzzing.c
index 43e6b5636..6271768fa 100644
--- a/tests/amdgpu/amd_fuzzing.c
+++ b/tests/amdgpu/amd_fuzzing.c
@@ -51,21 +51,49 @@ amd_test_try_create_userq(int fd, amdgpu_device_handle amdgpu_dev, uint32_t ip_t
 		 struct drm_amdgpu_gem_list_handles)
 
 struct drm_amdgpu_gem_list_handles_entry {
-	__u64	size;
-	__u64	alloc_flags;
-	__u32	preferred_domains;
 	__u32	gem_handle;
-	__u32	alignment;
 	__u32	flags;
+	__u64	size;
+	__u64	preferred_domains;
+	__u64	alloc_flags;
+	__u64	alignment;
 };
 
 struct drm_amdgpu_gem_list_handles {
-	__u32	num_entries;
-	__u32	_pad;
 	__u64	entries;
+	__u32	num_entries;
+	__u32	padding;
 };
 #endif /* DRM_AMDGPU_GEM_LIST_HANDLES */
 
+/* PROFILER ioctl — not yet present in IGT's vendored amdgpu_drm.h (checked
+ * directly: absent), unlike GEM_LIST_HANDLES/PROC_OPTIONS/UALINK_HANDLE
+ * above. Layout verified against the kernel's real
+ * struct drm_amdgpu_profiler_args in amdgpu_drm.h.
+ */
+#ifndef DRM_AMDGPU_PROFILER
+#define DRM_AMDGPU_PROFILER	0x1C
+#define DRM_IOCTL_AMDGPU_PROFILER \
+	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_PROFILER, \
+		 struct drm_amdgpu_profiler_args)
+
+enum amdgpu_profiler_ops {
+	AMDGPU_PROFILER_OP_VERSION = 1,
+	AMDGPU_PROFILER_OP_RESERVE = 2,
+	AMDGPU_PROFILER_OP_PMC = 3,
+};
+
+struct drm_amdgpu_profiler_args {
+	__u8 op;
+	__u8 pad[3];
+	union {
+		__u8 reserve;
+		__u8 perfcount_enable;
+		__u32 version;
+	};
+};
+#endif /* DRM_AMDGPU_PROFILER */
+
 const struct amd_ip_type {
 	const char *name;
 	enum amd_ip_block_type type;
@@ -332,6 +360,118 @@ amd_kgd_multi_ioctl_field_fuzzing(int fd, amdgpu_device_handle amdgpu_dev)
 		valid_bo_handle = valid_bo.out.handle;
 	}
 
+	/* GEM_LIST_HANDLES reports this process' own BO handles. have_valid_bo
+	 * guarantees at least one entry (valid_bo, just created above), so the
+	 * sizing query below is never legitimately zero here -- verified
+	 * against amdgpu_gem_list_handles_ioctl(), which only returns
+	 * num_entries=0 when the process has no BOs at all.
+	 */
+	if (have_valid_bo) {
+		struct drm_amdgpu_gem_list_handles list = {};
+		struct drm_amdgpu_gem_list_handles_entry *entries;
+		uint32_t required_entries;
+		int ret;
+
+		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES, &list);
+		igt_assert_f(ret == 0 && list.num_entries > 0,
+			     "GEM_LIST_HANDLES sizing query failed: ret=%d errno=%d\n",
+			     ret, errno);
+		required_entries = list.num_entries;
+		entries = calloc(required_entries, sizeof(*entries));
+		igt_assert_f(entries, "GEM_LIST_HANDLES entries allocation failed\n");
+
+		list.entries = (uintptr_t)entries;
+		list.num_entries = required_entries;
+		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES, &list);
+		igt_assert_f(ret == 0,
+			     "GEM_LIST_HANDLES valid output buffer failed: errno=%d\n",
+			     errno);
+
+		list.entries = 1;
+		errno = 0;
+		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES, &list);
+		igt_assert_f(ret != 0 && errno == EFAULT,
+			     "GEM_LIST_HANDLES accepted invalid output pointer: ret=%d errno=%d\n",
+			     ret, errno);
+		free(entries);
+	}
+
+	/* PROC_OPTIONS dispatches on op before touching any per-op state;
+	 * verified against amdgpu_proc_options_ioctl(), which returns -EINVAL
+	 * for any op other than AMDGPU_PROC_OPTIONS_OP_KFD_SIGBUS_DELAY (the
+	 * only op defined so far) unconditionally, with no capability/hardware
+	 * preconditions.
+	 */
+	{
+		struct drm_amdgpu_proc_options base = {
+			.op = AMDGPU_PROC_OPTIONS_OP_KFD_SIGBUS_DELAY,
+			.kfd_sigbus_delay.value = 0,
+		};
+		static const struct amd_ioctl_field_case cases[] = {
+			{ "proc_options.op.invalid", offsetof(struct drm_amdgpu_proc_options, op), sizeof(uint32_t), UINT32_MAX },
+		};
+
+		run_drm_ioctl_field_cases(fd, "DRM_IOCTL_AMDGPU_PROC_OPTIONS",
+					  DRM_IOCTL_AMDGPU_PROC_OPTIONS,
+					  &base, sizeof(base),
+					  cases, ARRAY_SIZE(cases));
+	}
+
+	/* UALINK_HANDLE requires active UALink hardware before it even looks
+	 * at op: amdgpu_gem_ualink_handle_ioctl() returns -EOPNOTSUPP up front
+	 * when adev->ualink.info is absent (true for essentially every ASIC
+	 * except UALink-capable accelerators), and only reaches the op switch
+	 * (-EINVAL for anything but EXPORT/IMPORT) when UALink is active.
+	 * ENOTTY covers kernels old enough not to register this ioctl at all.
+	 */
+	{
+		union drm_amdgpu_ualink_handle arg = {};
+		int ret;
+
+		arg.in.op = UINT32_MAX;
+		errno = 0;
+		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_UALINK_HANDLE, &arg);
+		igt_assert_f(ret != 0 &&
+			     (errno == EINVAL || errno == EOPNOTSUPP || errno == ENOTTY),
+			     "UALINK_HANDLE invalid op returned ret=%d errno=%d\n",
+			     ret, errno);
+	}
+
+	/* PROFILER: two cases hold unconditionally, verified against
+	 * amdgpu_profiler_ioctl() directly -- an unknown top-level op always
+	 * falls to its switch's "default: return -EINVAL", and
+	 * AMDGPU_PROFILER_OP_PMC rejects perfcount_enable > 1 with -EINVAL
+	 * before any capability or hardware check runs. AMDGPU_PROFILER_OP_RESERVE
+	 * is not fuzzed here: an invalid `reserve` value only reaches its own
+	 * -EINVAL default case after passing perfmon_capable()/userq_enabled()
+	 * checks that depend on privileges and kernel config, so there is no
+	 * single expected errno to assert without guessing.
+	 */
+	{
+		struct drm_amdgpu_profiler_args base = {
+			.op = AMDGPU_PROFILER_OP_VERSION,
+		};
+		static const struct amd_ioctl_field_case cases[] = {
+			{ "profiler.op.invalid", offsetof(struct drm_amdgpu_profiler_args, op), sizeof(uint8_t), UINT8_MAX },
+		};
+		struct drm_amdgpu_profiler_args pmc_base = {
+			.op = AMDGPU_PROFILER_OP_PMC,
+			.perfcount_enable = 0,
+		};
+		static const struct amd_ioctl_field_case pmc_cases[] = {
+			{ "profiler.pmc.perfcount_enable.invalid", offsetof(struct drm_amdgpu_profiler_args, perfcount_enable), sizeof(uint8_t), 2 },
+		};
+
+		run_drm_ioctl_field_cases(fd, "DRM_IOCTL_AMDGPU_PROFILER",
+					  DRM_IOCTL_AMDGPU_PROFILER,
+					  &base, sizeof(base),
+					  cases, ARRAY_SIZE(cases));
+		run_drm_ioctl_field_cases(fd, "DRM_IOCTL_AMDGPU_PROFILER",
+					  DRM_IOCTL_AMDGPU_PROFILER,
+					  &pmc_base, sizeof(pmc_base),
+					  pmc_cases, ARRAY_SIZE(pmc_cases));
+	}
+
 	{
 		union drm_amdgpu_gem_create base;
 		static const struct amd_ioctl_field_case cases[] = {
-- 
2.56.1

