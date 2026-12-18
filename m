Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61EB606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 09:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GJcmsJl5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0C9C10F06C;
	Fri, 18 Dec 2026 09:38:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6408B10E28D
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797586631; x=1829122631;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=/A/Pn/hrzQopLbJyPxzDpctaDbZHtMNfGJmB0rlv/WI=;
 b=GJcmsJl5s5vVtLNf/GGv4cmd6QFiJXs/J4FZABq1B9biy96bZ6YbFV3a
 SL1EIYL3jTqDuqtFPUNedUNvY+HAl6YvCBz7WVhp4XDx20VkeVya2snMy
 PafkTMyQ50xUAmccx80UKWHGvby1vek2S8Cm4GAkWbiiIaNatRl47ra4L
 itxmDYBvue1TXtokTuRhO7dx3HpRYz1kH93/phb0xmGIwoDXJOvGOTmsa
 BTmGcHf5B9Z1qqCee9P01QlfqtsD6U7RagLOeW8rCTfZWs+uDOovtuFWD
 R94ySO3euNgAsyTgrds0aH1PCp/f3pgWWViEW3CjjbR4VX72XlWPx1x9h w==;
X-CSE-ConnectionGUID: om31agtdROemdmv0UGleRw==
X-CSE-MsgGUID: ZFfnIgqoQjmiMmOrbaQ2WQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6756092"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6756092"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:37:11 -0800
X-CSE-ConnectionGUID: CO+JRMSVTUmBQjLUhVvU/g==
X-CSE-MsgGUID: 21ufwPlAT7Wco1Q9T33WxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17711752"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:37:10 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t 0/3] tests/intel/kms_psr: Add PSR1 with joiner tests
Date: Fri, 18 Dec 2026 15:06:24 +0530
Message-ID: <20261218093627.1247521-1-jeevan.b@intel.com>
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

Display version 35+ supports PSR1 with pipe joiner (Bspec 68934), and
the kernel now allows it with commit 421e8265e054 ("drm/i915/psr: Allow
PSR1 with joiner on display ver 35+"). This series adds kms_psr
coverage for it.

Patch 1 adds psr-joiner-basic, which uses a native big joiner mode.
Patch 2 adds psr-force-joiner-* subtests for outputs without a native
big joiner mode, covering page flip, sprite and cursor plane move, dpms
and suspend. Patch 3 adds a joiner toggle test and a negative test for
pipes other than A and B, as the PSR1 port must be on pipe A or B.

Each subtest checks that joiner is enabled on the pipe in addition to
the PSR1 state.

Signed-off-by: Jeevan B <jeevan.b@intel.com>

Jeevan B (3):
  tests/intel/kms_psr: Add PSR1 with joiner test
  tests/intel/kms_psr: Add PSR1 with force joiner tests
  tests/intel/kms_psr: Add PSR1 joiner toggle and invalid pipe tests

 tests/intel/kms_psr.c | 257 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 257 insertions(+)

-- 
2.43.0

