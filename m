Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A21606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 07:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=L0me3gO7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD3CB10E5C5;
	Fri, 18 Dec 2026 07:59:06 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010044.outbound.protection.outlook.com
 [40.93.198.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DA5C10E5C5
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 07:57:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ukNpfQz/gaeTxjDFmIAtMkcVc/d63iphHp/Qi3aKfv8IRnpx+c5clGk93z0mkFoIY43RSfhI6vH8UEK9+nFIsv3g84RaQ7csOG5JMvEq6mFws2XDyIPD5Sg8JP5TZKctsoAQfdXBXo5KjIxoiK8pJ7FaPlC1PijXF0VBJilTRX2FpEbedX2OntnEeDOCEzs7fv9DD76wq872OiMQY4rmqiJD6fT302tcfCB7hmONS+1rIqK2adxG3zTA/mJ21N9foY1Af/pl8jBg/eyCeOgnTULI2cwZ+WhkhQbXm2PZHU7QZNNEQIOEG4sfeny6z1cUD25imrXSAdwMOoU142kk2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cGaJQvezvsaqY27p8wzanse5wK3Hw4cYvRLKYgq/BwE=;
 b=vlR/xnHqjsXU1YYMRLmGWekqiwDEmlLlNNXUWn1iT01qB0ZrgVu/oTImlFxaAbZU5U6BXU4/02Ot1vXgP2pzJ5gs7WQlsIF0bJ3aYxWQDPHV/BkJd+RAL3euc5d6EEmuehtwm4uvuqNhOYrd0fXuz9cwma0Lw4I2f8d5lGzKXZA7W/AfqVf42ibabKRCECQN8brckn+o7RbNz/8cG6ASfExyFnKd0owWemekG38qFDKH6XYptJ5Wojq+aY/SRb68ZCGxErW0J4LI71GeBjYyybcr/C86yEafEU7UJtc0N2aHFkIkh4rxFWHNbjrfrCKmMRV4qLSppHlTyKmYckmRcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cGaJQvezvsaqY27p8wzanse5wK3Hw4cYvRLKYgq/BwE=;
 b=L0me3gO7eq6exG3vgN6rpFN3IiUY1c9ynWSxLlscl+/I/8K+qPHdgkLBMLVtkEgritek6melxZZSktqIZpvxae106ySwbVEKUHmpqoe+la/8X0lzHPvBkeCVt8spsdf2f2U0eAlw8wjVFQ1MymXP9o9nx4isOWTvElRCdBvsWu8=
Received: from MN2PR18CA0006.namprd18.prod.outlook.com (2603:10b6:208:23c::11)
 by SA3PR12MB8762.namprd12.prod.outlook.com (2603:10b6:806:31f::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 07:57:49 +0000
Received: from BL6PEPF0006C3DB.namprd02.prod.outlook.com
 (2603:10b6:208:23c:cafe::9e) by MN2PR18CA0006.outlook.office365.com
 (2603:10b6:208:23c::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 07:57:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BL6PEPF0006C3DB.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 07:57:49 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 01:57:48 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Thu, 17 Dec
 2026 23:57:48 -0800
Received: from ko-test.amd.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 01:57:47 -0600
From: Alan Liu <haoping.liu@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: <harry.wentland@amd.com>, <alex.hung@amd.com>, Alan Liu
 <haoping.liu@amd.com>
Subject: [PATCH i-g-t] tests/amdgpu: add amd_dm_commit_order test
Date: Fri, 18 Dec 2026 08:59:54 +0800
Message-ID: <20261218005954.4724-1-haoping.liu@amd.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DB:EE_|SA3PR12MB8762:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e65e8f7-9d25-401e-d3e7-08df5cdc9c26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: rhwyXzEtTTmGsyV+b73I6QYS+adI7GtLbiwwX5RtwDFwTy9Kzm3WoU3HpvFeIBv7kLXg2oHxT9EVoJ17sABu8EwGR42qNKYeCwd+bjZZTe/+TwuyLwM66gAok/2Tl0iv+uQJ3/VYepjjMblA+SptciDtbCG6qrFbiySP+a2ymKVj9es0JCBKjlv7RCKZ/sn6QVV/9ws+l2qywMw/HNBlvCVYbu7pnHGB3zUcdwrcnQo0VIgOvQKQIhEVNkDGDWI3fOkWP8dCMvCCvVAjDYJrWJfnuTHGpmN0mC5E7ndwAu3NVNg/jOOLSYk2bA5mGnevZBdFQTgbLbIHcxlhy/Aru5JGQ9He6IYV/p0GUz0jkXTo1N04NADPrpaK4JYrzOzeTwihBQvqm+eISktSi4HcpaDSvmLTLq8Q09QLzL5m4SUjDreoyY6OUCc2riThiX2g0cZaK3ms3CbU1vGPbIV1oAqKzXl0T3LQXezqbNQyBUCYwHw8h1dvQ7lO66BPAfXVsc7qQrf5/CNbuwVwmDk7yLs0GFY5xTEcerP7K9p/HdhY2UyLD2CSkp5iJRkRhq3LrJMZV9ZAANIUTcpZWD98fDLJS9qFQD2VnXqR1wkREzjFCm3y8LFn5or6kzfSJIBhrkHbs6R3Cud0c8xu7h0nfpG0ZtuZVWTPxYDlfkgU3RkCIzAthJ1Pg9xqnde7rHgEEtrSnT+j70FEuC9yAQ84og==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lQ1tnfdF+S7gryZcnp4uxHqMrUYHPI0WGGIEboer559YC6SE0HCRcDHEugIycuPAdvbV91heEuzE7Rkq/jJo5/hc53aD8BDXVPKbk6Gh0LpwDeXD1sgj9g7lgpFXk1f9YKAZ46AC21BWcMztJNkYCtbgsy+nX6KytoPPyL927JbHoNc1EGxU7oseRDobrl/FwH7XRIqtPkwGQdfe/v/fSJk9LV+8Apt4axet9KwiyjwudOGaHLYHtH53ZuyUmkYeYCxVUbCMJwzIg2fx1Li72FsIuXQTQ02ssbh/mLp+PZRtjQ3Ot3X0XHrRenvS0XgIHtEpupvMGfbEWTuEBOiGobJ5VbCsh8S4B+zuppt3Jp5M/x3cJ0eqksqUMWTpCyqOL6USNv5eSE336Wj0jwnViqKtHLjNp3A5acwk2C9dlxFwoIo6GAB0Lrd1b97ihMCr
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:57:49.1792 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e65e8f7-9d25-401e-d3e7-08df5cdc9c26
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3DB.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8762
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_dm keeps a single global DC context in a DRM private object. A
FULL update (plane add/remove, resize, format change, modeset) replaces
that context, so FULL commits on different CRTCs must reach DC in commit
order, and a FULL commit on one CRTC must not disturb FAST updates on
another CRTC.

Add a test that drives two outputs with independent nonblocking atomic
commits, the way a compositor does. Output A toggles an overlay plane
every frame (FULL update); output B does one of the following:

  full-vs-fast    : primary flips only (FAST update)
  full-vs-full    : primary flips plus its own overlay toggle (FULL)
  full-vs-modeset : ACTIVE off/on every 0.5 s (modeset)

Each subtest checks that:
  - no commit returns -EBUSY or any other error
  - every commit completes, with its flip event within 1 s
  - every captured pipe CRC matches one of the reference frames for
    that output, i.e. no CRTC scans out a state that was never committed
  - in full-vs-fast, B keeps at least half of its flip rate when A runs

If the driver serializes FULL updates by pulling every CRTC into a
non-modeset commit, all three subtests fail: commits on A return -EBUSY
and drm_atomic_check_only() warns "adding CRTC not allowed without
modesets".

The test is skipped when fewer than two connected outputs on distinct
CRTCs, or no free overlay plane, are available.

Signed-off-by: Alan Liu <haoping.liu@amd.com>
---
 tests/amdgpu/amd_dm_commit_order.c | 473 +++++++++++++++++++++++++++++
 tests/amdgpu/meson.build           |   1 +
 2 files changed, 474 insertions(+)
 create mode 100644 tests/amdgpu/amd_dm_commit_order.c

diff --git a/tests/amdgpu/amd_dm_commit_order.c b/tests/amdgpu/amd_dm_commit_order.c
new file mode 100644
index 000000000..73e71e415
--- /dev/null
+++ b/tests/amdgpu/amd_dm_commit_order.c
@@ -0,0 +1,473 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Advanced Micro Devices, Inc.
+ */
+
+/*
+ * amd_dm_commit_order: concurrent nonblocking atomic commits on two CRTCs.
+ *
+ * amdgpu_dm keeps one global DC context in a DRM private object. A FULL update
+ * (plane add/remove, resize, format change, modeset, ...) swaps that context,
+ * so two FULL commits on different CRTCs must reach DC in commit order, and a
+ * FULL commit on one CRTC must not disturb FAST updates on another.
+ *
+ * Each subtest drives two outputs with independent nonblocking commits
+ * (no ALLOW_MODESET unless stated), the way a compositor does, and checks:
+ *   - no -EBUSY and no other commit errors
+ *   - every commit completes (flip event within 1 s, no 10 s dependency timeouts)
+ *   - every captured pipe CRC matches one of the reference frames for that
+ *     output, i.e. no CRTC ever scans out a configuration that was never
+ *     committed (stale DC context, wrong pipe assignment, torn update)
+ *
+ * Output A toggles an overlay plane every frame (FULL update).
+ * Output B does, depending on the subtest:
+ *   full-vs-fast    : primary flips only (FAST update)
+ *   full-vs-full    : primary flips + its own overlay toggle (FULL update)
+ *   full-vs-modeset : ACTIVE off/on every 0.5 s (modeset)
+ */
+
+#include <poll.h>
+#include "igt.h"
+
+#define OV_SIZE		256
+#define OV_POS		100
+#define RUN_SECS	10.0
+#define CRC_SKIP	2
+#define LAT_MAX_MS	1000.0
+
+enum kind { K_NONE, K_FAST, K_FULL, K_MODESET };
+
+struct out {
+	igt_output_t *output;
+	igt_crtc_t *crtc;
+	uint32_t crtc_id;
+	igt_plane_t *primary, *overlay;
+	struct igt_fb fb[2], ovfb;
+	igt_crc_t ref[2][2];		/* [primary fb][overlay on] */
+	bool ref_valid[2][2];
+	igt_pipe_crc_t *crc;
+	int crc_skip;
+	int cur, ov_on, active, pending;
+	unsigned long ok, ebusy, eother, events, crcs, crc_bad;
+	double t_submit, lat_max_ms;
+};
+
+typedef struct {
+	int fd;
+	igt_display_t display;
+	struct out out[2];
+} data_t;
+
+static double now(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec + ts.tv_nsec / 1e9;
+}
+
+static igt_plane_t *find_overlay(igt_crtc_t *crtc, uint32_t exclude)
+{
+	for (int i = 0; i < crtc->n_planes; i++) {
+		igt_plane_t *p = &crtc->planes[i];
+
+		if (p->type == DRM_PLANE_TYPE_OVERLAY &&
+		    p->drm_plane->plane_id != exclude)
+			return p;
+	}
+	return NULL;
+}
+
+static void add_plane(drmModeAtomicReq *req, igt_plane_t *p, uint32_t crtc_id,
+		      struct igt_fb *fb, int x, int y)
+{
+	uint32_t id = p->drm_plane->plane_id;
+
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_FB_ID], fb ? fb->fb_id : 0);
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_CRTC_ID], fb ? crtc_id : 0);
+	if (!fb)
+		return;
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_SRC_X], 0);
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_SRC_Y], 0);
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_SRC_W], (uint64_t)fb->width << 16);
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_SRC_H], (uint64_t)fb->height << 16);
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_CRTC_X], x);
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_CRTC_Y], y);
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_CRTC_W], fb->width);
+	drmModeAtomicAddProperty(req, id, p->props[IGT_PLANE_CRTC_H], fb->height);
+}
+
+static void set_state(struct out *o, int fb, int ov)
+{
+	igt_plane_set_fb(o->primary, &o->fb[fb]);
+	if (!o->overlay)
+		return;
+	igt_plane_set_fb(o->overlay, ov ? &o->ovfb : NULL);
+	if (ov)
+		igt_plane_set_position(o->overlay, OV_POS, OV_POS);
+}
+
+/* Blocking commits through igt to record the CRC of every frame we may show. */
+static void collect_refs(data_t *d, struct out *o, bool with_ov)
+{
+	igt_pipe_crc_t *crc = igt_pipe_crc_new(d->fd, o->crtc->crtc_index,
+					       IGT_PIPE_CRC_SOURCE_AUTO);
+
+	for (int f = 0; f < 2; f++) {
+		for (int v = 0; v <= (with_ov ? 1 : 0); v++) {
+			set_state(o, f, v);
+			igt_display_commit2(&d->display, COMMIT_ATOMIC);
+			igt_pipe_crc_collect_crc(crc, &o->ref[f][v]);
+			o->ref_valid[f][v] = true;
+		}
+	}
+	igt_pipe_crc_free(crc);
+	set_state(o, 0, 0);
+	igt_display_commit2(&d->display, COMMIT_ATOMIC);
+}
+
+static void cleanup(data_t *d);
+
+static void setup(data_t *d, bool b_overlay, bool b_crc)
+{
+	igt_display_t *display = &d->display;
+	igt_output_t *output;
+	igt_crtc_t *crtc;
+	uint32_t used = 0;
+	int n = 0;
+
+	/* A failed subtest skips its cleanup; release what it left behind. */
+	cleanup(d);
+	memset(d->out, 0, sizeof(d->out));
+	igt_display_reset(display);
+
+	for_each_connected_output(display, output) {
+		if (n == 2)
+			break;
+		for_each_crtc(display, crtc) {
+			if (used & (1u << crtc->crtc_index))
+				continue;
+			if (!igt_crtc_connector_valid(crtc, output))
+				continue;
+			d->out[n].output = output;
+			d->out[n].crtc = crtc;
+			used |= 1u << crtc->crtc_index;
+			n++;
+			break;
+		}
+	}
+	igt_require_f(n == 2, "needs two connected outputs on distinct CRTCs\n");
+
+	for (int k = 0; k < 2; k++) {
+		struct out *o = &d->out[k];
+		igt_crtc_t *p = o->crtc;
+		drmModeModeInfo *mode;
+
+		igt_output_set_crtc(o->output, p);
+		mode = igt_output_get_mode(o->output);
+		o->crtc_id = p->crtc_id;
+		o->primary = igt_output_get_plane_type(o->output, DRM_PLANE_TYPE_PRIMARY);
+		if (k == 0 || b_overlay) {
+			uint32_t exclude = k ? d->out[0].overlay->drm_plane->plane_id : 0;
+
+			o->overlay = find_overlay(p, exclude);
+			igt_require_f(o->overlay, "no free overlay plane for %s\n",
+				      o->output->name);
+		}
+
+		igt_create_color_fb(d->fd, mode->hdisplay, mode->vdisplay, DRM_FORMAT_XRGB8888,
+				    DRM_FORMAT_MOD_LINEAR, k ? 0.2 : 0.5, 0.2, k ? 0.5 : 0.2,
+				    &o->fb[0]);
+		igt_create_color_fb(d->fd, mode->hdisplay, mode->vdisplay, DRM_FORMAT_XRGB8888,
+				    DRM_FORMAT_MOD_LINEAR, 0.2, 0.5, 0.2, &o->fb[1]);
+		if (o->overlay)
+			igt_create_color_fb(d->fd, OV_SIZE, OV_SIZE, DRM_FORMAT_XRGB8888,
+					    DRM_FORMAT_MOD_LINEAR, 0.9, 0.9, 0.9, &o->ovfb);
+		set_state(o, 0, 0);
+	}
+	igt_display_commit2(display, COMMIT_ATOMIC);
+
+	collect_refs(d, &d->out[0], true);
+	if (b_crc)
+		collect_refs(d, &d->out[1], b_overlay);
+
+	for (int k = 0; k < 2; k++) {
+		struct out *o = &d->out[k];
+
+		o->active = 1;
+		if (k == 1 && !b_crc)
+			continue;
+		o->crc = igt_pipe_crc_new_nonblock(d->fd, o->crtc->crtc_index,
+						   IGT_PIPE_CRC_SOURCE_AUTO);
+		igt_pipe_crc_start(o->crc);
+		o->crc_skip = CRC_SKIP;
+	}
+	igt_info("A: %s crtc %s overlay %u | B: %s crtc %s overlay %u\n",
+		 d->out[0].output->name, igt_crtc_name(d->out[0].crtc),
+		 d->out[0].overlay->drm_plane->plane_id,
+		 d->out[1].output->name, igt_crtc_name(d->out[1].crtc),
+		 d->out[1].overlay ? d->out[1].overlay->drm_plane->plane_id : 0);
+}
+
+/* Safe to call more than once, and on outputs that were never set up. */
+static void cleanup(data_t *d)
+{
+	for (int k = 0; k < 2; k++) {
+		struct out *o = &d->out[k];
+
+		if (o->crc) {
+			igt_pipe_crc_stop(o->crc);
+			igt_pipe_crc_free(o->crc);
+			o->crc = NULL;
+		}
+	}
+	igt_display_reset(&d->display);
+	igt_display_commit2(&d->display, COMMIT_ATOMIC);
+	for (int k = 0; k < 2; k++) {
+		struct out *o = &d->out[k];
+
+		igt_remove_fb(d->fd, &o->fb[0]);
+		igt_remove_fb(d->fd, &o->fb[1]);
+		igt_remove_fb(d->fd, &o->ovfb);
+		memset(o->fb, 0, sizeof(o->fb));
+		memset(&o->ovfb, 0, sizeof(o->ovfb));
+	}
+}
+
+static void reset_counters(struct out *o)
+{
+	o->ok = 0;
+	o->ebusy = 0;
+	o->eother = 0;
+	o->events = 0;
+	o->crcs = 0;
+	o->crc_bad = 0;
+	o->lat_max_ms = 0;
+}
+
+static void flip_handler(int fd, unsigned int seq, unsigned int sec, unsigned int usec,
+			 unsigned int crtc_id, void *data)
+{
+	struct out *o = data;
+	double ms;
+
+	if (!o || crtc_id != o->crtc_id)
+		return;
+	ms = (now() - o->t_submit) * 1000;
+	if (ms > o->lat_max_ms)
+		o->lat_max_ms = ms;
+	o->events++;
+	o->pending = 0;
+}
+
+static void submit(data_t *d, struct out *o, enum kind kind)
+{
+	drmModeAtomicReq *req = drmModeAtomicAlloc();
+	uint32_t flags = DRM_MODE_ATOMIC_NONBLOCK | DRM_MODE_PAGE_FLIP_EVENT;
+	int next = o->cur ^ 1;
+	double t0;
+	int ret;
+
+	if (kind == K_MODESET) {
+		drmModeAtomicAddProperty(req, o->crtc_id, o->crtc->props[IGT_CRTC_ACTIVE],
+					 !o->active);
+		flags |= DRM_MODE_ATOMIC_ALLOW_MODESET;
+	} else {
+		add_plane(req, o->primary, o->crtc_id, &o->fb[next], 0, 0);
+		if (kind == K_FULL)
+			add_plane(req, o->overlay, o->crtc_id, o->ov_on ? NULL : &o->ovfb,
+				  OV_POS, OV_POS);
+	}
+
+	t0 = now();
+	ret = drmModeAtomicCommit(d->fd, req, flags, o);
+	drmModeAtomicFree(req);
+
+	if (!ret) {
+		o->ok++;
+		o->pending = 1;
+		o->t_submit = t0;
+		if (kind == K_MODESET) {
+			o->active ^= 1;
+		} else {
+			o->cur = next;
+			if (kind == K_FULL)
+				o->ov_on ^= 1;
+		}
+	} else if (errno == EBUSY) {
+		o->ebusy++;
+	} else if (o->eother++ < 5) {
+		igt_warn("%s: commit failed: %s\n", o->output->name, strerror(errno));
+	}
+}
+
+static bool crc_known(struct out *o, const igt_crc_t *c)
+{
+	int idx;
+
+	for (int f = 0; f < 2; f++)
+		for (int v = 0; v < 2; v++)
+			if (o->ref_valid[f][v] && !igt_find_crc_mismatch(&o->ref[f][v], c, &idx))
+				return true;
+	return false;
+}
+
+static void drain_crc(struct out *o)
+{
+	igt_crc_t *crcs = NULL;
+	int n;
+
+	if (!o->crc)
+		return;
+	n = igt_pipe_crc_get_crcs(o->crc, 32, &crcs);
+	for (int i = 0; i < n; i++) {
+		if (o->crc_skip > 0) {
+			o->crc_skip--;
+			continue;
+		}
+		o->crcs++;
+		if (!crc_known(o, &crcs[i]) && o->crc_bad++ < 5) {
+			char *s = igt_crc_to_string(&crcs[i]);
+
+			igt_warn("%s: unexpected CRC %s (frame %u)\n", o->output->name, s,
+				 crcs[i].frame);
+			free(s);
+		}
+	}
+	free(crcs);
+}
+
+static void run(data_t *d, enum kind a_kind, enum kind b_kind, double secs)
+{
+	drmEventContext ev = { .version = 3, .page_flip_handler2 = flip_handler };
+	struct out *a = &d->out[0], *b = &d->out[1];
+	double end = now() + secs, next_modeset = 0;
+
+	reset_counters(a);
+	reset_counters(b);
+
+	while (now() < end) {
+		struct pollfd pfd = { .fd = d->fd, .events = POLLIN };
+
+		if (a_kind != K_NONE && !a->pending)
+			submit(d, a, a_kind);
+		if (b_kind != K_NONE && !b->pending &&
+		    (b_kind != K_MODESET || now() >= next_modeset)) {
+			submit(d, b, b_kind);
+			next_modeset = now() + 0.5;
+		}
+		if (poll(&pfd, 1, 2) > 0)
+			drmHandleEvent(d->fd, &ev);
+		drain_crc(a);
+		drain_crc(b);
+	}
+
+	/* Let the last commits complete, and leave B enabled. */
+	for (int i = 0; i < 100; i++) {
+		struct pollfd pfd = { .fd = d->fd, .events = POLLIN };
+
+		if (!a->pending && !b->pending) {
+			if (b_kind != K_MODESET || b->active)
+				break;
+			submit(d, b, K_MODESET);
+		}
+		if (poll(&pfd, 1, 20) > 0)
+			drmHandleEvent(d->fd, &ev);
+	}
+	igt_assert_f(!a->pending && !b->pending, "commits still pending after drain\n");
+}
+
+static void report_and_check(struct out *o, const char *tag, double secs,
+			     unsigned long min_events)
+{
+	igt_info("%s %s: ok %lu ebusy %lu err %lu events %lu (%.1f/s) lat_max %.1f ms crc %lu bad %lu\n",
+		 tag, o->output->name, o->ok, o->ebusy, o->eother, o->events,
+		 o->events / secs, o->lat_max_ms, o->crcs, o->crc_bad);
+
+	igt_assert_f(o->ebusy == 0, "%s: %lu commits returned -EBUSY\n", tag, o->ebusy);
+	igt_assert_f(o->eother == 0, "%s: %lu commits failed\n", tag, o->eother);
+	igt_assert_f(o->events >= min_events, "%s: only %lu completed commits\n", tag, o->events);
+	igt_assert_f(o->lat_max_ms < LAT_MAX_MS, "%s: commit took %.0f ms\n", tag, o->lat_max_ms);
+	igt_assert_f(o->crc_bad == 0, "%s: %lu frames matched no committed state\n",
+		     tag, o->crc_bad);
+	if (o->crc)
+		igt_assert_f(o->crcs > 0, "%s: no CRCs captured\n", tag);
+}
+
+static void test_full_vs_fast(data_t *d)
+{
+	struct out *b = &d->out[1];
+	double b_alone;
+
+	setup(d, false, true);
+
+	/* B alone, as a baseline for its flip rate. */
+	run(d, K_NONE, K_FAST, 3.0);
+	b_alone = b->events / 3.0;
+
+	run(d, K_FULL, K_FAST, RUN_SECS);
+	report_and_check(&d->out[0], "A(full)", RUN_SECS, RUN_SECS * 10);
+	report_and_check(b, "B(fast)", RUN_SECS, RUN_SECS * 10);
+
+	/*
+	 * FULL updates on A cost B some frames (shared DC programming), but B
+	 * must never be serialized behind A's flips.
+	 */
+	igt_info("B alone %.1f/s, with A %.1f/s\n", b_alone, b->events / RUN_SECS);
+	igt_assert_f(b->events / RUN_SECS >= 0.5 * b_alone,
+		     "B throttled by A: %.1f/s vs %.1f/s alone\n", b->events / RUN_SECS, b_alone);
+
+	cleanup(d);
+}
+
+static void test_full_vs_full(data_t *d)
+{
+	setup(d, true, true);
+	run(d, K_FULL, K_FULL, RUN_SECS);
+	report_and_check(&d->out[0], "A(full)", RUN_SECS, RUN_SECS * 10);
+	report_and_check(&d->out[1], "B(full)", RUN_SECS, RUN_SECS * 10);
+	cleanup(d);
+}
+
+static void test_full_vs_modeset(data_t *d)
+{
+	setup(d, false, false);
+	run(d, K_FULL, K_MODESET, RUN_SECS);
+	report_and_check(&d->out[0], "A(full)", RUN_SECS, RUN_SECS * 5);
+	report_and_check(&d->out[1], "B(modeset)", RUN_SECS, RUN_SECS);
+	cleanup(d);
+}
+
+IGT_TEST_DESCRIPTION("Concurrent nonblocking FULL/FAST/modeset commits on two CRTCs "
+		     "must complete without -EBUSY and only ever scan out committed states");
+int igt_main()
+{
+	data_t data = {};
+
+	igt_skip_on_simulation();
+
+	igt_fixture() {
+		data.fd = drm_open_driver_master(DRIVER_AMDGPU);
+		kmstest_set_vt_graphics_mode();
+		igt_display_require(&data.display, data.fd);
+		igt_require(data.display.is_atomic);
+		igt_display_require_output(&data.display);
+	}
+
+	igt_describe("A toggles an overlay (FULL) while B flips its primary (FAST)");
+	igt_subtest("full-vs-fast")
+		test_full_vs_fast(&data);
+
+	igt_describe("A and B both toggle their own overlay (FULL) every frame");
+	igt_subtest("full-vs-full")
+		test_full_vs_full(&data);
+
+	igt_describe("A toggles an overlay (FULL) while B is switched off and on (modeset)");
+	igt_subtest("full-vs-modeset")
+		test_full_vs_modeset(&data);
+
+	igt_fixture() {
+		igt_display_fini(&data.display);
+		drm_close_driver(data.fd);
+	}
+}
diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
index fe6e962d1..e61a33fa6 100644
--- a/tests/amdgpu/meson.build
+++ b/tests/amdgpu/meson.build
@@ -57,6 +57,7 @@ if libdrm_amdgpu.found()
 			  'amd_remote_mem',
 			  'amd_userptr_invalidation',
 			  'amd_close_race',
+			  'amd_dm_commit_order',
 			  'amd_mes_reset',
 			  'amd_spm',
 			]
-- 
2.54.0

