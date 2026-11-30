Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED2C606A69F
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 19:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GrymLktd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E2B0610F417;
	Mon, 30 Nov 2026 19:58:20 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011008.outbound.protection.outlook.com [52.101.62.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9028C10F417
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 19:57:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CH4BqNSqoxXrksbDanVqHXiZQlhElmkm46uywEpUfFyvwiuj1dogHzRddvtqqsWvbNsBD02+03S6IMvjnvANs3Q7r3ygTbYjtrZ0F3isONB5Ecz4kh0FvYaQLzRWE6NmQDcubIRr0vmYBbluiYP1y/K3KidY+CWYzBqbGtWSQy6ClpTiubmwvpQrCQqHqxyX2eE58O3XsP4U/pD2ggoJTowuhJvmOL38eVA8lZtqwuk2F1XCAXOpNAMk8ANGmy+0YgbXkivmriIB33dfpnyrBC2eKIwMHjLQZQM8t56zGclQeYV8tNPyJ2wfOTP8dZ7b16bYpuk33BBifHJEDekCzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8uS0LCYWYPsciIpiYqfWI/Kg2j42KSkVUL6lUvQPt1E=;
 b=EgObEMF80QiU0J8a3UlITmDSHwiYbpkoJ2cq+CvVA1BjcEPEkdmgRqBJGKzBabtMY8aronAKZQwsIHMqEOAnLyo/WPc5i8pgYVgd+ucBJ3XCZxdju3H9hQuDurVBXC1413VLgWX3sfpAJQDPcJ1IPPz052tB5EgKDBEE6eQE26rZk2I3Xvnsf1UHfQ6kxv89+lSHnu1tEWDVc+vUg4c86kJuVVmrZG/EEyrTeBiLw8SHZT5YyxscLTckOOA6x391+XKUUhC6mYyjTQTvSt+t1/NPvTjX3VTf/cynnJkxECaZjK9sqKGocNTGoeGF7pxQ6YfpZy+8g9x/U4EQwLHVPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8uS0LCYWYPsciIpiYqfWI/Kg2j42KSkVUL6lUvQPt1E=;
 b=GrymLktd2rtENOeC0TJoISbDFqEObNO4dxKiBsrL6OAj/LWPwVv4YNS2pO8VKJf37cbKMEKOI99UkQw5b6846ZO/89LkIqrBiQ/wm3BAkSsqEjScE73wy0rFBcL1YgvZaNfcljybJyPsjIQjmoSrV3FSeVzOuTPp3rCJ3JUJF8Q=
Received: from CH0PR03CA0404.namprd03.prod.outlook.com (2603:10b6:610:11b::33)
 by PH7PR12MB7427.namprd12.prod.outlook.com (2603:10b6:510:202::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 19:56:51 +0000
Received: from CH1PEPF0005BD5C.namprd02.prod.outlook.com
 (2603:10b6:610:11b:cafe::9c) by CH0PR03CA0404.outlook.office365.com
 (2603:10b6:610:11b::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 19:56:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH1PEPF0005BD5C.mail.protection.outlook.com (10.167.244.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 19:56:49 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 13:56:49 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 13:56:49 -0600
Received: from hwentlanryzen (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 13:56:49 -0600
From: Harry Wentland <harry.wentland@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Harry Wentland <harry.wentland@amd.com>
Subject: [PATCH v1] tests/kms_colorop: use nearest neighbor scaling for all
 planes
Date: Mon, 30 Nov 2026 14:56:42 -0500
Message-ID: <20261130195642.140489-1-harry.wentland@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5C:EE_|PH7PR12MB7427:EE_
X-MS-Office365-Filtering-Correlation-Id: 6a789cc7-e2c4-4a3b-314e-08df4f1c12a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|376014|1800799024|82310400026|10067099003|56012099006|11063799006|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: 5aHGRCVokDtgnPh3jwriDtTdKZEzai6FlIE8nFjQSEXChPOJ+GM7r71L0I+HYTmtA7pzVPEVR05smmouthJLgpOwyMxkP+1b9ddSOl1To+H40A001S2M4CJ2QHBmEgkk8LvdW+r4e7od5Lxv72k/XickWghS16bbVVWyBV4iuSxDHRI1XgvEfjJF38LEsm4L90wJc0gNno5gLbn8tM/4s+4DGIIClWNREoKrr/xivQ/9FHoy/XzIyAbKU/e9B98zqQsSjLIacyK6zbCaAZeRtSwIWrGCDHJRkeQTWTAgL8zrbZcdis/8Wkg32eoGntmVdS1oP1bowe2qk6jBgPx4RujIEhuLiqzqZeN1AOxyxVPUrTyqbCzBHAMZj9IGD9fY9p4Wnw9YoGILRBdP+/UzXbA6yvYpYmSwL4Esr8W4LiJPfrv2uCUr5Ngu0DjhX2RH39MN81DcGejlrKLn5zZbe2MxkAjvU/IiNi5XCPe80zZMz3Yf6W2Ug0l8a2jeXen1Z80SDRipMvcH5ysYn54dyj2UssXeVvBUJH3ZdaaFfO1JpUG3hcbZl8y/zZG6SHwlNXe2jB2/IAPQeBL6+TpsGfnd/GZwjhXcqzM4MjBwSWMxzXkfPvehz75vNTnAx6uRv5nbfxKcKTCsrBY5wy6AnVXopkAVcFy6XZRnX/bPtJltE4O70lxc6KcHgXXkChIdRxzX2KcwneGX8uboQaSZkg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(376014)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(18002099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fq0EPKx1b8QB9rdclNP+2f5PhU/jNNoFIw93tWCUHLdD+Cz+KxgkW9d3QavMa1odTD7o5FznkkRRq+IYcI1uSsNTX2T7Qhl4Iaf6+BLgLsl4O39lX8FmNLgSKT1k6SMzpb9gKExTxxQpL3UfMKapKcHOuOfwADV/nlPq2L+lHW1X/VG8gW5Yb0GvUG7YBmwcNPX8/1VEGWW9s+x+8ZEGrwPycdtf/rwxfFHZUMWzL1mBcQPDjZVrsDtY4IhKBbmwhqNy1qGWQNufWSuq9XFD8UIYnRRGQB+WSVcfSdCBVZzekBENKmwUozBEOuELdx7RqsgjD2UdBhLfXtz8FE/w/xMg3zBYhfkRB9992ZVpTK9M+AtKfqPpWFspA995PrpO8A82g+rwgkmXUxPVQUt3sIbDt+XlIlVuV+tJo7armSAGad8YlaxwBfZ0QW09AvxK
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:56:49.9703 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a789cc7-e2c4-4a3b-314e-08df4f1c12a3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD5C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7427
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

The subtests compare the driver output pixel by pixel against a software
reference that does no filtering. A driver that applies a multi-tap
scaling filter, even to unscaled content, fails that comparison. amdgpu
does just that on the chroma plane of (unscaled) luma content.

In order to avoid filtering artifacts set the plane SCALING_FILTER
property to Nearest Neighbor for every subtest when the driver exposes
it, and put it back to Default afterwards.

Signed-off-by: Harry Wentland <harry.wentland@amd.com>
---
 tests/kms_colorop.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tests/kms_colorop.c b/tests/kms_colorop.c
index c503500309b4..895179acb95b 100644
--- a/tests/kms_colorop.c
+++ b/tests/kms_colorop.c
@@ -305,6 +305,7 @@ static void colorop_plane_test(igt_display_t *display,
 {
 	igt_colorop_t *color_pipeline = NULL;
 	igt_fb_t sw_transform_fb;
+	bool has_filter;
 	int res;
 
 	/* Skip before the costly fb creation and sw transform if no pipeline matches */
@@ -317,6 +318,16 @@ static void colorop_plane_test(igt_display_t *display,
 
 	igt_plane_set_color_pipeline(plane, NULL);
 
+	/*
+	 * The test compares pixel by pixel against a software reference that
+	 * does no filtering. Ask for nearest neighbor so a driver that filters
+	 * (even for unscaled content) is not compared against that reference.
+	 */
+	has_filter = igt_plane_has_prop(plane, IGT_PLANE_SCALING_FILTER);
+	if (has_filter)
+		igt_plane_set_prop_enum(plane, IGT_PLANE_SCALING_FILTER,
+					"Nearest Neighbor");
+
 	/* Commit */
 	igt_plane_set_fb(plane, input_fb);
 	igt_output_set_writeback_fb(output, output_fb);
@@ -380,6 +391,9 @@ static void colorop_plane_test(igt_display_t *display,
 		/* For RGB bypass, output should match input */
 		igt_assert(compare_with_bracket(input_fb, output_fb));
 	}
+
+	if (has_filter)
+		igt_plane_set_prop_enum(plane, IGT_PLANE_SCALING_FILTER, "Default");
 }
 
 /*
-- 
2.56.1

