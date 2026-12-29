Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3966A606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 08:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZTKamnCg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBB7310F3E5;
	Tue, 29 Dec 2026 08:31:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B91810F3E5
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 08:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798533018; x=1830069018;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ECe4YNE5tYNQ0zzW0co10l+oYfQtjmT6TQ3y3Hmfa2w=;
 b=ZTKamnCgUXZrrEJBTdrKy0oKgQHanmnSVL7IM7U6PJlm9iPIlTrmal6A
 xphQKi2GwzFGKhUKitEjtQTOQIZrAuW7Bt+9D2rxwp8YX46bvT2chOT0s
 MZGZUyXYT1NKHKHL5tdO2JLSAzGh+Gvo8ZNAWzYfVNfCdyrInHAgnlKLu
 FT8xNBYhTQaRQAlwY7slJK6VYvZ4v/yG/cPuRCYMTEQDokdInOTu6h61I
 KeWMUk2uWlVkDsqfAPodeJxTuRXIY0Boz3sGoaWjxP9S/Hbae0W8x++yS
 lrpVmLz3N05j2Hqkaw8grPx7x/KFpfjDhKNyrfia5QzEIf4Jfnzhkeb0m g==;
X-CSE-ConnectionGUID: FUAB2LyOT4yK8Cb4DCOCrQ==
X-CSE-MsgGUID: OmrbJJiORcaZUv44zPe/1A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="374082"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="374082"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:30:17 -0800
X-CSE-ConnectionGUID: 9OvFFrrfTe+9OJv1+wambQ==
X-CSE-MsgGUID: KHbqAFTFSTSbxmfoerkqlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="11998326"
Received: from unknown (HELO hgirotra-desk.iind.intel.com) ([10.227.88.64])
 by orviesa010.jf.intel.com with ESMTP; 29 Dec 2026 00:30:17 -0800
From: himanshu.girotra@intel.com
To: igt-dev@lists.freedesktop.org
Cc: ramadevi.gandi@intel.com,
	raag.jadav@intel.com
Subject: [PATCH i-g-t] tests/intel/xe_pm: Clarify skip when Xe I2C device is
 missing
Date: Tue, 29 Dec 2026 14:00:15 +0530
Message-ID: <20261229083015.54785-1-himanshu.girotra@intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Himanshu Girotra <himanshu.girotra@intel.com>

The d3hot-i2c and d3cold-i2c subtests skip with a generic "file
descriptor adapter_fd failed" message when the i2c_designware device is
not present under the Xe PCI device. This happens on cards without an
AMC, but also when the KMD was built without Xe I2C support (e.g. a
kernel whose i2c-designware lacks the Intel Xe quirk), which makes the
skip easy to overlook during triage.

Print the expected device path and the likely reasons instead.

Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
---
 tests/intel/xe_pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tests/intel/xe_pm.c b/tests/intel/xe_pm.c
index 543f46f5b..7490b8a4e 100644
--- a/tests/intel/xe_pm.c
+++ b/tests/intel/xe_pm.c
@@ -870,7 +870,9 @@ static int find_i2c_adapter(device_t device, int sysfs_fd)
 		 (device.pci_xe->domain << 16 | device.pci_xe->bus << 8 |
 		  (device.pci_xe->dev << 3 | device.pci_xe->func)));
 	adapter_fd = openat(sysfs_fd, adapter, O_RDONLY);
-	igt_require_fd(adapter_fd);
+	igt_require_f(adapter_fd >= 0,
+		      "Xe I2C device %s not found (no AMC, or KMD built without Xe I2C support)\n",
+		      adapter);
 
 	dir = fdopendir(adapter_fd);
 	igt_assert(dir);
-- 
2.53.0

