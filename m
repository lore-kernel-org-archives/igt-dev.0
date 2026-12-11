Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4785606A695
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 12:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a+rw5RHz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EFEC10E965;
	Fri, 11 Dec 2026 12:37:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8F0810E965
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 12:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796992606; x=1828528606;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=c+EwiIB7B8FFdE20jHj5BmHRa7HLinDi/Goo54/5ha0=;
 b=a+rw5RHzX4L+CRuUGog6S8GfRhIHiuFkNd0pycuVTkuxOYYlGHRC17ZW
 mUGU5y+Cz5jG5MD1arxPf8+eSsiwnBF5TyAaTztDvGNS2FR4ksAlhRK6H
 5/SR+ywEPpKwF4vcT0AR2owe8BypgKhHJ7SMD4LIEhE3It6uFZXE7+YoO
 7bJn39EwrtKuKqp6+/LHT4cxyqSqH9kGrefOxWfCztOd76F6Hce5KrNn5
 ePSSaORaeTLvo4LypNaauY5yMsGGF+Ae8wctYX4hiLdQED/J+2itCvcxa
 YgeyQ5WYRjVpjsRlBsG3jAgjItJZuuK9RzfoozgIdMdXPo6nsLtj1RNJx A==;
X-CSE-ConnectionGUID: EiMGhpORRDmgQhgxG/8S1w==
X-CSE-MsgGUID: Ce6O3dYHRReeFzHNdtqmDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5937223"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5937223"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:36:45 -0800
X-CSE-ConnectionGUID: e2vzPsrcQQ+R021R4G/RIw==
X-CSE-MsgGUID: Z5rzUhEdQLKEpO7KDN8QUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16406152"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:36:44 -0800
Date: Fri, 11 Dec 2026 13:36:20 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>
Subject: Re: [PATCH] tests/intel/xe_vm: Remove bind-array-enobufs subtest
Message-ID: <z5htfrk2atme2mvq7hhqp63sa2jzfe2zf7h6mbgar3tlgkx7um@s572fuw2yuxk>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org, Zongyao Bai <zongyao.bai@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>
References: <20261209215059.2547033-1-zongyao.bai@intel.com>
 <axnOAyt1aQlBMG29@gsse-cloud1.jf.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axnOAyt1aQlBMG29@gsse-cloud1.jf.intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,
On 2026-12-09 at 13:54:11 -0800, Matthew Brost wrote:
> On Wed, Dec 09, 2026 at 01:50:59PM -0800, Zongyao Bai wrote:
> > The bind-array-enobufs subtest expects a large VM_BIND array to fail with
> > -ENOBUFS when it exceeds the GPU bind path's resource limits.
> > 
> > Kernel commit 48eb42245fea ("drm/xe: Enable CPU binds for jobs") removed
> > that GPU bind path. The ioctl now succeeds for the array used by the
> > subtest, so the assertion that it fails is no longer valid.
> > 
> > Remove the subtest, its test plan entry, and its CRI blocklist entry.
> > i915 test coverage is unchanged: xe_vm is a Xe-only test binary and the
> > removed subtest exercises DRM_IOCTL_XE_VM_BIND.
> > 
> > CI jobs using an older IGT build are unaffected. Test lists generated
> > from the updated build no longer include the subtest. Static test lists
> > that still name it should drop the entry: igt_runner reports a skip
> > when the removed subtest is requested on its own.
> > 
> > Link: https://patchwork.freedesktop.org/series/149888/
> > Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9424
> > 
> > Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
> 
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>
> 

Applied, thanks!

Regards,
Kamil

> > ---
> >  tests/intel-ci/xe.cri.core.blocklist.txt |  5 ---
> >  tests/intel/xe_vm.c                      | 47 ++++--------------------
> >  2 files changed, 7 insertions(+), 45 deletions(-)
> > 
> > diff --git a/tests/intel-ci/xe.cri.core.blocklist.txt b/tests/intel-ci/xe.cri.core.blocklist.txt
> > index 2dafc1cc8..86ab11347 100644
> > --- a/tests/intel-ci/xe.cri.core.blocklist.txt
> > +++ b/tests/intel-ci/xe.cri.core.blocklist.txt
> > @@ -82,8 +82,3 @@ igt@xe_evict@evict(?:-beng)?-large-multi-vm(?:-cm)?
> >  ##################################################################
> >  igt@xe_survivability@runtime-survivability
> >  ##################################################################
> > -#Obsolete: CPU-bind implementation replaced legacy GPU-bind
> > -# mechanism
> > -##################################################################
> > -igt@xe_vm@bind-array-enobufs
> > -##################################################################
> > diff --git a/tests/intel/xe_vm.c b/tests/intel/xe_vm.c
> > index 30a264a4c..7c868db30 100644
> > --- a/tests/intel/xe_vm.c
> > +++ b/tests/intel/xe_vm.c
> > @@ -1073,7 +1073,6 @@ static void xe_vm_bind_array_err(int fd, uint32_t vm, uint32_t exec_queue,
> >  }
> >  
> >  #define BIND_ARRAY_BIND_EXEC_QUEUE_FLAG	(0x1 << 0)
> > -#define BIND_ARRAY_ENOBUFS_FLAG		(0x1 << 1)
> >  
> >  /**
> >   * SUBTEST: bind-array-twice
> > @@ -1086,11 +1085,6 @@ static void xe_vm_bind_array_err(int fd, uint32_t vm, uint32_t exec_queue,
> >   * Description: Test bind array many times
> >   * Test category: functionality test
> >   *
> > - * SUBTEST: bind-array-enobufs
> > - * Functionality: bind exec_queues
> > - * Description: Test bind array that is deliberately oversized to intentionally trigger an -ENOBUFs error
> > - * Test category: functionality test
> > - *
> >   * SUBTEST: bind-array-exec_queue-twice
> >   * Functionality: bind exec_queues
> >   * Description: Test bind array exec_queue twice
> > @@ -1103,10 +1097,11 @@ static void xe_vm_bind_array_err(int fd, uint32_t vm, uint32_t exec_queue,
> >   */
> >  static void
> >  test_bind_array(int fd, struct drm_xe_engine_class_instance *eci, int n_execs,
> > -		uint64_t addr, size_t bo_size, unsigned int flags)
> > +		uint64_t addr, unsigned int flags)
> >  {
> >  	uint32_t vm;
> >  	uint64_t base_addr = addr;
> > +	size_t bo_size;
> >  	struct drm_xe_sync sync[2] = {
> >  		{ .type = DRM_XE_SYNC_TYPE_SYNCOBJ, .flags = DRM_XE_SYNC_FLAG_SIGNAL, },
> >  		{ .type = DRM_XE_SYNC_TYPE_SYNCOBJ, .flags = DRM_XE_SYNC_FLAG_SIGNAL, },
> > @@ -1129,8 +1124,7 @@ test_bind_array(int fd, struct drm_xe_engine_class_instance *eci, int n_execs,
> >  	igt_assert(bind_ops);
> >  
> >  	vm = xe_vm_create(fd, 0, 0);
> > -	bo_size = bo_size ?: sizeof(*data) * n_execs;
> > -	bo_size = xe_bb_size(fd, bo_size);
> > +	bo_size = xe_bb_size(fd, sizeof(*data) * n_execs);
> >  
> >  	bo = xe_bo_create(fd, vm, bo_size,
> >  			  vram_if_possible(fd, eci->gt_id),
> > @@ -1152,27 +1146,6 @@ test_bind_array(int fd, struct drm_xe_engine_class_instance *eci, int n_execs,
> >  	}
> >  
> >  	sync[0].handle = syncobj_create(fd, 0);
> > -	if (flags & BIND_ARRAY_ENOBUFS_FLAG) {
> > -		struct xe_cork *cork;
> > -		uint32_t vm_cork;
> > -
> > -		vm_cork = xe_vm_create(fd, 0, 0);
> > -		cork = xe_cork_create_opts(fd, eci, vm_cork, 1, 1);
> > -		xe_cork_sync_start(fd, cork);
> > -
> > -		sync[1].handle = cork->sync[1].handle;
> > -		sync[1].flags &= ~DRM_XE_SYNC_FLAG_SIGNAL;
> > -
> > -		xe_vm_bind_array_err(fd, vm, bind_exec_queue, bind_ops,
> > -				     n_execs, sync, 2, ENOBUFS);
> > -		/* destroy queue before sampling again */
> > -		xe_cork_sync_end(fd, cork);
> > -		xe_cork_destroy(fd, cork);
> > -		xe_vm_destroy(fd, vm_cork);
> > -
> > -		n_execs = n_execs / 4;
> > -	}
> > -
> >  	xe_vm_bind_array(fd, vm, bind_exec_queue, bind_ops, n_execs, sync, 1);
> >  
> >  	addr = base_addr;
> > @@ -3464,26 +3437,20 @@ int igt_main()
> >  
> >  	igt_subtest("bind-array-twice")
> >  		xe_for_each_engine(fd, hwe)
> > -			test_bind_array(fd, hwe, 2, 0x1a0000, 0, 0);
> > +			test_bind_array(fd, hwe, 2, 0x1a0000, 0);
> >  
> >  	igt_subtest("bind-array-many")
> >  		xe_for_each_engine(fd, hwe)
> > -			test_bind_array(fd, hwe, 16, 0x1a0000, 0, 0);
> > -
> > -	igt_subtest("bind-array-enobufs")
> > -		xe_for_each_engine(fd, hwe)
> > -			test_bind_array(fd, hwe, xe_has_vram(fd) ? 1024 : 512,
> > -					0x1a0000, SZ_2M,
> > -					BIND_ARRAY_ENOBUFS_FLAG);
> > +			test_bind_array(fd, hwe, 16, 0x1a0000, 0);
> >  
> >  	igt_subtest("bind-array-exec_queue-twice")
> >  		xe_for_each_engine(fd, hwe)
> > -			test_bind_array(fd, hwe, 2, 0x1a0000, 0,
> > +			test_bind_array(fd, hwe, 2, 0x1a0000,
> >  					BIND_ARRAY_BIND_EXEC_QUEUE_FLAG);
> >  
> >  	igt_subtest("bind-array-exec_queue-many")
> >  		xe_for_each_engine(fd, hwe)
> > -			test_bind_array(fd, hwe, 16, 0x1a0000, 0,
> > +			test_bind_array(fd, hwe, 16, 0x1a0000,
> >  					BIND_ARRAY_BIND_EXEC_QUEUE_FLAG);
> >  
> >  	igt_subtest("bind-array-conflict")
> > -- 
> > 2.43.0
> > 
