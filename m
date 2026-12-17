Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF431606A323
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 14:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n91VgZJA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 696D510EFF5;
	Thu, 17 Dec 2026 14:02:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C837C1130BD
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 14:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797516087; x=1829052087;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=XLzrMok2CGDjMS+CdnUvUZAx8EpCbyiyRCD7WUAWTKc=;
 b=n91VgZJA6Yswo8Agp5/PLmkRS1t4k2nbqRqQ/Wbnk/lbU4LpZZepeftC
 GT+7mlHxmik88B0pl6SR1PcaC7QMIJyVNFEf6h1U6DNdoAdz1+eSYMA5p
 IrixyHrKAVfx1eIAKAxzDowvFm1tXuZ5voMVVCAQRHM2SFVwrUNNcVWZm
 QhV/xa9ZuW+dDLQ4AcGmAI9ciVbFlEK30me5t8uGU5STenDWt94BrCgd3
 h1r4V2FVYj7Q36SN7yiVTPiMPuBnUgToBFHOp+e5/kNA/2cs9vaqs+K2N
 enxJCctPOSiYUtUP2SfFv1zRJRv8/wNpmf7nXiWtkhlPPqfIdHsAv7h/3 w==;
X-CSE-ConnectionGUID: 4LpHpIcrQi6SEg05ho5eJg==
X-CSE-MsgGUID: 1lULs7xoQRa4MDXoK8+Qlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6659512"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6659512"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 06:01:26 -0800
X-CSE-ConnectionGUID: +yFWtg/hR8K8h+LK72IVjQ==
X-CSE-MsgGUID: wQvFnegxRFqKxxewUJbhhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17451343"
Received: from dut6245dg2frd.fm.intel.com ([10.36.24.131])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 06:01:25 -0800
From: Sobin Thomas <sobin.thomas@intel.com>
To: igt-dev@lists.freedesktop.org,
	kamil.konieczny@intel.com
Cc: nishit.sharma@intel.com, priyanka.dandamudi@intel.com,
 matthew.brost@intel.com, Sobin Thomas <sobin.thomas@intel.com>
Subject: [PATCH i-g-t v12 0/6] Add BO Allocation and VM Bind stress infra
Date: Thu, 17 Dec 2026 14:01:12 +0000
Message-ID: <20261217140118.891883-1-sobin.thomas@intel.com>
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

 lib/xe/xe_ioctl.c         |   54 +-
 lib/xe/xe_ioctl.h         |    3 +
 tests/intel/xe_bo_alloc.c | 1615 +++++++++++++++++++++++++++++++++++++
 tests/meson.build         |    1 +
 4 files changed, 1668 insertions(+), 5 deletions(-)
 create mode 100644 tests/intel/xe_bo_alloc.c

-- 
2.55.0

