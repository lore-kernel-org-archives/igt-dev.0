Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C93606A33B
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 17:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOtbGqju
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8028710E9E7;
	Tue,  1 Dec 2026 17:18:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E63D910E9E7
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 17:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796145451; x=1827681451;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=4U2DcCytL5EgvAM7ymmXn3PVerVoMl4ZR6VIgsr69zU=;
 b=ZOtbGqju/Na1CwyrndaL8Gn2k+eEqyOiPPjxMAiTuSGmdq3B0o3gs05c
 Bx2uhNJaWLu+26FATkuKiz+52JXusM94lzqkw2wQejs15Ihp/xWsEexMm
 3j13UgnhnmWGx8CXjXg8fl3JPjiaf4j/ZIyFpzKyRqQgR7eFgN51jc9Ce
 2bZv/gEw0n8nrkPgnr+eSqJPyC2zdM/nBxK1guE9ZC02JPwvfu24qWWqG
 QE5dAqsmTrESJ+upCcygwKgfiUVA1EHVs2kv6x7/QHHAOHUiywyjYt/7j
 BknliGLZ+bSa1EkIxtXfqbPhwJ2e+fkiHCcrq3dur67Xdq1GFpH6SHhKA A==;
X-CSE-ConnectionGUID: iq5N4/fmSLSd6CVyV8iulA==
X-CSE-MsgGUID: H6kkDV8ET3q9N+fwiijK6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4924114"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4924114"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:17:31 -0800
X-CSE-ConnectionGUID: RQ55roQTQpe95JTG2GI7FQ==
X-CSE-MsgGUID: 83FNOV6/Twi9828mo2LtQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13160977"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.6])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:17:28 -0800
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Gustavo Sousa <gustavo.sousa@intel.com>,
 Ryszard Knop <ryszard.knop@intel.com>, Karthik B S <karthik.b.s@intel.com>,
 Petri Latvala <adrinael@adrinael.net>
Subject: [PATCH i-g-t v3 0/3] Runner: report test command line
Date: Tue,  1 Dec 2026 18:17:15 +0100
Message-ID: <20261201171719.69166-1-kamil.konieczny@linux.intel.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add reporting of command line used for execution of test.

v2: create command in separate function (Gustavo)
v3: save command in cmd.txt and use it for results (Kamil)

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/42

Cc: Gustavo Sousa <gustavo.sousa@intel.com>
Cc: Ryszard Knop <ryszard.knop@intel.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Petri Latvala <adrinael@adrinael.net>

Kamil Konieczny (3):
  runner/executor: Build test command line before fork
  runner/executor: Create cmd.txt with command used for test exec
  runner/resultgen: Create cmd with test execution command

 runner/executor.c  | 157 ++++++++++++++++++++++++++++++++++-----------
 runner/executor.h  |   1 +
 runner/resultgen.c | 112 ++++++++++++++++++++++++++++++++
 3 files changed, 232 insertions(+), 38 deletions(-)

-- 
2.55.0

