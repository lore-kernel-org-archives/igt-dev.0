Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6056C606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 00:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yHchIdE+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0928210E0B9;
	Wed, 30 Dec 2026 00:59:51 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012065.outbound.protection.outlook.com [52.101.48.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9632E10E0B9
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 00:58:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RlTfffGW64YFnpr7FW1nK0h616AC0zh4O9soIme2GAz0cTnC35UToLMZNNE1/B510Bvn2N+DPbf2M5YH0pkxg/SA4kWWHcID/g3xuKQj7Dfv9xBamoy4NyfPId+q5ZfkBWFryt7Ie23bNZUfPPJZKGjBLR3W6Gt+/oXCA0CcMetAaykVtrzsTIAbEh+wLxetT0alPyCu/aja4w7AlXnlPMPcXebpp5l1D9ZWlAtUmjg2cDBgCFSvDNOKHUKII/F1lojUibLuVjKtCpB7g4EQ+4EGvZgB6ovr+Aq7JW1KNaUyGnjo4/9INtiTWPAmO02kua+znLzAmNcFTqlYRcWuMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k/wpr1DSd3cLXPLmH20vJ6D1xZVDbj320XMgNPnuMYc=;
 b=M318guFGRGshDeKOLL17Q8dnJoHNV6tgRXrlrhLV84MfrH3INldWnw3JHzRk+6DGroluSuI1qva/mdGrw5c/S13FHrKSzn4XQNVO9k7lSzFVtFVZMg7p2m/KZByZMkjoQT7F7Uk1SSoh3quFmLUaIfYBJPEQRVVDQsSlLB+KOC2Z5Uy0rHao5cR0tR9xj6LhrIwEYaXpjRmk5mWtzlHTLKIC34NnZ/NYBtSSpib7sgGJd+ajyYy+TIXtqVnr4eEDKxFOUEL2GTkNJtRZMdH6bY4Zn8fy7pdXzC5yiZvEKzkhaqdujePxmjCb6kjA4OVMF4wmK9MufvcwZwImQOPUBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k/wpr1DSd3cLXPLmH20vJ6D1xZVDbj320XMgNPnuMYc=;
 b=yHchIdE+z50vYN8Z4r7N0CopUJQORwZburY4M3BOoLUwPapGZqh3qNeO8IROwpl5+L3FHxjPVAlf7yaHzBLicLmUBBT79t9bExGE7sznV/xsIIVb6reCRcM4fRBRAbmd2EWYOfncE65UjKCou3i6ZW2xDmTY3rCQeIRaOApSrfk=
Received: from BL6PEPF0006F22F.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc02::715) by DS7PR12MB6021.namprd12.prod.outlook.com
 (2603:10b6:8:87::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 00:58:31 +0000
Received: from BL4PEPF000003EE.namprd04.prod.outlook.com
 (2603:10b6:20f:fc04::114) by BL6PEPF0006F22F.outlook.office365.com
 (2603:10b6:20f:fc02::715) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend Transport; Wed, 30
 Dec 2026 00:58:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL4PEPF000003EE.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.7 via Frontend Transport; Wed, 30 Dec 2026 00:58:30 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 18:58:30 -0600
Received: from romli-box.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 18:58:30 -0600
From: <Roman.Li@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Roman Li <Roman.Li@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: [PATCH i-g-t] tests/amdgpu/amd_odm: Skip when ODM combine segments
 are not readable
Date: Tue, 29 Dec 2026 19:58:22 -0500
Message-ID: <20261230005822.12507-1-Roman.Li@amd.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EE:EE_|DS7PR12MB6021:EE_
X-MS-Office365-Filtering-Correlation-Id: ca4e7cf1-af00-41ca-27cf-08df66100577
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|36860700016|23010399003|1800799024|82310400026|376014|18002099003|261022105027099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: PYnH+KB9LBKUJf3GyUULKiA0oBOr0G34Im3d29160E+zNz30bIgOmcGw5S6sdpTNFV/bSEBEDsoSFSCYbLRSK8aJySQyYMuX1izou7dU3cjlfD0o3LCWyprvkA1pYmNJ/T/4wZ0jKc5aLpcrVxKp2eadTwGbGN42H9k5ceQY3o26gMA+TtbCD354AYe/vI/7ukR2ry8caST0XwTyPTLlkRmBdiausJp4pvBLB0qg4ky+T7i0bBdcgGqPb7N3VQsX3d75RsYsvwXuFyIy9BvZg7tMPRtVLxm3lZQMXFxO0wOTcQIvTke6L0tJn2S2xtxPwPon9fqjtL8srnhxZ0aDmxdtT8BldN7Wg6j3UeruN7nGRCZkl1fwUwj2czrzG6BtcjZjJcfQQutgUlRrVARnmTCxSMWZ3GbVl+NAtjTkCvjAXLW+l+IxFg25O9XeLKBExHXcQMP6zZA5b/aIVZi/AuCn/OTo1qOQlP+EehEFzOOHjXi5acRRyDkYG19v39uspZdT7BW/fUi9BjBSmurfPUobvtBTjyLTTBTWzuazwLhsMSqwicNoBdWeDrfbc7ZaGr7d3oXAvbQFi2OvjPydJ6wv3PLuXnrB7K7T8cVT/CUb5JkDaGOVQjZFlmboVy6NE6Q/QB05D6ooBiuyUWNOTI6RuxZTVGqKWb7ubxSTi4nxWZ0rZeHhgBqRmLWVgb1GwgnWaFH0bYYWva/qu3PakQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(261223233116899003)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(261022105027099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oAC7Tv9crtKGR2GhyVGRTcrb+HYLmJ7TA+cV5Y/yJA08ZULGzkmxHwtSJI7IjGPgIBaxPgh6+w14R8/1uiIy3LBSSXyXHddJ5ccklpL0V6IR13Nlnlo2QWcmQutrWQsaMOpoZfcAIzJOBfb+FO6zYc5PMKliEiiNZ2lBh2NfiZ9D/F1QaBi5Yi7hW19tFLmcwW4PkbmIvTXeZ1hIlY1KTUt9IWAKfZOtRBXwfRUupLr4T2OUXj5C4+cw3QgYpEaV0p9EvwNltyJ4Cuks8Q4Jnl4xGPk27EEreqc6HZVlVuWlSTYnvcTsrYBGVqmidpV94ufhRowWZvqmag7LKMNpOURxpJVJkHmYtOF0wDTL7Y4YV7+xpWGVZ0NbARzoQmdcQZWofEzkovjHv+Z1JUNX8L8KgG/Qga9eYj14bWZko9488AdC5xzFtJ71uKI6Otyc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 00:58:30.6668 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ca4e7cf1-af00-41ca-27cf-08df66100577
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL4PEPF000003EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6021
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Li <Roman.Li@amd.com>

The odm_combine_segments debugfs file exists on all DCN, but ASICs
without a get_odm_combine_segments hook report -EOPNOTSUPP (-95).
The existence check passes, and the test then fails with:

  ODM Combine uses -95 segments for connector DP-2, expected 2

Skip the subtest when the readback is negative, since the segment
count cannot be verified.

Cc: Alex Hung <alex.hung@amd.com>
Signed-off-by: Roman Li <Roman.Li@amd.com>
---
 tests/amdgpu/amd_odm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tests/amdgpu/amd_odm.c b/tests/amdgpu/amd_odm.c
index 1feee8d9b..2864bb9e5 100644
--- a/tests/amdgpu/amd_odm.c
+++ b/tests/amdgpu/amd_odm.c
@@ -140,6 +140,9 @@ static void run_test_odmc(struct data *data, enum odmc_mode m, const drmModeMode
 	igt_require(ret > 0);
 
 	seg = strtol(buf, NULL, 0);
+	igt_skip_on_f(seg < 0,
+		      "ODM combine segments not readable for connector %s (%d)\n",
+		      data->output->name, seg);
 
 	switch (m) {
 	case ODMC_2_TO_1:
-- 
2.53.0

