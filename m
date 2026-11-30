Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D38F606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ltgq3S8C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F2C710ED08;
	Mon, 30 Nov 2026 01:31:46 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010069.outbound.protection.outlook.com [52.101.56.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8C3E10E8CC
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xBOt+cT+T6XDbg/Qs1Gtk30DVABuMSDajmdYUHguI3Fkm91oOs+mLEJ2heL1jAurXW/bym773HVP69NyhitgXbrl5ifuJes61gjc/313yPTYXdbSxg7LzuBvMrBe/hJf1Vw6nQmdNGDnj1lSHaDZg3w3B7zDuVYs2wmYmCA+QQtPmbVM/o6x4ENPWHPhYCG1N/KrvDqhM/KKodfJAabYshSaWpK1ECesheIyckcvsNPOCde+mY/PkO6ekfmy1bchO4434SO4AG5MaBp0NwbuPxM14JtobvTbCDuzBrlPqlcq4r2WFJPMyT28Azb4+Q62NLt3Z8CzKTv8KL25/JcNCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VNMvhF3fqbedPgda65WJRGZVoiXF0TXWv+EdDiWW73c=;
 b=EOlO9iDPiTAxzP3gUoXxA0CsWnMbTFdn98Lnq7INIFpeHKl6aDgz7SNeIdsvKzeKPQRj88Fj8iERx8oFsx42J5MC6jGaI//pGr1ErGtx+X0mi6xkONYT+Nej9QAtj/dA4jMnNFCjuwgqpCu1te+yvdCbxmKPpMvrMUdfLERttbOk5xfgH7iO5eclKUViCUlmEHXTZFUS8cYVMAoxIQ0AIjZ5j33/pLiOI0RNnB3t5hnh5Jc0/Yg5+pB1v4tyICHjUqqYLqXKuxEXNCitCBAo2HRV6r9c1Yz95LkDAgP5lYPyUQ/TuDwx9/60yEuYVx9/gEsxMTFxFCtomygTYgKB2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VNMvhF3fqbedPgda65WJRGZVoiXF0TXWv+EdDiWW73c=;
 b=ltgq3S8C2UX6UvZZoUaatksoxZp6b4lI95iASJxWW2r2zZDgZADDD5YCFTr0k8mM3Cuc1ya2hSB1mDjXrpILu0kd9Cnys1CbuA5fBqQvIt4XtIIFgC/4UKlKvJ989boaAIMlyRMid3nFdHXiJ7uQm4QrlEtC2+7TKoSoTAs6zwE=
Received: from DS1P220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:455::11) by
 IA1PR12MB7734.namprd12.prod.outlook.com (2603:10b6:208:422::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:23:11 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:8:455:cafe::9b) by DS1P220CA0002.outlook.office365.com
 (2603:10b6:8:455::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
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
 2026 19:23:09 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:09 -0600
Received: from AB350-desktop.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 19:23:08 -0600
From: <vitaly.prosyak@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>, "Claude
 Sonnet 5" <noreply@anthropic.com>
Subject: [PATCH 7/9] lib/amdgpu: document known user_queue_create() GFX
 failure on unified interface
Date: Sun, 29 Nov 2026 20:17:41 -0500
Message-ID: <20261130012256.65432-7-vitaly.prosyak@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130012256.65432-1-vitaly.prosyak@amd.com>
References: <20261130012256.65432-1-vitaly.prosyak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|IA1PR12MB7734:EE_
X-MS-Office365-Filtering-Correlation-Id: b24b085c-2878-466a-53c9-08df4e807fb3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6123799006;
X-Microsoft-Antispam-Message-Info: 1SwsuM/TfFR0A/uSKivc20XinNXb+DK4HPQFYSmVqQ+9OCbboGE/tu6EvxKwE9mXvqDcB7ZqTqD01rrUECDZzDli753a/Itj3limJPj7QecceJ69dN2Y+gW0pCId6UtrGQJ1DUWezYbjcrA/VEkvAKOT/oDxDLnRCmeVVBqomaw18XcULdI2CDhCDD/rzMngT2b1dDCID1hqJBkmcrBifshGmgGN8mjd21uh95tQl5MRsbQP6jFGVkhu0LqDCxScnZrSJpU5oYXtlFKEyNbrBixIkCzbrwemFLiKjFOZUqzw6gDmwxH0NDjjtG4togNCHK4N96jipZjKhwZc+zxNTD6kVXmZprCfC6+enkmOfDBfAswFRFOC3NgVxaZeqLLmxtQx6zZBtx07WZmq5uCHmsm47aDEq58HVyO0tXZXh9Qdvw0z5seMUDeKqbxpHR6nuLG0uIbR5QxubLjUsTUVKT+Gpcst2gjD//+iKfSCHB6InTuD7dQUsgbyDEqnrAjJ6z/kSklkqqlrdw7s8kSIsf6AHpcPAeJR7ddzbkIpjxCBixfO9XMN4xaQ/1Jo1ECcbLgNasv49wKH5wLzIkBIUrbMN6lVpKohSwFdSb4U7DiU1MZVcrbNY+TeAMN9wPE6WwB7fh2/gF+PFxHVlwZPcew7pMzOG7THzTqfo4+RfYPmI4HcBVmr0hQYNbRLdF5b80PblW1P3BO1FR5JanaNIw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6123799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 23j5juoA9RKe/LQTkFWGw9RUDKCscuOhC0GZjH22JXAZGc8DZ+6xNOrM+Ju5l5feExRg3xCt53Y2K6NGY97grtjsnvs9SlSVHqIUXri2cOk75YzEM9Qk6fG4Yu7P6BerIDHpe4tdCIyXgRAUk6tDi6mMXTK0nwLHY6R5Hm5DwtIOuzFjLitjlgMzdnES4Aa7GzMxredO0aeEbkm8L5SigB92+tzlcEL69Qp9KP5OpmO9MDa1BLbPABlBDnRI2h0Xa0prFJEQwfBCN6A/L5drveWcRzI3Y/O2qVe8zmddYPYEVG9E5mrW41N3oLAz8J78kUHmsuAt+r1Pg9zt6jMZSY3sRkLX+/ECbPemiFafHkBulnmgqTGZuI5Olz1nNy/86BeS3k9Fl3qjVEgjTPXigoOS+VmDv5AJ4sqvrzg6eozJxGyrfUACbGujw9GLr9Gi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:23:11.4389 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b24b085c-2878-466a-53c9-08df4e807fb3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7734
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

Creating a real GFX user queue through this function hits one of its
igt_assert_eq(r, 0) checks with an actual -EINVAL on a unified-interface
kernel/GFX1200 ASIC, surfaced via tests/amdgpu/amd_fuzzing.c's
concurrent-userq-fuzzing subtest. This is real user-queue hardware
setup and needs its own dedicated investigation; documenting it here
so the failure isn't mistaken for a fuzzing-test bug the next time it's
hit.

Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Jesse Zhang <jesse.zhang@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 lib/amdgpu/amd_ip_blocks.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/amdgpu/amd_ip_blocks.c b/lib/amdgpu/amd_ip_blocks.c
index f8a3643fa..ab8d2579d 100644
--- a/lib/amdgpu/amd_ip_blocks.c
+++ b/lib/amdgpu/amd_ip_blocks.c
@@ -986,6 +986,13 @@ user_queue_destroy(amdgpu_device_handle device_handle, struct amdgpu_ring_contex
 				 ctxt->queue.mc_addr, USERMODE_QUEUE_SIZE);
 }
 
+/*
+ * Known, unfixed issue: on a unified-interface kernel/GFX1200 ASIC, creating
+ * a real GFX user queue through this function hits one of the igt_assert_eq
+ * (r, 0) checks below with an actual -EINVAL, surfaced via
+ * tests/amdgpu/amd_fuzzing.c's concurrent-userq-fuzzing subtest. Needs its
+ * own dedicated investigation.
+ */
 static void
 user_queue_create(amdgpu_device_handle device_handle, struct amdgpu_ring_context *ctxt,
 			      unsigned int type)
-- 
2.56.1

