Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753E3606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gIySc5pr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D1ED10E072;
	Mon, 14 Dec 2026 09:24:48 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013014.outbound.protection.outlook.com
 [40.93.196.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88F8A10F3E8
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 09:20:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZQTtr7RCZfW/5Vo7hzrGgc165gMFJCUi3EUYe/XIz41+/azGEq2jvZw2fcT3EkT0hddtS36H+KDkVvOgGrBhDZJxb5xfVTLOWELdc8Q87K4l4itxc7tEUNuFuy9cZwkgULOwEu4mKikWt8+N25AvvNh71WtBKlPgwyvXWOZVc5WGHugTQCfIMUjGBp2y55LVzp+bnqVHLPUBfgYStsxlXDG3ysP4syRobzkYMgtiG0U8iEyCHms2Glz7b8l/7MCuBqL+XD1iPgCMXxWaogXh3RlEp30ncsi+jGaueorLdv93+nJzeRq8uuDFjGUhlsCpmt1fh/UaRCEUc0ZigVaEwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iX37aG5bC5npJXN2fxHsBIgghRGZ6dQCgp7Tbf8/0fQ=;
 b=JnCkMYkFmFmdPzz3mEGstnOJwjesJBjVXPWG1kOmxxKUQjWMzVLMWnbnwzd7KzektNMXClzFYbsCabiZkOk6/6NCBu0/ei8DleGrTMHu0rj5mIdMFbjXMCFLd9seRsefbU3lHolo6tNS66VKr3QMgwFhNyVrgvVZVIduph1JdZCwRPR6t9joMh0rXyP8XZ6PuXXoOYFkL35epMIdydqghurIgZGU2InEG1UGh2OOtIyCC6eZrhH34ihnlUmRjhY9IWcOq6ZUt7DA5M56SSoFldbUIOul7P/RrV1+UHuGx8ijstUzN0qU2cTQnJTnvKOy8NPLe85EBk+usti4SaUK1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iX37aG5bC5npJXN2fxHsBIgghRGZ6dQCgp7Tbf8/0fQ=;
 b=gIySc5prlg1/xfK5kJQkm9N9hUMkJpJnO3bkIDV6DaCBgC8IIr9YYrEu/qX+FTilPSpkw0Gzfw3mRYPcVc4v0KmUFf8kjTL9OrlfLHR7I7Ic7cA5pUb53A91JMvpsJEX9nEf5xxYbwk1Kp5bDVmsy6Yutat2o0O8B/t2dv7Ulec=
Received: from DS7P222CA0013.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:2e::22) by
 MN0PR12MB6101.namprd12.prod.outlook.com (2603:10b6:208:3cb::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 09:20:40 +0000
Received: from DS8PEPF000000E2.namprd05.prod.outlook.com
 (2603:10b6:8:2e:cafe::99) by DS7P222CA0013.outlook.office365.com
 (2603:10b6:8:2e::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:20:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS8PEPF000000E2.mail.protection.outlook.com (10.167.23.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:20:40 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 03:20:39 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 03:20:38 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 <James.Zhu@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH i-g-t 5/7] tests/amdgpu: add PC sampling session and host-trap
 tests
Date: Mon, 14 Dec 2026 17:19:24 +0800
Message-ID: <20261214092029.1179937-5-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
References: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E2:EE_|MN0PR12MB6101:EE_
X-MS-Office365-Filtering-Correlation-Id: 44ce59fa-d2ef-4ca2-3b73-08df59c38596
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|376014|82310400026|1800799024|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261026130827099003|261022113327099003|261021135927099003|261022105027099003|261026121527099003|261026140227099003|261026135527099003|261028144727099003|261021133027099003|261022075727099003|261022115727099003|261102123227099003|261009223027099003|261021130227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3L+wdCigt/NXtl6PvYPS/+vZ9esaGnfwK+1W5+68kfeEzLFqx0/RxSuimX/UguABYOg26E2tFyuQ4PSl8Ch7g8FGm+gewhCVftPta0EmB3g520p+0of+CiY7oI3JJ1Pt/gfYw0jldRAwPH5+DHOXX1PKWI5NGl2VX1uLwbPPLdR3LNiECJ5bvHoepXYY1C0XsSh6ZXiEObSkPtfvbi/YUkfoBEbBfgQYcX9YAPGF7yJZbXd72uSisHjPTaZE89ciKogmcJFJutS4XaApTQ1qz/hCNpkOi6day27cibeNWXTcP7OBRbK+tBuCxut/7PHncuJr2Ype+NSFLMFh9+0jYiSSFu+2GcXa52VurcS06khay3pwqLdzf/SPz2GVNyVgumkglBw0WO9qGw2RvLEBlWcJMYXtawKjUcpGnHWiDXsMcDq0Z8VAy0r/vgOItnjb22068gl1EuuNi7Hym6ilUnnFnVTPyzDZc6rg4FPFvXBcDXXzHmZeNwcSjPZYuC9yljf9XUKSnqxNFqmRr+o5odaTFbUhaouE5AMBAbDm39YhSxIGpLrKTq8P2FGDCpLhiHVgFp8XgqZI4SDmGPoi3hkpKo3ffsYF0lS5ZNk7xqHF8dr5cWkABmUtY2InBsS7JOxYdbbHs6KTP/dMEYaZzIubvZVfEQAMK8A+FU+jLAWvWSdK+Ia+4NGWHA2gC/3YTfcGU7mWCJvVhlmN55zHpQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(376014)(82310400026)(1800799024)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261026130827099003)(261022113327099003)(261021135927099003)(261022105027099003)(261026121527099003)(261026140227099003)(261026135527099003)(261028144727099003)(261021133027099003)(261022075727099003)(261022115727099003)(261102123227099003)(261009223027099003)(261021130227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /AUurJx6HAEAM6KRRDTKoLO1vNT64RU9tXdRvg4nofzQZhzri34gw20pDtFhYbCSkQkJMnV/lfZbgx3ok+Xsi4S+fIiiEdrGIu5q/SOg7c0Qg83xveD0mOtLMNr5BXd/d9kAJWcfKJs5c0ediBZGTUjFMfdAjVTRTaSDFDPg0BxFWH0HTuUgwAQxfy1E5sFNsBteuwFXZyTpJPu2NwS8XoPTow5HOPyOihU3QN2k3BJ2rbsTX0TrLTolIT06TCkH2CiULQEKmP0PjLarHLqvOKU6yAenfbTuYo9x7RBF69xdsXomn5CJRFztZfyOQ6Ra3M2t47rIPqq0CVGsg6diye0C4t+SlcFZ/PfRb9GrctzRkA+AlX3A5ea5bDI6KoaW5MAt9yobmsS3ywNHPIve6Lj9/trTk7z7/7JdxzLv80MPDoe2DLgZWTqw2nF8mCf3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:20:40.3790 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 44ce59fa-d2ef-4ca2-3b73-08df59c38596
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000E2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6101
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check sampling capabilities, session transitions, file sharing and
cleanup. Use a compute user queue and L2 trap handler on GFX11 and
GFX12.0 to validate shader PCs and verify that stopping sampling stops
writes to the buffer.

Cc: James Zhu <James.Zhu@amd.com>
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian Koenig <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 lib/amdgpu/shaders/amd_shader_store.h |  87 ++++++
 tests/amdgpu/amd_pcs.c                | 398 ++++++++++++++++++++++++++
 tests/amdgpu/meson.build              |   3 +
 3 files changed, 488 insertions(+)
 create mode 100644 tests/amdgpu/amd_pcs.c

diff --git a/lib/amdgpu/shaders/amd_shader_store.h b/lib/amdgpu/shaders/amd_shader_store.h
index ed15ae292..cd73b90eb 100644
--- a/lib/amdgpu/shaders/amd_shader_store.h
+++ b/lib/amdgpu/shaders/amd_shader_store.h
@@ -1698,5 +1698,92 @@ static const char TrapHandlerIsaProof[] =
 	"	.endif\n"
 	"	v_mov_b32 v2, ttmp2\n");
 
+/* Finite wave32 workload with a known PC range for host-trap sampling. */
+static const char PcsWorkloadIsa[] = SHADER_START R"(
+        s_movk_i32 s0, 32000
+loop:
+        s_sub_u32 s0, s0, 1
+        s_cmp_lg_u32 s0, 0
+        s_cbranch_scc1 loop
+        s_endpgm
+)";
+
+/*
+ * Second-level host-trap handler for GFX11 and GFX12.0. Lane zero reserves
+ * a slot using TMA[0] and writes the interrupted PC at TMA + 8 + slot * 8.
+ * Preserve its vector registers, EXEC and the first-level saved wave state.
+ */
+static const char PcsHostTrapIsa[] = SHADER_START R"(
+trap_entry:
+.if .amdgcn.gfx_generation_number == 11
+        s_getreg_b32 ttmp2, hwreg(HW_REG_TRAPSTS, 16, 1)
+.else
+        s_getreg_b32 ttmp2, hwreg(HW_REG_EXCP_FLAG_PRIV, 7, 1)
+.endif
+        s_cmp_eq_u32 ttmp2, 0
+        s_cbranch_scc1 return_pc
+        s_mov_b32 ttmp2, exec_lo
+        s_mov_b32 exec_lo, 1
+        v_readlane_b32 ttmp4, v0, 0
+        v_readlane_b32 ttmp5, v1, 0
+        v_mov_b32 v0, 0
+        v_mov_b32 v1, 1
+.if .amdgcn.gfx_generation_number == 11
+        global_atomic_add_u32 v0, v0, v1, ttmp[14:15] glc slc
+        s_waitcnt vmcnt(0)
+.else
+        global_atomic_add_u32 v0, v0, v1, ttmp[14:15] scope:SCOPE_SYS th:TH_ATOMIC_RETURN
+        s_wait_loadcnt 0
+.endif
+        v_readlane_b32 ttmp3, v0, 0
+        s_cmp_ge_u32 ttmp3, 256
+        s_cbranch_scc1 restore
+        v_lshlrev_b32 v0, 3, v0
+        v_mov_b32 v1, ttmp0
+.if .amdgcn.gfx_generation_number == 11
+        global_store_b32 v0, v1, ttmp[14:15] offset:8 slc
+.else
+        global_store_b32 v0, v1, ttmp[14:15] offset:8 scope:SCOPE_SYS
+.endif
+        s_and_b32 ttmp3, ttmp1, 0xffff
+        v_mov_b32 v1, ttmp3
+.if .amdgcn.gfx_generation_number == 11
+        global_store_b32 v0, v1, ttmp[14:15] offset:12 slc
+        s_waitcnt_vscnt null, 0
+.else
+        global_store_b32 v0, v1, ttmp[14:15] offset:12 scope:SCOPE_SYS
+        s_wait_storecnt 0
+.endif
+restore:
+        v_writelane_b32 v0, ttmp4, 0
+        v_writelane_b32 v1, ttmp5, 0
+        s_mov_b32 exec_lo, ttmp2
+.if .amdgcn.gfx_generation_number == 11
+        s_setreg_imm32_b32 hwreg(HW_REG_TRAPSTS, 16, 1), 0
+.else
+        s_setreg_imm32_b32 hwreg(HW_REG_EXCP_FLAG_PRIV, 7, 1), 0
+.endif
+return_pc:
+.if .amdgcn.gfx_generation_number == 12
+        s_bfe_u32 ttmp2, ttmp1, (26 | (2 << 16))
+.endif
+        s_and_b32 ttmp1, ttmp1, 0xffff
+        s_and_b64 exec, exec, exec
+        s_and_b64 vcc, vcc, vcc
+.if .amdgcn.gfx_generation_number == 11
+        s_setreg_b32 hwreg(HW_REG_STATUS), ttmp12
+.else
+        s_lshr_b32 ttmp3, ttmp12, 9
+        s_setreg_b32 hwreg(HW_REG_STATE_PRIV, 9, 1), ttmp3
+        s_setreg_b32 hwreg(26, 0, 2), ttmp2
+.endif
+        s_rfe_b64 ttmp[0:1]
+.if .amdgcn.gfx_generation_number == 11
+        // Pad the handler for instruction prefetch, as in ROCr.
+        .rept (256 - ((. - trap_entry) % 64)) / 4
+        s_code_end
+        .endr
+.endif
+)";
 
 #endif
diff --git a/tests/amdgpu/amd_pcs.c b/tests/amdgpu/amd_pcs.c
new file mode 100644
index 000000000..421dcc5a9
--- /dev/null
+++ b/tests/amdgpu/amd_pcs.c
@@ -0,0 +1,398 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ */
+
+#include <amdgpu_drm.h>
+#include <amdgpu.h>
+
+#include "igt.h"
+#include "lib/amdgpu/amd_PM4.h"
+#include "lib/amdgpu/amd_registers.h"
+#include "lib/amdgpu/amd_userq.h"
+#include "lib/amdgpu/compute_utils/amd_dispatch_helpers.h"
+#include "lib/amdgpu/shaders/amd_shader_store.h"
+#ifdef AMDGPU_LLVM_ENABLED
+#include "lib/amdgpu/shaders/amd_llvm_asm.h"
+#else
+#include "lib/amdgpu/shaders/amd_llvm_asm_stub.h"
+#endif
+
+IGT_TEST_DESCRIPTION("Verify AMDGPU PC sampling capabilities and host-trap sampling on compute user queues.");
+
+static void test_capabilities(amdgpu_device_handle dev,
+			      const struct drm_amdgpu_pcs_sample_info *formats, uint32_t count)
+{
+	struct drm_amdgpu_pcs_sample_info entry;
+	uint32_t returned;
+
+	for (uint32_t i = 0; i < count; i++) {
+		igt_assert(formats[i].interval_min > 0);
+		igt_assert(formats[i].interval_min <= formats[i].interval_max);
+		igt_assert_eq_u64(formats[i].interval, 0);
+	}
+
+	if (count > 1) {
+		igt_assert_eq(amdgpu_pc_sampling_query_capabilities(dev, &entry, 1,
+			      AMDGPU_PCS_QUERY_TYPE_FULL, &returned, NULL), -ENOSPC);
+		igt_assert_eq_u32(returned, count);
+	}
+
+	igt_assert_eq(amdgpu_pc_sampling_query_capabilities(dev, NULL, 0, UINT32_MAX,
+							    &returned, NULL), -EINVAL);
+}
+
+static void test_lifecycle(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample_info info)
+{
+	struct drm_amdgpu_profiler_args args = {
+		.op = AMDGPU_PROFILER_OP_PCS,
+		.pcs.op = AMDGPU_PCS_OP_DESTROY,
+	};
+	uint32_t id;
+	int ret;
+
+	info.interval = info.interval_min - 1;
+	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
+	info.interval = info.interval_min;
+	ret = amdgpu_pc_sampling_create(dev, &info, &id);
+	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
+	igt_assert_eq(ret, 0);
+	igt_assert(id);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, id), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, id), -EALREADY);
+
+	/* The libdrm destroy helper stops an active session first. */
+	args.pcs.trace_id = id;
+	igt_assert_eq(drmCommandWriteRead(amdgpu_device_get_fd(dev), DRM_AMDGPU_PROFILER,
+					  &args, sizeof(args)), -EBUSY);
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, id), 0);
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, id), -EALREADY);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, id), 0);
+	igt_assert_eq(amdgpu_pc_sampling_destroy(dev, id), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, id), -EINVAL);
+}
+
+static void test_sharing(amdgpu_device_handle owner, amdgpu_device_handle peer,
+			 struct drm_amdgpu_pcs_sample_info info)
+{
+	struct drm_amdgpu_pcs_sample_info conflict;
+	uint32_t first, second;
+	int ret;
+
+	igt_require(info.interval_min <= info.interval_max / 2);
+	info.interval = info.interval_min;
+	ret = amdgpu_pc_sampling_create(owner, &info, &first);
+	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(peer, first), -EINVAL);
+
+	conflict = info;
+	conflict.interval *= 2;
+	igt_assert_eq(amdgpu_pc_sampling_create(peer, &conflict, &second), -EEXIST);
+	igt_assert_eq_u64(conflict.interval, info.interval);
+	igt_assert_eq_u32(conflict.method, info.method);
+	igt_assert_eq_u32(conflict.type, info.type);
+
+	igt_assert_eq(amdgpu_pc_sampling_create(peer, &info, &second), 0);
+	igt_assert_neq_u32(first, second);
+	igt_assert_eq(amdgpu_pc_sampling_start(owner, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(peer, second), 0);
+	igt_assert_eq(amdgpu_pc_sampling_destroy(owner, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_stop(peer, second), 0);
+	igt_assert_eq(amdgpu_pc_sampling_destroy(peer, second), 0);
+}
+
+static amdgpu_device_handle open_client(int fd)
+{
+	amdgpu_device_handle dev;
+	uint32_t major, minor;
+	int client = drm_reopen_driver(fd);
+	int ret;
+
+	ret = amdgpu_device_initialize2(client, false, &major, &minor, &dev);
+	close(client);
+	igt_assert_eq(ret, 0);
+	return dev;
+}
+
+static uint32_t current_formats(amdgpu_device_handle dev,
+				struct drm_amdgpu_pcs_sample_info *formats, uint32_t capacity)
+{
+	uint32_t count;
+
+	igt_assert_eq(amdgpu_pc_sampling_query_capabilities(dev, formats, capacity, 0,
+							    &count, NULL), 0);
+	igt_assert(count > 0 && count <= capacity);
+	return count;
+}
+
+static void test_close_active_session(int fd, amdgpu_device_handle observer,
+				      struct drm_amdgpu_pcs_sample_info info,
+				      struct drm_amdgpu_pcs_sample_info *formats, uint32_t capacity)
+{
+	uint32_t id, count;
+
+	igt_require(info.interval_min <= info.interval_max / 2);
+	count = current_formats(observer, formats, capacity);
+	for (uint32_t i = 0; i < count; i++)
+		igt_require_f(!formats[i].interval, "Partition already has a sampling session\n");
+
+	info.interval = info.interval_min;
+	igt_fork(child, 1) {
+		amdgpu_device_handle a = open_client(fd), b = open_client(fd);
+		uint32_t first, second;
+
+		igt_assert_eq(amdgpu_pc_sampling_create(a, &info, &first), 0);
+		igt_assert_eq(amdgpu_pc_sampling_create(b, &info, &second), 0);
+		igt_assert_eq(amdgpu_pc_sampling_start(a, first), 0);
+		igt_assert_eq(amdgpu_pc_sampling_start(b, second), 0);
+		igt_assert_eq(amdgpu_device_deinitialize(a), 0);
+
+		igt_assert_eq(amdgpu_pc_sampling_start(b, second), -EALREADY);
+		igt_assert_eq_u32(current_formats(b, formats, capacity), 1);
+		igt_assert_eq_u32(formats[0].method, info.method);
+		igt_assert_eq_u32(formats[0].type, info.type);
+		igt_assert_eq_u64(formats[0].interval, info.interval);
+		/* Process exit closes B's last file reference with its session started. */
+	}
+	igt_waitchildren();
+
+	count = current_formats(observer, formats, capacity);
+	igt_assert_eq_u32(count, capacity);
+	for (uint32_t i = 0; i < count; i++)
+		igt_assert_eq_u64(formats[i].interval, 0);
+
+	info.interval *= 2;
+	igt_assert_eq(amdgpu_pc_sampling_create(observer, &info, &id), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(observer, id), 0);
+	igt_assert_eq(amdgpu_pc_sampling_destroy(observer, id), 0);
+}
+
+/* One compute user queue mapping holds the IB, shader, L2 TBA and L2 TMA. */
+enum {
+	PCS_SHADER_OFFSET = 2048,
+	PCS_TBA_OFFSET = 4096,
+	PCS_TMA_OFFSET = 8192,
+	PCS_BO_SIZE = 12288,
+};
+
+struct hosttrap_samples {
+	uint32_t count;
+	uint32_t pad;
+	uint64_t pc[256];
+};
+
+_Static_assert(offsetof(struct hosttrap_samples, pc) == 8, "L2 handler PC array offset");
+_Static_assert(PCS_TMA_OFFSET + sizeof(struct hosttrap_samples) <= PCS_BO_SIZE, "TMA size");
+
+struct hosttrap_test {
+	struct amdgpu_userq queue;
+	amdgpu_device_handle peer;
+	uint32_t id, peer_id;
+	bool queue_ready, installed;
+};
+
+static void submit_pcs_work(amdgpu_device_handle dev, struct amdgpu_userq *q)
+{
+	struct timespec now;
+
+	igt_assert_eq(clock_gettime(CLOCK_MONOTONIC, &now), 0);
+	q->ring_context->time_out = (now.tv_sec + 5ULL) * NSEC_PER_SEC + now.tv_nsec;
+	amdgpu_userq_cmd_submit(dev, q);
+}
+
+static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgpu_ip_block_version *ip,
+				    struct hosttrap_test *t, const char *mcpu, unsigned int version)
+{
+	struct amdgpu_userq *q = &t->queue;
+	union drm_amdgpu_vm trap = { .in.op = AMDGPU_VM_OP_SET_L2_TRAP };
+	struct amdgpu_cmd_base *cmd;
+	size_t shader_size, handler_size;
+
+	amdgpu_userq_init(dev, q, ip, AMD_IP_COMPUTE, PCS_BO_SIZE);
+	t->queue_ready = true;
+	amdgpu_userq_cmd_begin(q);
+	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsWorkloadIsa,
+					   (uint8_t *)q->cmd_ptr + PCS_SHADER_OFFSET,
+					   PCS_TBA_OFFSET - PCS_SHADER_OFFSET, &shader_size), 0);
+	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsHostTrapIsa,
+					   (uint8_t *)q->cmd_ptr + PCS_TBA_OFFSET,
+					   PCS_TMA_OFFSET - PCS_TBA_OFFSET, &handler_size), 0);
+	trap.in.l2trap.tba_va = q->cmd_mc + PCS_TBA_OFFSET;
+	trap.in.l2trap.tba_sz = handler_size;
+	trap.in.l2trap.tma_va = q->cmd_mc + PCS_TMA_OFFSET;
+	trap.in.l2trap.tma_sz = sizeof(struct hosttrap_samples);
+	igt_assert_eq(drmIoctl(amdgpu_device_get_fd(dev), DRM_IOCTL_AMDGPU_VM, &trap), 0);
+	t->installed = true;
+
+	cmd = q->base_cmd;
+	amdgpu_dispatch_init(AMD_IP_COMPUTE, cmd, version);
+	amdgpu_dispatch_write_cumask(cmd, version);
+	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + PCS_SHADER_OFFSET, version,
+				 BACKEND_SE_GC_SHADER_EXEC_SUCCESS);
+	amdgpu_userq_compute_set_sh_reg(cmd, SH_REG(mmCOMPUTE_NUM_THREAD_X),
+					(uint32_t[]){ 32, 1, 1 }, 3);
+	amdgpu_userq_dispatch_direct(cmd, 1024, 1, 1, 0x8001); /* wave32 */
+	cmd->emit(cmd, PACKET3_COMPUTE(PACKET3_EVENT_WRITE, 0));
+	cmd->emit(cmd, 7 | (4 << 8)); /* CS_PARTIAL_FLUSH, event index 4 */
+	cmd->emit_aligned(cmd, 7, GFX_COMPUTE_NOP);
+	igt_assert(cmd->cdw * sizeof(uint32_t) <= PCS_SHADER_OFFSET);
+	return shader_size;
+}
+
+static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t major, uint32_t minor,
+				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t)
+{
+	struct drm_amdgpu_info_hw_ip gfx;
+	struct amdgpu_gpu_info gpu;
+	const struct amdgpu_ip_block_version *ip;
+	struct amdgpu_userq *q = &t->queue;
+	const volatile struct hosttrap_samples *samples;
+	struct timespec start;
+	uint64_t shader;
+	size_t shader_size;
+	char mcpu[32];
+	uint32_t count, gc;
+	int ret;
+
+	igt_assert_eq(amdgpu_query_hw_ip_info(dev, AMD_IP_COMPUTE, 0, &gfx), 0);
+	gc = gfx.ip_discovery_version; /* major:minor:revision, eight bits each */
+	igt_require_f((gc >> 16) == 11 || (gc >> 8) == 0x0c00,
+		      "Host-trap test shader supports GFX11 and GFX12.0\n");
+	igt_assert_eq(amdgpu_query_gpu_info(dev, &gpu), 0);
+	igt_assert_eq(setup_amdgpu_ip_blocks(major, minor, &gpu, dev), 0);
+	ip = amdgpu_userq_ip_require(dev, AMD_IP_COMPUTE);
+	igt_require(ip);
+	igt_require_f(amdgpu_llvm_asm_init() == 0, "LLVM assembler unavailable\n");
+	amdgpu_format_mcpu(gc >> 16, (gc >> 8) & 0xff, gc & 0xff, mcpu, sizeof(mcpu));
+
+	info.interval = info.interval_min;
+	ret = amdgpu_pc_sampling_create(dev, &info, &t->id);
+	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
+	igt_assert_eq(ret, 0);
+	t->peer = open_client(fd);
+	igt_assert_eq(amdgpu_pc_sampling_create(t->peer, &info, &t->peer_id), 0);
+
+	shader_size = prepare_hosttrap_work(dev, ip, t, mcpu, gc >> 16);
+	shader = q->cmd_mc + PCS_SHADER_OFFSET;
+	samples = (const void *)((uint8_t *)q->cmd_ptr + PCS_TMA_OFFSET);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, t->id), 0);
+	igt_gettime(&start);
+	do {
+		submit_pcs_work(dev, q);
+	} while (!samples->count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
+	igt_assert_eq(amdgpu_pc_sampling_start(t->peer, t->peer_id), 0);
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), 0);
+
+	count = samples->count;
+	igt_assert_f(count, "No host-trap PC recorded for shader at %#" PRIx64 "\n", shader);
+	igt_info("Host traps=%u, first PC=%#" PRIx64 ", shader=[%#" PRIx64 ", %#" PRIx64 ")\n",
+		 count, samples->pc[0], shader, shader + shader_size);
+	for (uint32_t i = 0; i < count && i < ARRAY_SIZE(samples->pc); i++) {
+		uint64_t pc = samples->pc[i];
+
+		igt_assert_f(pc >= shader && pc < shader + shader_size && !(pc & 3),
+			     "Sample %u has PC %#" PRIx64 " outside the shader instructions\n", i, pc);
+	}
+
+	/* Keep dispatching across multiple 16-slot sweeps at the GFX12.0 minimum interval. */
+	igt_gettime(&start);
+	do {
+		submit_pcs_work(dev, q);
+	} while (igt_nsec_elapsed(&start) < 100 * NSEC_PER_MSEC);
+	igt_assert_eq_u32(samples->count, count);
+	igt_assert_eq(amdgpu_pc_sampling_stop(t->peer, t->peer_id), 0);
+}
+
+int igt_main()
+{
+	struct drm_amdgpu_pcs_sample_info *formats, *hosttrap = NULL;
+	amdgpu_device_handle dev, peer;
+	uint32_t count, returned, version, major, minor;
+	int fd, ret;
+	static struct hosttrap_test samples;
+
+	igt_fixture() {
+		fd = drm_open_driver_render(DRIVER_AMDGPU);
+		igt_assert_eq(amdgpu_device_initialize2(fd, false, &major, &minor, &dev), 0);
+		ret = amdgpu_profiler_version(dev, &version);
+		igt_require(ret != -EINVAL && ret != -ENOTTY);
+		igt_assert_eq(ret, 0);
+		igt_require(version >= 2);
+
+		ret = amdgpu_pc_sampling_query_capabilities(dev, NULL, 0, AMDGPU_PCS_QUERY_TYPE_FULL,
+							    &count, NULL);
+		igt_require_f(ret != -EOPNOTSUPP && ret != -ENODEV, "PC sampling unavailable\n");
+		igt_assert_eq(ret, 0);
+		igt_assert(count);
+		formats = calloc(count, sizeof(*formats));
+		igt_assert(formats);
+		igt_assert_eq(amdgpu_pc_sampling_query_capabilities(dev, formats, count,
+			      AMDGPU_PCS_QUERY_TYPE_FULL, &returned, NULL), 0);
+		igt_assert_eq_u32(returned, count);
+		for (uint32_t i = 0; i < count; i++)
+			if (formats[i].method == AMDGPU_PCS_METHOD_HOSTTRAP &&
+			    formats[i].type == AMDGPU_PCS_TYPE_TIME_US)
+				hosttrap = &formats[i];
+	}
+
+	igt_describe("Enumerate the full set of sampling formats and check query bounds.");
+	igt_subtest("capabilities")
+		test_capabilities(dev, formats, count);
+
+	igt_subtest_group() {
+		igt_fixture() {
+			igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
+			peer = open_client(fd);
+		}
+
+		igt_describe("Check host-trap session transitions and the raw destroy ioctl.");
+		igt_subtest("session-lifecycle")
+			test_lifecycle(peer, *hosttrap);
+
+		/* A fresh DRM file releases any session left by a failed lifecycle test. */
+		igt_fixture() {
+			amdgpu_device_deinitialize(peer);
+			peer = open_client(fd);
+		}
+
+		igt_describe("Verify session ownership and interval sharing between independent DRM files.");
+		igt_subtest("file-sharing")
+			test_sharing(dev, peer, *hosttrap);
+
+		igt_fixture() {
+			amdgpu_device_deinitialize(peer);
+		}
+	}
+
+	igt_describe("Close two active sampling clients and let another file use a different interval.");
+	igt_subtest("close-active-session") {
+		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
+		test_close_active_session(fd, dev, *hosttrap, formats, count);
+	}
+
+	igt_describe("Check sampled PCs against a running shader and stop recording while a peer samples.");
+	igt_subtest("hosttrap-samples") {
+		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
+		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples);
+	}
+
+	igt_fixture() {
+		if (samples.peer_id)
+			igt_assert_eq(amdgpu_pc_sampling_destroy(samples.peer, samples.peer_id), 0);
+		if (samples.peer)
+			amdgpu_device_deinitialize(samples.peer);
+		if (samples.id)
+			igt_assert_eq(amdgpu_pc_sampling_destroy(dev, samples.id), 0);
+		if (samples.installed) {
+			union drm_amdgpu_vm clear = { .in.op = AMDGPU_VM_OP_CLEAR_L2_TRAP };
+
+			igt_assert_eq(drmIoctl(fd, DRM_IOCTL_AMDGPU_VM, &clear), 0);
+		}
+		if (samples.queue_ready)
+			amdgpu_userq_fini(dev, &samples.queue);
+		free(formats);
+		amdgpu_device_deinitialize(dev);
+		drm_close_driver(fd);
+	}
+}
diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
index ff537e3d0..39ed98f8e 100644
--- a/tests/amdgpu/meson.build
+++ b/tests/amdgpu/meson.build
@@ -78,6 +78,9 @@ if libdrm_amdgpu.found()
 		if cc.has_function('amdgpu_profiler_set_pmc', prefix : '#include <amdgpu.h>', dependencies : libdrm_amdgpu)
 			amdgpu_progs += [ 'amd_pmc' ]
 		endif
+		if cc.has_function('amdgpu_pc_sampling_create', prefix : '#include <amdgpu.h>', dependencies : libdrm_amdgpu)
+			amdgpu_progs += [ 'amd_pcs' ]
+		endif
 		if cc.has_header_symbol('amdgpu.h', 'amdgpu_modify_userqueue', dependencies : libdrm_amdgpu)
 			amdgpu_progs += [ 'amd_userq_update',]
 			amdgpu_progs += [ 'amd_evict',]
-- 
2.50.1

