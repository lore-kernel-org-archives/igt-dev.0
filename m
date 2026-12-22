Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E16606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 06:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xq5MHZfw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46F84898A7;
	Tue, 22 Dec 2026 06:12:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCFD010E49F
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 06:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797919850; x=1829455850;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=u3sXl6fjcEdOEJhODCiSqCw325YU1AukcjQv+reYXTE=;
 b=Xq5MHZfwmxW0YGCUGmT6fL/LLFO2UrvrK6Z9tZ/N5QJTLWRAd/yAtVQg
 Tx5eacFpg8n6X9ZrNOHbWfy3+x5bsf3RDceJk3wKxoUfRVLRWMWHoqIZ+
 x8CX//P0RxCONJAfbGuwV93RL1HTzNLceuy4AKE82a0l1tJTgPsSXwKWm
 Gl5JElQOrR2NEOKrrTMp2TdOMM9YNnB42G0AWP1P0TqGjo+6lV4ZX9rSI
 L5pbsuJYrKBhNNk7EaLtTxXdLY+d63uwCpr0CIi8qLAG96XJCiy72TO0/
 BoUwuccUuK91UVNl+446NGJpw1wHzFLK2FMjjoi2oXuy5nI6CpBfqXmTu Q==;
X-CSE-ConnectionGUID: MTZwQNhyRnSv7s/J72xgYA==
X-CSE-MsgGUID: uWpa3kZeTuWXjfE73afU2A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7060204"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7060204"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:10:50 -0800
X-CSE-ConnectionGUID: vwnCqIvvSeO+SmtUTyvCPw==
X-CSE-MsgGUID: keZSqtvhRK2+sKhEdCAK5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18891439"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:10:33 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com,
	Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t] tests/intel/kms_psr2_sf: Check display version for PSR2
 Early Transport
Date: Tue, 22 Dec 2026 11:39:53 +0530
Message-ID: <20261222060953.1976876-1-jeevan.b@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kernel enables PSR2 Early Transport only on display version 20+,
but is_et_check_needed() checks only the sink, so the test fails on
older platforms with an ET capable panel.

v2: Drop the PR sink check, eDP Panel Replay requires ET (Jouni)

Fixes: 5fdd7d834628 ("tests/intel/kms_psr2_sf: Add checks for early transport")
Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr2_sf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/intel/kms_psr2_sf.c b/tests/intel/kms_psr2_sf.c
index 3f9a02e4d..83f59029b 100644
--- a/tests/intel/kms_psr2_sf.c
+++ b/tests/intel/kms_psr2_sf.c
@@ -252,7 +252,8 @@ static bool is_et_check_needed(data_t *data)
 	case PSR_MODE_2:
 	case PSR_MODE_2_SEL_FETCH:
 	case PSR_MODE_2_ET:
-		return psr_sink_support(data->drm_fd, data->debugfs_fd,
+		return intel_display_ver(data->devid) >= 20 &&
+		       psr_sink_support(data->drm_fd, data->debugfs_fd,
 					PSR_MODE_2_ET, data->output);
 	default:
 		igt_assert(false);
-- 
2.43.0

