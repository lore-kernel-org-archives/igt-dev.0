Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A699606A699
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 11:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bgzBPiAa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 301A310E530;
	Tue, 22 Dec 2026 11:39:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B52F10E46A
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 11:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797939468; x=1829475468;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=RB52a5Y6C60ePUuo7SORAzEBGihEQ+F3ogoTTqDEgPo=;
 b=bgzBPiAalfXNHVBRX4GE0PDZrqhM+Kq/pG7W/1edeDcFlnNbvpBxC+Ke
 hiUoagVgBSwsIJsL1p3BGnOPGFp1xSymROwo+on9SWVJG1Q2s6qh2wgX6
 /UA2EdZAqlFONk0MwB7IrKsfDrJ1tdTYD7D5xb6IS9OQ/4w68CPnL1I3e
 mpUVxsdhPoP2aSydVagOrizVdCT6KEZeWnSfCmOLFfK9x2jPo5T1a7jVG
 TyY89COKdlRmZf8jDlE/gxWknXOJimvuoNm1zOtTFnygUjFDtIWE4Lhze
 TJD3RyD8BbIjQBElOGye4D7dVSfkS7nK/johYSfdUPbT+DWnlA0rbwiLb Q==;
X-CSE-ConnectionGUID: FcBMjK8qSwCyyfUN+mjwcA==
X-CSE-MsgGUID: AJPo9LZfSHOnkDRojxwqcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6981067"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6981067"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:37:48 -0800
X-CSE-ConnectionGUID: 68EwYgJJTGiFIvkIeCq8nA==
X-CSE-MsgGUID: MvpALCuEQyyKM+R3GnQmBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19569646"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:37:46 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t v4 0/3] tests/intel/kms_psr: Add PSR1,
 PSR2 and PR with joiner tests
Date: Tue, 22 Dec 2026 17:07:03 +0530
Message-ID: <20261222113706.2029187-1-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Display version 35+ supports PSR1 with pipe joiner (Bspec 68934), and
the kernel now allows it with commit 421e8265e054 ("drm/i915/psr: Allow
PSR1 with joiner on display ver 35+"). PSR2 and PR with joiner are
allowed on all display versions. This series adds kms_psr coverage for
all three.

Patch 1 renames the fbc subtest prefix to a generic feature prefix so
existing subtests can be reused for other features. Patch 2 uses it to
add joiner-* and force-joiner-* variants of the PSR1, PSR2 and PR
subtests, using a native big joiner mode or force joiner on outputs
without one. Patch 3 adds force joiner toggle subtests for PSR1, PSR2
and PR to the main loop, and a negative test for pipes other than A
and B, as the PSR1 port must be on pipe A or B.

v2:
- Reuse the existing kms_psr subtests through a feature prefix instead
  of adding separate joiner subtests, so joiner gets the full coverage
  (basic, no-drrs, dpms, suspend, primary/sprite/cursor operations)

v3:
- Run the joiner variants for PSR2 as well (Jouni)
- Move the toggle test into the main loop as force-joiner-psr-toggle
  and force-joiner-psr2-toggle (Jouni)

v4:
- Run the joiner and toggle variants for PR as well (Jouni)

Signed-off-by: Jeevan B <jeevan.b@intel.com>

Jeevan B (3):
  tests/intel/kms_psr: Generalize fbc subtest prefix to feature
  tests/intel/kms_psr: Add joiner and force joiner variants
  tests/intel/kms_psr: Add force joiner toggle and invalid pipe tests

 tests/intel/kms_psr.c | 480 ++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 461 insertions(+), 19 deletions(-)

-- 
2.43.0

