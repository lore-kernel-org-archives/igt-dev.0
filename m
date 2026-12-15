Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA57606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JfidzuZC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B140210E590;
	Tue, 15 Dec 2026 08:44:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E640B10E80A
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 08:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797324195; x=1828860195;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=3Rcg9pzCHPai1LqqSkY1AbOsY/4/ANATShvY7Tv5YIg=;
 b=JfidzuZCrf2+TtOMIqEnEbOPy3lHMiTCIqVtjA0GaaoxGzRVIe6NmUHF
 7vkmCZ5h40edldwkXIP8cYsLOZtgTSAfxFBqA0oOMxHDkeAqUXLV2uxMl
 8SImUbkpo902YhFo+6IJA4RdPrjflRdjSrSJDaskcNvpGz2mGm5+D8GVi
 YI0Jh6eniOZNqeJyGSAL2g1+H97sN59/ATMwBIjMPnEYGhs8kTVeB5USH
 phQHVje7pj7vRPzW75dsS/b5ogiQZO2bH1J4Z4ECBFvWBZuuQK3O2DRsv
 D5pNOGMPyX8ZJzMMt8VDyQ4amWRMoPzvA31Sb1Q8e+xG+edxH70mtBYGP g==;
X-CSE-ConnectionGUID: jWUo3iD5Ssue0DmwN4rLuw==
X-CSE-MsgGUID: COLvpDi/QVCGtfGR5Buifg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6285030"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6285030"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:43:15 -0800
X-CSE-ConnectionGUID: nyT+JoZgRzOxJae4sB8k8A==
X-CSE-MsgGUID: n6hgXJtaQhCET594uPf6BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16838649"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.79])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:43:13 -0800
Date: Tue, 15 Dec 2026 09:43:10 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>,
 Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Subject: Re: [PATCH 14/16] lib/gpgpu_shader: assign num_threads_in_tg in
 fill_interface_descriptor
Message-ID: <2bxcgjolmrqvbyn33bjv3ayh6sqidu4xuaxdrsob2lfiw5fp6q@sawcsqxyeayp>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-14-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-xe3p_lib_changes-v1-14-93a5a8f34274@intel.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 03:31:06PM +0100, Andrzej Hajda wrote:
> From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> 
> The number of threads in a thread group was assigned to the interface
> descriptor in the per-generation *_gpgpu_execfunc helpers, while the
> descriptor fill helpers hardcoded a value of 1. This meant the fill
> helpers produced an inconsistent descriptor on their own and the xe3p
> path ignored shdr->num_threads_in_tg entirely.
> 
> Move the assignment into the corresponding *_fill_interface_descriptor
> helpers. Since gpgpu_shader_create() initializes num_threads_in_tg to 1,
> the value can be copied unconditionally, so drop the hardcoded 1 in the
> xehp and xe3p descriptor fill paths and the redundant assignment in
> __xehp_gpgpu_execfunc.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> 
> Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> ---
>  lib/gpgpu_shader.c | 1 -
>  lib/gpu_cmds.c     | 8 ++------
>  2 files changed, 2 insertions(+), 7 deletions(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index b7730943beca..b617dd2761a8 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -175,7 +175,6 @@ __xehp_gpgpu_execfunc(struct intel_bb *ibb,
>  
>  	xehp_fill_interface_descriptor(ibb, target, shdr, &idd);
>  	idd.desc2.illegal_opcode_exception_enable = should_enable_illegal_opcode_exception(shdr);
> -	idd.desc5.num_threads_in_tg = shdr->num_threads_in_tg;
>  
>  	if (sip && sip->size)
>  		sip_offset = fill_sip(ibb, sip->instr, 4 * sip->size);
> diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
> index d2eae0a1c58e..066ab0e64075 100644
> --- a/lib/gpu_cmds.c
> +++ b/lib/gpu_cmds.c
> @@ -938,7 +938,7 @@ xehp_fill_interface_descriptor(struct intel_bb *ibb,
>  	idd->desc4.binding_table_entry_count = 0;
>  	idd->desc4.binding_table_pointer = (binding_table_offset >> 5);
>  
> -	idd->desc5.num_threads_in_tg = 1;
> +	idd->desc5.num_threads_in_tg = shdr->num_threads_in_tg;
>  }
>  
>  /* bspec: 77779 */
> @@ -984,11 +984,7 @@ xe3p_fill_interface_descriptor(struct intel_bb *ibb,
>  	if (shdr->grfs_per_thread)
>  		idd2_set_grfs_per_thread(idd, shdr);
>  
> -	/*
> -	* For testing purposes, use only one thread per thread group.
> -	* This makes it possible to identify threads by thread group id.
> -	*/
> -	idd->dw05.number_of_threads_in_gpgpu_thread_group = 1;
> +	idd->dw05.number_of_threads_in_gpgpu_thread_group = shdr->num_threads_in_tg;
>  
>  	if (shdr->slm_size)
>  		idd2_set_slm_size(idd, shdr);
> 
> -- 
> 2.55.0
> 
