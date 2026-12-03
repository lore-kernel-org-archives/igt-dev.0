Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD11606A32C
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 21:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pe51M5e8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E83BA112BF8;
	Thu,  3 Dec 2026 21:03:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 586D410E734
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 21:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796331737; x=1827867737;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=sH15x4/uZorTU/IEx9wnpXPl4Ep9jmn5se29qzxK/tc=;
 b=Pe51M5e8zc/j6gygOui5Gypat48xQBPNJVeDtNZaZ4PDg7n24gvYEfQT
 4KaKBVtK0UYjSOFGEKx4pm1mvx5896boRvVu1uTzBFAfUC/Zt8l0aNFhu
 fPgeKVofz3Oobov8Lmi3L1nxsJFSIbD2betZ/m7unwtzsnopyzpA6+nMU
 +qc0NEHHogc0mHUhx4/DOR3UZF820upKXhkdMOt6RWSwm/hF1YH3V8F1r
 rUUbHmjB30Xhs+44F0xCghlVt0XGo55zbghbz8sNjV0H30L7UwkbNzzEX
 kBzGfUSldV8++bqLJm6w4kjtT0oRemQBuwigXobhh+nbAg45tMFl1EzXV g==;
X-CSE-ConnectionGUID: MPBDz3maTAG8Xuk6L+1VFw==
X-CSE-MsgGUID: dDI9hY8ESTaknZDPTZaKlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5243110"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5243110"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:02:16 -0800
X-CSE-ConnectionGUID: mNacqCbwT3iKRizaE6Wzsw==
X-CSE-MsgGUID: uNmnpZqIRz+9q4DTyeVNdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14480844"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.62])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:02:11 -0800
From: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 =?UTF-8?q?=C5=81ukasz=20=C5=81aguna?= <lukasz.laguna@intel.com>
Subject: [PATCH i-g-t] tools/intel_reg: Dead code removal
Date: Thu,  3 Dec 2026 22:02:05 +0100
Message-ID: <20261203210204.1530249-2-zbigniew.kempczynski@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Likely there was some overlook during review process but executing
device scan is unnecessary when using pciaccess library.

Remove igt_devices_scan() and igt_devices_free() as they are not
needed to call pciaccess functions.

Cc: Łukasz Łaguna <lukasz.laguna@intel.com>
Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
---
 tools/intel_reg.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/tools/intel_reg.c b/tools/intel_reg.c
index 49afe91c080..aa81bc8161e 100644
--- a/tools/intel_reg.c
+++ b/tools/intel_reg.c
@@ -1220,10 +1220,8 @@ static bool find_dev_from_slot(struct pci_device **pci_dev, char *opt_slot)
 		return false;
 	}
 
-	igt_devices_scan();
 	*pci_dev = pci_device_find_by_slot(bdf.domain, bdf.bus, bdf.dev, bdf.func);
 	ret = is_intel_card_valid(*pci_dev);
-	igt_devices_free();
 
 	if (!ret)
 		fprintf(stderr, "Cannot find PCI card given by slot '%s'\n", opt_slot);
-- 
2.43.0

