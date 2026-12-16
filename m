Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0238C606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 19:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZhU6nkQH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA6A810E3C7;
	Wed, 16 Dec 2026 19:32:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3119810E36A
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 19:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797449487; x=1828985487;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=5OzH5ANtLX/WVueE5yrrED2nSL6SLt1R9HzOYS5JLS4=;
 b=ZhU6nkQH1i5Ql//jKwCdodZcj5bwMZGedvRX8TWf1e7sAcC6Ulhn8wUc
 SM34N2gvYPbIRYntMxGHU/+HPy4C+5J8cnSfSUa/Iu7hFAJESfUNZleKS
 inm6B1KkyFpmgon2hH38VjiWL+S2G/Z9lZUsFV+yrURYsXFe6chl7Z2yl
 LkikQadPkxv53s7lWkT7ONL/04Zy5OOEbZnRu7n0OZsMKEg493N3mPyg6
 WB49PKgqmyIiM0k6tcxKAd1xccClU8XaCBDNetwVqM68rJsCJHu4iPGVN
 Rtr25VMfbM4nt1+6c0POA+RXKs5mxnxtdnYwBJk1ZTTlIDPkMY/bTOsnn Q==;
X-CSE-ConnectionGUID: QaDsAzIjQyOvSrI2NUqN8g==
X-CSE-MsgGUID: Or1NgbG5SLuTckxO9Gh7FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6475793"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6475793"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 11:31:16 -0800
X-CSE-ConnectionGUID: woycm5wlQ7KxSVK+waZeCw==
X-CSE-MsgGUID: rnDLGfpeTUedrFdjSTyEWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17397302"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 11:31:14 -0800
Date: Wed, 16 Dec 2026 20:31:12 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Zongyao Bai <zongyao.bai@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH] tests/intel/xe_exec_system_allocator: skip evict
 subtests without VRAM
Message-ID: <wrnml3td7eni5je7dzd2hbjsui5pyo7nephbhkbbjsg6ud5yyy@cttezvk6tvqp>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Zongyao Bai <zongyao.bai@intel.com>, igt-dev@lists.freedesktop.org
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


Skips are ok but with this also block them on LNL and PTL in a separate
intel-ci: patch, from Xe.FULL:

igt@xe_exec_system_allocator@evict-malloc:

    shard-ptl: PASS -> SKIP +3 other tests skip
    shard-lnl: PASS -> SKIP +3 other tests skip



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
