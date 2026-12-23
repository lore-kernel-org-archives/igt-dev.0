Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB8B606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 13:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fzF2avhY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7473A10E230;
	Wed, 23 Dec 2026 13:08:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1429B10FBF3;
 Wed, 23 Dec 2026 13:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798031157; x=1829567157;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sts3+Cqlsv56Zyofve06zRLPdCsSAxWsmhF1JkPBf5o=;
 b=fzF2avhYYHYzQrJlleKMR9JkZs93D81BWaHyDAdYe2pBHYxr8MulhlRS
 WUpgkDS74CqXZY02sMYl3oG7GvAuSTezA6swvRk0FO97xqnZ55/kYUd/0
 pq4fUO99BJWqEzf02PAVavyn5uGkSD7vklUuAIAz9QlnjVwciMFJ5Q/IX
 rzJpO3Bw5LdsMoocfqCD+gkiYoaTyWV9UI2p3D6R7wtbQlqhnnnfWK12Z
 3BmWxMfmH8h9n6SBu+4Vj/kBH/5JAi4UbnOTY+u/p6I3Z0ikgQDmM8wJC
 QJvXxoDsPoBCJ+zuDy/F9G36fNv6QMOnGc5h2xbAUGEpVwtdLgDuYbOZj A==;
X-CSE-ConnectionGUID: TGyA84fCRvWlKb/U6y4UYw==
X-CSE-MsgGUID: 4rsuG4H5RY6xz03THrez9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7119836"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7119836"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:46 -0800
X-CSE-ConnectionGUID: yS/8kO4tR9qkzp/HFu4yUQ==
X-CSE-MsgGUID: 4P2hzyebSeaoZGOqW0k6HA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19616942"
Received: from jkrzyszt-mobl2.ger.corp.intel.com (HELO
 jkrzyszt-mobl2.intranet) ([10.245.246.107])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:42 -0800
From: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: intel-gfx-trybot@lists.freedesktop.org,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Chris Wilson <chris.p.wilson@intel.com>,
 Andi Shyti <andi.shyti@linux.intel.com>,
 Krzysztof Karas <krzysztof.karas@intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
Subject: [PATCH i-g-t 2/4] tests/intel/gem_eio: Fix drop caches attribute name
Date: Wed, 23 Dec 2026 14:02:37 +0100
Message-ID: <20261223130345.3462749-8-janusz.krzysztofik@linux.intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261223130345.3462749-6-janusz.krzysztofik@linux.intel.com>
References: <20261223130345.3462749-6-janusz.krzysztofik@linux.intel.com>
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hang handler used by check_wait() tries to flush excess work before
wedging the GPU, but instead of "i915_gem_drop_caches", it opens a
non-existent "i915_drop_caches", incorrectly named probably after
"i915_drop_caches_*() C identifiers in the i915 driver.  As a result,
the intended RCU flush is never performed.

This issue, discovered while working on [1], was reported by CI on
stderr only on subtest failures as a debug message:

[108.074376] (gem_eio:4656) [thread:4672] igt_sysfs-DEBUG: Condition fd < 0 occurred in function igt_sysfs_vprintf, file ../lib/igt_sysfs.c:724

Use correct attribute name.

[1] https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/8898

Signed-off-by: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
Cc: Chris Wilson <chris.p.wilson@intel.com>
---
 tests/intel/gem_eio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/intel/gem_eio.c b/tests/intel/gem_eio.c
index 3c34e6e4af..20745b394e 100644
--- a/tests/intel/gem_eio.c
+++ b/tests/intel/gem_eio.c
@@ -341,7 +341,7 @@ static void hang_handler(union sigval arg)
 	igt_assert_eq(timer_delete(ctx->timer), 0);
 
 	/* flush any excess work before we start timing our reset */
-	igt_assert_eq(igt_sysfs_printf(ctx->debugfs, "i915_drop_caches",
+	igt_assert_eq(igt_sysfs_printf(ctx->debugfs, "i915_gem_drop_caches",
 				       "%d", DROP_RCU), 3);
 	free(ctx);
 
-- 
2.55.0

