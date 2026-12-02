Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42AA606A322
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LCrk0SK+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7881A10E657;
	Wed,  2 Dec 2026 12:15:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E6E410E424
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 12:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796213684; x=1827749684;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=jiucXzAcu6Nx3CdHM+0bfOdQ/WHg4gOBZUuNCQtJ46o=;
 b=LCrk0SK+q4UpQf68tKe16rX/kVRaVczyhMDZlV8FglcGSzjRD0wKrs4p
 FP4XI30Sjqux+/Af4jhwNLFsh5G8t9eQ+7g/OPJk9KJZu6wWVPqCiY1kZ
 u1qYBGT+pte7p5zW19fwRqbm57uD3azpdZ/6oYiKcCsWOfqbcjih60ngO
 H0l2TKayt841lRZ6VLN7Qmj0cK3s7fefZWfyjoROUhtAHt4Xy3pWHa3E+
 jdTEmWXTtZpIB/gktC/H/aKt5c0A99/YISl6NzrnKAoYEVR8pWEmf14yV
 kdrv2YvVoVrIc8oDOXCMWkWjUIf51l2dZpCbOWGJ175XVaCajPT7dQL+z g==;
X-CSE-ConnectionGUID: wyDazP7FTiWLW3qzMByqiQ==
X-CSE-MsgGUID: gJfMjvXuTvKOMT7uEbpN/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4979678"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4979678"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:14:44 -0800
X-CSE-ConnectionGUID: JzGkKkDhRYWNa1Qrcwnu4Q==
X-CSE-MsgGUID: uuMYMY+XTbGI0BsJRfSRcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="14068561"
Received: from anirban-z690i-a-ultra-plus.iind.intel.com ([10.190.216.83])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:14:42 -0800
From: Sk Anirban <sk.anirban@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 karthik.poosa@intel.com, raag.jadav@intel.com, soham.purkait@intel.com,
 mallesh.koujalagi@intel.com, hiresh.kumar.yadav@intel.com,
 Sk Anirban <sk.anirban@intel.com>
Subject: [PATCH] tests/intel/xe_wedged: Fix DEVPATH check for cold-reset wedge
Date: Wed,  2 Dec 2026 17:27:49 +0530
Message-ID: <20261202115748.775971-2-sk.anirban@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The cold-reset-wedged subtest validated the uevent DEVPATH by
looking for the device's PCI BDF in it.

Recent kernel RAS changes moved probe-time error processing to an
earlier point in device initialization. A cold-reset wedge is now
declared before the DRM device is registered, so the uevent
DEVPATH no longer contains the PCI hierarchy. It holds only the
card node, e.g. "DEVPATH=/card0".

Drop the BDF match and compare the last DEVPATH component with
the card name predicted before rebind.

Signed-off-by: Sk Anirban <sk.anirban@intel.com>
---
 tests/intel/xe_wedged.c | 39 ++++++++++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 7 deletions(-)

diff --git a/tests/intel/xe_wedged.c b/tests/intel/xe_wedged.c
index c67a4dda5..07e04927b 100644
--- a/tests/intel/xe_wedged.c
+++ b/tests/intel/xe_wedged.c
@@ -93,7 +93,27 @@ static void force_wedged(int fd)
 	sleep(1);
 }
 
-static void wait_for_wedged_uevent(struct udev_monitor *mon)
+/*
+ * The card index may change across rebind and the bound device is wedged, so
+ * predict it: DRM reuses the lowest minor that is not held by another device.
+ */
+static void predict_card_name_after_rebind(char *card, size_t len)
+{
+	char path[PATH_MAX], real[PATH_MAX];
+	unsigned int idx;
+
+	for (idx = 0; idx < 64; idx++) {
+		snprintf(path, sizeof(path), "/sys/class/drm/card%u", idx);
+
+		/* Free slot, or our own card which gets released by the unbind */
+		if (!realpath(path, real) || strstr(real, pci_slot))
+			break;
+	}
+
+	snprintf(card, len, "card%u", idx);
+}
+
+static void wait_for_wedged_uevent(struct udev_monitor *mon, const char *card)
 {
 	struct udev_device *dev;
 	const char *prop_val;
@@ -118,9 +138,10 @@ static void wait_for_wedged_uevent(struct udev_monitor *mon)
 
 		if (prop_val && !strcmp(prop_val, "cold-reset")) {
 			event_received = true;
-			igt_assert_f(dev_path && strstr(dev_path, pci_slot),
-				     "Expected bus address '%s' to be part of DEVPATH '%s'",
-				     pci_slot, dev_path);
+			igt_assert_f(dev_path &&
+				     !strcmp(strrchr(dev_path, '/') + 1, card),
+				     "Expected '%s' in DEVPATH '%s'",
+				     card, dev_path);
 			udev_device_unref(dev);
 			break;
 		}
@@ -415,6 +436,7 @@ int igt_main()
 
 	igt_subtest_f("cold-reset-wedged") {
 		struct udev_monitor *mon;
+		char card[NAME_MAX];
 
 		errno = 0;
 		igt_skip_on_f(!IS_CRESCENTISLAND(intel_get_drm_devid(fd)),
@@ -430,15 +452,18 @@ int igt_main()
 		ignore_wedged_in_dmesg();
 		mon = igt_watch_uevents();
 
+		predict_card_name_after_rebind(card, sizeof(card));
+
 		drm_close_driver(fd);
 		igt_kmod_rebind("xe", pci_slot);
-		wait_for_wedged_uevent(mon);
+		wait_for_wedged_uevent(mon, card);
 		/*
-		 * Rebind to restore device operation. The first wedge decrements
+		 * Bind again to restore device operation. The first wedge decrements
 		 * times to zero, disabling further fault injection even though
 		 * probability remains at 100.
 		 */
-		igt_kmod_rebind("xe", pci_slot);
+		igt_kmod_bind("xe", pci_slot);
+
 		fd = drm_open_driver(DRIVER_XE);
 		test_spinner_after_recovery(fd);
 	}
-- 
2.43.0

