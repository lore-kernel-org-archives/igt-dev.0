Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F419F606A325
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cCEhHJez
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A72F510E8CC;
	Mon, 30 Nov 2026 01:24:18 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013012.outbound.protection.outlook.com
 [40.93.201.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6351810ED30
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lrI8qANPtCm7JD9cu7QAKGLH8lsFgC4DCjUapWHLC//DMuDO9cu+2PJp1iEIkQFTtdnGUKKfVtD0tkNMjbDuklbk7PLpDLWiXARK/L2xyrF2Spjz5G7GTu2Aungj3yhgZnyjHK/VrjYvJ9YB9vt+S6OCA22uoPX0lFNfZqC7QXyTCWhbo2iJV62hozo4NkRHMh9ckcZxp1qIRkQEqehMP1TNQqk2rKfTBw7mlzEKcjlus4dBZJ0xxi568TBJ6t8dVTUGhcuj6K1kuVY+FpwKd8HaNsI58NNmAkkyUJGdkj+XRbFHGA03ESKJDB1TCqm5/U9bG4o3LgM4AlO8iPbDKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tbg3QsmuEhTIj742ICySZhx6ujGJxEhY3gFTvORZGWY=;
 b=QgHhOlyHWwc/b3jY14qxBkITRlI9JMjrzvjJvbrd45AEui7IHK58NhPNY5Jl6w6p9l6bEb+a683dRGHE6tYw9Nd0YJCwLzDA+PKmwJB6N8pNdLjIfVALEOIayo/tC8g/jZjgp7ii28aoitN0MjfwbfgG3ezlB9d/ZyNV2he0BimnzAayOZ4t9ca/p7cEAAEAScdFUyiM5fo+EzAR5FScQzDjBQueVEg5SFQ1eT5JjzmtdDqN7nXCF9OC5SxjbwOuuz83ixj0IC0INMbKFUonhknL05nIjhU25UmntImDTVcbkEMEioWMJU2fk5mJxmyh7jPSLulgSdOaFKo+VRgxcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tbg3QsmuEhTIj742ICySZhx6ujGJxEhY3gFTvORZGWY=;
 b=cCEhHJezdalRXkNkOAhBelRWTeLhQLSVhFGsVvxz3j5MI4Oc5f3/ZyOaotNQWUWVYVsF4kip5T8fEat5A8cZnL5b4wwOkOdkKI/mlOKSLhMw5kr/1dRBYyby4Xhb574WxbnSeStWXmjKVFV0fF8WJQSozn5YGulshcLv3EGIsIE=
Received: from DS1P220CA0014.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:455::18) by
 PH7PR12MB6419.namprd12.prod.outlook.com (2603:10b6:510:1fd::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 01:23:05 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:8:455:cafe::9a) by DS1P220CA0014.outlook.office365.com
 (2603:10b6:8:455::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 01:23:05 +0000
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
 15.21.662.3 via Frontend Transport; Mon, 30 Nov 2026 01:23:04 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:04 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:04 -0600
Received: from AB350-desktop.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 19:23:03 -0600
From: <vitaly.prosyak@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>, "Claude
 Sonnet 5" <noreply@anthropic.com>
Subject: [PATCH 1/9] tests/amdgpu/amd_fuzzing_kfd: fix skip==2 permissive
 IOCTL handling
Date: Sun, 29 Nov 2026 20:17:35 -0500
Message-ID: <20261130012256.65432-1-vitaly.prosyak@amd.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|PH7PR12MB6419:EE_
X-MS-Office365-Filtering-Correlation-Id: c61dc2a1-7b53-473b-9c33-08df4e807bd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|18002099003|6123799006;
X-Microsoft-Antispam-Message-Info: crIzLOBrfLZX0AwwSnBXi4NF33B0Bz57tV59M2OvMlDCCNRbwMQb+UugCeZ40lHkJ8otho23wv2AuYgDykKKeHuXamCEobC7Nn+Mnl8W1zmUNGoq1r17D1hJOBO1N1037SOCwtc7VhmHTGwGw1to1dE3aRvHnDGSPQ8ja3XxaFpVOi7O9rdm36oSyKcmzY7gH656EqnSisRExdoUwK50N/fN/EG1SHtdyqg40GjfaZT/XnI0xqi95F6Md5lQdcaAA+ZVSXze6lDG4iwngHKzClQj5ongtp3oXU4XRZXm1ge9dM6/blfBbl/XRSpkSf8HyeS6CyprzlAK4AHiN1h5YBUSgTv+NbaLikD6r1gzXeFw4KQgnRDvlKtvvFttNQsdCE6FU5VGeyR93WXEY+ypSM4FGNG0lkle+uaGZPAwUoaHLILeawZYpnX+jRPvXmOzqswUGTxhFvmv5+0ZY96rS/5mMgt0DXX/H5gti1aITKSRiBOTa3tLtFSjfleMvXIUYVwdBh9gb6LimFgRoVJPh3U4tUlDUoppcqWUY7SyqAeO2Qw+6Na7IQllVTem6djab2upsM0tC9tPSLUxjPZ7lbKOrwkyLQiFtJxq0NEcHUvFg95sK+QOfPUBlwJNAbi1Uj+QzaFN7M1Ml2CGtRzhvM0jnrPQluE2rHuVTZWOj1dsBAgevmLr2p/tILpzSwEczauEfHP0cvLH7hyso0vKDw==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(6123799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kxzpqVu7ayCMfIK1tIE70HNVZz0r9up19YqqwGOewBS/ra+M8Al2nZW/ga9i0tZeT2p7vfdE3T/ejXRSMFU351x09+Bc8LUjY1mP8hd7GMdpk0NIijzDlQKIDh6uy9tobye0hmaLmirKV6d/cebI3gv60+30zDopWwKnKs+tAYkI4EakP390RBH0URJtmryC/jOWO7ZLfJyCq27HmcVpDu6v7riY0L7mdICH5OQlZV/I+vyzeHaKDVnTsDpAmFb68PgQNOPqsoDABzVGYwW16zfbUa/2TqQr+UC9hlO/lTip3HE3Nr9ctOMMWr3T31Lg3YkD3QsHVpEwFuQZuZsLA2ihPPlunId7/VPtsVuAq/E00UjLM/U7DhZbZYuqWevE2PxLiR4PaYsg2bk/sMmk0LZoN7UdSeFACIcsXwhq1Yr0KK0Rjtuji/9XKW1+GCy3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:23:04.9022 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c61dc2a1-7b53-473b-9c33-08df4e807bd0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6419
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

kfd_ioctl_test.skip already documented three states (0 = test,
1 = deprecated/dangerous, 2 = permissive/read-only) and the table had
skip=2 entries for GET_VERSION, GET_CLOCK_COUNTERS, and SET_XNACK_MODE,
but test_kfd_ioctl() checked "if (test->skip)", returning early for
any nonzero value. That skipped skip=2 entries just like skip=1 ones,
making the skip==2 permissive-result branch further down in the same
function unreachable dead code. Fix the check to "skip == 1" so only
deprecated/dangerous entries are skipped outright.

Runtime-verified: before this fix, GET_VERSION/GET_CLOCK_COUNTERS/
SET_XNACK_MODE ran 0 of 6 fuzz patterns (immediate skip); after, all
three run all 6 patterns and report the permissive-result policy
correctly.


Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Jesse Zhang <jesse.zhang@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 tests/amdgpu/amd_fuzzing_kfd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/amdgpu/amd_fuzzing_kfd.c b/tests/amdgpu/amd_fuzzing_kfd.c
index 9d5735f12..f2e43da7f 100644
--- a/tests/amdgpu/amd_fuzzing_kfd.c
+++ b/tests/amdgpu/amd_fuzzing_kfd.c
@@ -28,7 +28,7 @@ struct kfd_ioctl_test {
 	unsigned long request;
 	const char *name;
 	size_t arg_size;
-	int skip;  /* 1 = deprecated/dangerous, 0 = test */
+	int skip;  /* 0 = test, 1 = deprecated/dangerous, 2 = permissive/read-only */
 };
 
 #define KFD_IOCTL_NOARG(num, name, skip_flag) \
@@ -188,7 +188,7 @@ static void test_kfd_ioctl(int fd, const struct kfd_ioctl_test *test)
 	int fail_count = 0;
 	enum fuzz_pattern pattern;
 
-	if (test->skip) {
+	if (test->skip == 1) {
 		igt_info("Skipping deprecated/dangerous IOCTL: %s\n", test->name);
 		return;
 	}
-- 
2.56.1

