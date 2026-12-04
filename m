Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546BD606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 09:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N8UzBswS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 059A710E2FA;
	Fri,  4 Dec 2026 09:20:06 +0000 (UTC)
X-Greylist: delayed 429 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 09:18:57 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24574112DD0
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 09:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796375937; x=1827911937;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=gz/HGTgNpH5y1fZobruauOQLOryw0frKVYpz3riSTbQ=;
 b=N8UzBswSX6kxWaX5QM9+01wBKhjvXNV6tXMw3fC6/wXqCkD1NxAXf2kD
 7Y44NYKe4d6B67OSSC8g2r7A2l+Kc9C+qs8UflagpURxmkRXHC+3rox0t
 JbRtpJ9s6bm79BZatqgYir+H41a9CiGg1vy4FFlC3baQwdfSMD1hPxLP+
 wnsfoSkCfYaMVVNBRusrlIrXOagxXeNtUiOXa5Zg32Uu1e6J/4ushMtNH
 fjkLpzBClckRmgL1mC0i36QFUej82GWv71YdDlgyk0QhAq7C4Gnvgt0zo
 6Kzx+wahn1LAtzThjfbPaU0uLPUVQ9dlQW3aYxzopTERUSuwoADQXcsWs w==;
X-CSE-ConnectionGUID: OPJGpgvoTIypWUDKVR8gPw==
X-CSE-MsgGUID: LBfpkZQ6S461riCuy5s50Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="108758"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="108758"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 01:11:48 -0800
X-CSE-ConnectionGUID: xGdoiJZMRESaiClAhbMItA==
X-CSE-MsgGUID: uo6zeFZKT+yZKEQBK/oAEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13863567"
Received: from gkmtlh2696.igk.intel.com ([10.211.179.174])
 by orviesa004.jf.intel.com with ESMTP; 04 Dec 2026 01:11:46 -0800
From: shivtej.eknath.patil@intel.com
To: igt-dev@lists.freedesktop.org, kamil.konieczny@intel.com,
 nishit.sharma@intel.com, smitha.balasubramanyam@intel.com
Cc: ramadevi.gandi@intel.com,
	Shivtej Patil <shivtej.eknath.patil@intel.com>
Subject: [PATCH v1] tests/intel-ci: block xe_vm@bind-array-enobufs
Date: Fri,  4 Dec 2026 09:11:41 +0000
Message-ID: <20261204091141.466350-1-shivtej.eknath.patil@intel.com>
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shivtej Patil <shivtej.eknath.patil@intel.com>

The bind-array-enobufs subtest expects VM bind array submission
to return -ENOBUFS under migration queue pressure.

Following the CPU-bind redesign and ULLS migration flow changes,
migration jobs bypass the regular GuC submission path and the
expected ENOBUFS behavior is no longer valid.

Add the subtest to CI blocklists for affected platforms.

Signed-off-by: Shivtej Patil <shivtej.eknath.patil@intel.com>
---
 tests/intel-ci/xe.bmg.core.blocklist.txt | 6 ++++++
 tests/intel-ci/xe.lnl.core.blocklist.txt | 6 ++++++
 tests/intel-ci/xe.nvl.core.blocklist.txt | 6 ++++++
 tests/intel-ci/xe.ptl.core.blocklist.txt | 6 ++++++
 4 files changed, 24 insertions(+)

diff --git a/tests/intel-ci/xe.bmg.core.blocklist.txt b/tests/intel-ci/xe.bmg.core.blocklist.txt
index ea2b285a4..91eb57b76 100644
--- a/tests/intel-ci/xe.bmg.core.blocklist.txt
+++ b/tests/intel-ci/xe.bmg.core.blocklist.txt
@@ -82,3 +82,9 @@ igt@xe_wedged@cold-reset-wedged
 ##################################################################
 igt@xe_err_injection@.*
 ##################################################################
+# Obsolete after CPU-bind and ULLS migration flow redesign
+# Migration jobs bypass the regular GuC submission path and
+# the expected ENOBUFS behavior is no longer valid
+##################################################################
+igt@xe_vm@bind-array-enobufs
+##################################################################
diff --git a/tests/intel-ci/xe.lnl.core.blocklist.txt b/tests/intel-ci/xe.lnl.core.blocklist.txt
index 769cfe8d2..e46e8a2f4 100644
--- a/tests/intel-ci/xe.lnl.core.blocklist.txt
+++ b/tests/intel-ci/xe.lnl.core.blocklist.txt
@@ -110,3 +110,9 @@ igt@xe_wedged@cold-reset-wedged
 ##################################################################
 igt@xe_err_injection@.*
 ##################################################################
+# Obsolete after CPU-bind and ULLS migration flow redesign
+# Migration jobs bypass the regular GuC submission path and
+# the expected ENOBUFS behavior is no longer valid
+##################################################################
+igt@xe_vm@bind-array-enobufs
+##################################################################
diff --git a/tests/intel-ci/xe.nvl.core.blocklist.txt b/tests/intel-ci/xe.nvl.core.blocklist.txt
index 8ce0b09b5..68c8c7a23 100644
--- a/tests/intel-ci/xe.nvl.core.blocklist.txt
+++ b/tests/intel-ci/xe.nvl.core.blocklist.txt
@@ -116,3 +116,9 @@ igt@xe_err_injection@.*
 ##################################################################
 igt@xe_vm@single-op-map-mirror-over-bound
 ##################################################################
+# Obsolete after CPU-bind and ULLS migration flow redesign
+# Migration jobs bypass the regular GuC submission path and
+# the expected ENOBUFS behavior is no longer valid
+##################################################################
+igt@xe_vm@bind-array-enobufs
+##################################################################
diff --git a/tests/intel-ci/xe.ptl.core.blocklist.txt b/tests/intel-ci/xe.ptl.core.blocklist.txt
index 30978ad60..201006b00 100644
--- a/tests/intel-ci/xe.ptl.core.blocklist.txt
+++ b/tests/intel-ci/xe.ptl.core.blocklist.txt
@@ -90,3 +90,9 @@ igt@xe_wedged@cold-reset-wedged
 ##################################################################
 igt@xe_err_injection@.*
 ##################################################################
+# Obsolete after CPU-bind and ULLS migration flow redesign
+# Migration jobs bypass the regular GuC submission path and
+# the expected ENOBUFS behavior is no longer valid
+##################################################################
+igt@xe_vm@bind-array-enobufs
+##################################################################
-- 
2.43.0

