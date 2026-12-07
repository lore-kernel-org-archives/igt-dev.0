Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13056606A31D
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 16:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ncyyIECE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6432C10E474;
	Mon,  7 Dec 2026 16:17:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12E8010F47B
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 16:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796660154; x=1828196154;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=sLlbLfIn5rqfoavzV94QQZRZJ5XK6F3mAG5dnWuYRFU=;
 b=ncyyIECEQ3L2r1MO4p7PjV4YQwXkgGLtvsjU2i5jmQmRqSC2F30T/ZJB
 mZQ6cNN+Njh+0/jOVOL1VIXiBpk6PNKFDklC2s5CYylIYtd+GNKltUVEN
 abW9wMrN7TbgGf09KvCB8qUE5tsWcdoYAUercUgC4ViHGB8BKyymKSW+t
 IWICoUowtm5bMyuGVVgC/Ne57CHjKlHTE28UkVMJmj2P+ZdZEWaycMC6Z
 P+THnum9cfu+pK9Qn2oMI7NP81YTV3oe27hc22w52VVpLLXdqRxyfzitU
 uRrNeKw62xGzs3fnxW5DtvhmUEzF5NgJN2qK4nS7OPgf4ZRZV3s4ASfZh g==;
X-CSE-ConnectionGUID: 2m8mreAjS3Ce2ZJ0eJI7YQ==
X-CSE-MsgGUID: x6xYv0rIQxSIEthtAiPEQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5620461"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5620461"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:15:54 -0800
X-CSE-ConnectionGUID: g9Anc+SnQy+j+oJeFkKYcA==
X-CSE-MsgGUID: 7VZCvp64Rg2LFaLXR6AR7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15203331"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:15:53 -0800
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
Subject: [PATCH i-g-t] tools/intel_gpu_top: Create fall through for pmu device
Date: Mon,  7 Dec 2026 17:15:38 +0100
Message-ID: <20261207161538.79748-1-kamil.konieczny@linux.intel.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When using Virtual Machine/QEMU with passthrough, the iGPU could
be undetected or the VM device could have simple 'i915' name,
instead of 'i915:BDF'. Create a fall trough for such cases so
intel_gpu_top can work on VMs.

Cc: "Zbigniew Kempczyński" <zbigniew.kempczynski@intel.com>
Closes:https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/work_items/191
Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 tools/intel_gpu_top.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
index 027041684..dd85ac7ce 100644
--- a/tools/intel_gpu_top.c
+++ b/tools/intel_gpu_top.c
@@ -2331,6 +2331,23 @@ static char *tr_pmu_name(struct igt_device_card *card)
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
+		ret = snprintf(buf, sizeof(buf), "/sys/device/%s/events", pmu_device);
+		if (ret > 0 && ret < sizeof(buf) && !access(buf, F_OK))
+			return pmu_device;
+	}
+
+	return strdup("i915");
+}
+
 static void interactive_stdin(void)
 {
 	struct termios termios = { };
@@ -2757,10 +2774,7 @@ int main(int argc, char **argv)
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

