Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB104606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 13:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LwTxHYmS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D5E010E08B;
	Wed, 30 Dec 2026 13:28:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 731E010E0C7
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 13:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798637264; x=1830173264;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=HFowMgZ5kC4UyfTMqWONO+dSP7eWzlxitvbNQ6tLqTA=;
 b=LwTxHYmSDe3lwM/ahqmp08GyzKh97XlNmZSwBN5rpfVC+K6qm4cKN5Na
 1MnwFw6TiD0Z/ADpI8UJoC2FhEyAlFjVx1dgpALe33Nc7JcJnRLGrho1G
 9g+rQZ028TuaI+pE0CNQmumE5y8rtaN9vgH0gLDm1bbAeWV/NZYz3MavC
 NmDpYzHy4xoMmMHhYbzIslVZDMrdD85DkcDJl69/2DHzj0oM49HDHWzY1
 5TON9Z2e58V6MQBWSDdtPdGlAeLKqDmHNTpi73/pWTNL5NAtXiaBtX/zE
 YZPtn5Hht8sxb+8mjMI8wuL5Ej/Dfgt7w5s28hrjhRqVdSvaekbtBzYmU g==;
X-CSE-ConnectionGUID: rFZPZTYHTAWICHUcjPTNlQ==
X-CSE-MsgGUID: XmCumriKRmqSF8Q4bvBcOg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7565671"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7565671"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 05:27:44 -0800
X-CSE-ConnectionGUID: pKRnf5cqQc6zPYkLKky+UQ==
X-CSE-MsgGUID: 1o/2DkAiSwaubsROZq2mcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="18514305"
Received: from unknown (HELO hgirotra-desk.iind.intel.com) ([10.227.88.64])
 by orviesa009.jf.intel.com with ESMTP; 30 Dec 2026 05:27:44 -0800
From: himanshu.girotra@intel.com
To: igt-dev@lists.freedesktop.org
Cc: ramadevi.gandi@intel.com,
	sk.anirban@intel.com
Subject: [PATCH i-g-t v2] tests/intel/xe_survivability: Skip i2c-functionality
 without Xe I2C device
Date: Wed, 30 Dec 2026 18:57:42 +0530
Message-ID: <20261230132742.82197-1-himanshu.girotra@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Himanshu Girotra <himanshu.girotra@intel.com>

The i2c-functionality subtest only runs its checks if an i2c adapter is
found, and otherwise returns without any assertion. A system without
the Xe I2C adapter, either because the card has no AMC or because the
KMD was built without Xe I2C support, therefore reports PASS although
nothing was tested.

Skip with an explicit message when no Xe I2C adapter is found.

v2: Skip on find_i2c_adapter() to minimize the change (Anirban)

Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
---
 tests/intel/xe_survivability.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/tests/intel/xe_survivability.c b/tests/intel/xe_survivability.c
index 476802851..6e38db220 100644
--- a/tests/intel/xe_survivability.c
+++ b/tests/intel/xe_survivability.c
@@ -198,19 +198,20 @@ static void set_survivability_mode(int configfs_device_fd, bool value)
 
 static void test_i2c_functionality(int configfs_device_fd, struct pci_device *pci_xe)
 {
-	if (find_i2c_adapter(pci_xe) >= 0) {
-		/* Enable survivability mode */
-		set_survivability_mode(configfs_device_fd, true);
+	igt_require_f(find_i2c_adapter(pci_xe) >= 0,
+		      "Xe I2C adapter not found (no AMC, or KMD built without Xe I2C support)\n");
 
-		/* check presence of survivability mode sysfs */
-		check_survivability_mode_sysfs();
+	/* Enable survivability mode */
+	set_survivability_mode(configfs_device_fd, true);
 
-		/* Check i2c adapter after survivability mode */
-		igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
-			     "i2c not initialized\n");
+	/* check presence of survivability mode sysfs */
+	check_survivability_mode_sysfs();
 
-		set_survivability_mode(configfs_device_fd, false);
-	}
+	/* Check i2c adapter after survivability mode */
+	igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
+		     "i2c not initialized\n");
+
+	set_survivability_mode(configfs_device_fd, false);
 }
 
 static void test_spinner_after_recovery(int fd)
-- 
2.53.0

