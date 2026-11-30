Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2564B606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 05:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TgF9ct0+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBBEA10E1E2;
	Mon, 30 Nov 2026 05:21:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 592A910E5C7
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 05:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796016049; x=1827552049;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=CcnbsYh/0LlDghUobk3FcNEfSGPLpyfQkI0+sHuInQA=;
 b=TgF9ct0+gsNtrj60+j2f1Jgj+bqjvDxn/26Db4ZBljsOLqM+SA2YgPin
 mjuOB1+aJ1ff75Pr6H6MYzK1phlLjDWttZUxFbzDIVOaNSUqFoNCmB0X/
 ch0YB68H3Bxz3YamYdAMpDJ4eiiiv/D1fZCjD3ma923CNyH7gd1jM2XTR
 pDRx0p4CzN134SzWhpk0j8JxDu9w55eDj2N1ZUCGWkq8ZwKjR1v1/5Rnq
 RU+RwMRs46XJGyDpGQSQZA8iVgBij/mdcl4MyZkyJ/h8BkY9+paG8GXmb
 Qm4rehP8YEoEyOvWV0T7npOVPnyeoHVrl8tD5ITR+8QZP2Q+71rXVBaU2 g==;
X-CSE-ConnectionGUID: a6crv/rcRAqExuI31bBVoA==
X-CSE-MsgGUID: niuUW1jeQnqeIOStElTakA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4742725"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4742725"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 21:20:46 -0800
X-CSE-ConnectionGUID: 2C5NyerYS96Rt2VOsV69sw==
X-CSE-MsgGUID: ukJJOjYuQO2lfms/zDQPtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13089438"
Received: from linux-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.34.115])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 21:20:45 -0800
From: Swati Sharma <swati2.sharma@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Swati Sharma <swati2.sharma@intel.com>
Subject: [PATCH i-g-t] intel-ci: Block unsupported tiled plane scaling tests
 on NVL
Date: Mon, 30 Nov 2026 11:00:13 +0530
Message-Id: <20261130053013.2568740-1-swati2.sharma@intel.com>
X-Mailer: git-send-email 2.25.1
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

Block plane scaling CRC tests using X, Y and Yf tiling, which
are not supported on NVL.

Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
---
 tests/intel-ci/xe.nvl.display.blocklist.txt | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tests/intel-ci/xe.nvl.display.blocklist.txt b/tests/intel-ci/xe.nvl.display.blocklist.txt
index 05c9f7f5c..571e2c759 100644
--- a/tests/intel-ci/xe.nvl.display.blocklist.txt
+++ b/tests/intel-ci/xe.nvl.display.blocklist.txt
@@ -11,6 +11,7 @@ igt@kms_flip_scaled_crc@.*(yf|y)tile.*
 igt@kms_addfb_basic@addfb25-y-tiled-small-legacy
 igt@kms_pipe_stress@stress-xrgb8888-(y|yf)tiled
 igt@kms_plane@pixel-format-(y|yf)-tiled.*
+igt@kms_plane_scaling@plane-(downscale|upscale)-max-crc(-rotation-(180|270|90))?-(y|yf)-tiled$
 ##############################################################################
 # Valid skip: Test skip due to hybrid config requirement
 ##############################################################################
@@ -113,6 +114,7 @@ igt@kms_rotation_crc@primary-4-tiled-reflect-x.*
 igt@kms_(plane_lowres|plane_multiple|rotation_crc|big_fb|flip_scaled_crc)@.*(x-tile|xtile|tiling-x).*
 igt@kms_pipe_stress@stress-xrgb8888-xtiled
 igt@kms_plane@pixel-format-x-tiled.*
+igt@kms_plane_scaling@plane-(downscale|upscale)-max-crc(-rotation-180)?-x-tiled$
 ##############################################################################
 # Valid skip: DRRS not supported on LNL+
 ##############################################################################
-- 
2.25.1

