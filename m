Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCA5606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yRiMzX28
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FCEF10E072;
	Mon, 14 Dec 2026 09:23:47 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011052.outbound.protection.outlook.com [52.101.57.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2CFF10F3E5
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 09:20:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tzo6Qh47g6iozHiBbSsbZSc7dRVAQ8PFfoLRhIyV+PF90rH2ZPX1cn+6BKl1Gs9fAmE5wNM5MW9rQ1AZkicPlIJE3IrdBgS5bluTLScN3Dxd1yz9oOtM8C6Edmx1llQYZQLls8XVZ1jI115Tj0lsOsMrbPp3LvySrBYsBopMhvndo2TBaKS54cF96LhfIQHkjF7zYYCA3XstgOv/ARSdlc3F0Gvo+i3Bu1EppuXPRaU/xpqbeTaxo3NAFL7/dKhmIwmwlTX+lDN3U9y/45MaPw0E84vT0hrABbvPm9cPUI+jY8chjD5+2rmijRhGymNQH84NAbknIKdQPdESJVsN2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e2hbEh9Jmafq+1Lq60WwVHfG0PAm7KENoVEKJjWlwR8=;
 b=DkT/nCXk65OtL3TfsdgJFJlKrYMHsycbkZ5ecnWcCr6JMnUMDLDkUSVnM+1MS0VhQvbYapW+n6UCqCWEyyQzaexBd2y4dhvZ1DTzVlyHwAAPlUYkGrSZGtZpiYhjOVx9NENoJKdj0LRXBgAKQARMMEwzC3VVRjD+/EHos3Gc8kSDKrVmk5FA4ZmXYxqUuajUccGvmXBesswNCBL1K6W3MkBHPMao9OvQsDItlTrV4C8Rg3IH52olAZ/dQ9tPsXgVQH2u13NVZBOkk/9QRd7xWWUNgcMKuAavCiKssSpeZDupqyfPwEaN5ygn2kvcyOaIL5/xX1ScJ+YTkw5OkEyP3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e2hbEh9Jmafq+1Lq60WwVHfG0PAm7KENoVEKJjWlwR8=;
 b=yRiMzX280mj7PJGsyq7iqdjzzKE20XaM1ExUfP47b8ap39Yx21EWHfcBNhQLE76Ij9/KnnmIVyBz7XyGFoJAHZEKzP0l8ZDeBxiaC8AK+dAmi02NLQh1SKQDGY9GiE9JZMUcpGbe6Kw7uSsdMF91kbiM+e4Db9e0ZOb79rxpKsI=
Received: from BN9PR03CA0258.namprd03.prod.outlook.com (2603:10b6:408:ff::23)
 by PH7PR12MB9104.namprd12.prod.outlook.com (2603:10b6:510:2f3::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:20:34 +0000
Received: from BN7PEPF00000093.namprd03.prod.outlook.com
 (2603:10b6:408:ff:cafe::a7) by BN9PR03CA0258.outlook.office365.com
 (2603:10b6:408:ff::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 09:20:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF00000093.mail.protection.outlook.com (10.167.245.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:20:34 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 03:20:33 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 03:20:31 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 <James.Zhu@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH i-g-t 2/7] tests/amdgpu: add PMC control and CPF counter tests
Date: Mon, 14 Dec 2026 17:19:21 +0800
Message-ID: <20261214092029.1179937-2-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
References: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000093:EE_|PH7PR12MB9104:EE_
X-MS-Office365-Filtering-Correlation-Id: ce0dd44b-4ec7-4ec1-3e0a-08df59c381e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|261021135927099003|10067099003|261028144727099003|261026130827099003|261026121527099003|261026135527099003|261026140227099003|261102123227099003|261022115727099003|261021133027099003|261021123027099003|261021130227099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: JTsHWAkChhiebagVYN1CWxJyk0yP0YxU6duP8PJPR9KbRvRYC29brMX3XQeUedbBRHdFwfW9v8MJDLvPRk7cuy2na+J3on46B1+Rar8dPlKo1EY8Lpe1A89gHqdfBOcE8+MZP5ky+m9A8Am//oHAN1DRWv5U/jZx2eTqjhAaJow6wHoP84d8jUZ1zX9HYvAKAdM00Za5PlqdNonT6ADGdzgINcBzwCfsGv8ylEmqer3WaUxUWJmYLfpk82hojJtvs6UQQclp+pDQZbPt99nEr2sXf08RH9l/2nsrN+mT1E2YDCrt/wOFIGZ2Jfv5iltgDljsRtytp71nCw7oi82LS9XT9kJ8vrtIzZH9ogkE97m1KHEvhS+ZTMgQati0YQcnwz0G6egGDVeVruOQ5RpTDF+/NoRfJrJW/Vn0RvBd9SilS7IifWe0T4/Vr9NaJGQmQlKuh0ZYPpyFEx9ks/8OS2rDR4TTM7GRxFdC2BcFCMDLrPTR3vkCjl7qL9lVSYxSpqpxgH0CuXF2sYd662e4qUFGeMpudOInI18yIlYZr+Deb9wDEjM7jpXdPkPXhkOaeMq0npR1oaBOK2j4tOTQmBevX9+LPJdTsEp3H9DmUaRmSettTdRAAcyGg3t3VSH+m4vBWS7SkGs2WCEfrhORcSAbQLyq1wyqfOuRsiSETudTe+DyyuiLpcb55l1lOo8ypR5Vazwv5Fz0ZjL6HjW0QA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(261021135927099003)(10067099003)(261028144727099003)(261026130827099003)(261026121527099003)(261026135527099003)(261026140227099003)(261102123227099003)(261022115727099003)(261021133027099003)(261021123027099003)(261021130227099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hkraqrQqzXXITo22wtHSBa7UJA7e0WUn15Bii4gBTULCenBEyDCD7p2JEpaIyFVqLufkjT/kf3w42rGljSgKN/Bia1u36gZI4OTn27Xa9B1u2u6n2J8lJuJfJWPhsfeHhrUuVcfFvrkEHzKsqFxMUipGuCmmo8xdFQqQxs/q3CJ2A6sduehLqYJoi00cC2jYMgy2m5uVL/eKdV0j+umcH1XKBzviJzB75IxdcvW90xzXaHootY6RA84c+uinjHm4xZ/ICJlRLwl5Vbp1KoI/yRkU069ldJliSuxUqN49n+QDzsBlXv4Io7S9R/RCdxYJqVgms5U4/nWCyEtPPk+XNIVZM7ncjU+9lJxzrP5L51TFnXqxryWT8WsCq8BqW2kOQyBaMvU5gBONJ2xHFtwJCP7Q52NmsbKGHBY/HccdZ1kNpZp8HMEuiz3AEp6GvV+v
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:20:34.2319 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ce0dd44b-4ec7-4ec1-3e0a-08df59c381e6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000093.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9104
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

Check profiler ownership, permissions and PMC state on compute user
queues. Validate CPF event selection, counter modes, carry and workload
scaling on GFX10 through GFX12.

Cc: James Zhu <James.Zhu@amd.com>
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian Koenig <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 lib/amdgpu/amd_ip_blocks.h |   1 +
 lib/amdgpu/amd_pmc.c       | 262 ++++++++++++++++++++++
 lib/amdgpu/amd_pmc.h       |  61 ++++++
 lib/amdgpu/amd_registers.h |  11 +
 lib/amdgpu/amd_userq.c     |   2 +
 lib/meson.build            |   4 +
 tests/amdgpu/amd_pmc.c     | 437 +++++++++++++++++++++++++++++++++++++
 tests/amdgpu/meson.build   |   3 +
 8 files changed, 781 insertions(+)
 create mode 100644 lib/amdgpu/amd_pmc.c
 create mode 100644 lib/amdgpu/amd_pmc.h
 create mode 100644 tests/amdgpu/amd_pmc.c

diff --git a/lib/amdgpu/amd_ip_blocks.h b/lib/amdgpu/amd_ip_blocks.h
index b2f08de9d..793694d3d 100644
--- a/lib/amdgpu/amd_ip_blocks.h
+++ b/lib/amdgpu/amd_ip_blocks.h
@@ -138,6 +138,7 @@ struct amdgpu_userq_bo {
 enum uq_submission_mode {
 	UQ_SUBMIT_NORMAL,        /* Full synchronization (fence-backed) */
 	UQ_SUBMIT_NO_SYNC,       /* Doorbell-only, no completion fence */
+	UQ_SUBMIT_ASYNC,         /* Signal the syncobj, caller waits before reusing the IB */
 };
 
 #define for_each_test(t, T) for(typeof(*T) *t = T; t->name; t++)
diff --git a/lib/amdgpu/amd_pmc.c b/lib/amdgpu/amd_pmc.c
new file mode 100644
index 000000000..dbe891582
--- /dev/null
+++ b/lib/amdgpu/amd_pmc.c
@@ -0,0 +1,262 @@
+// SPDX-License-Identifier: MIT
+/* Copyright 2026 Advanced Micro Devices, Inc. */
+
+#include <amdgpu_drm.h>
+
+#include "igt.h"
+#include "amd_pmc.h"
+#include "amd_PM4.h"
+#include "amd_registers.h"
+#include "amd_userq.h"
+#include "compute_utils/amd_dispatch_helpers.h"
+#include "shaders/amd_shaders.h"
+
+#define SPM_PERFMON_START         (1u << 4)
+#define PERFMON_START             1
+#define PERFMON_STOP              2
+#define PERFMON_SAMPLE_ENABLE     (1u << 10)
+#define PACKET3_COPY_DATA         0x40
+#define COPY_DATA_DST_TC_L2       (2u << 8)
+#define EVENT_CS_PARTIAL_FLUSH    (7u | (4u << 8)) /* event type 7, index 4 */
+
+/* The first 4 KiB contains the IB, aligned shader and register readback. */
+#define SHADER_DW                 512
+#define RESULT_DW                 768
+
+enum cpf_result {
+	SELECT0, SELECT1, COUNTER1_SELECT, CONTROL, RING_SIZE,
+	COUNT0_LO, COUNT0_HI, COUNT1_LO, COUNT1_HI,
+	FROZEN0_LO, FROZEN0_HI, FROZEN1_LO, FROZEN1_HI,
+	NUM_RESULTS
+};
+
+static void begin_ib(struct amdgpu_userq *q)
+{
+	igt_assert(q->cmd_size >= (RESULT_DW + NUM_RESULTS) * sizeof(uint32_t));
+	amdgpu_userq_cmd_begin(q);
+	memset(q->cmd_ptr + RESULT_DW, 0xff, NUM_RESULTS * sizeof(uint32_t));
+}
+
+static void submit_ib(amdgpu_device_handle device, struct amdgpu_userq *q)
+{
+	struct amdgpu_cmd_base *cmd = q->base_cmd;
+	struct timespec now;
+
+	cmd->emit_aligned(cmd, 7, GFX_COMPUTE_NOP);
+	igt_assert(cmd->cdw <= SHADER_DW);
+	igt_assert_eq(clock_gettime(CLOCK_MONOTONIC, &now), 0);
+	q->ring_context->time_out = (now.tv_sec + 5ULL) * NSEC_PER_SEC + now.tv_nsec;
+	amdgpu_userq_cmd_submit(device, q);
+}
+
+/* AQLprofile BuildWriteUConfigRegPacket: PM4 encodes a relative dword offset. */
+static void set_uconfig(struct amdgpu_cmd_base *cmd, uint32_t reg, uint32_t value)
+{
+	cmd->emit(cmd, PACKET3_COMPUTE(PACKET3_SET_UCONFIG_REG, 1));
+	cmd->emit(cmd, reg - PACKET3_SET_UCONFIG_REG_START);
+	cmd->emit(cmd, value);
+}
+
+/* COPY_DATA takes an absolute register dword offset and a destination byte VA. */
+static void copy_reg(struct amdgpu_userq *q, uint32_t reg, unsigned int slot)
+{
+	struct amdgpu_cmd_base *cmd = q->base_cmd;
+	uint64_t addr = q->cmd_mc + (RESULT_DW + slot) * sizeof(uint32_t);
+
+	cmd->emit(cmd, PACKET3_COMPUTE(PACKET3_COPY_DATA, 4));
+	cmd->emit(cmd, COPY_DATA_DST_TC_L2 | WR_CONFIRM);
+	cmd->emit(cmd, reg);
+	cmd->emit(cmd, 0);
+	cmd->emit(cmd, lower_32_bits(addr));
+	cmd->emit(cmd, upper_32_bits(addr));
+}
+
+uint32_t amd_pmc_queue_enable_value(amdgpu_device_handle device, struct amdgpu_userq *q)
+{
+	begin_ib(q);
+	copy_reg(q, mmCOMPUTE_PERFCOUNT_ENABLE, CONTROL);
+	submit_ib(device, q);
+	return q->cmd_ptr[RESULT_DW + CONTROL];
+}
+
+/* Match the buffer descriptor and wave64 layout of the IGT buffer-clear shader. */
+void amd_pmc_submit_work(amdgpu_device_handle dev, struct amdgpu_userq *q,
+			 unsigned int gfx_major, uint32_t marker)
+{
+	static const uint32_t format[] = {
+		[10] = 0x1104bfac, [11] = 0x1003dfac, [12] = 0x1203dfac,
+	};
+	struct amdgpu_cmd_base *cmd = q->base_cmd;
+	uint64_t dst = q->cmd_mc + AMD_PMC_OUTPUT_OFFSET;
+	const uint32_t records = AMD_PMC_OUTPUT_SIZE / 16;
+	uint32_t user_data[] = {
+		lower_32_bits(dst), upper_32_bits(dst) | (16u << 16), records, 0,
+		marker, marker, marker, marker,
+	};
+
+	igt_assert(gfx_major >= 10 && gfx_major <= 12);
+	igt_assert(q->cmd_size >= AMD_PMC_WORK_SIZE);
+	user_data[3] = format[gfx_major];
+	begin_ib(q);
+	igt_assert_eq(amdgpu_dispatch_load_cs_shader((uint8_t *)(q->cmd_ptr + SHADER_DW),
+						     CS_BUFFERCLEAR, gfx_major), 0);
+	amdgpu_dispatch_init(AMD_IP_COMPUTE, cmd, gfx_major);
+	amdgpu_dispatch_write_cumask(cmd, gfx_major);
+	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + SHADER_DW * sizeof(uint32_t), gfx_major,
+				 BACKEND_SE_GC_SHADER_EXEC_SUCCESS);
+	amdgpu_userq_compute_set_sh_reg(cmd, SH_REG(mmCOMPUTE_USER_DATA_0),
+					user_data, ARRAY_SIZE(user_data));
+	amdgpu_userq_dispatch_direct(cmd, records / 64, 1, 1, 1);
+	cmd->emit(cmd, PACKET3_COMPUTE(PACKET3_EVENT_WRITE, 0));
+	cmd->emit(cmd, EVENT_CS_PARTIAL_FLUSH);
+	q->ring_context->submit_mode = UQ_SUBMIT_ASYNC;
+	submit_ib(dev, q);
+	q->ring_context->submit_mode = UQ_SUBMIT_NORMAL;
+}
+
+void amd_pmc_wait_work(amdgpu_device_handle dev, struct amdgpu_userq *q, uint32_t marker)
+{
+	struct amdgpu_ring_context *ring = q->ring_context;
+	const uint32_t *output = q->cmd_ptr + AMD_PMC_OUTPUT_OFFSET / sizeof(*output);
+
+	igt_assert_eq(amdgpu_cs_syncobj_wait(dev, &ring->timeline_syncobj_handle, 1,
+					     ring->time_out, 0, NULL), 0);
+	for (unsigned int i = 0; i < AMD_PMC_OUTPUT_SIZE / sizeof(*output); i++)
+		igt_assert_eq_u32(output[i], marker);
+}
+
+static void copy_selectors(struct amdgpu_userq *q)
+{
+	copy_reg(q, mmCPF_PERFCOUNTER0_SELECT, SELECT0);
+	copy_reg(q, mmCPF_PERFCOUNTER0_SELECT1, SELECT1);
+	copy_reg(q, mmCPF_PERFCOUNTER1_SELECT, COUNTER1_SELECT);
+}
+
+static void read_idle_state(struct amd_pmc *pmc)
+{
+	struct amdgpu_userq *q = pmc->queue;
+	const uint32_t *result = q->cmd_ptr + RESULT_DW;
+	uint32_t control;
+
+	begin_ib(q);
+	copy_reg(q, mmCP_PERFMON_CNTL, CONTROL);
+	copy_reg(q, mmRLC_SPM_PERFMON_RING_SIZE, RING_SIZE);
+	copy_selectors(q);
+	submit_ib(pmc->device, q);
+	control = result[CONTROL];
+	igt_assert_neq_u32(control, UINT32_MAX);
+	/* GFX10 stable pstate may start SPM with an empty ring. Preserve it. */
+	igt_require_f(!control || (pmc->gfx_major == 10 && control == SPM_PERFMON_START &&
+				   !result[RING_SIZE]), "CP_PERFMON_CNTL busy (%#x)\n", control);
+	pmc->idle_control = control;
+	pmc->saved_select0 = result[SELECT0];
+	pmc->saved_select1 = result[SELECT1];
+	pmc->saved_counter1 = result[COUNTER1_SELECT];
+}
+
+void amd_pmc_open(struct amd_pmc *pmc, amdgpu_device_handle device,
+		  struct amdgpu_userq *q, unsigned int gfx_major)
+{
+	int ret;
+
+	pmc->device = device;
+	pmc->queue = q;
+	pmc->gfx_major = gfx_major;
+	read_idle_state(pmc);
+	igt_assert_eq(amdgpu_cs_ctx_create(device, &pmc->ctx), 0);
+	ret = amdgpu_cs_ctx_stable_pstate(pmc->ctx, AMDGPU_CTX_OP_SET_STABLE_PSTATE,
+					  AMDGPU_CTX_STABLE_PSTATE_STANDARD, NULL);
+	igt_require_f(ret != -EBUSY && ret != -EOPNOTSUPP, "Stable profiling state unavailable\n");
+	igt_assert_eq(ret, 0);
+	read_idle_state(pmc);
+}
+
+void amd_pmc_close(struct amd_pmc *pmc)
+{
+	if (pmc->ctx)
+		igt_assert_eq(amdgpu_cs_ctx_free(pmc->ctx), 0);
+}
+
+static void dispatch(struct amdgpu_cmd_base *cmd, unsigned int count)
+{
+	/* One wave32 per workgroup. Wait for the last dispatch before sampling. */
+	for (unsigned int i = 0; i < count; i++)
+		amdgpu_userq_dispatch_direct(cmd, 16, 1, 1, 0x8001);
+	cmd->emit(cmd, PACKET3_COMPUTE(PACKET3_EVENT_WRITE, 0));
+	cmd->emit(cmd, EVENT_CS_PARTIAL_FLUSH);
+}
+
+static void latch_counters(struct amd_pmc *pmc, unsigned int slot)
+{
+	struct amdgpu_userq *q = pmc->queue;
+	uint32_t stopped = pmc->idle_control | PERFMON_STOP;
+
+	/* Order STOP before SAMPLE, also when re-latching a frozen window. */
+	set_uconfig(q->base_cmd, mmCP_PERFMON_CNTL, stopped);
+	copy_reg(q, mmCP_PERFMON_CNTL, CONTROL);
+	set_uconfig(q->base_cmd, mmCP_PERFMON_CNTL, stopped | PERFMON_SAMPLE_ENABLE);
+	copy_reg(q, mmCPF_PERFCOUNTER0_LO, slot);
+	copy_reg(q, mmCPF_PERFCOUNTER0_LO + 1, slot + 1);
+	copy_reg(q, mmCPF_PERFCOUNTER1_LO, slot + 2);
+	copy_reg(q, mmCPF_PERFCOUNTER1_LO + 1, slot + 3);
+}
+
+static struct amd_pmc_sample sample_at(const uint32_t *values)
+{
+	return (struct amd_pmc_sample) {
+		.counter0 = (uint64_t)values[1] << 32 | values[0],
+		.counter1 = (uint64_t)values[3] << 32 | values[2],
+	};
+}
+
+struct amd_pmc_sample amd_pmc_measure(struct amd_pmc *pmc, const struct amd_pmc_config *config,
+				      unsigned int dispatches, struct amd_pmc_sample *frozen)
+{
+	struct amdgpu_userq *q = pmc->queue;
+	struct amdgpu_cmd_base *cmd = q->base_cmd;
+	const uint32_t *result = q->cmd_ptr + RESULT_DW;
+	uint32_t paired;
+
+	igt_assert(dispatches <= 32);
+	igt_assert(config->event0 <= 0x3ff && config->event1 <= 0x3ff);
+	/* Program all four PMC0 lanes identically, with SPM_MODE off. */
+	paired = (uint32_t)config->mode0 << 28 | (uint32_t)config->mode0 << 24 |
+		 config->event0 << 10 | config->event0;
+	begin_ib(q);
+	q->cmd_ptr[SHADER_DW] = pmc->gfx_major == 10 ? 0xbf810000 : 0xbfb00000; /* s_endpgm */
+	amdgpu_dispatch_init(AMD_IP_COMPUTE, cmd, pmc->gfx_major);
+	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + SHADER_DW * sizeof(uint32_t), pmc->gfx_major,
+				 BACKEND_SE_GC_SHADER_EXEC_SUCCESS);
+	amdgpu_userq_compute_set_sh_reg(cmd, SH_REG(mmCOMPUTE_NUM_THREAD_X),
+					(uint32_t[]){ 32, 1, 1 }, 3);
+
+	set_uconfig(cmd, mmCP_PERFMON_CNTL, pmc->idle_control);
+	set_uconfig(cmd, mmCPF_PERFCOUNTER0_SELECT, paired);
+	set_uconfig(cmd, mmCPF_PERFCOUNTER0_SELECT1, paired);
+	set_uconfig(cmd, mmCPF_PERFCOUNTER1_SELECT, config->event1);
+	copy_selectors(q);
+	if (config->seed0)
+		set_uconfig(cmd, mmCPF_PERFCOUNTER0_LO, config->seed0);
+
+	set_uconfig(cmd, mmCP_PERFMON_CNTL, pmc->idle_control | PERFMON_START);
+	dispatch(cmd, dispatches);
+	latch_counters(pmc, COUNT0_LO);
+	if (frozen) {
+		dispatch(cmd, 1);
+		latch_counters(pmc, FROZEN0_LO);
+	}
+
+	/* Restore in the same IB, before the CPU can fail a result assertion. */
+	set_uconfig(cmd, mmCP_PERFMON_CNTL, pmc->idle_control);
+	set_uconfig(cmd, mmCPF_PERFCOUNTER0_SELECT, pmc->saved_select0);
+	set_uconfig(cmd, mmCPF_PERFCOUNTER0_SELECT1, pmc->saved_select1);
+	set_uconfig(cmd, mmCPF_PERFCOUNTER1_SELECT, pmc->saved_counter1);
+	submit_ib(pmc->device, q);
+	igt_assert_eq_u32(result[SELECT0], paired);
+	igt_assert_eq_u32(result[SELECT1], paired);
+	igt_assert_eq_u32(result[COUNTER1_SELECT] & 0xf00003ff, config->event1);
+	igt_assert_eq_u32(result[CONTROL], pmc->idle_control | PERFMON_STOP);
+	if (frozen)
+		*frozen = sample_at(result + FROZEN0_LO);
+	return sample_at(result + COUNT0_LO);
+}
diff --git a/lib/amdgpu/amd_pmc.h b/lib/amdgpu/amd_pmc.h
new file mode 100644
index 000000000..85f1dac7c
--- /dev/null
+++ b/lib/amdgpu/amd_pmc.h
@@ -0,0 +1,61 @@
+/* SPDX-License-Identifier: MIT */
+/* Copyright 2026 Advanced Micro Devices, Inc. */
+
+#ifndef AMD_PMC_H
+#define AMD_PMC_H
+
+#include <amdgpu.h>
+#include <stdint.h>
+
+struct amdgpu_userq;
+
+enum amd_cpf_event {
+	CPF_ALWAYS_COUNT = 0,
+	CPF_TCIU_READ_REQUEST_SENT = 23,
+	CPF_STAT_BUSY = 24,
+};
+
+enum amd_cpf_mode {
+	CPF_ACCUM = 0,
+	CPF_ACTIVE_CYCLES = 1,
+	CPF_MAX = 2,
+	CPF_INACTIVE_CYCLES = 9,
+};
+
+struct amd_pmc_sample {
+	uint64_t counter0, counter1;
+};
+
+struct amd_pmc_config {
+	unsigned int event0, event1;
+	enum amd_cpf_mode mode0;
+	uint32_t seed0;
+};
+
+struct amd_pmc {
+	amdgpu_device_handle device;
+	amdgpu_context_handle ctx;
+	struct amdgpu_userq *queue;
+	unsigned int gfx_major;
+	uint32_t idle_control, saved_select0, saved_select1, saved_counter1;
+};
+
+/* The caller holds the profiler reservation and has enabled the compute queue. */
+void amd_pmc_open(struct amd_pmc *pmc, amdgpu_device_handle device,
+		  struct amdgpu_userq *queue, unsigned int gfx_major);
+void amd_pmc_close(struct amd_pmc *pmc);
+
+/* If frozen is supplied, dispatch once more after STOP and sample again. */
+struct amd_pmc_sample amd_pmc_measure(struct amd_pmc *pmc, const struct amd_pmc_config *config,
+				      unsigned int dispatches, struct amd_pmc_sample *frozen);
+uint32_t amd_pmc_queue_enable_value(amdgpu_device_handle device, struct amdgpu_userq *queue);
+
+/* Command/shader page followed by the buffer-clear dispatch output. */
+#define AMD_PMC_OUTPUT_OFFSET 4096
+#define AMD_PMC_OUTPUT_SIZE   (64 * 1024)
+#define AMD_PMC_WORK_SIZE     (AMD_PMC_OUTPUT_OFFSET + AMD_PMC_OUTPUT_SIZE)
+void amd_pmc_submit_work(amdgpu_device_handle dev, struct amdgpu_userq *q,
+			 unsigned int gfx_major, uint32_t marker);
+void amd_pmc_wait_work(amdgpu_device_handle dev, struct amdgpu_userq *q, uint32_t marker);
+
+#endif
diff --git a/lib/amdgpu/amd_registers.h b/lib/amdgpu/amd_registers.h
index ef87736a2..e93b62628 100644
--- a/lib/amdgpu/amd_registers.h
+++ b/lib/amdgpu/amd_registers.h
@@ -44,6 +44,7 @@ enum general_reg {
 #define PACKET3_SET_SH_REG_START		0x00002c00
 #define mmCOMPUTE_START_X			0x2e04
 #define mmCOMPUTE_NUM_THREAD_X			0x2e07
+#define mmCOMPUTE_PERFCOUNT_ENABLE		0x2e0b
 #define mmCOMPUTE_PGM_LO			0x2e0c
 #define mmCOMPUTE_DISPATCH_SCRATCH_BASE_LO	0x2e10
 #define mmCOMPUTE_DISPATCH_SCRATCH_BASE_HI	0x2e11
@@ -54,6 +55,16 @@ enum general_reg {
 #define mmCOMPUTE_PGM_RSRC3			0x2e28
 #define mmCOMPUTE_USER_DATA_0			0x2e40
 
+/* Absolute dword offsets from the GFX10/11/12 register maps. */
+#define PACKET3_SET_UCONFIG_REG_START     0xc000
+#define mmCPF_PERFCOUNTER0_SELECT         (0x3601c / 4)
+#define mmCPF_PERFCOUNTER0_SELECT1        (0x36018 / 4)
+#define mmCPF_PERFCOUNTER1_SELECT         (0x36014 / 4)
+#define mmCPF_PERFCOUNTER0_LO             (0x34028 / 4)
+#define mmCPF_PERFCOUNTER1_LO             (0x34020 / 4)
+#define mmRLC_SPM_PERFMON_RING_SIZE       (0x3720c / 4)
+#define mmCP_PERFMON_CNTL                 (0x36020 / 4)
+
 /* PM4 SET_SH_REG register-field offset for a named compute register. */
 #define SH_REG(mmreg)		((mmreg) - PACKET3_SET_SH_REG_START)
 
diff --git a/lib/amdgpu/amd_userq.c b/lib/amdgpu/amd_userq.c
index a9118da6c..93f53f19a 100644
--- a/lib/amdgpu/amd_userq.c
+++ b/lib/amdgpu/amd_userq.c
@@ -222,6 +222,8 @@ void amdgpu_user_queue_submit(amdgpu_device_handle device, struct amdgpu_ring_co
 
 	r = amdgpu_userq_signal(device, &signal_data);
 	igt_assert_eq(r, 0);
+	if (ring_context->submit_mode == UQ_SUBMIT_ASYNC)
+		return;
 
 	r = amdgpu_cs_syncobj_wait(device, &ring_context->timeline_syncobj_handle, 1, timeout,
 				   DRM_SYNCOBJ_WAIT_FLAGS_WAIT_ALL, NULL);
diff --git a/lib/meson.build b/lib/meson.build
index 943fd86aa..a87613324 100644
--- a/lib/meson.build
+++ b/lib/meson.build
@@ -199,6 +199,10 @@ if libdrm_amdgpu.found()
 		warning('libdrm <= 2.4.99 found, amdgpu_cs_query_reset_state2 not applicable')
 	endif
 
+	if libdrm_amdgpu.version().version_compare('> 2.4.109')
+		lib_sources += [ 'amdgpu/amd_pmc.c' ]
+	endif
+
 	# Optional runtime ISA assembly via external llvm-mc tool (no lib dependency needed)
 	llvm_mc_prog = find_program(['llvm-mc-20','llvm-mc-19','llvm-mc-18','llvm-mc'], required : false)
 	if llvm_mc_prog.found()
diff --git a/tests/amdgpu/amd_pmc.c b/tests/amdgpu/amd_pmc.c
new file mode 100644
index 000000000..13e651991
--- /dev/null
+++ b/tests/amdgpu/amd_pmc.c
@@ -0,0 +1,437 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ */
+
+#include <amdgpu_drm.h>
+#include <amdgpu.h>
+
+#include "igt.h"
+#include "lib/amdgpu/amd_pmc.h"
+#include "lib/amdgpu/amd_userq.h"
+
+IGT_TEST_DESCRIPTION("Verify AMDGPU profiler control on compute user queues and global CPF counters on GFX10 through GFX12.");
+
+struct pmc_queue {
+	amdgpu_device_handle device;
+	struct amdgpu_userq queue;
+};
+
+struct pmc_test {
+	amdgpu_device_handle owner, client, peer;
+	uint32_t major, minor;
+	struct drm_amdgpu_info_hw_ip gfx;
+	struct amd_pmc pmc;
+	struct pmc_queue queues[3];
+	unsigned int num_queues;
+};
+
+static amdgpu_device_handle open_device(int fd, uint32_t *major, uint32_t *minor)
+{
+	amdgpu_device_handle device;
+	int client = drm_reopen_driver(fd);
+	int ret;
+
+	ret = amdgpu_device_initialize2(client, false, major, minor, &device);
+	close(client);
+	igt_assert_eq(ret, 0);
+	return device;
+}
+
+static void test_reservation(struct pmc_test *t)
+{
+	struct drm_amdgpu_profiler_args args = {
+		.op = AMDGPU_PROFILER_OP_RESERVE,
+		.reserve = AMDGPU_PROFILER_RESERVE,
+	};
+	int alias = dup(amdgpu_device_get_fd(t->owner));
+	int ret;
+
+	igt_assert_fd(alias);
+	ret = drmCommandWriteRead(alias, DRM_AMDGPU_PROFILER, &args, sizeof(args));
+	close(alias);
+	igt_assert_eq(ret, -EALREADY);
+
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RESERVE), -EPERM);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RELEASE), -EPERM);
+	igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RELEASE), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RESERVE), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RELEASE), 0);
+}
+
+static void test_pmc_ownership(struct pmc_test *t)
+{
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->client, 1), -EBUSY);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), 0);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->client, 0), -EBUSY);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 0), 0);
+
+	igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RELEASE), 0);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), -EBUSY);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RESERVE), 0);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->client, 0), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_CLEAR_RESERVATION), 0);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->client, 1), -EBUSY);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), -EBUSY);
+}
+
+static void test_clear_reservation(struct pmc_test *t)
+{
+	/* Clear only the reservation that this test acquired. */
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_CLEAR_RESERVATION), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RELEASE), -EPERM);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RELEASE), -EPERM);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RESERVE), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RELEASE), 0);
+}
+
+static void test_invalid_arguments(struct pmc_test *t)
+{
+	struct drm_amdgpu_profiler_args args = {
+		.op = AMDGPU_PROFILER_OP_PMC,
+		.pad = { 1 },
+	};
+	int fd = amdgpu_device_get_fd(t->owner);
+
+	igt_assert_eq(drmCommandWriteRead(fd, DRM_AMDGPU_PROFILER,
+					 &args, sizeof(args)), -EINVAL);
+	igt_assert_eq(amdgpu_profiler_reservation(t->owner, UINT8_MAX), -EINVAL);
+	args.pad[0] = 0;
+	args.perfcount_enable = 2;
+	igt_assert_eq(drmCommandWriteRead(fd, DRM_AMDGPU_PROFILER, &args, sizeof(args)), -EINVAL);
+	igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RESERVE), -EALREADY);
+}
+
+static void test_unprivileged(struct pmc_test *t)
+{
+	igt_require(geteuid() == 0);
+	igt_fork(child, 1) {
+		igt_drop_root();
+		igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), -EPERM);
+		igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RELEASE), -EPERM);
+		igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_CLEAR_RESERVATION), -EPERM);
+	}
+	igt_waitchildren();
+	igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RESERVE), -EALREADY);
+}
+
+static void check_queue_pmc(amdgpu_device_handle device, struct amdgpu_userq *uq,
+			    const char *phase, uint32_t expected)
+{
+	uint32_t value = amd_pmc_queue_enable_value(device, uq);
+
+	igt_info("DRM fd %d queue %u, %s: COMPUTE_PERFCOUNT_ENABLE = %#x\n",
+		 amdgpu_device_get_fd(device), uq->ring_context->queue_id, phase, value);
+	igt_assert_eq_u32(value, expected);
+}
+
+static const struct amdgpu_ip_block_version *compute_userq_ip(struct pmc_test *t)
+{
+	const struct amdgpu_ip_block_version *ip;
+	struct amdgpu_gpu_info gpu;
+
+	igt_require_f(t->gfx.hw_ip_version_major >= 10 && t->gfx.hw_ip_version_major <= 12,
+		      "Compute PMC packets support GFX10 through GFX12\n");
+	igt_assert_eq(amdgpu_query_gpu_info(t->client, &gpu), 0);
+	igt_assert_eq(setup_amdgpu_ip_blocks(t->major, t->minor, &gpu, t->client), 0);
+	ip = amdgpu_userq_ip_require(t->client, AMD_IP_COMPUTE);
+	igt_require_f(ip, "IGT was built without compute user queue support\n");
+	return ip;
+}
+
+static struct amdgpu_userq *create_queue(struct pmc_test *t,
+					 const struct amdgpu_ip_block_version *ip,
+					 amdgpu_device_handle dev, uint32_t size)
+{
+	struct pmc_queue *q;
+
+	igt_assert(t->num_queues < ARRAY_SIZE(t->queues));
+	q = &t->queues[t->num_queues];
+	q->device = dev;
+	amdgpu_userq_init(dev, &q->queue, ip, AMD_IP_COMPUTE, size);
+	t->num_queues++;
+	return &q->queue;
+}
+
+static void test_compute_queues(struct pmc_test *t)
+{
+	const struct amdgpu_ip_block_version *ip = compute_userq_ip(t);
+	struct amdgpu_userq *existing, *created;
+
+	/* Both queues belong to a different DRM file from the profiler. */
+	existing = create_queue(t, ip, t->client, 4096);
+	check_queue_pmc(t->client, existing, "created while disabled", 0);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), 0);
+	check_queue_pmc(t->client, existing, "after enable", 1);
+	created = create_queue(t, ip, t->client, 4096);
+	check_queue_pmc(t->client, created, "created while enabled", 1);
+
+	/* Clearing the reservation leaves performance counting enabled. */
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_CLEAR_RESERVATION), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RESERVE), 0);
+	check_queue_pmc(t->client, created, "after clearing the reservation", 1);
+
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 0), 0);
+	check_queue_pmc(t->client, existing, "after disable", 0);
+	check_queue_pmc(t->client, created, "after disable", 0);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), 0);
+	check_queue_pmc(t->client, created, "after re-enable", 1);
+	amdgpu_device_deinitialize(t->owner);
+	t->owner = NULL;
+	check_queue_pmc(t->client, created, "after owner close", 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RESERVE), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RELEASE), 0);
+}
+
+static void test_multi_client_queues(struct pmc_test *t)
+{
+	const struct amdgpu_ip_block_version *ip = compute_userq_ip(t);
+	const uint32_t enable[] = { 1, 0, 1 };
+	unsigned int gfx = t->gfx.hw_ip_version_major;
+
+	t->peer = open_device(amdgpu_device_get_fd(t->client), &t->major, &t->minor);
+	create_queue(t, ip, t->client, AMD_PMC_WORK_SIZE);
+	create_queue(t, ip, t->peer, AMD_PMC_WORK_SIZE);
+
+	for (unsigned int phase = 0; phase < ARRAY_SIZE(enable); phase++) {
+		uint32_t marker = 1 + phase * ARRAY_SIZE(t->queues);
+
+		/* A second queue on the peer inherits the already-enabled state. */
+		if (phase == 1)
+			create_queue(t, ip, t->peer, AMD_PMC_WORK_SIZE);
+
+		for (unsigned int i = 0; i < t->num_queues; i++) {
+			struct pmc_queue *q = &t->queues[i];
+
+			check_queue_pmc(q->device, &q->queue, "before toggle", !enable[phase]);
+		}
+		for (unsigned int i = 0; i < t->num_queues; i++) {
+			struct pmc_queue *q = &t->queues[i];
+
+			amd_pmc_submit_work(q->device, &q->queue, gfx, marker + i);
+		}
+		igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, enable[phase]), 0);
+		for (unsigned int i = 0; i < t->num_queues; i++) {
+			struct pmc_queue *q = &t->queues[i];
+
+			amd_pmc_wait_work(q->device, &q->queue, marker + i);
+			check_queue_pmc(q->device, &q->queue, "after toggle", enable[phase]);
+		}
+	}
+}
+
+static void cpf_init(struct pmc_test *t)
+{
+	struct amdgpu_userq *queue = create_queue(t, compute_userq_ip(t), t->client, 4096);
+
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), 0);
+	check_queue_pmc(t->client, queue, "after profiler enable", 1);
+	amd_pmc_open(&t->pmc, t->client, queue, t->gfx.hw_ip_version_major);
+}
+
+static void test_cpf_events(struct pmc_test *t)
+{
+	/* CPF_PERFCOUNTER0_SELECT.PERF_SEL encodings shared by GFX10, GFX11 and GFX12. */
+	static const struct {
+		uint32_t id;
+		const char *name;
+	} events[] = {
+		{ CPF_ALWAYS_COUNT, "ALWAYS_COUNT" },
+		{ 2, "TCIU_STALLED_WAITING_ON_FREE" },
+		{ 3, "TCIU_STALLED_WAITING_ON_TAGS" },
+		{ 4, "CSF_BUSY_FOR_FETCHING_RING" },
+		{ 5, "CSF_BUSY_FOR_FETCHING_IB1" },
+		{ 6, "CSF_BUSY_FOR_FETCHING_IB2" },
+		{ 7, "CSF_BUSY_FOR_FETCHING_STATE" },
+		{ 11, "CSF_FETCHING_CMD_BUFFERS" },
+		{ 17, "UTCL2IU_STALL_WAIT_ON_FREE" },
+		{ 18, "UTCL2IU_STALL_WAIT_ON_TAGS" },
+		{ 19, "GFX_UTCL1_STALL_ON_TRANSLATION" },
+		{ 20, "CMP_UTCL1_STALL_ON_TRANSLATION" },
+		{ 21, "RCIU_STALL_WAIT_ON_FREE" },
+		{ 22, "TCIU_WRITE_REQUEST_SENT" },
+		{ CPF_TCIU_READ_REQUEST_SENT, "TCIU_READ_REQUEST_SENT" },
+		{ CPF_STAT_BUSY, "CPF_STAT_BUSY" },
+		{ 25, "CPF_STAT_IDLE" },
+		{ 26, "CPF_STAT_STALL" },
+		{ 27, "CPF_TCIU_BUSY" },
+		{ 28, "CPF_TCIU_IDLE" },
+		{ 29, "CPF_TCIU_STALL" },
+		{ 30, "CPF_UTCL2IU_BUSY" },
+		{ 31, "CPF_UTCL2IU_IDLE" },
+		{ 32, "CPF_UTCL2IU_STALL" },
+		{ 33, "CPF_GCRIU_BUSY" },
+		{ 34, "CPF_GCRIU_IDLE" },
+		{ 35, "CPF_GCRIU_STALL" },
+		{ 36, "GCRIU_STALL_WAIT_ON_FREE" },
+		{ 37, "CSF_BUSY_FOR_FETCHING_DB" },
+		{ 38, "CPF_UTCL2IU_XACK" },
+		{ 39, "CPF_UTCL2IU_XNACK" },
+	};
+	struct amd_pmc_config config = {};
+	struct amd_pmc_sample sample;
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(events); i++) {
+		/* Rare events, including translation retries, can legitimately be zero. */
+		config.event0 = config.event1 = events[i].id;
+		sample = amd_pmc_measure(&t->pmc, &config, 2, NULL);
+		igt_info("%s (%u): PMC0=%" PRIu64 ", PMC1=%" PRIu64 "\n",
+			 events[i].name, events[i].id, sample.counter0, sample.counter1);
+		igt_assert_eq_u64(sample.counter0, sample.counter1);
+		if (events[i].id == CPF_ALWAYS_COUNT || events[i].id == CPF_STAT_BUSY)
+			igt_assert(sample.counter0 > 0);
+	}
+}
+
+static void test_cpf_modes(struct pmc_test *t)
+{
+	struct amd_pmc_config config = { .event0 = CPF_ALWAYS_COUNT, .event1 = CPF_ALWAYS_COUNT };
+	struct amd_pmc_sample sample;
+
+	/* ALWAYS_COUNT supplies one increment per enabled cycle, even with no dispatch. */
+	config.mode0 = CPF_ACTIVE_CYCLES;
+	sample = amd_pmc_measure(&t->pmc, &config, 0, NULL);
+	igt_assert(sample.counter1 > 0);
+	igt_assert_eq_u64(sample.counter0, sample.counter1);
+	config.mode0 = CPF_INACTIVE_CYCLES;
+	sample = amd_pmc_measure(&t->pmc, &config, 1, NULL);
+	igt_assert(sample.counter1 > 0);
+	igt_assert_eq_u64(sample.counter0, 0);
+	config.mode0 = CPF_MAX;
+	sample = amd_pmc_measure(&t->pmc, &config, 1, NULL);
+	igt_assert(sample.counter1 > 0);
+	igt_assert_eq_u64(sample.counter0, 1);
+}
+
+static void test_cpf_workload(struct pmc_test *t)
+{
+	const struct amd_pmc_config config = {
+		.event0 = CPF_STAT_BUSY, .event1 = CPF_TCIU_READ_REQUEST_SENT,
+	};
+	struct amd_pmc_sample short_run, burst, stopped;
+	unsigned int increases = 0;
+
+	/* CPF is global. Use a quiet GPU and allow one noisy window pair. */
+	for (unsigned int i = 0; i < 3; i++) {
+		short_run = amd_pmc_measure(&t->pmc, &config, 1, NULL);
+		burst = amd_pmc_measure(&t->pmc, &config, 32, &stopped);
+		igt_assert_eq_u64(stopped.counter0, burst.counter0);
+		igt_assert_eq_u64(stopped.counter1, burst.counter1);
+		igt_info("1/32 dispatches: CPF_STAT_BUSY=%" PRIu64 "/%" PRIu64
+			 ", TCIU_READ_REQUEST_SENT=%" PRIu64 "/%" PRIu64 "\n",
+			 short_run.counter0, burst.counter0, short_run.counter1, burst.counter1);
+		if (burst.counter0 > short_run.counter0 && burst.counter1 > short_run.counter1)
+			increases++;
+	}
+	igt_assert_f(increases >= 2, "CPF activity increased in %u of 3 window pairs\n", increases);
+}
+
+static void test_cpf_carry(struct pmc_test *t)
+{
+	const struct amd_pmc_config config = {
+		.event0 = CPF_ALWAYS_COUNT, .event1 = CPF_ALWAYS_COUNT, .seed0 = UINT32_MAX,
+	};
+	struct amd_pmc_sample sample;
+
+	/* A common start lets PMC1 measure the exact increment across the carry. */
+	sample = amd_pmc_measure(&t->pmc, &config, 1, NULL);
+	igt_info("Carry from %#x: PMC0=%" PRIu64 ", PMC1=%" PRIu64 "\n",
+		 UINT32_MAX, sample.counter0, sample.counter1);
+	igt_assert(sample.counter1 > 0);
+	igt_assert_eq_u64(sample.counter0, UINT32_MAX + sample.counter1);
+}
+
+static void reserve_profiler(struct pmc_test *t)
+{
+	uint32_t version;
+	int ret;
+
+	ret = amdgpu_profiler_version(t->owner, &version);
+	igt_require_f(ret != -EINVAL && ret != -ENOTTY, "DRM profiler ioctl unavailable\n");
+	igt_assert_eq(ret, 0);
+	igt_require_f(version >= 1, "Incompatible profiler ABI\n");
+	ret = amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RESERVE);
+	igt_require_f(ret != -EOPNOTSUPP, "Profiler reservation unavailable\n");
+	igt_require_f(ret != -EPERM, "Profiler reservation denied or already owned\n");
+	igt_assert_eq(ret, 0);
+}
+
+int igt_main()
+{
+	static const struct {
+		const char *name, *description;
+		void (*run)(struct pmc_test *);
+		enum { RESERVATION, PMC, CPF } feature;
+	} tests[] = {
+		{ "cpf-event-select", "Compare simultaneous global CPF PMCs for 31 front-end events.",
+		  test_cpf_events, CPF },
+		{ "cpf-counter-modes", "Check ACTIVE_CYCLES, INACTIVE_CYCLES and MAX against ALWAYS_COUNT.",
+		  test_cpf_modes, CPF },
+		{ "cpf-counter-carry", "Carry across the low 32 bits while a second CPF counter measures the increment.",
+		  test_cpf_carry, CPF },
+		{ "cpf-workload-window", "Measure CPF activity across short, burst and stopped windows.",
+		  test_cpf_workload, CPF },
+		{ "reservation", "Check file ownership, exclusivity and explicit handoff.",
+		  test_reservation, RESERVATION },
+		{ "pmc-ownership", "Only the current reservation owner can change the PMC enable bit.",
+		  test_pmc_ownership, PMC },
+		{ "clear-reservation", "Clear another DRM file's reservation and acquire it.",
+		  test_clear_reservation, RESERVATION },
+		{ "invalid-arguments", "Reject invalid PMC arguments while preserving ownership.",
+		  test_invalid_arguments, RESERVATION },
+		{ "unprivileged", "Require profiling privileges even on an inherited owner file.",
+		  test_unprivileged, PMC },
+		{ "multi-client-queues", "Toggle PMC across two workload files and verify every queue and shader result.",
+		  test_multi_client_queues, PMC },
+		{ "compute-queues", "Read the PMC enable bit on existing and new compute user queues "
+		  "across enable, disable and owner close.", test_compute_queues, PMC },
+	};
+	static struct pmc_test test;
+	struct pmc_test *t = &test;
+	int fd;
+
+	igt_fixture() {
+		fd = drm_open_driver_render(DRIVER_AMDGPU);
+	}
+
+	for (int i = 0; i < ARRAY_SIZE(tests); i++) {
+		igt_describe(tests[i].description);
+		igt_subtest_f("%s", tests[i].name) {
+			t->owner = open_device(fd, &t->major, &t->minor);
+			t->client = open_device(fd, &t->major, &t->minor);
+			igt_assert_eq(amdgpu_query_hw_ip_info(t->client, AMD_IP_GFX,
+							      0, &t->gfx), 0);
+			reserve_profiler(t);
+			if (tests[i].feature != RESERVATION) {
+				int ret = amdgpu_profiler_set_pmc(t->owner, 0);
+
+				igt_require_f(ret != -EOPNOTSUPP, "DRM profiler PMC unavailable\n");
+				igt_assert_eq(ret, 0);
+			}
+			if (tests[i].feature == CPF)
+				cpf_init(t);
+
+			tests[i].run(t);
+		}
+
+		igt_fixture() {
+			amd_pmc_close(&t->pmc);
+			while (t->num_queues) {
+				struct pmc_queue *q = &t->queues[--t->num_queues];
+
+				amdgpu_userq_fini(q->device, &q->queue);
+			}
+			if (t->peer)
+				amdgpu_device_deinitialize(t->peer);
+			if (t->owner)
+				amdgpu_device_deinitialize(t->owner);
+			if (t->client)
+				amdgpu_device_deinitialize(t->client);
+			*t = (struct pmc_test){};
+		}
+	}
+
+	igt_fixture() {
+		drm_close_driver(fd);
+	}
+}
diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
index 9da1a54d3..ff537e3d0 100644
--- a/tests/amdgpu/meson.build
+++ b/tests/amdgpu/meson.build
@@ -75,6 +75,9 @@ if libdrm_amdgpu.found()
 		warning('libdrm <= 2.4.104 found, amd_queue_reset test not applicable')
 	endif
 	if libdrm_amdgpu.found()
+		if cc.has_function('amdgpu_profiler_set_pmc', prefix : '#include <amdgpu.h>', dependencies : libdrm_amdgpu)
+			amdgpu_progs += [ 'amd_pmc' ]
+		endif
 		if cc.has_header_symbol('amdgpu.h', 'amdgpu_modify_userqueue', dependencies : libdrm_amdgpu)
 			amdgpu_progs += [ 'amd_userq_update',]
 			amdgpu_progs += [ 'amd_evict',]
-- 
2.50.1

