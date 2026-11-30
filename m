Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B543C606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0gmUxLjz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 686E610E8CC;
	Mon, 30 Nov 2026 01:25:15 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013042.outbound.protection.outlook.com
 [40.107.201.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5489E10ED16
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dF8rhpbL1c0mHDbACE6u/H8PEjSmtsxRxMEVt72ppgF/HG2jPiwD0M+9HxkxP9hsq2lzjDR2+ohKrKaVa5Ez4CkK7pticQDvwHrQA7L/rhATXoladGs8WUXwtxIL5ghFJnjp6TFRX4odZZcFJwmuyxMsySlCEOe90IDoM1TyVBe1zfn+BOYtUfWoTDN0NA363yDvx2BO81cdSrGHeQu26QF9tNJpp1E4ASymi/Q0S02zniuv4hFEOqjNtkkyHc4hENYZI/BxBNWpYhR/NCMWSIQxTXH4bCwwp5jZeM6lbWaHgmkT4dLGLLxd1yvUhDjA0mqHCM46Vh7anmS4x/eLuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gZazKd0LOltpSF/0qBPbiEi49FvCI0a0FvhDcblAToY=;
 b=G6QhQ1KZXGWsiwnO5/GDJh+sCTAMQ1Y2bVdrgOlX+udCW9ycIyr07YVhoDialwrJE8v25eU7PV2B4nMKxmWMm43cn6n99d1fNLgFpx8wPZXzMsHy9wZDAbhVBgw2fBfNNBu0LmfvJ9GmkhGbXanZbIjiCgZyfsqbsmKoWckhwP9WLncLy0/iZv7c84WTmUOWRcyxqLHqjivAL3XF6CBmookNI0U9U/l+VmCGPG9bWIz/lsLgO+V4m2dQ+EDnKdznySwscqp32DKjQrjb9AdeXGFYj7n42V3o1AGqMlgLjAoqhSoJfomXRd9f1cQRBXAiJbRGLDsCOT6kbyKKqceafg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gZazKd0LOltpSF/0qBPbiEi49FvCI0a0FvhDcblAToY=;
 b=0gmUxLjzNPTDG604MVlH2795SYXvEAfMWAAlgeWMMFoKv6rk0Qf//HldadVOOqhRvNKjqNLrtTE4AYT9y3mijc1st1tGG8WSpBekkiGqynbP4lbYBcqtDjn8ALiM/uMv6LHmyBR+QKf+SFjE8DZcvSX+F1yb8DQdtPimDdpa4lk=
Received: from BN9PR03CA0595.namprd03.prod.outlook.com (2603:10b6:408:10d::30)
 by SA0PR12MB4494.namprd12.prod.outlook.com (2603:10b6:806:94::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:23:07 +0000
Received: from LV8PEPF0000005F.namprd02.prod.outlook.com
 (2603:10b6:408:10d:cafe::39) by BN9PR03CA0595.outlook.office365.com
 (2603:10b6:408:10d::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 01:23:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 LV8PEPF0000005F.mail.protection.outlook.com (10.167.245.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 01:23:06 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:06 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:06 -0600
Received: from AB350-desktop.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 19:23:05 -0600
From: <vitaly.prosyak@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>, "Claude
 Sonnet 5" <noreply@anthropic.com>
Subject: [PATCH 3/9] tests/amdgpu/amd_fuzzing: support uint8_t fields in ioctl
 field-case helper
Date: Sun, 29 Nov 2026 20:17:37 -0500
Message-ID: <20261130012256.65432-3-vitaly.prosyak@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130012256.65432-1-vitaly.prosyak@amd.com>
References: <20261130012256.65432-1-vitaly.prosyak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005F:EE_|SA0PR12MB4494:EE_
X-MS-Office365-Filtering-Correlation-Id: a6950362-e5a5-4c67-8cf3-08df4e807cee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|6123799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022105027099003|261022113327099003|261022115727099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: V+hx+Q0+/Wpok755/noatEl6d2cu5AKq+4xhqup2yUf5VmpDDjIJ655PN/chA/ZhMSqtOm8z1UHYSkMYOP2IdjPUPvaS2sRromuezQcSW+OkeToOtvbmDL7/woMi7pwe0ia7LIv2zAx2/QZ2bvRKT83huzdoFI39QE5ZPVOTYI0A9T1+Tm60RxRD+IZf2zDykm14CZl7gzdq/1OoXPalEqJMpgrBjtl4LBkZTPK92g+TjLjHHphGaPKu/fvYPitetz22EQd4Z1wrR7/wZOxOugfn+fBwi3qCKfFdXeRgvmRj3P6y5X4xKRSrH+tPo31iay/4JHWxwhU6IJkeOmTDMejxqm6eiWu+DVSWlanIWR6DAk+7TteoNnndQUfzZ13oyr0SDj/VmELUBbNdjMH0CuYjRZSAWJFiPd+5azLiVAiFqRdNSVXqbY1YX6pTvBt2zXRITBXY82G5IyRMkZeBSbyOD8XIn4qFsbzWVUDX745HC9N1/wfPqJCtlwmq0d28xS0qJJHyvkh8CiXJ/g7A7/siE95zmRRCXlhk35FXNaOmba9UR1Z4XcDrUX4v6ZWlDwfNdZzgMCJJ4vxbzqc2JB4s9BkmjzL7ee1YuKy58wS1MOu4bRn2bSKzXVtFmkQSoTQQnz44jO4evQysOPSG30vxbk98GoVjtg4rzLDt40oDE2hQl7wbtT3zAW8dlNumuDa3J/5d7vs/oZ64XTu50w==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb08.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6123799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022113327099003)(261022115727099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LjTlRnQ5xYrKOirz4w3AXY4fiUEV5Z64RQZUeODPLyTxr20EquT7tzZhYpaS25SIwj090BrVNfATyE+wET8se/CLAboYzXsAp5Eu7QNNlhxnKIV9a7jjK+KZWxK8Nw9SZzw87JGAuQq9S4l85upbjXyUzl94TLXYed+i9NYyZQiQtAgS4bn0rJpQuhLKj1g8Wo6qkk5nQUrDfr8girQc0zrLCUuhPE5zAkhbJtuVa9yKGCcnopxA/VQKGQZ/KRp6olZJ4zG4YGz9UqoLCFPgFklpHS6huXfS1bgdRIF9mG4NmwH6ao7YdQZpSVPEV3FLst0tslycdUO0HJyrgL5XL41+kt/OcdiGIHKZnaTpRIEXvm2z74deFoy561Hx2CVvBOqi7xU3LSzv/x6AQtmf6kPIkpPfbuf4SmyaxBl+aZcWtXsw8D8gYAObTVgQ3GPh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:23:06.8250 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6950362-e5a5-4c67-8cf3-08df4e807cee
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4494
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

write_field_value() only handles 2/4/8-byte fields; struct
drm_amdgpu_profiler_args (added next) is entirely __u8 fields (op,
reserve, perfcount_enable), so add a 1-byte branch. Purely additive,
no behavior change for existing callers.

Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Jesse Zhang <jesse.zhang@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 tests/amdgpu/amd_fuzzing.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/tests/amdgpu/amd_fuzzing.c b/tests/amdgpu/amd_fuzzing.c
index 7b0f816fe..43e6b5636 100644
--- a/tests/amdgpu/amd_fuzzing.c
+++ b/tests/amdgpu/amd_fuzzing.c
@@ -217,7 +217,7 @@ amd_gem_create_fuzzing(int fd)
  *
  * - case_name: test case label shown in assertion logs.
  * - offset: byte offset of target field in the ioctl argument struct/union.
- * - width: field width in bytes (currently 2/4/8).
+ * - width: field width in bytes (currently 1/2/4/8).
  * - value: invalid value to inject into that field.
  */
 struct amd_ioctl_field_case {
@@ -231,7 +231,7 @@ struct amd_ioctl_field_case {
  * Helper for field-level negative ioctl tests.
  *
  * It writes one invalid test value into a selected input field
- * (uint16_t/uint32_t/uint64_t) at the given offset inside the ioctl
+ * (uint8_t/uint16_t/uint32_t/uint64_t) at the given offset inside the ioctl
  * argument buffer. The caller prepares a mostly-valid baseline struct,
  * then mutates exactly one field per case before invoking the ioctl.
  *
@@ -241,6 +241,13 @@ struct amd_ioctl_field_case {
 static void
 write_field_value(uint8_t *buf, const struct amd_ioctl_field_case *field)
 {
+	if (field->width == sizeof(uint8_t)) {
+		uint8_t value = (uint8_t)field->value;
+
+		memcpy(buf + field->offset, &value, sizeof(value));
+		return;
+	}
+
 	if (field->width == sizeof(uint16_t)) {
 		uint16_t value = (uint16_t)field->value;
 
-- 
2.56.1

