Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E83606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 23:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QVjVbQrj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18F9010E9F4;
	Fri, 11 Dec 2026 23:30:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C2D910E3FA
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 23:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797031707; x=1828567707;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=qzgHyT7aImtobEGIn9kYRwKi1u5wtHYb5IkbNH9Rhno=;
 b=QVjVbQrjiqQoRgi4QMcE41+V4owHQgAA61nTmai9HvR4xHrezckw9Fxh
 DpFC3HMrv8woZ6OAIc9N7BjwgF/b9ycNakc8jaDyHbv/dO8KV+53vq11c
 8T9Q1sZ3/xUvVu3ZVkiQ2t+BwuWJ0l+OrWX0Yhmm18PsX9RKgF219dlvR
 w1zRkF9e3b9REeEVpgNvOerSlQzmPqGBMP9x5M14zvYIIj62kTFZIGMZ2
 lwR9GFxF2mm8z5RwBNoIzeCwAg9BSa7wIOFZ7J1tS3yEmdgjqrt5Hj0Em
 LQV+aHeY2xzBttZIr8o4FgO1GEDUSvRblvYePbQ3INWnAWGIrfOPudawv A==;
X-CSE-ConnectionGUID: myG0OxmZTOuWDdZLUwJhRg==
X-CSE-MsgGUID: w1jxvwbNSkKhKKjqM6GZNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="107469"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="107469"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 15:28:27 -0800
X-CSE-ConnectionGUID: 6riE6QjFTgOo/EDpVDrbsQ==
X-CSE-MsgGUID: jJobM1qNSB6EIjFXq7iF/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16402452"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 15:28:27 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	daniele.ceraolospurio@intel.com
Subject: [PATCH] tests/perf_pmu: Fix busy-double-start for GuC backend
Date: Fri, 11 Dec 2026 15:28:22 -0800
Message-ID: <20261211232821.428089-2-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On GuC-based platforms, backend could switch work at a very fast rate
determined by "timeslice_duration_ms". For a default value of 1 ms, the
switching latencies could add up really quickly over the test duration.

While this works fine, workaround and other factors that may kick in for
some platforms at context switches add to the context switch latencies.

Choose a reasonable timeslice for this test so that expected and actual
busyness is within acceptable threshold. A 10ms timeslice works well for
this specific use case.

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/4349
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
v2: Use gem_engine_property_scanf/printf instead of opening the engine
    sysfs directory directly (Daniele)
v3: Restore timeslices on test failure (Daniele)
---
 tests/intel/perf_pmu.c | 57 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
index 3a7f3410961f..c64b7627db4a 100644
--- a/tests/intel/perf_pmu.c
+++ b/tests/intel/perf_pmu.c
@@ -405,6 +405,43 @@ busy_start(int gem_fd, const intel_ctx_t *ctx,
 	gem_quiescent_gpu(gem_fd);
 }
 
+/*
+ * Per-engine timeslice saved by busy-double-start, indexed by the engine's
+ * position in the context engine map. 0 is a valid timeslice (it disables
+ * timeslicing), so -1 marks an entry with nothing to restore.
+ */
+static int saved_timeslice[GEM_MAX_ENGINES] = {
+	[0 ... GEM_MAX_ENGINES - 1] = -1
+};
+
+static void set_timeslice(int fd, const char *engine, unsigned int value)
+{
+	unsigned int delay;
+
+	igt_debug("setting timeslice to %u ms\n", value);
+	igt_assert_lt(0, gem_engine_property_printf(fd, engine,
+						    "timeslice_duration_ms",
+						    "%u", value));
+	igt_assert_eq(gem_engine_property_scanf(fd, engine,
+						"timeslice_duration_ms",
+						"%u", &delay), 1);
+	igt_assert_eq(delay, value);
+}
+
+static void restore_timeslices(int fd, const intel_ctx_t *ctx)
+{
+	const struct intel_execution_engine2 *e;
+
+	for_each_ctx_engine(fd, ctx, e) {
+		if (e->flags >= GEM_MAX_ENGINES ||
+		    saved_timeslice[e->flags] == -1)
+			continue;
+
+		set_timeslice(fd, e->name, saved_timeslice[e->flags]);
+		saved_timeslice[e->flags] = -1;
+	}
+}
+
 /*
  * This test has a potentially low rate of catching the issue it is trying to
  * catch. Or in other words, quite high rate of false negative successes. We
@@ -421,6 +458,23 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
 	int fd;
 	uint64_t ahnd = get_reloc_ahnd(gem_fd, ctx->id), ahndN;
 
+	/*
+	 * Set a larger timeslice to minimize the engine busyness differences
+	 * due to context switch times. The saved value is restored by the
+	 * fixture following the subtest, so a failure here does not leak it.
+	 */
+	if (gem_using_guc_submission(gem_fd)) {
+		int saved;
+
+		igt_assert(e->flags < GEM_MAX_ENGINES);
+		igt_require(gem_engine_property_scanf(gem_fd, e->name,
+						      "timeslice_duration_ms",
+						      "%d", &saved) == 1);
+		igt_debug("initial timeslice %d ms\n", saved);
+		saved_timeslice[e->flags] = saved;
+		set_timeslice(gem_fd, e->name, 10);
+	}
+
 	tmp_ctx = intel_ctx_create(gem_fd, &ctx->cfg);
 	ahndN = get_reloc_ahnd(gem_fd, tmp_ctx->id);
 
@@ -2436,6 +2490,9 @@ int igt_main()
 
 		test_each_engine("busy-double-start", fd, ctx, e)
 			busy_double_start(fd, ctx, e);
+
+		igt_fixture()
+			restore_timeslices(fd, ctx);
 	}
 
 	/**
-- 
2.55.0

