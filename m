Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE08606A335
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fG9S6wom
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 405FE10F800;
	Tue, 29 Dec 2026 16:30:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E779410F7DB
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 16:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798561211; x=1830097211;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=l8U1K2RJ/oYJ0M8ptflG12b3k0Y6xkDbzxLjnmV31zI=;
 b=fG9S6womZbQzy0uufYZoNMWx8lKmABwqYT+bOixBFblTyHKsrvFetGb7
 yK1IPHxoQxq9/1tXOjkc1RTy5e5+rsgiaz5/2z9eNTt1+N3cl0Qb0FxBY
 xOyfNfafK/mkYnauQ20FDMM9IQ2+6cadOou/ACKwWfunZim9Q6vgokrPo
 od8zQwSwEhpK95JUo4360qzgMlWm8599UaLx0dCbmixZiwsNDKNQTHz/F
 oNbD9tnDyCLhLDy+qKXuDk3yVlK5DS4igIVNwMnWvAFoDLlsvAxRh4v08
 OksJ/WQ9+6dWPNZkOVe1kniCYaW0ohRhr7WRTrVod43pjKK1cZkScpUAZ w==;
X-CSE-ConnectionGUID: hdibOZoFR/uBFgLjgrTYpQ==
X-CSE-MsgGUID: 7K8yoLekTNmyD8ODVLFgVA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7532794"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7532794"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:20:11 -0800
X-CSE-ConnectionGUID: YM6plqNfSuqEDBlD7fjlOg==
X-CSE-MsgGUID: HEKjtmLsQXmdV4M6KVf/XA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20358218"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:20:09 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t v2 9/9] tests/intel/xe_sriov_vgpu_profiles: Cache valid
 profile sizes
Date: Tue, 29 Dec 2026 17:19:19 +0100
Message-ID: <20261229161920.209569-10-marcin.bernatowicz@linux.intel.com>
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
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
v2:
  - Add a comment that get_valid_sizes() side effects must not be relied on
    (Piotr)
---
 tests/intel/xe_sriov_vgpu_profiles.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
index f24e3b052..288908bff 100644
--- a/tests/intel/xe_sriov_vgpu_profiles.c
+++ b/tests/intel/xe_sriov_vgpu_profiles.c
@@ -831,15 +831,31 @@ struct vgpu_sizes {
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
+ *
+ * Finding them restores the defaults, including deleting all profiles, but only
+ * if they are not cached yet. Callers must not depend on that, and must call this
+ * (or init_provision_def()) before importing profiles that they want to use.
  */
 static void get_valid_sizes(int pf, unsigned int num_vfs, struct vgpu_sizes *sizes)
 {
 	uint64_t vram_tile = 0;
 	unsigned int gt;
 
+	if (num_vfs <= MAX_CACHED_VFS && cached_sizes[num_vfs].ggtt) {
+		*sizes = cached_sizes[num_vfs];
+		return;
+	}
+
 	restore_defaults(pf);
 	*sizes = (struct vgpu_sizes) { .ctxs = UINT32_MAX, .dbs = UINT32_MAX };
 
@@ -873,6 +889,9 @@ static void get_valid_sizes(int pf, unsigned int num_vfs, struct vgpu_sizes *siz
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

