Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592FC606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y0jUh6lP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1248510ED08;
	Mon, 30 Nov 2026 01:29:52 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011068.outbound.protection.outlook.com [52.101.52.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0976D10ED45
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eVrD6qberVjbnA+YKIxK9gRf9kPbN8UXP9/RBASrw2E+qycRIUIM1fCbeyMMR2CWEaLHnrO375rBK+Y9cD0GFtWUxsXwDF3mZ+kazgUcJYfl2fBgMZWOM3D63BEYCDEGMfyyWHr7nWBCGOtfxkdBMuDOkT6/3aGvUnfA1DhcaR4MREC1rwCMhWwmgc+v1DfIs7KVywcFSP3Wfg0ZIxpNDS3GZpNWbVD9Les0wxN6Al3wJu7KrQmZBo8RLRX0IFSI7Tg0LaVnA6cFWs0fzjwu0ZyIGbCjomyL97y17CZVjMf9itSOTZFKqSHamjIdyTLh2j1raN0ZyewDWKsSwmwu5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=515L81oMk3xTf7BlLszU25RBiArd4qRgd06CemZq7jo=;
 b=wSc3ftCP4UEveE5k0F2laWTcrCOQfx1cVVp/fsrVUuSn36mmYzitIgn7KWEnYE1GqWMLmcyiv/IPKv+D12TPTkf5Kty2wycnH+SippRTULYnH1OvDQHwjN+xa5tv784RDsGnCxbifIrUxpgJpKMHdIxIfHyaQHSdU20SqFJmlFP3dU2bktaWtuA6enxPhEBw5pf2XW/74O4efUlv6fj9ck9VFmwV9bef8iPGPiBD9BJRC+1cLn5TCfzm8g0qEa1iU0wqeIQclHeI5xnFpYKrcJYVZ9wzbsyBMZ689ZVCzay/CLXHVW8rH5XkFFTLR0wCidN044u8j+ZoWfrdQw89Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=515L81oMk3xTf7BlLszU25RBiArd4qRgd06CemZq7jo=;
 b=Y0jUh6lP3ekH6qheHJ8GcwH3eevPwscpIToIEjhnYzwrtumyqY/dxRkjrAl+fvBBoWyrd3cEN+xQOObyK34xbhVZmhrpjo8MEMWHoYq3TfUCXa7ysITcAN6DUmddJtx1MLJgaNmUpfj9HY/PxTp4IcPSUTvk/nz8oPKdtmYBm2k=
Received: from DS1P220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:455::11) by
 SA1PR12MB8988.namprd12.prod.outlook.com (2603:10b6:806:38e::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:23:06 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:8:455:cafe::4) by DS1P220CA0002.outlook.office365.com
 (2603:10b6:8:455::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 01:23:06 +0000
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
 15.21.662.3 via Frontend Transport; Mon, 30 Nov 2026 01:23:06 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:05 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:05 -0600
Received: from AB350-desktop.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 19:23:04 -0600
From: <vitaly.prosyak@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>, "Claude
 Sonnet 5" <noreply@anthropic.com>
Subject: [PATCH 2/9] tests/amdgpu/amd_fuzzing: fix USERQ_WAIT zero-count and
 setup bugs
Date: Sun, 29 Nov 2026 20:17:36 -0500
Message-ID: <20261130012256.65432-2-vitaly.prosyak@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130012256.65432-1-vitaly.prosyak@amd.com>
References: <20261130012256.65432-1-vitaly.prosyak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|SA1PR12MB8988:EE_
X-MS-Office365-Filtering-Correlation-Id: a3580405-cb19-4350-284d-08df4e807c92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6123799006;
X-Microsoft-Antispam-Message-Info: t0MCteOtSxArbPuZfqw/z9H0Zgzig8OOSATJH75gE0nFnDIz55AJhcL9S2za7JweABWfeAlV5PNOaKmBf+4FABl5qvdEJB6Q4oH/c9zzPNR22+Vkfc+gsODYNf0U5zrnX1Bp7MWrHrj07dhKVDI3EDxp44GgM2MV9h9ZoDxNUeE+kHQZE4rXQiEM/zYnfpQTlLA9IwfxnxFXXWbov4i6NlKvp2JI74qfOc39KNNvfmg0JfwAD1EXv22sBunkSz6wW7vUAL7gZs/qYM5hfdvYbK8/E+n3g+Y/N54fhYw/BTI+uIglOx4b1CX2T9v+zVJ76Hssqi0qYaMjkPAgOVUKEmLIl+CDre7dz9vIkPUP4pRfSY0ds2V106WXle1YaoPwa/HAOgOqlTAfg/TCqBzVfyvTmOdatY/FquiT1exdflhrko1q6nVD07yjm41jMNkfsDkbKXQW6AjeGhHr+Is44TPl+PqgmhnfxiorvrBPDA4b8fMRd5WtWNksaKcKaHE2oNOXdt3DJeHpTducWdRHzeEcHBO4VHkeWYKHCDhK24FAWmNPAHNy1ie/pIQcp7B6XjjuD1adJDz64R5yz8E+0HFFzRSZj/Yk2gncb+rg71Jz/Z7ArMejKiKqsT7UomFT1yD59vrdMacgDgZHD2dUTU8ur5TTrcfgaEXj4MDtutIDGdQeyQAspv+TIjB6/jxs4+h90qZam16Sf9+BwB/iLg==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6123799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iGW3/m7JYXFKrbSrBJV4tzxn8bkdG3BxE8lBcsB2SyB2uUsRg3ijEgzNKahOaG9uV+WQMhlMiT355TxinVpVig/wn+QphtIa861X5OSl/tP3vLco6j2qa9TfyDglNz0vtoiE5JkTM6Z9cgnFrQlHi4MY5bAI8kHRam32xgmuCifE+cqUDKQVHqLqIdWoTvonHZ5er5Tvie3Y1IQ2XzlB1T0ehmFcqel0wuLRpSQklaYX/FysuYWoBJT0XyW+2s89K8I+VxAKjUALowDKVKkGyxK6EDfri62Mnb7Dx2Ot8tMgjZXOIjsm1DHJM0tehmCJnuRNisFL9ZH5l9EMy/N5Uj1MhT+8kGiOXdvLNUt/k86kQu4mKT+dk+dOinMBa2advPQ5xoLmxv4pgW11JVD6Ugx/ifCtVvfOHueiPVq5R1W2PdhmMF1IrGce7pHP5H8n
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:23:06.1873 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3580405-cb19-4350-284d-08df4e807c92
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8988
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

Running this binary against real unified-interface hardware for the
first time surfaced two dormant bugs in the pre-existing USERQ_WAIT
field tests, both in the kgd-ioctl-field-fuzzing subtest:

Six "*.zero_count_nonnull" cases asserted that a non-NULL pointer
paired with a zero count must return -EINVAL, on the theory that the
driver validates every pointer/count pair together. That was never
actually true: amdgpu_userq_wait_ioctl() passes each count straight
into memdup_array_user()/drm_gem_objects_lookup(), and both have an
explicit zero-count fast path that returns success without ever
dereferencing the accompanying pointer -- confirmed directly against
drm_gem_objects_lookup() in drm_gem.c ("if (!count) return 0;") and the
num_fences==0 handling documented in amdgpu_userq_wait_ioctl() itself.
A zero count makes the pointer value irrelevant by construction, so
these six combinations legitimately succeed; flip the assertions to
expect ret==0, keeping them as a regression check on that fast path
rather than a (backwards) strictness check.

Two more cases had their setup line commented out
(arg.num_syncobj_handles = 1 / arg.waitq_id = UINT32_MAX) while the
assertion below was left expecting failure, so both silently exercised
an all-zero, harmless request and would have failed the moment the
binary actually ran. Restore the setup lines.

Runtime-verified: kgd-ioctl-field-fuzzing now passes; it previously
aborted on the first of these eight cases.

Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Jesse Zhang <jesse.zhang@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 tests/amdgpu/amd_fuzzing.c | 63 +++++++++++++++++++++++---------------
 1 file changed, 39 insertions(+), 24 deletions(-)

diff --git a/tests/amdgpu/amd_fuzzing.c b/tests/amdgpu/amd_fuzzing.c
index bcd3d66e0..7b0f816fe 100644
--- a/tests/amdgpu/amd_fuzzing.c
+++ b/tests/amdgpu/amd_fuzzing.c
@@ -979,11 +979,20 @@ amd_kgd_multi_ioctl_field_fuzzing(int fd, amdgpu_device_handle amdgpu_dev)
 	}
 
 	/*
-	 * USERQ_WAIT: zero-count + non-NULL pointer mismatch must return EINVAL.
+	 * USERQ_WAIT: zero count + non-NULL pointer must succeed harmlessly.
 	 *
-	 * The driver validates all pointer/count pairs in
-	 * amdgpu_userq_wait_ioctl() and must return -EINVAL for each
-	 * case where a non-NULL pointer is supplied alongside a zero count.
+	 * This used to assert the opposite (-EINVAL expected) on the theory
+	 * that the driver validates every pointer/count pair, but that was
+	 * never actually true: amdgpu_userq_wait_ioctl() passes each count
+	 * straight into memdup_array_user()/drm_gem_objects_lookup(), and
+	 * both have an explicit "if (!count) return 0 / ZERO_SIZE_PTR" fast
+	 * path that never dereferences the accompanying pointer. A zero
+	 * count makes the pointer value irrelevant by construction, so the
+	 * garbage pointer here is never touched and the ioctl legitimately
+	 * succeeds. Verified directly against drm_gem_objects_lookup() in
+	 * drm_gem.c and the num_fences==0 handling documented in
+	 * amdgpu_userq_wait_ioctl() itself. Keep the assertion (now ret==0)
+	 * as a regression check on that fast path, not a crash check.
 	 */
 	{
 		struct drm_amdgpu_userq_wait arg;
@@ -996,58 +1005,64 @@ amd_kgd_multi_ioctl_field_fuzzing(int fd, amdgpu_device_handle amdgpu_dev)
 		arg.syncobj_handles = 0x1;
 		errno = 0;
 		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_WAIT, &arg);
-		igt_assert_f(ret != 0,
-			     "%s unexpectedly succeeded for %s (arg=%p)\n",
-			     "DRM_IOCTL_AMDGPU_USERQ_WAIT", "userq_wait.syncobj_handles.zero_count_nonnull", &arg);
+		igt_assert_f(ret == 0,
+			     "%s unexpectedly failed for %s: ret=%d errno=%d\n",
+			     "DRM_IOCTL_AMDGPU_USERQ_WAIT",
+			     "userq_wait.syncobj_handles.zero_count_nonnull", ret, errno);
 
 		/* syncobj_timeline_handles: non-NULL + zero timeline count */
 		memset(&arg, 0, sizeof(arg));
 		arg.syncobj_timeline_handles = 0x1;
 		errno = 0;
 		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_WAIT, &arg);
-		igt_assert_f(ret != 0,
-			     "%s unexpectedly succeeded for %s (arg=%p)\n",
-			     "DRM_IOCTL_AMDGPU_USERQ_WAIT", "userq_wait.timeline_handles.zero_count_nonnull", &arg);
+		igt_assert_f(ret == 0,
+			     "%s unexpectedly failed for %s: ret=%d errno=%d\n",
+			     "DRM_IOCTL_AMDGPU_USERQ_WAIT",
+			     "userq_wait.timeline_handles.zero_count_nonnull", ret, errno);
 
 		/* syncobj_timeline_points: non-NULL + zero timeline count */
 		memset(&arg, 0, sizeof(arg));
 		arg.syncobj_timeline_points = 0x1;
 		errno = 0;
 		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_WAIT, &arg);
-		igt_assert_f(ret != 0,
-			     "%s unexpectedly succeeded for %s (arg=%p)\n",
-			     "DRM_IOCTL_AMDGPU_USERQ_WAIT", "userq_wait.timeline_points.zero_count_nonnull", &arg);
+		igt_assert_f(ret == 0,
+			     "%s unexpectedly failed for %s: ret=%d errno=%d\n",
+			     "DRM_IOCTL_AMDGPU_USERQ_WAIT",
+			     "userq_wait.timeline_points.zero_count_nonnull", ret, errno);
 
 		/* bo_read_handles: non-NULL + zero count */
 		memset(&arg, 0, sizeof(arg));
 		arg.bo_read_handles = 0x1;
 		errno = 0;
 		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_WAIT, &arg);
-		igt_assert_f(ret != 0,
-			     "%s unexpectedly succeeded for %s (arg=%p)\n",
-			     "DRM_IOCTL_AMDGPU_USERQ_WAIT", "userq_wait.bo_read_handles.zero_count_nonnull", &arg);
+		igt_assert_f(ret == 0,
+			     "%s unexpectedly failed for %s: ret=%d errno=%d\n",
+			     "DRM_IOCTL_AMDGPU_USERQ_WAIT",
+			     "userq_wait.bo_read_handles.zero_count_nonnull", ret, errno);
 
 		/* bo_write_handles: non-NULL + zero count */
 		memset(&arg, 0, sizeof(arg));
 		arg.bo_write_handles = 0x1;
 		errno = 0;
 		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_WAIT, &arg);
-		igt_assert_f(ret != 0,
-			     "%s unexpectedly succeeded for %s (arg=%p)\n",
-			     "DRM_IOCTL_AMDGPU_USERQ_WAIT", "userq_wait.bo_write_handles.zero_count_nonnull", &arg);
+		igt_assert_f(ret == 0,
+			     "%s unexpectedly failed for %s: ret=%d errno=%d\n",
+			     "DRM_IOCTL_AMDGPU_USERQ_WAIT",
+			     "userq_wait.bo_write_handles.zero_count_nonnull", ret, errno);
 
 		/* out_fences: non-NULL + zero fence count */
 		memset(&arg, 0, sizeof(arg));
 		arg.out_fences = 0x1;
 		errno = 0;
 		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_WAIT, &arg);
-		igt_assert_f(ret != 0,
-			     "%s unexpectedly succeeded for %s (arg=%p)\n",
-			     "DRM_IOCTL_AMDGPU_USERQ_WAIT", "userq_wait.out_fences.zero_count_nonnull", &arg);
+		igt_assert_f(ret == 0,
+			     "%s unexpectedly failed for %s: ret=%d errno=%d\n",
+			     "DRM_IOCTL_AMDGPU_USERQ_WAIT",
+			     "userq_wait.out_fences.zero_count_nonnull", ret, errno);
 
 		/* non-zero count + NULL user pointer must fail in copy-from-user path */
 		memset(&arg, 0, sizeof(arg));
-		//arg.num_syncobj_handles = 1;
+		arg.num_syncobj_handles = 1;
 		errno = 0;
 		ret = drmIoctl(fd, DRM_IOCTL_AMDGPU_USERQ_WAIT, &arg);
 		igt_assert_f(ret != 0,
@@ -1089,7 +1104,7 @@ amd_kgd_multi_ioctl_field_fuzzing(int fd, amdgpu_device_handle amdgpu_dev)
 
 		/* wait queue lookup path: invalid waitq_id when out_fences requested */
 		memset(&arg, 0, sizeof(arg));
-		//arg.waitq_id = UINT32_MAX;
+		arg.waitq_id = UINT32_MAX;
 		arg.num_fences = 1;
 		arg.out_fences = (uintptr_t)&out_fences[0];
 		errno = 0;
-- 
2.56.1

