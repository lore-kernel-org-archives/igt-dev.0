Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95150606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 17:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nRrPWqbP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B1A910E7C5;
	Thu,  3 Dec 2026 17:27:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F2E510E7C5
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 17:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796318754; x=1827854754;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=tYKN5NyVBreKFZC8bb3TdFaPgn42qtkp6sedDFZ15MU=;
 b=nRrPWqbPq52w4VOKsdnLJadoxYo1PqHUG5M3ezoSMkz6wp2hXMlqW0ck
 vAO39/1Bm5ebz+DpGuJ1+aln2Uu8WJyL3pXsn3oBF9kbjXT5Sx2kQWo5l
 hAP4iu5KKboA4W1EZycnUFKdl0s6G3rp+sFvgOxYhs+UJd8xQ3IF+LwEF
 9RWMqyfX8JMZhJuJCP23r7bAAfoxX9II4/rblZRzEQ5IP5RUMFauDwsEo
 c4Kx7V14pUMMec50QaV9k29d45bAhruvrZcL7RjtntTpu4c75C9C8xs8v
 I4j3/KwH6PuOJKyA33qLOMv13ehwNolideFVw92/Iz5ZZHGL9dhIxFL1+ Q==;
X-CSE-ConnectionGUID: fEFNAkppQY67Hw1BIF/jiw==
X-CSE-MsgGUID: mQMw2DPNQxG/r5p3Ma64mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5284903"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5284903"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:25:53 -0800
X-CSE-ConnectionGUID: 7GpBuPGfTYWCNb74qoy/Ug==
X-CSE-MsgGUID: AWcF67E+QcSZQp6Gk5rXiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15626761"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.62])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:25:53 -0800
From: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: [PATCH i-g-t] lib/intel_chipset: Check pci device class for default
 device
Date: Thu,  3 Dec 2026 18:25:47 +0100
Message-ID: <20261203172547.1445863-2-zbigniew.kempczynski@intel.com>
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

Integrated Intel GPU devices are wired to 00:02.0 PCI BDF. On VMs
where device is passed via PCI passthrough 00:02.0 might not point
to GPU device. For example it may be Intel network device so BDF
and vendor matches. It may be surprising when using intel_reg because
no error occurs but it accesses network instead GPU MMIO. Take into
account device class and use iterator if default device is not a GPU.

Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
---
 lib/intel_chipset.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/intel_chipset.c b/lib/intel_chipset.c
index 283ee4a066..da20140e15 100644
--- a/lib/intel_chipset.c
+++ b/lib/intel_chipset.c
@@ -83,7 +83,8 @@ static struct pci_device *intel_pci_device_by_class(unsigned int class)
 	/* Grab the Intel device. Try the canonical slot first, then
 	 * walk the entire PCI bus for a matching device. */
 	pci_dev = pci_device_find_by_slot(0, 0, 2, 0);
-	if (pci_dev == NULL || pci_dev->vendor_id != 0x8086) {
+	if (pci_dev == NULL || pci_dev->vendor_id != 0x8086 ||
+			pci_dev->device_class >> 16 != class) {
 		struct pci_device_iterator *iter;
 		struct pci_id_match match;
 
-- 
2.43.0

