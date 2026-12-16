Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C42606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 11:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XttD5MRE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6884A10E2A4;
	Wed, 16 Dec 2026 11:54:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38D2C10E2A4
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 11:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797421980; x=1828957980;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=elt8VvZ8yZqnHMLMg7PQu/kiu//Kel8UPur8Gqr/KLI=;
 b=XttD5MRExmjoaXzKjdR97Ti/mCWY+zcMoZAkSPp48Prx2EL52wM10sBN
 oPq0Ub1th9NH1gtyeIv3K+yDEJr5hDkJ3qQudDfAtffPkGK9wmsy/ngRP
 OiGhghf32NuirRDLkrmxRB4zImBsq4Xj1jPYjPuZh4OblHL4DyvgEGL6i
 Ly4uHTHVY/x69FQEZtBXHxQAaw1PHP4/K7ykRfYlXeaXSVirYyGUHwmDZ
 29srqzVNz4Y4rUT7ZvE0HbfvXE2JzPeGlTXK+nUXZs9ozPNsE2wLGfN+b
 B6wHAzSYmCG8wzpTq+QEneUyt7fGRplSTzgZ6DI5J97HgyxeQu4jtwZc5 A==;
X-CSE-ConnectionGUID: nAkyFsAlRRu+QLzsiZaEjA==
X-CSE-MsgGUID: xNVCfsp2QmSizl+D33tQUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6461334"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6461334"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:52:59 -0800
X-CSE-ConnectionGUID: KatxVMQESJeEivWk70ADxA==
X-CSE-MsgGUID: 03DcmBHEQMKdqSwuK0XMdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19046789"
Received: from vmuppidi-nuc8i7beh.iind.intel.com ([10.223.55.76])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 03:52:57 -0800
From: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: ramadevi.gandi@intel.com, himanshu.girotra@intel.com,
 jakub1.kolakowski@intel.com,
 Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
Subject: [PATCH i-g-t] intel-ci: Update VF and VM blocklists
Date: Wed, 16 Dec 2026 17:26:50 +0530
Message-ID: <20261216115650.33786-1-venkateswara.rao.muppidi@intel.com>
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

Signed-off-by: Venkateswara Rao Muppidi <venkateswara.rao.muppidi@intel.com>
---
 tests/intel-ci/xe.sriov-vf.blocklist.txt | 15 +++++++++++++++
 tests/intel-ci/xe.sriov-vm.blocklist.txt | 15 +++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
index a1d4b4e7c..964d02acf 100644
--- a/tests/intel-ci/xe.sriov-vf.blocklist.txt
+++ b/tests/intel-ci/xe.sriov-vf.blocklist.txt
@@ -84,3 +84,18 @@ igt@xe_pat@pat-sw-hw.*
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
+#
+#valid Skip: runtime pm is not supported on VF
+#
+igt@xe_pm@d3cold.*
+igt@xe_pm@d3hot.*
+igt@xe_pm@vram-d3cold-threshold
+igt@xe_pm@s3-d3(?:hot|cold)-basic-exec.*
+igt@xe_pm@s4-d3(?:hot|cold)-basic-exec.*
diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
index 788adf5c6..7205b69a7 100644
--- a/tests/intel-ci/xe.sriov-vm.blocklist.txt
+++ b/tests/intel-ci/xe.sriov-vm.blocklist.txt
@@ -81,3 +81,18 @@ igt@xe_pat@pat-sw-hw.*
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
+#
+#valid Skip: runtime pm is not supported on VM
+#
+igt@xe_pm@d3cold.*
+igt@xe_pm@d3hot.*
+igt@xe_pm@vram-d3cold-threshold
+igt@xe_pm@s3-d3(?:hot|cold)-basic-exec.*
+igt@xe_pm@s4-d3(?:hot|cold)-basic-exec.*
-- 
2.43.0

