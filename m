Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9AF606A321
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 19:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OciohGiN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E766E10E36A;
	Wed, 16 Dec 2026 19:19:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02A4110E36A
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 19:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797448693; x=1828984693;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=wKUXXTJ/FxWeN9PNSwzGA8zlc0IBQvQwgWQRY/NKeKc=;
 b=OciohGiN42cuCLGnPB/f3ZIzcM4buDHeSbrAIgnPJz1FPpyqCZ6ayZZy
 mo0U1SwgoGr5DC+l0hmsai+aiqqmVDfBvaf5WMMSr56pPdjvUy7C2Ivtx
 zWjlqBCVkk0tplOGnhaDeopFcLtsbjg1q2yTBOdTtKkBPEtbwCerIFxYH
 7MKBUhgKbIvaOpslt6+WPAd9/RtfKalYML2kIGq88rlIxPBXGIq0CqX6z
 Q8SkTN0t5Ix4hX9iR/UvUCQDMdWv6YET/y4orK/7nDBOqWWVd3ijNRVvP
 rI0K2BCkhJODIstOVCv1xrn/k2JVPOCiicEOEQGR3BpOgnQkMq38cO2/8 Q==;
X-CSE-ConnectionGUID: F5VeCi+NREiPw4/fg6qU9w==
X-CSE-MsgGUID: 4JYXCsoeRruvDZePP4i73w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="157223"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="157223"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 11:18:12 -0800
X-CSE-ConnectionGUID: vXIz8chJSQq2+JRxLXJBcg==
X-CSE-MsgGUID: eDsXteTrSBuwM+GBlhMnEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17598928"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 11:18:11 -0800
Date: Wed, 16 Dec 2026 20:18:09 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>, Nitin Gote <nitin.r.gote@intel.com>
Subject: Re: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: size
 processes-evict by VRAM region
Message-ID: <d635eniyzovb2tdxrazr2z4hb5tbxiqgk3qizlnqvwmitx7eli@aj4aofq6bmr4>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org, Zongyao Bai <zongyao.bai@intel.com>, 
 Nitin Gote <nitin.r.gote@intel.com>
References: <20261216002206.3049344-1-zongyao.bai@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216002206.3049344-1-zongyao.bai@intel.com>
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

Hi all,
On 2026-12-15 at 16:22:06 -0800, Zongyao Bai wrote:
> processes_evict() splits the VRAM between its children per GT. When
> several GTs use the same VRAM region, that VRAM is counted once per GT
> and the children allocate about twice as much as intended. The excess
> is evicted to system memory and swap, which may run out and get the
> test killed by the OOM killer.
> 
> Plan the allocations per VRAM region instead, whatever the number of
> GTs sharing it: 9/8 of the VRAM of the region, rounded up so that it
> always exceeds the VRAM, handed out in whole allocations to the engines
> of the region.
> 
> The part that spills to system memory is the planned allocation of a
> region minus its available VRAM. Skip before forking if MemAvailable is
> less than 1.5 times that, rather than letting the OOM killer take the
> machine down.
> 
> The evict subtests size their allocations from the CPU visible VRAM,
> which only forces an eviction if all the VRAM is CPU visible. The
> system allocator can also use the VRAM that the CPU cannot see, so with
> a small BAR the allocations may fit in the VRAM and the test passes
> without any eviction. Skip evict-* and processes-evict-* in that case.
> 
> Move igt_require_mem_kb() up so that it can be used here, no functional
> change.
> 
> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
> ---
>  tests/intel/xe_exec_system_allocator.c | 172 +++++++++++++++++++------
>  1 file changed, 133 insertions(+), 39 deletions(-)

There is similar change here:
https://patchwork.freedesktop.org/series/181633/
tests/intel/xe_exec_system_allocator: Split evict VRAM per tile, not per GT

Can you help each other with review?
+cc Nitin Gote <nitin.r.gote@intel.com>



Regards,
Kamil

> 
> diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
> index 55e06aa2a..6d5dcfbbb 100644
> --- a/tests/intel/xe_exec_system_allocator.c
> +++ b/tests/intel/xe_exec_system_allocator.c
> @@ -183,6 +183,7 @@ static void signal_pdata(struct process_data *pdata)
>  #define CPU_FAULT_THREADS	(0x1 << 2)
>  #define CPU_FAULT_PROCESS	(0x1 << 3)
>  #define CPU_FAULT_SAME_PAGE	(0x1 << 4)
> +#define EVICT			(0x1 << 5)
>  
>  static void process_check(void *ptr, uint64_t alloc_size, uint64_t stride,
>  			  unsigned int flags)
> @@ -586,13 +587,11 @@ static void __aligned_partial_free(struct aligned_alloc_type  *aligned_alloc_typ
>   */
>  
>  static void
> -many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
> -	    uint64_t total_alloc, uint64_t alloc_size, uint64_t stride,
> -	    pthread_barrier_t *barrier, unsigned int flags)
> +__many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
> +	      int num_allocs, uint64_t alloc_size, uint64_t stride,
> +	      pthread_barrier_t *barrier, unsigned int flags)
>  {
>  	uint32_t vm, exec_queue;
> -	int num_allocs = flags & BENCHMARK ? 1 :
> -		(9 * (total_alloc / alloc_size)) / 8;
>  	struct aligned_alloc_type *allocs;
>  	uint32_t *bos = NULL;
>  	struct timespec tv = {};
> @@ -679,8 +678,38 @@ many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
>  	xe_vm_destroy(fd, vm);
>  }
>  
> +/*
> + * The evict subtests size their allocations from the CPU visible VRAM, which
> + * only forces an eviction if all the VRAM is CPU visible.  With a small BAR the
> + * system allocator is free to use the VRAM that the CPU cannot see, so the
> + * allocations may fit in the VRAM and nothing gets evicted.
> + */
> +static void evict_require_full_bar(int fd, int gt)
> +{
> +	uint64_t visible = xe_visible_vram_size(fd, gt);
> +	uint64_t total = xe_vram_size(fd, gt);
> +
> +	igt_skip_on_f(visible < total,
> +		      "Small BAR: %" PRIu64 " of %" PRIu64
> +		      " MiB of VRAM CPU visible\n", visible >> 20, total >> 20);
> +}
> +
> +static void
> +many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
> +	    uint64_t total_alloc, uint64_t alloc_size, uint64_t stride,
> +	    pthread_barrier_t *barrier, unsigned int flags)
> +{
> +	int num_allocs = flags & BENCHMARK ? 1 :
> +		(9 * (total_alloc / alloc_size)) / 8;
> +
> +	if (flags & EVICT)
> +		evict_require_full_bar(fd, eci->gt_id);
> +
> +	__many_allocs(fd, eci, num_allocs, alloc_size, stride, barrier, flags);
> +}
> +
>  static void process_evict(struct drm_xe_engine_class_instance *hwe,
> -			  uint64_t total_alloc, uint64_t alloc_size,
> +			  int num_allocs, uint64_t alloc_size,
>  			  uint64_t stride, unsigned int flags)
>  {
>  	struct process_data *pdata;
> @@ -693,42 +722,125 @@ static void process_evict(struct drm_xe_engine_class_instance *hwe,
>  	wait_pdata(pdata);
>  
>  	fd = drm_open_driver(DRIVER_XE);
> -	many_allocs(fd, hwe, total_alloc, alloc_size, stride, &pdata->barrier,
> -		    flags);
> +	__many_allocs(fd, hwe, num_allocs, alloc_size, stride, &pdata->barrier,
> +		      flags);
>  	drm_close_driver(fd);
>  
>  	close(map_fd);
>  	munmap(pdata, sizeof(*pdata));
>  }
>  
> +/**
> + * igt_require_mem_kb:
> + * @needed_kb: minimum required free memory in kB
> + *
> + * Skip the test if MemAvailable is below @needed_kb.  Used to avoid OOM
> + * kills in memory-hungry multi-process subtests.
> + */
> +static void igt_require_mem_kb(uint64_t needed_kb)
> +{
> +	/* igt_get_meminfo() returns bytes; convert to kB for comparison */
> +	uint64_t avail_kb = igt_get_meminfo("MemAvailable") >> 10;
> +
> +	igt_skip_on_f(avail_kb < needed_kb,
> +		      "Not enough memory: need %" PRIu64
> +		      " kB, have %" PRIu64 " kB\n",
> +		      needed_kb, avail_kb);
> +}
> +
> +/*
> + * Several GTs can share one VRAM region (e.g. the two GTs of a tile), so the
> + * VRAM has to be divided between all engines using the same region, not only
> + * between the engines of a single GT.
> + *
> + * The allocations are planned per region: 9/8 of the VRAM, rounded up so that
> + * the total always exceeds the VRAM, handed out in whole allocations to the
> + * engines of the region.  Dividing per engine first would round down once per
> + * engine and could leave the total below the size of the VRAM.
> + */
> +struct evict_plan {
> +	int n_allocs;		/* allocations of this engine */
> +	int region_allocs;	/* allocations of all engines of the region */
> +	bool first;		/* first engine of the region */
> +};
> +
> +static struct evict_plan
> +get_evict_plan(int fd, struct drm_xe_engine_class_instance *eci,
> +	       uint64_t alloc_size)
> +{
> +	struct drm_xe_engine_class_instance *hwe;
> +	uint64_t region = vram_memory(fd, eci->gt_id);
> +	uint64_t chunks = DIV_ROUND_UP(xe_visible_vram_size(fd, eci->gt_id),
> +				       alloc_size);
> +	struct evict_plan plan;
> +	int n_engine = 0, idx = 0;
> +
> +	xe_for_each_engine(fd, hwe) {
> +		if (vram_memory(fd, hwe->gt_id) != region)
> +			continue;
> +		if (hwe == eci)
> +			idx = n_engine;
> +		n_engine++;
> +	}
> +
> +	plan.region_allocs = DIV_ROUND_UP(9 * chunks, 8);
> +	plan.n_allocs = plan.region_allocs / n_engine +
> +		(idx < plan.region_allocs % n_engine);
> +	plan.first = !idx;
> +
> +	return plan;
> +}
> +
>  static void
>  processes_evict(int fd, uint64_t alloc_size, uint64_t stride,
>  		unsigned int flags)
>  {
>  	struct drm_xe_engine_class_instance *hwe;
>  	struct process_data *pdata;
> -	int n_engine_gt[2] = { 0, 0 }, n_engine = 0;
> +	uint64_t overflow = 0;
> +	int n_engine = 0;
>  	int map_fd;
>  
> +	/*
> +	 * Each region allocates more than its available VRAM, the rest has to
> +	 * be evicted to system memory.  Skip before forking if that does not
> +	 * fit, as igt_skip() cannot be used from the forked children and the
> +	 * OOM killer would otherwise hit the whole system.  Ask for 50% on top
> +	 * of the overflow for page tables, struct pages of the device private
> +	 * memory and the processes.
> +	 */
> +	xe_for_each_engine(fd, hwe) {
> +		struct evict_plan plan;
> +		uint64_t planned, avail;
> +
> +		evict_require_full_bar(fd, hwe->gt_id);
> +		plan = get_evict_plan(fd, hwe, alloc_size);
> +		n_engine++;
> +		if (!plan.first)
> +			continue;
> +
> +		planned = (uint64_t)plan.region_allocs * alloc_size;
> +		avail = xe_visible_available_vram_size(fd, hwe->gt_id);
> +		igt_debug("GT%d region: %d allocations of %" PRIu64
> +			  " bytes, %" PRIu64 " bytes of VRAM available\n",
> +			  hwe->gt_id, plan.region_allocs, alloc_size, avail);
> +		if (planned > avail)
> +			overflow += planned - avail;
> +	}
> +	igt_require_mem_kb((overflow + overflow / 2) >> 10);
> +
>  	map_fd = open(sync_file, O_RDWR | O_CREAT, 0x666);
>  	posix_fallocate(map_fd, 0, sizeof(*pdata));
>  	pdata = mmap(NULL, sizeof(*pdata), PROT_READ |
>  		     PROT_WRITE, MAP_SHARED, map_fd, 0);
>  
> -	xe_for_each_engine(fd, hwe) {
> -		igt_assert(hwe->gt_id < 2);
> -		n_engine_gt[hwe->gt_id]++;
> -		n_engine++;
> -	}
> -
>  	init_pdata(pdata, n_engine);
>  
>  	xe_for_each_engine(fd, hwe) {
> +		int n_allocs = get_evict_plan(fd, hwe, alloc_size).n_allocs;
> +
>  		igt_fork(child, 1)
> -			process_evict(hwe,
> -				      xe_visible_vram_size(fd, hwe->gt_id) /
> -				      n_engine_gt[hwe->gt_id], alloc_size,
> -				      stride, flags);
> +			process_evict(hwe, n_allocs, alloc_size, stride, flags);
>  	}
>  
>  	signal_pdata(pdata);
> @@ -1177,24 +1289,6 @@ static void igt_require_hugepages(void)
>  		      "No huge pages available!\n");
>  }
>  
> -/**
> - * igt_require_mem_kb:
> - * @needed_kb: minimum required free memory in kB
> - *
> - * Skip the test if MemAvailable is below @needed_kb.  Used to avoid OOM
> - * kills in memory-hungry multi-process subtests (MMAP|NEW without FREE).
> - */
> -static void igt_require_mem_kb(uint64_t needed_kb)
> -{
> -	/* igt_get_meminfo() returns bytes; convert to kB for comparison */
> -	uint64_t avail_kb = igt_get_meminfo("MemAvailable") >> 10;
> -
> -	igt_skip_on_f(avail_kb < needed_kb,
> -		      "Not enough memory: need %" PRIu64
> -		      " kB, have %" PRIu64 " kB\n",
> -		      needed_kb, avail_kb);
> -}
> -
>  static void
>  madvise_swizzle_op_exec(int fd, uint32_t vm, struct test_exec_data *data,
>  			size_t bo_size, uint64_t addr, int index)
> @@ -2590,8 +2684,8 @@ int igt_main()
>  		{ NULL },
>  	};
>  	const struct section esections[] = {
> -		{ "malloc", 0 },
> -		{ "malloc-mix-bo", MIX_BO_ALLOC },
> +		{ "malloc", EVICT },
> +		{ "malloc-mix-bo", EVICT | MIX_BO_ALLOC },
>  		{ NULL },
>  	};
>  	const struct section msections[] = {
> -- 
> 2.43.0
> 
