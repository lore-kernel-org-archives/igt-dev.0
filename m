Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89CB606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 16:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NNt99QtB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 574FC10EA02;
	Wed, 16 Dec 2026 16:33:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D06AF10E4E0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 16:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797438768; x=1828974768;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=kiIHilmMLo1QfOudjLnnFVozGYG6e7ho5SFHUWxDfPg=;
 b=NNt99QtBEJ1kthdsVsOJOXslGNg4Nxhrb4VwUZh8w/boh8WCby1gV0Kb
 UNdk6vIgL1JCGJJu1RAcDP1HXyjx5Q7QP3Wl7VxRE8OVtwV4xL4SLmUdq
 fXlRacYkejd3RiNx2pX/5LLgzTbjELtNqc1QTyMVAR18lNiqNYjIxPcZc
 X0rqPBUMcTzFYuzgG7+xm4bkDMv3vkpRe/vm+A+cqm2GZLWBzdDSSrQbQ
 N6ORiYrZNBJcfKrAgei/c3ZePkLE+eYw+QWBR5TXxadTU7d6XtoDPCXOC
 qUIxPfJxM2zAL7poXuOt6wY80jVSzwbj2M3l75nc5O0uUbjRKfvD4Elz6 Q==;
X-CSE-ConnectionGUID: 5vchEAkcSKGtNeNScyKpXA==
X-CSE-MsgGUID: C4sxHA0vSDeSTG3d1b0npA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576051"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576051"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:32:04 -0800
X-CSE-ConnectionGUID: jUSVwV8sSDGu6GCW7BFZ0Q==
X-CSE-MsgGUID: p1ZhPf+/ScipHXOEV1IFKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17257100"
Received: from vmuppidi-nuc8i7beh.iind.intel.com ([10.223.55.76])
 by orviesa008.jf.intel.com with ESMTP; 16 Dec 2026 08:32:01 -0800
From: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: ramadevi.gandi@intel.com, himanshu.girotra@intel.com,
 jakub1.kolakowski@intel.com,
 Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
Subject: [PATCH i-g-t v2] intel-ci: Update VF and VM blocklists
Date: Wed, 16 Dec 2026 22:05:54 +0530
Message-ID: <20261216163554.190749-1-venkateswara.rao.muppidi@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add enteries to the xe.sriov-vf.blocklist xe.sriov-vm.blocklist
for tests that are expected to skip in SR-IOV VF and VM environments

- xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?: context restore
  is not supported on VF/VM.
- xe_ras@gpu-health: gpu health sysfs is not available on VF/VM.
- xe_pm@d3cold*, d3hot*, vram-d3cold-threshold,
  s3-d3(hot|cold)-basic-exec*, s4-d3(hot|cold)-basic-exec*: runtime
  PM (D3hot/D3cold) is not supported on VF/VM.
v2:
- Instead of adding five new xe_pm d3 entries, fix the existing
  'igt@xe_pm@.*d3' regex to 'igt@xe_pm@.*d3.*' and update its comment
  to "PCI and runtime power management capability not present in VF
  mode" (jakub)

Signed-off-by: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
---
 tests/intel-ci/xe.sriov-vf.blocklist.txt | 11 +++++++++--
 tests/intel-ci/xe.sriov-vm.blocklist.txt | 11 +++++++++--
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
index a1d4b4e7c..0d7c6c81a 100644
--- a/tests/intel-ci/xe.sriov-vf.blocklist.txt
+++ b/tests/intel-ci/xe.sriov-vf.blocklist.txt
@@ -47,9 +47,9 @@ igt@xe_exec_reset@gt-mocs-reset
 igt@xe_live_ktest@xe_mocs
 igt@xe_pm@.*-mocs
 #
-# PCI power management capability not present in VF mode
+# PCI and runtime power management capability not present in VF mode
 #
-igt@xe_pm@.*d3
+igt@xe_pm@.*d3.*
 #
 # freq0 node not available for VF
 #
@@ -84,3 +84,10 @@ igt@xe_pat@pat-sw-hw.*
 # VF does not expose intel_vsec crashlog and telemetry in sysfs
 #
 igt@xe_pmt@.*
+#context restore is not supported on VF
+#
+igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
+#
+# valid Skip: gpu health sysfs not supported for VF
+#
+igt@xe_ras@gpu-health
diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
index 788adf5c6..2beb01ce0 100644
--- a/tests/intel-ci/xe.sriov-vm.blocklist.txt
+++ b/tests/intel-ci/xe.sriov-vm.blocklist.txt
@@ -48,9 +48,9 @@ igt@xe_exec_reset@gt-mocs-reset
 igt@xe_live_ktest@xe_mocs
 igt@xe_pm@.*-mocs
 #
-# PCI power management capability not present in VF mode
+# PCI and runtime power management capability not present in VF mode
 #
-igt@xe_pm@.*d3
+igt@xe_pm@.*d3.*
 #
 # freq0 node not available for VF
 #
@@ -81,3 +81,10 @@ igt@xe_pat@pat-sw-hw.*
 # VF does not expose intel_vsec crashlog and telemetry in sysfs
 #
 igt@xe_pmt@.*
+#context restore is not supported on VM
+#
+igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
+#
+# valid Skip: gpu health sysfs not supported for VM
+#
+igt@xe_ras@gpu-health
-- 
2.43.0

