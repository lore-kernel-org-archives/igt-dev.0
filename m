Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420C2606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 05:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N26sFMMF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F127610E48A;
	Fri, 18 Dec 2026 05:27:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11B5010F1F0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 05:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797571596; x=1829107596;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Xfrq+8cBL8UOc216K9g9V+UDJqR5Cf7Bja03BK7Kk1I=;
 b=N26sFMMFVi+XQrs7Vy2O/ETE4khBxsRrGNS+2ky14s0Pgc+JTpktExUp
 BaDAClcoEp4/Vuh1uZ4xzE91GBld5V2ANwQQAM0GuFWQbqSeDuZ1LMV/s
 hhTAKnJUMrGpUyx9EvP4b8VlpYRcMaDdKMBVuR34YFbL1Uz0c+nuAqgVt
 kYqKMZ2Kp+rs5BYTESOmMosIjpaP81ejMKNYDOD46NWM5Y6wweSdI38pB
 jWGVXB4bzdNjHuIjoz0IxpQmMPSNbyI5mh2A4j8m0Rc7iyJulwSFbCRwh
 n8B9JGczfMHDqMZ4hf4y1g3YHJp9zyW8k49AACBeIsxLC8ipN2Jz2wr9s w==;
X-CSE-ConnectionGUID: CrkR2uULQoym9amjJhaHbQ==
X-CSE-MsgGUID: k9Uc1DtLT4+lGL7DqgDRCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1479451"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1479451"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:26:36 -0800
X-CSE-ConnectionGUID: JChnvn2FS9ORICuXB7OCsg==
X-CSE-MsgGUID: y5qufPBmTGmoOFeTRHw1ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18178041"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:26:34 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com,
	Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t] tests/intel/kms_psr2_sf: Compare display version,
 not devid
Date: Fri, 18 Dec 2026 10:55:53 +0530
Message-ID: <20261218052553.1183173-1-jeevan.b@intel.com>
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

sel_fetch_pipe_combo_valid() compares the PCI device id against 14,
which is never true, so the PSR2 pipe A restriction for display < 14
(except ADL-P) is never applied. Use intel_display_ver() instead.

Fixes: c412067a7b57 ("tests/intel/kms_psr2_sf: Check pipe and output validity for Selective Fetch test")
Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr2_sf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/intel/kms_psr2_sf.c b/tests/intel/kms_psr2_sf.c
index fa7090ce8..3f9a02e4d 100644
--- a/tests/intel/kms_psr2_sf.c
+++ b/tests/intel/kms_psr2_sf.c
@@ -1046,7 +1046,8 @@ static void cleanup(data_t *data)
 
 static bool sel_fetch_pipe_combo_valid(data_t *data)
 {
-	if (data->devid < 14 && !IS_ALDERLAKE_P(data->devid) && data->crtc->hardware_pipe != PIPE_A)
+	if (intel_display_ver(data->devid) < 14 && !IS_ALDERLAKE_P(data->devid) &&
+	    data->crtc->hardware_pipe != PIPE_A)
 		return false;
 
 	if (data->output->config.connector->connector_type == DRM_MODE_CONNECTOR_eDP &&
-- 
2.43.0

