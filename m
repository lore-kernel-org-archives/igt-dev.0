Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A415B606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F7Bv0dzk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E3E410EADB;
	Tue, 22 Dec 2026 10:57:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50D9C10EADB
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 10:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797936884; x=1829472884;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=guJyFqcLa9F11+vuwpPTuwmq727Y26GtDuPmYA1OcmU=;
 b=F7Bv0dzkNr4fkLHWrGnGG4u4s5CQPWCna6qY7M8OV0rirO43EQFm3m/h
 UpiFmkrojf8ETOBJ6apPWNQ1pzVIqdkaLWv93C82+oRSuRWhKTpSUOvSu
 SnML6ZtxTYtWcTX+YyMFDdIKj7U/Rak1EqjAmZGeTSsrbHP9OnW9QiELm
 Au0uC7jkGuhWyDcJOHMy+bG57tvGowaUb5poCOoOzFJINDA5wxRUYttGP
 PqW6Rw0Ug99TZiaaATesLiUBVCa85hiuvCCvmDkteDp+T72aFXx5JBBFQ
 G/VEXYp0E3Ni/2c8MZ2G/Ej6wyeczcm8efAUFqbtaa9vN6JxrHnXU5LLo g==;
X-CSE-ConnectionGUID: SCuv7yicQ9ahHC7QwSoJsg==
X-CSE-MsgGUID: jWEnkJaVS6CuMUWfu3Ji2w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6642743"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6642743"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:54:44 -0800
X-CSE-ConnectionGUID: XUH1fEsjSuWs1aGzluq5wQ==
X-CSE-MsgGUID: lulvxA84RamqI7xsk3iNjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="15851838"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:54:43 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t 1/9] lib/igt_sysfs_choice: Increase limits to fit many
 VGPU profiles
Date: Tue, 22 Dec 2026 11:54:26 +0100
Message-ID: <20261222105434.1358881-2-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

