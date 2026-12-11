Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E10606A330
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iVFmVH0I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D90BD10E4FC;
	Fri, 11 Dec 2026 17:54:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 368E110E3A2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 17:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797011613; x=1828547613;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=JZ5G/Nk2dIFpP4QqaNniLB2WTxNVZxMnFsT+5rx3e0s=;
 b=iVFmVH0IRZ738QV3fkroDczu8+0qRdPTBsNUZMRJlfarGp/ptKZFkd4o
 ewBXXaIz7oJL64NGHn+ZZLQPnAj8RprgRt4/4Y6T+yMQWMcl3ppKYyW3S
 Uto/50jojUStT+4APYGe6nUtrKY3+8aWogfuIef6jnjU0Wo+WzquPySNk
 zNhXnjmv6tk2czAF9jzXiZs+pLiuU+3DMLgf+w+Xa9BlzKDKMXWDjO7iU
 i7w8bs+J7Htv7gGNNYxSwZ7rn1ufMUgfs+q59mZCD/0jB86y2fAiDEYYN
 HHQLKn758gnui371l/2XtRU41oyHBfgHXllNoV08NaddgPaavcJhi/XFF w==;
X-CSE-ConnectionGUID: TfFyq413SfGHCayNkUCM7w==
X-CSE-MsgGUID: SaPFf8UXQVu04ENDUt8HCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6064568"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6064568"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:53:33 -0800
X-CSE-ConnectionGUID: nEIX+2f9TtKRjj8opG4maQ==
X-CSE-MsgGUID: twW+OFknTDaqqphHxYpqXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17570043"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:53:32 -0800
Date: Fri, 11 Dec 2026 18:53:29 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: himanshu.girotra@intel.com, 
	Francois Dugast <francois.dugast@intel.com>
Subject: Re: [PATCH i-g-t] tests/intel/xe_exec_mix_modes: Initialize spin_arg
Message-ID: <sfu6gdggue5w52eyh6qmu3jz5ih3srkpzpvmwhjlod54amn3j3@xtkczcbtymep>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org, himanshu.girotra@intel.com, 
 Francois Dugast <francois.dugast@intel.com>
References: <20261211093241.313177-1-himanshu.girotra@intel.com>
 <axvFaWxllfajiRxM@fdugast-desk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axvFaWxllfajiRxM@fdugast-desk>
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

Hi all,
On 2026-12-11 at 10:42:28 +0100, Francois Dugast wrote:
> On Fri, Dec 11, 2026 at 03:02:41PM +0530, himanshu.girotra@intel.com wrote:
> > From: Himanshu Girotra <himanshu.girotra@intel.com>
> > 
> > spin_arg is only assigned for the spinner-interrupted dma-fence case.
> > Otherwise stack garbage is passed to the nested run_job() as
> > dma_fence_job_spin, which then calls xe_spin_end() on it and crashes
> > with SIGSEGV in exec-simple-batch-store-dma-fence and
> > exec-spinner-interrupted-lr.
> > 
> > Fixes: a76192a56eb9 ("tests/intel/xe_exec_mix_modes: Remove absolute duration value")
> > Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
> 
> Reviewed-by: Francois Dugast <francois.dugast@intel.com>
> 
Applied, thanks!

Regards,
Kamil

> > ---
> >  tests/intel/xe_exec_mix_modes.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/tests/intel/xe_exec_mix_modes.c b/tests/intel/xe_exec_mix_modes.c
> > index adef8ff2a..e1d649a6c 100644
> > --- a/tests/intel/xe_exec_mix_modes.c
> > +++ b/tests/intel/xe_exec_mix_modes.c
> > @@ -159,7 +159,7 @@ run_job(int fd, struct drm_xe_engine_class_instance *hwe,
> >  		igt_gettime(&tv);
> >  		for (int i = 0; i < NUM_INTERRUPTING_JOBS; i++)
> >  		{
> > -			struct xe_spin *spin_arg;
> > +			struct xe_spin *spin_arg = NULL;
> >  
> >  			if (job_type == SPINNER_INTERRUPTED &&
> >  			    engine_execution_mode == EXEC_MODE_DMA_FENCE &&
> > -- 
> > 2.53.0
> > 
