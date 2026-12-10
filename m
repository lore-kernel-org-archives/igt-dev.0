Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 805CC606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JOPJCAfV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EB1410E2CA;
	Thu, 10 Dec 2026 12:17:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57238112A95
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796905009; x=1828441009;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=/3PpdDvGSXYysqempMVf7XQYdUhNDn+dhEueYqsx4vA=;
 b=JOPJCAfVBphV8rek7sVnP5gxI6C3Rg5iuoxhw3tRMs8L4eur+VF1ZijX
 L63CS1Ss+/XHL+FDbX5LZrnmuapg9/j+FqqGU8XFwWnDT/VjDud/+qm2g
 TSqZMHXaJyJ/I5bDw6BOYQCeZxYZp4ukHG1SrAVjDmSAA+2j1LBK6CS/W
 S7RxwigTSdNWBcnHLJccp8D90pp0SRicn61I00vv+1rlkkVy4OkiaeAz9
 pPg5hXOxfDNYQbYqJymCK/oqoWx5R1bZ0dfL593tqFQN/soT8VlNhiwsk
 b+mWn8A1koYTFb9qQXDHjxxwDYqkGCqKRjQcfAEhsUVkpsChFtmXdcEO4 w==;
X-CSE-ConnectionGUID: qi+blWvYTb28AJogqPrsgg==
X-CSE-MsgGUID: 2tFrlJfhQDmOLicAaJvNag==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5883857"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5883857"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:16:49 -0800
X-CSE-ConnectionGUID: v9gnGI2QQoyUjoUxkYa7XA==
X-CSE-MsgGUID: YL1h5RSrT9W53WM2aQ6dsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15528235"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:16:47 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, sk.anirban@intel.com,
 kamil.konieczny@linux.intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH] tests/intel/xe_err_injection: Ignore correctable error
 threshold crossed warning
Date: Thu, 10 Dec 2026 17:46:36 +0530
Message-Id: <20261210121636.2514467-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Injecting correctable errors can cross the error counter threshold, and
the driver then logs:

  [drm] [RAS]: counter threshold crossed, 1 new errors

This warning is expected, so add it to the dmesg ignore regex used for
the correctable error subtests.

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
 tests/intel/xe_err_injection.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index 78974ee3c..eaf5db7aa 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -289,7 +289,9 @@ static void ignore_aer_in_dmesg(void)
 /* Dmesg regex to inform igt_runner not to treat the expected correctable error messages as failures */
 static void ignore_corr_err_in_dmesg(void)
 {
-	igt_emit_ignore_dmesg_regex("SIGID=203 CORRECTED");
+	const char *corr_msg = "SIGID=203 CORRECTED"
+			       "|counter threshold crossed";
+	igt_emit_ignore_dmesg_regex(corr_msg);
 }
 
 static bool uncorr_error_recovered;
-- 
2.34.1

