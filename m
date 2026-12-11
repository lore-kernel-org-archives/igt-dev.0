Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800A9606A32C
	for <igt-dev@archiver.kernel.org>; Sun, 13 Dec 2026 13:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DEb5aP0Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 322C010F19D;
	Sun, 13 Dec 2026 13:11:16 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011070.outbound.protection.outlook.com [52.101.52.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 982FF10E600
 for <igt-dev@lists.freedesktop.org>; Sun, 13 Dec 2026 13:10:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s80wd1T26sSlxx/W6Uq3CNT75e45OG0KFr7cMdgri+PibQFFoxnCxE3RfmDyMugaGNojz5VnLpKwOpIWyd4/jlh5t8qgXbQC0LBscPSHo+uQ0CijzZZde0ac6P95MTsis9j+TC4jmyb18qsfRSsGmua7U8o86AL5aw6zYxuSglNX3lvLESto2x/mPH9PDLKvQg0vdO5/C97FnxTneXyJrnckN49WYSqwY37mtGctYEFXtujUhJ/7OYo3gjKsT8IyNp5LZO8NQLrLDjeIi1MNx7ZDDvWSA+jkC0rXsAwFsHIfy9pPziRULC7cYcehYhBcVNrpgRSzMJHta+ii+pU8jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tm9nJd+DExxLv0qMc4Ol/Re8+71vaPaDRtCwIs/PgII=;
 b=A3kbQm7NvmKaz4m4seDU2VU900NS24VLQdT9qj+6Uo3pVD8yT9JSHS2pjDFRI7odk0V5wLbArqPAbMrC5QWKA8O97s0CmNOb+x4nQpn04XRniEV4TCn+X3Pue65jkKMcSKPtME61d28soUc2MEVpWX1xyu3Y5itsEh/sKJC7CG3UT+qXUNlRSE+d3nHBRP8MTCpkW2AWqNg5ty1lk8sEYYA5HFgiJYfEMByCGDZt7V/XTChVLFkpyV2/lapfBwnSyz5A7IBDEG/pCDb5OFJYuMGFme5mRTS0oWmtOCMtbZzrCBGLD4UeDAgnNdxeyGcOogrMpu7RPaaHwrHUym/jgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tm9nJd+DExxLv0qMc4Ol/Re8+71vaPaDRtCwIs/PgII=;
 b=DEb5aP0ZqEFg+sRnNw7G5zgjEFcoV4rfj+cL82VWru2YKeL3JpqIoCnkmAFbeXT0sjNU5dgFZ9e9wBTw6VxF7KUElfSW3LGEw3at1QPL5hZzgv8CZ1ti/Sh+L6Ter8Yv4lFw7nOr2Fzkw3hjbyrOi/4XS7PY5hqyzAVc53FNzNU=
Received: from CH5PR02CA0020.namprd02.prod.outlook.com (2603:10b6:610:1ed::25)
 by MW4PR12MB5642.namprd12.prod.outlook.com (2603:10b6:303:187::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 13:10:02 +0000
Received: from CH2PEPF00016D4A.namprd02.prod.outlook.com
 (2603:10b6:610:1ed:cafe::26) by CH5PR02CA0020.outlook.office365.com
 (2603:10b6:610:1ed::25) with Microsoft SMTP Server (version=TLS1_3,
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
 CH2PEPF00016D4A.mail.protection.outlook.com (10.167.244.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:01 +0000
Received: from fdavid-dev.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 14:34:28 -0600
From: David Francis <David.Francis@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: David Francis <David.Francis@amd.com>
Subject: [PATCH v4 1/2] tests/amdgpu: Add CHANGE and LIST userq headers
Date: Fri, 11 Dec 2026 15:34:10 -0500
Message-ID: <20261211203411.926723-1-David.Francis@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4A:EE_|MW4PR12MB5642:EE_
X-MS-Office365-Filtering-Correlation-Id: 31aba132-3e73-4711-3293-08df591a65a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|18002099003|10067099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: HUgfDj1PviHFoLdraIVxo6QTCgRCkBGN4/rAO4fMaDSjcoyu6tHRVj0DBJVcZ17BpQHTsgPBbJHljT6DV6IWVwxHXT5nzgoIdMfLNTokVo+7H5na1Oemo7jifEFeWfqBJICGn+MAkYK6goIHIoVLVjsbwLGOC/WH0X6usewYmMCPTYJJDYaUdRsTjialvd170Qh0prj6TOx02mcvECXaN0m590HWptg7t5EmicKVKROZrQ9049ouzImLBCXSd8KMrdZdGhRyuRzcNWpb5A+2CDG0JQaAhg10HptiBXdZ0IO7EsTKZ767UJf/bXKuerLJC6aBodktpuCx9L6F7UMTzGke/W5xYyb7+f/OknQxJpmsUNyzvXq2/H6d8xdqzIR+tOz964UJRoU8+LlW1FVIYaeKjV45IzeHNiAH0WY+R1PDngmjBiumG2XJG/asV2SHKyYvp8YqKkLSLMrt+vRw8pFS/LhIMS7rNW3+nHesKZRGB0AuDKSHiU5r1jH8z+YXBnwE+wMC4jlM5pRdKk6C/hRXG45X2U0v1zwmn8vVjXpbt5ee1nf9ARR7hToQKdvydCTMTeP7OHfGGfDgbpftEl/VBvUeqf282VQ9v7Dd7ze+W9a+zibocQ4XyRkTNnmaTq5wQu3iam1xQXTBNSyFXEOh54sNXse/V4gU8NktIOSRFIEpXSFUV0xd1fZvCuPA2CXVSqVkLdnh/nskhQvQ0w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(18002099003)(10067099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mhcB4rz1uniCdRC5zf0b7eB/PtFPx4SK5rJcvHAOXV/5335MiKrmVC+0n4aqbqc+gqYyrnG2UPRRiufCy48ZBtzTtlg//Pvz6xi1m2RsopeXUQtFfEVY6nmUpRybkuJcfrQGthhcVNa0aOjO35OK3GqLUk1142DT1t0kCTGRhtE08LUd53GVfW2LG3hWK9K3/bCL3a3RhuzDdZcI/LsU2MsS5ew5NIgfb47SAldJehoehu6Td13ZUSKRxW7/3wr2kC2lGkyiX1FUJEuGqb6Cqxxmpzugo4BV0Y5uwUQk4dd472NLzw60Te9ka8TkVEZgdwe/3rG2PxjSCtLRHm7H/ndBFNoxHCbK61FC9QXWSIBmOnIk3poDlneme6UMlY9w5xelew0ja1oeBEbKJJNyYZDnAi28mJC7gsSqQsMyJcrcFh7b68g7tMN3YvmLS19g
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:01.8617 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 31aba132-3e73-4711-3293-08df591a65a4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB5642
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

Add definitions for two new ioctl options on the
amdgpu userq ioctl.

Definitions are from patches
drm/amdgpu: Add LIST option to USERQ ioctl
and
drm/amdgpu: Add CHANGE_ID option for USERQ ioctl

(Which aren't merged at this moment, so no hash)

Signed-off-by: David Francis <David.Francis@amd.com>
---
 include/drm-uapi/amdgpu_drm.h | 58 +++++++++++++++++++++++++++++++++--
 1 file changed, 56 insertions(+), 2 deletions(-)

diff --git a/include/drm-uapi/amdgpu_drm.h b/include/drm-uapi/amdgpu_drm.h
index ca24519c7..fdbd4d39b 100644
--- a/include/drm-uapi/amdgpu_drm.h
+++ b/include/drm-uapi/amdgpu_drm.h
@@ -326,10 +326,13 @@ union drm_amdgpu_ctx {
 };
 
 /* user queue IOCTL operations */
-#define AMDGPU_USERQ_OP_CREATE	1
-#define AMDGPU_USERQ_OP_FREE	2
+#define AMDGPU_USERQ_OP_CREATE		1
+#define AMDGPU_USERQ_OP_FREE		2
+#define AMDGPU_USERQ_OP_LIST		3
+#define AMDGPU_USERQ_OP_CHANGE_ID	4
 
 /* queue priority levels */
+/* low < normal low < normal high < high */
 #define AMDGPU_USERQ_CREATE_FLAGS_QUEUE_PRIORITY_MASK  0x3
 #define AMDGPU_USERQ_CREATE_FLAGS_QUEUE_PRIORITY_SHIFT 0
 #define AMDGPU_USERQ_CREATE_FLAGS_QUEUE_PRIORITY_NORMAL_LOW 0
@@ -365,6 +368,9 @@ struct drm_amdgpu_userq_in {
 	 * and doorbell_offset in the doorbell bo.
 	 */
 	__u32   doorbell_offset;
+	/**
+	 * @flags: flags used for queue parameters
+	 */
 	__u32 flags;
 	/**
 	 * @queue_va: Virtual address of the GPU memory which holds the queue
@@ -406,6 +412,15 @@ struct drm_amdgpu_userq_in {
 	__u64 mqd_size;
 };
 
+struct drm_amdgpu_userq_change_id_in {
+	/** AMDGPU_USERQ_OP_CHANGE_ID */
+	__u32	op;
+	/** Queue id of some queue */
+	__u32	queue_id;
+	/** Queue id to change that queue to */
+	__u32	new_queue_id;
+};
+
 /* The structure to carry output of userqueue ops */
 struct drm_amdgpu_userq_out {
 	/**
@@ -417,9 +432,48 @@ struct drm_amdgpu_userq_out {
 	__u32 _pad;
 };
 
+struct drm_amdgpu_userq_list_entry {
+	/** Userspace pointer to buffer holding mqd */
+	__u64	mqd_data;
+	/**
+	 *  In: Size of mqd_data user-allocated buffer.
+	 *  Out: If mqd_data was insufficiently large, the
+	 * size it needs to be.
+	 */
+	__u32	mqd_size;
+
+	/** Definitions same as drm_amdgpu_userq_in */
+	__u32	queue_id;
+	__u32   ip_type;
+	__u32   doorbell_handle;
+	__u32   doorbell_offset;
+	__u32   flags;
+	__u64   queue_va;
+	__u64   queue_size;
+	__u64   rptr_va;
+	__u64   wptr_va;
+};
+
+struct drm_amdgpu_userq_list_in_out {
+	/**
+	 * For operation AMDGPU_USERQ_OP_LIST: User will provide a buffer, which the
+	 * driver will fill with information about all of that process's queues on this device.
+	 */
+	/** AMDGPU_USERQ_OP_LIST */
+	__u32	op;
+	/** Size of entries buffer / Number of handles in process
+	 * (if larger than size of buffer, must retry)
+	 */
+	__u32   num_entries;
+	/* User pointer to array of drm_amdgpu_userq_list_entry */
+	__u64   entries;
+};
+
 union drm_amdgpu_userq {
 	struct drm_amdgpu_userq_in in;
 	struct drm_amdgpu_userq_out out;
+	struct drm_amdgpu_userq_change_id_in change_in;
+	struct drm_amdgpu_userq_list_in_out list_in_out;
 };
 
 /* GFX V11 IP specific MQD parameters */
-- 
2.34.1

