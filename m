Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E81606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 17:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b7tlaWUX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDE6F10E596;
	Tue, 29 Dec 2026 17:40:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 750CA10E596
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 17:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798565964; x=1830101964;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=xZWzxHtWqRhC7g4UUe5VEW6UkL3eeNktSlgwlK1ZNtA=;
 b=b7tlaWUXDsRcmKqIohkEJgF6vyHTZPNXNF/Esr8cfw3Qy6WDs3bBbrqG
 MxK+Xf/C09Mh2JYOjG2YF1p8q81A7WSDOGTb3IqYh7fnFAWdm1roeibCo
 kIlnGkLjdfbDemN++LsUPUb0dtfg4jwMkifqqBuro48FWGnQQDGEdkCTg
 WD2CRon7jLI8U0VsHEtCv2HO5WqbzGJfK8Hrw2hmTzioTGbH8U/X2Bvyr
 wjDsA7ux16HFGorQfDOiynZguqlAPxd/dbGT3QeSq+sdoYPG3Hg8BkKFu
 kctG7E4WXX4kMOA0fo6KZqvxBaNHXNNridiL26Op1y0sUJ/vHvf09QnV9 Q==;
X-CSE-ConnectionGUID: KjFgTrmCSuCfC3H3TGrN/A==
X-CSE-MsgGUID: eNOijG00RPqyjTNeWtP6FA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7506146"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7506146"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 09:39:23 -0800
X-CSE-ConnectionGUID: +POh3k7rQXOvZ9+JSPS+5A==
X-CSE-MsgGUID: 8vSIEItbTYa3ZgXqGmV8JA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20558326"
Received: from unknown (HELO hgirotra-desk.iind.intel.com) ([10.227.88.64])
 by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 09:39:22 -0800
From: himanshu.girotra@intel.com
To: igt-dev@lists.freedesktop.org
Cc: ramadevi.gandi@intel.com,
	sk.anirban@intel.com
Subject: [PATCH i-g-t] tests/intel/xe_survivability: Skip i2c-functionality
 without Xe I2C device
Date: Tue, 29 Dec 2026 23:09:20 +0530
Message-ID: <20261229173920.70307-1-himanshu.girotra@intel.com>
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

The i2c-functionality subtest only runs its checks if an i2c adapter is
found, and otherwise returns without any assertion. A system without
the Xe i2c_designware device, either because the card has no AMC or
because the KMD was built without Xe I2C support, therefore reports
PASS although nothing was tested.

Skip with an explicit message when the i2c_designware device is
missing, and fail if the device exists but no i2c adapter is bound to
it, so a real adapter probe failure is no longer hidden either.

Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
---
 tests/intel/xe_survivability.c | 38 ++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/tests/intel/xe_survivability.c b/tests/intel/xe_survivability.c
index 476802851..0afccfc9b 100644
--- a/tests/intel/xe_survivability.c
+++ b/tests/intel/xe_survivability.c
@@ -127,6 +127,13 @@ static void force_wedged_csc_error(int fd)
 	sleep(1);
 }
 
+static void i2c_device_path(struct pci_device *pci_xe, char *path, size_t len)
+{
+	snprintf(path, len, "/sys/bus/pci/devices/%s/%s.%d", bus_addr,
+		 "i2c_designware", (pci_xe->domain << 16 | pci_xe->bus << 8 |
+		  (pci_xe->dev << 3 | pci_xe->func)));
+}
+
 static int find_i2c_adapter(struct pci_device *pci_xe)
 {
 	char device_path[PATH_MAX];
@@ -137,9 +144,7 @@ static int find_i2c_adapter(struct pci_device *pci_xe)
 
 	igt_require(igt_kmod_load("i2c-dev", NULL) == 0);
 
-	snprintf(device_path, sizeof(device_path), "/sys/bus/pci/devices/%s/%s.%d", bus_addr,
-		 "i2c_designware", (pci_xe->domain << 16 | pci_xe->bus << 8 |
-		  (pci_xe->dev << 3 | pci_xe->func)));
+	i2c_device_path(pci_xe, device_path, sizeof(device_path));
 	device_dir = opendir(device_path);
 
 	if (!device_dir)
@@ -198,19 +203,26 @@ static void set_survivability_mode(int configfs_device_fd, bool value)
 
 static void test_i2c_functionality(int configfs_device_fd, struct pci_device *pci_xe)
 {
-	if (find_i2c_adapter(pci_xe) >= 0) {
-		/* Enable survivability mode */
-		set_survivability_mode(configfs_device_fd, true);
+	char device_path[PATH_MAX];
 
-		/* check presence of survivability mode sysfs */
-		check_survivability_mode_sysfs();
+	i2c_device_path(pci_xe, device_path, sizeof(device_path));
+	igt_require_f(access(device_path, F_OK) == 0,
+		      "Xe I2C device %s not found (no AMC, or KMD built without Xe I2C support)\n",
+		      device_path);
+	igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
+		     "No i2c adapter bound to %s\n", device_path);
 
-		/* Check i2c adapter after survivability mode */
-		igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
-			     "i2c not initialized\n");
+	/* Enable survivability mode */
+	set_survivability_mode(configfs_device_fd, true);
 
-		set_survivability_mode(configfs_device_fd, false);
-	}
+	/* check presence of survivability mode sysfs */
+	check_survivability_mode_sysfs();
+
+	/* Check i2c adapter after survivability mode */
+	igt_assert_f(find_i2c_adapter(pci_xe) >= 0,
+		     "i2c not initialized\n");
+
+	set_survivability_mode(configfs_device_fd, false);
 }
 
 static void test_spinner_after_recovery(int fd)
-- 
2.53.0

