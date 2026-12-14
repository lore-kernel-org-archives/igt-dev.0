Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C437606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 09:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dTYk8waf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 134D310F3E6;
	Mon, 14 Dec 2026 09:27:49 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010059.outbound.protection.outlook.com [52.101.46.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E182E10F3E2
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 09:20:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UAOJv3D1QGI7+zIB7iMkWzE+qEgPicLiHjD2yl0aXbK/urXER+vWsALbDa7vxHTIb1FEYlPcAvsuYmfn4bEdfZZMW8HZE9JeSrabVBexGIhIOndRrZNsus72HZTAjxK8MrOBF72gjVj1vNSwz/kZG/5iGl1p8zemT13um3ZOlyz5WUF7MASA5YA8TxjnVa0qPH3vHcedJGOOtFTMHjcqdKA4ShARXMibQB9OplvD51YMrMtRyTFRjIXwu8iff1oet6xLI7GwTntVLc5snGUa9cT5LiDpuwAz2bdGI1kRn8DwequrSrJp126cwv+C3fP1MmrT3lR6CMWd5nqrhMHlTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aHh+GJI7AnU10Rp7NTzXHfVfvsmFIQhHzFicTwHmydw=;
 b=nhU+Onw590OTbiALP1k0s9E370aN3W4BhR9FzBuXE0MLQAnP+SV6AN5frptYw41v3n+Rlm3cFodXeZHOaRRgueYBr9ODoj/rbOE9e71Ja3khmkV3QU219/OjbrcI9Ab3LKtAhN/cTgFtTzSsxiKL22JeVyoMSPpkn7WFtPU4LNTayuqAf1T7GIiuL/mSlCm1+I2GqSF83UgG8bhcNBtaYBq6d3V5iiaRN+oOhIQe/vWD6Qt7hSOgWaWC3LWiXnY2rBhyl55g0+59IYFuWxW/FecNsI65fkCPi4VJ4hpxaEAnXCtqQmCldi6INthiLIcmSRk+5zdvrGKzHQSiC8mhDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aHh+GJI7AnU10Rp7NTzXHfVfvsmFIQhHzFicTwHmydw=;
 b=dTYk8wafWHNdOh5/BgM8500NVI/mp0Kaz9/Q2Uw4jO86Jgfo9hF8swWR4iG38xvCmcJEZK2ntY2JMjN88zAjpRnABRKLN/eHGzWVW7EzbtdbfBJ3v/DW5+ZVdBBd//Qk4oBxv4WhVuT6b75KZsQoNAxc853MpeXD6r6ZBGLD/1A=
Received: from DS7P222CA0023.NAMP222.PROD.OUTLOOK.COM (2603:10b6:8:2e::9) by
 CY8PR12MB7563.namprd12.prod.outlook.com (2603:10b6:930:96::19) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 14 Dec 2026 09:20:42 +0000
Received: from DS8PEPF000000E2.namprd05.prod.outlook.com
 (2603:10b6:8:2e:cafe::96) by DS7P222CA0023.outlook.office365.com
 (2603:10b6:8:2e::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:20:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS8PEPF000000E2.mail.protection.outlook.com (10.167.23.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:20:42 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 03:20:41 -0600
Received: from JesseDEV.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 03:20:40 -0600
From: Jesse Zhang <Jesse.Zhang@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Christian Koenig <christian.koenig@amd.com>,
 <James.Zhu@amd.com>, Jesse Zhang <Jesse.Zhang@amd.com>
Subject: [PATCH i-g-t 6/7] tests/amdgpu: cover PCS control,
 recovery and PMC coexistence
Date: Mon, 14 Dec 2026 17:19:25 +0800
Message-ID: <20261214092029.1179937-6-Jesse.Zhang@amd.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
References: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E2:EE_|CY8PR12MB7563:EE_
X-MS-Office365-Filtering-Correlation-Id: 4dbfb17d-56d9-4f74-b109-08df59c386b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261026130827099003|261026121527099003|261026140227099003|261028144727099003|261022115727099003|261026135527099003|261022113327099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261021135927099003|261021130227099003|261021133027099003|261102123227099003|261009221227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: ZwokwtDJcdKuEX3xk2BhEmXXoRUpieSj83OzJZMbnEGk4Puap+hR1yv+FxyTZIrGQQK7WJmUs0yKchOeNvd2o/ZaAlDPG3d3odNeawTxjRKS6Q7aP+fSPwJHjPX3DkCQFuUMO0JjcJptwtT5rk29gw8SR8ulmkNt7EILwp9TSga6b9eQtWwa/OeQEhEWDFQW+BxpqLiYxreH/MxvWePYmq2c7CG0wMn4V723PjPx1JrtSa4Tk2ZN+OaOsEsKKezzAcp+JcAimV4bbGMul5L97/Ua4fDUx6b0yM/22/u5HF7u9FkpXuZ9FboS3UOgZzLmA9kOEaSbHWmFLFSsskDLjTA7J5XsInDADmzIHGaZJPsk21IBrsHegL2MmSxuSUBu1SzU/nQPGjtivqgefGDOTNHXFLeabQ0W7OGf0S+jCtB1sAZiQLFFvFuZQDjx40cQjGvKPN+9GVz/FFaKXdnYl7UKzV21Q1GmrPTHQqBdjZ/IdCv5Cctu75aiTkgmiB27/sYrqJU//i/sAwjvjj2fN8jn67XOw1EL6X4JZiVEKR45SD4bD5nvoKDnv5AIFOVZ8FC0zl7NOpekbLylGYmW+kJSDj0Mgdn97sLAScbB6QSJQlbJQh/ldMgQV/JAC+roJYqC0LIFCmLp1larL4HgyBgJe9YrD+YJxGQDg5G0e8mthrqQDcNp1+6jOowx1rzzBw49YXT2ckeWQ5IQJHgr3Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261026130827099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022115727099003)(261026135527099003)(261022113327099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261021130227099003)(261021133027099003)(261102123227099003)(261009221227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1KtattynUQrxU0oSdp3TyWJ7rS5dcFQt8YmtmrhcqlRtWjPVjhzcTaiiHIf/7hNEB1SmJWF6C3XikgsqodbT5SaDFz7erjjQpOuCeIwSt4P5+K0nd0F/00h8XY7vicbaqJBkzsS8+ZBE3mDuTxCUmQ9Hbmgc9TWuy8KvpLiVL7d1y5y38Th6QaNRl+nALjoru01uGAzrSwuW0YRUUhBbqqccZ317FopXtIkdHEU1D2ux+b8WI3CYxGzKDVuYbsrAKwCcp9+0AdC/TUloW90Bz+OxodSLxKQKSd2xWcoVfYZvI690n6u6tGH0h1XFojquY40Ahi2gwRap3LMc5lwuvzpEeRbGq5nzXU0SZoa2Zke6wjK1RwbgPiWgkaXIIw4Ynun1fwtn287DlMvxQtFyoglopjwY0iqsSA2boQW7c8QfvXkoo0ArHjRJvBGBLFEp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:20:42.2911 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dbfb17d-56d9-4f74-b109-08df59c386b9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000E2.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7563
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

Validate interval bounds, format contention and primary-node access.
Check that suspend and reset stop sessions but preserve restartable
trace IDs, and that PMC toggles preserve host-trap sampling.

Cc: James Zhu <James.Zhu@amd.com>
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Christian Koenig <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
---
 tests/amdgpu/amd_pcs.c | 304 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 288 insertions(+), 16 deletions(-)

diff --git a/tests/amdgpu/amd_pcs.c b/tests/amdgpu/amd_pcs.c
index 421dcc5a9..dc01abb5f 100644
--- a/tests/amdgpu/amd_pcs.c
+++ b/tests/amdgpu/amd_pcs.c
@@ -5,8 +5,11 @@
 
 #include <amdgpu_drm.h>
 #include <amdgpu.h>
+#include <pthread.h>
 
 #include "igt.h"
+#include "igt_debugfs.h"
+#include "lib/amdgpu/amd_pmc.h"
 #include "lib/amdgpu/amd_PM4.h"
 #include "lib/amdgpu/amd_registers.h"
 #include "lib/amdgpu/amd_userq.h"
@@ -168,6 +171,164 @@ static void test_close_active_session(int fd, amdgpu_device_handle observer,
 	igt_assert_eq(amdgpu_pc_sampling_destroy(observer, id), 0);
 }
 
+static struct drm_amdgpu_pcs_sample_info require_method(struct drm_amdgpu_pcs_sample_info *formats,
+						     uint32_t count, uint32_t method)
+{
+	for (uint32_t i = 0; i < count; i++)
+		if (formats[i].method == method)
+			return formats[i];
+	igt_skip("PC sampling method %u unavailable\n", method);
+	return (struct drm_amdgpu_pcs_sample_info){};
+}
+
+struct pcs_create_request {
+	amdgpu_device_handle dev;
+	struct drm_amdgpu_pcs_sample_info info;
+	uint32_t id;
+	int ret;
+	pthread_barrier_t *barrier;
+};
+
+static void *create_at_barrier(void *arg)
+{
+	struct pcs_create_request *r = arg;
+
+	pthread_barrier_wait(r->barrier);
+	r->ret = amdgpu_pc_sampling_create(r->dev, &r->info, &r->id);
+	return NULL;
+}
+
+static void test_contended_format(int fd, amdgpu_device_handle observer,
+				  struct drm_amdgpu_pcs_sample_info info, uint32_t capacity)
+{
+	struct drm_amdgpu_pcs_sample_info *current;
+	bool in_use = false;
+	uint32_t count;
+
+	igt_require(info.interval_min <= info.interval_max / 2);
+	current = calloc(capacity, sizeof(*current));
+	igt_assert(current);
+	count = current_formats(observer, current, capacity);
+	for (uint32_t i = 0; i < count; i++)
+		if (current[i].method == info.method && current[i].interval)
+			in_use = true;
+	free(current);
+	igt_require_f(!in_use, "Sampling method already in use\n");
+
+	igt_fork(child, 1) {
+		pthread_barrier_t barrier;
+		struct pcs_create_request a = { .dev = open_client(fd), .barrier = &barrier };
+		struct pcs_create_request b = { .dev = open_client(fd), .barrier = &barrier };
+
+		igt_assert_eq(pthread_barrier_init(&barrier, NULL, 2), 0);
+		for (unsigned int i = 0; i < 32; i++) {
+			struct pcs_create_request *winner, *loser;
+			uint64_t other;
+			pthread_t thread;
+
+			a.info = b.info = info;
+			a.info.interval = info.interval_min;
+			b.info.interval = info.interval_min * 2;
+			igt_assert_eq(pthread_create(&thread, NULL, create_at_barrier, &b), 0);
+			create_at_barrier(&a);
+			igt_assert_eq(pthread_join(thread, NULL), 0);
+			igt_assert_f((!a.ret && b.ret == -EEXIST) || (!b.ret && a.ret == -EEXIST),
+				     "Round %u: CREATE returned %d and %d\n", i, a.ret, b.ret);
+			winner = a.ret ? &b : &a;
+			loser = a.ret ? &a : &b;
+			other = a.ret ? info.interval_min : info.interval_min * 2;
+			igt_assert_eq_u64(loser->info.interval, winner->info.interval);
+			igt_assert_eq_u32(loser->info.method, info.method);
+			igt_assert_eq_u32(loser->info.type, info.type);
+			igt_assert_eq(amdgpu_pc_sampling_create(loser->dev, &loser->info, &loser->id), 0);
+			igt_assert_neq_u32(loser->id, winner->id);
+			igt_assert_eq(amdgpu_pc_sampling_destroy(winner->dev, winner->id), 0);
+			winner->info.interval = other;
+			igt_assert_eq(amdgpu_pc_sampling_create(winner->dev, &winner->info, &winner->id),
+				      -EEXIST);
+			igt_assert_eq(amdgpu_pc_sampling_destroy(loser->dev, loser->id), 0);
+			winner->info.interval = other;
+			igt_assert_eq(amdgpu_pc_sampling_create(winner->dev, &winner->info, &winner->id), 0);
+			igt_assert_eq(amdgpu_pc_sampling_destroy(winner->dev, winner->id), 0);
+		}
+		igt_assert_eq(pthread_barrier_destroy(&barrier), 0);
+		amdgpu_device_deinitialize(b.dev);
+		amdgpu_device_deinitialize(a.dev);
+	}
+	igt_waitchildren();
+}
+
+static void test_intervals(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample_info info)
+{
+	uint64_t minimum = info.interval_min, maximum = info.interval_max;
+	uint32_t id;
+	int ret;
+
+	info.interval = 0;
+	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
+	info.interval = minimum - 1;
+	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
+	if (maximum != UINT64_MAX) {
+		info.interval = maximum + 1;
+		igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
+	}
+	if (info.flags & AMDGPU_PCS_FLAG_POWER_OF_2) {
+		info.interval = minimum + 1;
+		igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
+	}
+
+	for (uint64_t interval = minimum; ; ) {
+		info.interval = interval;
+		ret = amdgpu_pc_sampling_create(dev, &info, &id);
+		igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
+		igt_assert_eq(ret, 0);
+		igt_info("method %u: start/stop interval %" PRIu64 "\n", info.method, interval);
+		igt_assert_eq(amdgpu_pc_sampling_start(dev, id), 0);
+		igt_assert_eq(amdgpu_pc_sampling_stop(dev, id), 0);
+		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, id), 0);
+		if (interval == maximum)
+			break;
+		interval = (info.flags & AMDGPU_PCS_FLAG_POWER_OF_2) && interval <= maximum / 2 ?
+			interval * 2 : maximum;
+	}
+}
+
+static void test_recovery(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample_info info,
+			  bool suspend)
+{
+	uint32_t first, second;
+	int recover = -1, ret;
+	char buf[32];
+
+	if (!suspend) {
+		recover = igt_debugfs_open(amdgpu_device_get_fd(dev), "amdgpu_gpu_recover", O_RDONLY);
+		igt_require_f(recover >= 0, "GPU recovery debugfs unavailable\n");
+	}
+	info.interval = info.interval_min;
+	ret = amdgpu_pc_sampling_create(dev, &info, &first);
+	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &second), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, second), 0);
+	if (suspend)
+		igt_system_suspend_autoresume(SUSPEND_STATE_S3, SUSPEND_TEST_DEVICES);
+	else {
+		igt_assert(read(recover, buf, sizeof(buf)) > 0);
+		close(recover);
+	}
+	/* UAPI: sessions survive, but recovery stops every started session. */
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, first), -EALREADY);
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, second), -EALREADY);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, first), -EALREADY);
+	igt_assert_eq(amdgpu_pc_sampling_start(dev, second), 0);
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_stop(dev, second), 0);
+	igt_assert_eq(amdgpu_pc_sampling_destroy(dev, first), 0);
+	igt_assert_eq(amdgpu_pc_sampling_destroy(dev, second), 0);
+}
+
 /* One compute user queue mapping holds the IB, shader, L2 TBA and L2 TMA. */
 enum {
 	PCS_SHADER_OFFSET = 2048,
@@ -189,7 +350,8 @@ struct hosttrap_test {
 	struct amdgpu_userq queue;
 	amdgpu_device_handle peer;
 	uint32_t id, peer_id;
-	bool queue_ready, installed;
+	bool queue_ready, installed, pmc_owned, pmc_enabled, pmc_queue_ready;
+	struct amdgpu_userq pmc_queue;
 };
 
 static void submit_pcs_work(amdgpu_device_handle dev, struct amdgpu_userq *q)
@@ -241,7 +403,8 @@ static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgp
 }
 
 static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t major, uint32_t minor,
-				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t)
+				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t,
+				  bool with_pmc)
 {
 	struct drm_amdgpu_info_hw_ip gfx;
 	struct amdgpu_gpu_info gpu;
@@ -273,6 +436,19 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
 	t->peer = open_client(fd);
 	igt_assert_eq(amdgpu_pc_sampling_create(t->peer, &info, &t->peer_id), 0);
 
+	if (with_pmc) {
+		ret = amdgpu_profiler_reservation(dev, AMDGPU_PROFILER_RESERVE);
+		igt_require_f(ret != -EOPNOTSUPP && ret != -EPERM, "PMC reservation unavailable\n");
+		igt_assert_eq(ret, 0);
+		t->pmc_owned = true;
+		ret = amdgpu_profiler_set_pmc(dev, 1);
+		igt_require_f(ret != -EOPNOTSUPP, "PMC unavailable\n");
+		igt_assert_eq(ret, 0);
+		t->pmc_enabled = true;
+		amdgpu_userq_init(dev, &t->pmc_queue, ip, AMD_IP_COMPUTE, 4096);
+		t->pmc_queue_ready = true;
+		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), 1);
+	}
 	shader_size = prepare_hosttrap_work(dev, ip, t, mcpu, gc >> 16);
 	shader = q->cmd_mc + PCS_SHADER_OFFSET;
 	samples = (const void *)((uint8_t *)q->cmd_ptr + PCS_TMA_OFFSET);
@@ -281,6 +457,19 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
 	do {
 		submit_pcs_work(dev, q);
 	} while (!samples->count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
+	if (with_pmc) {
+		igt_assert_f(samples->count, "No PC samples while PMC is enabled\n");
+		for (unsigned int enable = 0; enable <= 1; enable++) {
+			igt_assert_eq(amdgpu_profiler_set_pmc(dev, enable), 0);
+			igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), enable);
+			count = samples->count;
+			igt_gettime(&start);
+			do {
+				submit_pcs_work(dev, q);
+			} while (samples->count == count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
+			igt_assert_f(samples->count > count, "PMC toggle stopped PC sampling\n");
+		}
+	}
 	igt_assert_eq(amdgpu_pc_sampling_start(t->peer, t->peer_id), 0);
 	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), 0);
 
@@ -302,6 +491,33 @@ static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t maj
 	} while (igt_nsec_elapsed(&start) < 100 * NSEC_PER_MSEC);
 	igt_assert_eq_u32(samples->count, count);
 	igt_assert_eq(amdgpu_pc_sampling_stop(t->peer, t->peer_id), 0);
+	if (with_pmc)
+		igt_assert_eq_u32(amd_pmc_queue_enable_value(dev, &t->pmc_queue), 1);
+}
+
+static void cleanup_hosttrap(int fd, amdgpu_device_handle dev, struct hosttrap_test *t)
+{
+	if (t->pmc_queue_ready)
+		amdgpu_userq_fini(dev, &t->pmc_queue);
+	if (t->pmc_owned) {
+		if (t->pmc_enabled)
+			igt_assert_eq(amdgpu_profiler_set_pmc(dev, 0), 0);
+		igt_assert_eq(amdgpu_profiler_reservation(dev, AMDGPU_PROFILER_RELEASE), 0);
+	}
+	if (t->peer_id)
+		igt_assert_eq(amdgpu_pc_sampling_destroy(t->peer, t->peer_id), 0);
+	if (t->peer)
+		amdgpu_device_deinitialize(t->peer);
+	if (t->id)
+		igt_assert_eq(amdgpu_pc_sampling_destroy(dev, t->id), 0);
+	if (t->installed) {
+		union drm_amdgpu_vm clear = { .in.op = AMDGPU_VM_OP_CLEAR_L2_TRAP };
+
+		igt_assert_eq(drmIoctl(fd, DRM_IOCTL_AMDGPU_VM, &clear), 0);
+	}
+	if (t->queue_ready)
+		amdgpu_userq_fini(dev, &t->queue);
+	*t = (struct hosttrap_test){};
 }
 
 int igt_main()
@@ -319,7 +535,32 @@ int igt_main()
 		igt_require(ret != -EINVAL && ret != -ENOTTY);
 		igt_assert_eq(ret, 0);
 		igt_require(version >= 2);
+	}
+
+	igt_describe("An authenticated primary file cannot query per-partition PC sampling.");
+	igt_subtest("primary-node-query") {
+		struct drm_amdgpu_profiler_args args = { .op = AMDGPU_PROFILER_OP_VERSION };
+		char *path = drmGetPrimaryDeviceNameFromFd(fd);
+		int primary, probe, query;
+
+		igt_require_f(path, "No primary node for the render device\n");
+		primary = open(path, O_RDWR | O_CLOEXEC);
+		free(path);
+		igt_require_f(primary >= 0, "Cannot open the corresponding primary node\n");
+		/* VERSION reaches the same DRM_AUTH ioctl without checking the node type. */
+		probe = drmCommandWriteRead(primary, DRM_AMDGPU_PROFILER, &args, sizeof(args));
+		args = (struct drm_amdgpu_profiler_args) {
+			.op = AMDGPU_PROFILER_OP_PCS,
+			.pcs.op = AMDGPU_PCS_OP_QUERY_CAPABILITIES,
+		};
+		query = drmCommandWriteRead(primary, DRM_AMDGPU_PROFILER, &args, sizeof(args));
+		close(primary);
+		igt_require_f(probe != -EACCES, "Primary file lacks DRM authentication\n");
+		igt_assert_eq(probe, 0);
+		igt_assert_eq(query, -EACCES);
+	}
 
+	igt_fixture() {
 		ret = amdgpu_pc_sampling_query_capabilities(dev, NULL, 0, AMDGPU_PCS_QUERY_TYPE_FULL,
 							    &count, NULL);
 		igt_require_f(ret != -EOPNOTSUPP && ret != -ENODEV, "PC sampling unavailable\n");
@@ -371,26 +612,57 @@ int igt_main()
 		test_close_active_session(fd, dev, *hosttrap, formats, count);
 	}
 
+	for (unsigned int i = 0; i < 2; i++) {
+		uint32_t id = i ? AMDGPU_PCS_METHOD_STOCHASTIC : AMDGPU_PCS_METHOD_HOSTTRAP;
+		const char *method = i ? "stochastic" : "hosttrap";
+
+		igt_describe("Race incompatible PCS formats and switch intervals after the last session is destroyed.");
+		igt_subtest_f("%s-contended-format", method)
+			test_contended_format(fd, dev, require_method(formats, count, id), count);
+
+		igt_fixture() {
+			peer = open_client(fd);
+		}
+		igt_describe("Exercise interval boundaries and every supported power-of-two interval.");
+		igt_subtest_f("%s-intervals", method)
+			test_intervals(peer, require_method(formats, count, id));
+		igt_fixture() {
+			amdgpu_device_deinitialize(peer);
+			peer = open_client(fd);
+		}
+		igt_describe("Suspend stops all sessions; their trace IDs can be restarted.");
+		igt_subtest_f("%s-suspend", method)
+			test_recovery(peer, require_method(formats, count, id), true);
+		igt_fixture() {
+			amdgpu_device_deinitialize(peer);
+			peer = open_client(fd);
+		}
+		igt_describe("Full GPU recovery stops all sessions; their trace IDs can be restarted.");
+		igt_subtest_f("%s-reset", method)
+			test_recovery(peer, require_method(formats, count, id), false);
+		igt_fixture() {
+			amdgpu_device_deinitialize(peer);
+		}
+	}
+
 	igt_describe("Check sampled PCs against a running shader and stop recording while a peer samples.");
 	igt_subtest("hosttrap-samples") {
 		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
-		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples);
+		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, false);
+	}
+	igt_fixture() {
+		cleanup_hosttrap(fd, dev, &samples);
+	}
+	igt_describe("Keep collecting valid host-trap PCs across PMC enable/disable, without changing the PMC gate on PCS stop.");
+	igt_subtest("pmc-hosttrap-samples") {
+		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
+		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples, true);
+	}
+	igt_fixture() {
+		cleanup_hosttrap(fd, dev, &samples);
 	}
 
 	igt_fixture() {
-		if (samples.peer_id)
-			igt_assert_eq(amdgpu_pc_sampling_destroy(samples.peer, samples.peer_id), 0);
-		if (samples.peer)
-			amdgpu_device_deinitialize(samples.peer);
-		if (samples.id)
-			igt_assert_eq(amdgpu_pc_sampling_destroy(dev, samples.id), 0);
-		if (samples.installed) {
-			union drm_amdgpu_vm clear = { .in.op = AMDGPU_VM_OP_CLEAR_L2_TRAP };
-
-			igt_assert_eq(drmIoctl(fd, DRM_IOCTL_AMDGPU_VM, &clear), 0);
-		}
-		if (samples.queue_ready)
-			amdgpu_userq_fini(dev, &samples.queue);
 		free(formats);
 		amdgpu_device_deinitialize(dev);
 		drm_close_driver(fd);
-- 
2.50.1

