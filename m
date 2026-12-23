Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A326A606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 13:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dSOCNKC9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5471610E564;
	Wed, 23 Dec 2026 13:09:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9688C10FBA4;
 Wed, 23 Dec 2026 13:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798031161; x=1829567161;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LFQYLlqs3zPwHx58FdhLyLbOP8Jmw3mtBea7RK67jdw=;
 b=dSOCNKC9qD9HQg+jLLo/WQMYQ9iYFGS6aYZl6/h8+XBKXw9zHXKczS9r
 zkJ8FFurgbqlyw7nXvg6xS8Ka7QtIhuB7+y4aDvK1lN29CbyeRQLISJid
 9CNILiuA9wNBqniNiapscj2risKzGdE0Whs8V1YR01dOJBGh1wrJiffPA
 7yiBWpSNaoHCjN5IgubQZHNLyhpiUyFdL+Eu7qKZup+j4I47mazy3b7Fu
 OqhJTAUWJT3iF9nCRSW58Aa8FkzBLzBPPF4JFeaZ/GlxxbfiHMS3uEM+S
 fGaJUtlkDUccGUdLDUi2g4eK7ApW1DTrGFOER+hQmJo3o3NJjnwU++OtO A==;
X-CSE-ConnectionGUID: WHhSsDHaS+uAK+ubJqzd/g==
X-CSE-MsgGUID: BJDiUGGLSB2dVavjR5FQHw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7119830"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7119830"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:42 -0800
X-CSE-ConnectionGUID: x1/0/gdoRoizHLkYS8VDjQ==
X-CSE-MsgGUID: arb2mNxXQF2Rr+goee4u3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19616931"
Received: from jkrzyszt-mobl2.ger.corp.intel.com (HELO
 jkrzyszt-mobl2.intranet) ([10.245.246.107])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:40 -0800
From: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: intel-gfx-trybot@lists.freedesktop.org,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Chris Wilson <chris.p.wilson@intel.com>,
 Andi Shyti <andi.shyti@linux.intel.com>,
 Krzysztof Karas <krzysztof.karas@intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
Subject: [PATCH i-g-t 1/4] tests/intel/gem_eio: Fail on failed sysfs operations
Date: Wed, 23 Dec 2026 14:02:36 +0100
Message-ID: <20261223130345.3462749-7-janusz.krzysztofik@linux.intel.com>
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

Stress subtests now ignore failure codes returned from sysfs write
operations as if not only positive but also negative return values were
OK.  Those ignored failures may affect intended scenarios of those
subtests and let them fail in a non-obvious, hard to explain way.  This
issue was identified while working on [1], where related CI reports
contained the following debug message emitted on stderr, apparently from
a hang handler thread:

[108.074376] (gem_eio:4656) [thread:4672] igt_sysfs-DEBUG: Condition fd < 0 occurred in function igt_sysfs_vprintf, file ../lib/igt_sysfs.c:724

Since intention of igt_assert() around igt_sysfs_printf was probably to
fail on incomplete write, succeed only if expected number of characters
have been written, fail otherwise.

[1] https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/8898

Signed-off-by: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
Cc: Chris Wilson <chris.p.wilson@intel.com>
---
 tests/intel/gem_eio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tests/intel/gem_eio.c b/tests/intel/gem_eio.c
index 729aaf7ccd..3c34e6e4af 100644
--- a/tests/intel/gem_eio.c
+++ b/tests/intel/gem_eio.c
@@ -341,12 +341,12 @@ static void hang_handler(union sigval arg)
 	igt_assert_eq(timer_delete(ctx->timer), 0);
 
 	/* flush any excess work before we start timing our reset */
-	igt_assert(igt_sysfs_printf(ctx->debugfs, "i915_drop_caches",
-				    "%d", DROP_RCU));
+	igt_assert_eq(igt_sysfs_printf(ctx->debugfs, "i915_drop_caches",
+				       "%d", DROP_RCU), 3);
 	free(ctx);
 
 	igt_nsec_elapsed(ts);
-	igt_assert(igt_sysfs_printf(dir, "i915_wedged", "%llu", -1ull));
+	igt_assert_eq(igt_sysfs_printf(dir, "i915_wedged", "%llu", -1ull), 20);
 	/* -> wake up gem_sync() in check_wait() */
 
 	sched_yield();
-- 
2.55.0

