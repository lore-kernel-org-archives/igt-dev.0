Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D479606A327
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=R5arQflQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85D9310F3E6;
	Mon, 14 Dec 2026 09:26:49 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010070.outbound.protection.outlook.com [52.101.85.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D7EE10F3D7
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 09:20:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZephkhiAWnACTqh3Ya5WKpk1orjc7Rclq5wRAlnsZ93HU4XsxmEhnI3ulUy+YC1ZkEY+dAF192IDjdwNRtbqfwa8ZAHiOVei4nGhzMX3tAuVn60+mRP3wNpoY9rkF+r7R3JXVRIO/BUZYI7GkbTh63aRlBlq2FpTHDM1WWl+slMkWeIZjL0O7W25JRQhL3nIIPVwYb5srPpr8nRo+sgIs1OJ70PVLUBvoyhjemZDj9hT7oqWgVqiTZqDWAFxgz1cU2hvZEThvrt9ErDqxr2lnFIoulpZ04cr+Kc96UHOVBei5AL08xMAqXB+5QhOxr/E9GlPRmrCqecDbXZXLLwmZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1w15BEHst9wj06XC7+8VJ7fIXzX3UcwE1UoCWiOXv4g=;
 b=b/pUHD+cJaRCBBi4gF1/mJm7MmgqvRmB1oz4Potw7D0gI1A9+wYP8wi9hWvHw+U1gD0wgBxK40BEH429NlVvUL1t+PICsw+feFddQ7Atl5Y/8tYaQNrEDVCseWveG6jqGDcmkJNJSgxdQbAfQ8l9yBsIq5rRnrfPggp94LQRebYJkTT8Mjk4ydqdl02YVhfYr8C0Vnqd9gkl/SKhVDCXRxqRT4N0NT3TGkqAgVlwwIJBHxCEk5CHFHogE1E0VqzdkZGOlU7AXU4coUsqNCaJAx8w7foAFPx2A5Jc2pkGcjpuRPL1tn+Ua7AgxFV9XXsvBB190v/HE5S+x1GVnDxhkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1w15BEHst9wj06XC7+8VJ7fIXzX3UcwE1UoCWiOXv4g=;
 b=R5arQflQ105Ithys38WJIZw31+ijju4akt8VPBVcFCzGWbqereUrypB5mjvoQnmJQJZ6b7/dTWF4ziQSkCopmpllRPSCc7Q1jh+LnGdxu/t9Hyorhq63rjxyvxWTN0aLuwgAkLwzpg5MELSBiMA2+8NUgOgto7yM7M4j5/paRNY=
Received: from DS1P221CA0008.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:451::7) by
 DM3PR12MB9390.namprd12.prod.outlook.com (2603:10b6:0:42::19) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.19; Mon, 14 Dec 2026 09:20:38 +0000
Received: from DS8PEPF000000E3.namprd05.prod.outlook.com
 (2603:10b6:8:451:cafe::4e) by DS1P221CA0008.outlook.office365.com
 (2603:10b6:8:451::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:20:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS8PEPF000000E3.mail.protection.outlook.com (10.167.23.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:20:38 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 03:20:37 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 03:20:36 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 <James.Zhu@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH i-g-t 4/7] tests/amdgpu: check SQ wave counts at AUTO and
 STANDARD pstate
Date: Mon, 14 Dec 2026 17:19:23 +0800
Message-ID: <20261214092029.1179937-4-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
References: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E3:EE_|DM3PR12MB9390:EE_
X-MS-Office365-Filtering-Correlation-Id: 4240adf3-9039-4d87-9f76-08df59c38440
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|6133799003|261021130227099003|261021123027099003|261021133027099003|261021121427099003|261021135927099003|261009223027099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|3023799007|22082099003|18002099003|56012099006|261026135527099003|261026121527099003|261026130827099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: cBpi7JtJy/GuhTeihmwlYeKbtuDGu6VPr3hQwbGwRDnyY7yBL/GUonpKUytQM5AyL2aoDG1i9CPABmDcdF5BZkqHVXc/S9gN513aiNT4GjZgVGRmsuVbUhys3vX8zeVBw7m/kRgi9wQDYFOdfqLJ8SJVVhoCLJgJnI6/JTta006popcGD2wfgssxN13RX2C6bsatXe/JpfoMtYXZBGp+bTCiShuW2vA2/JZX66ZIXR6JMU/5pB7MaFlRi0MtZH5rAQYP+W2YEziNEWo/H+r0J3Q0IojtG8aGFiDrlGA/qJZwOjipz10l6WSzOz7nXJH96QBekYcMIDp76FF1TCYVzNxJ9EilZ1NDUmixg4X8uYqFLx+UDnL7H1zUbfp5XzE48IkhdkMadybHQ7S4OoaIAkOX753LSExuErRhxdw14A4+g9Yd3KxzfJLzHhjNEaicSx0HYjaYeMHyILIcl4HmHpjDUVPG+j2NovVv53KI2pI1mIUDpMjXEh7DHxldqtwlw/PcSDCVkKCELfK0ZJkADKr9scK53p/rpGvF62j7JBqRsyDfQxSwmUAXf6cpFWcQeG6563AgoNFcH7k7Cuhm2BTyV/gBcTFsqeYL+z0qQcgkNTrl4FUPJl+smYjTCn5P9iJjdj2wvpsisspW4Qc4o3DXyS7sPyHib8yZ5D/x8fTjmTJmqssRPQgyEoEcV/35LIDrOKKD14k+OIXXj3j3WA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261021130227099003)(261021123027099003)(261021133027099003)(261021121427099003)(261021135927099003)(261009223027099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(3023799007)(22082099003)(18002099003)(56012099006)(261026135527099003)(261026121527099003)(261026130827099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Xy/gYZ8QJq38xYDhanxL05i7W74ExyVaxYcdkLhyNywq7Iu/dqWKpO4srhG3KUbzXmOcyeDV3R0RUD3V21phgpdkRE7443HPkuwPdVJAoIRwyda1/B9G6qOku2KegIPUT2kRWIOJwfWf0VfTIufPlQra8lTdsa+ltG4Qa8GRqXUdwUkGNhUjL3APCiBbBWcO145gDSSncnliREm9Izk7e6RY29kpECqsDlt517qxcdw4iB6FIEXgAvYYz9ZXYhnImCnX1eNdE9Eadwl3SnY+U9r0oErOCGW6eC/8Am8HDwy4AWWWOYqynTQ+8+1s8az+i/GJMJYV5moQvTPRm9smkfLc/4GNb0a+wJavWVvMG97HxI2/6Gl1VVqiL+L6xhYJzOeFSgBXqFdA2U5du97k1K+HnckXS8gOlQdPI298dXnQYRvyMauQbsjaN3xCrj54
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:20:38.1608 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4240adf3-9039-4d87-9f76-08df59c38440
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000E3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9390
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

Sum SQ_WAVES across active WGPs for one and four wave32 dispatches.
Expect 16 and 64 waves under both AUTO and STANDARD power states.

Cc: James Zhu <James.Zhu@amd.com>
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian Koenig <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 lib/amdgpu/amd_pmc.c       | 112 +++++++++++++++++++++++++++++++++----
 lib/amdgpu/amd_pmc.h       |   3 +
 lib/amdgpu/amd_registers.h |   7 +++
 tests/amdgpu/amd_pmc.c     |  48 +++++++++++++++-
 4 files changed, 157 insertions(+), 13 deletions(-)

diff --git a/lib/amdgpu/amd_pmc.c b/lib/amdgpu/amd_pmc.c
index dbe891582..033ca628a 100644
--- a/lib/amdgpu/amd_pmc.c
+++ b/lib/amdgpu/amd_pmc.c
@@ -37,13 +37,13 @@ static void begin_ib(struct amdgpu_userq *q)
 	memset(q->cmd_ptr + RESULT_DW, 0xff, NUM_RESULTS * sizeof(uint32_t));
 }
 
-static void submit_ib(amdgpu_device_handle device, struct amdgpu_userq *q)
+static void submit_ib(amdgpu_device_handle device, struct amdgpu_userq *q, unsigned int limit)
 {
 	struct amdgpu_cmd_base *cmd = q->base_cmd;
 	struct timespec now;
 
 	cmd->emit_aligned(cmd, 7, GFX_COMPUTE_NOP);
-	igt_assert(cmd->cdw <= SHADER_DW);
+	igt_assert(cmd->cdw <= limit);
 	igt_assert_eq(clock_gettime(CLOCK_MONOTONIC, &now), 0);
 	q->ring_context->time_out = (now.tv_sec + 5ULL) * NSEC_PER_SEC + now.tv_nsec;
 	amdgpu_userq_cmd_submit(device, q);
@@ -75,7 +75,7 @@ uint32_t amd_pmc_queue_enable_value(amdgpu_device_handle device, struct amdgpu_u
 {
 	begin_ib(q);
 	copy_reg(q, mmCOMPUTE_PERFCOUNT_ENABLE, CONTROL);
-	submit_ib(device, q);
+	submit_ib(device, q, SHADER_DW);
 	return q->cmd_ptr[RESULT_DW + CONTROL];
 }
 
@@ -110,7 +110,7 @@ void amd_pmc_submit_work(amdgpu_device_handle dev, struct amdgpu_userq *q,
 	cmd->emit(cmd, PACKET3_COMPUTE(PACKET3_EVENT_WRITE, 0));
 	cmd->emit(cmd, EVENT_CS_PARTIAL_FLUSH);
 	q->ring_context->submit_mode = UQ_SUBMIT_ASYNC;
-	submit_ib(dev, q);
+	submit_ib(dev, q, SHADER_DW);
 	q->ring_context->submit_mode = UQ_SUBMIT_NORMAL;
 }
 
@@ -142,7 +142,7 @@ static void read_idle_state(struct amd_pmc *pmc)
 	copy_reg(q, mmCP_PERFMON_CNTL, CONTROL);
 	copy_reg(q, mmRLC_SPM_PERFMON_RING_SIZE, RING_SIZE);
 	copy_selectors(q);
-	submit_ib(pmc->device, q);
+	submit_ib(pmc->device, q, SHADER_DW);
 	control = result[CONTROL];
 	igt_assert_neq_u32(control, UINT32_MAX);
 	/* GFX10 stable pstate may start SPM with an empty ring. Preserve it. */
@@ -209,6 +209,19 @@ static struct amd_pmc_sample sample_at(const uint32_t *values)
 	};
 }
 
+static void prepare_wave32_dispatch(struct amdgpu_userq *q, unsigned int gfx_major,
+				    unsigned int shader_dw)
+{
+	struct amdgpu_cmd_base *cmd = q->base_cmd;
+
+	q->cmd_ptr[shader_dw] = gfx_major == 10 ? 0xbf810000 : 0xbfb00000; /* s_endpgm */
+	amdgpu_dispatch_init(AMD_IP_COMPUTE, cmd, gfx_major);
+	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + shader_dw * sizeof(uint32_t), gfx_major,
+				 BACKEND_SE_GC_SHADER_EXEC_SUCCESS);
+	amdgpu_userq_compute_set_sh_reg(cmd, SH_REG(mmCOMPUTE_NUM_THREAD_X),
+					(uint32_t[]){ 32, 1, 1 }, 3);
+}
+
 struct amd_pmc_sample amd_pmc_measure(struct amd_pmc *pmc, const struct amd_pmc_config *config,
 				      unsigned int dispatches, struct amd_pmc_sample *frozen)
 {
@@ -223,12 +236,7 @@ struct amd_pmc_sample amd_pmc_measure(struct amd_pmc *pmc, const struct amd_pmc_
 	paired = (uint32_t)config->mode0 << 28 | (uint32_t)config->mode0 << 24 |
 		 config->event0 << 10 | config->event0;
 	begin_ib(q);
-	q->cmd_ptr[SHADER_DW] = pmc->gfx_major == 10 ? 0xbf810000 : 0xbfb00000; /* s_endpgm */
-	amdgpu_dispatch_init(AMD_IP_COMPUTE, cmd, pmc->gfx_major);
-	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + SHADER_DW * sizeof(uint32_t), pmc->gfx_major,
-				 BACKEND_SE_GC_SHADER_EXEC_SUCCESS);
-	amdgpu_userq_compute_set_sh_reg(cmd, SH_REG(mmCOMPUTE_NUM_THREAD_X),
-					(uint32_t[]){ 32, 1, 1 }, 3);
+	prepare_wave32_dispatch(q, pmc->gfx_major, SHADER_DW);
 
 	set_uconfig(cmd, mmCP_PERFMON_CNTL, pmc->idle_control);
 	set_uconfig(cmd, mmCPF_PERFCOUNTER0_SELECT, paired);
@@ -251,7 +259,7 @@ struct amd_pmc_sample amd_pmc_measure(struct amd_pmc *pmc, const struct amd_pmc_
 	set_uconfig(cmd, mmCPF_PERFCOUNTER0_SELECT, pmc->saved_select0);
 	set_uconfig(cmd, mmCPF_PERFCOUNTER0_SELECT1, pmc->saved_select1);
 	set_uconfig(cmd, mmCPF_PERFCOUNTER1_SELECT, pmc->saved_counter1);
-	submit_ib(pmc->device, q);
+	submit_ib(pmc->device, q, SHADER_DW);
 	igt_assert_eq_u32(result[SELECT0], paired);
 	igt_assert_eq_u32(result[SELECT1], paired);
 	igt_assert_eq_u32(result[COUNTER1_SELECT] & 0xf00003ff, config->event1);
@@ -260,3 +268,83 @@ struct amd_pmc_sample amd_pmc_measure(struct amd_pmc *pmc, const struct amd_pmc_
 		*frozen = sample_at(result + FROZEN0_LO);
 	return sample_at(result + COUNT0_LO);
 }
+
+/* GFX11 and GFX12 expose one 32-bit SQ_WAVES counter per active WGP. */
+#define SQ_SHADER_DW	8192
+#define SQ_RESULT_DW	(SQ_SHADER_DW + 256)
+#define SQ_SLOT		(SQ_RESULT_DW - RESULT_DW)
+#define GRBM_BROADCAST	(7u << 29)
+#define SQ_MAX_WGPS	(8 * 2 * 16)
+
+uint64_t amd_pmc_sq_waves(amdgpu_device_handle device, struct amdgpu_userq *q,
+			  unsigned int gfx_major, unsigned int dispatches)
+{
+	const unsigned int regs[] = { mmSQ_PERFCOUNTER0_SELECT, mmSQ_PERFCOUNTER_CTRL, mmSQ_PERFCOUNTER_CTRL2 };
+	struct amdgpu_cmd_base *cmd = q->base_cmd;
+	struct amdgpu_gpu_info gpu;
+	uint32_t index[SQ_MAX_WGPS], saved[SQ_MAX_WGPS][ARRAY_SIZE(regs)];
+	uint32_t original_index;
+	unsigned int num_wgp = 0;
+	uint64_t sum = 0;
+
+	igt_assert(dispatches <= 32);
+	igt_assert_eq(amdgpu_query_gpu_info(device, &gpu), 0);
+	igt_require(gpu.num_shader_engines <= 8 && gpu.num_shader_arrays_per_engine <= 2);
+	for (unsigned int se = 0; se < gpu.num_shader_engines; se++) {
+		for (unsigned int sa = 0; sa < gpu.num_shader_arrays_per_engine; sa++) {
+			/* The UAPI packs SE4..7 into the last two bitmap columns. */
+			uint32_t mask = gpu.cu_bitmap[se % 4][sa + 2 * (se / 4)];
+
+			for (unsigned int wgp = 0; mask; mask >>= 2, wgp++)
+				if (mask & 3)
+					index[num_wgp++] = (se << 16) | (sa << 8) | (wgp << 2);
+		}
+	}
+	igt_require(num_wgp > 0);
+	igt_assert(q->cmd_size >= SQ_RESULT_DW * sizeof(uint32_t) + sizeof(saved));
+	begin_ib(q);
+	copy_reg(q, mmCP_PERFMON_CNTL, CONTROL);
+	copy_reg(q, mmGRBM_GFX_INDEX, SELECT0);
+	submit_ib(device, q, SHADER_DW);
+	igt_require_f(!q->cmd_ptr[RESULT_DW + CONTROL], "Perfmon is already active\n");
+	original_index = q->cmd_ptr[RESULT_DW + SELECT0];
+	igt_assert_neq_u32(original_index, UINT32_MAX);
+
+	begin_ib(q);
+	memset(q->cmd_ptr + SQ_RESULT_DW, 0xff, num_wgp * sizeof(saved[0]));
+	for (unsigned int i = 0; i < num_wgp; i++) {
+		set_uconfig(cmd, mmGRBM_GFX_INDEX, index[i]);
+		for (unsigned int j = 0; j < ARRAY_SIZE(regs); j++)
+			copy_reg(q, regs[j], SQ_SLOT + i * ARRAY_SIZE(regs) + j);
+	}
+	set_uconfig(cmd, mmGRBM_GFX_INDEX, original_index);
+	submit_ib(device, q, SQ_SHADER_DW);
+	memcpy(saved, q->cmd_ptr + SQ_RESULT_DW, num_wgp * sizeof(saved[0]));
+	for (unsigned int i = 0; i < num_wgp; i++)
+		for (unsigned int j = 0; j < ARRAY_SIZE(regs); j++)
+			igt_assert_neq_u32(saved[i][j], UINT32_MAX);
+
+	begin_ib(q);
+	prepare_wave32_dispatch(q, gfx_major, SQ_SHADER_DW);
+	set_uconfig(cmd, mmGRBM_GFX_INDEX, GRBM_BROADCAST);
+	set_uconfig(cmd, mmSQ_PERFCOUNTER0_SELECT, 4); /* SQ_WAVES */
+	set_uconfig(cmd, mmSQ_PERFCOUNTER_CTRL, 1u << 6); /* CS_EN */
+	set_uconfig(cmd, mmSQ_PERFCOUNTER_CTRL2, 0x1ffff); /* FORCE_EN and VMID_EN, per AQLprofile */
+	set_uconfig(cmd, mmCP_PERFMON_CNTL, 0);
+	set_uconfig(cmd, mmCP_PERFMON_CNTL, PERFMON_START);
+	dispatch(cmd, dispatches);
+	set_uconfig(cmd, mmCP_PERFMON_CNTL, PERFMON_STOP | PERFMON_SAMPLE_ENABLE);
+	for (unsigned int i = 0; i < num_wgp; i++) {
+		set_uconfig(cmd, mmGRBM_GFX_INDEX, index[i]);
+		copy_reg(q, mmSQ_PERFCOUNTER0_LO, SQ_SLOT + i);
+		for (unsigned int j = 0; j < ARRAY_SIZE(regs); j++)
+			set_uconfig(cmd, regs[j], saved[i][j]);
+	}
+	set_uconfig(cmd, mmGRBM_GFX_INDEX, GRBM_BROADCAST);
+	set_uconfig(cmd, mmCP_PERFMON_CNTL, 0);
+	set_uconfig(cmd, mmGRBM_GFX_INDEX, original_index);
+	submit_ib(device, q, SQ_SHADER_DW);
+	for (unsigned int i = 0; i < num_wgp; i++)
+		sum += q->cmd_ptr[SQ_RESULT_DW + i];
+	return sum;
+}
diff --git a/lib/amdgpu/amd_pmc.h b/lib/amdgpu/amd_pmc.h
index 85f1dac7c..997ec406b 100644
--- a/lib/amdgpu/amd_pmc.h
+++ b/lib/amdgpu/amd_pmc.h
@@ -50,6 +50,9 @@ struct amd_pmc_sample amd_pmc_measure(struct amd_pmc *pmc, const struct amd_pmc_
 				      unsigned int dispatches, struct amd_pmc_sample *frozen);
 uint32_t amd_pmc_queue_enable_value(amdgpu_device_handle device, struct amdgpu_userq *queue);
 
+uint64_t amd_pmc_sq_waves(amdgpu_device_handle device, struct amdgpu_userq *queue,
+			  unsigned int gfx_major, unsigned int dispatches);
+
 /* Command/shader page followed by the buffer-clear dispatch output. */
 #define AMD_PMC_OUTPUT_OFFSET 4096
 #define AMD_PMC_OUTPUT_SIZE   (64 * 1024)
diff --git a/lib/amdgpu/amd_registers.h b/lib/amdgpu/amd_registers.h
index e93b62628..eb55ffa1f 100644
--- a/lib/amdgpu/amd_registers.h
+++ b/lib/amdgpu/amd_registers.h
@@ -65,6 +65,13 @@ enum general_reg {
 #define mmRLC_SPM_PERFMON_RING_SIZE       (0x3720c / 4)
 #define mmCP_PERFMON_CNTL                 (0x36020 / 4)
 
+/* GFX11/GFX12 GRBM instance selection and SQ performance counters. */
+#define mmGRBM_GFX_INDEX                  (0x30800 / 4)
+#define mmSQ_PERFCOUNTER0_SELECT          (0x36700 / 4)
+#define mmSQ_PERFCOUNTER_CTRL             (0x36780 / 4)
+#define mmSQ_PERFCOUNTER_CTRL2            (0x36788 / 4)
+#define mmSQ_PERFCOUNTER0_LO              (0x34700 / 4)
+
 /* PM4 SET_SH_REG register-field offset for a named compute register. */
 #define SH_REG(mmreg)		((mmreg) - PACKET3_SET_SH_REG_START)
 
diff --git a/tests/amdgpu/amd_pmc.c b/tests/amdgpu/amd_pmc.c
index 2c6255e73..938869acf 100644
--- a/tests/amdgpu/amd_pmc.c
+++ b/tests/amdgpu/amd_pmc.c
@@ -15,7 +15,7 @@
 #include "lib/amdgpu/amd_pmc.h"
 #include "lib/amdgpu/amd_userq.h"
 
-IGT_TEST_DESCRIPTION("Verify AMDGPU profiler control on compute user queues and global CPF counters on GFX10 through GFX12.");
+IGT_TEST_DESCRIPTION("Verify AMDGPU profiler control on compute user queues and CPF/SQ counter collection.");
 
 struct pmc_queue {
 	amdgpu_device_handle device;
@@ -535,6 +535,50 @@ static void test_unplug_owner(struct pmc_test *t)
 	igt_assert_eq(ret, -ENODEV);
 }
 
+static void test_sq_waves_pstate(struct pmc_test *t)
+{
+	struct amdgpu_userq *q;
+	char *level;
+	int fd, ret;
+	bool automatic;
+	uint64_t waves[2][2];
+
+	igt_require(t->gfx.hw_ip_version_major == 11 ||
+		    (t->gfx.hw_ip_version_major == 12 && !t->gfx.hw_ip_version_minor));
+	fd = igt_sysfs_open(amdgpu_device_get_fd(t->client));
+	igt_assert_fd(fd);
+	level = igt_sysfs_get(fd, "device/power_dpm_force_performance_level");
+	close(fd);
+	automatic = level && !strcmp(level, "auto");
+	free(level);
+	igt_require_f(automatic, "Requires the initial AUTO DPM policy\n");
+	q = create_queue(t, compute_userq_ip(t), t->client, AMD_PMC_WORK_SIZE);
+	igt_assert_eq(amdgpu_cs_ctx_create(t->client, &t->pmc.ctx), 0);
+	for (unsigned int pstate = 0; pstate < 2; pstate++) {
+		if (pstate) {
+			ret = amdgpu_cs_ctx_stable_pstate(t->pmc.ctx, AMDGPU_CTX_OP_SET_STABLE_PSTATE,
+							 AMDGPU_CTX_STABLE_PSTATE_STANDARD, NULL);
+			igt_require_f(ret != -EBUSY && ret != -EOPNOTSUPP, "STANDARD unavailable\n");
+			igt_assert_eq(ret, 0);
+		}
+		for (unsigned int round = 0; round < 2; round++) {
+			unsigned int dispatches = round ? 4 : 1;
+
+			igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), 0);
+			check_queue_pmc(t->client, q, "before SQ measurement", 1);
+			waves[pstate][round] = amd_pmc_sq_waves(t->client, q,
+							       t->gfx.hw_ip_version_major, dispatches);
+			igt_info("%s: SQ_WAVES=%" PRIu64 ", expected %u\n",
+				 pstate ? "STANDARD" : "AUTO", waves[pstate][round], 16 * dispatches);
+			igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 0), 0);
+		}
+	}
+	for (unsigned int i = 0; i < 2; i++) {
+		igt_assert_eq_u64(waves[i][0], 16);
+		igt_assert_eq_u64(waves[i][1], 64);
+	}
+}
+
 static void cpf_init(struct pmc_test *t)
 {
 	struct amdgpu_userq *queue = create_queue(t, compute_userq_ip(t), t->client, 4096);
@@ -678,6 +722,8 @@ int igt_main()
 		void (*run)(struct pmc_test *);
 		enum { RESERVATION, PMC, CPF } feature;
 	} tests[] = {
+		{ "sq-waves-pstate", "Count wave32 workgroups on a quiet GPU at AUTO and STANDARD pstate.",
+		  test_sq_waves_pstate, PMC },
 		{ "cpf-event-select", "Compare simultaneous global CPF PMCs for 31 front-end events.",
 		  test_cpf_events, CPF },
 		{ "cpf-counter-modes", "Check ACTIVE_CYCLES, INACTIVE_CYCLES and MAX against ALWAYS_COUNT.",
-- 
2.50.1

