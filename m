Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A85606A6AC
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n5RFRtcQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4427610EDDA;
	Fri, 11 Dec 2026 06:27:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA90A112307
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 06:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796970411; x=1828506411;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=bNwZyTXJM62Thn+LO2qLV9ZObmUHjZkn7TvSE8BHChQ=;
 b=n5RFRtcQ0F2diWVyaLZt+cpgJkZ8hNmJum5bv1AHLe3Pgy97IU0zbv83
 JG5I0N8wVB6IncIuuPQBO4A5n8JVgV8mPrOTNnB+cmfhrqDgtnL+xdj2u
 iKUe7oC++5a46p3uIuBHcAKF+EKwulIBUsGmh5dcJvJooyKKffMDBVDMl
 761Z284b28D1gtH9Rv42a5O8FVBfYNo4XkzWjM2dls1yQN7exAnsIq+Yj
 tmUydcxgDKoRuDpnIvBaT9a8W+MWXF31Hmj0AFg0D5bWmUD53cFEBJViA
 WrqgUWD4U25aSBKwWx5QOBTD9oL8ypbcxVqh8IcyHwjQV2/IZ8sCfwHGh Q==;
X-CSE-ConnectionGUID: odcXF6r0S/aMnHtzFrAX8Q==
X-CSE-MsgGUID: p5NOTzjiSFa/hw61vNgTVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5901930"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5901930"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 22:26:51 -0800
X-CSE-ConnectionGUID: zjoGkTe6RCmgr822Zofwfw==
X-CSE-MsgGUID: 13AtSDWMQmSd0ecKtKRPag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17491658"
Received: from naveena-super-server.iind.intel.com ([10.190.238.67])
 by fmviesa011.fm.intel.com with ESMTP; 10 Dec 2026 22:26:50 -0800
From: kolanupaka.naveena@intel.com
To: igt-dev@lists.freedesktop.org,
	kolanupaka.naveena@intel.com
Subject: [PATCH i-g-t] intel-ci: Block xe_compute@eu-busy-10s test
Date: Fri, 11 Dec 2026 11:56:42 +0530
Message-ID: <20261211062642.3491093-1-kolanupaka.naveena@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kolanupaka Naveena <kolanupaka.naveena@intel.com>

xe_compute@eu-busy-10s test expected to be skipped on PTL as it requires
multiple CCS engines. Hence adding it to blocklist.

Signed-off-by: Kolanupaka Naveena <kolanupaka.naveena@intel.com>
---
 tests/intel-ci/xe.ptl.core.blocklist.txt | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tests/intel-ci/xe.ptl.core.blocklist.txt b/tests/intel-ci/xe.ptl.core.blocklist.txt
index 30978ad60..16af3415a 100644
--- a/tests/intel-ci/xe.ptl.core.blocklist.txt
+++ b/tests/intel-ci/xe.ptl.core.blocklist.txt
@@ -64,6 +64,7 @@ igt@xe_pm@d3hot-i2c
 ##################################################################
 igt@xe_compute@ccs-mode-basic
 igt@xe_compute@ccs-mode-compute-kernel
+igt@xe_compute@eu-busy-10s
 #################################################################
 # Expected skips as the tests are not supported on PTL
 ##################################################################
-- 
2.43.0

