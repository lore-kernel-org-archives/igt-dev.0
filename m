Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D85606A680
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 22:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ceFGd1nL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C57FB10E40F;
	Fri, 11 Dec 2026 22:49:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 391F710EA17
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 22:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797029305; x=1828565305;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ZjRvu801OvT38CUox06s0s6CooIYqBwQVAJn44WXmkI=;
 b=ceFGd1nLIIacW2jNfogXCOfELMUhNOVzUAzqmHRojcr5GO3jfgyNuAnv
 Ksm0sW9G+PBPKp76pha0tgx3apdFzfXok6/OMw5QedryZPzm8XElMW+b+
 LpSS5k1XLz0D80+dGj8YaP+l3zNV/62syZGPPJhPKJRNnJL8zUKiPf4XH
 qynzgAH43pwWZvu+/gnBmimNIJQFz/PNig276UOr7scVLi/c7YfG75ucc
 HjxaWo3hEdV7EZ0kNZ6zJQPHjdL4iKIVn09L5A99hRVx9qpk7regVnoxp
 I7+1lKnkoZOYb8bcWfNRlqsH3mJtwcjy/MFabohUPr7DOHw5tCQ1nUwct w==;
X-CSE-ConnectionGUID: zqeJH0JPTbiKIV2U44aYLg==
X-CSE-MsgGUID: +fbwCIDsQSK16p5s0PmwjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5977468"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5977468"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:48:24 -0800
X-CSE-ConnectionGUID: /6jvFnBZQjesJeAAoOK/DQ==
X-CSE-MsgGUID: tXRd4I3SS2WEQtkcTsKpcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15783487"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:48:24 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	daniele.ceraolospurio@intel.com
Subject: [PATCH] tests/perf_pmu: Fix busy-double-start for GuC backend
Date: Fri, 11 Dec 2026 14:48:15 -0800
Message-ID: <20261211224814.421381-2-umesh.nerlige.ramappa@intel.com>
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
---
 tests/intel/perf_pmu.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
index 3a7f3410961f..070585f26720 100644
--- a/tests/intel/perf_pmu.c
+++ b/tests/intel/perf_pmu.c
@@ -405,6 +405,20 @@ busy_start(int gem_fd, const intel_ctx_t *ctx,
 	gem_quiescent_gpu(gem_fd);
 }
 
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
 /*
  * This test has a potentially low rate of catching the issue it is trying to
  * catch. Or in other words, quite high rate of false negative successes. We
@@ -420,6 +434,19 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
 	const intel_ctx_t *tmp_ctx;
 	int fd;
 	uint64_t ahnd = get_reloc_ahnd(gem_fd, ctx->id), ahndN;
+	unsigned int saved;
+
+	/*
+	 * Set a larger timeslice to minimize the engine busyness differences
+	 * due to context switch times
+	 */
+	if (gem_using_guc_submission(gem_fd)) {
+		igt_require(gem_engine_property_scanf(gem_fd, e->name,
+						      "timeslice_duration_ms",
+						      "%u", &saved) == 1);
+		igt_debug("initial timeslice %u ms\n", saved);
+		set_timeslice(gem_fd, e->name, 10);
+	}
 
 	tmp_ctx = intel_ctx_create(gem_fd, &ctx->cfg);
 	ahndN = get_reloc_ahnd(gem_fd, tmp_ctx->id);
@@ -474,6 +501,9 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
 	put_ahnd(ahnd);
 	put_ahnd(ahndN);
 
+	if (gem_using_guc_submission(gem_fd))
+		set_timeslice(gem_fd, e->name, saved);
+
 	assert_within_epsilon(val, ts[1] - ts[0], tolerance);
 	igt_assert_eq(val2, 0);
 
-- 
2.55.0

