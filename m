Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2193D606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YzYODL7N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C73CD10FAB5;
	Tue,  8 Dec 2026 13:46:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC32110FA9F
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796737524; x=1828273524;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=cegB5eZYWbBTPHlrniG/bxgqf79CoHf8Z3w1VZ4HTQQ=;
 b=YzYODL7NwMT4mMVrXwKWb9HFTDS1/eQdiDQG9B/SYcCBmcX47YGykqqm
 Yerq8Hl1cDIGGgEVR023vd06WdHgPliBeJ0xi4a/IGhdC8hLiHHmNNkEg
 Iuf+K1WNACF6VnecmKEgiAljraxBFxgh+841/LtWggImXkBZMkh2HXIxI
 dtSJb53dBFTvQHqZt7tdeQJwpIVRAHB4qq5nRIWObLR+zV1G7MnVM0vxu
 m+LawgucSub3Ombzw5UrmW0tNZOw4QYp/T9G5tctDzr4WXUEUObn3pS2E
 g5qLhUuVx9rOnmPf1nVciaklBeJ6oa0hWHD9BsKugjXWZ/fTFAnhyIney w==;
X-CSE-ConnectionGUID: li8Iym0nRkKCJQ29+1to0g==
X-CSE-MsgGUID: X/j0FCdQTGOJ1D95AHTdPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5658375"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5658375"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:45:23 -0800
X-CSE-ConnectionGUID: 59IszusdQqmAtdtedmKU1w==
X-CSE-MsgGUID: QXnAlLaHQ6+T8+l1dmHurg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14994095"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:45:22 -0800
Date: Tue, 8 Dec 2026 14:45:04 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t] lib/igt_core: Reinit mutexes in igt_fork
Message-ID: <ftcx4nqxehjvatsqzbfhsk4iyzn2hszs442rdbyqi27tp4rbyl@rafmusqob3kb>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 igt-dev@lists.freedesktop.org
References: <20261207194924.3230955-2-zbigniew.kempczynski@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207194924.3230955-2-zbigniew.kempczynski@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zbigniew,
On 2026-12-07 at 20:49:25 +0100, Zbigniew Kempczyński wrote:
> Library mutexes are prone to be passed in locked state during fork.
> IGT uses igt_fork helper so there'a good place to reinit them and
> avoid hitting deadlock.
> 
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
> ---
>  lib/igt_core.c          | 19 ++++++++++++++-----
>  lib/igt_dummyload.c     |  3 +++
>  lib/intel_allocator.c   |  6 ++++++
>  lib/intel_allocator.h   |  1 +
>  lib/intel_batchbuffer.c |  6 ++++++
>  lib/intel_batchbuffer.h |  2 ++
>  6 files changed, 32 insertions(+), 5 deletions(-)
> 
> diff --git a/lib/igt_core.c b/lib/igt_core.c
> index c02fc5f96b8..733138f5be2 100644
> --- a/lib/igt_core.c
> +++ b/lib/igt_core.c
> @@ -2690,6 +2690,18 @@ static void children_exit_handler(int sig)
>  }
>  
>  static pthread_mutex_t print_mutex = PTHREAD_MUTEX_INITIALIZER;
> +static pthread_mutex_t pci_system_mutex = PTHREAD_MUTEX_INITIALIZER;
> +
> +/* Group shared mutexes to be reinitialized after fork */
> +static void reinit_fork_mutexes(void)
> +{
> +	pthread_mutex_init(&print_mutex, NULL);
> +	pthread_mutex_init(&pci_system_mutex, NULL);
> +	pthread_mutex_init(&ahnd_map_mutex, NULL);
> +	pthread_mutex_init(&log_buffer_mutex, NULL);

Please group intel-related mutexes together, so move ahnd
here and add a newline (or a comment?), like:

	/* Intel mutexes */
	pthread_mutex_init(&ahnd_map_mutex, NULL);
	intel_allocator_reinit_mutex();
	intel_bb_reinit_mutex();

btw maybe ahnd and allocator should live togeter in one place?
It is something for future, not a blocker for now.

With above fixed this is
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> +}
>  
>  bool __igt_fork(void)
>  {
> @@ -2720,9 +2732,7 @@ bool __igt_fork(void)
>  		igt_assert(0);
>  	case 0:
>  		test_child = true;
> -		pthread_mutex_init(&print_mutex, NULL);
> -		pthread_mutex_init(&ahnd_map_mutex, NULL);
> -		pthread_mutex_init(&log_buffer_mutex, NULL);
> +		reinit_fork_mutexes();
>  		ahnd_map = igt_map_create(igt_map_hash_64, igt_map_equal_64);
>  		child_pid = getpid();
>  		child_tid = -1;
> @@ -2781,7 +2791,7 @@ bool __igt_multi_fork(void)
>  		test_multi_fork_child = true;
>  		snprintf(log_prefix, LOG_PREFIX_SIZE, "<g:%d> ", num_test_multi_fork_children - 1);
>  		num_test_multi_fork_children = 0; /* only parent should care */
> -		pthread_mutex_init(&print_mutex, NULL);
> +		reinit_fork_mutexes();
>  		child_pid = getpid(); /* for allocator */
>  		child_tid = -1; /* for allocator */
>  		exit_handler_count = 0;
> @@ -3647,7 +3657,6 @@ void igt_srandom(void)
>  
>  /* IGT wrappers around libpciaccess init/cleanup functions */
>  static bool pci_system_initialized;
> -static pthread_mutex_t pci_system_mutex = PTHREAD_MUTEX_INITIALIZER;
>  
>  void igt_pci_system_cleanup(void)
>  {
> diff --git a/lib/igt_dummyload.c b/lib/igt_dummyload.c
> index cc0b4ac3bb7..500a7a3fa51 100644
> --- a/lib/igt_dummyload.c
> +++ b/lib/igt_dummyload.c
> @@ -717,6 +717,9 @@ void igt_unshare_spins(void)
>  {
>  	struct igt_spin *it, *n;
>  
> +	/* Reinit mutex as its state might be locked during fork */
> +	pthread_mutex_init(&list_lock, NULL);
> +
>  	/* Disable the automatic termination on inherited spinners */
>  	igt_list_for_each_entry_safe(it, n, &spin_list, link)
>  		IGT_INIT_LIST_HEAD(&it->link);
> diff --git a/lib/intel_allocator.c b/lib/intel_allocator.c
> index 55728057a0b..859b5308808 100644
> --- a/lib/intel_allocator.c
> +++ b/lib/intel_allocator.c
> @@ -143,6 +143,12 @@ static struct igt_map *handles;
>  static struct igt_map *ctx_map;
>  static struct igt_map *vm_map;
>  static pthread_mutex_t map_mutex = PTHREAD_MUTEX_INITIALIZER;
> +
> +/* Reinit mutex as its state might be locked during fork */
> +void intel_allocator_reinit_mutex(void)
> +{
> +	pthread_mutex_init(&map_mutex, NULL);
> +}
>  #define GET_MAP(vm) ((vm) ? vm_map : ctx_map)
>  
>  static bool multiprocess;
> diff --git a/lib/intel_allocator.h b/lib/intel_allocator.h
> index 9cd83ea2700..d13bca52c5f 100644
> --- a/lib/intel_allocator.h
> +++ b/lib/intel_allocator.h
> @@ -164,6 +164,7 @@ struct intel_allocator {
>  };
>  
>  void intel_allocator_init(void);
> +void intel_allocator_reinit_mutex(void);
>  bool __intel_allocator_multiprocess_prepare(void);
>  void __intel_allocator_multiprocess_start(void);
>  bool intel_allocator_multiprocess_start(void);
> diff --git a/lib/intel_batchbuffer.c b/lib/intel_batchbuffer.c
> index 05e6eaf350d..3be3d7f7472 100644
> --- a/lib/intel_batchbuffer.c
> +++ b/lib/intel_batchbuffer.c
> @@ -69,6 +69,12 @@ static bool intel_bb_do_tracking;
>  static IGT_LIST_HEAD(intel_bb_list);
>  static pthread_mutex_t intel_bb_list_lock = PTHREAD_MUTEX_INITIALIZER;
>  
> +/* Reinit mutex as its state might be locked during fork */
> +void intel_bb_reinit_mutex(void)
> +{
> +	pthread_mutex_init(&intel_bb_list_lock, NULL);
> +}
> +
>  #define CMD_POLY_STIPPLE_OFFSET       0x7906
>  
>  #define CHECK_RANGE(x) do { \
> diff --git a/lib/intel_batchbuffer.h b/lib/intel_batchbuffer.h
> index 0993d33b7d3..fc7c5b1d7d4 100644
> --- a/lib/intel_batchbuffer.h
> +++ b/lib/intel_batchbuffer.h
> @@ -312,6 +312,8 @@ struct intel_bb {
>  	uint64_t user_fence_value;
>  };
>  
> +void intel_bb_reinit_mutex(void);
> +
>  struct intel_bb *
>  intel_bb_create_full(int fd, uint32_t ctx, uint32_t vm,
>  		     const intel_ctx_cfg_t *cfg, uint32_t size, uint64_t start,
> -- 
> 2.43.0
> 
