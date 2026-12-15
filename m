Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC57606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kYlKbZia
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA9BF10FDB8;
	Tue, 15 Dec 2026 11:29:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 410B610FDB9
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797334087; x=1828870087;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=9YBGHBocCMdqnlkaYxt9TOM3qCLT/jkJ72x023L6Yww=;
 b=kYlKbZiaAh9hpNtJFpPFW5TIr66729UtLvVtKY/LGz9Mm/njwl/I18OQ
 kEgVDk9NjEeJWloXLCBvq7nrBH9xnegEIsBNdXmME0nTGO9LFjhmV8zjc
 g54qdjDJhNawlQbVQRipYA4X2fvpwImHbNoPXBfpWkcLgRhYo/p0AsCzY
 r6SkPkbVzDVwEKxkvJTyVLiBR3DJhqbHRk55eugHN/zh774SqhATTX1D3
 xkBtm+h+B1/QffBLbGUM3XHgU0ohcHj+T/cFAODXku61PJoCpeKVJ2PMD
 M8oYyRwSIbi6Zx6BtBIedccM/aKOLUshDSr90xMWPue7/88ZTqoCkuNvH A==;
X-CSE-ConnectionGUID: qpE5iXq2QOmpa6Ilg+bMoQ==
X-CSE-MsgGUID: 4c1f776bTxKD6/QzB4Pr9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6417774"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6417774"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:28:06 -0800
X-CSE-ConnectionGUID: wKbDSnEPSmC4TCgH0sZXAg==
X-CSE-MsgGUID: xfiX1aYjSmuX4gvxlgVbjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17475144"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:28:04 -0800
Date: Tue, 15 Dec 2026 12:27:40 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Sobin Thomas <sobin.thomas@intel.com>
Cc: igt-dev@lists.freedesktop.org, nishit.sharma@intel.com, 
 priyanka.dandamudi@intel.com, matthew.brost@intel.com,
 kamil.konieczny@intel.com
Subject: Re: [PATCH i-g-t v10 1/6] lib/xe: Add __xe_vm_bind_array() returning
 errno
Message-ID: <q3osonlzm5sw4534re5o4kv7zs7do2awkd3dyx73ylefkcmm4h@lchyzeqne2s7>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Sobin Thomas <sobin.thomas@intel.com>, igt-dev@lists.freedesktop.org,
 nishit.sharma@intel.com, 
 priyanka.dandamudi@intel.com, matthew.brost@intel.com,
 kamil.konieczny@intel.com
References: <20261214081815.801485-1-sobin.thomas@intel.com>
 <20261214081815.801485-2-sobin.thomas@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214081815.801485-2-sobin.thomas@intel.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sobin,
On 2026-12-14 at 08:18:10 +0000, Sobin Thomas wrote:
> xe_vm_bind_array() asserts that the VM_BIND ioctl succeeds. Add
> __xe_vm_bind_array() to return 0 or -errno, and keep xe_vm_bind_array()
> as an asserting wrapper for existing callers.
> 
> Signed-off-by: Sobin Thomas <sobin.thomas@intel.com>
> Reviewed-by: Priyanka Dandamudi <priyanka.dandamudi@intel.com>
> ---
>  lib/xe/xe_ioctl.c | 22 +++++++++++++++++-----
>  lib/xe/xe_ioctl.h |  4 ++++
>  2 files changed, 21 insertions(+), 5 deletions(-)
> 
> diff --git a/lib/xe/xe_ioctl.c b/lib/xe/xe_ioctl.c
> index c8ed99182..6d98b01c7 100644
> --- a/lib/xe/xe_ioctl.c
> +++ b/lib/xe/xe_ioctl.c
> @@ -178,10 +178,10 @@ void xe_vm_unbind_all_async(int fd, uint32_t vm, uint32_t exec_queue,
>  			    sync, num_syncs, 0, 0);
>  }
>  

As you already make changes here please also add documentation
to each new or modified public lib function.

> -void xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
> -		      struct drm_xe_vm_bind_op *bind_ops,
> -		      uint32_t num_bind, struct drm_xe_sync *sync,
> -		      uint32_t num_syncs)
> +int __xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
> +		       struct drm_xe_vm_bind_op *bind_ops,
> +		       uint32_t num_bind, struct drm_xe_sync *sync,
> +		       uint32_t num_syncs)
>  {
>  	struct drm_xe_vm_bind bind = {
>  		.vm_id = vm,
> @@ -193,7 +193,19 @@ void xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
>  	};
>  
>  	igt_assert(num_bind > 1);
> -	igt_assert_eq(igt_ioctl(fd, DRM_IOCTL_XE_VM_BIND, &bind), 0);
> +	if (igt_ioctl(fd, DRM_IOCTL_XE_VM_BIND, &bind))
> +		return -errno;
> +
> +	return 0;
> +}
> +

Same here, add documentation.

> +void xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
> +		      struct drm_xe_vm_bind_op *bind_ops,
> +		      uint32_t num_bind, struct drm_xe_sync *sync,
> +		      uint32_t num_syncs)
> +{
> +	igt_assert_eq(__xe_vm_bind_array(fd, vm, exec_queue, bind_ops, num_bind, sync, num_syncs),
> +		      0);
>  }
>  
>  int  ___xe_vm_bind(int fd, uint32_t vm, uint32_t exec_queue, uint32_t bo,
> diff --git a/lib/xe/xe_ioctl.h b/lib/xe/xe_ioctl.h
> index bf40fb6bd..517733f24 100644
> --- a/lib/xe/xe_ioctl.h
> +++ b/lib/xe/xe_ioctl.h
> @@ -126,4 +126,8 @@ int __xe_vm_bind_lr_sync(int fd, uint32_t vm, uint32_t bo, uint64_t offset,
>  			 uint64_t addr, uint64_t size, uint32_t flags);
>  void xe_vm_unbind_lr_sync(int fd, uint32_t vm, uint64_t offset,
>  			  uint64_t addr, uint64_t size);

Move it up in header before xe_vm_bind_array, imho you can
keep r-b from Proyanka.

Regards,
Kamil

> +int __xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
> +		       struct drm_xe_vm_bind_op *bind_ops,
> +		       uint32_t num_bind, struct drm_xe_sync *sync,
> +		       uint32_t num_syncs);
>  #endif /* XE_IOCTL_H */
> -- 
> 2.55.0
> 
