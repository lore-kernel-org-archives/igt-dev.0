Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7BC606A327
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X5MUltj+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52A0A10EE5E;
	Mon, 30 Nov 2026 10:18:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFC6310EE58
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 10:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796033852; x=1827569852;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=CFYiMg5gGhEkk5TyRR93k9uv69My1nxMVpg5kBM4x2U=;
 b=X5MUltj+ZeENrhyjPU8t+vDmt2w/EKxV6qLZZ9yjIpkqDqBcEdbn61og
 GLH/99FjvRTuwXzPJtMCgJk7yi/fKYy9PCHgWqEY/DVSjXp3+Bi/a0K+H
 ZeG+kUQY8Rd3MkZCfrKOEdyrkK1tc9JHkPEebAYLkXUCeO1/JhtXksKir
 4gaac+Uor3PFtChZj2NIrTBTmzst9ri9Gji6KdBtzOq+NASa7QVAMlT+g
 b8917WQfHry9ANjyni+uX3cXVi6DzcC5bTLY6Qs5shEq7O82QETvp13Pm
 n+EasIXqqxQYOqxnsPXYBo2UBK0ZM/Re1u4UPlSsIXRaP7bjXciS9WyiF g==;
X-CSE-ConnectionGUID: CyUrd1jGTzW1RePsW7dl/g==
X-CSE-MsgGUID: blO6n0HyQRyNDzdp2QFclQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4766143"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4766143"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:17:31 -0800
X-CSE-ConnectionGUID: sfphKDDaQt2eWU/wdT11TQ==
X-CSE-MsgGUID: DMW0kyq3SvaLMwh5t3eH9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12688803"
Received: from vmuppidi-nuc8i7beh.iind.intel.com ([10.223.55.76])
 by orviesa008.jf.intel.com with ESMTP; 30 Nov 2026 02:17:30 -0800
From: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: ramadevi.gandi@intel.com, himanshu.girotra@intel.com,
 Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
Subject: [PATCH i-g-t v3] intel-ci: Update blocklist for CRI core
Date: Mon, 30 Nov 2026 15:51:26 +0530
Message-ID: <20261130102126.25574-1-venkateswara.rao.muppidi@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add two more valid skips to the CRI core blocklist:

- xe_evict@evict(-beng)?-large-multi-vm(-cm)?: bo_size is 3/8 of VRAM,
  which exceeds the usable system memory on CRI. The working set size
  evaluates to zero and the test skips.
- xe_survivability@runtime-survivability: csc_hw_err debugfs support is
  not currently required on CRI, so the test is skipped.

V2:
CPU-bind implementation replaced the legacy GPU-bind mechanism on CRI,
so the test is not applicable.

v3:
- changed Valid skip to obsolete. (Himanshu)

Signed-off-by: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
---
 tests/intel-ci/xe.cri.core.blocklist.txt | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tests/intel-ci/xe.cri.core.blocklist.txt b/tests/intel-ci/xe.cri.core.blocklist.txt
index 6b77523d6..5b295cb2f 100644
--- a/tests/intel-ci/xe.cri.core.blocklist.txt
+++ b/tests/intel-ci/xe.cri.core.blocklist.txt
@@ -76,3 +76,17 @@ igt@xe_mmap@small-bar
 ##################################################################
 igt@xe_vm@single-op-map-mirror-over-bound
 ##################################################################
+#Valid Skip: bo_size (3/8 of VRAM) exceeds usable system
+# memory -> ws==0 -> skip
+##################################################################
+igt@xe_evict@evict(?:-beng)?-large-multi-vm(?:-cm)?
+##################################################################
+# Valid Skip: csc_hw_err debugfs support is currently not required
+##################################################################
+igt@xe_survivability@runtime-survivability
+##################################################################
+#Obsolete: CPU-bind implementation replaced legacy GPU-bind
+# mechanism
+##################################################################
+igt@xe_vm@bind-array-enobufs
+##################################################################
-- 
2.43.0

