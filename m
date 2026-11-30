Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB878606A32F
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:30:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tVYZ7pEc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A034810ED16;
	Mon, 30 Nov 2026 01:30:47 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010058.outbound.protection.outlook.com [52.101.85.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D76710E8E3
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 01:23:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YAOUdQUENMmjZG5D5epSvPmTAfc3M8XPX3tgmutagMQKeL6N1759FQ/i/gXV9lDuFl0p3cLx9fNRwDWLSuGzyVrxKMuLXxrkJozivvmxtGlus1w+Ig9Orij9w9Giv8KUOTKKOk4tAGBeVc8057V4SRKNndwByhr+9WndcYqUnlBjK5cnNGZ/Lu39rU6g+Vez29+LRB6Pi1lxL5vgeSKswwwuAEosotVnaoUHVtOjC17fJQogLOLbCq/SgeuSi1farncmlwbd7+1WkGDLf604BAM0sBR5pp7TWxqz0w4jr7yqoafiRRJ3EtqTtzdKL5Zh3mRj3eGI3NOoUiPTcU5UEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W80OibzC9Vq7DObakuNplaIfgE1lKdvGZQz0SmdCrvQ=;
 b=diOh8tKIHNGtXguSOKNx+edl3PiITMbsS3Y3NY4yl921i9A8RAr8P8rNMiNxI5cYrTzc7DOpP2mM9jRGDcYRkL9J+dKliE0YsYxXafzMiZ6u/Sp+bUFfBa4qo2Xsgerk+jkltBZwUXJK2HoYxgC7P3WddTBYhrTDr6COziNTM1F+OY00VzNiqaBF44Mw7MFGX99TgpENJixP/G61Gtd2CXj8dHy3QCYKHejFVE1K80W0hXOQ1K2saf85swgqLQyCIfkhLC6BZ6Teeq49ScSvqnEaB4hKLOEsqr7IE+LXvJ9IELh7eGGZFUXAouvrcoPuWpcQzee2pmZ+yUSSjwCjEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=amd.com; 
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W80OibzC9Vq7DObakuNplaIfgE1lKdvGZQz0SmdCrvQ=;
 b=tVYZ7pEcYs6WCVH8wfFjF2UlP3QP8rOwrVC2acNjMjpTfG5imNzWlY/DpzSeoWdqn7OcBYfQ1Hiy61uDQWcykEZNBTyezvqYQ8MrBDP1mQhMAT4d7N32t8bbzmhUoWfjiPbYFMkzkmEvtZfGdsYrGCIQR7Ikjm2KSarbnBY0CxY=
Received: from DS1P220CA0010.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:455::16) by
 DS4PR12MB9705.namprd12.prod.outlook.com (2603:10b6:8:277::17) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.10; Mon, 30 Nov 2026 01:23:11 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:8:455:cafe::9) by DS1P220CA0010.outlook.office365.com
 (2603:10b6:8:455::16) with Microsoft SMTP Server (version=TLS1_3,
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
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 19:23:08 -0600
Received: from AB350-desktop.amd.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 19:23:08 -0600
From: <vitaly.prosyak@amd.com>
To: <igt-dev@lists.freedesktop.org>
CC: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>, Jesse Zhang <jesse.zhang@amd.com>, "Claude
 Sonnet 5" <noreply@anthropic.com>
Subject: [PATCH 6/9] tests/amdgpu: document SDL fuzz coverage inline instead
 of a standalone review
Date: Sun, 29 Nov 2026 20:17:40 -0500
Message-ID: <20261130012256.65432-6-vitaly.prosyak@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130012256.65432-1-vitaly.prosyak@amd.com>
References: <20261130012256.65432-1-vitaly.prosyak@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|DS4PR12MB9705:EE_
X-MS-Office365-Filtering-Correlation-Id: 47acc6f6-d602-49d2-7897-08df4e807f7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|6123799006|6133799003|261009223027099003|261009221227099003|18002099003|22082099003|3023799007|5023799004|10067099003|11063799006|56012099006|261028144727099003|261102130727099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261022113327099003|261022075727099003|261026121527099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: wYwJHEMtA7zwQDv7266NmAB3IbNTxQgqat/ERtToPpJyw0x1oFgO2QJwXSaoVFd1p7Wnq5gtGCHaqGPiAiEqJQGbNlouIix5uV+dqgpwgciHyGgD3IVU69lqFDfyHdGPomiguWzf8mNIMVUuK2z1+KLYjLF0BUNxN0nsP+lmC6wlK1X+Jj9x62/ssyj12aO48jNnTnn7NJHUtlhA+nx3AxuHUGhiKcGwW92gD8LQIYGVLodc2kGhe9rnrpa9wjj34wE+WHVwyRKhoC9YozB3x2SJiPFIfuN+hx41/2dZ1swBiVkAxJ2drpaFCsnDds9pwfEv3m8uYEJgRvXOnshn0RK78ciFfVflRHzeAK3WHSZuz8KxuZUJoGdIbBcM8MjXsyNKuEC1o7RhY8GMm91jZzRXgpcwgCxXnVAciMnyh/Rdx1bXaqUp2XIARLe5fC/RSeQY+EPlwjLDnCJJ36v358Ejr6GJfvqJCvPsrC9JR+eZDL93wvkm2DI+V1e9fgjJZ61ppnuNXjkHlURF7Cs2+mA+7K72v7p7QEw3HujhsnJJ0Tcld9XL9Dz89BFWs5Sev2EpdHQR0ccA8PXgJn10aNtE+CSyldIYyseFXy1Nrm+ossk5WeOHYhtecdsS9Z4PYYz9QaUvEXrf1XkdIAs1rqICBGQ7ySBAUhfyHCZWUdAxGRNZ2JL0Y1oKiiJ2TeaYCG14WI0glnWYlihQW36KcA==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(6123799006)(6133799003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(3023799007)(5023799004)(10067099003)(11063799006)(56012099006)(261028144727099003)(261102130727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261022113327099003)(261022075727099003)(261026121527099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Zp8K4c7TfpYFK+kPHAReKwtvIUyShbmL/rI7RMUBzQzkGn3gKTr67kULGxT09o1mIwq+MvopvTzHohL5IG1a8UytWKA4zlmu54RzoZgFET1Rrpygs5gJexG1OGa8QFwsLAXvjtgQMg23vSdjgY/9QVhkA+F/Ksnh7KrxOtUfMRyc5V/rmo4Dt0Be2duaOlnI2pmzAiw2uD2W21ZNvMQO6xqmjvDPxECSDe7oeK5x9+f659y5QfQyivxyMCs2wbRZbrRomH7UwtXq5yv/jhoyQl8uRLXA/4OmdNaW68cvAmeLBPYhW63kDsHcCcxY1Sy1S34AUkOWdWvu6wZP2a9IHhx6F6V3eYlRNz6GliEnuNS3xDMlMXd/d1Yf9eDmKL/bsU0CSLPSPyQ5PmXUQnxD6a5Vc8CRVxuvc7GJTjm2T/8uviaoiUV3TH05pwj92nNh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:23:11.0765 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 47acc6f6-d602-49d2-7897-08df4e807f7c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9705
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

A per-ioctl SDL coverage review of amd_fuzzing.c, amd_fuzzing_kfd.c,
amd_fuzzing_sysfs.c and amd_fuzzing_debugfs.c was previously kept as a
standalone amd_fuzzing_sdl_coverage.md, disconnected from the code it
was describing and prone to going stale the way an earlier pass of it
did (it once claimed GEM_LIST_HANDLES/PROC_OPTIONS/UALINK_HANDLE were
covered when only the .md had actually been committed).

Fold that review into the files it documents instead, as comments at
the point they're relevant:

- amd_fuzzing.c gains a top-of-file summary of per-ioctl coverage
  status for the ioctls that don't already have a dedicated rationale
  comment, an expanded note on the AMDGPU_INFO query sweep (it wasn't
  actually exhaustive until the missing-IDs fix earlier in this
  series), two previously-undocumented gaps in the PROC_OPTIONS and
  UALINK_HANDLE fuzzing added earlier in this series (option-value
  boundaries and import/export payloads are deliberately untested),
  and a note on the known concurrent-userq-fuzzing GFX crash at its
  call site.
- amd_fuzzing_kfd.c gains a comment on the pattern-fuzz-only nature of
  its whole-struct fuzzing, ahead of the ioctl table.
- amd_fuzzing_debugfs.c's header gains the actual list of debugfs
  files it exercises, matching amd_fuzzing_sysfs.c's existing header.

amd_fuzzing_sysfs.c needed no changes: its existing per-entry comments
and risk/test_enabled fields already document the deliberately-disabled
read-only cases the review called out.

Cc: Christian König <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Jesse Zhang <jesse.zhang@amd.com>
Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 tests/amdgpu/amd_fuzzing.c         | 55 +++++++++++++++++++++++++++++-
 tests/amdgpu/amd_fuzzing_debugfs.c |  9 ++++-
 tests/amdgpu/amd_fuzzing_kfd.c     | 11 +++++-
 3 files changed, 72 insertions(+), 3 deletions(-)

diff --git a/tests/amdgpu/amd_fuzzing.c b/tests/amdgpu/amd_fuzzing.c
index 8baa7aa64..17b242644 100644
--- a/tests/amdgpu/amd_fuzzing.c
+++ b/tests/amdgpu/amd_fuzzing.c
@@ -3,6 +3,40 @@
  * Copyright 2024 Advanced Micro Devices, Inc.
  */
 
+/*
+ * SDL fuzz coverage summary for the KGD ioctls exercised in this file
+ * (reviewed against the kernel's amdgpu_drm.h; see individual subtests for
+ * the four ioctls with their own detailed rationale comments below:
+ * GEM_LIST_HANDLES, PROC_OPTIONS, UALINK_HANDLE, PROFILER, plus the
+ * AMDGPU_INFO query sweep):
+ *
+ * - GEM_CREATE: covered -- valid baseline plus invalid fields and boundary
+ *   sizes/domains/alignments.
+ * - GEM_MMAP, GEM_METADATA, GEM_WAIT_IDLE, GEM_OP, WAIT_FENCES, VM,
+ *   FENCE_TO_HANDLE, SCHED: covered with a partial field set each (not every
+ *   field of these ioctls is mutated).
+ * - CTX: covered, partial; the invalid-priority case is intentionally
+ *   disabled because the kernel normalizes out-of-range priorities instead
+ *   of rejecting them.
+ * - BO_LIST: covered with targeted structural cases (size/count,
+ *   create/destroy forms), not a general field sweep.
+ * - CS: covered with baseline arguments, but execution/resource state limits
+ *   how malformed the submitted command stream can be.
+ * - WAIT_CS: partial -- targeted very-large-timeout and IP-type cases kept
+ *   for known crash history, not a general field-fuzz table.
+ * - GEM_VA: covered, partial; broader coverage needs a stateful valid
+ *   context/BO setup.
+ * - GEM_USERPTR: targeted invalid-address and huge-size regression cases
+ *   only; no generic field-case table exists for it.
+ * - USERQ (CREATE/FREE): covered conditionally on AMDGPU_USERQ_ENABLED;
+ *   should report skip rather than silently compiling out when unavailable.
+ * - USERQ_SIGNAL, USERQ_WAIT: strong targeted pointer/count/boundary
+ *   coverage (see the USERQ_WAIT zero-count fix note on
+ *   amd_kgd_multi_ioctl_field_fuzzing for two pre-existing bugs found here).
+ * - GEM_CLOSE: targeted lifecycle coverage (double-close, use-after-close),
+ *   not general malformed-argument fuzzing.
+ */
+
 #include "lib/amdgpu/amd_memory.h"
 #include "lib/amdgpu/amd_gfx.h"
 #include "lib/amdgpu/amd_ip_blocks.h"
@@ -400,7 +434,9 @@ amd_kgd_multi_ioctl_field_fuzzing(int fd, amdgpu_device_handle amdgpu_dev)
 	 * verified against amdgpu_proc_options_ioctl(), which returns -EINVAL
 	 * for any op other than AMDGPU_PROC_OPTIONS_OP_KFD_SIGBUS_DELAY (the
 	 * only op defined so far) unconditionally, with no capability/hardware
-	 * preconditions.
+	 * preconditions. Option-value boundary cases (e.g. the kfd_sigbus_delay
+	 * disable sentinel 0xFFFFFFFF) are deliberately not fuzzed here: their
+	 * validity isn't fully understood yet.
 	 */
 	{
 		struct drm_amdgpu_proc_options base = {
@@ -423,6 +459,8 @@ amd_kgd_multi_ioctl_field_fuzzing(int fd, amdgpu_device_handle amdgpu_dev)
 	 * except UALink-capable accelerators), and only reaches the op switch
 	 * (-EINVAL for anything but EXPORT/IMPORT) when UALink is active.
 	 * ENOTTY covers kernels old enough not to register this ioctl at all.
+	 * Import/export payloads are not fuzzed here: they require active
+	 * UALink hardware, which this test does not assume.
 	 */
 	{
 		union drm_amdgpu_ualink_handle arg = {};
@@ -1670,6 +1708,13 @@ amd_boundary_fuzzing(int fd)
 	 * AMDGPU_INFO exhaustive query fuzzing: iterate through all known
 	 * query IDs and some invalid ones.  Each must either succeed or
 	 * fail gracefully -- never crash.
+	 *
+	 * This sweep used to not actually be exhaustive: an audit against every
+	 * AMDGPU_INFO_* ID in the kernel's amdgpu_drm.h found 7 of 27
+	 * non-RAS/non-codec IDs missing entirely (VCE_CLOCK_TABLE, NUM_HANDLES,
+	 * NUM_VRAM_CPU_PAGE_FAULTS, VRAM_LOST_COUNTER, MAX_IBS, GPUVM_FAULT,
+	 * UQ_FW_AREAS -- none deprecated). Runtime-verified once added: all 7
+	 * return cleanly (one EINVAL, the rest 0), no crash.
 	 */
 	{
 		static const uint32_t queries[] = {
@@ -2849,6 +2894,14 @@ amd_userq_run_write_negative_destroy_race(int fd, amdgpu_device_handle dev,
 	amd_test_userq_cleanup(fd, dev, &userq);
 }
 
+/*
+ * Known, unfixed issue: creating a real GFX user queue on a unified-interface
+ * kernel/GFX1200 ASIC hits an igt_assert_eq(r, 0) failure (actual -EINVAL) in
+ * user_queue_create() (lib/amdgpu/amd_ip_blocks.c). This is real user-queue
+ * hardware setup -- the same category of risk as the hardware-backed lifecycle
+ * coverage still missing from tests/amdgpu/amd_unified_fuzzing.c's
+ * USERQ_MODIFY subtest. Needs its own dedicated investigation; not fixed here.
+ */
 static void
 amd_userq_concurrent_fuzzing(int fd, amdgpu_device_handle dev,
 				    const bool userq_arr_cap[AMD_IP_MAX])
diff --git a/tests/amdgpu/amd_fuzzing_debugfs.c b/tests/amdgpu/amd_fuzzing_debugfs.c
index 9aa571dae..162056be9 100644
--- a/tests/amdgpu/amd_fuzzing_debugfs.c
+++ b/tests/amdgpu/amd_fuzzing_debugfs.c
@@ -4,7 +4,14 @@
  *
  * AMDGPU DebugFS Fuzzing Test
  *
- * Fuzz tests for AMDGPU debugfs interfaces (userspace -> kernel via debugfs)
+ * Fuzz tests for AMDGPU debugfs interfaces (userspace -> kernel via debugfs):
+ * amdgpu_dm_dcc_en, amdgpu_dm_disable_hpd, amdgpu_dm_dmcub_trace_event_en,
+ * amdgpu_dm_dmub_trace_mask, amdgpu_dm_dp_ignore_cable_id,
+ * amdgpu_dm_force_timing_sync, amdgpu_dm_visual_confirm,
+ * amdgpu_compute_sched_mask, amdgpu_sdma_sched_mask, amdgpu_smu_debug.
+ * Fixed generic/read-only/mask value cases against writable files; requires
+ * root and restores original values. This is debugfs coverage, not ioctl
+ * coverage -- see amd_fuzzing.c/amd_fuzzing_kfd.c for that.
  */
 
 #include <errno.h>
diff --git a/tests/amdgpu/amd_fuzzing_kfd.c b/tests/amdgpu/amd_fuzzing_kfd.c
index f2e43da7f..1ab066cfc 100644
--- a/tests/amdgpu/amd_fuzzing_kfd.c
+++ b/tests/amdgpu/amd_fuzzing_kfd.c
@@ -23,7 +23,16 @@
 #ifdef HAVE_KFD_IOCTL_H
 
 
-/* KFD IOCTLs to test */
+/*
+ * KFD IOCTLs to test. For every argument-taking request below, the whole
+ * struct is filled with six fixed patterns (zero, all-ones, DEADBEEF,
+ * high-bit, alternating) by test_kfd_ioctl() -- this is pattern fuzz
+ * (broad malformed-input testing), not semantic per-field fuzzing with a
+ * valid baseline and individually mutated fields. Requests with no valid
+ * lifecycle baseline established elsewhere in this file (queues, events,
+ * GPU memory allocations, DMA-BUFs, SVM ranges, etc.) only get this
+ * pattern-fuzz coverage, never a targeted semantic case.
+ */
 struct kfd_ioctl_test {
 	unsigned long request;
 	const char *name;
-- 
2.56.1

