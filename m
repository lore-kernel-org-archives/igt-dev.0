Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FA7606A31A
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 13:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mKZ1+Vun
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DA4C10E523;
	Wed, 23 Dec 2026 13:11:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30E0310FBF9;
 Wed, 23 Dec 2026 13:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798031162; x=1829567162;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Hmi52+Ondv2PhNsIAJv66vQYYHVPuSVlp0WvayR3ahE=;
 b=mKZ1+Vun7dHHDoE69XUN/tkTNvvL8FmbztPv4qFp1huv7EgFEvh3PyIc
 acvZlx7vYTK0KbotuOG6U9auFKrZ5aZAkGK8LiGBpPmO8rDj/gIWulgST
 XbQGggIpfw/RoGROOC47Nw25tvVi5c/FyHkIpZnxSno/Iao+jhkiGQWCD
 4qWTpeFy9M/H/YoQvS2tLKmABtHejbPteKVDgBgXZgu5AaETo06Oz6KUc
 g0TsL6CokQzFKHXMzL/YiAEhd6SSPYgEpLH3KPQVcRPxKNMh713pYRJUZ
 8MA3lzrZIYv++l5Zhwh820Mow/ePw0GmKiJOSLKWCm3Wzi6W8bZRQudSr A==;
X-CSE-ConnectionGUID: t8OmKctWTSaVd0z+X64wFg==
X-CSE-MsgGUID: i0vS67eRRqqvphdRDrGmQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7119840"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7119840"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:48 -0800
X-CSE-ConnectionGUID: OAD+Jar4Qz+GkXLxjT/Ymw==
X-CSE-MsgGUID: YXYqdi16RPuGjWdvZGTWGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19616949"
Received: from jkrzyszt-mobl2.ger.corp.intel.com (HELO
 jkrzyszt-mobl2.intranet) ([10.245.246.107])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:46 -0800
From: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: intel-gfx-trybot@lists.freedesktop.org,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Chris Wilson <chris.p.wilson@intel.com>,
 Andi Shyti <andi.shyti@linux.intel.com>,
 Krzysztof Karas <krzysztof.karas@intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
Subject: [PATCH i-g-t 3/4] tests/intel/gem_eio: Avoid heartbeat vs hang
 handler race
Date: Wed, 23 Dec 2026 14:02:38 +0100
Message-ID: <20261223130345.3462749-9-janusz.krzysztofik@linux.intel.com>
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

In *-stress subtests, we set up a spin, then a hang timer supposed to
reset the engine occupied by the spin, and then we wait for
consecutively submitted batches to complete.  Those steps are repeated
in a loop.  That works as expected as long as the engine with the spin
is not reset in another way, e.g., with heartbeat.  Among all
configurations exercised in CI, there is one where just this happens.

On vcs0 (bsd) engine of SNB, we can't synchronize with the spin start
due to broken store dword support.  Instead, we wait for an arbitrary
period of 500 ms before assuming the spin has started.  After that time
has elapsed, a chance for the heartbeat to reset the spinning engine
before our hang timer that is started next can do it raises
significantly.  Since we don't disarm the timer when that happens, a
hang handler it triggers can interfere with next loop iteration and
reset a new spin immediately.  As a result, the subtest fails when
trying to get a confirmation that the just submitted spin is running.

Since those subtests use their own engine hang watchdog, disable the
heartbeat on the problematic engine while they are executed on it.
Since the driver rejects attempts to set heartbeat to 0 on engines that
can't do a preemption based reset, set an extremely long heartbeat
period instead.

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/8898
Signed-off-by: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
Cc: Chris Wilson <chris.p.wilson@intel.com>
---
 tests/intel/gem_eio.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/tests/intel/gem_eio.c b/tests/intel/gem_eio.c
index 20745b394e..6de02ec836 100644
--- a/tests/intel/gem_eio.c
+++ b/tests/intel/gem_eio.c
@@ -44,6 +44,7 @@
 
 #include "i915/gem.h"
 #include "i915/gem_create.h"
+#include "i915/gem_engine_topology.h"
 #include "i915/gem_ring.h"
 #include "igt.h"
 #include "igt_device.h"
@@ -1008,9 +1009,20 @@ static void test_reset_stress(int fd, unsigned int flags)
 			ctx0 = context_create_safe(fd);
 			ahnd = get_reloc_ahnd(fd, ctx0->id);
 
+			if (!gem_can_store_dword(fd, eb_ring(e)) ||
+			    !gem_scheduler_enabled(fd))
+				igt_assert_eq(gem_engine_property_printf(fd, e->full_name,
+									 "heartbeat_interval_ms",
+									 "60000"), 5);
+
 			reset_stress(fd, ahnd, ctx0, e->name, eb_ring(e), flags);
 		}
 
+		if (!gem_can_store_dword(fd, eb_ring(e)) ||
+		    !gem_scheduler_enabled(fd))
+			igt_debug_on(gem_engine_property_printf(fd, e->full_name,
+								"heartbeat_interval_ms",
+								"250") != 3);
 		put_ahnd(ahnd);
 		intel_ctx_destroy(fd, ctx0);
 	}
-- 
2.55.0

