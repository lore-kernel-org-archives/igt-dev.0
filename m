Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C3A606A32C
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 17:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H+h2kk/T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0706510E7B3;
	Thu,  3 Dec 2026 17:13:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8172A10E0F6
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 17:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796317945; x=1827853945;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=sqoIAIi9etPZII92CJEit+Diew5Z9UByeBUX+ICDq04=;
 b=H+h2kk/TK4ia31d2qYyAcfk4GZdfAWV1UVfI4nArXNw+lK3kYTJi78DV
 Ec+47FWpGBtzjpsY00pggAV+wlgtFltEiyH8hS9NzqwmmWo5GXA18F7/s
 dkOWkAmWf/lgnhr6JHgJ/T6FX38dNjCgGlgrvov+KUwPuwkCojdM/MdTX
 XhuF5jRZJ5XJdpPoVoO3Qbqbtkc3QjBwpoPZWvCJWiHmbuOEoudJaOrQW
 7G8MH2nWna48XKAYwW+04Z6bH9T+CcuGmjAJFUjyp2rMylei/x/2XsW2P
 ohMlksAbCuZOXlK9iuNcW+/vQtc+/b8Iu+N8giiv6bHy+h+axulhU3ZHt A==;
X-CSE-ConnectionGUID: 2IXq0qmhQY+r301hEvwnNg==
X-CSE-MsgGUID: kPmyJhXcSQ+z4w3mgsqo6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5224414"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5224414"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:12:25 -0800
X-CSE-ConnectionGUID: n5KC1eUURBSFwcfXZXXuug==
X-CSE-MsgGUID: xUWo7CHVS5iwAjPyjupGMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13777859"
Received: from tmistat-dev.igk.intel.com ([10.211.135.226])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:12:23 -0800
From: Jakub Kolakowski <jakub1.kolakowski@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Jakub Kolakowski <jakub1.kolakowski@intel.com>,
 Ramadevi Gandi <ramadevi.gandi@intel.com>,
 Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>,
 Adam Miszczak <adam.miszczak@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: [i-g-t v3] tests/intel-ci: Update VF and VM blocklists
Date: Thu,  3 Dec 2026 16:57:59 +0000
Message-Id: <20261203165759.1289743-1-jakub1.kolakowski@intel.com>
X-Mailer: git-send-email 2.34.1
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

Add tests related to survivability mode and HWMON. Also add selected
xe_pmu tests.

v2: update patch to be able to apply it on top of new changes
v3: add xe_pmt (Kamil)

Cc: Ramadevi Gandi <ramadevi.gandi@intel.com>
Cc: Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Signed-off-by: Jakub Kolakowski <jakub1.kolakowski@intel.com>
---
 tests/intel-ci/xe.sriov-vf.blocklist.txt | 16 +++++++++++++++-
 tests/intel-ci/xe.sriov-vm.blocklist.txt | 16 +++++++++++++++-
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
index ea0f478f4..a1d4b4e7c 100644
--- a/tests/intel-ci/xe.sriov-vf.blocklist.txt
+++ b/tests/intel-ci/xe.sriov-vf.blocklist.txt
@@ -10,7 +10,8 @@ igt@xe_module_load@.*
 #
 igt@sriov_basic.*
 igt@xe_eudebug_sriov.*
-igt@xe_pmu@.*fn-engine-activity.*
+igt@xe_pmu@.*engine-activity-.*
+igt@xe_pmu@gt-c6-idle
 igt@xe_sriov.*
 #
 # display related tests
@@ -58,6 +59,15 @@ igt@xe_pmu@gt-frequency
 #
 igt@xe_query@.*cs-cycles
 #
+# survivability mode is not supported in VF.
+#
+igt@xe_configfs@survivability-mode
+igt@xe_survivability@.*
+#
+# HWMON is not supported inside VF.
+#
+igt@intel_hwmon@hwmon-(read|write)
+#
 # Tests that need to be executed in VM instead.
 #
 igt@xe_live_ktest.*
@@ -70,3 +80,7 @@ igt@xe_wedged@wedged-mode-toggle
 # On VF HW PAT may not be readable
 #
 igt@xe_pat@pat-sw-hw.*
+#
+# VF does not expose intel_vsec crashlog and telemetry in sysfs
+#
+igt@xe_pmt@.*
diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
index 09b3540aa..788adf5c6 100644
--- a/tests/intel-ci/xe.sriov-vm.blocklist.txt
+++ b/tests/intel-ci/xe.sriov-vm.blocklist.txt
@@ -11,7 +11,8 @@ igt@xe_ccs@suspend-resume
 #
 igt@sriov_basic.*
 igt@xe_eudebug_sriov.*
-igt@xe_pmu@.*fn-engine-activity.*
+igt@xe_pmu@.*engine-activity-.*
+igt@xe_pmu@gt-c6-idle
 igt@xe_sriov.*
 #
 # display related tests
@@ -59,6 +60,15 @@ igt@xe_pmu@gt-frequency
 #
 igt@xe_query@.*cs-cycles
 #
+# survivability mode is not supported in VF.
+#
+igt@xe_configfs@survivability-mode
+igt@xe_survivability@.*
+#
+# HWMON is not supported inside VF.
+#
+igt@intel_hwmon@hwmon-(read|write)
+#
 # driver rejects attempts to set wedged_mode=2 on a VF
 #
 igt@xe_wedged@wedged-at-any-timeout
@@ -67,3 +77,7 @@ igt@xe_wedged@wedged-mode-toggle
 # On VF HW PAT may not be readable
 #
 igt@xe_pat@pat-sw-hw.*
+#
+# VF does not expose intel_vsec crashlog and telemetry in sysfs
+#
+igt@xe_pmt@.*
-- 
2.34.1

