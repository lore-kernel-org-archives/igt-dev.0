Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80234606A31D
	for <igt-dev@archiver.kernel.org>; Sun, 13 Dec 2026 13:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jZDzXzMX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33EF010E6C2;
	Sun, 13 Dec 2026 13:12:15 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F78110E6D6
 for <igt-dev@lists.freedesktop.org>; Sun, 13 Dec 2026 13:10:09 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aa55j33ozymYa+CggWhsPqnB9niDpemn39zO0McKG90BgGoYrpltNivGAgD04i4gzy7BHQ7hXAf4ygfzA+/ytwMMhiV1Nx6LQIMwekF7XuotzBLe6SoVT/nRxKyhoJWEribY4ShBHz8Dnyat9+dfA8QC6U/MKwM+CoyYOxvKQpc04q4imbazkjHVVxtmLS/BW6eZuXzRIxNAHTwQPeQT0Achz1ssONxNO45OlvpwN3s4hqa8RPV+7pwxyVLe2aB/W3MllCZ/Z9i/pqar9Gd1XPSuIqp5nfmxfIwg1DTV6vBSXj8zGWcoqAct0zjWaBmtRM12h9C3LEH6lvALUX7wfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CUpaqKmxPfoo/C5oyUtyHy7V9gzOwMv9yxLaQmE/dUM=;
 b=i38TrxrV3Jly3JdmWmOE4w77Bbviyp1FKe5SS/q1ofpV5n3jTUrEDkay/hd6Sp08a5BoqvaA6RdHkueR5qkdRUDgvlz8h9FzSKHqx+hsw43vEvWgGUn0E7nyhjbKfR5OKa3QHcXadyo7uu6NOk4iYenN6M3b6JSgQuOmklAUfTfotRb0D9BGif08tVYeImS5ueHtc5YmEbzBs8kyONbg5sRCPbw97uxxATpWqPZFhsFEtzIFFXeD8NCTUG6OrGZtU6gRbe4XsYgAy+9ednT7TNm/b1C9kgW4wlHppv4+HtbPWHMNQw8xqNspAVXtgUOiisoYMQdhooIVTyA1B2tcOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CUpaqKmxPfoo/C5oyUtyHy7V9gzOwMv9yxLaQmE/dUM=;
 b=jZDzXzMXcCNKWPXIp81niu8g99x4JVwIsZcduL/rpiXBZxrJUUoXGONkD4VUgkGXCuRQv5Tgo+WDFRlVGy3jMG1mF+eaje+KXtvqwDYBovT++Ok/g09rhyOb1x3AgfphmNWlu/s/HSqy5El3nl388ze7itm3S9cPwaZpdD4JH+Q=
Received: from CH0PR03CA0292.namprd03.prod.outlook.com (2603:10b6:610:e6::27)
 by DM6PR12MB4340.namprd12.prod.outlook.com (2603:10b6:5:2a8::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:10:02 +0000
Received: from CH2PEPF00016D47.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::20) by CH0PR03CA0292.outlook.office365.com
 (2603:10b6:610:e6::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:10:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D47.mail.protection.outlook.com (10.167.244.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:01 +0000
Received: from fdavid-dev.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 14:34:30 -0600
From: David Francis <David.Francis@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: David Francis <David.Francis@amd.com>
Subject: [PATCH v4 2/2] tests/amdgpu: Tests for amdgpu userq list and change
Date: Fri, 11 Dec 2026 15:34:11 -0500
Message-ID: <20261211203411.926723-2-David.Francis@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211203411.926723-1-David.Francis@amd.com>
References: <20261211203411.926723-1-David.Francis@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D47:EE_|DM6PR12MB4340:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f03764d-9469-461d-5cde-08df591a6573
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info: 7Limx6LxE4y185Be1SdGAeUb/Xnivn5KuNBzOyFMBNs5QuL9GbEe/sRaNHNsSLJhtbBgE6gmIo/cdDdaXvY3EMSUlWhltXs9tbzZ3kBZ/RbGrGtCyKyayA5PNqIZ5EQRdZYINyv1XM3AZC2n1bmjDTT/RPSHYeLfvwqmeN8QEJjdoK0CebYkSKh5Bb/CEkMvsZslgoI1oqtzcJ3JWFkGNa4hVQ4vb3zsTvK11uIqLMSkjhnQll4Q/1zjrZIKVkwEffZdVrBcdUPysi1W6V2POQ82lvAcTy3qtcnWar6JrhDpcjlVZ0rhf2g+hjWcBC4Y/TOyptrE6hj2pDPrOu7sU00Cs0+bWw/mgbr7TNzyOSKFSwcL8nSXIQkRAtJvinQFPGTLu/4f+cwqJqgz0nvXAZlkWyzfzoUKgOANOUkoFUbQi7us2XoFI8cTqwkH7I2Kf0H7PxUyIeZMLGxZZZYSAnNILc9I8ftToKw9fHoADu/q0sIXZmISJ9Ji/Qjmnw5b6SCv/eYm8w9LP/Z8+mQtiboKBdLcFUOSa8oj2j/GRcLr8CSr/zId8mVo1aqIaeh0l0PEtgznhz/NmuiaDiwprdYSCu5vT8e8y5q3T1pqmvnub9ZAegN/MQNNjDGoW7wLaHQOK5JhqgnpSQ+V/1Fi6x6ru+OgxvtpClWxRD+RAMv5uCvDExFJV5fqDeuNvefIdHFdwT/W/W4boy3cBMraeA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: /ut6lD37V6NsLyVUi0uQf8Dq0C5D/GRAzY72RnNx+egJns+wK2LTZU44JhSV7TZpwvVMQ6lTP2ecowtAIsxXHbb9VQmQs6Oe183WWNOB4Xo3lajzHcdLqxwu+wrnJNzGSkfZmfllS7a8i4Gzg4DE3NPDxsa3aYfBRkSnEYB1Qm6AyEW0/PKvSKROcZEGkrb3vRLqQVfQyd8U276dACmoIXWDprbiGnpzEdaQwl6xVev233BzyljsesTZZIKIDDiKXyaAHn1RwHDfW7aceS9lLwG1XEQmtDe5/m10sxfixlg2mOFEzHNnS0A0JCzC0GXmjY5n1niMmFmYZJYSB7LiIvjNuhwJGbsnTZodNGIXt3GR9gNq3c+vrWWe+1gneYVrIIz6ooPyKbVyDx+WCIE/xoJab0msEOoWEaQ5Qzw517nL93fn4cbBygiXf4BMRVT2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:01.5427 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f03764d-9469-461d-5cde-08df591a6573
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D47.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4340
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two new amdgpu userq interfaces are being added -
AMDGPU_USERQ_OP_LIST and AMDGPU_USERQ_OP_CHANGE_ID.

Add tests for edge cases and race conditions

v2: Various fixes and clarifications
v3: Use random for race thread; add tests for listing mixed queues
v4: Split patch; Add another test for change

Signed-off-by: David Francis <David.Francis@amd.com>
---
 tests/amdgpu/amd_userq.c | 714 +++++++++++++++++++++++++++++++++++++++
 tests/amdgpu/meson.build |   1 +
 2 files changed, 715 insertions(+)
 create mode 100644 tests/amdgpu/amd_userq.c

diff --git a/tests/amdgpu/amd_userq.c b/tests/amdgpu/amd_userq.c
new file mode 100644
index 000000000..0c4d86c11
--- /dev/null
+++ b/tests/amdgpu/amd_userq.c
@@ -0,0 +1,714 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ */
+
+#include "igt.h"
+#include <amdgpu_drm.h>
+#include <amdgpu.h>
+#include <time.h>
+#include <sys/ioctl.h>
+#include "lib/amdgpu/amd_ip_blocks.h"
+#include "lib/amdgpu/amd_memory.h"
+#include "lib/amdgpu/amd_PM4.h"
+#include "lib/amdgpu/compute_utils/amd_dispatch.h"
+#include "lib/amdgpu/compute_utils/amd_dispatch_helpers.h"
+#include "lib/amdgpu/shaders/amd_shaders.h"
+#include "lib/amdgpu/compute_utils/amd_shared_dispatch.h"
+
+#define RACE_DURATION_SEC 1
+
+static int amd_userq_change(int fd, uint32_t queue_id, uint32_t new_queue_id)
+{
+	union drm_amdgpu_userq userq = {0};
+
+	userq.change_in.op = AMDGPU_USERQ_OP_CHANGE_ID;
+	userq.change_in.queue_id = queue_id;
+	userq.change_in.new_queue_id = new_queue_id;
+
+	return ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+}
+
+static int amd_userq_free(int fd, uint32_t queue_id)
+{
+	union drm_amdgpu_userq userq = {0};
+
+	userq.in.op = AMDGPU_USERQ_OP_FREE;
+	userq.in.queue_id = queue_id;
+
+	return ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+}
+
+static void
+test_list_handles(amdgpu_device_handle device, int fd, const struct amdgpu_gpu_info *gpu_info, int *ip_types, int num_qs)
+{
+	const struct amdgpu_ip_block_version *compute_ip_block = get_ip_block(device, AMD_IP_COMPUTE);
+	const struct amdgpu_ip_block_version *gfx_ip_block = get_ip_block(device, AMD_IP_GFX);
+	const struct amdgpu_ip_block_version *sdma_ip_block = get_ip_block(device, AMD_IP_DMA);
+	struct drm_amdgpu_userq_mqd_compute_gfx11 *compute_mqds;
+	struct drm_amdgpu_userq_mqd_gfx11 *gfx_mqds;
+	struct drm_amdgpu_userq_mqd_sdma_gfx11 *sdma_mqds;
+	struct drm_amdgpu_userq_list_entry *entries;
+	struct amdgpu_ring_context *ring_contexts;
+	union drm_amdgpu_userq userq;
+	int ret, i;
+
+	igt_assert(num_qs > 0);
+
+	ring_contexts = calloc(num_qs, sizeof(struct amdgpu_ring_context));
+	igt_assert(ring_contexts);
+
+	entries = calloc(num_qs, sizeof(struct drm_amdgpu_userq_list_entry));
+	igt_assert(entries);
+
+	/* Only a third of these will be used */
+	compute_mqds = calloc(num_qs, sizeof(struct drm_amdgpu_userq_mqd_compute_gfx11));
+	igt_assert(compute_mqds);
+	gfx_mqds = calloc(num_qs, sizeof(struct drm_amdgpu_userq_mqd_gfx11));
+	igt_assert(gfx_mqds);
+	sdma_mqds = calloc(num_qs, sizeof(struct drm_amdgpu_userq_mqd_sdma_gfx11));
+	igt_assert(sdma_mqds);
+
+	/* Create queues */
+	for (i = 0; i < num_qs; i++) {
+		igt_assert(ip_types[i] == AMD_IP_COMPUTE || ip_types[i] == AMD_IP_GFX || ip_types[i] == AMD_IP_DMA);
+
+		if (ip_types[i] == AMD_IP_COMPUTE)
+			compute_ip_block->funcs->userq_create(device, &ring_contexts[i], compute_ip_block->type);
+		else if (ip_types[i] == AMD_IP_GFX)
+			gfx_ip_block->funcs->userq_create(device, &ring_contexts[i], gfx_ip_block->type);
+		else if (ip_types[i] == AMD_IP_DMA)
+			sdma_ip_block->funcs->userq_create(device, &ring_contexts[i], sdma_ip_block->type);
+	}
+
+	/* List with num_entries less than number of queues, gives number of queues */
+	userq.list_in_out.op = AMDGPU_USERQ_OP_LIST;
+	userq.list_in_out.num_entries = 0;
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(userq.list_in_out.num_entries, num_qs);
+
+	/* List with correct number of entries but mqd size 0, gives mqd size */
+	userq.list_in_out.op = AMDGPU_USERQ_OP_LIST;
+	userq.list_in_out.num_entries = num_qs;
+	userq.list_in_out.entries = (uint64_t)entries;
+	for (i = 0; i < num_qs; i++)
+		entries[i].mqd_size = 0;
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(userq.list_in_out.num_entries, num_qs);
+	for (i = 0; i < num_qs; i++) {
+		if (ip_types[i] == AMD_IP_COMPUTE)
+			igt_assert_eq(entries[i].mqd_size, sizeof(struct drm_amdgpu_userq_mqd_compute_gfx11));
+		else if (ip_types[i] == AMD_IP_GFX)
+			igt_assert_eq(entries[i].mqd_size, sizeof(struct drm_amdgpu_userq_mqd_gfx11));
+		else if (ip_types[i] == AMD_IP_DMA)
+			igt_assert_eq(entries[i].mqd_size, sizeof(struct drm_amdgpu_userq_mqd_sdma_gfx11));
+	}
+
+	/* List with correct number of entries and mqd size, gives queue information */
+	userq.list_in_out.op = AMDGPU_USERQ_OP_LIST;
+	userq.list_in_out.num_entries = num_qs;
+	userq.list_in_out.entries = (uint64_t)entries;
+	for (i = 0; i < num_qs; i++) {
+		if (ip_types[i] == AMD_IP_COMPUTE) {
+			entries[i].mqd_size = sizeof(struct drm_amdgpu_userq_mqd_compute_gfx11);
+			entries[i].mqd_data = (uint64_t)&compute_mqds[i];
+		} else if (ip_types[i] == AMD_IP_GFX) {
+			entries[i].mqd_size = sizeof(struct drm_amdgpu_userq_mqd_gfx11);
+			entries[i].mqd_data = (uint64_t)&gfx_mqds[i];
+		} else if (ip_types[i] == AMD_IP_DMA) {
+			entries[i].mqd_size = sizeof(struct drm_amdgpu_userq_mqd_sdma_gfx11);
+			entries[i].mqd_data = (uint64_t)&sdma_mqds[i];
+		}
+	}
+
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	igt_assert_eq(ret, 0);
+
+	for (i = 0; i < num_qs; i++) {
+		igt_assert(entries[i].queue_id > 0);
+		igt_assert_eq(entries[i].ip_type, ip_types[i]);
+		igt_assert(entries[i].doorbell_handle > 0);
+		igt_assert_eq(entries[i].flags, 0);
+
+		igt_assert(entries[i].queue_va > 0);
+		igt_assert(entries[i].queue_size > 0);
+		igt_assert(entries[i].rptr_va > 0);
+		igt_assert(entries[i].wptr_va > 0);
+
+		if (ip_types[i] == AMD_IP_COMPUTE) {
+			igt_assert(compute_mqds[i].eop_va > 0);
+			compute_ip_block->funcs->userq_destroy(device, &ring_contexts[i], compute_ip_block->type);
+		} else if (ip_types[i] == AMD_IP_GFX) {
+			igt_assert(gfx_mqds[i].shadow_va > 0);
+			igt_assert(gfx_mqds[i].csa_va > 0);
+			gfx_ip_block->funcs->userq_destroy(device, &ring_contexts[i], gfx_ip_block->type);
+		} else if (ip_types[i] == AMD_IP_DMA) {
+			igt_assert(sdma_mqds[i].csa_va > 0);
+			sdma_ip_block->funcs->userq_destroy(device, &ring_contexts[i], sdma_ip_block->type);
+		}
+	}
+
+	free(ring_contexts);
+	free(entries);
+	free(compute_mqds);
+	free(gfx_mqds);
+	free(sdma_mqds);
+}
+
+static bool kernel_has_list_and_change(amdgpu_device_handle device, int fd, int ip_type)
+{
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(device, ip_type);
+	struct amdgpu_ring_context ring_context = {0};
+	union drm_amdgpu_userq userq;
+	int ret, queue_id, new_queue_id;
+
+	userq.list_in_out.op = AMDGPU_USERQ_OP_LIST;
+	userq.list_in_out.num_entries = 0;
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	if (ret != 0)
+		return false;
+
+	ip_block->funcs->userq_create(device, &ring_context, ip_block->type);
+
+	queue_id = ring_context.queue_id;
+	new_queue_id = queue_id + 1;
+
+	ret = amd_userq_change(fd, queue_id, new_queue_id);
+	if (ret != 0)
+		return false;
+
+	amd_userq_free(fd, new_queue_id);
+	amd_userq_free(fd, queue_id);
+
+	return true;
+}
+
+static void
+test_list_bad_entries(amdgpu_device_handle device, int fd, const struct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(device, ip_type);
+	struct amdgpu_ring_context ring_context = {0};
+	union drm_amdgpu_userq userq;
+	int ret;
+
+	ip_block->funcs->userq_create(device, &ring_context, ip_block->type);
+
+	userq.list_in_out.op = AMDGPU_USERQ_OP_LIST;
+	userq.list_in_out.num_entries = 0;
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(userq.list_in_out.num_entries, 1);
+
+	userq.list_in_out.op = AMDGPU_USERQ_OP_LIST;
+	userq.list_in_out.num_entries = 1;
+	/* entries pointer is NULL, should EFAULT */
+	userq.list_in_out.entries = 0;
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	igt_assert(ret != 0);
+	igt_assert(errno == EFAULT);
+
+	ip_block->funcs->userq_destroy(device, &ring_context, ip_block->type);
+}
+
+static void
+test_list_bad_mqd(amdgpu_device_handle device, int fd, const struct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(device, ip_type);
+	struct drm_amdgpu_userq_list_entry entry = {0};
+	struct amdgpu_ring_context ring_context = {0};
+	union drm_amdgpu_userq userq;
+	int ret;
+
+	ip_block->funcs->userq_create(device, &ring_context, ip_block->type);
+
+	userq.list_in_out.op = AMDGPU_USERQ_OP_LIST;
+	userq.list_in_out.num_entries = 0;
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(userq.list_in_out.num_entries, 1);
+
+	userq.list_in_out.op = AMDGPU_USERQ_OP_LIST;
+	userq.list_in_out.num_entries = 1;
+	userq.list_in_out.entries = (uint64_t)&entry;
+	entry.mqd_size = 0;
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(userq.list_in_out.num_entries, 1);
+	if (ip_type == AMD_IP_COMPUTE)
+		igt_assert_eq(entry.mqd_size, sizeof(struct drm_amdgpu_userq_mqd_compute_gfx11));
+	else if (ip_type == AMD_IP_GFX)
+		igt_assert_eq(entry.mqd_size, sizeof(struct drm_amdgpu_userq_mqd_gfx11));
+	else if (ip_type == AMD_IP_DMA)
+		igt_assert_eq(entry.mqd_size, sizeof(struct drm_amdgpu_userq_mqd_sdma_gfx11));
+
+	userq.list_in_out.op = AMDGPU_USERQ_OP_LIST;
+	userq.list_in_out.num_entries = 1;
+	userq.list_in_out.entries = (uint64_t)&entry;
+	/* mqd pointer is NULL, should EFAULT */
+	entry.mqd_data = 0;
+
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_USERQ, &userq);
+	igt_assert(ret != 0);
+	igt_assert(errno == EFAULT);
+
+	ip_block->funcs->userq_destroy(device, &ring_context, ip_block->type);
+}
+
+static void
+test_change_handle(amdgpu_device_handle device, int fd, const struct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(device, ip_type);
+	struct amdgpu_ring_context ring_context = {0};
+	int queue_id, new_queue_id, ret;
+
+	/* create a queue */
+	ip_block->funcs->userq_create(device, &ring_context, ip_block->type);
+
+	/* change its queue id */
+	queue_id = ring_context.queue_id;
+	new_queue_id = queue_id + 1;
+
+	ret = amd_userq_change(fd, queue_id, new_queue_id);
+	igt_assert_eq(ret, 0);
+
+	/* try to free with old queue id (should fail) */
+	ret = amd_userq_free(fd, queue_id);
+	igt_assert_neq(ret, 0);
+	igt_assert_eq(errno, ENOENT);
+
+	/* free with new queue id (should succeed) */
+	ret = amd_userq_free(fd, new_queue_id);
+	igt_assert_eq(ret, 0);
+}
+
+static void
+test_change_invalid_old(amdgpu_device_handle device, int fd, const struct amdgpu_gpu_info *gpu_info)
+{
+	int ret;
+
+	/* Attempt to change a queue that doesn't exist */
+	ret = amd_userq_change(fd, 0xDEAD, 0xBEEF);
+	igt_assert(ret != 0);
+	igt_assert(errno == EINVAL);
+}
+
+static void
+test_change_new_handle_occupied(amdgpu_device_handle device, int fd, const struct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(device, ip_type);
+	struct amdgpu_ring_context ring_context_1 = {0}, ring_context_2 = {0};
+	int queue_id_1, queue_id_2, ret;
+
+	ip_block->funcs->userq_create(device, &ring_context_1, ip_block->type);
+
+	queue_id_1 = ring_context_1.queue_id;
+
+	ip_block->funcs->userq_create(device, &ring_context_2, ip_block->type);
+
+	queue_id_2 = ring_context_2.queue_id;
+
+	/* Changing a queue to an id already in use gives EBUSY; both queues should be unaffected */
+	ret = amd_userq_change(fd, queue_id_1, queue_id_2);
+	igt_assert(ret != 0);
+	igt_assert(errno == EBUSY);
+
+	ret = amd_userq_free(fd, queue_id_1);
+	igt_assert_eq(ret, 0);
+
+	ret = amd_userq_free(fd, queue_id_2);
+	igt_assert_eq(ret, 0);
+}
+
+static void
+test_change_new_handle_zero(amdgpu_device_handle device, int fd, const struct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(device, ip_type);
+	struct amdgpu_ring_context ring_context = {0};
+	int queue_id, ret;
+
+	ip_block->funcs->userq_create(device, &ring_context, ip_block->type);
+
+	queue_id = ring_context.queue_id;
+
+	/* 0 is not a valid queue id */
+	ret = amd_userq_change(fd, queue_id, 0);
+	igt_assert(ret != 0);
+	igt_assert(errno == EINVAL);
+
+	ret = amd_userq_free(fd, queue_id);
+	igt_assert_eq(ret, 0);
+}
+
+static void
+test_change_new_handle_too_big(amdgpu_device_handle device, int fd, const struct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(device, ip_type);
+	struct amdgpu_ring_context ring_context = {0};
+	int queue_id, ret;
+
+	ip_block->funcs->userq_create(device, &ring_context, ip_block->type);
+
+	queue_id = ring_context.queue_id;
+
+	/* The maximum queue ID is 512 */
+	ret = amd_userq_change(fd, queue_id, 10000);
+	igt_assert(ret != 0);
+	igt_assert(errno == EINVAL);
+
+	ret = amd_userq_free(fd, queue_id);
+	igt_assert_eq(ret, 0);
+}
+
+static void test_change_not_reused(amdgpu_device_handle device, int fd, const struct amdgpu_gpu_info *gpu_info, int ip_type)
+{
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(device, ip_type);
+	struct amdgpu_ring_context ring_context_1 = {0}, ring_context_2 = {0}, ring_context_3 = {0}, ring_context_4 = {0};
+	int queue_id_1, queue_id_2, queue_id_3, queue_id_4, ret;
+
+	/* Make three queues */
+	ip_block->funcs->userq_create(device, &ring_context_1, ip_block->type);
+	queue_id_1 = ring_context_1.queue_id;
+
+	ip_block->funcs->userq_create(device, &ring_context_2, ip_block->type);
+	queue_id_2 = ring_context_2.queue_id;
+
+	ip_block->funcs->userq_create(device, &ring_context_3, ip_block->type);
+	queue_id_3 = ring_context_3.queue_id;
+
+	igt_assert(queue_id_1 < queue_id_2 && queue_id_2 < queue_id_3);
+
+	/* Free the middle one */
+	ret = amd_userq_free(fd, queue_id_2);
+	igt_assert_eq(ret, 0);
+
+	/* Change a queue id into the resulting hole */
+	ret = amd_userq_change(fd, queue_id_3, queue_id_2);
+	igt_assert_eq(ret, 0);
+
+	/* Allocate a new queue and ensure it gets its own id */
+	ip_block->funcs->userq_create(device, &ring_context_4, ip_block->type);
+	queue_id_4 = ring_context_4.queue_id;
+
+	igt_assert(queue_id_4 != queue_id_1 && queue_id_4 != queue_id_2);
+
+	ret = amd_userq_free(fd, queue_id_1);
+	igt_assert_eq(ret, 0);
+
+	ret = amd_userq_free(fd, queue_id_2);
+	igt_assert_eq(ret, 0);
+
+	ret = amd_userq_free(fd, queue_id_4);
+	igt_assert_eq(ret, 0);
+}
+
+struct change_id_thread_data {
+	int fd;
+	uint32_t ids[4];
+	bool running;
+	int ip_type;
+	int unexpected_errno;
+	amdgpu_device_handle device;
+	pthread_barrier_t barrier;
+};
+
+static void set_up_context(struct change_id_thread_data *data, amdgpu_device_handle device, int fd, int ip_type)
+{
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(device, ip_type);
+	struct amdgpu_ring_context *ring_context_1, *ring_context_2;
+
+	ring_context_1 = calloc(1, sizeof(*ring_context_1));
+	igt_assert(ring_context_1);
+
+	ip_block->funcs->userq_create(device, ring_context_1, ip_block->type);
+
+	data->ids[0] = ring_context_1->queue_id;
+
+	ring_context_2 = calloc(1, sizeof(*ring_context_2));
+	igt_assert(ring_context_2);
+
+	ip_block->funcs->userq_create(device, ring_context_2, ip_block->type);
+
+	data->ids[1] = ring_context_2->queue_id;
+
+	igt_assert(data->ids[0] != 0);
+	igt_assert(data->ids[1] != 0);
+
+	data->fd = fd;
+	data->ip_type = ip_type;
+	data->device = device;
+	data->ids[2] = max(data->ids[0], data->ids[1]) + 0x10;
+	data->ids[3] = max(data->ids[0], data->ids[1]) + 0x20;
+	data->unexpected_errno = 0;
+	__atomic_store_n(&data->running, true, __ATOMIC_RELEASE);
+
+	pthread_barrier_init(&data->barrier, NULL, 2);
+}
+
+static void *change_id_thread(void *arg)
+{
+	struct change_id_thread_data *data = arg;
+	uint32_t *h = data->ids;
+	int ret;
+
+	pthread_barrier_wait(&data->barrier);
+
+	while (__atomic_load_n(&data->running, __ATOMIC_ACQUIRE)) {
+		int from = h[rand() % 4];
+		int to = h[rand() % 4];
+
+		ret = amd_userq_change(data->fd, from, to);
+		/*
+		 * Expected errors:
+		 * - EINVAL: old id invalid
+		 * - EBUSY: target id occupied
+		 */
+		if (ret != 0 && errno != EINVAL && errno != EBUSY && from != to)
+			data->unexpected_errno = errno;
+
+		sched_yield();
+	}
+
+	return NULL;
+}
+
+static void *close_recreate_thread(void *arg)
+{
+	struct change_id_thread_data *data = arg;
+	const struct amdgpu_ip_block_version *ip_block = get_ip_block(data->device, data->ip_type);
+	struct amdgpu_ring_context ring_context;
+	uint32_t *h = data->ids;
+	int id, ret, i = 0;
+
+	pthread_barrier_wait(&data->barrier);
+
+	while (__atomic_load_n(&data->running, __ATOMIC_ACQUIRE)) {
+		/* Close a queue; keep trying until success */
+		while (true) {
+			ret = amd_userq_free(data->fd, h[i]);
+			if (ret == 0)
+				break;
+
+			i = (i + 1) % 4;
+
+			if (!__atomic_load_n(&data->running, __ATOMIC_ACQUIRE))
+				return NULL;
+		}
+
+		/* Create a queue */
+		memset(&ring_context, 0, sizeof(ring_context));
+
+		ip_block->funcs->userq_create(data->device, &ring_context, ip_block->type);
+
+		id = ring_context.queue_id;
+
+		/* If the opened id isn't one of the four ones being
+		 * shuffled, change it in. Keep trying until success.
+		 */
+		if (id != h[0] && id != h[1] && id != h[2] && id != h[3]) {
+			while (true) {
+				ret = amd_userq_change(data->fd, id, h[i]);
+				if (ret == 0)
+					break;
+
+				if (ret != 0 && errno != EINVAL && errno != EBUSY)
+					data->unexpected_errno = errno;
+
+				i = (i + 1) % 4;
+
+				if (!__atomic_load_n(&data->running, __ATOMIC_ACQUIRE))
+					return NULL;
+			}
+		}
+
+		sched_yield();
+	}
+
+	return NULL;
+}
+
+static void test_race_change_change(amdgpu_device_handle device, int fd, int ip_type)
+{
+	pthread_t thread_change_1, thread_change_2;
+	struct change_id_thread_data data = {0};
+	int num_ids, ret;
+
+	set_up_context(&data, device, fd, ip_type);
+
+	/* Start both threads simultaneously */
+	igt_assert_eq(pthread_create(&thread_change_1, NULL, change_id_thread, &data), 0);
+	igt_assert_eq(pthread_create(&thread_change_2, NULL, change_id_thread, &data), 0);
+
+	/* Let them race */
+	sleep(RACE_DURATION_SEC);
+
+	__atomic_store_n(&data.running, false, __ATOMIC_RELEASE);
+	pthread_join(thread_change_1, NULL);
+	pthread_join(thread_change_2, NULL);
+
+	pthread_barrier_destroy(&data.barrier);
+
+	igt_assert_eq(data.unexpected_errno, 0);
+
+	/* Exactly two queues should still exist */
+	num_ids = 0;
+	for (int i = 0; i < 4; i++) {
+		ret = amd_userq_free(fd, data.ids[i]);
+
+		if (ret == 0)
+			num_ids += 1;
+		else
+			igt_assert_eq(errno, ENOENT);
+	}
+	igt_assert_eq(num_ids, 2);
+}
+
+static void test_race_change_create_free(amdgpu_device_handle device, int fd, int ip_type)
+{
+	pthread_t thread_change, thread_close_create;
+	struct change_id_thread_data data = {0};
+	int num_ids, ret;
+
+	set_up_context(&data, device, fd, ip_type);
+
+	/* Start both threads simultaneously */
+	igt_assert_eq(pthread_create(&thread_change, NULL, change_id_thread, &data), 0);
+	igt_assert_eq(pthread_create(&thread_close_create, NULL, close_recreate_thread, &data), 0);
+
+	/* Let them race */
+	sleep(RACE_DURATION_SEC);
+
+	__atomic_store_n(&data.running, false, __ATOMIC_RELEASE);
+	pthread_join(thread_change, NULL);
+	pthread_join(thread_close_create, NULL);
+
+	pthread_barrier_destroy(&data.barrier);
+
+	igt_assert_eq(data.unexpected_errno, 0);
+
+	/* Depending on where the close - open thread was when it exited, one or two queues may exist */
+	num_ids = 0;
+	for (int i = 0; i < 4; i++) {
+		ret = amd_userq_free(fd, data.ids[i]);
+
+		if (ret == 0)
+			num_ids += 1;
+		else
+			igt_assert_eq(errno, ENOENT);
+	}
+	igt_assert(num_ids >= 1 && num_ids <= 2);
+}
+
+int igt_main()
+{
+	int ip_types[] = {AMD_IP_GFX, AMD_IP_DMA, AMD_IP_COMPUTE};
+	const char *ip_names[] = {"gfx", "dma", "compute"};
+	struct amdgpu_gpu_info gpu_info = {0};
+	bool userq_arr_cap[AMD_IP_MAX] = {0};
+	amdgpu_device_handle device;
+	int fd, r, i;
+
+	igt_fixture() {
+		uint32_t major, minor;
+		int err;
+
+		fd = drm_open_driver(DRIVER_AMDGPU);
+		err = amdgpu_device_initialize(fd, &major, &minor, &device);
+		igt_require(err == 0);
+
+		r = amdgpu_query_gpu_info(device, &gpu_info);
+		igt_assert_eq(r, 0);
+
+		r = setup_amdgpu_ip_blocks(major, minor, &gpu_info, device);
+		igt_assert_eq(r, 0);
+
+		asic_userq_readiness(device, userq_arr_cap);
+	}
+
+	for(i = 0; i < 3; i++) {
+		int ip_type = ip_types[i];
+		const char *ip_name = ip_names[i];
+
+		igt_subtest_group() {
+			igt_fixture() {
+				igt_require(userq_arr_cap[ip_type]);
+
+				igt_require(kernel_has_list_and_change(device, fd, ip_type));
+			}
+
+			igt_describe_f("Test AMDGPU_USERQ_LIST success case for a single %s queue", ip_name);
+			igt_subtest_f("userq-list-%s", ip_name) {
+				int ip_list[] = {ip_type};
+				test_list_handles(device, fd, &gpu_info, ip_list, 1);
+			}
+
+			igt_describe_f("Test AMDGPU_USERQ_LIST success case for four %s queues", ip_name);
+			igt_subtest_f("userq-list-%s-multiple", ip_name) {
+				int ip_list[] = {ip_type, ip_type, ip_type, ip_type};
+				test_list_handles(device, fd, &gpu_info, ip_list, 4);
+			}
+
+			igt_describe_f("Test AMDGPU_USERQ_LIST fail case where user entries allocation of %s queue is invalid", ip_name);
+			igt_subtest_f("userq-list-%s-bad-entries", ip_name)
+				test_list_bad_entries(device, fd, &gpu_info, ip_type);
+
+			igt_describe_f("Test AMDGPU_USERQ_LIST fail case where user mqd allocation of %s queue is invalid", ip_name);
+			igt_subtest_f("userq-list-%s-bad-mqd", ip_name)
+				test_list_bad_mqd(device, fd, &gpu_info, ip_type);
+
+			igt_describe_f("Test AMDGPU_USERQ_CHANGE_ID for a single %s queue", ip_name);
+			igt_subtest_f("userq-change-%s", ip_name)
+				test_change_handle(device, fd, &gpu_info, ip_type);
+
+			igt_describe_f("Test AMDGPU_USERQ_CHANGE_ID failure changing of %s queue to a new handle in use", ip_name);
+			igt_subtest_f("userq-change-%s-new-handle-occupied", ip_name)
+				test_change_new_handle_occupied(device, fd, &gpu_info, ip_type);
+
+			igt_describe_f("Test AMDGPU_USERQ_CHANGE_ID changing a handle of %s queue to zero", ip_name);
+			igt_subtest_f("userq-change-%s-new-handle-zero", ip_name)
+				test_change_new_handle_zero(device, fd, &gpu_info, ip_type);
+
+			igt_describe_f("Test AMDGPU_USERQ_CHANGE_ID changing a handle of %s queue to a value greater than the maximum queue id", ip_name);
+			igt_subtest_f("userq-change-%s-new-handle-too-big", ip_name)
+				test_change_new_handle_too_big(device, fd, &gpu_info, ip_type);
+
+			igt_describe_f("Test AMDGPU_USERQ_CHANGE_ID correctly makes the handle of %s queue it changes to unavailable", ip_name);
+			igt_subtest_f("userq-change-%s-not-reused", ip_name)
+				test_change_not_reused(device, fd, &gpu_info, ip_type);
+
+			igt_describe_f("Race condition test: AMDGPU_USERQ_CHANGE_ID vs itself (%s queue)", ip_name);
+			igt_subtest_f("userq-race-change-change-%s", ip_name)
+				test_race_change_change(device, fd, ip_type);
+
+			igt_describe_f("Race condition test: AMDGPU_USERQ_CHANGE_ID vs create / free queues (%s queue)", ip_name);
+			igt_subtest_f("userq-race-change-create-free-%s", ip_name)
+				test_race_change_create_free(device, fd, ip_type);
+		}
+	}
+
+
+
+	igt_describe("Test AMDGPU_USERQ_LIST success case for three queues of different types");
+	igt_subtest("userq-list-mixed-multiple") {
+		int ip_list[] = {AMD_IP_GFX, AMD_IP_DMA, AMD_IP_COMPUTE};
+		igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+		igt_require(userq_arr_cap[AMD_IP_DMA]);
+		igt_require(userq_arr_cap[AMD_IP_GFX]);
+		igt_require(kernel_has_list_and_change(device, fd, AMD_IP_COMPUTE));
+		test_list_handles(device, fd, &gpu_info, ip_list, 3);
+	}
+
+	igt_describe("Test AMDGPU_USERQ_CHANGE_ID fail case for changing a nonexistent queue");
+	igt_subtest("userq-change-invalid-old") {
+		igt_require(userq_arr_cap[AMD_IP_COMPUTE]);
+		igt_require(kernel_has_list_and_change(device, fd, AMD_IP_COMPUTE));
+		test_change_invalid_old(device, fd, &gpu_info);
+	}
+
+	igt_fixture() {
+		amdgpu_device_deinitialize(device);
+		drm_close_driver(fd);
+	}
+}
\ No newline at end of file
diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
index 08206f8c8..24f7a3ba0 100644
--- a/tests/amdgpu/meson.build
+++ b/tests/amdgpu/meson.build
@@ -41,6 +41,7 @@ if libdrm_amdgpu.found()
 			  'amd_ras',
 			  'amd_replay',
 			  'amd_security',
+			  'amd_userq',
 			  'amd_uvd_dec',
 			  'amd_uvd_enc',
 			  'amd_vce_enc',
-- 
2.34.1

