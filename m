Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5119C606A32D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 19:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GC3Un+03
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3FAD10EB4B;
	Tue,  8 Dec 2026 19:41:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DA9810EB38
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 19:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796758822; x=1828294822;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=62Y/osGp5IBWcNVbgpmZlPwUtGLNuP5dQWXW1pRFaTU=;
 b=GC3Un+03MirSpY/Tq9kNETEnlN61951S7x5jGmh6miv6GDj61NsTVQUR
 8l7VAwZT+BQ72DicNa0F6IHtCi9m8S9YF2EdCXi/PuJn457KM1abuIS7S
 ocYxjIorXQfvjHoYbS6X8yCmC1quW17JtOB4Bb5edixHkUAFoD+AI2/Ha
 EO7W34nNBeQwBK0JcE/Ub/thLbr19ZjRpoDzOICz4sQ+14L7gJXFKOEbI
 w1tl5Jp218HbdK6wkbWjuAVhhbJgPA7lI5gXH5JyIZBKcdRTuMHsNAtly
 FZCMO/L2NAcMf1Q2JbA5/THMOktCY9VtDaCQ27KYCCmfq0Gt0trRXDY+l g==;
X-CSE-ConnectionGUID: WDQ6j+pmRZGTUlPMMGwpsQ==
X-CSE-MsgGUID: Vkuv1juYSaqfU0aj0u+6hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5795271"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5795271"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 11:40:16 -0800
X-CSE-ConnectionGUID: 1xMoETX/TOm1CToHJA40WA==
X-CSE-MsgGUID: wHfIIAaBQL63qQ3CHUd8Lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15667283"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.1])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 11:40:14 -0800
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Subject: [PATCH i-g-t v4] tools/intel_gpu_top: Create fall through for VMs
 with passthrough
Date: Tue,  8 Dec 2026 20:40:03 +0100
Message-ID: <20261208194003.182695-1-kamil.konieczny@linux.intel.com>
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

When using Virtual Machine/QEMU with vfio and iGPU passthrough
in new kernels, when only one GPU is present, the iGPU could be
undetected as new kernel could remap it in VM into BDF different
from expected 0000:00:02.0. That results with a wrong sysfs path
and prevents intel_gpu_top from running.  Create a fall through
for such cases.

v2: add missing free, change description and subject (Kamil)
v3: fix typo and use /sys/devices/ (Sebastian)
  improve description (Zbigniew)

Cc: "Zbigniew Kempczyński" <zbigniew.kempczynski@intel.com>
Cc: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Closes: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/work_items/191
Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Reviewed-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Tested-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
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

