Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A152F606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fLRcm0uP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 520A6112CF1;
	Thu, 17 Dec 2026 12:35:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91C2A112FE8
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 12:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510837; x=1829046837;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=elkIYeIreODnhpbP0DSyNA8ZeaQtr3+laCGE9mvHnHI=;
 b=fLRcm0uPsHwVa80rNzTkoHXkqzq6cT/5X2R8eQPR6/BkGV+KOw/ZmQGU
 yGsG+XYj7/vK6zed2QZv3RjOdJ6ifEKl+GwCsl4OLEJdw6zN8GV2VP7fm
 uRXKZBsQEgWZvUiJ8kPqcfisiYn7S91Yum27v0YibOwHejWdtwqRtJop0
 NFZg1OBfYBCPFgLO6IA1KLnMVG3VRBraz/4jjv603ufi/7ujyIJK3MYHi
 LYI9T2ONLzulJs2I30tjWghJbBoOfXh54/f/j7IlVrv4GnTleERyhtyrS
 p0YltehYeWkA7lgJ4uZIMdhtYH6CSCPlLEaQcY2BWn+vVkwCtAH6rIRBu w==;
X-CSE-ConnectionGUID: FRzYNhsqQLSCR76FD+J2Og==
X-CSE-MsgGUID: vzZ78J9vTyS2yXGkt0ZcVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6640742"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6640742"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:33:53 -0800
X-CSE-ConnectionGUID: T+xjoJq3R3+VmB9jNH++ug==
X-CSE-MsgGUID: Qoq4LmsLQxeZ8WChv/9VrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17777652"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:33:52 -0800
Date: Thu, 17 Dec 2026 13:33:49 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>
Subject: Re: [PATCH] tests/intel/xe_exec_system_allocator: skip evict
 subtests without VRAM
Message-ID: <e4p3vvwzh5wlfz25tvug2zabiapxldxlvbdvevblcitzyxhg5l@qhzfo3w252z6>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org, Zongyao Bai <zongyao.bai@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>
References: <20261215222630.3019482-1-zongyao.bai@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215222630.3019482-1-zongyao.bai@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zongyao,
On 2026-12-15 at 14:26:30 -0800, Zongyao Bai wrote:
> The evict-* and processes-evict-* subtests size their allocations from
> the VRAM size to force eviction.  Without VRAM that size is zero, nothing
> is allocated and the subtests pass without testing anything.
> 
> Skip them when the device has no VRAM, as the other eviction tests do.
> 
> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>

Applied, thanks!

Regards,
Kamil


> ---
>  tests/intel/xe_exec_system_allocator.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
> index 55e06aa2a..538c10fcf 100644
> --- a/tests/intel/xe_exec_system_allocator.c
> +++ b/tests/intel/xe_exec_system_allocator.c
> @@ -2880,18 +2880,24 @@ int igt_main()
>  				    CPU_FAULT_SAME_PAGE);
>  
>  	for (const struct section *s = esections; s->name; s++) {
> -		igt_subtest_f("evict-%s", s->name)
> +		igt_subtest_f("evict-%s", s->name) {
> +			igt_require(xe_has_vram(fd));
> +
>  			xe_for_each_engine(fd, hwe) {
>  				many_allocs(fd, hwe,
>  					    xe_visible_vram_size(fd, hwe->gt_id),
>  					    SZ_8M, SZ_1M, NULL, s->flags);
>  				break;
>  			}
> +		}
>  	}
>  
>  	for (const struct section *s = esections; s->name; s++) {
> -		igt_subtest_f("processes-evict-%s", s->name)
> +		igt_subtest_f("processes-evict-%s", s->name) {
> +			igt_require(xe_has_vram(fd));
> +
>  			processes_evict(fd, SZ_8M, SZ_1M, s->flags);
> +		}
>  	}
>  
>  	for (const struct section *s = msections; s->name; s++) {
> -- 
> 2.43.0
> 
