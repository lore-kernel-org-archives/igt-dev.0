Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC4E606A689
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 15:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e/1eCTTX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D28CF10E9DD;
	Tue, 22 Dec 2026 15:48:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5623310E9DD
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 15:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797954437; x=1829490437;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=bzp/gcefpMFIYAzgsmI1AxGtUdhyPOdKUkfYu7rLcRw=;
 b=e/1eCTTXnacMihlwMLuzhpxa6MNBSFvb6SX2aCd1p+8niPoXSBA8DpLC
 dFgE3ClwnCMzFnQ+FFkI2SQEYn9JNEEjww5TYAI0czftAeUjpALNxPhtj
 JSvsnm3rFPaO1gx+N9W4Br8rl1vRDinKlbUA38MbTYO9rP97Tv1/Hf4yf
 hFMsERmioACXssNTR9xjEe3VCIadtDnSn/Pd4vbhDsRdxu7f83K6pJcSX
 GU+aoa/nElwkRMo+dfY7aR2jpiQWE6E4QJTI6y5kQgxl/t5CnadEAr0Us
 1N8gKKMTOaaULD0EyE8nukwc1gm5hXbs2+2GMiLzyX2M3GvRBv4SaQnpK w==;
X-CSE-ConnectionGUID: yilv8EPqRMST1SH/GlYNKA==
X-CSE-MsgGUID: HGYRa07oT+Sy26fwMW4hsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6988004"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6988004"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:47:16 -0800
X-CSE-ConnectionGUID: IswezLc9R2yAQnUHJcXJOw==
X-CSE-MsgGUID: Xo3GqjQBS4CZ8PAWf9lWcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18954781"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:47:14 -0800
Date: Tue, 22 Dec 2026 16:47:12 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Cc: igt-dev@lists.freedesktop.org, daniele.ceraolospurio@intel.com, 
 kamil.konieczny@intel.com
Subject: Re: [PATCH] tests/perf_pmu: Fix busy-double-start for GuC backend
Message-ID: <sb3w43rzg7mrz56m4y7qlwmvco5uoegkqtdwyh7pjmatkcbvkk@nw4tbhsfe75u>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 igt-dev@lists.freedesktop.org, daniele.ceraolospurio@intel.com, 
 kamil.konieczny@intel.com
References: <20261222005234.2675069-2-umesh.nerlige.ramappa@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222005234.2675069-2-umesh.nerlige.ramappa@intel.com>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Umesh,
On 2026-12-21 at 16:52:35 -0800, Umesh Nerlige Ramappa wrote:
> On GuC-based platforms, backend could switch work at a very fast rate
> determined by "timeslice_duration_ms". For a default value of 1 ms, the
> switching latencies could add up really quickly over the test duration.
> 
> While this works fine, workaround and other factors that may kick in for
> some platforms at context switches add to the context switch latencies.
> 
> Choose a reasonable timeslice for this test so that expected and actual
> busyness is within acceptable threshold. A 10ms timeslice works well for
> this specific use case.
> 
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/4349
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
> Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Applied, thanks!

Regards,
Kamil

> ---
> v2: Use gem_engine_property_scanf/printf instead of opening the engine
>     sysfs directory directly (Daniele)
> v3: Restore timeslices on test failure (Daniele)
> v4: Use exit handler to restore timeslices on process termination (Daniele)
> v5: Restore timeslices in the test too; move the context check and exit
>     handler into the subtest (Daniele, Kamil)
> ---
>  tests/intel/perf_pmu.c | 135 ++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 132 insertions(+), 3 deletions(-)
> 
> diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
> index 3a7f3410961f..6d626e3762e7 100644
> --- a/tests/intel/perf_pmu.c
> +++ b/tests/intel/perf_pmu.c
> @@ -405,6 +405,83 @@ busy_start(int gem_fd, const intel_ctx_t *ctx,
>  	gem_quiescent_gpu(gem_fd);
>  }
>  
[cut]
