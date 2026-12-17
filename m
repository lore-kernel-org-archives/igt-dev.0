Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EBE606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 00:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=abwwepM7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6245710EAD6;
	Thu, 17 Dec 2026 00:59:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A55B910EAD6
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 00:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797469093; x=1829005093;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=N83or2Wjw+/Pm2T3T0wn5nkuEcx1zlp+QqnE1SgXA/s=;
 b=abwwepM7s1cXYaajOBjBDPghbXY9p0DkFiuAJFXoh5bwP++Odk+Fm2Lt
 1FPvpY44KHb59CvVQxF2GncjaZz0V6a6C0L0BUlBAW9UNV5ErDNxBb9LS
 h7Nga4bsH1cj7IcjmtwnMItUdw1M5WdE46uuS/mbH7+u7e1A3PBEcsMFC
 USmmY/BcJxx2VKeJmp5KWJloRiF6BhGVCGffJmOtPSh2guUo5u4bLJ3IO
 qp/R3QmvfXIDVmGVRYOpfG9wOvCfvJryYL5pWUdYkrMGYwiw2lB7C7TEB
 +TjsJ4x+PpNkM1ZWGzooGuvuHnXVG2TrDjp7XnWw6XtSSfd8wuuPQZ0D1 w==;
X-CSE-ConnectionGUID: K9D1qTOsRfi6oZTeQPr39g==
X-CSE-MsgGUID: mcTooafURr6O3id0jMBPMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6453832"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6453832"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 16:58:12 -0800
X-CSE-ConnectionGUID: N/73AQPWTbeR/9HLBt0Ydw==
X-CSE-MsgGUID: z56tb3AnRyOmNagvRKpoYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17604635"
Received: from vmuppidi-nuc8i7beh.iind.intel.com ([10.223.55.76])
 by orviesa007.jf.intel.com with ESMTP; 16 Dec 2026 16:58:11 -0800
From: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: ramadevi.gandi@intel.com, himanshu.girotra@intel.com,
 jakub1.kolakowski@intel.com,
 Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
Subject: [PATCH i-g-t v3] intel-ci: Update VF and VM blocklists
Date: Thu, 17 Dec 2026 06:32:04 +0530
Message-ID: <20261217010204.473343-1-venkateswara.rao.muppidi@intel.com>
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
v3:
- Remove "valid Skip: " prefix and add missing '#' separator for consistent
  formatting (jakub)

Signed-off-by: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
---
 tests/intel-ci/xe.sriov-vf.blocklist.txt | 12 ++++++++++--
 tests/intel-ci/xe.sriov-vm.blocklist.txt | 12 ++++++++++--
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
index a1d4b4e7c..13b786268 100644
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
@@ -84,3 +84,11 @@ igt@xe_pat@pat-sw-hw.*
 # VF does not expose intel_vsec crashlog and telemetry in sysfs
 #
 igt@xe_pmt@.*
+#
+# context restore is not supported on VF
+#
+igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
+#
+# gpu health sysfs not supported for VF
+#
+igt@xe_ras@gpu-health
diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
index 788adf5c6..f57fbfb70 100644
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
@@ -81,3 +81,11 @@ igt@xe_pat@pat-sw-hw.*
 # VF does not expose intel_vsec crashlog and telemetry in sysfs
 #
 igt@xe_pmt@.*
+#
+# context restore is not supported on VM
+#
+igt@xe_configfs@ctx-restore-(mid|post)-bb(-invalid)?
+#
+# gpu health sysfs not supported for VM
+#
+igt@xe_ras@gpu-health
-- 
2.43.0

