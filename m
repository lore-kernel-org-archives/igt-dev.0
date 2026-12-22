Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CD3606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 11:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R1W+DV2l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 451DA10E32E;
	Tue, 22 Dec 2026 11:05:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4555510EADB
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 10:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797936919; x=1829472919;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jQx3sd3bupa2l84sOnlkMQO5+H/c1FkB7d3sOforI/I=;
 b=R1W+DV2l5vy4VKJUWzC0K/vu4Hd8TcP93/HrWcCNqwaNfvcnE2I8RASV
 ywXJwDc6IH51sjN4EXPcmg+uoJrKnb3KpSnXovySduZj57plnRKAbYRyl
 WjWYwsIbgpXQs5dYWmjbMHWGa5lQ2w70n+kdb6XfpkKMBdZI0DZwc1oBj
 KCztp+EcR/6WYTJTyT6Tyz6Hna1MjgMfWk+e7xMnvmqCEwxb5oJDfLX1+
 L85/KFs4w/uPUbT96hnwOc1bi6zOi6XjT7glqKuspQ54zVtXcmBFK1dSn
 Nu2G01fQOQ8POzkCfr2gHiMteAFVbL2Rt/6diadJw1D70LXaF2FQvAr7r w==;
X-CSE-ConnectionGUID: PNlzNRB2Sn2G6WbaNJcFWw==
X-CSE-MsgGUID: gLS7+U2NR6uHbS3l4SDdnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6940634"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6940634"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:55:19 -0800
X-CSE-ConnectionGUID: KWwI6dmkRW+QQHDrFvGpcQ==
X-CSE-MsgGUID: tlTXvTOPTX2rAUYlMseevA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19340128"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:55:18 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t 9/9] tests/intel/xe_sriov_vgpu_profiles: Cache valid
 profile sizes
Date: Tue, 22 Dec 2026 11:54:34 +0100
Message-ID: <20261222105434.1358881-10-marcin.bernatowicz@linux.intel.com>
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

Finding the resource sizes that are valid for a profile means enabling
the VFs with the auto-provisioning, reading the quotas, and disabling
the VFs again. It takes seconds, and the result depends only on the
platform and the number of VFs, but it is repeated for every profile
created by every subtest.

Remember the sizes found for the given number of VFs, to shorten the
subtests that need more than one profile, or run after others.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Lukasz Laguna <lukasz.laguna@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 tests/intel/xe_sriov_vgpu_profiles.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
index 487b5c44e..77fb95d8e 100644
--- a/tests/intel/xe_sriov_vgpu_profiles.c
+++ b/tests/intel/xe_sriov_vgpu_profiles.c
@@ -698,6 +698,13 @@ struct vgpu_sizes {
 	uint32_t dbs;
 };
 
+/*
+ * Sizes depend only on the platform and the number of VFs, and finding them
+ * takes seconds, so remember them for the next profiles of the same test run.
+ */
+#define MAX_CACHED_VFS	64
+static struct vgpu_sizes cached_sizes[MAX_CACHED_VFS + 1];
+
 /*
  * Profile sizes that are valid on any platform: take what the auto-provisioning
  * gives to each of @num_vfs VFs.
@@ -706,6 +713,11 @@ static void get_valid_sizes(int pf, unsigned int num_vfs, struct vgpu_sizes *siz
 {
 	unsigned int gt;
 
+	if (num_vfs <= MAX_CACHED_VFS && cached_sizes[num_vfs].ggtt) {
+		*sizes = cached_sizes[num_vfs];
+		return;
+	}
+
 	restore_defaults(pf);
 	*sizes = (struct vgpu_sizes) { .ctxs = UINT32_MAX, .dbs = UINT32_MAX };
 
@@ -733,6 +745,9 @@ static void get_valid_sizes(int pf, unsigned int num_vfs, struct vgpu_sizes *siz
 	igt_debug("%u VFs: ggtt=%" PRIu64 " vram=%" PRIu64 " ctxs=%u dbs=%u\n",
 		  num_vfs, sizes->ggtt, sizes->vram, sizes->ctxs, sizes->dbs);
 	igt_require(sizes->ggtt && sizes->ctxs);
+
+	if (num_vfs <= MAX_CACHED_VFS)
+		cached_sizes[num_vfs] = *sizes;
 }
 
 static void init_provision_def(int pf, struct xe_vgpu_profile_def *def, const char *name,
-- 
2.53.0

