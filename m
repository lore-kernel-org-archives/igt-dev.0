Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBC9606A32D
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 17:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cnr3ZGDk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F3BE1130CA;
	Fri,  4 Dec 2026 17:41:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C647112F9D
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 17:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796406025; x=1827942025;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=fvsR+5y5jbZ/HNf/AMZ2SIjHv3pI38Zt7OhIsPG37ZQ=;
 b=Cnr3ZGDkmv/XzA1wSyayYIvmTmi97kUKmviO/KjOVoma7KMIJOHUzvgq
 g2FKARdi/ubCLn9/hWEPJmyKwTWUqWXKue3prrYjS5oS+edhHzTsA2TwH
 1jFEpcIT/eXf2bjBfIEDNs4HGT6sKbYL43wwePpmyW6ovgCyGAG5t7acC
 SsgWfY2OCXrV1yls9MYk6irrzfMf/g/VGJWY4KjcO9o/tXxTHDyyDtsCq
 UU8j3AOhw5tdByjGNEiEQdSlLtVQZjGhS/glPhwaXPAJDfw2JjdWvqaeQ
 OZZWn0rLHNx0+pWoWqXMb0DwMEydhGcI11fA6wK4QRg2YRUUScpzLtSRt Q==;
X-CSE-ConnectionGUID: XEY2/RnNQXaMXh4WZjP9vw==
X-CSE-MsgGUID: mI/KHtIwTKiReqgu2Ltf+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5405675"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5405675"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:40:25 -0800
X-CSE-ConnectionGUID: we7gPS3jQg2lpo9JXGMoTg==
X-CSE-MsgGUID: LXe88FGPQUyTA8P9/ylYig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14035397"
Received: from dev-417.igk.intel.com ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:40:23 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Karthik B S <karthik.b.s@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>,
 =?UTF-8?q?Juha-Pekka=20Heikkil=C3=A4?= <juhapekka.heikkila@gmail.com>,
 Jani Nikula <jani.nikula@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
Subject: [PATCH i-g-t v11 0/9] tests: limiting suspend tests
Date: Fri,  4 Dec 2026 18:40:07 +0100
Message-ID: <20261204174016.1914923-1-michal.grzelak@linux.intel.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Next version of [1]. Took into consideration Jani's comments from [2].

BR,
Michał

[1] https://lore.kernel.org/igt-dev/20261117151326.2074274-1-michal.grzelak@linux.intel.com/
[2] https://lore.kernel.org/igt-dev/6676344cae734db2fddb0783bdeb9712a4d0f963@intel.com/

---
Changelog:
v10->v11
- use bitmask instead of bools' array (Jani)

v9->v10
- clear array of available pipes before each recomputation (J-P)

v8->v9
- fix extra long opts string for kms_ccs (JP)

v7->v8
- use pipe mask (Jani)
- add 2 new patches


Michał Grzelak (9):
  tests/kms_async_flips: split outer test loop into two
  tests/kms_async_flips: set bitmask for available hardware pipes
  tests/kms_async_flips: limit #pipes tested during suspend
  tests/kms_vblank: limit #outputs tested during suspend
  tests/intel/kms_ccs: split outer test loop into two
  tests/intel/kms_ccs: limit #outputs tested during suspend
  tests/intel/kms_ccs: set bitmask for available hardware pipes
  tests/intel/kms_ccs: limit #pipes tested during suspend
  tests/kms_hdr: run on 3 outputs when testing suspend

 tests/intel/kms_ccs.c   | 108 +++++++++++++++++++++++++++++-----------
 tests/kms_async_flips.c |  94 +++++++++++++++++++++++-----------
 tests/kms_hdr.c         |  30 ++++++++++-
 tests/kms_vblank.c      |  21 +++++++-
 4 files changed, 190 insertions(+), 63 deletions(-)

-- 
2.45.2

