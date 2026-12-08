Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC86B606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 02:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZIGY2rX5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C6BE10E6C6;
	Tue,  8 Dec 2026 02:52:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6116810E3BD
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 02:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796698240; x=1828234240;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=6jOhw8Rju+ehCz7NdqMku8RRTauwh4lE9VJBKkzTQsQ=;
 b=ZIGY2rX5Un/HbYjoxxJGcp3XR20XGNSBQg3HChuoc4Hz3l4sVu1/xDZy
 l0khs+uEb/0ZYO05RFNzhfc71yXoYBVWpI3uawY+3wFVyJyXfOdqLe4KE
 we2lqWM7lgWdU7OCZwQ1Drylnnyw9RCIROA82XpvbNhbZEMJeeo2M6USy
 hZrX8faZsi/RnnjjfqDezKiwORcNiOsCFR6+ngjakzI0IXfPD0tykJ7P9
 c8Yz1HnYarKae5e3p9FIuOXdErh2gEsOc08g6eWzYXBcPMjHgcT/mSqaN
 XOnD7eSNkD85v4x1OXfHeGSWLySFMqo+k+Dyi81Vkn+KaBi1mROEip3Me w==;
X-CSE-ConnectionGUID: eISPhoxYTEyZpBwDWrCwvw==
X-CSE-MsgGUID: wjH2jb2MSeG7V3CvmuUcbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5490062"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5490062"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 18:49:16 -0800
X-CSE-ConnectionGUID: TtgWjfPjTve4yhFDYSZ/JQ==
X-CSE-MsgGUID: sxBn4PkqR7+swt+4MuB7Bw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15073739"
Received: from shawnle1-z890-eagle-wifi7.itwn.intel.com ([10.225.64.208])
 by orviesa001.jf.intel.com with ESMTP; 07 Dec 2026 18:49:14 -0800
From: Lee Shawn C <shawn.c.lee@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Naladala Ramanaidu <ramanaidu.naladala@intel.com>,
 Lee Shawn C <shawn.c.lee@intel.com>
Subject: [PATCH v12 0/2] tests/kms_vrr: Add full-range refresh rate testing
Date: Tue,  8 Dec 2026 02:47:21 +0000
Message-ID: <20261208024723.1497959-1-shawn.c.lee@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

 tests/kms_vrr.c | 155 +++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 122 insertions(+), 33 deletions(-)

-- 
2.53.0

