Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D093606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 05:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MbSzP2rs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D815A10E251;
	Tue, 22 Dec 2026 05:47:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6F7410E6C8
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 05:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797917925; x=1829453925;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Boyla12FSx/OZUupNhOyXqHielnQPBWSb6O1MkCmtg8=;
 b=MbSzP2rs28eObb+ojKW9UIzzuCrEP0tjJpl14Pxlu7ZLZXFewaVnqbYw
 Exl4IEN3m6+ottqELnIh/9W1cuSMMY3tejOZicD/tpCusTI/A7vltV/C1
 pJTQ7+FpC8VyqJ5H3wbGyIEh6q+hiuOrx0kk3ofq3HrTFlcKSVuJ2AtpB
 arQIy2xE9l2AsKNytuNYqLnYpuBFvQClYAzy1FIu8Imisy0y5QbbxT5zL
 LwWUuI6iqjZzBvcYK6iso2ZQJb1FCwyPFkuGViEtVfBDGJCRjnQ3+DL/2
 eHQNitveRXVRUlooHJPtkpA1o9h+jsIJGGWdTCVHntM4EKhLrmCzMmueU Q==;
X-CSE-ConnectionGUID: vSz+lCrFQieGzIQBahiC/w==
X-CSE-MsgGUID: ejwzWAPeSNKJrI1SGp21TA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917169"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6917169"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:44 -0800
X-CSE-ConnectionGUID: eRtBjzd2R0aim9CB1ez4gQ==
X-CSE-MsgGUID: vvYlD2lNRwiRtt6K0FrM4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16720613"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:42 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com, karthik.b.s@intel.com, Jeevan B <jeevan.b@intel.com>
Subject: [PATCH 4/7] lib/igt_kmod: Pass display options of Intel kselftests to
 intel_display
Date: Tue, 22 Dec 2026 11:07:44 +0530
Message-ID: <20261222053751.1970193-5-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222053751.1970193-1-jeevan.b@intel.com>
References: <20261222053751.1970193-1-jeevan.b@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i915_selftest loads i915 with disable_display=1 for the mock, live and
perf selftests. With display provided by the intel_display module, the
driver ignores that option as an unknown parameter, so the selftests
silently run with display enabled.

Like igt_intel_driver_load(), load intel_display with the display
options before loading the driver under test, and unload it again after
each selftest so that it does not stay behind with them. Nothing changes
on kernels where display is still part of the driver.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 lib/igt_kmod.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/lib/igt_kmod.c b/lib/igt_kmod.c
index cc1def2fd..49b78e902 100644
--- a/lib/igt_kmod.c
+++ b/lib/igt_kmod.c
@@ -1750,6 +1750,10 @@ int igt_kselftest_execute(struct igt_ktest *tst,
 			  const char *options,
 			  const char *result)
 {
+	bool intel = !strcmp(tst->module_name, "i915") ||
+		     !strcmp(tst->module_name, "xe");
+	char *driver_opts = NULL;
+	bool display_loaded = false;
 	unsigned long taints;
 	char buf[1024];
 	int err;
@@ -1760,6 +1764,19 @@ int igt_kselftest_execute(struct igt_ktest *tst,
 
 	snprintf(buf, sizeof(buf), "%s=1 %s", tl->param, options ?: "");
 
+	/*
+	 * Display options, e.g. disable_display=1, belong to intel_display
+	 * when display is a separate module: the driver would ignore them.
+	 */
+	if (intel) {
+		err = intel_display_load_opts(buf, tst->module_name,
+					      &driver_opts, &display_loaded);
+		igt_require_f(err == 0, "Could not apply the %s options of \"%s\"\n",
+			      IGT_INTEL_DISPLAY_MODULE, buf);
+		snprintf(buf, sizeof(buf), "%s", driver_opts);
+		free(driver_opts);
+	}
+
 	err = modprobe(tst->kmod, buf);
 	if (err == 0 && result) {
 		int dir = open_parameters(tst->module_name);
@@ -1773,6 +1790,10 @@ int igt_kselftest_execute(struct igt_ktest *tst,
 
 	kmod_module_remove_module(tst->kmod, 0);
 
+	/* Don't leave intel_display behind with the selftest options */
+	if (display_loaded)
+		igt_intel_display_unload();
+
 	errno = 0;
 	igt_assert_f(err == 0,
 		     "kselftest \"%s %s\" failed: %s [%d]\n",
-- 
2.43.0

