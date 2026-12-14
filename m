Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E32606A327
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GvLXL5xl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77A8110F3D7;
	Mon, 14 Dec 2026 09:25:48 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011037.outbound.protection.outlook.com [52.101.52.37])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CDBC10F3E5
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 09:20:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rg9KXO1L0nEiD/35y8OCPYdjtfb6Sj36tQVxkCAwVIjmUI0r7cACz6auHnAWE2QZfxU2fQ0ct7HQNFUXv5GBd8lqsN3WefC2TZEnWyhkf9S0NLD13hthUNmte19lFK4GuRzsP1QF2OPFLCA3ojYo5poyFcghxpWcVMDRjGWqQV3sZuIOR27JqUYttyaceD5xfIGNPFYuvWZc/KdPBLkbPhjvgHmacvPvckM6ibFOWh4YrLbNwYe4PgbpCt0D0s5f3hnuzqHLfI8ikZ8V0N9+RvwiRKwuJdYIs/zZ+32bRhvUouiopl1t3WQgNAxhC7DPcJHTFp7x3PrWbvxuk6K6cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fP8JJVDXfQRTs5olD35Y2pGCFY+KCAIO2z8dIK+7aA8=;
 b=yFcpZuZF7JDMdy5c+UjH25Picu20E8XAOSzj1q/dsqLINSpLb8W3riYvEKep9UGNyhzGCGiJZ+j42XkQqsfjFKX+T2sM1z3W+fYaQ0QZvz+fXY3EtjfnxKaH8sYfY/X7VQfrWBjDbzjiLR4INDwSHLCkUNbKxg0qKoRjLk6l4kjOC4lZhooa+ibblAkLZshj44oFdjGIn9TBW4HzJuUQ+tx7nuFPJ7Qv49IOzJOZD6Qwol478WJtJhjkY3oUDV2rvNiLYtf23on4FNx6U9Pb2jfHfUi7x8Zh62iRVRzLlwa33zocDcslR7Ekp7ox9J/JIOzjfpKCvAy5git8D8oEhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fP8JJVDXfQRTs5olD35Y2pGCFY+KCAIO2z8dIK+7aA8=;
 b=GvLXL5xlx/EOZc9hN72h3OsZ9W8Zzd5fSlq/S4VfmR7cC/HG294C6wD2ffGFsUgXAcOwLXSkGpI31bf3DWs5RuVGJNG1kdFnG9TmD8z2aPFhjS8i1IWCLI9o21a0ofRl6IYbDf2MwnMyCx1FmosxjBXAr+YONx6AUfu6+blFKrU=
Received: from CH0PR03CA0184.namprd03.prod.outlook.com (2603:10b6:610:e4::9)
 by SACPR12MB056849.namprd12.prod.outlook.com (2603:10b6:806:543::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:20:45 +0000
Received: from DS8PEPF000000E1.namprd05.prod.outlook.com
 (2603:10b6:610:e4:cafe::7e) by CH0PR03CA0184.outlook.office365.com
 (2603:10b6:610:e4::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:20:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS8PEPF000000E1.mail.protection.outlook.com (10.167.23.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:20:44 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 03:20:43 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 03:20:42 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 <James.Zhu@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH i-g-t 7/7] tests/amdgpu: check host-trap session,
 TMA and GPUVM isolation
Date: Mon, 14 Dec 2026 17:19:26 +0800
Message-ID: <20261214092029.1179937-7-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
References: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E1:EE_|SACPR12MB056849:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c1e82d9-15f3-4f35-289c-08df59c38800
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022113327099003|261021130227099003|261021133027099003|261021135927099003|261022115727099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261026130827099003|261026135527099003|261022105027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: y8ZmxVBSnh1uLuhAJrm05XA4W66k/64Xo438sz7ut1DKu53T/VgjqcJ04geC4UnGk/UPTqW55JxQTGexQmzNPG3k8HsIo5a6wECqPj3JfSCBuSqc0x+T1DSn+UX4u++sUj8JFJqG6Ir8b/nmJVf0mdY0rO5YzfwPjeZD/Qu3CUNWbUOgTMcONnfUKjoeAlyJcfXka7BSikTinEvxZrwjGpeln75fwsmEZ+q6X1El6/iSM3MWMGlIZWkgkETASYiAS3qHmn0zVHM7rdTRGeYO8gTFKb4TeC2aIR50R5lqT92vKhbLQ69zHE/EXBL5FOmDVE248w6zQOtQjgLk/khrW5YME5wutR+4VJfZOT6ctglKSDROG9Xa+tCzHlllKh5Qs+XB0Xmj8WqwMbTqgFG8xCKZGeEC6JdwIo/T4D5yE3SqAwLGc7WX9JYXNkxWdH73uNvJOEY3DZQkWx622O9buewkkYm6EBYsuZIXxJDg2tstw+QoubHDwR4IHEHAszHWreDSrMMUwJBtJaypiopu0EwwsT9O6dbekVPQy7UkDUeXWinRuHhvUe77hHMsXzNX9lWGvb88TJiXyjWRrq4WSS8AzXoKRAjRAzs3wzRj5fDu6irHX/7JNKzl2uffgMgYIw1eP1CYh3OY3k4rqHHxK5SnaTNw8+XHKBEsB4hJEf38vWd9ATzhbI/xJTn/8j1uKKC720qAvGVbIyHGK875UA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022113327099003)(261021130227099003)(261021133027099003)(261021135927099003)(261022115727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261026130827099003)(261026135527099003)(261022105027099003)(6133799003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CU6MqqyCfxByGomWASC6Wf3KUrhQvhONUIe4YSqw1xaNdLrKl5XoUfOvChdI3OlDrzmEDlEGE8317SUN9ulx0HCkOYC2xYsCuSmwqk5X/jm5kcE4CzD/pIxb1K9B90o4jSNUIxng5G1A6kvNoslk8Usg89ASBP+S9Nf4Z7LcCLv6ewAKreopljZCHbhAr+bLONsgP8vZzKzBcTz9ccaTuxkS4ixz3PusbEAUHoAIjWpmiEdwfoOGXYM8HItyA/s8xyNn0DBPv8o1DmSfMrJH/L8bRRTdTL5KyK7p8j3Gi1GDOltDIqdD87f1IS2eWg3s+hGO5yqOqW9do408BfZWLXHBix5/IihV5fZPul3cCoIHRhfkySdQDxHPlNvuQjAD8ePkAYr7oRI4X/bYt3npTrJKB7GU2vmATTFT8qUZ7tboJJyWUoL96OSWxCSrCk1g
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:20:44.4492 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c1e82d9-15f3-4f35-289c-08df59c38800
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000E1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR12MB056849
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

Validate sampling across same-file sessions, live TMA replacement and
independent GPUVMs. Check PC ranges and inactive sample buffers.

Install the separately mapped trap handler before queue creation and
restrict dispatches to SA0 on affected GFX11 revisions.

Cc: James Zhu <James.Zhu@amd.com>
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian Koenig <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 tests/amdgpu/amd_pcs.c | 304 ++++++++++++++++++++++++++++++++---------
 1 file changed, 236 insertions(+), 68 deletions(-)

diff --git a/tests/amdgpu/amd_pcs.c b/tests/amdgpu/amd_pcs.c
index dc01abb5f..c81826121 100644
--- a/tests/amdgpu/amd_pcs.c
+++ b/tests/amdgpu/amd_pcs.c
@@ -9,6 +9,7 @@
 
 #include "igt.h"
 #include "igt_debugfs.h"
+#include "lib/amdgpu/amd_memory.h"
 #include "lib/amdgpu/amd_pmc.h"
 #include "lib/amdgpu/amd_PM4.h"
 #include "lib/amdgpu/amd_registers.h"
@@ -332,9 +333,11 @@ static void test_recovery(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample
 /* One compute user queue mapping holds the IB, shader, L2 TBA and L2 TMA. */
 enum {
 	PCS_SHADER_OFFSET = 2048,
-	PCS_TBA_OFFSET = 4096,
-	PCS_TMA_OFFSET = 8192,
-	PCS_BO_SIZE = 12288,
+	PCS_PEER_SHADER_OFFSET = 3072,
+	PCS_CMD_SIZE = 4096,
+	PCS_TMA_OFFSET = 4096,
+	PCS_SECOND_TMA_OFFSET = 8192,
+	PCS_TRAP_SIZE = 12288,
 };
 
 struct hosttrap_samples {
@@ -344,12 +347,19 @@ struct hosttrap_samples {
 };
 
 _Static_assert(offsetof(struct hosttrap_samples, pc) == 8, "L2 handler PC array offset");
-_Static_assert(PCS_TMA_OFFSET + sizeof(struct hosttrap_samples) <= PCS_BO_SIZE, "TMA size");
+_Static_assert(PCS_TMA_OFFSET + sizeof(struct hosttrap_samples) <= PCS_SECOND_TMA_OFFSET, "first TMA size");
+
+_Static_assert(PCS_SECOND_TMA_OFFSET + sizeof(struct hosttrap_samples) <= PCS_TRAP_SIZE, "second TMA size");
 
 struct hosttrap_test {
+	amdgpu_bo_handle trap_bo;
+	amdgpu_va_handle trap_va;
+	uint64_t trap_mc;
+	void *trap_cpu;
 	struct amdgpu_userq queue;
 	amdgpu_device_handle peer;
-	uint32_t id, peer_id;
+	uint32_t id, sibling_id, peer_id;
+	size_t handler_size;
 	bool queue_ready, installed, pmc_owned, pmc_enabled, pmc_queue_ready;
 	struct amdgpu_userq pmc_queue;
 };
@@ -363,34 +373,64 @@ static void submit_pcs_work(amdgpu_device_handle dev, struct amdgpu_userq *q)
 	amdgpu_userq_cmd_submit(dev, q);
 }
 
-static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgpu_ip_block_version *ip,
-				    struct hosttrap_test *t, const char *mcpu, unsigned int version)
+static void check_sample_progress(amdgpu_device_handle dev, struct amdgpu_userq *q,
+				  const volatile struct hosttrap_samples *samples,
+				  const char *phase)
+{
+	uint32_t before = samples->count;
+	struct timespec start;
+
+	igt_gettime(&start);
+	do {
+		submit_pcs_work(dev, q);
+	} while (samples->count == before && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
+	igt_assert_f(samples->count > before, "No new host-trap PC %s (count %u)\n", phase, before);
+}
+
+static void install_hosttrap(amdgpu_device_handle dev, struct hosttrap_test *t,
+			     unsigned int tma_offset)
 {
-	struct amdgpu_userq *q = &t->queue;
 	union drm_amdgpu_vm trap = { .in.op = AMDGPU_VM_OP_SET_L2_TRAP };
-	struct amdgpu_cmd_base *cmd;
-	size_t shader_size, handler_size;
 
-	amdgpu_userq_init(dev, q, ip, AMD_IP_COMPUTE, PCS_BO_SIZE);
-	t->queue_ready = true;
-	amdgpu_userq_cmd_begin(q);
-	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsWorkloadIsa,
-					   (uint8_t *)q->cmd_ptr + PCS_SHADER_OFFSET,
-					   PCS_TBA_OFFSET - PCS_SHADER_OFFSET, &shader_size), 0);
-	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsHostTrapIsa,
-					   (uint8_t *)q->cmd_ptr + PCS_TBA_OFFSET,
-					   PCS_TMA_OFFSET - PCS_TBA_OFFSET, &handler_size), 0);
-	trap.in.l2trap.tba_va = q->cmd_mc + PCS_TBA_OFFSET;
-	trap.in.l2trap.tba_sz = handler_size;
-	trap.in.l2trap.tma_va = q->cmd_mc + PCS_TMA_OFFSET;
+	trap.in.l2trap.tba_va = t->trap_mc;
+	trap.in.l2trap.tba_sz = t->handler_size;
+	trap.in.l2trap.tma_va = t->trap_mc + tma_offset;
 	trap.in.l2trap.tma_sz = sizeof(struct hosttrap_samples);
 	igt_assert_eq(drmIoctl(amdgpu_device_get_fd(dev), DRM_IOCTL_AMDGPU_VM, &trap), 0);
 	t->installed = true;
+}
 
+static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgpu_ip_block_version *ip,
+				    struct hosttrap_test *t, const char *mcpu, uint32_t gc,
+				    size_t shader_offset)
+{
+	struct amdgpu_userq *q = &t->queue;
+	struct amdgpu_cmd_base *cmd;
+	size_t shader_size;
+	unsigned int version = gc >> 16;
+
+	/* Navi31 applies the SA0 trap workaround when it creates the queue. */
+	igt_assert_eq(amdgpu_bo_alloc_and_map_raw(dev, PCS_TRAP_SIZE, 4096, AMDGPU_GEM_DOMAIN_GTT,
+						  AMDGPU_GEM_CREATE_VM_ALWAYS_VALID, AMDGPU_VM_MTYPE_UC,
+						  &t->trap_bo, &t->trap_cpu, &t->trap_mc, &t->trap_va), 0);
+	memset(t->trap_cpu, 0, PCS_TRAP_SIZE);
+	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsHostTrapIsa, t->trap_cpu, PCS_TMA_OFFSET,
+					   &t->handler_size), 0);
+	install_hosttrap(dev, t, PCS_TMA_OFFSET);
+
+	amdgpu_userq_init(dev, q, ip, AMD_IP_COMPUTE, PCS_CMD_SIZE);
+	t->queue_ready = true;
+	amdgpu_userq_cmd_begin(q);
+	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsWorkloadIsa,
+					   (uint8_t *)q->cmd_ptr + shader_offset,
+					   PCS_CMD_SIZE - shader_offset, &shader_size), 0);
 	cmd = q->base_cmd;
 	amdgpu_dispatch_init(AMD_IP_COMPUTE, cmd, version);
-	amdgpu_dispatch_write_cumask(cmd, version);
-	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + PCS_SHADER_OFFSET, version,
+	if (gc >= 0x0b0000 && gc <= 0x0b0003)
+		amdgpu_dispatch_write_cumask_mask(cmd, version, 0xffff);
+	else
+		amdgpu_dispatch_write_cumask(cmd, version);
+	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + shader_offset, version,
 				 BACKEND_SE_GC_SHADER_EXEC_SUCCESS);
 	amdgpu_userq_compute_set_sh_reg(cmd, SH_REG(mmCOMPUTE_NUM_THREAD_X),
 					(uint32_t[]){ 32, 1, 1 }, 3);
@@ -398,17 +438,58 @@ static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgp
 	cmd->emit(cmd, PACKET3_COMPUTE(PACKET3_EVENT_WRITE, 0));
 	cmd->emit(cmd, 7 | (4 << 8)); /* CS_PARTIAL_FLUSH, event index 4 */
 	cmd->emit_aligned(cmd, 7, GFX_COMPUTE_NOP);
-	igt_assert(cmd->cdw * sizeof(uint32_t) <= PCS_SHADER_OFFSET);
+	igt_assert(cmd->cdw * sizeof(uint32_t) <= shader_offset);
 	return shader_size;
 }
 
-static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t major, uint32_t minor,
-				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t,
-				  bool with_pmc)
+static void check_sample_pcs(const volatile struct hosttrap_samples *samples,
+			     uint64_t shader, size_t shader_size)
+{
+	uint32_t count = samples->count;
+
+	igt_assert_f(count, "No host-trap PC recorded for shader at %#" PRIx64 "\n", shader);
+	igt_info("Host traps=%u, first PC=%#" PRIx64 ", shader=[%#" PRIx64 ", %#" PRIx64 ")\n",
+		 count, samples->pc[0], shader, shader + shader_size);
+	for (uint32_t i = 0; i < count && i < ARRAY_SIZE(samples->pc); i++) {
+		uint64_t pc = samples->pc[i];
+
+		igt_assert_f(pc >= shader && pc < shader + shader_size && !(pc & 3),
+			     "Sample %u has PC %#" PRIx64 " outside the shader instructions\n", i, pc);
+	}
+}
+
+enum hosttrap_case {
+	HOSTTRAP_SAMPLES,
+	HOSTTRAP_WITH_PMC,
+	HOSTTRAP_REPLACE_TMA,
+};
+
+static const struct amdgpu_ip_block_version *
+hosttrap_compute_ip(amdgpu_device_handle dev, uint32_t major, uint32_t minor,
+		    char mcpu[32], uint32_t *gc)
 {
 	struct drm_amdgpu_info_hw_ip gfx;
 	struct amdgpu_gpu_info gpu;
 	const struct amdgpu_ip_block_version *ip;
+
+	igt_assert_eq(amdgpu_query_hw_ip_info(dev, AMD_IP_COMPUTE, 0, &gfx), 0);
+	*gc = gfx.ip_discovery_version; /* major:minor:revision, eight bits each */
+	igt_require_f((*gc >> 16) == 11 || (*gc >> 8) == 0x0c00,
+		      "Host-trap test shader supports GFX11 and GFX12.0\n");
+	igt_assert_eq(amdgpu_query_gpu_info(dev, &gpu), 0);
+	igt_assert_eq(setup_amdgpu_ip_blocks(major, minor, &gpu, dev), 0);
+	ip = amdgpu_userq_ip_require(dev, AMD_IP_COMPUTE);
+	igt_require(ip);
+	igt_require_f(amdgpu_llvm_asm_init() == 0, "LLVM assembler unavailable\n");
+	amdgpu_format_mcpu(*gc >> 16, (*gc >> 8) & 0xff, *gc & 0xff, mcpu, 32);
+	return ip;
+}
+
+static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t major, uint32_t minor,
+				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t,
+				  enum hosttrap_case scenario)
+{
+	const struct amdgpu_ip_block_version *ip;
 	struct amdgpu_userq *q = &t->queue;
 	const volatile struct hosttrap_samples *samples;
 	struct timespec start;
@@ -418,25 +499,14 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
 	uint32_t count, gc;
 	int ret;
 
-	igt_assert_eq(amdgpu_query_hw_ip_info(dev, AMD_IP_COMPUTE, 0, &gfx), 0);
-	gc = gfx.ip_discovery_version; /* major:minor:revision, eight bits each */
-	igt_require_f((gc >> 16) == 11 || (gc >> 8) == 0x0c00,
-		      "Host-trap test shader supports GFX11 and GFX12.0\n");
-	igt_assert_eq(amdgpu_query_gpu_info(dev, &gpu), 0);
-	igt_assert_eq(setup_amdgpu_ip_blocks(major, minor, &gpu, dev), 0);
-	ip = amdgpu_userq_ip_require(dev, AMD_IP_COMPUTE);
-	igt_require(ip);
-	igt_require_f(amdgpu_llvm_asm_init() == 0, "LLVM assembler unavailable\n");
-	amdgpu_format_mcpu(gc >> 16, (gc >> 8) & 0xff, gc & 0xff, mcpu, sizeof(mcpu));
+	ip = hosttrap_compute_ip(dev, major, minor, mcpu, &gc);
 
 	info.interval = info.interval_min;
 	ret = amdgpu_pc_sampling_create(dev, &info, &t->id);
 	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
 	igt_assert_eq(ret, 0);
-	t->peer = open_client(fd);
-	igt_assert_eq(amdgpu_pc_sampling_create(t->peer, &info, &t->peer_id), 0);
 
-	if (with_pmc) {
+	if (scenario == HOSTTRAP_WITH_PMC) {
 		ret = amdgpu_profiler_reservation(dev, AMDGPU_PROFILER_RESERVE);
 		igt_require_f(ret != -EOPNOTSUPP && ret != -EPERM, "PMC reservation unavailable\n");
 		igt_assert_eq(ret, 0);
@@ -449,40 +519,54 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
 		t->pmc_queue_ready = true;
 		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), 1);
 	}
-	shader_size = prepare_hosttrap_work(dev, ip, t, mcpu, gc >> 16);
+	shader_size = prepare_hosttrap_work(dev, ip, t, mcpu, gc, PCS_SHADER_OFFSET);
 	shader = q->cmd_mc + PCS_SHADER_OFFSET;
-	samples = (const void *)((uint8_t *)q->cmd_ptr + PCS_TMA_OFFSET);
+	samples = (const void *)((uint8_t *)t->trap_cpu + PCS_TMA_OFFSET);
 	igt_assert_eq(amdgpu_pc_sampling_start(dev, t->id), 0);
-	igt_gettime(&start);
-	do {
-		submit_pcs_work(dev, q);
-	} while (!samples->count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
-	if (with_pmc) {
-		igt_assert_f(samples->count, "No PC samples while PMC is enabled\n");
+	check_sample_progress(dev, q, samples, "after START");
+	if (scenario == HOSTTRAP_REPLACE_TMA) {
+		const volatile struct hosttrap_samples *second =
+			(const void *)((uint8_t *)t->trap_cpu + PCS_SECOND_TMA_OFFSET);
+
+		/* Every dispatch is fenced. Both buffers stay mapped for the entire session. */
+		count = samples->count;
+		igt_assert_eq_u32(second->count, 0);
+		install_hosttrap(dev, t, PCS_SECOND_TMA_OFFSET);
+		check_sample_progress(dev, q, second, "after installing the second TMA");
+		igt_assert_eq_u32(samples->count, count);
+		check_sample_pcs(second, shader, shader_size);
+
+		count = second->count;
+		install_hosttrap(dev, t, PCS_TMA_OFFSET);
+		check_sample_progress(dev, q, samples, "after restoring the first TMA");
+		igt_assert_eq_u32(second->count, count);
+		check_sample_pcs(samples, shader, shader_size);
+		igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), 0);
+		return;
+	}
+	t->peer = open_client(fd);
+	igt_assert_eq(amdgpu_pc_sampling_create(t->peer, &info, &t->peer_id), 0);
+	if (scenario == HOSTTRAP_WITH_PMC) {
 		for (unsigned int enable = 0; enable <= 1; enable++) {
 			igt_assert_eq(amdgpu_profiler_set_pmc(dev, enable), 0);
 			igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), enable);
-			count = samples->count;
-			igt_gettime(&start);
-			do {
-				submit_pcs_work(dev, q);
-			} while (samples->count == count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
-			igt_assert_f(samples->count > count, "PMC toggle stopped PC sampling\n");
+			check_sample_progress(dev, q, samples, "after PMC toggle");
 		}
 	}
 	igt_assert_eq(amdgpu_pc_sampling_start(t->peer, t->peer_id), 0);
+	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &t->sibling_id), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, t->sibling_id), 0);
+	/* Check each STOP before a later START can set the file's trap flag again. */
 	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), 0);
+	check_sample_progress(dev, q, samples, "after stopping one of two sessions on the file");
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), -EALREADY);
+	check_sample_progress(dev, q, samples, "after duplicate STOP");
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, t->sibling_id), -EALREADY);
+	check_sample_progress(dev, q, samples, "after duplicate START");
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->sibling_id), 0);
 
 	count = samples->count;
-	igt_assert_f(count, "No host-trap PC recorded for shader at %#" PRIx64 "\n", shader);
-	igt_info("Host traps=%u, first PC=%#" PRIx64 ", shader=[%#" PRIx64 ", %#" PRIx64 ")\n",
-		 count, samples->pc[0], shader, shader + shader_size);
-	for (uint32_t i = 0; i < count && i < ARRAY_SIZE(samples->pc); i++) {
-		uint64_t pc = samples->pc[i];
-
-		igt_assert_f(pc >= shader && pc < shader + shader_size && !(pc & 3),
-			     "Sample %u has PC %#" PRIx64 " outside the shader instructions\n", i, pc);
-	}
+	check_sample_pcs(samples, shader, shader_size);
 
 	/* Keep dispatching across multiple 16-slot sweeps at the GFX12.0 minimum interval. */
 	igt_gettime(&start);
@@ -491,7 +575,7 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
 	} while (igt_nsec_elapsed(&start) < 100 * NSEC_PER_MSEC);
 	igt_assert_eq_u32(samples->count, count);
 	igt_assert_eq(amdgpu_pc_sampling_stop(t->peer, t->peer_id), 0);
-	if (with_pmc)
+	if (scenario == HOSTTRAP_WITH_PMC)
 		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), 1);
 }
 
@@ -508,6 +592,8 @@ static void cleanup_hosttrap(int fd, amdgpu_device_handle dev, struct hosttrap_t
 		igt_assert_eq(amdgpu_pc_sampling_destroy(t->peer, t->peer_id), 0);
 	if (t->peer)
 		amdgpu_device_deinitialize(t->peer);
+	if (t->sibling_id)
+		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, t->sibling_id), 0);
 	if (t->id)
 		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, t->id), 0);
 	if (t->installed) {
@@ -517,16 +603,72 @@ static void cleanup_hosttrap(int fd, amdgpu_device_handle dev, struct hosttrap_t
 	}
 	if (t->queue_ready)
 		amdgpu_userq_fini(dev, &t->queue);
+	if (t->trap_bo)
+		amdgpu_bo_unmap_and_free(t->trap_bo, t->trap_va, t->trap_mc, PCS_TRAP_SIZE);
 	*t = (struct hosttrap_test){};
 }
 
+static void test_hosttrap_gpuvm_isolation(amdgpu_device_handle dev[2], uint32_t major,
+					  uint32_t minor, struct drm_amdgpu_pcs_sample_info info,
+					  struct hosttrap_test t[2])
+{
+	const struct amdgpu_ip_block_version *ip;
+	const volatile struct hosttrap_samples *samples[2];
+	const size_t offset[] = { PCS_SHADER_OFFSET, PCS_PEER_SHADER_OFFSET };
+	size_t size[2];
+	char mcpu[32];
+	uint32_t gc;
+	int ret;
+
+	ip = hosttrap_compute_ip(dev[0], major, minor, mcpu, &gc);
+	info.interval = info.interval_min;
+	for (int i = 0; i < 2; i++) {
+		ret = amdgpu_pc_sampling_create(dev[i], &info, &t[i].id);
+		igt_require_f(ret != -EEXIST, "Another client selected a different interval\n");
+		igt_assert_eq(ret, 0);
+		/* One START before its first queue, the other with a live queue. */
+		if (!i)
+			igt_assert_eq(amdgpu_pc_sampling_start(dev[i], t[i].id), 0);
+		size[i] = prepare_hosttrap_work(dev[i], ip, &t[i], mcpu, gc, offset[i]);
+		samples[i] = (const void *)((uint8_t *)t[i].trap_cpu + PCS_TMA_OFFSET);
+	}
+
+	for (int active = 0; active < 2; active++) {
+		int idle = 1 - active;
+		uint32_t before = samples[idle]->count;
+		struct timespec start;
+
+		if (active)
+			igt_assert_eq(amdgpu_pc_sampling_start(dev[active], t[active].id), 0);
+		check_sample_progress(dev[active], &t[active].queue, samples[active], "on active GPUVM");
+		igt_gettime(&start);
+		do {
+			submit_pcs_work(dev[idle], &t[idle].queue);
+		} while (igt_nsec_elapsed(&start) < 100 * NSEC_PER_MSEC);
+		igt_assert_eq_u32(samples[idle]->count, before);
+		igt_assert_eq(amdgpu_pc_sampling_stop(dev[active], t[active].id), 0);
+		check_sample_pcs(samples[active], t[active].queue.cmd_mc + offset[active],
+				 size[active]);
+	}
+
+	for (int i = 0; i < 2; i++)
+		igt_assert_eq(amdgpu_pc_sampling_start(dev[i], t[i].id), 0);
+	for (int i = 0; i < 2; i++)
+		check_sample_progress(dev[i], &t[i].queue, samples[i], "with both GPUVMs sampling");
+	for (int i = 0; i < 2; i++) {
+		igt_assert_eq(amdgpu_pc_sampling_stop(dev[i], t[i].id), 0);
+		check_sample_pcs(samples[i], t[i].queue.cmd_mc + offset[i], size[i]);
+	}
+}
+
 int igt_main()
 {
 	struct drm_amdgpu_pcs_sample_info *formats, *hosttrap = NULL;
 	amdgpu_device_handle dev, peer;
 	uint32_t count, returned, version, major, minor;
 	int fd, ret;
-	static struct hosttrap_test samples;
+	static struct hosttrap_test samples, isolated[2];
+	static amdgpu_device_handle clients[2];
 
 	igt_fixture() {
 		fd = drm_open_driver_render(DRIVER_AMDGPU);
@@ -648,7 +790,33 @@ int igt_main()
 	igt_describe("Check sampled PCs against a running shader and stop recording while a peer samples.");
 	igt_subtest("hosttrap-samples") {
 		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
-		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, false);
+		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, HOSTTRAP_SAMPLES);
+	}
+	igt_fixture() {
+		cleanup_hosttrap(fd, dev, &samples);
+	}
+	igt_describe("Switch sampling between two live GPUVMs and check that only the active TMA receives PCs.");
+	igt_subtest("hosttrap-gpuvm-isolation") {
+		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
+		for (int i = 0; i < 2; i++)
+			clients[i] = open_client(fd);
+		test_hosttrap_gpuvm_isolation(clients, major, minor, *hosttrap, isolated);
+	}
+	igt_fixture() {
+		for (int i = 0; i < 2; i++) {
+			if (!clients[i])
+				continue;
+			if (isolated[i].id)
+				amdgpu_pc_sampling_stop(clients[i], isolated[i].id);
+			cleanup_hosttrap(amdgpu_device_get_fd(clients[i]), clients[i], &isolated[i]);
+			amdgpu_device_deinitialize(clients[i]);
+			clients[i] = NULL;
+		}
+	}
+	igt_describe("Redirect host-trap samples between two TMAs on the same live session and queue.");
+	igt_subtest("hosttrap-replace-tma") {
+		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
+		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, HOSTTRAP_REPLACE_TMA);
 	}
 	igt_fixture() {
 		cleanup_hosttrap(fd, dev, &samples);
@@ -656,7 +824,7 @@ int igt_main()
 	igt_describe("Keep collecting valid host-trap PCs across PMC enable/disable, without changing the PMC gate on PCS stop.");
 	igt_subtest("pmc-hosttrap-samples") {
 		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
-		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, true);
+		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, HOSTTRAP_WITH_PMC);
 	}
 	igt_fixture() {
 		cleanup_hosttrap(fd, dev, &samples);
-- 
2.50.1

