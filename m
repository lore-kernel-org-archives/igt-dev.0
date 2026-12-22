Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E24606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 09:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lg7XUSyX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0997D10EAF4;
	Tue, 22 Dec 2026 09:56:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D34B10EA7D
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 09:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797933296; x=1829469296;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=P0bDM+eWlwRU70FzDB8kjibp8Y86aAKPlC/nDAk0/bc=;
 b=Lg7XUSyXEAsSU6ZOGj+jCLpRNXkgpApi3ziFIMaht9knzhj8tYYfltgz
 NGbFUR0Sprz5OjBy8coRHCrRsaIBvzG5RVdwZ2v8nj5E8OLn+FGmRCh6k
 mwCV6ZZswkDNnM2/xxrFlUes5JMTvL2owsAMnDLZDYMKpDkpv2CMN7/s5
 JE8Gszy9xfH8bn1AYssVTl7Saq821nNTJSq3ADeJDBEQkPbIebLl8H2sN
 q/phsDFyp6rvx88W0nF3viXDTG2rMA8wB9O/Y6Zklheb6zp3Fy5NX3ka+
 m3mP3deIQWdZ5HyXEk8YwSPuSo0SykP9Q62mf800qQC0TIiJy2rgPmPLq A==;
X-CSE-ConnectionGUID: AC+DblFoTSOAYiuHziwKWg==
X-CSE-MsgGUID: nyQyVmolRoCY6Ts7EzsIlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7038432"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7038432"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:54:55 -0800
X-CSE-ConnectionGUID: s/5yaCZqRHGihL5aYb0R+g==
X-CSE-MsgGUID: LncLe/8bRNWhjoNEX8C5tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19550500"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:54:53 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jouni.hogander@intel.com, karthik.b.s@intel.com,
 Jeevan B <jeevan.b@intel.com>
Subject: [PATCH i-g-t v3 0/3] tests/intel/kms_psr: Add PSR1 and PSR2 with
 joiner tests
Date: Tue, 22 Dec 2026 15:24:10 +0530
Message-ID: <20261222095413.2011074-1-jeevan.b@intel.com>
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
PSR1 with joiner on display ver 35+"). PSR2 with joiner is allowed on
all display versions. This series adds kms_psr coverage for both.

Patch 1 renames the fbc subtest prefix to a generic feature prefix so
existing subtests can be reused for other features. Patch 2 uses it to
add joiner-* and force-joiner-* variants of the PSR1 and PSR2
subtests, using a native big joiner mode or force joiner on outputs
without one. Patch 3 adds force joiner toggle subtests for PSR1 and
PSR2 to the main loop, and a negative test for pipes other than A and
B, as the PSR1 port must be on pipe A or B.

v2:
- Reuse the existing kms_psr subtests through a feature prefix instead
  of adding separate joiner subtests, so joiner gets the full coverage
  (basic, no-drrs, dpms, suspend, primary/sprite/cursor operations)

v3:
- Run the joiner variants for PSR2 as well (Jouni)
- Move the toggle test into the main loop as force-joiner-psr-toggle
  and force-joiner-psr2-toggle (Jouni)

Signed-off-by: Jeevan B <jeevan.b@intel.com>

Jeevan B (3):
  tests/intel/kms_psr: Generalize fbc subtest prefix to feature
  tests/intel/kms_psr: Add joiner and force joiner variants
  tests/intel/kms_psr: Add force joiner toggle and invalid pipe tests

 tests/intel/kms_psr.c | 379 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 360 insertions(+), 19 deletions(-)

-- 
2.43.0

