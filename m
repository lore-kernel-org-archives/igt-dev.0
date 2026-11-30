Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2D1606A33D
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2eRhbCb6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D0B610ED16;
	Mon, 30 Nov 2026 01:28:57 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010030.outbound.protection.outlook.com [52.101.56.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B14F610EAB2
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eSoenZLvJ6O6OMM8nunw87iMxcdV/p58VjXO6lSDqm5VxC9cUnxwBOKqLfAU1lA5/zJwBLBr1dV1sXuPj3SdCIi6orKv4KBQcT2vKHuTBdZ85l7OolnOpcr5+4KmtLrJVXakN29/Hc00GoojkU0rd9nuUMufpULtSScwbbxLsxOBsoTARz0HyPj3BAttqje+8o8JabV4vDJts3JhyH+nFuVBC53EOrcUoReeAytvURsjMvTcPudLFNCOxECA4ZU+OZknJ34gb00tu/+J3IpsTlPCd36PTHDQcfPZWzqADV/kHoJuMzsA2dOkt3+RRBWW7MxpfYZsMqTicV0W78WGhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DMrvhPAIueBFUPf2bcUVvRWcaEGfuN1LgeUUHguU1Q8=;
 b=fwOUdfUAKVeiHA/Wp73hfWLNcs7sr7FucFXLVKf4iNrwnQC2tJzGFxgxJgBBGD10UImqT095L+WnYSN9RzAAKsGr5eolxDeoGYxr23wUBcEFP3c+Uf7tP6RA6/H+CpyfcV/EcPNCwnbmBHeMk6vP7eHsrWNzm9ZxLXAi8mU1Ny/w4eBeTZIbEHwb2hnETpuPC28B/Ycjebqxrt/8vEXdJQSOWtGK0RkGLMZECvOb2F/E5nHI5Oqc56jwEgBf4vFZO2njGFJi8vbpfSgiFZi1msTlQUOKzmC5z7G5s5OwHMu555r8+ZuZ57EC+SJt9iNcq320u4oHN2Hu/vba+RB9ZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DMrvhPAIueBFUPf2bcUVvRWcaEGfuN1LgeUUHguU1Q8=;
 b=2eRhbCb61oGRUSFE268PnasN4yS+tQ9rCnJ37BwMogRTgQY6JWIhbDA74J0cNaDnPO9Fv6OUoNQD3EoWtD5wP2bloFBpRew5T50GDJq6vn1JY5gcz0UVfLOBjAw4mLnqRU2ohTT7yXmaiH+l33sq4RgmSa1Evh04PY3AhX6hu2Y=
Received: from CH5PR05CA0023.namprd05.prod.outlook.com (2603:10b6:610:1f0::25)
 by MW4PR12MB7430.namprd12.prod.outlook.com (2603:10b6:303:224::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:23:09 +0000
Received: from LV8PEPF0000005A.namprd02.prod.outlook.com
 (2603:10b6:610:1f0:cafe::23) by CH5PR05CA0023.outlook.office365.com
 (2603:10b6:610:1f0::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.9 via Frontend Transport; Mon, 30
 Nov 2026 01:23:08 +0000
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
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 01:23:08 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:07 -0600
Received: from AB350-desktop.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 19:23:07 -0600
From: <vitaly.prosyak@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>, "Claude
 Sonnet 5" <noreply@anthropic.com>
Subject: [PATCH 5/9] tests/amdgpu/amd_fuzzing: add missing AMDGPU_INFO query
 IDs
Date: Sun, 29 Nov 2026 20:17:39 -0500
Message-ID: <20261130012256.65432-5-vitaly.prosyak@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130012256.65432-1-vitaly.prosyak@amd.com>
References: <20261130012256.65432-1-vitaly.prosyak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005A:EE_|MW4PR12MB7430:EE_
X-MS-Office365-Filtering-Correlation-Id: ec257149-4426-442d-f0e4-08df4e807db9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|6123799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|11063799006|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: VjZcGAWaOq9tpaFPF7geXHxj8kHxTpM71K66GK9uOtBFuM5GFaefsnnTU/m8tY8ZNBBfbTPpGWlQSMl47UVlv//XMJXU0kPY4Nbl3QYd7y2l+2xc8HU43WOc/gAkWPPc4eWt3xV3NSDqUcduojiTH7A7pw8TjVDtPkjikEQnWSi3hhII3N6T56xn+gEgL3Kr1RR36MiU4kVoDZmCuCQczdLCfPFxneDHLXEdFUKj9fHp9ieooQNOwwuzOJOfxmYIgleskit2o8fZQPqgxgPhjdeDcZ0W7P/pmd5pb7maextLubqZ5vm+1Sasw8aTV7+7FXmb7ti3jzpxEj9Zk4U3bHD7WNopfWiLd74eGUJbTpr1cRwI14X/T+7ZyzMNNTAFcD023XEya0DDl+zZ/x5tKTXLGloSxH0bKTx3wz7jIvCob+HdsinEyJBry70I4t4B3WmCN9J88Pquf+kOKCp5ZPf3/wICHtAvauaXLKbD/v7GK+0c11mZh0OUNZVn4+SG62gbScTA04heOa3O+vko37dnLIap+bOUjLyuiOF8jqWIo5uTkMpCaCjPLY6qidkx60bQ/dvTqBtRdhap27DMo+cusc5AC5s/EjIIE9u0MvIdCjutFT37EMyNEs46Fmo93SG3oz5eX6kiT5/S2nEBVTLrjR8jXm8RJ/MTPOovCoz70SPjR7hV1JQeiglFuZLYhLkmU8Lf4fWJiGEkruc93Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(6123799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 99Yf+tIYIfzzWT6w7X0kBIoYwRLDQwxhDbQOW8Hj0Z2Pzzsdrv1Cp/FbcrgS1ruw/YCBvseBfytY1kVk1XSpmaHCKU3WKZxMDq4EDWqiglZ+oCdQaUFvmMHhZdC5vqJGd7iIHgQ/qxr8B9iA0gEzH4rCfVfMADW1dn1xl5kEctIF4qW9zLhw3knJlPh1ad3GYR6LFFvFqblfE17FQHGgXBNGmFMRM6qXm1ouYU5nTJIfKF67VOSJEMcIfBZvFlCUQo3jkTY7EGKnUyCBCeRWY38wVOA/QXxtYQpwU91EdGa1w3LokIf23dcJo5F2SDDDl5uusxR0urzVm9vg6WN8UYgX3yeeS4MAJxQgB8gPmoWv2ApShUZAVeSlsBcl3U40G20UzvrMgJYCvPUqq9vQLxC0mOy2TzqxEJXQa9KBRhMW+fw2/rVenFJ+OCHGXVYB
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:23:08.1601 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ec257149-4426-442d-f0e4-08df4e807db9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7430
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

The exhaustive AMDGPU_INFO query sweep was not actually exhaustive:
cross-checked every AMDGPU_INFO_* query ID defined in the kernel's
amdgpu_drm.h against this sweep and found 7 of 27 non-RAS/non-codec
IDs missing entirely -- VCE_CLOCK_TABLE, NUM_HANDLES,
NUM_VRAM_CPU_PAGE_FAULTS, VRAM_LOST_COUNTER, MAX_IBS, GPUVM_FAULT,
and UQ_FW_AREAS. None are deprecated. Add them to the query table.

Runtime-verified on the unified-interface kernel: boundary-fuzzing
exercises all 7 new queries, none crash (one returns EINVAL, the rest
return 0).

Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Jesse Zhang <jesse.zhang@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 tests/amdgpu/amd_fuzzing.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tests/amdgpu/amd_fuzzing.c b/tests/amdgpu/amd_fuzzing.c
index 6271768fa..8baa7aa64 100644
--- a/tests/amdgpu/amd_fuzzing.c
+++ b/tests/amdgpu/amd_fuzzing.c
@@ -1692,6 +1692,13 @@ amd_boundary_fuzzing(int fd)
 			AMDGPU_INFO_VBIOS,
 			AMDGPU_INFO_SENSOR,
 			AMDGPU_INFO_VIDEO_CAPS,
+			AMDGPU_INFO_VCE_CLOCK_TABLE,
+			AMDGPU_INFO_NUM_HANDLES,
+			AMDGPU_INFO_NUM_VRAM_CPU_PAGE_FAULTS,
+			AMDGPU_INFO_VRAM_LOST_COUNTER,
+			AMDGPU_INFO_MAX_IBS,
+			AMDGPU_INFO_GPUVM_FAULT,
+			AMDGPU_INFO_UQ_FW_AREAS,
 			0,              /* invalid: zero */
 			0xDEAD,         /* invalid: garbage */
 			UINT32_MAX,     /* invalid: max */
-- 
2.56.1

