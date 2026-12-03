Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A3F606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T1BRVx3r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76E7D10E701;
	Thu,  3 Dec 2026 13:42:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A64CB10E701
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 13:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796305256; x=1827841256;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=AQsHhFiUA73LGvjmiDPzMZfuRxFcPXg+sHnxgpdpmYU=;
 b=T1BRVx3rohlYxsj8eq4npL//81sYwfyxnyFTV4dmcp9CDb2Uz+EeyAEg
 jEchy3fLtfdRBINW5eLEhpJ3q/iqNjxtGTm5wcvkUjCfQUlp+Weho8rfN
 BE9mNHLw1ZfKdKUv3qtB2gcMPqCpX6Fj+bfyXKy2IIA/Op7SCgdfEaJGy
 V42msf1cRTpHTd19M775xQCJoVvIrCnrUD1gQxEhmT7WvIu5XuGhY2clH
 WuqrgBBuLSbXQ996xNe9fkPjYHLvEViHeNH2Uy1Wha9X4b7sbxzSnWwVl
 o19jEyhBI7oKF71DamU83FS5pODUb4Ddo6mpG9XILFT/Rrcqgfh/Uc1CG Q==;
X-CSE-ConnectionGUID: xsRIaoF8RS2a+wJdIK/b7w==
X-CSE-MsgGUID: 65IiFU4tQ56df9D4/k8hGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5146459"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5146459"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:40:35 -0800
X-CSE-ConnectionGUID: k0sebfbnRS+GF8GEqazd6A==
X-CSE-MsgGUID: A/IMbcqAQyWEl+k0OwstGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13885169"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:40:34 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, sk.anirban@intel.com,
 kamil.konieczny@linux.intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH] tests/intel/xe_err_injection: Ignore correctable error
 messages in dmesg
Date: Thu,  3 Dec 2026 19:10:24 +0530
Message-Id: <20261203134024.2439400-1-ravi.kishore.koppuravuri@intel.com>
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

The correctable error injection subtests deliberately trigger errors
that the driver logs at error level with SIGID=203, e.g.:

  [drm] *ERROR* SIGID=203 CORRECTED (010200180000000100000000)
  [Hardware Error]: CORE_COMPUTE: error detected

Emit an ignore-dmesg regex matching these messages so igt_runner does
not treat the expected logs as failures. Use a dedicated helper rather
than the AER one, as no AER recovery is involved here.

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
 tests/intel/xe_err_injection.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index 74ae9b243..78974ee3c 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -286,6 +286,12 @@ static void ignore_aer_in_dmesg(void)
 	igt_emit_ignore_dmesg_regex(aer_msg);
 }
 
+/* Dmesg regex to inform igt_runner not to treat the expected correctable error messages as failures */
+static void ignore_corr_err_in_dmesg(void)
+{
+	igt_emit_ignore_dmesg_regex("SIGID=203 CORRECTED");
+}
+
 static bool uncorr_error_recovered;
 
 /**
@@ -470,6 +476,8 @@ static void test_inject_core_compute_corr_error(struct xe_mmio *mmio, int fd,
 		}
 	}
 
+	ignore_corr_err_in_dmesg();
+
 	for (uint32_t i = 0; i < ntimes; i++) {
 		igt_debug("****** Injection iteration: %u ***********\n", i + 1);
 		inject_core_compute_corr_error(mmio, fd);
-- 
2.34.1

