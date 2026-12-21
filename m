Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BD2606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bGv8Z4Yl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E89710F6D9;
	Mon, 21 Dec 2026 14:38:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE03010F6D6
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 14:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797863820; x=1829399820;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=tmNRjMtkL8/0rFBwJ7kPx8SIhKz4btbw1WorHxPW6Ds=;
 b=bGv8Z4YlcMK/QdZ9LOftrUC8Ee64PqjeBlUd3cZLUMKSHGOVQ3h8bBEN
 W6y1tNFcKpgnLtHWEBqQAJMMekI60TU2lwd2AAbGhRGaNox67Hyv24sPw
 VE4PIs4bdUJ9piCvyqLXHJL8BUJ3qUok+AECAJRGDEL4MMmuTKCajssEb
 7vCYL1dSatE9jE6J0W1PV6nCPCfXt80q5Ni0W+YnV8XApHG6r7Tkcf4yn
 LKUzoluIA11c6tmx61X74Iu16xyG+d4+lXnDj9bpVotvDAwaZ/0bLibp9
 5EApmV489bAybBgaXoks+ZXqpc1pTTdq9a3FLlV+39yiqZkK70NP2Hd29 Q==;
X-CSE-ConnectionGUID: RArlqbyoSyCSkD3FGV9XeQ==
X-CSE-MsgGUID: YKu5GROlS06+RsXk+Eo9/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="962996"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="962996"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:36:59 -0800
X-CSE-ConnectionGUID: CnTPHmp4SC2hgT5JtSJ9nw==
X-CSE-MsgGUID: eIjGwsuaSASX5p1GH9+MaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18908294"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:36:57 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t v2 0/3] tests/intel/kms_psr: Add PSR1 with joiner tests
Date: Mon, 21 Dec 2026 20:06:12 +0530
Message-ID: <20261221143616.1579260-1-jeevan.b@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Display version 35+ supports PSR1 with pipe joiner (Bspec 68934), and
the kernel now allows it with commit 421e8265e054 ("drm/i915/psr: Allow
PSR1 with joiner on display ver 35+"). This series adds kms_psr
coverage for it.

Patch 1 renames the fbc subtest prefix to a generic feature prefix so
existing subtests can be reused for other features. Patch 2 uses it to
add joiner-psr-* and force-joiner-psr-* variants of the PSR1 subtests,
using a native big joiner mode or force joiner on outputs without one.
Patch 3 adds a force joiner toggle test and a negative test for pipes
other than A and B, as the PSR1 port must be on pipe A or B.

Each subtest checks that joiner is enabled on the pipe in addition to
the PSR1 state.

v2:
- Reuse the existing kms_psr subtests through a feature prefix instead
  of adding separate joiner subtests, so joiner gets the full coverage
  (basic, no-drrs, dpms, suspend, primary/sprite/cursor operations)
- Rebase on latest master

Signed-off-by: Jeevan B <jeevan.b@intel.com>

Jeevan B (3):
  tests/intel/kms_psr: Generalize fbc subtest prefix to feature
  tests/intel/kms_psr: Add PSR1 joiner and force joiner variants
  tests/intel/kms_psr: Add PSR1 force joiner toggle and invalid pipe
    tests

 tests/intel/kms_psr.c | 342 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 323 insertions(+), 19 deletions(-)

-- 
2.43.0

