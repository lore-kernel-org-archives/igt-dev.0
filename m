Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723F8606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 14:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XroGsh/E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28C8B10E693;
	Tue,  8 Dec 2026 14:23:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7C9B10E693
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 14:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796739756; x=1828275756;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=wowQa6owWz6IrjGFEb06H9DwNV79SfoMdbdj5pcUiLk=;
 b=XroGsh/EpKMi0+QcWgQ/Z/V8qzyNIDaH4zuXSqHJQXt1t5kIocBgcZmm
 nPmnk+DFGBIvFxXE1omrjO3kId3sLY6eBun/OhwUtpG13coAElkicdFjJ
 LOLm3mueyPyXOs0S0gU4jOtbVgCNQlmIxI7+KYjzZOu8Zq4FleCTtaCHX
 /YCTvI+riaNjEld4114R9KCbyDJu1Nmc6QrPTcxnqzAFdr22yTACNUYMU
 1Q7wbGO3UVE3fbIIBHBCA20NFeRlf+tQ2NXvE0udSRsRZW/CUmEUq4YYE
 LmWyEI3Iv9RBlpCrJ6dHGDP9x4G+jlw5VhKRTyuQV3+tWgGgfLF/P5XNt g==;
X-CSE-ConnectionGUID: ipyfQZrDQyCOz3/vY6fHAA==
X-CSE-MsgGUID: cpP0pWi9StmuwU+TcHsHxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5702114"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5702114"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:22:35 -0800
X-CSE-ConnectionGUID: uPbWAabFSXqrPfYkeWwLMg==
X-CSE-MsgGUID: bCnqqfGOTyubBSiYYVyDiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15391855"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.197])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:22:33 -0800
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Subject: [PATCH i-g-t v3] tools/intel_gpu_top: Create fall through for VMs
 with passthrough
Date: Tue,  8 Dec 2026 15:22:22 +0100
Message-ID: <20261208142222.139621-1-kamil.konieczny@linux.intel.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When using Virtual Machine/QEMU with passthrough, the iGPU could
be undetected or the GPU device could have simple 'i915' name,
instead of 'i915:BDF'. Create a fall through for such cases so
intel_gpu_top can work on VMs.

v2: add missing free, change description and subject (Kamil)
v3: fix typo and use /sys/devices/ (Sebastian)

Cc: "Zbigniew Kempczyński" <zbigniew.kempczynski@intel.com>
Cc: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Closes: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/work_items/191
Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 tools/intel_gpu_top.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
index 027041684..6155272eb 100644
--- a/tools/intel_gpu_top.c
+++ b/tools/intel_gpu_top.c
@@ -2331,6 +2331,25 @@ static char *tr_pmu_name(struct igt_device_card *card)
 	return device;
 }
 
+static char *get_pmu_device(struct igt_device_card *card)
+{
+	char *pci_slot_name = card->pci_slot_name;
+
+	if (pci_slot_name[0] && !is_igpu_pci(pci_slot_name)) {
+		char buf[128], *pmu_device;
+		int ret;
+
+		pmu_device = tr_pmu_name(card);
+		ret = snprintf(buf, sizeof(buf), "/sys/devices/%s/events", pmu_device);
+		if (ret > 0 && ret < sizeof(buf) && !access(buf, F_OK))
+			return pmu_device;
+
+		free(pmu_device);
+	}
+
+	return strdup("i915");
+}
+
 static void interactive_stdin(void)
 {
 	struct termios termios = { };
@@ -2757,10 +2776,7 @@ int main(int argc, char **argv)
 		goto exit;
 	}
 
-	if (card.pci_slot_name[0] && !is_igpu_pci(card.pci_slot_name))
-		pmu_device = tr_pmu_name(&card);
-	else
-		pmu_device = strdup("i915");
+	pmu_device = get_pmu_device(&card);
 
 	codename = igt_device_get_pretty_name(&card, false);
 
-- 
2.55.0

