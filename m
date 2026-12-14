Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B53606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LiOiTD4z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B23010E43C;
	Mon, 14 Dec 2026 08:22:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAD2410E43C
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797236304; x=1828772304;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=U+E77fBJxVrWfJsP1BshOr0PUCDTBt3spfdQMKYxrXs=;
 b=LiOiTD4z9ndz3JTGMPMz0eYVidHUvCuq5790jD7MVB0RyZjxb8+XIIHs
 9mf84t0GPf608On3rvu8oPEZZE/WKpRgz+p933h1/IOaVv4fcTH9RbwsC
 AKOJeSxgi0u532rR6/XXEfYrA0+l7X0ZLOMHaXlm3OX3Wwj/TyQcLZZ1C
 VSwGD31wO9VYIWgzmcaUyzmbJH6zuFsm3M8k9REPb1S38L+xEiMR2P61g
 g5dIxo1L8WTLykR+v2aO/5N/WeJTCrL3s/zwYY0LiqxnbLxF8GzHKzuEX
 9ak0OgAgMv/Zh7QgJE9wDtKOcK6iPU/s7R04B9ac+6M0i31Pbayf2hRbC g==;
X-CSE-ConnectionGUID: a/Rp+wXKR3Wf2WyRnOAmXQ==
X-CSE-MsgGUID: ENHiqZscQ12I58B7okoTYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6105405"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6105405"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:18:23 -0800
X-CSE-ConnectionGUID: mHNmkWS0RaSYlJMCKkLllg==
X-CSE-MsgGUID: ema9+Yw2SWGdNU0d4EipHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17017845"
Received: from dut6245dg2frd.fm.intel.com ([10.36.24.131])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:18:23 -0800
From: Sobin Thomas <sobin.thomas@intel.com>
To: igt-dev@lists.freedesktop.org,
	nishit.sharma@intel.com
Cc: priyanka.dandamudi@intel.com, matthew.brost@intel.com,
 kamil.konieczny@intel.com, Sobin Thomas <sobin.thomas@intel.com>
Subject: [PATCH i-g-t v10 0/6] Add BO Allocation and VM Bind stress infra
Date: Mon, 14 Dec 2026 08:18:09 +0000
Message-ID: <20261214081815.801485-1-sobin.thomas@intel.com>
X-Mailer: git-send-email 2.55.0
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

This series adds the base BO allocation infra for excercising Xe VM
Bind/Unbind with varying BO Sizes and execution workloads

This infra supports individual and array VM binds, random sized BO
allocation , threaded execution across engines, unaligned VA access and
leak/eviction scenarios

Sobin Thomas (6):
  lib/xe: Add __xe_vm_bind_array() returning errno
  tests/intel: Add BO allocation stress coverage
  tests/intel: Add random-size BO leak tests
  tests/intel: Add array-of-binds random-size allocation tests
  tests/intel: Add threaded random-size allocation stress tests
  tests/intel: Add oversubscribe concurrent bind stress subtest

 lib/xe/xe_ioctl.c         |   22 +-
 lib/xe/xe_ioctl.h         |    4 +
 tests/intel/xe_bo_alloc.c | 1615 +++++++++++++++++++++++++++++++++++++
 tests/meson.build         |    1 +
 4 files changed, 1637 insertions(+), 5 deletions(-)
 create mode 100644 tests/intel/xe_bo_alloc.c

-- 
2.55.0

