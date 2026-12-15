Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B41606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 13:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mV+dm48C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E998F10E8A7;
	Tue, 15 Dec 2026 13:09:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC0AE10E8A7
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 13:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797340091; x=1828876091;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Pbmz/sm9s/6yRMy0h81ZCry2rjjPZGp7v0t8HbfhiPA=;
 b=mV+dm48CnoQD0H1Yz0usknAVYHSrGo8ecaVZ9kLDOJOwKWj31WCLlrUI
 cfMHe+giauR4WM9IDNkXEje1M0fjgHFIlLjh5VPFbnQa5h2yJclKNF86s
 XzPWIpUOYqaORH/3YnvirBqgVBeAUb1cMTDOfPi8o6aau8PPLgJQIp7Yw
 11HcFQxnvBc2gk2t8Y7zZiHD8Zo/eNqBYHrjxF8x4JrCjIo0e4YkpF7eE
 Gld20+lyj4VGWKFfCqaTqXG+eIW9xUfbqPxNS6PsXAm0l3twWu8eQ+PmZ
 pvZ4mOQwBn2tbnC9GvbShUvgPP6e8seZWA5xAMIsD/7CASsfcY9mKfaBN g==;
X-CSE-ConnectionGUID: ahZj07nqQzyQ/UIu8vLWuw==
X-CSE-MsgGUID: 06xSqzSNTrm0eGTfPvhJoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6268030"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6268030"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 05:08:10 -0800
X-CSE-ConnectionGUID: BHUVafGFQ6SB6q0nDrgYkw==
X-CSE-MsgGUID: 3DA/uQqYQ2CarXaWkGgauQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17247005"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 05:08:09 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com,
	Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH i-g-t] lib/igt_psr: Skip the test when PSR is disabled with
 joiner
Date: Tue, 15 Dec 2026 13:08:05 +0000
Message-ID: <20261215130805.2988944-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On display version 20+ the kernel keeps PSR and Panel Replay disabled
on joined pipes, because the DSBs of the joined pipes are not
synchronised for the trans push. It reports that in the PSR status as
"Trans push not supported with joiner".

The tests waiting for PSR entry then fail:

  CRITICAL: Failed assertion: psr_wait_entry(data->debugfs_fd, data->psr_mode, data->output)

Skip instead, as is done when the PSR setup timing is not met.

Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 lib/igt_psr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/igt_psr.c b/lib/igt_psr.c
index 7e50c3dc6..d05093837 100644
--- a/lib/igt_psr.c
+++ b/lib/igt_psr.c
@@ -124,6 +124,8 @@ static bool psr_active_check(int debugfs_fd, enum psr_mode mode, igt_output_t *o
 
 	igt_skip_on(strstr(buf, "PSR setup timing not met"));
 
+	igt_skip_on(strstr(buf, "Trans push not supported with joiner"));
+
 	active = strstr(buf, state) ||
 		 (c && (c->connector_type == DRM_MODE_CONNECTOR_DisplayPort) &&
 		  strstr(buf, "SU_STANDBY"));
-- 
2.43.0

