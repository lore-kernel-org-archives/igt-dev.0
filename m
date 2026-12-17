Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C557606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V+7DzFnK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5C75113467;
	Thu, 17 Dec 2026 22:45:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC817113467
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 22:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797547443; x=1829083443;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=fDWghmuuSlCdkg1exjz0rfHOoWsdyirJGHflPh2PWrk=;
 b=V+7DzFnKs2PuB6YJoU57JGSFHR3uc9sRlmSZ6YGSGzjjMEyJI43yw4CI
 cv+4CmRsfG8xF2svUznXufafk9sZfwICmpp6aTgujL3MJ/Lsr/JAjvdwc
 VkPfLlRebjnRw6KlqwdpwkCbb/795O8QWwraii+S7TgqpMZ0YS0loR0vZ
 f7+2x82pazulGFg3l1VMbUZ9qMDwPh+OZ4UHEYZHYbbXLmhT6E1NFopQ3
 PQP5Lr/v0JFv7bZlJUdRa0OFMMULeKPqGynPxTCWlcfQeCbx7z/gKCAtn
 B3Vo0F5k3ZfAy92vPMDtILJf25AYaCOYKjZWbQJ6gEpAZbrMcM3VLFEfR A==;
X-CSE-ConnectionGUID: m3Dyn8I5QQ2BvrgeYCgzsQ==
X-CSE-MsgGUID: +dOOE4etSKqyG623lF7KQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6734136"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6734136"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:44:02 -0800
X-CSE-ConnectionGUID: NeWY7M+wQee1D2cN0fUB9w==
X-CSE-MsgGUID: F+JSgVLZSbOIurl+Xy0gEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17559724"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 14:44:02 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>
Subject: [PATCH i-g-t v2 0/4] tests/intel/xe_exec_system_allocator: avoid OOM
 in the memory hungry subtests
Date: Thu, 17 Dec 2026 14:43:55 -0800
Message-ID: <20261217224359.95402-1-zongyao.bai@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some subtests of xe_exec_system_allocator ask for more memory than the
machine has and get OOM killed, and the evict subtests can pass without
evicting anything.

1/4 moves igt_require_mem_kb() up, no functional change.
2/4 sizes processes-evict per VRAM region instead of per GT.
3/4 skips the evict subtests when the system allocator cannot fill VRAM.
4/4 checks the memory of the NEW without FREE subtests from the main
    thread, and handles the huge page pool from the main thread only.

v2:
- Replaces "size processes-evict by VRAM region": 1/4, 2/4 and the small
  BAR part of 3/4 are the same as it, apart from a variable renamed in
  2/4.
- 3/4: add the runtime probe for a system allocator that cannot use VRAM.
- 4/4: new, replaces the memory check for the forked children.

Zongyao Bai (4):
  tests/intel/xe_exec_system_allocator: move igt_require_mem_kb() up
  tests/intel/xe_exec_system_allocator: size processes-evict by VRAM
    region
  tests/intel/xe_exec_system_allocator: skip evict subtests that cannot
    fill VRAM
  tests/intel/xe_exec_system_allocator: check memory before the NEW
    subtests

 tests/intel/xe_exec_system_allocator.c | 412 ++++++++++++++++++++-----
 1 file changed, 334 insertions(+), 78 deletions(-)

-- 
2.43.0

