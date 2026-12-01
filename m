Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2AF606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 17:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nfZTxIqD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2ABE10EA5B;
	Tue,  1 Dec 2026 17:39:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DC6810FB67
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 17:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796146698; x=1827682698;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=0VBvbBuNJM62HdbgP3fgBYhlPhVEbyGfaPfzxpRrat0=;
 b=nfZTxIqD8cT2PR3syfhyA1crRBDZRBhlSpsMpiTImS6J5/0McNjwpGIV
 YqTSR2CPlpXPaoI+sRmNdZqbFScsAC5+h15PMhVORodtTw/QtKDGrMjJw
 9O6gZl2TmtFA9+EBU3hVzphLcoTbbLA6rCtB5QoPklLfFVyDI1JuboXKM
 2xcbsXXenCGxAvdGKqKKsG2kaH4pm/xFEHiRDyYeBFbeqsS4FJATA4I8Y
 OajfuKXYpNWS/m+GauT6/GYiqbGYzWZMgdYwbg07F+U6hWtmCZwji6x0G
 598pAY5qjNZykspQTsxCECd+3EHIp41DE8FUNsRzBNpNHHLNAtV13K3GE Q==;
X-CSE-ConnectionGUID: BciA42kRTqmL0zK568+m6g==
X-CSE-MsgGUID: 1qFz/VwaQVCIiq4Ls4d3qA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5054285"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5054285"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:38:17 -0800
X-CSE-ConnectionGUID: KaUFZjGJR6yziC9pA85l4A==
X-CSE-MsgGUID: VjvXMuFaT6KdZ2pZKjqWMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13281393"
Received: from nuc7i7bnh.iind.intel.com ([10.190.216.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:38:15 -0800
From: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 karthik.poosa@intel.com, raag.jadav@intel.com, soham.purkait@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
Subject: [PATCH i-g-t v3] tests/intel/i915_pm_rpm: Print reason for skipping
 PC8 subtest
Date: Tue,  1 Dec 2026 23:00:02 +0530
Message-Id: <20261201173002.582665-1-hiresh.kumar.yadav@intel.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gem-execbuf-stress-pc8 skips with only "Test requirement: has_pc8",
which doesn't tell the user why PC8+ support is unavailable.

Record the specific reason in setup_pc8() (unsupported platform,
PC8+ residency MSRs not readable, or package C-states limited by
BIOS) and print it when skipping.

v2:
- Drop unreachable skip reason (Anirban)
- Use neutral reason when PC8+ C-states aren't enabled (Anirban)
- Drop cause when residency MSRs are unreadable (Anirban)
- Removed printing platform/codename (Anirban)

v3:
- Reword skip reason (Anirban)

Signed-off-by: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
---
 tests/intel/i915_pm_rpm.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/tests/intel/i915_pm_rpm.c b/tests/intel/i915_pm_rpm.c
index b4da27b21..510f4623c 100644
--- a/tests/intel/i915_pm_rpm.c
+++ b/tests/intel/i915_pm_rpm.c
@@ -131,6 +131,7 @@ enum plane_type {
 int drm_fd, msr_fd, pc8_status_fd;
 int debugfs;
 bool has_runtime_pm, has_pc8;
+static const char *pc8_skip_reason;
 struct mode_set_data ms_data;
 
 /* Stuff used when creating FBs and mode setting. */
@@ -222,15 +223,24 @@ static bool supports_pc8_plus_residencies(void)
 
 	rc = pread(msr_fd, &val, sizeof(uint64_t), MSR_PC8_RES);
 	if (rc != sizeof(val))
-		return false;
+		goto no_msr;
 	rc = pread(msr_fd, &val, sizeof(uint64_t), MSR_PC9_RES);
 	if (rc != sizeof(val))
-		return false;
+		goto no_msr;
 	rc = pread(msr_fd, &val, sizeof(uint64_t), MSR_PC10_RES);
 	if (rc != sizeof(val))
+		goto no_msr;
+
+	if (!igt_pm_pc8_plus_residencies_enabled(msr_fd)) {
+		pc8_skip_reason = "PC8+ package C-state support unknown (BIOS-limited or MSR unreadable)";
 		return false;
+	}
 
-	return igt_pm_pc8_plus_residencies_enabled(msr_fd);
+	return true;
+
+no_msr:
+	pc8_skip_reason = "PC8/PC9/PC10 residency MSRs not readable";
+	return false;
 }
 
 static uint64_t get_residency(uint32_t type)
@@ -550,8 +560,10 @@ static void setup_pc8(void)
 	has_pc8 = false;
 
 	/* Only Haswell supports the PC8 feature. */
-	if (!IS_HASWELL(ms_data.devid) && !IS_BROADWELL(ms_data.devid))
+	if (!IS_HASWELL(ms_data.devid) && !IS_BROADWELL(ms_data.devid)) {
+		pc8_skip_reason = "PC8+ residency is only supported on Haswell/Broadwell";
 		return;
+	}
 
 	/* Make sure our Kernel supports MSR and the module is loaded. */
 	igt_require(modprobe("msr") == 0);
@@ -1147,7 +1159,7 @@ gem_execbuf_stress_subtest(int rounds, int wait_flags,
 	igt_require_gem(drm_fd);
 
 	if (wait_flags & WAIT_PC8_RES)
-		igt_require(has_pc8);
+		igt_require_f(has_pc8, "%s\n", pc8_skip_reason);
 
 	i = 0;
 	batch_buf[i++] = MI_NOOP;
-- 
2.54.0

