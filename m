Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EFB606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FvqRGT6O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 397E410E906;
	Wed,  2 Dec 2026 17:31:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B5E410E52A
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 17:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796232619; x=1827768619;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=vSKeB9/gcttCKgEHqDKhkxyHkKzM0W/hkS+hDJPVVxY=;
 b=FvqRGT6OD6FhCYHmrBpUH8x4aBrPJCWYu6AHQWyGQO7rynf44izkmGJ9
 VWY2i/+9HHn/dURuFNEebpNvClUsVRKuYUp6xnMAZ6ME5Jj2k4e0JoZXl
 DKZ8vjvgWfne+gKC6EdzEfwgatgad/QaWZ9coQZ1bJKVPJk1h8F6x73mq
 vGxgeVRB+fR2O9aIvC3rRfnkn8l/qjzfkmp13U6UQssCczs9+S13p4K7j
 eAEIpk4aDl02uL7FQEsM7ftkT/3fDg/KlhX+9eshnOVcIcK6D7s5Y5SZF
 BjpYsOvC8a7sLKxV+mIgGg0Xv+XIqJJy0T0giCRhi2FtMaA1ZxUseqMKw A==;
X-CSE-ConnectionGUID: g+WT4tRbToqA9nKtfJRy3A==
X-CSE-MsgGUID: v1FX3VKiQXKnDhNBPbKJFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5069587"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5069587"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:30:18 -0800
X-CSE-ConnectionGUID: yFlRoEP+SvKz9is75ThYiQ==
X-CSE-MsgGUID: r/pfSZNOTB2rNuCjYEri8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="14101264"
Received: from tmistat.igk.intel.com ([10.91.34.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 09:30:18 -0800
From: Jakub Kolakowski <jakub1.kolakowski@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Jakub Kolakowski <jakub1.kolakowski@intel.com>,
 Ramadevi Gandi <ramadevi.gandi@intel.com>,
 Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>,
 Adam Miszczak <adam.miszczak@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [i-g-t v2] tests/intel-ci: Update VF and VM blocklists
Date: Wed,  2 Dec 2026 18:24:57 +0000
Message-ID: <20261202182457.2162202-1-jakub1.kolakowski@intel.com>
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

Add tests related to survivability mode and HWMON. Also add selected
xe_pmu tests.

v2: update patch to be able to apply it on top of new changes

Cc: Ramadevi Gandi <ramadevi.gandi@intel.com>
Cc: Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Signed-off-by: Jakub Kolakowski <jakub1.kolakowski@intel.com>
---
 tests/intel-ci/xe.sriov-vf.blocklist.txt | 12 +++++++++++-
 tests/intel-ci/xe.sriov-vm.blocklist.txt | 12 +++++++++++-
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
index ea0f478f4..38a279d2f 100644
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
diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
index 09b3540aa..4eac304f7 100644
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
-- 
2.43.0

