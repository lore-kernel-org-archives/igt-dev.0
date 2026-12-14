Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B51F606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 05:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KVe1YsQf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D738E10E1C5;
	Mon, 14 Dec 2026 05:32:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DA9C10E2EB
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 05:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797226308; x=1828762308;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MJds51qPFgBKXZskI9UUUd6F9oCo99I10BdxUobReQY=;
 b=KVe1YsQfXyn3bzOyuFg2E7x7953dAiHM5hQnk+BVnUui3Jwxvrq+d7no
 vhdAP/ILHHvClxmuae0hpVDHnTxMyYUqbdZo+fhb5+YF1G9WnOS4yengf
 uW3mH/fCh3iAVVPliPINh9phwEDvc/wdfbAjaDAxNQDgHlxoGoRmAjvpq
 z1z6UIlqZlg5eu6ISd99FI0bMk/CyFUxUQYTOvRi57BQ1qXT4KMmQpz9R
 Sf9V5TcwVat8SwRyIXIUUeZtLv+7Fr39Phx+Q6nbCXo+tXFKl5ovw0CRw
 5LQtyMYi7Ex+LNy0jZQlkY2cpuDm+Bjke4fdILs+uOTTq1OvD9CTsga/x g==;
X-CSE-ConnectionGUID: I77cyi6wQiqkEFznTWQEiQ==
X-CSE-MsgGUID: 8j9JZYjnRPyQJlHR2K5SYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6234838"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6234838"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 21:31:48 -0800
X-CSE-ConnectionGUID: Cr2UFHlNS2KoVaoR46A2mA==
X-CSE-MsgGUID: aGPbMx47RV6PrGtdyXJ8nA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16543870"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 21:31:47 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, sk.anirban@intel.com,
 kamil.konieczny@linux.intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v2] tests/intel/xe_err_injection: Ignore correctable error
 threshold crossed warning
Date: Mon, 14 Dec 2026 11:01:35 +0530
Message-Id: <20261214053135.2527719-1-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210121636.2514467-1-ravi.kishore.koppuravuri@intel.com>
References: <20261210121636.2514467-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Sk Anirban <sk.anirban@intel.com>
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 tests/intel/xe_err_injection.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index 78974ee3c..86b5e28aa 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -289,7 +289,9 @@ static void ignore_aer_in_dmesg(void)
 /* Dmesg regex to inform igt_runner not to treat the expected correctable error messages as failures */
 static void ignore_corr_err_in_dmesg(void)
 {
-	igt_emit_ignore_dmesg_regex("SIGID=203 CORRECTED");
+	const char *corr_msg = "SIGID=203 CORRECTED"
+			       "|RAS.: counter threshold crossed";
+	igt_emit_ignore_dmesg_regex(corr_msg);
 }
 
 static bool uncorr_error_recovered;
-- 
2.34.1

