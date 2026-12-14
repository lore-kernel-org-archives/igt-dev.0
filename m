Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5825606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OVTsGHDS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E4D110E1F0;
	Mon, 14 Dec 2026 09:22:46 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012060.outbound.protection.outlook.com
 [40.93.195.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69E1810F3E2
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 09:20:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=StwV5CuKI+BWe4hzRyIRtkdihA7n5iw7hroopuGpy07JGa6DGsxMmoLDbCdhsjkbp1lRT5AItsKj6yJryOlemlaDIrUj9mpG3oqjw9HYpVYDAiXsF7Xr/P3geNbX83YzqQne6bID6JoV73n2Fhu33hwCuTyoGsEreLxv9m7G9F1mrKIuJPewtcy8KdsKrHVUK1vyAEAP2gig2ebG5rpyhwHhzMLCsIhTPMdnFOWlSlBVlPd+jUF3BTpjPRdw3DQXN3MdWY9JRIysKklxyEkLQRhO1IlmK8o3ook1v2wBpwPJr1tTj+//3/QBRwXM8vCrJ35n4KFwOaWq0qMvGnBl/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+8rRiHWacvcgUr5+br/ovXRc59HEtwamDOgR7eft8do=;
 b=xVtBUib7ptpdKj8wLrtZ94CnVHhyO29zNsgInebbPX7Y7MJVZIp5ka7xoD3hBbQQCUiBfptAmcXKOs3IzrFa1HgXwd8HEaUxWQtv7FcdtgV+to/4Llm3EtAjQjkhBbyDxf2yy3c3gfIh6cWF/6CTWxZCvliSBlpP6hKcgm8CodbyN49jDx7k68fej9AKwHn6X62eJoi/HifC0WzGvxYDRMAk2CcJzx5XglOaLBI6lfJq6zq+rfvRbPkw+84b8opBsvTPKs+cqJ+Lk5s299Mng7wYPtpuJ3m0+B+y5N2+O9ZZr7V1rkOhL5lnEG1qbb5dbB6SX6fVMrVarB40KN2FtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+8rRiHWacvcgUr5+br/ovXRc59HEtwamDOgR7eft8do=;
 b=OVTsGHDSYtFULQB7ToZoUUIB8c9anMdd7bMBNfBMfMiKLoBy3k7d7TtEkIlKvLzIcZDGD/gHMgsspw0f/CmMOUVKpN3+EXzBqrKoyEoqCp7cqEQFuTXIGyUtg7ppdt33diORnArZORyExDsT3eMjyp7rHNS7JR2pXqI4XmJXqhQ=
Received: from BN0PR03CA0055.namprd03.prod.outlook.com (2603:10b6:408:e7::30)
 by DM4PR12MB6181.namprd12.prod.outlook.com (2603:10b6:8:a9::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:20:36 +0000
Received: from BN7PEPF00000095.namprd03.prod.outlook.com
 (2603:10b6:408:e7:cafe::aa) by BN0PR03CA0055.outlook.office365.com
 (2603:10b6:408:e7::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:20:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BN7PEPF00000095.mail.protection.outlook.com (10.167.245.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:20:36 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 03:20:35 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 03:20:34 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 <James.Zhu@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH i-g-t 3/7] tests/amdgpu: cover PMC ownership,
 concurrency and recovery
Date: Mon, 14 Dec 2026 17:19:22 +0800
Message-ID: <20261214092029.1179937-3-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
References: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF00000095:EE_|DM4PR12MB6181:EE_
X-MS-Office365-Filtering-Correlation-Id: f6cb0572-c4b1-4350-9de9-08df59c38318
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|261022075727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: U4S63yrGn0afMzpTBw0LQ70KTU2Nx+6jNKTJje2W1GCBtl3aUH3zXke5pP+Leh2b35hbMWrM6kmdVC8QMkfnR4cjhTVF1JfX7tiMDe50m2+41nz9r/LEwHpONzha47xVdMxPRQL2E+0mbMucMAhsDVnWz1ws1gA2Pc/0bMiaskQYyKKfDYOWT680/V1+Tn14G/uHY5CuvsmzOH/3efDr58hDfBrgB7jD237K419B/vT4X56vZWqSEohzIK7OP/ve7TpNQh6Mv8DHrjpRLsE04P+ChdfzPOPC1ImDVKWZ+y4Cuy98h17eTO44tJGbN9/xy8XwpSZYetb4frGPgcFovJIyv5mKTSaATRaSUUNqXtjdJBWU23FyQwjyK/iBEuc+4r/usqYcBpz7N0Prce1QThOSP5BFJFucQhL2MGN0QiBlSe0NmQPTITjWLCCczqCRtlL9v7NCBSDmXkC+bT1evNiO7BCSl7jPfJN87YVzpSwHQ8w2aiIvWz9i4J138TtlVb4qciKKb4EXjMMrO56xRELaB3S7b+9hdxc1A6WmTo16YEMSlM+2f47YH/35FR+3JXWHwZEn0oDeXp3fMJ3PcZ7C+BaoqZMEoZZ4Mo1PyYr+QlQGqF4YmLiutUmHNY5U94jtlCHbqxy6EXXFhLz581cvtd5m5zEaRXjUWHsDUj9eipjz4kMd248MMQ5y7wh1KC+sBu81N+ieFBSNHggB8Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb10.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(261022075727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8rNSokKr5Wl5Qt9TNXiX4K2m8cVYcWGaaVD0KsudEEyqo2vtyhMiv1BoEj7L3U+MpyTXBabIGt2qlJYq6wZ75WU/iea08d/m5xYJ26HJLR1rLYEfsOk4nC1PawUGRTiOU2h6CJY153RRWOPi86526w5mqIuHX0uiwaXlA+t2/XL0GSdn/f6w3ZNqcV7WS8R1UKztsuufbre4JiBj8StFDix69lFWcA26NxecVBYtIZwibbXNjE1SugKkVANDuly/lLidlfTXojBbho3Gb/oMGBDdi9o6Mqh8CkvjHDxIQTZsHo8YmK6sYY7lZVDbkU2AJMI9xqDr1b7/AcQmrB80B+TK24TKXiPmpEuyKv6I3/ChsmyMOm3egmNOoJJ4xVhQ4nNAG8FJu14iQ3s/tbtEWC4R3YxlOM/l+mYLl3DaGpdvG9Y63TuMlkJ9umSe4RBy
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:20:36.2389 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f6cb0572-c4b1-4350-9de9-08df59c38318
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF00000095.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6181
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

Check that releasing or clearing ownership preserves PMC state. Cover
concurrent updates, queue creation, reservation races and owner close.

Verify PMC state across preemption, suspend and GPU recovery. Require
explicit opt-ins for XNACK taint and PCI removal.

Cc: James Zhu <James.Zhu@amd.com>
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian Koenig <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 tests/amdgpu/amd_pmc.c | 335 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 335 insertions(+)

diff --git a/tests/amdgpu/amd_pmc.c b/tests/amdgpu/amd_pmc.c
index 13e651991..2c6255e73 100644
--- a/tests/amdgpu/amd_pmc.c
+++ b/tests/amdgpu/amd_pmc.c
@@ -5,8 +5,13 @@
 
 #include <amdgpu_drm.h>
 #include <amdgpu.h>
+#include <pthread.h>
+#include <stdatomic.h>
+
+#include "igt_debugfs.h"
 
 #include "igt.h"
+#include "igt_sysfs.h"
 #include "lib/amdgpu/amd_pmc.h"
 #include "lib/amdgpu/amd_userq.h"
 
@@ -220,6 +225,316 @@ static void test_multi_client_queues(struct pmc_test *t)
 	}
 }
 
+/*
+ * Opposite XNACK domains time-share the GFX12 compute scheduler. The PMC
+ * ioctl skips PREEMPTED queues, so restore must refresh their saved MQDs.
+ * Keep both queues alive across every toggle: recreating them hides the bug.
+ */
+static void test_preempted_queue_restore(struct pmc_test *t)
+{
+	const struct amdgpu_ip_block_version *ip;
+	union drm_amdgpu_vm args = { .in.op = AMDGPU_VM_OP_STALLING_FAULT };
+	const uint32_t enable[] = { 1, 0, 1, 0 };
+	struct amdgpu_userq *plus, *minus;
+	int sysfs, ret;
+	bool cleaner;
+
+	igt_require_f(t->gfx.hw_ip_version_major == 12,
+		      "Requires GFX12 XNACK isolation scheduling\n");
+	/* This kernel API deliberately sets TAINT_SOFTLOCKUP even without a fault. */
+	igt_require_f(igt_check_boolean_env_var("IGT_PMC_ALLOW_XNACK_TAINT", false),
+		      "Set IGT_PMC_ALLOW_XNACK_TAINT=1 on a disposable test system; "
+		      "enabling stalling faults taints the kernel\n");
+	sysfs = igt_sysfs_open(amdgpu_device_get_fd(t->client));
+	igt_assert_fd(sysfs);
+	cleaner = igt_sysfs_has_attr(sysfs, "device/run_cleaner_shader");
+	close(sysfs);
+	igt_require_f(cleaner, "Requires the cleaner shader for XNACK isolation\n");
+	ip = compute_userq_ip(t);
+	t->peer = open_device(amdgpu_device_get_fd(t->client), &t->major, &t->minor);
+	ret = drmCommandWriteRead(amdgpu_device_get_fd(t->peer), DRM_AMDGPU_VM,
+				 &args, sizeof(args));
+	igt_require_f(ret != -EINVAL && ret != -EOPNOTSUPP,
+		      "VM stalling faults unavailable\n");
+	igt_assert_eq(ret, 0);
+
+	plus = create_queue(t, ip, t->peer, 4096);
+	check_queue_pmc(t->peer, plus, "XNACK+ before isolation", 0);
+	/* Creating the other domain activates round-robin preemption. */
+	minus = create_queue(t, ip, t->client, 4096);
+	/* Let both 250 ms scheduler slices run before changing the saved state. */
+	usleep(600000);
+	for (unsigned int i = 0; i < ARRAY_SIZE(enable); i++) {
+		igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, enable[i]), 0);
+		check_queue_pmc(t->peer, plus, "XNACK+ after toggle", enable[i]);
+		check_queue_pmc(t->client, minus, "XNACK- after toggle", enable[i]);
+	}
+}
+
+static void test_reservation_keeps_pmc(struct pmc_test *t, bool clear)
+{
+	const struct amdgpu_ip_block_version *ip = compute_userq_ip(t);
+	struct amdgpu_userq *existing, *created;
+
+	existing = create_queue(t, ip, t->client, 4096);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(clear ? t->client : t->owner,
+		clear ? AMDGPU_PROFILER_CLEAR_RESERVATION : AMDGPU_PROFILER_RELEASE), 0);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 0), -EBUSY);
+	check_queue_pmc(t->client, existing, "without a reservation", 1);
+	created = create_queue(t, ip, t->client, 4096);
+	check_queue_pmc(t->client, created, "created without a reservation", 1);
+
+	/* Closing the former owner must not clear the inherited state. */
+	amdgpu_device_deinitialize(t->owner);
+	t->owner = NULL;
+	check_queue_pmc(t->client, existing, "after former owner close", 1);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RESERVE), 0);
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->client, 0), 0);
+	check_queue_pmc(t->client, existing, "disabled by new owner", 0);
+	check_queue_pmc(t->client, created, "disabled by new owner", 0);
+}
+
+static void test_release_keeps_pmc(struct pmc_test *t)
+{
+	test_reservation_keeps_pmc(t, false);
+}
+
+static void test_clear_keeps_pmc(struct pmc_test *t)
+{
+	test_reservation_keeps_pmc(t, true);
+}
+
+struct reserve_request {
+	amdgpu_device_handle device;
+	pthread_barrier_t barrier;
+	int ret;
+};
+
+static void *race_reservation(void *data)
+{
+	struct reserve_request *request = data;
+
+	pthread_barrier_wait(&request->barrier);
+	request->ret = amdgpu_profiler_reservation(request->device, AMDGPU_PROFILER_RESERVE);
+	return NULL;
+}
+
+static void test_contended_owner_close(struct pmc_test *t)
+{
+	const struct amdgpu_ip_block_version *ip = compute_userq_ip(t);
+	struct amdgpu_userq *q = create_queue(t, ip, t->client, 4096);
+	int fd = amdgpu_device_get_fd(t->client);
+	struct reserve_request request;
+
+	igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RELEASE), 0);
+	igt_assert_eq(pthread_barrier_init(&request.barrier, NULL, 2), 0);
+	for (unsigned int round = 0; round < 32; round++) {
+		amdgpu_device_handle *winner, *loser;
+		pthread_t thread;
+		int ret;
+
+		if (!t->owner)
+			t->owner = open_device(fd, &t->major, &t->minor);
+		t->peer = open_device(fd, &t->major, &t->minor);
+		request.device = t->peer;
+		igt_assert_eq(pthread_create(&thread, NULL, race_reservation, &request), 0);
+		pthread_barrier_wait(&request.barrier);
+		ret = amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RESERVE);
+		igt_assert_eq(pthread_join(thread, NULL), 0);
+		igt_assert_f((ret == 0 && request.ret == -EPERM) ||
+			     (ret == -EPERM && request.ret == 0),
+			     "Round %u: RESERVE returned %d and %d\n", round, ret, request.ret);
+		winner = ret ? &t->peer : &t->owner;
+		loser = ret ? &t->owner : &t->peer;
+		igt_assert_eq(amdgpu_profiler_set_pmc(*winner, 1), 0);
+		igt_assert_eq(amdgpu_profiler_set_pmc(*loser, 0), -EBUSY);
+		igt_assert_eq(amdgpu_device_deinitialize(*loser), 0);
+		*loser = NULL;
+		igt_assert_eq(amdgpu_profiler_reservation(*winner, AMDGPU_PROFILER_RESERVE),
+			      -EALREADY);
+		check_queue_pmc(t->client, q, "after contender close", 1);
+
+		igt_assert_eq(amdgpu_device_deinitialize(*winner), 0);
+		*winner = NULL;
+		check_queue_pmc(t->client, q, "after owner close", 0);
+	}
+	igt_assert_eq(pthread_barrier_destroy(&request.barrier), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RESERVE), 0);
+	igt_assert_eq(amdgpu_profiler_reservation(t->client, AMDGPU_PROFILER_RELEASE), 0);
+}
+
+struct pmc_toggle {
+	amdgpu_device_handle owner;
+	pthread_barrier_t *barrier;
+	unsigned int enable;
+	int ret;
+};
+
+static void *toggle_pmc(void *data)
+{
+	struct pmc_toggle *toggle = data;
+
+	pthread_barrier_wait(toggle->barrier);
+	toggle->ret = amdgpu_profiler_set_pmc(toggle->owner, toggle->enable);
+	return NULL;
+}
+
+static void test_concurrent_updates(struct pmc_test *t)
+{
+	const struct amdgpu_ip_block_version *ip = compute_userq_ip(t);
+	struct amdgpu_userq *existing = create_queue(t, ip, t->client, 4096);
+	pthread_barrier_t barrier;
+	struct pmc_toggle toggles[2] = {
+		{ .owner = t->owner, .barrier = &barrier, .enable = 0 },
+		{ .owner = t->owner, .barrier = &barrier, .enable = 1 },
+	};
+	pthread_t threads[2];
+
+	igt_assert_eq(pthread_barrier_init(&barrier, NULL, 3), 0);
+	for (unsigned int iteration = 0; iteration < 32; iteration++) {
+		struct amdgpu_userq *racing, *fresh;
+		uint32_t expected;
+
+		for (unsigned int i = 0; i < 2; i++)
+			igt_assert_eq(pthread_create(&threads[i], NULL, toggle_pmc, &toggles[i]), 0);
+		pthread_barrier_wait(&barrier);
+		racing = create_queue(t, ip, t->client, 4096);
+		for (unsigned int i = 0; i < 2; i++) {
+			igt_assert_eq(pthread_join(threads[i], NULL), 0);
+			igt_assert_eq(toggles[i].ret, 0);
+		}
+		/* Either request can win. A new queue observes the committed state. */
+		fresh = create_queue(t, ip, t->client, 4096);
+		expected = amd_pmc_queue_enable_value(t->client, fresh);
+		igt_assert(expected <= 1);
+		check_queue_pmc(t->client, existing, "after concurrent updates", expected);
+		check_queue_pmc(t->client, racing, "created during concurrent updates", expected);
+		while (t->num_queues > 1) {
+			struct pmc_queue *q = &t->queues[--t->num_queues];
+
+			amdgpu_userq_fini(q->device, &q->queue);
+		}
+	}
+	igt_assert_eq(pthread_barrier_destroy(&barrier), 0);
+}
+
+static void test_suspend_state(struct pmc_test *t)
+{
+	const struct amdgpu_ip_block_version *ip = compute_userq_ip(t);
+	struct amdgpu_userq *q = create_queue(t, ip, t->client, 4096);
+
+	for (unsigned int enable = 0; enable <= 1; enable++) {
+		igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, enable), 0);
+		check_queue_pmc(t->client, q, "before suspend", enable);
+		igt_system_suspend_autoresume(SUSPEND_STATE_S3, SUSPEND_TEST_DEVICES);
+		check_queue_pmc(t->client, q, "after resume", enable);
+		igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RESERVE), -EALREADY);
+	}
+	amdgpu_device_deinitialize(t->owner);
+	t->owner = NULL;
+	check_queue_pmc(t->client, q, "owner closed after resume", 0);
+}
+
+struct pmc_reset {
+	int fd;
+	ssize_t ret;
+	atomic_bool done;
+};
+
+static void *reset_gpu(void *data)
+{
+	struct pmc_reset *reset = data;
+	char buf[32];
+
+	reset->ret = read(reset->fd, buf, sizeof(buf));
+	atomic_store(&reset->done, true);
+	return NULL;
+}
+
+static void test_close_during_reset(struct pmc_test *t)
+{
+	const struct amdgpu_ip_block_version *ip = compute_userq_ip(t);
+	struct pmc_reset reset = {};
+	pthread_t thread;
+	int probe;
+
+	reset.fd = igt_debugfs_open(amdgpu_device_get_fd(t->client), "amdgpu_gpu_recover", O_RDONLY);
+	igt_require_f(reset.fd >= 0, "GPU recovery debugfs unavailable\n");
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), 0);
+	igt_assert_eq(pthread_create(&thread, NULL, reset_gpu, &reset), 0);
+	/* Wait for reset entry, rather than the notification after ASIC reset. */
+	do {
+		probe = amdgpu_profiler_set_pmc(t->owner, 1);
+	} while (!probe && !atomic_load(&reset.done));
+	amdgpu_device_deinitialize(t->owner);
+	t->owner = NULL;
+	igt_assert_eq(pthread_join(thread, NULL), 0);
+	close(reset.fd);
+	igt_assert(reset.ret > 0);
+	igt_assert(probe == 0 || probe == -EIO);
+	igt_require_f(probe == -EIO, "Recovery completed before owner close could overlap it\n");
+	/* VRAM loss may invalidate the observer's old GPUVM as well as its BOs. */
+	t->peer = open_device(amdgpu_device_get_fd(t->client), &t->major, &t->minor);
+	igt_assert_eq(amdgpu_profiler_reservation(t->peer, AMDGPU_PROFILER_RESERVE), 0);
+	check_queue_pmc(t->peer, create_queue(t, ip, t->peer, 4096),
+			"owner closed during recovery", 0);
+}
+
+static void test_reset_state(struct pmc_test *t)
+{
+	const struct amdgpu_ip_block_version *ip = compute_userq_ip(t);
+	char buf[32];
+
+	for (unsigned int enable = 0; enable <= 1; enable++) {
+		struct amdgpu_userq *q;
+		int recover = igt_debugfs_open(amdgpu_device_get_fd(t->client), "amdgpu_gpu_recover", O_RDONLY);
+
+		igt_require_f(recover >= 0, "GPU recovery debugfs unavailable\n");
+
+		igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, enable), 0);
+		igt_assert(read(recover, buf, sizeof(buf)) > 0);
+		close(recover);
+		igt_assert_eq(amdgpu_profiler_reservation(t->owner, AMDGPU_PROFILER_RESERVE), -EALREADY);
+		/* Reset can invalidate old queues if VRAM is lost; check a new queue. */
+		t->peer = open_device(amdgpu_device_get_fd(t->client), &t->major, &t->minor);
+		q = create_queue(t, ip, t->peer, 4096);
+		check_queue_pmc(t->peer, q, "created after reset", enable);
+		amdgpu_userq_fini(t->peer, q);
+		t->num_queues--;
+		amdgpu_device_deinitialize(t->peer);
+		t->peer = NULL;
+	}
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 0), 0);
+}
+
+static void test_unplug_owner(struct pmc_test *t)
+{
+	int sysfs, rescan, ret, scan_ret;
+
+	igt_require_f(igt_check_boolean_env_var("IGT_PROFILER_ALLOW_UNPLUG", false),
+		      "Set IGT_PROFILER_ALLOW_UNPLUG=1 on a disposable PCI test system\n");
+	sysfs = igt_sysfs_open(amdgpu_device_get_fd(t->owner));
+	igt_assert_fd(sysfs);
+	rescan = open("/sys/bus/pci/rescan", O_WRONLY);
+	igt_require_f(rescan >= 0 && igt_sysfs_has_attr(sysfs, "device/remove"),
+		      "Requires PCI remove and rescan\n");
+	igt_assert_eq(amdgpu_profiler_set_pmc(t->owner, 1), 0);
+	igt_assert(igt_sysfs_set(sysfs, "device/remove", "1"));
+	ret = amdgpu_profiler_set_pmc(t->owner, 0);
+	/* Close while unplugged, so drm_dev_enter() fails in file release. */
+	amdgpu_device_deinitialize(t->owner);
+	t->owner = NULL;
+	amdgpu_device_deinitialize(t->client);
+	t->client = NULL;
+	close(sysfs);
+	/* Restore PCI enumeration before checking any result. */
+	scan_ret = write(rescan, "1", 1);
+	close(rescan);
+	igt_assert_eq(scan_ret, 1);
+	igt_assert_eq(ret, -ENODEV);
+}
+
 static void cpf_init(struct pmc_test *t)
 {
 	struct amdgpu_userq *queue = create_queue(t, compute_userq_ip(t), t->client, 4096);
@@ -383,8 +698,28 @@ int igt_main()
 		  test_unprivileged, PMC },
 		{ "multi-client-queues", "Toggle PMC across two workload files and verify every queue and shader result.",
 		  test_multi_client_queues, PMC },
+		{ "preempted-queue-restore", "Restore PMC state on preempted GFX12 XNACK domains. "
+		  "Requires IGT_PMC_ALLOW_XNACK_TAINT=1; taints the test kernel.",
+		  test_preempted_queue_restore, PMC },
+		{ "release-keeps-pmc", "Release ownership without disabling PMC, then hand off and disable.",
+		  test_release_keeps_pmc, PMC },
+		{ "clear-keeps-pmc", "Clear ownership without disabling PMC, including newly created queues.",
+		  test_clear_keeps_pmc, PMC },
+		{ "concurrent-updates", "Race opposite PMC requests with queue creation and compare the final states.",
+		  test_concurrent_updates, PMC },
+		{ "contended-owner-close", "Race two reservations and verify PMC on a surviving queue as each file closes.",
+		  test_contended_owner_close, PMC },
+		{ "suspend-state", "Preserve PMC enable and reservation across device suspend and resume.",
+		  test_suspend_state, PMC },
+		{ "close-during-reset", "Close the PMC owner while recovery is in progress; new queues must be disabled.",
+		  test_close_during_reset, PMC },
+		{ "reset-state", "Check PMC inheritance on new queues after full GPU recovery.",
+		  test_reset_state, PMC },
 		{ "compute-queues", "Read the PMC enable bit on existing and new compute user queues "
 		  "across enable, disable and owner close.", test_compute_queues, PMC },
+		/* Last: the fixture's original DRM file is unplugged by this test. */
+		{ "unplug-owner", "Close an enabled PMC owner after PCI removal, then rescan; opt in with IGT_PROFILER_ALLOW_UNPLUG=1.",
+		  test_unplug_owner, PMC },
 	};
 	static struct pmc_test test;
 	struct pmc_test *t = &test;
-- 
2.50.1

