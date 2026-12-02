Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2555606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 04:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hHs27W9i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A328E10E02B;
	Wed,  2 Dec 2026 04:19:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D63E10E02B
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 04:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796185090; x=1827721090;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=g8VnUFkBhnNB+zQS+5W9Och3XtM151VTszF9vimadEo=;
 b=hHs27W9iLm8o2yE+Im+oEZP0p2XE5NmE0BH8cbHjNELTGJ6hst94yVBc
 grbv46C6n7zkGfYmSLbPcrjULl1sy+B8z82RhsDN9tVGO9gyL9uNmesSR
 uQvuqya5D7pe/GNh4HZjEsLs4EHWLWkLhmabUEeH7uHr1lPK38upahw5q
 jCfx9tMbmBlEctrUYTYpYPbkBIUvm9Ov6+aFV+raOAr/hOjgvOxM+t92R
 5AG6jRueU0F9xqqmf9bdVqqkqo1luakbCYn8RR+ZbASrxdwRiU3IYuroD
 NjMl7xUWpTmghhfVLzuUh4ocOuwgEAvxX/K+jAndyL3l9BmcxRI3DPYfE Q==;
X-CSE-ConnectionGUID: 90iINYmaSGivyfhmDddB2A==
X-CSE-MsgGUID: pgBPeKhUSV+1eHxTygyvDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4996793"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4996793"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 20:18:09 -0800
X-CSE-ConnectionGUID: MFbH5LukQjKrZjqCD6ObBw==
X-CSE-MsgGUID: ufjeCQy5Q9OqBbxPrPykyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13288845"
Received: from dut6245dg2frd.fm.intel.com ([10.36.24.131])
 by orviesa003.jf.intel.com with ESMTP; 01 Dec 2026 20:18:09 -0800
From: Sobin Thomas <sobin.thomas@intel.com>
To: igt-dev@lists.freedesktop.org, nishit.sharma@intel.com,
 priyanka.dandamudi@intel.com
Cc: matthew.brost@intel.com,
	kamil.konieczny@intel.com
Subject: [PATCH i-g-t v9 0/6] Add BO Allocation and VM Bind stress infra
Date: Wed,  2 Dec 2026 04:18:03 +0000
Message-ID: <20261202041809.713401-1-sobin.thomas@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Added new library call for __xe_vm_bind_array to return error.

Sobin Thomas (6):
  lib/xe: Add __xe_vm_bind_array() returning errno
  tests/intel: Add BO allocation stress coverage
  tests/intel: Add random-size BO leak tests
  tests/intel: Add array-of-binds random-size allocation tests
  tests/intel: Add threaded random-size allocation stress tests
  tests/intel: Add oversubscribe concurrent bind stress subtest

 lib/xe/xe_ioctl.c         |   22 +-
 lib/xe/xe_ioctl.h         |    4 +
 tests/intel/xe_bo_alloc.c | 1613 +++++++++++++++++++++++++++++++++++++
 tests/meson.build         |    1 +
 4 files changed, 1635 insertions(+), 5 deletions(-)
 create mode 100644 tests/intel/xe_bo_alloc.c

-- 
2.55.0

