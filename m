Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14753606A321
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=StnwDd1g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C042810FCA3;
	Tue, 15 Dec 2026 08:46:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A27D410E590
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 08:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797324309; x=1828860309;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=R/dOARmrJ2HX10aM3HHoUqPHucmQmSoIR6UV4RNCaKg=;
 b=StnwDd1g5TGyx9whQXk19wrEOVXppzreZLdwVgXMvSjQgv92yeXv2Axh
 wOeeP43khQXJiA+LI/1Bd9f6+pxsbtq/4ziXY4mm/rH06TlAC/WARg46c
 312ZMNeFVajT0wzr2aR7QsOY2RBQYyVGQ0boEGSrm5TBOm9te2Wrbt5Rs
 Moa5MbSlzUJNGhdxJrfmvISqxqGiHR7AFRNiCOMwO8v1JKUJJFfzgbYbx
 cAvFOuRdC/lOxwl9fzl4UKdl509PilFeAKf2oezm731PdDK/oM4mb2JBo
 5IbJU3IxBWuICjgob0pZGfHRsCKAnIcW6eRCaST9WHV4aKXFzQh8P093h A==;
X-CSE-ConnectionGUID: JEYuYhAYRPiSBfX2+OgJ1A==
X-CSE-MsgGUID: MdhvGmgKT0uYnh3jxsV0fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6366142"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6366142"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:45:09 -0800
X-CSE-ConnectionGUID: CDlDceEhQEud15pgCgmBgA==
X-CSE-MsgGUID: KXpnZ5LVTcKKGrXi21dqzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18905933"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.79])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:45:08 -0800
Date: Tue, 15 Dec 2026 09:45:05 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>,
 Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Subject: Re: [PATCH 15/16] lib/gpgpu_shader: add number_of_barriers for
 thread-group barrier support
Message-ID: <e2hqajepoeinhywqv7q4vawwypb3lrr3763w4bbt5lktu4rhll@gcdemtgbghhv>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-15-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-xe3p_lib_changes-v1-15-93a5a8f34274@intel.com>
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

On Fri, Dec 11, 2026 at 03:31:07PM +0100, Andrzej Hajda wrote:
> From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> 
> Add a number_of_barriers field to struct gpgpu_shader holding a plain
> barrier count, and translate it to the arch-dependent BARRIER_SIZE enum
> in xe3p_fill_interface_descriptor() via idd2_set_number_of_barriers().
> Defaults to 0 (no barriers) from gpgpu_shader_create().

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> 
> Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> ---
>  lib/gpgpu_shader.h |  1 +
>  lib/gpu_cmds.c     | 11 +++++++++++
>  2 files changed, 12 insertions(+)
> 
> diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
> index 372ee95ca2b5..9813fb5d5629 100644
> --- a/lib/gpgpu_shader.h
> +++ b/lib/gpgpu_shader.h
> @@ -38,6 +38,7 @@ struct gpgpu_shader {
>  	int grfs_per_thread;
>  	int slm_size;
>  	bool bb_sync;
> +	uint32_t number_of_barriers;
>  };
>  
>  struct iga64_template {
> diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
> index 066ab0e64075..a65f080bd354 100644
> --- a/lib/gpu_cmds.c
> +++ b/lib/gpu_cmds.c
> @@ -950,6 +950,16 @@ static void idd2_set_grfs_per_thread(struct xe3p_interface_descriptor_data *idd,
>  		( 0,  1,  2,  3,  4,  5,   7,   9,  15));
>  }
>  
> +/* bspec: 55400 */
> +static void idd2_set_number_of_barriers(struct xe3p_interface_descriptor_data *idd,
> +					const struct gpgpu_shader *shdr)
> +{
> +	igt_assert_lte(shdr->number_of_barriers, 32);
> +	idd->dw05.number_of_barriers = lookup_lower_bound(shdr->number_of_barriers,
> +		(0, 1, 2, 4, 8, 16, 24, 32),
> +		(0, 1, 2, 3, 4,  5,  6,  7));
> +}
> +
>  /* bspec: 75546 */
>  static void idd2_set_slm_size(struct xe3p_interface_descriptor_data *idd,
>  		     const struct gpgpu_shader *shdr)
> @@ -985,6 +995,7 @@ xe3p_fill_interface_descriptor(struct intel_bb *ibb,
>  		idd2_set_grfs_per_thread(idd, shdr);
>  
>  	idd->dw05.number_of_threads_in_gpgpu_thread_group = shdr->num_threads_in_tg;
> +	idd2_set_number_of_barriers(idd, shdr);
>  
>  	if (shdr->slm_size)
>  		idd2_set_slm_size(idd, shdr);
> 
> -- 
> 2.55.0
> 
