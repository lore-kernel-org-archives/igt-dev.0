Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E482606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 03:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jckQ3VC8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C97D410E083;
	Thu,  3 Dec 2026 03:17:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D9D310E72B
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 03:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796267792; x=1827803792;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=5h9GTtE3L0t/222xjQpTSuWn/WYDjaCSVu4PNYC8lcE=;
 b=jckQ3VC87aeMbeDKRJsjw46lSfaE+o/37yb9v5pQaGoVn2/uSyCcFhlT
 xnnueBjodfi90unHGpN0FChYfU2olJlPn+S0U5j0rmS0CyJB6D0Nupkx/
 QJ1SzbNP6dqIhHQDqU4n0JFKk/t79FBDpxtWZKIPq2tXlGcscnPrdcfQt
 eO+OdCLEPQrx5y1WDqFPdZkKkM/0bSOxez5wXVFKjB9hVhWdLzE8z+mxG
 3q/RoExSrlzURwadi2OjAg1UNgPZ7vb4uCsCp/IT+oUxhxC33XfF7CkVq
 MThUINI5BHHiJcy3O531uxPIruLBjhaCPmxAhzJJ5mD+uBcWv8KtGqDkT A==;
X-CSE-ConnectionGUID: XORg8gzDQY29GIJ3ILLMog==
X-CSE-MsgGUID: tZSv73DGRlCCCWFpq/q0GA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5229763"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5229763"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:16:31 -0800
X-CSE-ConnectionGUID: TYdwYSesTmqsdumjlHYudg==
X-CSE-MsgGUID: h/BYev53Ttuh1iBWdiQa3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13517830"
Received: from avandhic-nuc7i7bnh.iind.intel.com ([10.190.239.45])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:16:29 -0800
From: Avandhica S R <avandhica.s.r@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: sowmiya.s@intel.com,
	avandhica.s.r@intel.com
Subject: [PATCH i-g-t v1] tests/intel/kms_fbcon_fbt: Fix Do not drop DRM
 master in restore_fbcon()
Date: Thu,  3 Dec 2026 08:45:19 +0530
Message-ID: <20261203031519.998942-1-avandhica.s.r@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igt_device_drop_master(drm->fd); at restore_fbcon drops
the master and for the next subtest it enters without
master fd and tries to unset all crtcs that makes test
assertion to fail.

Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
---
 tests/intel/kms_fbcon_fbt.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/tests/intel/kms_fbcon_fbt.c b/tests/intel/kms_fbcon_fbt.c
index 378d0ea8a..17c7a989f 100644
--- a/tests/intel/kms_fbcon_fbt.c
+++ b/tests/intel/kms_fbcon_fbt.c
@@ -343,7 +343,6 @@ static void restore_fbcon(struct drm_info *drm)
 {
 	kmstest_unset_all_crtcs(drm->fd, drm->res);
 	igt_remove_fb(drm->fd, &drm->fb);
-	igt_device_drop_master(drm->fd);
 	kmstest_set_vt_text_mode();
 }
 
-- 
2.53.0

