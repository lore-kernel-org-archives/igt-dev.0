Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECFC606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 23 Dec 2026 15:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BVhcDqGH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3B0F10FD06;
	Wed, 23 Dec 2026 15:25:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD50D10FD0C;
 Wed, 23 Dec 2026 15:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798039483; x=1829575483;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=rziFA6KtDdpzfhGrAxRCOXGssVWldz/s3LOC+LLepsI=;
 b=BVhcDqGHG+yVVkRFTBbir1LNoqEdZyDLcGNUR4CysQP/pkAgeI05BWTk
 0oVhPgMGBb+E4hRorfFGFBnOZ9gvRi5pZDRln1MpE38o8p0C40L8skuPl
 GgpywdtT1h74N0heaogjDjw1DtC7mOL5EoN6tNZhdXJWkU5RBuy5RRv49
 Le5i+04ON/WCVH3bByy/QIE2zt5SsqpssvcpR5iN8S3O1LfVpnUDe2Q9r
 aFYMAYlpTY6ZkATAcocs9/91Evz0u5DSiV3zcSHt7iRSqnniYfyriyah2
 noATtTOxu5n75eIWpsgjxB/McIt/1oUZq+YFNJXwWaC6U0ZqFeh5wF/MJ A==;
X-CSE-ConnectionGUID: 5YWoWBD9TwecVHdR7I5mhQ==
X-CSE-MsgGUID: YYkOQG3zQ3m9VbYDWmsmRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1075506"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="1075506"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 07:24:42 -0800
X-CSE-ConnectionGUID: clgWVHMSQOWuetRU83OvgA==
X-CSE-MsgGUID: oPY+DdDXRxW6nzv0zO8JLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19424180"
Received: from jkrzyszt-mobl2.ger.corp.intel.com ([10.245.246.107])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 07:24:40 -0800
Message-ID: <d888da06c81561066e15cf85f4b1b853e8720f00.camel@linux.intel.com>
Subject: Re: [PATCH i-g-t 0/4] tests/intel/gem_eio: Avoid heartbeat vs hang
 handler race
From: Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: intel-gfx-trybot@lists.freedesktop.org, Kamil Konieczny	
 <kamil.konieczny@linux.intel.com>, Chris Wilson <chris.p.wilson@intel.com>,
 Andi Shyti <andi.shyti@linux.intel.com>, Krzysztof Karas
 <krzysztof.karas@intel.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>
Date: Wed, 23 Dec 2026 16:24:19 +0100
In-Reply-To: <20261223130345.3462749-6-janusz.krzysztofik@linux.intel.com>
References: <20261223130345.3462749-6-janusz.krzysztofik@linux.intel.com>
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

My intention was to send a copy to the i915 mailing list,
intel-gfx@lists.freedesktop.org,=C2=A0not to trybot, sorry.

Thanks,
Janusz

On Wed, 2026-12-23 at 14:02 +0100, Janusz Krzysztofik wrote:
> In *-stress subtests, we set up a spin, then a hang timer supposed to
> reset the engine occupied by the spin, and then we wait for
> consecutively submitted batches to complete.  Those steps are repeated
> in a loop.  That works as expected as long as the engine with the spin
> is not reset in another way, e.g., with heartbeat.  Among all
> configurations exercised in CI, there is one where just this happens.
>=20
> On vcs0 (bsd) engine of SNB, we can't synchronize with the spin start
> due to broken store dword support.  Instead, we wait for an arbitrary
> period of 500 ms before assuming the spin has started.  After that time
> has elapsed, a chance for the heartbeat to reset the spinning engine
> before our hang timer that is started next can do it raises
> significantly.  Since we don't disarm the timer when that happens, a
> hang handler it triggers can interfere with next loop iteration and
> reset a new spin immediately.  As a result, the subtest fails when
> trying to get a confirmation that the just submitted spin is running.
>=20
> Since those subtests use their own engine hang watchdog, disable the
> heartbeat on the problematic engine while they are executed on it.
> Since the driver rejects attempts to set heartbeat to 0 on engines that
> can't do a preemption based reset, set an extremely long heartbeat
> period instead.
>=20
> Also fix a few other minor identified while working on it.
>=20
> Janusz Krzysztofik (4):
>   tests/intel/gem_eio: Fail on failed sysfs operations
>   tests/intel/gem_eio: Fix drop caches attribute name
>   tests/intel/gem_eio: Avoid heartbeat vs hang handler race
>   lib/i915: Fix engine property write errors ignored
>=20
>  lib/i915/gem_engine_topology.c |  4 +++-
>  tests/intel/gem_eio.c          | 18 +++++++++++++++---
>  2 files changed, 18 insertions(+), 4 deletions(-)
