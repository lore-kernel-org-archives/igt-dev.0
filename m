Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF0D606A327
	for <igt-dev@archiver.kernel.org>; Sun, 13 Dec 2026 05:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=COuTeAPh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC71710E134;
	Sun, 13 Dec 2026 05:39:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD07B10E7B6
 for <igt-dev@lists.freedesktop.org>; Sun, 13 Dec 2026 05:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797140284; x=1828676284;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=xyeMCddB+iTQYD96M+0bGuXLpKNC6WgDJkpoS8Yru/Q=;
 b=COuTeAPhb1y9gUQHqonzK6BcPFYFL065A07BKw4/n7nHC712nMNF5zKc
 gxZZbtajIp8tF2rvrGWpd3zF7DIoEGORqfCXNsSk1oENRuMIAoP6A0/cx
 aOPXWEPUMaX/p1FVuPJjLtoqzElu7P5Y+55VJ0h8UtqrKhYf2PVUIQCa0
 pTXmWjPsr8DDQMIbW/QZt/RThT2PFjFM43ZulaYZhbQnn6MJYHZyfJ6Hs
 1hne1EUjmYpTqcp8CHt1+mJDn6o8wRiq2yW3tQFjSFw+L4Hu9xWZfjzMm
 vifnCFRZhXfCJjWFXyJWYQndycsSCCRAdrKEDzPa7dVzkvtlqTj7bUWu8 w==;
X-CSE-ConnectionGUID: FUABlyldQEGYw7OuVcw54A==
X-CSE-MsgGUID: 5GzrZuv5Q4WS+8IFz6ZeCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6168098"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6168098"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 12 Dec 2026 21:38:03 -0800
X-CSE-ConnectionGUID: UW2MQ/pSRaOl07Vrc2mJrw==
X-CSE-MsgGUID: JsERid/sQkm6a1esE+fjmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16735705"
Received: from hgirotra-desk.iind.intel.com ([10.190.216.57])
 by fmviesa006.fm.intel.com with ESMTP; 12 Dec 2026 21:38:03 -0800
From: himanshu.girotra@intel.com
To: igt-dev@lists.freedesktop.org
Subject: [PATCH i-g-t] lib/pciids: sync with kernel commit 9df918656244
Date: Sun, 13 Dec 2026 11:08:01 +0530
Message-ID: <20261213053801.348757-1-himanshu.girotra@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Himanshu Girotra <himanshu.girotra@intel.com>

Synchronize PCI IDs with drm-next kernel up to 9df918656244,
which includes the following changes:

commit 9df918656244 ("drm/xe/nvlp: add new PCI ID")

Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
---
 lib/pciids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/pciids.h b/lib/pciids.h
index ab02bef26..7d6bcba05 100644
--- a/lib/pciids.h
+++ b/lib/pciids.h
@@ -914,6 +914,7 @@
 
 /* NVL-P */
 #define INTEL_NVLP_IDS(MACRO__, ...) \
+	MACRO__(0xD74F, ## __VA_ARGS__), \
 	MACRO__(0xD750, ## __VA_ARGS__), \
 	MACRO__(0xD751, ## __VA_ARGS__), \
 	MACRO__(0xD752, ## __VA_ARGS__), \
-- 
2.53.0

