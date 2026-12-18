Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F4C606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 05:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VWMk17Q5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87C4010E0C2;
	Fri, 18 Dec 2026 05:19:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52F4A10F1E5
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 05:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797571102; x=1829107102;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Rm1+OcChXnVRz0Diq65avUHKeJHRfOyEwLyQqzS1Fo0=;
 b=VWMk17Q5H9VVtw+A/T6eI4MzdBGBBHgJH+rIYgMvl62KmcgQGX4A2TXc
 PYgkPH0WHh3jJcs0Ur0lsJibmXn6wQ55HrfXGS52WIMQz+Me/axdOuXnQ
 Jii1LKxe1VxoffnPZSTBB/8v1jw5sV0jA4KxTFBa1WLsoIuJDmI1qYJR1
 2kUAbFSX6YjcPV+uCQunUfa85teLPxK0QdFl/7nlo23ZdokoLR+8uLYVQ
 NgIq3lTHzSK8d4pkuJKXg2z9/xnwBbZmBFiBPRb2vV961S71RE6O0i7If
 VQvEaQAuPSpWAdTjegn6R91Yr8TxH291gcAmD6iixlAHFwFNlnLEKaoqi A==;
X-CSE-ConnectionGUID: BxVjBQk9T76JmSOat1DMWQ==
X-CSE-MsgGUID: wX0gAOMTT12lQt81++UJHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="181536"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="181536"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:18:22 -0800
X-CSE-ConnectionGUID: n3rykXG+R42j4Ja6jb5kSQ==
X-CSE-MsgGUID: N3JHjhEHQ0i1SyT9P4xV0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17641625"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:18:20 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com,
	Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t] tests/intel/kms_psr2_sf: Fix Early Transport check
 conditions
Date: Fri, 18 Dec 2026 10:47:38 +0530
Message-ID: <20261218051739.1178797-1-jeevan.b@intel.com>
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

The kernel enables Early Transport only on display version 20+ and, for
Panel Replay, only when the sink supports it. is_et_check_needed()
checks neither for PR and skips the display version check for PSR2,
so the test fails on panels/platforms where ET is not expected.

Fixes: 0ae852cb50eb ("tests/intel/kms_psr2_sf: Drop Early Transport flag from data_t")
Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 tests/intel/kms_psr2_sf.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/tests/intel/kms_psr2_sf.c b/tests/intel/kms_psr2_sf.c
index fa7090ce8..32ab49729 100644
--- a/tests/intel/kms_psr2_sf.c
+++ b/tests/intel/kms_psr2_sf.c
@@ -239,16 +239,18 @@ typedef struct {
 static bool is_et_check_needed(data_t *data)
 {
 	/*
-	 * ET is supported only on eDP.
+	 * ET is supported only on eDP with display version 20+.
 	 */
 	if (data->output->config.connector->connector_type !=
-	    DRM_MODE_CONNECTOR_eDP)
+	    DRM_MODE_CONNECTOR_eDP ||
+	    intel_display_ver(data->devid) < 20)
 		return false;
 
 	switch (data->psr_mode) {
 	case PR_MODE_SEL_FETCH:
 	case PR_MODE_SEL_FETCH_ET:
-		return true;
+		return psr_sink_support(data->drm_fd, data->debugfs_fd,
+					PR_MODE_SEL_FETCH_ET, data->output);
 	case PSR_MODE_2:
 	case PSR_MODE_2_SEL_FETCH:
 	case PSR_MODE_2_ET:
-- 
2.43.0

