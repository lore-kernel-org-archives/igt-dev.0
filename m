Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC0F606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 14:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=myrYr49F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA36510FA2E;
	Tue,  8 Dec 2026 14:37:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3014D10E76C
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 14:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796740449; x=1828276449;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=h44nLxaNHAJM9A6RtD5qAJ9zpXl9B8NhitMLt55EQUg=;
 b=myrYr49FGNdTpNFTk71fiQI42CGR+v9t7pmzyXwAV40OMI2j6abq7T32
 wIAqVK5ID4P0RwzuBufx/z770zq5sH+iHyMJoHj2BFqJ0vHrMWvVxxJ8E
 bDSm/1476RPqz5dGS5rY4jYQiLs2jAZKJDRgoEdl/LFrgbpWb5q9oH0vQ
 OeHiYMJGdzRR2m4L/I6/7Qgo3LZU3CxySoXULAakfs9jWg0mZ5JmU4/MX
 p1DYEb7+o7m1xpXeWV/Gv8S/o6ZsCpt8l7OJ+m9xXUt64sTstKDkgtUOF
 1sr0RHRNceqfpi2uk7jyAcUeTKXVBaefA4eP569MNltYZIKog4r+tHMc4 A==;
X-CSE-ConnectionGUID: 4CH/3roiTuawvExw/QQFnA==
X-CSE-MsgGUID: 7tK9d74JRgir4YYjlGeA+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5691845"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5691845"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:34:08 -0800
X-CSE-ConnectionGUID: M9BEq9wESKmwTHWSKZrorQ==
X-CSE-MsgGUID: k/qQ+EXiQEqKrJFtYU+D9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15206314"
Received: from dut2116bmgfrd.iind.intel.com ([10.223.34.13])
 by orviesa001.jf.intel.com with ESMTP; 08 Dec 2026 06:34:08 -0800
From: nishit.sharma@intel.com
To: igt-dev@lists.freedesktop.org,
	tejas.upadhyay@intel.com
Cc: kamil.konieczny@linux.intel.com
Subject: [PATCH v1 1/2] tests/intel/xe_err_injection: Add L2 correctable
 injection for VRAM
Date: Tue,  8 Dec 2026 14:34:04 +0000
Message-ID: <20261208143405.520269-2-nishit.sharma@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208143405.520269-1-nishit.sharma@intel.com>
References: <20261208143405.520269-1-nishit.sharma@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nishit Sharma <nishit.sharma@intel.com>

Add targeted L2 bank single-bit ECC injection cases for compute workloads
using VRAM-backed buffers. Verify that each correctable error is counted
while the victim workload completes with intact data and its queue remains
unbanned;

Signed-off-by: Nishit Sharma <nishit.sharma@intel.com>
---
 tests/intel/xe_err_injection.c | 335 +++++++++++++++++++++++++++++++++
 1 file changed, 335 insertions(+)

diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index 74ae9b243..f4239a875 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -21,6 +21,7 @@
 
 #include "igt.h"
 #include "lib/igt_drm_ras_nl.h"
+#include "lib/igt_syncobj.h"
 #include "lib/intel_chipset.h"
 #include "lib/intel_reg.h"
 #include "lib/intel_compute.h"
@@ -562,6 +563,332 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
 	}
 }
 
+#define DEV_ERR_STAT_FATAL		0x100174
+#define DEV_ERR_STAT_NONFATAL		0x100178
+#define DEV_ERR_STAT_CORRECTABLE	0x10017C
+
+#define RAS_BO_SIZE		SZ_16K
+#define RAS_BO_ADDR		0x1a0000
+#define RAS_DATA_OFFSET		0x2000
+#define RAS_NUM_DWORDS		256
+#define RAS_PATTERN		0xc0ffee00
+#define RAS_QUIET_MS		(5 * 1000)
+#define VRAM_BAD_PAGES		"vram_bad_pages"
+
+enum ras_sev {
+	RAS_SEV_CE,	/* corrected and counted, no reset */
+	RAS_SEV_LOCAL,	/* engine reset, only the submitting context fails */
+	RAS_SEV_GLOBAL,	/* AER and SBR of the whole device */
+};
+
+struct ras_inj {
+	const char *name;
+	uint32_t reg;
+	uint32_t val;
+	uint32_t sts;
+	bool rmw;
+	uint16_t fw_block;
+	uint16_t fw_sub_block;
+	uint16_t fw_type;
+	enum ras_sev sev;
+	uint32_t node_id;
+	bool smem;
+	uint16_t engine_class;
+};
+
+static const struct ras_inj ras_injs[] = {
+	{ .name = "l2_data_ce_vram", .reg = XE_L2_BANK_ERR_INJ,
+	  .val = XE_L2_BANK_DATA_1BIT_ERR_INJ_CONFIG, .sev = RAS_SEV_CE,
+	  .node_id = NODE_ID_CORRECTABLE_ERROR,
+	  .engine_class = DRM_XE_ENGINE_CLASS_COMPUTE },
+};
+
+struct ras_ctx {
+	uint32_t vm;
+	uint32_t bo;
+	uint32_t q;
+	uint32_t syncobj;
+	uint32_t *map;
+};
+
+static void ras_ctx_init(int fd, struct ras_ctx *c,
+			 struct drm_xe_engine_class_instance *eci, bool smem)
+{
+	c->vm = xe_vm_create(fd, 0, 0);
+	c->bo = xe_bo_create(fd, c->vm, RAS_BO_SIZE,
+			     smem ? system_memory(fd) : vram_if_possible(fd, eci->gt_id),
+			     smem ? 0 : DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM);
+	c->map = xe_bo_map(fd, c->bo, RAS_BO_SIZE);
+	xe_vm_bind_sync(fd, c->vm, c->bo, 0, RAS_BO_ADDR, RAS_BO_SIZE);
+	c->q = xe_exec_queue_create(fd, c->vm, eci, 0);
+	c->syncobj = syncobj_create(fd, 0);
+}
+
+static void ras_ctx_fini(int fd, struct ras_ctx *c)
+{
+	syncobj_destroy(fd, c->syncobj);
+	xe_exec_queue_destroy(fd, c->q);
+	munmap(c->map, RAS_BO_SIZE);
+	gem_close(fd, c->bo);
+	xe_vm_destroy(fd, c->vm);
+}
+
+static uint32_t *ras_ctx_data(struct ras_ctx *c)
+{
+	return c->map + RAS_DATA_OFFSET / 4;
+}
+
+static int ras_ctx_exec(int fd, struct ras_ctx *c)
+{
+	struct drm_xe_sync sync = {
+		.type = DRM_XE_SYNC_TYPE_SYNCOBJ,
+		.flags = DRM_XE_SYNC_FLAG_SIGNAL,
+		.handle = c->syncobj,
+	};
+	struct drm_xe_exec exec = {
+		.exec_queue_id = c->q,
+		.num_syncs = 1,
+		.syncs = to_user_pointer(&sync),
+		.address = RAS_BO_ADDR,
+		.num_batch_buffer = 1,
+	};
+	int ret;
+
+	syncobj_reset(fd, &c->syncobj, 1);
+	ret = __xe_exec(fd, &exec);
+	if (ret)
+		return ret;
+
+	igt_assert(syncobj_wait(fd, &c->syncobj, 1, INT64_MAX, 0, NULL));
+
+	return 0;
+}
+
+static int ras_ctx_store(int fd, struct ras_ctx *c, uint32_t pattern)
+{
+	int b = 0;
+
+	memset(ras_ctx_data(c), 0, RAS_NUM_DWORDS * 4);
+	for (int i = 0; i < RAS_NUM_DWORDS; i++) {
+		uint64_t addr = RAS_BO_ADDR + RAS_DATA_OFFSET + i * 4;
+
+		c->map[b++] = MI_STORE_DWORD_IMM_GEN4;
+		c->map[b++] = addr;
+		c->map[b++] = addr >> 32;
+		c->map[b++] = pattern + i;
+	}
+	c->map[b++] = MI_BATCH_BUFFER_END;
+
+	return ras_ctx_exec(fd, c);
+}
+
+static int ras_ctx_mismatches(struct ras_ctx *c, uint32_t pattern)
+{
+	uint32_t *data = ras_ctx_data(c);
+	int bad = 0;
+
+	for (int i = 0; i < RAS_NUM_DWORDS; i++) {
+		if (data[i] == pattern + i)
+			continue;
+		if (!bad)
+			igt_debug("first mismatch at dword %d: 0x%08x != 0x%08x\n",
+				  i, data[i], pattern + i);
+		bad++;
+	}
+
+	return bad;
+}
+
+static bool ras_ctx_banned(int fd, struct ras_ctx *c)
+{
+	struct drm_xe_exec_queue_get_property args = {
+		.exec_queue_id = c->q,
+		.property = DRM_XE_EXEC_QUEUE_GET_PROPERTY_BAN,
+	};
+
+	do_ioctl(fd, DRM_IOCTL_XE_EXEC_QUEUE_GET_PROPERTY, &args);
+
+	return args.value;
+}
+
+static struct drm_xe_engine_class_instance *ras_engine(int fd, uint16_t class)
+{
+	struct drm_xe_engine_class_instance *hwe;
+
+	xe_for_each_engine(fd, hwe)
+		if (hwe->engine_class == class)
+			return hwe;
+
+	igt_skip("No %s engine\n", xe_engine_class_string(class));
+	return NULL;
+}
+
+static uint32_t ras_counter(uint32_t node_id)
+{
+	int value = get_counter(node_id, ERROR_ID_CORE_COMPUTE);
+
+	igt_assert_f(value >= 0, "Failed to read the counter of node %u\n", node_id);
+
+	return value;
+}
+
+/* FW reports the error to the driver asynchronously, so poll until it lands */
+static uint32_t ras_counter_wait(uint32_t node_id, uint32_t before, int timeout_ms)
+{
+	struct igt_drm_ras_nl_context ctx;
+	struct timespec start = {};
+	uint32_t value;
+
+	igt_assert_lte(0, igt_drm_ras_nl_init(&ctx));
+	ctx.node_id = node_id;
+	ctx.error_id = ERROR_ID_CORE_COMPUTE;
+
+	igt_nsec_elapsed(&start);
+	do {
+		igt_assert_lte(0, igt_drm_ras_nl_get_error_counter(&ctx));
+		if (ctx.error_value != before)
+			break;
+		usleep(100 * 1000);
+	} while (igt_nsec_elapsed(&start) < (uint64_t)timeout_ms * 1000000);
+
+	value = ctx.error_value;
+	igt_debug("node %u counter %u after %.1f ms\n", node_id, value,
+		  igt_nsec_elapsed(&start) / 1e6);
+	igt_drm_ras_nl_cleanup(&ctx);
+
+	return value;
+}
+
+static void ras_log_info(struct xe_mmio *mmio, const char *when)
+{
+	igt_debug("%s: DEV_ERR_STAT fatal=0x%08x nonfatal=0x%08x corr=0x%08x\n", when,
+		  xe_mmio_read32(mmio, DEV_ERR_STAT_FATAL),
+		  xe_mmio_read32(mmio, DEV_ERR_STAT_NONFATAL),
+		  xe_mmio_read32(mmio, DEV_ERR_STAT_CORRECTABLE));
+}
+
+static void ras_arm(struct xe_mmio *mmio, const struct ras_inj *inj)
+{
+	igt_assert_f(acquire_steering_semaphore(mmio),
+		     "Timed out acquiring steering semaphore\n");
+
+	/* Unicast, so a single instance gets the error */
+	xe_mmio_write32(mmio, XE_MC_PKT_CTRL_MGSR_3D_ADDRESS, 0x0);
+	if (inj->rmw)
+		modify_reg_bit(mmio, inj->reg, inj->val, true);
+	else
+		xe_mmio_write32(mmio, inj->reg, inj->val);
+
+	modify_reg_bit(mmio, XE_MC_PKT_CTRL_MGSR_3D_ADDRESS,
+		       XE_MC_PKT_CTRL_MGSR_3D_VALUE, true);
+
+	release_steering_semaphore(mmio);
+}
+
+static void ras_inject(int fd, struct xe_mmio *mmio, const struct ras_inj *inj)
+{
+	if (inj->reg) {
+		ras_arm(mmio, inj);
+		return;
+	}
+}
+
+static void ras_check_fresh_ctx(int fd, struct drm_xe_engine_class_instance *eci,
+				bool smem)
+{
+	struct ras_ctx fresh;
+
+	ras_ctx_init(fd, &fresh, eci, smem);
+	igt_assert_eq(ras_ctx_store(fd, &fresh, RAS_PATTERN + 2), 0);
+	igt_assert_eq(ras_ctx_mismatches(&fresh, RAS_PATTERN + 2), 0);
+	ras_ctx_fini(fd, &fresh);
+}
+
+/**
+ * SUBTEST: inject_targeted
+ * Description:	Arm one error source of the RAS SAS GT error table, consume
+ *		it with a single store batch from a victim VM, and check the
+ *		containment of its severity:
+ *		correctable	- victim data intact, queue not banned, counter +1
+ *		local		- victim queue fails, a bystander VM on the same
+ *				  engine class completes, counter +1, no SBR
+ *		global		- AER recovery, counter +1, new queues work
+ * Functionality: error injection
+ */
+static void test_inject_targeted(int fd, struct xe_mmio *mmio,
+				 const struct ras_inj *inj)
+{
+	struct drm_xe_engine_class_instance *eci;
+	struct ras_ctx victim, bystander;
+	uint32_t before, after;
+	int fw_handle, ret;
+	bool wl = true;
+
+	igt_require_f(!inj->reg || inj->val,
+		      "%s: injection value not known yet\n", inj->name);
+
+	eci = ras_engine(fd, inj->engine_class);
+
+	ras_ctx_init(fd, &victim, eci, inj->smem);
+	ras_ctx_init(fd, &bystander, eci, inj->smem);
+
+	before = ras_counter(inj->node_id);
+	ignore_aer_in_dmesg();
+	fw_handle = acquire_forcewake(fd);
+	ras_log_info(mmio, "before injection");
+
+	/* Arm injection seq */
+	ras_inject(fd, mmio, inj);
+
+	/* EU traffic through LSC and L2 consumes the armed error, a CS store does not */
+	if (inj->engine_class == DRM_XE_ENGINE_CLASS_COMPUTE) {
+		wl = xe_run_intel_compute_kernel_on_engine(fd, eci, NULL,
+							   inj->smem ? EXECENV_PREF_SYSTEM :
+							   EXECENV_PREF_VRAM_IF_POSSIBLE);
+		igt_debug("%s: compute workload %s\n", inj->name, wl ? "passed" : "failed");
+	}
+
+	ret = ras_ctx_store(fd, &victim, RAS_PATTERN);
+	ras_log_info(mmio, "after injection");
+	/* Keep the GT awake until FW has collected the error */
+	if (inj->sev != RAS_SEV_GLOBAL) {
+		after = ras_counter_wait(inj->node_id, before, RAS_QUIET_MS);
+		ras_log_info(mmio, "after counter wait");
+	}
+
+	release_forcewake(fw_handle);
+
+	switch (inj->sev) {
+	case RAS_SEV_CE:
+		igt_assert_eq(ret, 0);
+		igt_assert_eq(ras_ctx_mismatches(&victim, RAS_PATTERN), 0);
+		igt_assert(!ras_ctx_banned(fd, &victim));
+		break;
+	case RAS_SEV_LOCAL:
+		igt_assert_f(ret || ras_ctx_banned(fd, &victim) ||
+			     ras_ctx_mismatches(&victim, RAS_PATTERN),
+			     "%s did not reach the victim context\n", inj->name);
+		igt_assert_eq(ras_ctx_store(fd, &bystander, RAS_PATTERN + 1), 0);
+		igt_assert_eq(ras_ctx_mismatches(&bystander, RAS_PATTERN + 1), 0);
+		igt_assert(!ras_ctx_banned(fd, &bystander));
+		break;
+	case RAS_SEV_GLOBAL:
+		print_aer_recovery_status();
+		break;
+	}
+
+	after = ras_counter(inj->node_id);
+	igt_info("%s: counter before=%u after=%u\n", inj->name, before, after);
+	igt_assert_f(after == before + 1, "%s: expected exactly one error, got %u\n",
+		     inj->name, after - before);
+
+	if (inj->sev == RAS_SEV_GLOBAL)
+		ras_check_fresh_ctx(fd, eci, inj->smem);
+
+	ras_ctx_fini(fd, &bystander);
+	ras_ctx_fini(fd, &victim);
+}
+
 int igt_main()
 {
 	int fd;
@@ -608,6 +935,14 @@ int igt_main()
 	igt_subtest("inject_core_compute_corr_error_once")
 		inject_error(XE_CORE_COMPUTE_CORR_ERR_INJ_ONCE, &mmio, fd);
 
+	igt_describe("Arm one error source, consume it from a single victim VM and "
+		     "check the containment the RAS SAS gives for its severity.");
+		igt_subtest_with_dynamic("inject_targeted") {
+			for (int i = 0; i < ARRAY_SIZE(ras_injs); i++)
+				igt_dynamic(ras_injs[i].name)
+					test_inject_targeted(fd, &mmio, &ras_injs[i]);
+		}
+
 	igt_fixture() {
 		xe_mmio_access_fini(&mmio);
 		drm_close_driver(fd);
-- 
2.43.0

