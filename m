Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CDC606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 05:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PAqotx6B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29EB010E96A;
	Tue, 22 Dec 2026 05:40:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB13E10E6C8
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 05:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797917918; x=1829453918;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jAfo2gWAkEK9TFpOKwLAME531z4y2GAvDDrtdJ2H6E8=;
 b=PAqotx6B8WQ8M0k32A5q0WwET9Q5qClnsGxZnJ+AtZis+oAtwqGZTIh+
 cZPtRkC7iruLlmTHL9bHUlw3SeqXauNBf76LZIK2rhwkU/TikSBPcoBQC
 i8UqA00uTUBRZ0GwRCygdKPEfh3QxVZOYls0BvxSnmFO3YuGM/udvNysU
 Hp+HILZ44yX9zk29frKjMNpe44/KEcPksG9ZgOJ4q80QrO6FNc0XoWz7+
 2kqglmnXy9NUHZMbsMR3M7Q++EHWmjXKdg6TuXBPQDfbwM/KRtoxDdvDc
 mf53CaDmU+u9Re1ULnHRkVbPT41IPRVqagCqTd/j1SMf/nl8AnHeBIJnK Q==;
X-CSE-ConnectionGUID: 3kx3g8EYSSqmQwj1UdFHsw==
X-CSE-MsgGUID: w9/VygKiRrmDKuXkGi2qSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917158"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6917158"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:37 -0800
X-CSE-ConnectionGUID: dyrm8raRQM6denTKBGCQ0A==
X-CSE-MsgGUID: gmNIYkrSSFSSY9hFdPh3IQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16720601"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:35 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com, karthik.b.s@intel.com, Jeevan B <jeevan.b@intel.com>
Subject: [PATCH 1/7] lib/igt_sysfs: Don't bind fbcon without a framebuffer
Date: Tue, 22 Dec 2026 11:07:41 +0530
Message-ID: <20261222053751.1970193-2-jeevan.b@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222053751.1970193-1-jeevan.b@intel.com>
References: <20261222053751.1970193-1-jeevan.b@intel.com>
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

bind_fbcon(true) is called after every Intel driver load and from the
common exit handler. When no framebuffer device is registered, e.g.
after loading i915 or xe with disable_display=1, there is nothing for
fbcon to bind to, yet the vtconsole bind is still accepted by the
kernel: fbcon_init() warns about the missing framebuffer and returns
early, and the following redraw dereferences a NULL fb_info in
fbcon_cursor(). The test process is killed in the write() and the
console state is left broken, so the driver can't be unloaded anymore.

Seen with kms_display_module@reload-no-display on xe. The existing
xe_module_load@reload-no-display (probe_display=0),
i915_module_load@reload-no-display and i915_pm_rpm take the same path.

Only bind fbcon when a framebuffer device exists. The kernel should
reject such a bind as well, but IGT has no reason to request it.

Signed-off-by: Jeevan B <jeevan.b@intel.com>
---
 lib/igt_sysfs.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/lib/igt_sysfs.c b/lib/igt_sysfs.c
index 601e898ec..909ee3013 100644
--- a/lib/igt_sysfs.c
+++ b/lib/igt_sysfs.c
@@ -22,6 +22,7 @@
  *
  */
 
+#include <ctype.h>
 #include <inttypes.h>
 #include <sys/stat.h>
 #ifdef __linux__
@@ -1190,15 +1191,42 @@ static void bind_con(const char *name, bool enable)
 	closedir(dir);
 }
 
+/* Is any framebuffer device (/sys/class/graphics/fbN) registered? */
+static bool fb_registered(void)
+{
+	struct dirent *de;
+	bool found = false;
+	DIR *dir;
+
+	dir = opendir("/sys/class/graphics");
+	if (!dir)
+		return false;
+
+	while (!found && (de = readdir(dir)))
+		found = !strncmp(de->d_name, "fb", 2) &&
+			isdigit((unsigned char)de->d_name[2]);
+	closedir(dir);
+
+	return found;
+}
+
 /**
  * bind_fbcon:
  * @enable: boolean value
  *
  * This functions enables/disables the text console running on top of the
  * framebuffer device.
+ *
+ * Enabling is skipped when no framebuffer device is registered, e.g. after
+ * loading a driver with display disabled: there is nothing for the console
+ * to show on, and binding fbcon then makes some kernels warn in fbcon_init()
+ * and crash in fbcon_cursor().
  */
 void bind_fbcon(bool enable)
 {
+	if (enable && !fb_registered())
+		return;
+
 	/*
 	 * The vtcon bind interface seems somewhat broken. Possibly
 	 * depending on the order the console drivers have been
-- 
2.43.0

