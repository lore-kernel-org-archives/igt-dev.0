Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD99606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 05:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RcwI2ECY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9252810E9B8;
	Tue, 22 Dec 2026 05:45:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96C2710E96A
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 05:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797917928; x=1829453928;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Qc6Y29xSn++tqfnAVMf4DboCFjstag3LlzplP8nhN+4=;
 b=RcwI2ECYLG9eTBvgeZ+OY5B8nRt5rRSAGU1J4UdjgsFRbBm5yKTKNmPO
 2jCga++DpRzNj+S1eNBs0c2Z1Y+cXD5QyB6I9aKyDKgDbTpjrq/p7Xxn8
 0yCN1BdM9FSftDyuWkxQAVDSdUJfr6yGJSbQPrLtEYhum7f3EHCWjsfAZ
 S1XKLzVaD4rlazuuJ0028uqly8eIOO7gf5NznHMeBK0S8XFBMM+UGSLYS
 ivBQGYflGW04Rx+KJi7ekUM51hsxEwyvB5zjVOImTsyjRZ/KK62SekE1H
 g2m257RpoljSyhFxQ7ZHmqpP5X/eYH26fiOwSHL9wQh51t5Mo8tldLnb3 Q==;
X-CSE-ConnectionGUID: MzDxDX8TRVakOIpgh2D8dQ==
X-CSE-MsgGUID: LBDFx7/iQwaF51glRY7PCg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917179"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6917179"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:48 -0800
X-CSE-ConnectionGUID: lEIzt4rVQ8qQrf/vXFL4Jw==
X-CSE-MsgGUID: QVf7wSg2RPO3cVgwE4xeaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16720625"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:47 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com, karthik.b.s@intel.com, Jeevan B <jeevan.b@intel.com>
Subject: [PATCH 6/7] tests/intel/i915_module_load: Add intel_display module
 subtests
Date: Tue, 22 Dec 2026 11:07:46 +0530
Message-ID: <20261222053751.1970193-7-jeevan.b@intel.com>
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

Treat a leftover intel_display as an unwanted driver for the "load"
subtest and add subtests for the module orderings with the dedicated
display module; they skip when the module does not exist:

- load-i915-then-display: loading i915 pulls intel_display in.
- unload-display-with-i915: intel_display loads alone and unused, is
  held once i915 is loaded and cannot be removed then; after i915 is
  removed it stays loaded and unused and can be removed last.
- unload-i915-also-unloads-display: one i915 unload removes both.
- reload-display-only: reload intel_display alone, then i915 on top.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/i915_module_load.c | 114 +++++++++++++++++++++++++++++++++
 1 file changed, 114 insertions(+)

diff --git a/tests/intel/i915_module_load.c b/tests/intel/i915_module_load.c
index 68e238646..09fa61626 100644
--- a/tests/intel/i915_module_load.c
+++ b/tests/intel/i915_module_load.c
@@ -48,6 +48,26 @@
  * Description: Verify that i915 driver can be successfully loaded with disabled display.
  * Feature: core, sriov-core
  *
+ * SUBTEST: load-i915-then-display
+ * Description: Load the i915 driver and check that the intel_display module it
+ *		depends on is loaded as well.
+ * Feature: core
+ *
+ * SUBTEST: unload-display-with-i915
+ * Description: Check that intel_display cannot be removed while i915 holds it,
+ *		then unload both and load i915 again.
+ * Feature: core
+ *
+ * SUBTEST: unload-i915-also-unloads-display
+ * Description: Check that unloading i915 also removes the intel_display module
+ *		once nothing else holds it.
+ * Feature: core
+ *
+ * SUBTEST: reload-display-only
+ * Description: Unload and reload the intel_display module and then bring i915
+ *		back up on top of it.
+ * Feature: core
+ *
  * SUBTEST: resize-bar
  * Description: Check whether lmem bar size can be resized to only supported sizes.
  */
@@ -600,12 +620,30 @@ static void test_fault_injection(void)
 	igt_i915_driver_load(NULL);
 }
 
+/* Start from a clean slate and skip if there is no dedicated display module */
+static void display_module_setup(void)
+{
+	int ret;
+
+	/* Skip on kernels without the module before touching the driver */
+	igt_require_f(igt_intel_display_is_module(),
+		      "Display is not provided by the %s module\n",
+		      IGT_INTEL_DISPLAY_MODULE);
+
+	ret = igt_i915_driver_unload();
+	igt_require_f(!ret && !igt_kmod_is_loaded("i915"),
+		      "Could not unload i915 (%d)\n", ret);
+
+	igt_intel_display_prepare_alone();
+}
+
 int igt_main()
 {
 	igt_describe("Check if i915 and friends are not yet loaded, then load them.");
 	igt_subtest("load") {
 		const char * unwanted_drivers[] = {
 			"i915",
+			"intel_display",
 			"intel-gtt",
 			NULL
 		};
@@ -636,6 +674,82 @@ int igt_main()
 		igt_i915_driver_unload();
 	}
 
+	igt_describe("Load i915 and check that intel_display is pulled in as a dependency.");
+	igt_subtest("load-i915-then-display") {
+		display_module_setup();
+		igt_assert_eq(igt_intel_display_unload(), 0);
+		igt_assert_intel_driver_and_display_unloaded("i915");
+
+		load_and_check_i915();
+		igt_assert(igt_kmod_is_loaded("intel_display"));
+	}
+
+	igt_describe("Check intel_display is held by i915, then unload both and reload i915.");
+	igt_subtest("unload-display-with-i915") {
+		int ret;
+
+		/* modprobe intel_display: loads alone, nothing uses it yet */
+		display_module_setup();
+		igt_assert(igt_kmod_is_loaded("intel_display"));
+		igt_assert_f(!igt_kmod_is_loaded("i915"), "i915 loaded with display only\n");
+		igt_assert_f(!igt_intel_display_has_holders(),
+			     "intel_display held before i915 was loaded\n");
+
+		/* modprobe i915: display is now used by it */
+		load_and_check_i915();
+		igt_assert(igt_kmod_is_loaded("i915"));
+		igt_assert_f(igt_intel_display_has_holders(),
+			     "intel_display not held by i915\n");
+
+		/*
+		 * rmmod intel_display: refused, i915 calls into display. The
+		 * kernel reports -EWOULDBLOCK while other modules depend on the
+		 * target (libkmod removes non-blocking), -EBUSY otherwise.
+		 */
+		ret = igt_intel_display_try_unload();
+		igt_assert_f(ret == -EWOULDBLOCK || ret == -EBUSY,
+			     "intel_display removed or unexpected error while i915 holds it: %d\n",
+			     ret);
+		igt_assert(igt_kmod_is_loaded("i915"));
+		igt_assert(igt_kmod_is_loaded("intel_display"));
+
+		/* rmmod i915: goes first, intel_display stays behind, unused */
+		igt_assert_eq(igt_intel_driver_unload_keep_display("i915"), 0);
+		igt_assert_f(!igt_kmod_is_loaded("i915"), "i915 still loaded\n");
+		igt_assert_f(igt_kmod_is_loaded("intel_display"),
+			     "intel_display disappeared with i915\n");
+		igt_assert_f(!igt_intel_display_has_holders(),
+			     "intel_display still held after i915 was removed\n");
+
+		/* rmmod intel_display: now it works */
+		igt_assert_eq(igt_intel_display_unload(), 0);
+		igt_assert_intel_driver_and_display_unloaded("i915");
+
+		load_and_check_i915();
+	}
+
+	igt_describe("Check that unloading i915 also removes the intel_display it no longer uses.");
+	igt_subtest("unload-i915-also-unloads-display") {
+		display_module_setup();
+		load_and_check_i915();
+		igt_assert(igt_kmod_is_loaded("intel_display"));
+
+		igt_assert_eq(igt_i915_driver_unload(), 0);
+		igt_assert_intel_driver_and_display_unloaded("i915");
+
+		load_and_check_i915();
+	}
+
+	igt_describe("Reload only the display module, then reload i915 on top of it.");
+	igt_subtest("reload-display-only") {
+		display_module_setup();
+		igt_assert_eq(igt_intel_display_unload(), 0);
+		igt_assert_intel_driver_and_display_unloaded("i915");
+
+		igt_assert_eq(igt_intel_display_load(NULL), 0);
+		load_and_check_i915();
+	}
+
 	igt_describe("Test i915 fault injection");
 	igt_subtest_with_dynamic_f("fault-injection")
 		test_fault_injection();
-- 
2.43.0

