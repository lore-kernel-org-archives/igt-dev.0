Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD27606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YK60nGmL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EFAC10ED02;
	Mon, 30 Nov 2026 01:27:06 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013025.outbound.protection.outlook.com
 [40.107.201.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE99910ED02
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Amu2I8ujEbnh6/CfmeQWH74xLe3i2jI0of0iNWRneQCzxci0+hT/T+i/oWmZzRkU7rDfJHoDkyvqNhbvzRqGDapKNSiHVjfvCWfz67W5RKltTYnGCWhPLxk8hc6gwBiT8ETC+KPKnSRCsV3PC8aXbpQ0mUED+tfm+nkPa4GFr3QwoTRpUZO7BkPGpCjhRJPndK9YMzjLr9SXMGsdILkuZVn93Bg2MTsA6WZnkKLs084Ti0S+JUSGO89vKSBCr+hkwb1qO9TmxaZuWYZUSkck+Qe/vUbWVLhFy4fqYqxu74ckdqn5unSkdDdfvNnhCcJU1zbF9NhoICmv0o9RUrQNnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uKpMNMNZhx5FCR+9nZnKARuBIMHWnRwZwdgjnrLu/nk=;
 b=vS8q75xPChIf3UdSLzPDire9F1cbn+XC/vZ0aD7BgTzspwEH8G/OoFZ0mOGf4eCU5jrosGH8ii0tPqoB7isgYFB6fKJ73jD6CotIjUbztIlglhgWtRZPOtr4b14T4AKk6W6BWEed8xmP6wafZfR6ku8i5/dJTwPjqz/3dYdr6I2j7Yxr2XyIYIswI2hsZZFDBxO+yKGlr6r5LvohrYAk29AR0wKnJGlJo/YG/z4RrZEG0V4cqO4a7ezN1tzbguBZotcxC2naHTG1h6hdwDBwbV1PPPy9Ify4zK+vgLazQAoT3/RoV+hX86DinSkvSMVQKbIL/taiqfjSsjwBfCCTdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uKpMNMNZhx5FCR+9nZnKARuBIMHWnRwZwdgjnrLu/nk=;
 b=YK60nGmLuDrAf2B6MFVQ69pgqJmLdYmwQOkcROVsGeH4C4gyRR8j6XgUwbfW6IGHnnhK/PXODMvTFzoDnUpFlBBf8YTuKIhMzRsC733RlmVFLQhhsPSQSb6vMV4IuLYegzg8yYZap+Hvv4YTc1jBi6F68Uzw2UEtScIzpjXAE2E=
Received: from DS1P220CA0007.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:455::13) by
 CY8PR12MB8361.namprd12.prod.outlook.com (2603:10b6:930:7b::18) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 01:23:12 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:8:455:cafe::69) by DS1P220CA0007.outlook.office365.com
 (2603:10b6:8:455::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 01:23:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DM3PEPF000265B2.mail.protection.outlook.com (10.167.23.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Mon, 30 Nov 2026 01:23:11 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:11 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:11 -0600
Received: from AB350-desktop.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 19:23:10 -0600
From: <vitaly.prosyak@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>, "Claude
 Sonnet 5" <noreply@anthropic.com>
Subject: [PATCH 9/9] tests/amdgpu/amd_unified_fuzzing: add userq-signal and
 dev-info-aperture fuzzing
Date: Sun, 29 Nov 2026 20:17:43 -0500
Message-ID: <20261130012256.65432-9-vitaly.prosyak@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130012256.65432-1-vitaly.prosyak@amd.com>
References: <20261130012256.65432-1-vitaly.prosyak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|CY8PR12MB8361:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b439bdb-ebc7-45ea-394f-08df4e807ff1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|5023799004|11063799006|261022113327099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|6123799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 240xrvbPDXdztaiutgdEFNeywwpMgOd9XA/5i3JVOuPtLR/bPkfEgDyQV320y43/u/nqIeCcPyrgl/yz3VQZhlAN/9PDp92jcn0HUSkjw5BMlqYUmhT4xe6TGBdn9zqIxK/sTub+7Q3rk4LyJd9GAqO3Bw7ibQMPKvBsmmnZS/lpZCWHcbyuEuUUv9XeLDkD2CgG3/PAiv9u37Vxqyh6EP+1rVh6MwvtCZBGOzzyjsVObBMATHhN+GsqI5qULT0HBfC1xoegoarkAb0P+qLczrLcGqqsZjy1uUNQmiqz5s/jW47ku1E892JbPt2lZ9361hnqjODk+stBaJFnYBQUQQQ2LLAnx+Pd30GuU478qs0rlAkaX/VrREMbhvuKjSDzsHjTCxMeDpv9Aq7mrBNqFh4AmMl8bLXzjya2GQ1Lufeeh2g/H4v29JY9HIe9/DArvD01stE4jJvorkfaWsoRPLlPdXHLWul+4/H5T4OkJ5W+Z+f86lWDJZk8IMF/qR59f39aEavERmjalbOXCK+zvs7yHB25QkCpaWfUN5VKE7uVJjRN97zHsBlyWBPsfJe45xAcazH2p4r9RcUiVN1VUCJkjiVR7ckxgn1MsGPO0JNnRYxb5T+4oZciyc7Mg6fky1fx55WmHqz/KS/ehQJdjyerQrq/PliVsdNOv+jAtPPAH51cG5wQBHyPuqTTf8j4rSbd94XfaHZLDGDFQiy3RQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(5023799004)(11063799006)(261022113327099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(6123799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fcds0vxCtUswquFN08pCdVuJf+To3SGNIhWLd2ePt3qx9qnoaZBLTzpbNM8kbDDDj2ffvtNKv3YDriZ6S9zg9EliTPlXCFKSHHmifocbYL6NSxd8l7cwqzxK1WQm4V0erN5AyLUwv+4n3ID1p5a9+lB8EbVqDoKU33Gu9+PgQu+pl1mlzgjcgg2UFYRIv0dLta0t7OIxBL/Wf30KgGfOWJFeruHTy5yDiT83yFwrszL5peuYnXWtehZIG0Uqs7nt0mw5Gx9bAtVhGFsj4A75zUkjHdjtz+2s9d+P6xIYF8HtrDAsJqO/+s0iu/WmWsQPOxde2OLiUrF51J2kVlUXgMNknw3WTbU9+rtzZ4wnhlC42r5HugGzR92zzEnsQEmUUAky32r72zF6AYRzFdXSksT6EBaBub6A2V5WSWEnEmfrKqfVnbHEYRd6fDxnAgWm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:23:11.8375 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b439bdb-ebc7-45ea-394f-08df4e807ff1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8361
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

DRM_IOCTL_AMDGPU_USERQ_SIGNAL already exists on staging; checked its
struct drm_amdgpu_userq_signal against both IGT's vendored header and
the unified kernel's current UAPI and they are byte-for-byte
identical, so userq-signal-fuzzing uses it directly with no local
redefinition. Exercises an invalid queue_id (expects ENOENT, confirmed
against amdgpu_userq_signal_ioctl()'s amdgpu_userq_get() failure path,
not EINVAL), an invalid syncobj_handles pointer, and oversized
num_bo_read_handles/num_bo_write_handles (expects EINVAL from the
AMDGPU_USERQ_MAX_HANDLES bound check).

AMDGPU_INFO_DEV_INFO is an existing query that the unified kernel
extends with four new trailing fields (lds_base/lds_limit/
scratch_base/scratch_limit) appended after drm_amdgpu_info_device's
last vendored field. dev-info-aperture-fuzzing wraps the vendored
struct in a local tail struct to reach past where the vendored header
ends, then checks base<=limit for both apertures alongside the usual
short-buffer/invalid-pointer cases already used by the other INFO
subtests in this file.

Runtime-verified on the unified-interface kernel: all 7 subtests in
this file now pass, including both new ones.

Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Jesse Zhang <jesse.zhang@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 tests/amdgpu/amd_unified_fuzzing.c  | 101 ++++++++++++++++++++++++++++
 tests/amdgpu/amd_unified_fuzzing.md |  47 ++++++++++---
 2 files changed, 137 insertions(+), 11 deletions(-)

diff --git a/tests/amdgpu/amd_unified_fuzzing.c b/tests/amdgpu/amd_unified_fuzzing.c
index f44f904c4..8c9bfadde 100644
--- a/tests/amdgpu/amd_unified_fuzzing.c
+++ b/tests/amdgpu/amd_unified_fuzzing.c
@@ -59,6 +59,19 @@ union amd_unified_vm {
 #define AMD_UNIFIED_IOCTL_VM \
 	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_VM, union amd_unified_vm)
 
+/* AMDGPU_INFO_DEV_INFO is an existing query; the unified kernel appends four
+ * new fields (LDS/scratch aperture) after drm_amdgpu_info_device's last
+ * vendored field (userq_ip_mask). Append them locally to reach past where
+ * the vendored header ends.
+ */
+struct amd_unified_info_device_tail {
+	struct drm_amdgpu_info_device base;
+	uint64_t lds_base;
+	uint64_t lds_limit;
+	uint64_t scratch_base;
+	uint64_t scratch_limit;
+};
+
 struct amd_unified_clock_counters {
 	uint64_t gpu_clock_counter;
 	uint64_t cpu_clock_counter;
@@ -154,6 +167,45 @@ fuzz_cwsr_info(int fd)
 		     "invalid CWSR output pointer: ret=%d errno=%d\n", ret, errno);
 }
 
+/* DEV_INFO is an existing query that the unified kernel extends with
+ * trailing LDS/scratch aperture fields - an operation-level extension to an
+ * existing ioctl, not a new one. It still runs behind the fixture's
+ * unified_interface_present() check along with every other subtest here, so
+ * it stays a no-op on staging like the rest of this file.
+ */
+static void
+fuzz_dev_info_aperture(int fd)
+{
+	struct amd_unified_info_device_tail dev = {};
+	int ret;
+
+	ret = query_info(fd, AMDGPU_INFO_DEV_INFO, &dev, sizeof(dev));
+	igt_assert_f(ret == 0, "DEV_INFO query failed: errno=%d\n", errno);
+
+	if (!dev.lds_base && !dev.lds_limit &&
+	    !dev.scratch_base && !dev.scratch_limit) {
+		igt_skip("LDS/scratch aperture fields are unpopulated on this ASIC\n");
+		return;
+	}
+
+	igt_assert_f(dev.lds_base <= dev.lds_limit,
+		     "LDS aperture inverted: base=0x%llx limit=0x%llx\n",
+		     (unsigned long long)dev.lds_base,
+		     (unsigned long long)dev.lds_limit);
+	igt_assert_f(dev.scratch_base <= dev.scratch_limit,
+		     "scratch aperture inverted: base=0x%llx limit=0x%llx\n",
+		     (unsigned long long)dev.scratch_base,
+		     (unsigned long long)dev.scratch_limit);
+
+	ret = query_info(fd, AMDGPU_INFO_DEV_INFO, &dev, 1);
+	igt_assert_f(ret == 0, "short DEV_INFO query failed: errno=%d\n", errno);
+
+	errno = 0;
+	ret = query_info(fd, AMDGPU_INFO_DEV_INFO, (void *)(uintptr_t)1, sizeof(dev));
+	igt_assert_f(ret == -1 && errno == EFAULT,
+		     "invalid DEV_INFO output pointer: ret=%d errno=%d\n", ret, errno);
+}
+
 /* MODIFY is new on the existing USERQ ioctl. These malformed cases reach flag
  * validation and queue lookup; valid lifecycle setup remains hardware-dependent.
  */
@@ -188,6 +240,49 @@ fuzz_userq_modify(int fd)
 		     errno);
 }
 
+/* SIGNAL already exists on the staging kernel; struct drm_amdgpu_userq_signal
+ * is identical between the vendored header and the unified kernel's current
+ * UAPI (verified against both), so this fuzzes it directly with no local
+ * redefinition needed.
+ */
+static void
+fuzz_userq_signal(int fd)
+{
+	struct drm_amdgpu_userq_signal signal = {};
+	int ret;
+
+	signal.queue_id = UINT32_MAX;
+	errno = 0;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_SIGNAL, &signal);
+	igt_assert_f(ret == -1 && errno == ENOENT,
+		     "SIGNAL invalid queue_id: ret=%d errno=%d\n", ret, errno);
+
+	memset(&signal, 0, sizeof(signal));
+	signal.num_syncobj_handles = 1;
+	signal.syncobj_handles = 0x1;
+	errno = 0;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_SIGNAL, &signal);
+	igt_assert_f(ret == -1 && (errno == EFAULT || errno == EINVAL),
+		     "SIGNAL invalid syncobj_handles pointer: ret=%d errno=%d\n",
+		     ret, errno);
+
+	memset(&signal, 0, sizeof(signal));
+	signal.num_bo_read_handles = UINT32_MAX;
+	errno = 0;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_SIGNAL, &signal);
+	igt_assert_f(ret == -1 && errno == EINVAL,
+		     "SIGNAL oversized num_bo_read_handles: ret=%d errno=%d\n",
+		     ret, errno);
+
+	memset(&signal, 0, sizeof(signal));
+	signal.num_bo_write_handles = UINT32_MAX;
+	errno = 0;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_SIGNAL, &signal);
+	igt_assert_f(ret == -1 && errno == EINVAL,
+		     "SIGNAL oversized num_bo_write_handles: ret=%d errno=%d\n",
+		     ret, errno);
+}
+
 static void
 close_gem_handle(int fd, uint32_t handle)
 {
@@ -308,12 +403,18 @@ int igt_main()
 	igt_subtest("userq-modify-fuzzing")
 		fuzz_userq_modify(fd);
 
+	igt_subtest("userq-signal-fuzzing")
+		fuzz_userq_signal(fd);
+
 	igt_subtest("gem-open-global-fuzzing")
 		fuzz_gem_open_global(fd);
 
 	igt_subtest("vm-l2trap-fuzzing")
 		fuzz_vm_l2trap(fd);
 
+	igt_subtest("dev-info-aperture-fuzzing")
+		fuzz_dev_info_aperture(fd);
+
 	igt_fixture()
 		drm_close_driver(fd);
 }
diff --git a/tests/amdgpu/amd_unified_fuzzing.md b/tests/amdgpu/amd_unified_fuzzing.md
index ee510a3e7..7a14c733d 100644
--- a/tests/amdgpu/amd_unified_fuzzing.md
+++ b/tests/amdgpu/amd_unified_fuzzing.md
@@ -17,10 +17,14 @@ numbers were unchanged, so no unified KFD fuzzer was added either.
 `amd_unified_fuzzing.c` is registered in `tests/amdgpu/meson.build`. The
 source defines unified-only numbers and payloads locally when the IGT
 vendored AMDGPU UAPI header does not yet contain them (`CLOCK_COUNTERS`,
-`CWSR`, `GEM_OP_OPEN_GLOBAL`, `USERQ_OP_MODIFY`, and the `VM_OP_SET/CLEAR_L2_TRAP`
-growth of `drm_amdgpu_vm_in`).
+`CWSR`, `GEM_OP_OPEN_GLOBAL`, `USERQ_OP_MODIFY`, the `VM_OP_SET/CLEAR_L2_TRAP`
+growth of `drm_amdgpu_vm_in`, and the trailing LDS/scratch fields of
+`drm_amdgpu_info_device`). `USERQ_SIGNAL` does not need a local redefinition:
+`struct drm_amdgpu_userq_signal` was checked against the unified kernel's
+UAPI header directly and is byte-for-byte identical, `syncobj_points`
+included.
 
-The five subtests currently cover:
+The seven subtests currently cover:
 
 - `clock-counters-fuzzing`: full-size and short output buffers, plus an
   invalid output pointer for `AMDGPU_INFO_CLOCK_COUNTERS`.
@@ -28,6 +32,11 @@ The five subtests currently cover:
   pointer for `AMDGPU_INFO_CWSR`; skips when CWSR is unsupported.
 - `userq-modify-fuzzing`: unknown flags and a nonexistent queue for
   `AMDGPU_USERQ_OP_MODIFY`.
+- `userq-signal-fuzzing`: invalid `queue_id` (expects `ENOENT` — confirmed
+  against `amdgpu_userq_signal_ioctl()`'s `amdgpu_userq_get()` failure path,
+  not `EINVAL`), an invalid `syncobj_handles` pointer, and oversized
+  `num_bo_read_handles`/`num_bo_write_handles` (expects `EINVAL` from the
+  `AMDGPU_USERQ_MAX_HANDLES` bound check) for `DRM_IOCTL_AMDGPU_USERQ_SIGNAL`.
 - `gem-open-global-fuzzing`: invalid global ID, handle-only open, create-info
   output, and invalid output pointer for `AMDGPU_GEM_OP_OPEN_GLOBAL`; skips if
   the MMIO-remap global BO is unavailable.
@@ -49,6 +58,9 @@ The five subtests currently cover:
 
   This subtest is negative-only: a valid mapped TBA/TMA setup needs a real
   GPUVM mapping and is left as follow-up.
+- `dev-info-aperture-fuzzing`: full-size and short buffers, an invalid output
+  pointer, and a `base <= limit` sanity check on the new LDS/scratch aperture
+  fields for `AMDGPU_INFO_DEV_INFO`.
 
 The fixture probes `AMDGPU_INFO_CLOCK_COUNTERS` before running any subtest,
 so a kernel without the unified interface (including staging) fails
@@ -57,24 +69,33 @@ unified-only request.
 
 ## Required Follow-Up
 
-1. Add the unified-interface `USERQ_SIGNAL` case.
-2. Extend `USERQ MODIFY` with a valid create/modify/free lifecycle using
+1. Extend `USERQ MODIFY` with a valid create/modify/free lifecycle using
    hardware-backed queue setup. Add AQL and extended MQD-field boundary cases
    where the hardware supports them. Current coverage is still negative-only;
    nothing in the tree (checked `lib/amdgpu` and every other test) creates a
    real user queue to build on, so this needs GFX11 MQD/ring BO setup written
    from scratch against a kernel this new — deliberately left out of this
    pass as the highest-risk item (wrong MQD contents can hang the GPU).
-3. `vm-l2trap-fuzzing` covers unmapped/empty TBA-TMA for `SET_L2_TRAP` and
+2. `vm-l2trap-fuzzing` covers unmapped/empty TBA-TMA for `SET_L2_TRAP` and
    non-zero fields for `CLEAR_L2_TRAP`; a valid mapped TBA/TMA lifecycle case
    is still open.
-4. Consider explicit `AMDGPU_INFO_DEV_INFO` checks for the new LDS/scratch
-   aperture fields.
-5. Run the subtests with the unified kernel and a supported AMD GPU.
-6. Keep the locally defined ioctl numbers and structures synchronized with
+3. Keep the locally defined ioctl numbers and structures synchronized with
    the unified kernel UAPI. Prefer replacing them with shared UAPI definitions
    once IGT's vendored header is updated through the appropriate process.
 
+## Validation So Far
+
+- `ninja -C build tests/amdgpu/amd_unified_fuzzing`: passed.
+- `build/tests/amdgpu/amd_unified_fuzzing --list-subtests`: lists all seven
+  subtests without issuing GPU ioctls.
+- `sudo gdb -batch -ex run -ex "bt full" -args build/tests/amdgpu/amd_unified_fuzzing`
+  on a unified-interface kernel (build `#108`, built 2026-11-27 17:18): all 7
+  subtests report `SUCCESS`, no crash.
+- Standalone re-run (no gdb) immediately after: same result, consistent; no
+  concerning dmesg output.
+- Staging-kernel build compatibility and runtime SKIP behavior: see "Run"
+  below — tracked separately once verified there.
+
 ## Run
 
 Build and list subtests:
@@ -86,4 +107,8 @@ build/tests/amdgpu/amd_unified_fuzzing --list-subtests
 ```
 
 Only run the unified ioctl test against a unified-interface kernel. Do not
-bypass its capability probe when running on a staging kernel.
+bypass its capability probe when running on a staging kernel. Before trusting
+a run, confirm the target machine is actually booted into the kernel you
+expect (`uname -r` alone isn't enough if a rebuild reused the same version
+string — check `cat /proc/version` for the build timestamp against the
+source tree's last build time).
-- 
2.56.1

