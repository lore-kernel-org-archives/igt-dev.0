Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B582606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m/J4NZiF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 260CA10E351;
	Thu, 17 Dec 2026 17:49:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C9FD10E351
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797529713; x=1829065713;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=XLzrMok2CGDjMS+CdnUvUZAx8EpCbyiyRCD7WUAWTKc=;
 b=m/J4NZiFl0vS6N2SWr+GGIm3OmpyRaBeq47K7ZNv978C3opKD/8lehPz
 eJEKPaCOSO5QtJjqmr/70Xv5bb+5XrJhpBqYYe+XaZ8rNNsQgTdexjAWk
 w3nxxxbiEb5XddPrNELvDcGk2pfOdjXYX7uXNzO+hhP9QSg5i1Iof5/+0
 nr7juZBksF2O1Sf6xly5VWpvN/jlGH8oNN+Jn17keRb05eOg2qhKDsKgA
 Gf9SXtkSOBT2Xse9J4UjTIkVkRTJRA7Io6wZQIKU5ryxtb3IJfX0igX3J
 vNU+mElRVjlxa9850UuGcO2ro1KFRXALLM8lNhyZDw6F7E9SirtHw0M3+ A==;
X-CSE-ConnectionGUID: 6kJuLe/0Q1m16qDgVy6UMw==
X-CSE-MsgGUID: Q9PYHUM3Rz+pR8L6G/0qMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6572389"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6572389"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:48:33 -0800
X-CSE-ConnectionGUID: aRIU6e3sQMmeWydtAgZ2nw==
X-CSE-MsgGUID: ePAucRFLSdaG3sbgFhqpuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17864214"
Received: from dut6245dg2frd.fm.intel.com ([10.36.24.131])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:48:33 -0800
From: Sobin Thomas <sobin.thomas@intel.com>
To: igt-dev@lists.freedesktop.org,
	kamil.konieczny@intel.com
Cc: nishit.sharma@intel.com, priyanka.dandamudi@intel.com,
 matthew.brost@intel.com, Sobin Thomas <sobin.thomas@intel.com>
Subject: [PATCH i-g-t v13 0/6] Add BO Allocation and VM Bind stress infra
Date: Thu, 17 Dec 2026 17:48:18 +0000
Message-ID: <20261217174824.893589-1-sobin.thomas@intel.com>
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

