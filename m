Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79EA606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 14:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QKKLIbZE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AE74113762;
	Fri, 18 Dec 2026 14:42:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67138113752
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 14:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797604895; x=1829140895;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=r52mwSXXrDVCNvbWCY4RsTJCWwfHJk9JiOV1cV1l02U=;
 b=QKKLIbZEhUyD5By7+yomhaBt0PSWzm+nq2rukeAjhs5NWYOvWAaAxN9n
 O+b+48Pzmt5NfEsn6iKKIPu/2uE1iaVbrrITEd2vU+a3Kh4weGaoBpnkW
 YX9dnhvigaU4YDHuhtnI5DXV6fWA2MdPPaMvcDNzr/gnb6rsfCl0MrFFU
 Rb2IYuYlv4NFSTYg/HUhhlV+lCkF2aEgQ0b86tm8VDQjVOp5/z+UA6jvu
 73E4+I2zOWdUEX8aEYLHtE31ayuJ6ixwLeu+oGOYLFKU6h7lj7w2i2E8A
 0NY20zgwuCSF+kLDQS+a4zG+B8Fi6zMV+695Cl9lTQccO0fsWdRZVgg9F A==;
X-CSE-ConnectionGUID: eu9hk2ENQjGTprAbdwNzKw==
X-CSE-MsgGUID: 3EW8xaEITGuUlyyAM4zT3A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6898203"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6898203"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:41:34 -0800
X-CSE-ConnectionGUID: 1Y94L1M2RA+EVD1aKqPK0g==
X-CSE-MsgGUID: 8bA1v/gCQmCU82MvVw9pcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18518314"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:41:33 -0800
Date: Fri, 18 Dec 2026 15:41:17 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>, 
 daniele.ceraolospurio@intel.com
Subject: Re: [PATCH] tests/perf_pmu: Fix busy-double-start for GuC backend
Message-ID: <sax4cnaoasyaitl2oka7dpaj5jkfvmns2pozn4z6dqif5afios@2dnhqpznwgjw>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org,
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>, 
 daniele.ceraolospurio@intel.com
References: <20261216005845.1032313-2-umesh.nerlige.ramappa@intel.com>
 <tq3g2ezckfiapmr7all3e2eqs65bqddsr2vnilcyd6yr2qivkd@qvr7kumpl7pd>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tq3g2ezckfiapmr7all3e2eqs65bqddsr2vnilcyd6yr2qivkd@qvr7kumpl7pd>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Umesh,
On 2026-12-18 at 14:15:22 +0100, Kamil Konieczny wrote:
> Hi Umesh,
> On 2026-12-15 at 16:58:46 -0800, Umesh Nerlige Ramappa wrote:
> > On GuC-based platforms, backend could switch work at a very fast rate
> > determined by "timeslice_duration_ms". For a default value of 1 ms, the
> > switching latencies could add up really quickly over the test duration.
> > 
> > While this works fine, workaround and other factors that may kick in for
> > some platforms at context switches add to the context switch latencies.
> > 
> > Choose a reasonable timeslice for this test so that expected and actual
> > busyness is within acceptable threshold. A 10ms timeslice works well for
> > this specific use case.
> > 
> > Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/4349
> > Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
> > ---
> > v2: Use gem_engine_property_scanf/printf instead of opening the engine
> >     sysfs directory directly (Daniele)
> > v3: Restore timeslices on test failure (Daniele)
> > v4: Use exit handler to restore timeslices on process termination (Daniele)
> > ---
> >  tests/intel/perf_pmu.c | 125 ++++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 124 insertions(+), 1 deletion(-)
> > 
> > diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
> > index 3a7f3410961f..82c489b7e91b 100644
> > --- a/tests/intel/perf_pmu.c
> > +++ b/tests/intel/perf_pmu.c
> > @@ -405,6 +405,90 @@ busy_start(int gem_fd, const intel_ctx_t *ctx,
> >  	gem_quiescent_gpu(gem_fd);
> >  }
> >  
[cut]
> > +
> >  static void save_sysfs_freq(int i915)
> >  {
> >  	int gt, num_gts, sysfs, tmp;
> > @@ -2432,10 +2549,16 @@ int igt_main()
> >  	 * enabled after two batches are running.
> >  	 */
> >  	igt_subtest_group() {
> > -		igt_fixture() gem_require_contexts(fd);
> > +		igt_fixture() {
> > +			gem_require_contexts(fd);
> 
> This require here can make some spurious SKIPS after previous
> subtests, like:
> 
> SUCCESS
> SKIP
> 
> > +			igt_install_exit_handler(restore_timeslices_exit_handler);
> > +		}
> >  
> >  		test_each_engine("busy-double-start", fd, ctx, e)
> >  			busy_double_start(fd, ctx, e);
> > +
> > +		igt_fixture()
> > +			restore_timeslices(fd);
> 
> As you modify this code here, one possible improvement
> would be:
> 
> 		bool needs_restore = false;

Possible solution here:

 		bool has_context = false;

		igt_fixture()
			has_context = gem_has_contexts(fd);

> 
>   		test_each_engine("busy-double-start", fd, ctx, e) {
> 			gem_require_contexts(fd);

 			igt_require(has_contexts);


Regards,
Kamil


> 			if (!needs_restore)
> 				igt_install_exit_handler(restore_timeslices_exit_handler);
> 
> 			needs_restore = true;
>   			busy_double_start(fd, ctx, e);
> 		}
> 
> 		igt_fixture()
> 			if (needs_restore)
> 				restore_timeslices(fd);
> 
> In similar way check for contexts could be optimized but that
> could be left for later.
> 
> 
> Regards,
> Kamil
> 
> >  	}
> >  
> >  	/**
> > -- 
> > 2.55.0
> > 
