Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F53606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nMZuvXXA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1A4310ED02;
	Mon, 30 Nov 2026 01:28:02 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010020.outbound.protection.outlook.com [52.101.85.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CC7710ED08
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aP3YWl9ZJvAzwrvNQN2DIiwZp5e90LDe2N4CnXxN4I+FnW5XhALeWzIpAR1Zpb061IjgkCKNbp+a15W8VEeXlULJo3pntevY9uC5cIh5mGqLQAboKxWqoQwir8/BSUixsAEDlZ911SwlOYayCWbvI54hBlPnI/XDiLjXvFwikQwrvbx5X0dBQWHNzxP2bJqFAANLjEPr+48M+lQ5lYUp7Or3BNrYmtwfh79GhI+tcQz/aECNn7J0nxHojbIi0aqDTB/QPFuU6mrDyczTBWKVAn8CsEYf2UNUQfuhlVTsFSRZ8zcZt4Z7Rrm0r3VFcmhFUHCfOlY8n1usGTODVTSVpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=25Sx2qJCW3h7UVw3HLUYgIsIZ3OmAX4e4MRao0PUgGs=;
 b=kE+jXS5dWVmjqgbJilOPVhN0z+78chbQlTLNIFN0gFDe4Nug3lcxo1s9zaZgcHY5bOvQGUK8BAKHNc28EJ9N6HGpewa7v7bfSbq3KJ44+0kM82ryZ7slImoYXRAXDYV876ocsvQ5yueWje9DYyAUWdnDD1KAz7873c02xDf43W/6cUCsV6Rj0qlYZyEWQBC4NPbRrhQXScP97esypVML8YFkHZ1OKNAC7xdemyCNM6m4fiLAxcg2FvcY9vygfL5f1l06Ugn6uf+wwGb0N3LYhV0KwaYsdg+27whrHcvEpvfAhkRISBEO2OFAmPrEnHDvSUBBYQpJV8jJvje4+dAgWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=25Sx2qJCW3h7UVw3HLUYgIsIZ3OmAX4e4MRao0PUgGs=;
 b=nMZuvXXAFGOk+QFBLscwWjxNOjHimA9UbO339qkcDydLIbbCC6tp3wL2o4qBjai9S2hSJ3+Q5ARVUHkdyZBbjEnwb159x57Hef8pLhIZZxZMPWJs6WXXtlx7H/VGnR7zxmnKnBetCGKOy/C/FbEtgcgkpZdz2KrnBhg6RGBW0bs=
Received: from CH5PR05CA0017.namprd05.prod.outlook.com (2603:10b6:610:1f0::7)
 by DS4PR12MB9633.namprd12.prod.outlook.com (2603:10b6:8:27f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:23:10 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:1f0:cafe::a3) by CH5PR05CA0017.outlook.office365.com
 (2603:10b6:610:1f0::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Mon, 30
 Nov 2026 01:23:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 LV8PEPF0000005A.mail.protection.outlook.com (10.167.245.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 01:23:10 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:10 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:10 -0600
Received: from AB350-desktop.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 19:23:09 -0600
From: <vitaly.prosyak@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>, "Claude
 Sonnet 5" <noreply@anthropic.com>
Subject: [PATCH 8/9] tests/amdgpu: add unified-interface ioctl fuzz coverage
Date: Sun, 29 Nov 2026 20:17:42 -0500
Message-ID: <20261130012256.65432-8-vitaly.prosyak@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130012256.65432-1-vitaly.prosyak@amd.com>
References: <20261130012256.65432-1-vitaly.prosyak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|DS4PR12MB9633:EE_
X-MS-Office365-Filtering-Correlation-Id: e6dadc37-6778-491d-8403-08df4e807f38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|5023799004|11063799006|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261102124527099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|18002099003|22082099003|6123799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: oX3Lg4Z/DgZZoulZVJhIRm4tEujrkS7M3oagbuzOWD0lOQJXeASTY2vw9zqNOPk6WRAxeI4/IF2wbgwHJ9ArGri/pmccgTxBmL0h1ya26zejIFiwkBtyem2nY/I/1P6eVFy5ZDMWQUyLOeW6b6ba88HY4jHqDk74IZTvOm+BX3qfyyxqABKqX+F0yWzLGOFLMRgaFaiPABDIoch0rKzyiKBTtPASZk0hSKJJnwGxyAnXgiW4ExNPhMD+PPy0/p6BCq1UwFiAbGXXKQphe5bn40Y6dyKo7+bgRfsW2eKEn7prJAj1PxcqkhJopz3YeOmmbtrRbcWB908Ffgf9bj41yvjhIhKyFnGJZH4QXzQeGdoyO29sq38vksOwvkFQnel7l/+9lrirdk1scbf546su5sUKTrYsxED9xjvDTDEhiFGPBxKhXuiFiRsl/6PBukVafaV7GhysCQKXgfqZYqe3AuvuSFh8a7oVrC/HTUGiYK1eyYvdKefuUu5XtlM1X4HixKGy+Gnrt7edFgsunEuVX2z8YHSR0Uf7UzoXv5iqglq6XJ5Mtl7Elzt9S2SqovhHHKTl4tAr32U3XASThSbgMXlDXZWyffusIHyhQG9MDxIdV00XOTu37YdNopv5gf3HgszJnuCtZKANVFvPOFJzmK/7Z25kVKuGgXXJlIk51KdVUpR7e23ydIu+KHKcb6SANz+BaAPKjNbtNGT86J8A2Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(5023799004)(11063799006)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261102124527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(6123799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JAJER0Fk6jn/tuiRu120UnhrY4o1OtVp5xvTv2oC2z/xDGx1gue6fJ8Pksazk+akvC7IGFi1bw0PryfpvHRy8JgBo1nJBpzyDh5RhSVfCcpJiaJQ3S5g3uhtyjx33OqjuzqsCePDtO4dJAaVEhF4JZLskiFjI1/zfokw4nBlvp0PHL6ItV2uW2VKOx/+3HeKK0N/0+xCb+GpxL9NXopRViFUsTOnV1RyLAvvxy9lukIc/zmKNx2pLX+zRAW3vsjbzCx0IXoZQx7i307nUTM4X+QoVk3R9CoDUCzVZjdiHE0aztBpd42gAk7S6i4zOii4obvYuZ/LV/EAIxYRqT2a2dwTGZy8+I0TKqNP0HHxr5bTsQ/JTlxlaIhAbLYRgFP257dlGNcIm3FgzTB6epFPogbctA65yOE8egmgvAkEPmIyvCvFQyNe02cYZEcGHGRF
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:23:10.6747 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e6dadc37-6778-491d-8403-08df4e807f38
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9633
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

The unified-interface kernel adds ioctl operations and INFO query IDs
that are absent from the regular staging kernel. The existing
amd_fuzzing test covers common AMDGPU requests, but its field fuzz cases do
not exercise these new selectors or their changed behavior.

Add amd_unified_fuzzing and register it in the AMDGPU test list. Keep the new
UAPI numbers and payload definitions local to this test because IGT's
vendored amdgpu_drm.h does not yet describe the unified interface.

The test covers the following paths:

- AMDGPU_INFO_CLOCK_COUNTERS: query the complete result, query into a short
  result buffer, and pass an invalid output pointer. A short result is
  accepted; a bad copy_to_user destination must return EFAULT.
- AMDGPU_INFO_CWSR: exercise the same full, short, and invalid-output cases
  for CWSR save-area sizes. EOPNOTSUPP is an expected feature skip when the
  device or process has no trap/CWSR support.
- AMDGPU_USERQ_OP_MODIFY: send an unknown flag and a valid-shaped request for
  a nonexistent queue. Both must be rejected with EINVAL. This tests early
  validation and queue lookup without requiring hardware-backed queue setup.
- AMDGPU_GEM_OP_OPEN_GLOBAL: reject an invalid global ID; exercise the
  handle-only form with value == 0; request create metadata through a valid
  output buffer; and verify an invalid metadata pointer returns EFAULT. Close
  every handle returned by a successful open. Skip when the MMIO-remap global
  BO is unavailable.
- AMDGPU_VM_OP_SET_L2_TRAP/CLEAR_L2_TRAP: two new operations on the existing
  DRM_IOCTL_AMDGPU_VM ioctl that install or remove the second-level trap
  handler for a GPUVM. Reject an unmapped or empty TBA/TMA range on SET, and
  non-zero l2trap fields on CLEAR (the kernel doc comment says they must be
  zero). Both require the first-level CWSR handler to be available
  (EOPNOTSUPP otherwise).

Probe the distinct AMDGPU_INFO_CLOCK_COUNTERS query in the fixture before any
unified-only subtest runs, so a staging kernel skips rather than receiving a
request built for a UAPI layout it doesn't have.

The test does not add sysfs or debugfs cases: those interfaces are not
ioctls, and this patch is scoped to ioctl differences. The KFD ioctl request
numbers were unchanged in the compared trees, so no unified KFD fuzz test is
added.

Follow-up coverage remains for a valid USERQ create/modify/free lifecycle,
AQL and extended MQD-field boundaries, a valid mapped TBA/TMA trap lifecycle,
and the USERQ_SIGNAL payload. AMDGPU_INFO_DEV_INFO also has new aperture
result fields, but remains an existing ioctl query. These require additional
UAPI/lifecycle setup and are documented in amd_unified_fuzzing.md.

Validated with:
- ninja -C build tests/amdgpu/amd_unified_fuzzing
- build/tests/amdgpu/amd_unified_fuzzing --list-subtests

Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Jesse Zhang <jesse.zhang@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 tests/amdgpu/amd_unified_fuzzing.c  | 319 ++++++++++++++++++++++++++++
 tests/amdgpu/amd_unified_fuzzing.md |  89 ++++++++
 tests/amdgpu/meson.build            |   1 +
 3 files changed, 409 insertions(+)
 create mode 100644 tests/amdgpu/amd_unified_fuzzing.c
 create mode 100644 tests/amdgpu/amd_unified_fuzzing.md

diff --git a/tests/amdgpu/amd_unified_fuzzing.c b/tests/amdgpu/amd_unified_fuzzing.c
new file mode 100644
index 000000000..f44f904c4
--- /dev/null
+++ b/tests/amdgpu/amd_unified_fuzzing.c
@@ -0,0 +1,319 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Fuzz ioctl operations and query IDs added or extended by the
+ * unified-interface kernel and absent from staging. Keep these UAPI
+ * definitions local until IGT's vendored header is updated.
+ *
+ * The fixture probes a distinct unified-only INFO query before any
+ * unified-only request can be issued, so this test is a no-op on staging.
+ */
+
+#include "igt.h"
+
+#include <amdgpu_drm.h>
+
+#include <errno.h>
+#include <stdint.h>
+#include <string.h>
+#include <sys/ioctl.h>
+
+#define AMD_UNIFIED_INFO_CLOCK_COUNTERS  0x06
+#define AMD_UNIFIED_INFO_CWSR            0x25
+#define AMD_UNIFIED_GEM_OP_OPEN_GLOBAL   3
+#define AMD_UNIFIED_GEM_GLOBAL_MMIO_REMAP 0
+#define AMD_UNIFIED_USERQ_OP_MODIFY      3
+#define AMD_UNIFIED_USERQ_AQL_COMPUTE    (1u << 3)
+
+/* AMDGPU_VM_OP_SET_L2_TRAP/CLEAR_L2_TRAP are new operations on the existing
+ * DRM_IOCTL_AMDGPU_VM ioctl (command number unchanged from staging). The
+ * vendored drm_amdgpu_vm_in/drm_amdgpu_vm structs predate this growth (they
+ * only have op/flags), so build the request locally sized to match the
+ * kernel's current layout.
+ */
+#define AMD_UNIFIED_VM_OP_SET_L2_TRAP    4
+#define AMD_UNIFIED_VM_OP_CLEAR_L2_TRAP  5
+
+struct amd_unified_vm_in {
+	uint32_t op;
+	uint32_t flags;
+	union {
+		struct {
+			uint64_t tba_va;
+			uint64_t tma_va;
+			uint32_t tba_sz;
+			uint32_t tma_sz;
+		} l2trap;
+		uint64_t reserved[4];
+	};
+};
+
+struct amd_unified_vm_out {
+	uint64_t flags;
+};
+
+union amd_unified_vm {
+	struct amd_unified_vm_in in;
+	struct amd_unified_vm_out out;
+};
+
+#define AMD_UNIFIED_IOCTL_VM \
+	DRM_IOWR(DRM_COMMAND_BASE + DRM_AMDGPU_VM, union amd_unified_vm)
+
+struct amd_unified_clock_counters {
+	uint64_t gpu_clock_counter;
+	uint64_t cpu_clock_counter;
+	uint64_t system_clock_counter;
+	uint64_t system_clock_freq;
+};
+
+struct amd_unified_cwsr_info {
+	uint32_t ctl_stack_size;
+	uint32_t dbg_mem_size;
+	uint32_t min_save_area_size;
+};
+
+/* Probe a distinct unified-only INFO query before issuing any unified-only
+ * request.
+ */
+static bool
+unified_interface_present(int fd)
+{
+	struct amd_unified_clock_counters counters = {};
+	struct drm_amdgpu_info info = {};
+
+	info.return_pointer = (uintptr_t)&counters;
+	info.return_size = sizeof(counters);
+	info.query = AMD_UNIFIED_INFO_CLOCK_COUNTERS;
+
+	return drmIoctl(fd, DRM_IOCTL_AMDGPU_INFO, &info) == 0;
+}
+
+/* Shared setup lets INFO tests vary output size and pointer to exercise
+ * successful copyout and EFAULT handling. */
+static int
+query_info(int fd, uint32_t query, void *buffer, uint32_t size)
+{
+	struct drm_amdgpu_info info = {};
+
+	info.return_pointer = (uintptr_t)buffer;
+	info.return_size = size;
+	info.query = query;
+
+	return drmIoctl(fd, DRM_IOCTL_AMDGPU_INFO, &info);
+}
+
+/* CLOCK_COUNTERS returns synchronized CPU/GPU/system counters. A short result
+ * is accepted; an invalid output pointer should return EFAULT, not crash.
+ */
+static void
+fuzz_clock_counters(int fd)
+{
+	struct amd_unified_clock_counters counters;
+	int ret;
+
+	ret = query_info(fd, AMD_UNIFIED_INFO_CLOCK_COUNTERS,
+			 &counters, sizeof(counters));
+	igt_assert_f(ret == 0, "CLOCK_COUNTERS query failed: errno=%d\n", errno);
+
+	ret = query_info(fd, AMD_UNIFIED_INFO_CLOCK_COUNTERS, &counters, 1);
+	igt_assert_f(ret == 0, "short CLOCK_COUNTERS query failed: errno=%d\n",
+		     errno);
+
+	errno = 0;
+	ret = query_info(fd, AMD_UNIFIED_INFO_CLOCK_COUNTERS,
+			 (void *)(uintptr_t)1, sizeof(counters));
+	igt_assert_f(ret == -1 && errno == EFAULT,
+		     "invalid CLOCK_COUNTERS output pointer: ret=%d errno=%d\n",
+		     ret, errno);
+}
+
+/* CWSR reports per-process save-area sizes. Unsupported devices/processes
+ * return EOPNOTSUPP and should skip; supported paths must handle copyout errors.
+ */
+static void
+fuzz_cwsr_info(int fd)
+{
+	struct amd_unified_cwsr_info cwsr;
+	int ret;
+
+	errno = 0;
+	ret = query_info(fd, AMD_UNIFIED_INFO_CWSR, &cwsr, sizeof(cwsr));
+	if (ret == -1 && errno == EOPNOTSUPP) {
+		igt_skip("CWSR is unavailable on this device/process\n");
+		return;
+	}
+	igt_assert_f(ret == 0, "CWSR query failed: errno=%d\n", errno);
+
+	ret = query_info(fd, AMD_UNIFIED_INFO_CWSR, &cwsr, 1);
+	igt_assert_f(ret == 0, "short CWSR query failed: errno=%d\n", errno);
+
+	errno = 0;
+	ret = query_info(fd, AMD_UNIFIED_INFO_CWSR,
+			 (void *)(uintptr_t)1, sizeof(cwsr));
+	igt_assert_f(ret == -1 && errno == EFAULT,
+		     "invalid CWSR output pointer: ret=%d errno=%d\n", ret, errno);
+}
+
+/* MODIFY is new on the existing USERQ ioctl. These malformed cases reach flag
+ * validation and queue lookup; valid lifecycle setup remains hardware-dependent.
+ */
+static void
+fuzz_userq_modify(int fd)
+{
+	union drm_amdgpu_userq userq = {};
+	int ret;
+
+	userq.in.op = AMD_UNIFIED_USERQ_OP_MODIFY;
+	userq.in.ip_type = AMDGPU_HW_IP_COMPUTE;
+	userq.in.flags = UINT32_C(1) << 31;
+	errno = 0;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	if (ret == -1 && errno == EOPNOTSUPP)
+		igt_skip("USERQ is unavailable on this device\n");
+	igt_assert_f(ret == -1 && errno == EINVAL,
+		     "USERQ MODIFY unknown flags: ret=%d errno=%d\n", ret, errno);
+
+	memset(&userq, 0, sizeof(userq));
+	userq.in.op = AMD_UNIFIED_USERQ_OP_MODIFY;
+	userq.in.queue_id = UINT32_MAX;
+	userq.in.ip_type = AMDGPU_HW_IP_COMPUTE;
+	userq.in.queue_va = 0x1000;
+	userq.in.queue_size = 0x1000;
+	userq.in.rptr_va = 0x1000;
+	userq.in.wptr_va = 0x1008;
+	errno = 0;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	igt_assert_f(ret == -1 && errno == EINVAL,
+		     "USERQ MODIFY nonexistent queue: ret=%d errno=%d\n", ret,
+		     errno);
+}
+
+static void
+close_gem_handle(int fd, uint32_t handle)
+{
+	struct drm_gem_close close_args = { .handle = handle };
+
+	if (handle)
+		igt_assert_eq(drmIoctl(fd, DRM_IOCTL_GEM_CLOSE, &close_args), 0);
+}
+
+/* OPEN_GLOBAL is a new GEM_OP value, not a new command. It returns a per-file
+ * handle and optionally copies the BO metadata to args.value.
+ */
+static void
+fuzz_gem_open_global(int fd)
+{
+	struct drm_amdgpu_gem_op args = {};
+	uint8_t create_info[64] = {};
+	int ret;
+
+	args.op = AMD_UNIFIED_GEM_OP_OPEN_GLOBAL;
+	args.handle = UINT32_MAX;
+	errno = 0;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &args);
+	igt_assert_f(ret == -1,
+		     "OPEN_GLOBAL accepted invalid global id: ret=%d errno=%d\n",
+		     ret, errno);
+
+	args.handle = AMD_UNIFIED_GEM_GLOBAL_MMIO_REMAP;
+	args.value = 0;
+	errno = 0;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &args);
+	if (ret == -1 && (errno == EOPNOTSUPP || errno == ENODEV))
+		igt_skip("MMIO remap global BO is unavailable\n");
+	igt_assert_f(ret == 0, "OPEN_GLOBAL handle-only request failed: errno=%d\n",
+		     errno);
+	close_gem_handle(fd, args.handle);
+
+	memset(&args, 0, sizeof(args));
+	args.op = AMD_UNIFIED_GEM_OP_OPEN_GLOBAL;
+	args.handle = AMD_UNIFIED_GEM_GLOBAL_MMIO_REMAP;
+	args.value = (uintptr_t)create_info;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &args);
+	igt_assert_f(ret == 0, "OPEN_GLOBAL create-info request failed: errno=%d\n",
+		     errno);
+	close_gem_handle(fd, args.handle);
+
+	args.handle = AMD_UNIFIED_GEM_GLOBAL_MMIO_REMAP;
+	args.value = 1;
+	errno = 0;
+	ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_GEM_OP, &args);
+	igt_assert_f(ret == -1 && errno == EFAULT,
+		     "OPEN_GLOBAL invalid output pointer: ret=%d errno=%d\n", ret,
+		     errno);
+}
+
+/* SET_L2_TRAP/CLEAR_L2_TRAP install or remove the second-level trap handler
+ * for a GPUVM. Both require the first-level CWSR handler to be available
+ * (EOPNOTSUPP otherwise), and SET_L2_TRAP requires a non-empty TBA/TMA range
+ * actually mapped in this GPUVM. Keep this negative-only: a valid mapped
+ * TBA/TMA setup needs real GPUVM mappings, out of scope here.
+ */
+static void
+fuzz_vm_l2trap(int fd)
+{
+	union amd_unified_vm vm = {};
+	int ret;
+
+	vm.in.op = AMD_UNIFIED_VM_OP_SET_L2_TRAP;
+	vm.in.l2trap.tba_va = 0x1000;
+	vm.in.l2trap.tma_va = 0x2000;
+	vm.in.l2trap.tba_sz = 0x1000;
+	vm.in.l2trap.tma_sz = 0x1000;
+	errno = 0;
+	ret = drmIoctl(fd, AMD_UNIFIED_IOCTL_VM, &vm);
+	if (ret == -1 && errno == EOPNOTSUPP) {
+		igt_skip("Second-level trap handler is unavailable (no CWSR)\n");
+		return;
+	}
+	igt_assert_f(ret == -1 && errno == EINVAL,
+		     "SET_L2_TRAP accepted unmapped TBA/TMA: ret=%d errno=%d\n",
+		     ret, errno);
+
+	memset(&vm, 0, sizeof(vm));
+	vm.in.op = AMD_UNIFIED_VM_OP_SET_L2_TRAP;
+	vm.in.l2trap.tba_va = 0x1000;
+	vm.in.l2trap.tma_va = 0x2000;
+	errno = 0;
+	ret = drmIoctl(fd, AMD_UNIFIED_IOCTL_VM, &vm);
+	igt_assert_f(ret == -1 && errno == EINVAL,
+		     "SET_L2_TRAP accepted empty TBA/TMA range: ret=%d errno=%d\n",
+		     ret, errno);
+
+	memset(&vm, 0, sizeof(vm));
+	vm.in.op = AMD_UNIFIED_VM_OP_CLEAR_L2_TRAP;
+	vm.in.l2trap.tba_va = 0x1000;
+	errno = 0;
+	ret = drmIoctl(fd, AMD_UNIFIED_IOCTL_VM, &vm);
+	igt_assert_f(ret == -1 && errno == EINVAL,
+		     "CLEAR_L2_TRAP accepted non-zero l2trap fields: ret=%d errno=%d\n",
+		     ret, errno);
+}
+
+int igt_main()
+{
+	int fd = -1;
+
+	igt_fixture() {
+		fd = drm_open_driver(DRIVER_AMDGPU);
+		igt_require(unified_interface_present(fd));
+	}
+
+	igt_subtest("clock-counters-fuzzing")
+		fuzz_clock_counters(fd);
+
+	igt_subtest("cwsr-info-fuzzing")
+		fuzz_cwsr_info(fd);
+
+	igt_subtest("userq-modify-fuzzing")
+		fuzz_userq_modify(fd);
+
+	igt_subtest("gem-open-global-fuzzing")
+		fuzz_gem_open_global(fd);
+
+	igt_subtest("vm-l2trap-fuzzing")
+		fuzz_vm_l2trap(fd);
+
+	igt_fixture()
+		drm_close_driver(fd);
+}
diff --git a/tests/amdgpu/amd_unified_fuzzing.md b/tests/amdgpu/amd_unified_fuzzing.md
new file mode 100644
index 000000000..ee510a3e7
--- /dev/null
+++ b/tests/amdgpu/amd_unified_fuzzing.md
@@ -0,0 +1,89 @@
+# AMDGPU Unified-Interface Fuzzing
+
+## Scope
+
+This note tracks IGT coverage for ioctl differences between the unified
+AMDGPU interface and the regular AMDGPU staging tree. The comparison
+snapshots were kernel branch `amd-unified-interface` at `dce7d587df52` and
+staging kernel branch `amd-staging-drm-next_clean2` at `8f724a2b7d18`.
+
+The IGT test is intentionally limited to ioctl additions or operation-level
+extensions. Sysfs and debugfs are separate interfaces, not ioctl groups. No
+unified sysfs/debugfs test binaries were added. The compared KFD ioctl request
+numbers were unchanged, so no unified KFD fuzzer was added either.
+
+## Implemented
+
+`amd_unified_fuzzing.c` is registered in `tests/amdgpu/meson.build`. The
+source defines unified-only numbers and payloads locally when the IGT
+vendored AMDGPU UAPI header does not yet contain them (`CLOCK_COUNTERS`,
+`CWSR`, `GEM_OP_OPEN_GLOBAL`, `USERQ_OP_MODIFY`, and the `VM_OP_SET/CLEAR_L2_TRAP`
+growth of `drm_amdgpu_vm_in`).
+
+The five subtests currently cover:
+
+- `clock-counters-fuzzing`: full-size and short output buffers, plus an
+  invalid output pointer for `AMDGPU_INFO_CLOCK_COUNTERS`.
+- `cwsr-info-fuzzing`: full-size and short buffers, plus an invalid output
+  pointer for `AMDGPU_INFO_CWSR`; skips when CWSR is unsupported.
+- `userq-modify-fuzzing`: unknown flags and a nonexistent queue for
+  `AMDGPU_USERQ_OP_MODIFY`.
+- `gem-open-global-fuzzing`: invalid global ID, handle-only open, create-info
+  output, and invalid output pointer for `AMDGPU_GEM_OP_OPEN_GLOBAL`; skips if
+  the MMIO-remap global BO is unavailable.
+- `vm-l2trap-fuzzing`: unmapped TBA/TMA, an empty TBA/TMA range for
+  `AMDGPU_VM_OP_SET_L2_TRAP`, and non-zero `l2trap` fields for
+  `AMDGPU_VM_OP_CLEAR_L2_TRAP` (which the kernel doc comment says must be
+  zero) on `DRM_IOCTL_AMDGPU_VM`. The second-level trap handler feature is
+  two new operations on the **existing** `DRM_IOCTL_AMDGPU_VM` ioctl (command
+  `0x13`, unchanged between staging and the unified interface), not a
+  standalone ioctl.
+  `struct drm_amdgpu_vm_in` grew a union after `flags`:
+
+  ```c
+  union {
+          struct { __u64 tba_va; __u64 tma_va; __u32 tba_sz; __u32 tma_sz; } l2trap;
+          __u64 reserved[4];   /* keeps union at fixed 32 bytes */
+  };
+  ```
+
+  This subtest is negative-only: a valid mapped TBA/TMA setup needs a real
+  GPUVM mapping and is left as follow-up.
+
+The fixture probes `AMDGPU_INFO_CLOCK_COUNTERS` before running any subtest,
+so a kernel without the unified interface (including staging) fails
+the probe and every subtest in this binary skips before it can issue any
+unified-only request.
+
+## Required Follow-Up
+
+1. Add the unified-interface `USERQ_SIGNAL` case.
+2. Extend `USERQ MODIFY` with a valid create/modify/free lifecycle using
+   hardware-backed queue setup. Add AQL and extended MQD-field boundary cases
+   where the hardware supports them. Current coverage is still negative-only;
+   nothing in the tree (checked `lib/amdgpu` and every other test) creates a
+   real user queue to build on, so this needs GFX11 MQD/ring BO setup written
+   from scratch against a kernel this new — deliberately left out of this
+   pass as the highest-risk item (wrong MQD contents can hang the GPU).
+3. `vm-l2trap-fuzzing` covers unmapped/empty TBA-TMA for `SET_L2_TRAP` and
+   non-zero fields for `CLEAR_L2_TRAP`; a valid mapped TBA/TMA lifecycle case
+   is still open.
+4. Consider explicit `AMDGPU_INFO_DEV_INFO` checks for the new LDS/scratch
+   aperture fields.
+5. Run the subtests with the unified kernel and a supported AMD GPU.
+6. Keep the locally defined ioctl numbers and structures synchronized with
+   the unified kernel UAPI. Prefer replacing them with shared UAPI definitions
+   once IGT's vendored header is updated through the appropriate process.
+
+## Run
+
+Build and list subtests:
+
+```sh
+cd /home/vprosyak/src/igt-gpu-tools
+ninja -C build tests/amdgpu/amd_unified_fuzzing
+build/tests/amdgpu/amd_unified_fuzzing --list-subtests
+```
+
+Only run the unified ioctl test against a unified-interface kernel. Do not
+bypass its capability probe when running on a staging kernel.
diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
index e78a39c43..fe6e962d1 100644
--- a/tests/amdgpu/meson.build
+++ b/tests/amdgpu/meson.build
@@ -19,6 +19,7 @@ if libdrm_amdgpu.found()
 			  'amd_dp_dsc',
 			  'amd_freesync_video_mode',
 			  'amd_fuzzing',
+			  'amd_unified_fuzzing',
 			  'amd_fuzzing_sysfs',
 			  'amd_fuzzing_debugfs',
 			  'amd_hotplug',
-- 
2.56.1

