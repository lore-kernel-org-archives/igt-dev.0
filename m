Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B565606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cqnAiqjP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF70B10E3D5;
	Tue, 22 Dec 2026 00:53:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0BC910E3D5
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 00:52:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797900764; x=1829436764;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=iHwQ00E7uY1lJeMkbeRj1tnUjPFf1Sy3BvIa1UtPVvs=;
 b=cqnAiqjPg2F9lc0RcqkOGB+Lmh1MvNLNmFFhjtZUEBvoi/p7OHyFnf53
 OpHGWBC4g9up9ebIcuvxwZD21UORMsZkYuA8SpwT4NMnuEVkQd6TtG/+u
 9bYkiHCdts904o8d6/3UUjU5BUUJ3tZsaDxZnub7wZalwlcvHMQlRkhc9
 zRK1XrTqpaH3Zvjd+X2N3NRlYHp/mqnDM4hwr24hYIzvahABk86rt3FD8
 EpeXS578/e7WskCnSbk4F0g4CyQhSaQL6LBCvbWC8uBxFM63XBq+JgQ7R
 opBq4YRmG6+/thi602BwsJWg3Be3cgQIUP1tzI78GtOirl/mS6zj6AgjV Q==;
X-CSE-ConnectionGUID: XbwIcXr/Seeym5pyF7Y/wg==
X-CSE-MsgGUID: hHiVSoOeQ1a/7/w4EWfexw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6886529"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6886529"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:52:44 -0800
X-CSE-ConnectionGUID: ud4PBUmVRHyN549jeOpyzw==
X-CSE-MsgGUID: Z5Ej3GxLRweTSJqXOSLS4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18827943"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:52:43 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org, daniele.ceraolospurio@intel.com,
 kamil.konieczny@intel.com
Subject: [PATCH] tests/perf_pmu: Fix busy-double-start for GuC backend
Date: Mon, 21 Dec 2026 16:52:35 -0800
Message-ID: <20261222005234.2675069-2-umesh.nerlige.ramappa@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
v2: Use gem_engine_property_scanf/printf instead of opening the engine
    sysfs directory directly (Daniele)
v3: Restore timeslices on test failure (Daniele)
v4: Use exit handler to restore timeslices on process termination (Daniele)
v5: Restore timeslices in the test too; move the context check and exit
    handler into the subtest (Daniele, Kamil)
---
 tests/intel/perf_pmu.c | 135 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 132 insertions(+), 3 deletions(-)

diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
index 3a7f3410961f..6d626e3762e7 100644
--- a/tests/intel/perf_pmu.c
+++ b/tests/intel/perf_pmu.c
@@ -405,6 +405,83 @@ busy_start(int gem_fd, const intel_ctx_t *ctx,
 	gem_quiescent_gpu(gem_fd);
 }
 
+/*
+ * Per-engine timeslice saved by busy-double-start, indexed by the engine's
+ * position in the context engine map. 0 is a valid timeslice (it disables
+ * timeslicing), so a value of -1 marks an entry with nothing to restore. The
+ * engine name is kept so that the exit handler can restore without a context.
+ */
+static struct {
+	int value;
+	char name[sizeof(((struct intel_execution_engine2 *)0)->name)];
+} saved_timeslice[GEM_MAX_ENGINES] = {
+	[0 ... GEM_MAX_ENGINES - 1] = { .value = -1 }
+};
+
+static bool __set_timeslice(int fd, const char *engine, unsigned int value)
+{
+	unsigned int delay;
+
+	if (gem_engine_property_printf(fd, engine, "timeslice_duration_ms",
+				       "%u", value) <= 0)
+		return false;
+
+	if (gem_engine_property_scanf(fd, engine, "timeslice_duration_ms",
+				      "%u", &delay) != 1)
+		return false;
+
+	return delay == value;
+}
+
+static void set_timeslice(int fd, const char *engine, unsigned int value)
+{
+	igt_debug("setting timeslice to %u ms\n", value);
+	igt_assert_f(__set_timeslice(fd, engine, value),
+		     "Failed to set timeslice %u ms on %s\n", value, engine);
+}
+
+/*
+ * Restore every saved timeslice without asserting, so that one failure does
+ * not prevent the remaining engines from being restored. Failed entries are
+ * kept so that the exit handler can retry them. The names of the engines that
+ * failed are written to @failed as a comma separated list.
+ */
+static unsigned int __restore_timeslices(int fd, char *failed, size_t len)
+{
+	unsigned int nfailed = 0;
+	size_t used = 0;
+
+	if (len)
+		failed[0] = '\0';
+
+	for (int i = 0; i < GEM_MAX_ENGINES; i++) {
+		if (saved_timeslice[i].value == -1)
+			continue;
+
+		if (__set_timeslice(fd, saved_timeslice[i].name,
+				    saved_timeslice[i].value)) {
+			saved_timeslice[i].value = -1;
+			continue;
+		}
+
+		nfailed++;
+		if (used < len)
+			used += snprintf(failed + used, len - used, "%s%s",
+					 used ? ", " : "",
+					 saved_timeslice[i].name);
+	}
+
+	return nfailed;
+}
+
+static void restore_timeslices(int fd)
+{
+	char failed[GEM_MAX_ENGINES * (sizeof(saved_timeslice[0].name) + 2)];
+
+	igt_assert_f(__restore_timeslices(fd, failed, sizeof(failed)) == 0,
+		     "Failed to restore timeslice on engine(s): %s\n", failed);
+}
+
 /*
  * This test has a potentially low rate of catching the issue it is trying to
  * catch. Or in other words, quite high rate of false negative successes. We
@@ -421,6 +498,26 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
 	int fd;
 	uint64_t ahnd = get_reloc_ahnd(gem_fd, ctx->id), ahndN;
 
+	/*
+	 * Set a larger timeslice to minimize the engine busyness differences
+	 * due to context switch times. The saved value is restored at the end
+	 * of the test, or by the fixture following the subtest (or the exit
+	 * handler) if the test fails before that.
+	 */
+	if (gem_using_guc_submission(gem_fd)) {
+		int saved;
+
+		igt_assert(e->flags < GEM_MAX_ENGINES);
+		igt_require(gem_engine_property_scanf(gem_fd, e->name,
+						      "timeslice_duration_ms",
+						      "%d", &saved) == 1);
+		igt_debug("initial timeslice %d ms\n", saved);
+		snprintf(saved_timeslice[e->flags].name,
+			 sizeof(saved_timeslice[e->flags].name), "%s", e->name);
+		saved_timeslice[e->flags].value = saved;
+		set_timeslice(gem_fd, e->name, 10);
+	}
+
 	tmp_ctx = intel_ctx_create(gem_fd, &ctx->cfg);
 	ahndN = get_reloc_ahnd(gem_fd, tmp_ctx->id);
 
@@ -474,6 +571,8 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
 	put_ahnd(ahnd);
 	put_ahnd(ahndN);
 
+	restore_timeslices(gem_fd);
+
 	assert_within_epsilon(val, ts[1] - ts[0], tolerance);
 	igt_assert_eq(val2, 0);
 
@@ -2232,6 +2331,20 @@ static void pmu_read(int i915)
 int fd = -1;
 uint32_t *stash_min, *stash_max, *stash_boost;
 
+/*
+ * Restores timeslices left behind if the test is terminated before the
+ * busy-double-start cleanup fixture runs, e.g. by the igt_runner timeout.
+ * Asserting is not allowed in an exit handler, so failures are only logged.
+ */
+static void restore_timeslices_exit_handler(int sig)
+{
+	char failed[GEM_MAX_ENGINES * (sizeof(saved_timeslice[0].name) + 2)];
+
+	if (__restore_timeslices(fd, failed, sizeof(failed)))
+		igt_warn("Failed to restore timeslice on engine(s): %s\n",
+			 failed);
+}
+
 static void save_sysfs_freq(int i915)
 {
 	int gt, num_gts, sysfs, tmp;
@@ -2432,10 +2545,26 @@ int igt_main()
 	 * enabled after two batches are running.
 	 */
 	igt_subtest_group() {
-		igt_fixture() gem_require_contexts(fd);
+		bool has_contexts = false;
+		/* volatile: set in the subtest and read after a failure longjmp */
+		volatile bool needs_restore = false;
+
+		igt_fixture()
+			has_contexts = gem_has_contexts(fd);
+
+		igt_subtest_with_dynamic("busy-double-start") {
+			igt_require(has_contexts);
+			igt_install_exit_handler(restore_timeslices_exit_handler);
+			needs_restore = true;
+
+			for_each_ctx_engine(fd, ctx, e)
+				igt_dynamic_f("%s", e->name)
+					busy_double_start(fd, ctx, e);
+		}
 
-		test_each_engine("busy-double-start", fd, ctx, e)
-			busy_double_start(fd, ctx, e);
+		igt_fixture()
+			if (needs_restore)
+				restore_timeslices(fd);
 	}
 
 	/**
-- 
2.55.0

