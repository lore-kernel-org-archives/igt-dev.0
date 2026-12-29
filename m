Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B270606A501
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DxkNT+3P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43CF810F7DD;
	Tue, 29 Dec 2026 16:21:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4004210F7DC
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 16:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798561171; x=1830097171;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=HLVcVMyMYGtcQPSM9POQm8sfeB009GQPH9yqvnnYG54=;
 b=DxkNT+3P0M8n9C324bEmbLs4Br0ZOxVmvHHFRvNWzUhl+zvkzV8nIzrX
 7+eaVU5mRl0XmomY7UtMGbL0Spm77HNlqBqc7YnvM06HLB8BAXifCrLlS
 iPqmZDyCRHDuE80ZdDubA94aBBiV2j7gPqwqPU4/pUCzVprelO7lfnuCp
 nVWk3+PIP5PXEjK3FHGamqWCVwJSYTYOSc5odFufPu2qGimJ32leeZBs9
 /MIYVMI02Oa2XdmRIKv0EEmfadHfHu1i94AdU6/NhVUTWcMwtFrRpS2Rp
 7VDGv6vCPUuzgHQflIPNIV9Pf39Dpx5kTyU3IpRrxym3AJEwrglu1FS9B g==;
X-CSE-ConnectionGUID: FgqeFmwUTBiMeqxJ0xihRg==
X-CSE-MsgGUID: Oq0C0Jv4STOlYimpFfeRJg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7407905"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7407905"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:31 -0800
X-CSE-ConnectionGUID: f9/FBDwRQ0yKaV4OKHQtnQ==
X-CSE-MsgGUID: aMHU6/sjTny19eVhLITONw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="22226769"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:30 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t v2 1/9] lib/igt_sysfs_choice: Increase limits to fit
 many VGPU profiles
Date: Tue, 29 Dec 2026 17:19:11 +0100
Message-ID: <20261229161920.209569-2-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Xe PF provisioning_mode attribute lists the "auto" and "custom"
modes and all imported VGPU profiles, up to 64 of them, with names up
to 15 characters long. That doesn't fit in the former limits of 256
characters and 16 tokens. Increase them to cover the maximum case.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 lib/igt_sysfs_choice.c | 3 ---
 lib/igt_sysfs_choice.h | 8 ++++++--
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/lib/igt_sysfs_choice.c b/lib/igt_sysfs_choice.c
index 5ce2a2b70..a0d629c8a 100644
--- a/lib/igt_sysfs_choice.c
+++ b/lib/igt_sysfs_choice.c
@@ -8,9 +8,6 @@
 #include "igt_core.h"
 #include "igt_sysfs.h"
 
-#define IGT_SYSFS_CHOICE_MAX_LEN 256
-#define IGT_SYSFS_CHOICE_MAX_TOKENS 16
-
 /**
  * igt_sysfs_choice_parse() - parse sysfs enumerated choice buffer
  * @buf: NUL-terminated buffer with sysfs contents
diff --git a/lib/igt_sysfs_choice.h b/lib/igt_sysfs_choice.h
index b354c774a..f40af5ba3 100644
--- a/lib/igt_sysfs_choice.h
+++ b/lib/igt_sysfs_choice.h
@@ -8,8 +8,12 @@
 #include <stddef.h>
 #include <stdbool.h>
 
-#define IGT_SYSFS_CHOICE_MAX_LEN    256
-#define IGT_SYSFS_CHOICE_MAX_TOKENS 16
+/*
+ * Large enough for the modes list of the Xe PF with the maximum of 64 VGPU
+ * profiles, each with up to 15 characters long name, besides "auto" and "custom".
+ */
+#define IGT_SYSFS_CHOICE_MAX_LEN    2048
+#define IGT_SYSFS_CHOICE_MAX_TOKENS 72
 
 /**
  * struct igt_sysfs_choice - parsed sysfs enumerated choice attribute
-- 
2.53.0

