Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB6B606A33A
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 12:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mhYTTWDz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81CCA10E64C;
	Tue,  8 Dec 2026 12:32:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E098A10E600
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 12:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796733108; x=1828269108;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=dp9eI1t7VI8wTw0CpgDmWnJKrNWewlfQ2HFuHyz2rVU=;
 b=mhYTTWDzEKas1iFEYWHrQD3sKt3EE5/nKr/PHkm7VeublCXi2sobwdUS
 jWsKnn06hs8tE5PV9Pb9hJA0XvNs//Mb4T5B85HDHaXkJS8r3RU8sP8mg
 v+OPMIAxdmiq2wb+gXWjGKOPhhNAx9T8hKzS/FcAk9osjo21GQMlMgOUl
 EXTXpbAnSr0cZZ5SoJY2Ou7IO5xkvXX+rMkoXF+ucsr2LXJlNMqdbxZ2j
 RxsS9r5Bbw1wb6NTTq/WgbbzrTaXZB6VhUq+1femkBr38Lk4Csu7yDwht
 4ilEiqNPfIZOEbDXJ+TVA/KDrgr2i+Wt/bs+vG3BR6MEpVX8a1+ZJZy6B g==;
X-CSE-ConnectionGUID: T+zb+Ww0RqawoN+aXvK1Zw==
X-CSE-MsgGUID: vObxO0BJQHGZ1q4yG0o8Fg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="62817"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="62817"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:31:48 -0800
X-CSE-ConnectionGUID: wI1UVfUNTge0n9hxrhcRIg==
X-CSE-MsgGUID: SMYKdAPlSg2f0c4xAS1Qsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16694076"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.197])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:31:46 -0800
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
Subject: [PATCH i-g-t v2] tools/intel_gpu_top: Create fall through for VMs
 with passthrough
Date: Tue,  8 Dec 2026 13:31:34 +0100
Message-ID: <20261208123134.84126-1-kamil.konieczny@linux.intel.com>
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
instead of 'i915:BDF'. Create a fall trough for such cases so
intel_gpu_top can work on VMs.

v2: add missing free, change description and subject (Kamil)

Cc: "Zbigniew Kempczyński" <zbigniew.kempczynski@intel.com>
Closes:https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/work_items/191
Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 tools/intel_gpu_top.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
index 027041684..f6fb75f0e 100644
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
+		ret = snprintf(buf, sizeof(buf), "/sys/device/%s/events", pmu_device);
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

