Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F70A606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 05:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QNtX20R7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 417D110E0BC;
	Wed,  9 Dec 2026 05:51:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B74F310E0BC
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 05:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796795414; x=1828331414;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=087cjcbbUBrY4IzrIS6jyDZmRHFGNKXFlJxN4LbuYmY=;
 b=QNtX20R7W6cLp3qoVMfsoiAXPLVJPnrvRPz1fiA5TYq10ZQgaK5bESWJ
 VfeBGDBU97RYWtHLOJZ36iQr9OjQJfSngIfW/0Ox6721QsFyPYEo5Psqu
 9yrOrqP1NFYs2gxFVsTnpZD2a3TWHMCxN1gVp+YF5+xUvSan3fgrR3ImZ
 tIiGSBXoG6clxcRXryxYg5GiURXPyZ7ojKPh2uI9RDUJoD7NYf/TdsOPB
 t8YMluZDHibWaN9ele3FmvIJaVfG8Ikmtvd8R+J8Q7k6aKE68easqhZNA
 w2MbNsTbh8gL4K45fVjJx1Cs+NgVyN9TqNaF2eWv6PRd0Vyr6D+LwfquO g==;
X-CSE-ConnectionGUID: bpXuq7sYQ4eHATCqzGl5EQ==
X-CSE-MsgGUID: GZ4tkYhoQoO3mpcMp4in3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5671493"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5671493"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 21:50:13 -0800
X-CSE-ConnectionGUID: iz4cSb+iSbKvvlevzoWHjQ==
X-CSE-MsgGUID: askBLtPBRcSKH8LuTYgCeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15088991"
Received: from shawnle1-z890-eagle-wifi7.itwn.intel.com ([10.225.64.208])
 by fmviesa004.fm.intel.com with ESMTP; 08 Dec 2026 21:50:13 -0800
From: Lee Shawn C <shawn.c.lee@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Naladala Ramanaidu <ramanaidu.naladala@intel.com>,
 Lee Shawn C <shawn.c.lee@intel.com>
Subject: [PATCH v13 0/2] tests/kms_vrr: Add full-range refresh rate testing
Date: Wed,  9 Dec 2026 05:48:19 +0000
Message-ID: <20261209054821.1548023-1-shawn.c.lee@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series extends kms_vrr to validate hardware stability across the
entire VRR refresh rate spectrum, rather than only fixed step increments.

The first patch reverts a previous workaround that started virtual RR
tests above the midpoint to avoid mode fallback. This workaround is no
longer needed once full-range testing is in place.

The second patch introduces a 'full-range' testing mode to kms_vrr.
When enabled, the test iterates from maximum down to minimum refresh
rate (stepping by 1Hz), covering all supported rates within the VRR
range. For eDP displays, the test is skipped if the panel does not
support multiple refresh rates. Standard behavior (min-to-max with
defined step size) is preserved for existing subtests.

Lee Shawn C (2):
  Revert "tests/kms_vrr: Start virtual RR test above midpoint to avoid
    mode fallback"
  tests/kms_vrr: add top-down/bottom-up full range virtual RR subtests

 tests/kms_vrr.c | 172 ++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 139 insertions(+), 33 deletions(-)

-- 
2.53.0

