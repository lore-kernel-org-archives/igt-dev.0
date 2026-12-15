Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAAB606A322
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aaYINBaf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75AB710ECE3;
	Tue, 15 Dec 2026 16:21:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1BD810ECD7
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 16:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797351610; x=1828887610;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=HNuYLjpwxbjZ615svq92OrkPgzaWutzcd5iILJI6Xzs=;
 b=aaYINBafrxV4pHcBk+S1znP08a13lFZInHfT9yl8oBzwakfR0VW4IkjP
 zJSDRvHr9+8sohcmEOMt8oalYElPm0yGQdRhKydJRODci+Pu3oEzXSpX2
 RoiMBy+GjQy7LStK9h3ruNT5OQ6VMUvwJUODPFQNVyZ5iU0kB+ZkSOOle
 f6KPDBC1Cuw13HySk6eun4cuctPzuBOQK7bq1Zn+IhGgoJRSJ7V/Jmxdf
 zawIGgnQxjVltMT2VjLeHMEXkZmdyQPa55fLx6+GUkf7mOojQxoE2fqJ9
 CL2x7XPLcs4uj/PcJ1tj1v5nPW6TQ6DGfOxLbfhBa7oi7FUd2XYzAR4iT w==;
X-CSE-ConnectionGUID: tbYufy4SR5ecuNFKBMJQ6A==
X-CSE-MsgGUID: Xea5ZvaXRdmAhblKPMVxcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="143422"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="143422"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 08:20:09 -0800
X-CSE-ConnectionGUID: 7tnei8FSReqHAU7hylrP0A==
X-CSE-MsgGUID: KD006XXNQ+OncFDAnDEDhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18692548"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 08:20:08 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jakub1.kolakowski@intel.com, piotr.piorkowski@intel.com,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t] tests/intel/xe_exec_reset: Wait for async GT reset
 before exiting
Date: Tue, 15 Dec 2026 17:20:03 +0100
Message-ID: <20261215162003.3822637-1-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The gt_reset() helper periodically queues asynchronous GT resets.
After its threads are joined, the final reset may still be queued or
running when the test exits, which may impact subsequent tests.

Issue a synchronous reset after joining the threads to wait for the GT
reset worker to finish. This may trigger an extra reset if none is
pending, but leaves none pending on test exit. Skip this for
RESET_SYNC_MODE, where resets are already synchronous, and
FAULT_INJECT_STRESS, which may wedge the device.

Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9975
Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Suggested-by: Piotr Piorkowski <piotr.piorkowski@intel.com>
Cc: Jakub Kolakowski <jakub1.kolakowski@intel.com>
Cc: Piotr Piorkowski <piotr.piorkowski@intel.com>
---
 tests/intel/xe_exec_reset.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tests/intel/xe_exec_reset.c b/tests/intel/xe_exec_reset.c
index 2dda4a907..923df21ca 100644
--- a/tests/intel/xe_exec_reset.c
+++ b/tests/intel/xe_exec_reset.c
@@ -1031,6 +1031,9 @@ gt_reset(int fd, int gt, int n_threads, int n_sec, unsigned int flags)
 	for (i = 0; i < n_threads; i++)
 		pthread_join(threads[i].thread, NULL);
 
+	if (!(flags & (FAULT_INJECT_STRESS | RESET_SYNC_MODE)))
+		xe_force_gt_reset_sync(fd, gt);
+
 	igt_info("number of resets %d, submissions %d, submit fails %d vm_recreate %d\n",
 		 num_reset, num_submit, num_submit_fail, num_vm_recreate);
 
-- 
2.53.0

