Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F19A606A336
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 13:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FH+eFwqA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D361810E230;
	Wed, 23 Dec 2026 13:07:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56D9710FBA4;
 Wed, 23 Dec 2026 13:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798031156; x=1829567156;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=qsZNHyJOvsrKWAWKg/zGNaygEC0PUb7AYOTgfbHHGAQ=;
 b=FH+eFwqATBj+Jpx9AmQnxNGCF+kQzxeyaSioJzOySkpofzXoAvuhgWr9
 DHBNG87zRmmlADGdXWddRWdrWXwkvpr3VUHW9wk1g5lMW5c2yPWqaah5A
 +RV5ufnqUka2Eux06/wgW5nsCbGYQthYm2KSyzdwzFVixCwpYir0GIx6J
 KwDztQRaK9behu12MX2+ArfBjnZZjXdQMqDOqVjkIiiB1v6npDKvG4dla
 k2QLg0j7nH+PpGJ8oE8fg/xy6Ybpp8M6mz8uKWBqWQnyDZHnkf3pgNM7j
 OgV8oKkp5Yxm3Nn1orgKI8sf6tHbINUIg+kJmCIO2a3Tab5PhBPGiXLq5 A==;
X-CSE-ConnectionGUID: IziSCO18TvOh7cA68AeKAg==
X-CSE-MsgGUID: pQhzb5MeTniO/S2zUCb9ig==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7119826"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7119826"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:40 -0800
X-CSE-ConnectionGUID: LKZGIB6ARbC1/loZBHRyYg==
X-CSE-MsgGUID: Kk1h0HkqTTa68CWjscNvsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19616926"
Received: from jkrzyszt-mobl2.ger.corp.intel.com (HELO
 jkrzyszt-mobl2.intranet) ([10.245.246.107])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 05:04:37 -0800
From: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: intel-gfx-trybot@lists.freedesktop.org,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Chris Wilson <chris.p.wilson@intel.com>,
 Andi Shyti <andi.shyti@linux.intel.com>,
 Krzysztof Karas <krzysztof.karas@intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
Subject: [PATCH i-g-t 0/4] tests/intel/gem_eio: Avoid heartbeat vs hang
 handler race
Date: Wed, 23 Dec 2026 14:02:35 +0100
Message-ID: <20261223130345.3462749-6-janusz.krzysztofik@linux.intel.com>
X-Mailer: git-send-email 2.55.0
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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

Also fix a few other minor identified while working on it.

Janusz Krzysztofik (4):
  tests/intel/gem_eio: Fail on failed sysfs operations
  tests/intel/gem_eio: Fix drop caches attribute name
  tests/intel/gem_eio: Avoid heartbeat vs hang handler race
  lib/i915: Fix engine property write errors ignored

 lib/i915/gem_engine_topology.c |  4 +++-
 tests/intel/gem_eio.c          | 18 +++++++++++++++---
 2 files changed, 18 insertions(+), 4 deletions(-)

-- 
2.55.0

