Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0A8606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 05:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uq4pIC3/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B6AA10E71F;
	Fri, 18 Dec 2026 05:33:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2542C10E71F
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 05:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797571937; x=1829107937;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=3bZN+wMiNnKFAXLU488+LTijYp7U9NFE4hHeuEyALQ8=;
 b=Uq4pIC3/B/oF0yhcWasuOtSYJY/RuPJEs9R7WHW39cs2mc7jf6FSIlmN
 ooCUt6amILIQM2rJNaINi3PpP+l8nMd8cT2Dl2SZp/+2j/lBMgzjg9AHN
 HpR+Gu2PnSVaiJFwBh+1nQwn3s4Vopw45nUiDQfLpVYtbV2N04d9aFYLs
 uz/+C0MN4iqsStLJU5Y2Ca4zHbBlTkd4qzyLPziTKHXpVAaHlO1gpFeYY
 VsksaZ1IqU+dS9yO8YDokV00qzIHhpw2jfaUrixZ9s+LY7kn5v+kQUBG1
 OTxmIGLHfys6s+4oppr0BLfc6ZV1by5ZLo0lICS6ZF0+zGVq7vApKnPXk Q==;
X-CSE-ConnectionGUID: 4lLHLPumRsqQ7zaMAst5rg==
X-CSE-MsgGUID: d5D0pYU/QHWvJFbAfpLhiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6736396"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6736396"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:32:17 -0800
X-CSE-ConnectionGUID: eetEVicPTDCEKiQdGhG3eg==
X-CSE-MsgGUID: EG1Bi6MQRJOb0O8MHkO5cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18421137"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:32:15 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: karthik.b.s@intel.com,
	Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t] tests/intel/kms_joiner: Initialize pipe used in dynamic
 subtest name
Date: Fri, 18 Dec 2026 11:01:33 +0530
Message-ID: <20261218053133.1186794-1-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

switch_modeset_ultra_joiner_big_joiner() uses an uninitialized pipe in
the dynamic subtest name, giving unstable subtest names. The test always
uses pipe A (see set_joiner_mode()), so initialize it to PIPE_A.

Fixes: 11b187785ad4 ("tests/intel/kms_joiner: switch modeset between uj and bj")
Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_joiner.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/intel/kms_joiner.c b/tests/intel/kms_joiner.c
index fce24f2bd..aa7e67202 100644
--- a/tests/intel/kms_joiner.c
+++ b/tests/intel/kms_joiner.c
@@ -223,7 +223,7 @@ static void switch_modeset_ultra_joiner_big_joiner(data_t *data, igt_output_t *o
 	drmModeModeInfo uj_mode;
 	int status;
 	bool ultrajoiner_found;
-	enum hardware_pipe pipe;
+	enum hardware_pipe pipe = PIPE_A;
 	bool force_joiner_supported;
 
 	drmModeConnector *connector = output->config.connector;
-- 
2.43.0

