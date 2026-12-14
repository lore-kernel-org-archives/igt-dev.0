Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCDF606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=btRRW6ZF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40BCB10F32D;
	Mon, 14 Dec 2026 08:03:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44E9110E1A3
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797235358; x=1828771358;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=yqqdbC7uxYlJbc0+Bb5jtTGQ6XXeUVwuqV3N1ryJIyc=;
 b=btRRW6ZFWX6SpcmPwnozPHEyjaarCMdjG4S0neofCqLav5DPtOkHBrT5
 XVoKDHUSiy6gx3lc9VltvOEdMXC4bbjU992UewX40mtIC9WlDVhqjz08j
 NANW3p+oU+uA7VeItbbrnnog1eEknlJ4zLOY51kV+QAG/zmy2uGv9R6n3
 k2OoQEEWY/Rcg7KbfPC944YHTt0TYkp+HS8XDqZUShNi/sPFRAUgGyeNR
 IOwv57eb1pIEvhWoNFIQOK3jiTldrjW5WvSp196qzQjDBonyN0iNl9XGi
 eDW6yFO4uJAc5/nFtWdZyW4xqdJP5Cd7QVZSnPfUhbssoOKGtHVEzgGor w==;
X-CSE-ConnectionGUID: PN0lpAU5T4yO2+IBFGWyTw==
X-CSE-MsgGUID: aWP5qu8CRX23zSSTVI/XIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6134697"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6134697"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:02:37 -0800
X-CSE-ConnectionGUID: KeYAaohVRpm3+x1JEhNdSA==
X-CSE-MsgGUID: NO9vZQk5RNS3bivPonlKig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18197559"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.138])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:02:35 -0800
Date: Mon, 14 Dec 2026 09:02:33 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH 03/16] lib/gpu_cmds: pass shader to
 xehp_emit_state_compute_mode
Message-ID: <3xoljb7z63miry4qzpjrxu4c5n7rvxucvpk4o4mhsc26k6kojv@7e4lgkuna5fl>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-3-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-xe3p_lib_changes-v1-3-93a5a8f34274@intel.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 03:30:55PM +0100, Andrzej Hajda wrote:
> xehp_emit_state_compute_mode already uses two fields from the shader.
> In the future it will require more. Passing shader as the argument will
> allow to avoid constant refactoring and args inflation.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> 
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
> ---
>  lib/gpgpu_fill.c              |  4 ++--
>  lib/gpgpu_shader.c            |  4 ++--
>  lib/gpu_cmds.c                | 10 +++++-----
>  lib/gpu_cmds.h                |  2 +-
>  tests/intel/xe_cw_post_sync.c |  4 ++--
>  5 files changed, 12 insertions(+), 12 deletions(-)
> 
> diff --git a/lib/gpgpu_fill.c b/lib/gpgpu_fill.c
> index ccc3754f4052..d5e6f6a999df 100644
> --- a/lib/gpgpu_fill.c
> +++ b/lib/gpgpu_fill.c
> @@ -467,7 +467,7 @@ void xehp_gpgpu_fillfunc(int fd,
>  	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
>  		  PIPELINE_SELECT_GPGPU);
>  	xehp_emit_state_base_address(ibb);
> -	xehp_emit_state_compute_mode(ibb, false, 0);
> +	xehp_emit_state_compute_mode(ibb, kernel);
>  	xehp_emit_state_binding_table_pool_alloc(ibb);
>  	xehp_emit_cfe_state(ibb, THREADS);
>  	xehp_emit_compute_walk(ibb, x, y, width, height, &idd, color);
> @@ -506,7 +506,7 @@ void xe3p_gpgpu_fillfunc(int fd,
>  	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
>  		  PIPELINE_SELECT_GPGPU);
>  	xe3p_emit_state_base_address(ibb);
> -	xehp_emit_state_compute_mode(ibb, false, 0);
> +	xehp_emit_state_compute_mode(ibb, kernel);
>  	xe3p_emit_fill_compute_walk2(ibb, buf->width * buf->bpp / 8, buf->height,
>  				     xe_canonical_va(fd, buf->addr.offset),
>  				     x, y, width, height, &idd, color);
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index a86d62dc456f..b5c219eeb5ba 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -186,7 +186,7 @@ __xehp_gpgpu_execfunc(struct intel_bb *ibb,
>  	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
>  		     PIPELINE_SELECT_GPGPU);
>  	xehp_emit_state_base_address(ibb);
> -	xehp_emit_state_compute_mode(ibb, shdr->vrt != VRT_DISABLED, 0);
> +	xehp_emit_state_compute_mode(ibb, shdr);
>  	xehp_emit_state_binding_table_pool_alloc(ibb);
>  	xehp_emit_cfe_state(ibb, xe_query_eu_thread_count(ibb->fd, 0));
>  
> @@ -232,7 +232,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
>  	intel_bb_out(ibb, GEN7_PIPELINE_SELECT | GEN9_PIPELINE_SELECTION_MASK |
>  		     PIPELINE_SELECT_GPGPU);
>  	xe3p_emit_state_base_address(ibb);
> -	xehp_emit_state_compute_mode(ibb, shdr->vrt != VRT_DISABLED, shdr->exceptions);
> +	xehp_emit_state_compute_mode(ibb, shdr);
>  
>  	if (sip_offset) {
>  		struct drm_i915_gem_exec_object2 *object =
> diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
> index cc2ded19215d..86f58ca5fe20 100644
> --- a/lib/gpu_cmds.c
> +++ b/lib/gpu_cmds.c
> @@ -1008,17 +1008,17 @@ xehp_emit_cfe_state(struct intel_bb *ibb, uint32_t threads)
>  	intel_bb_out(ibb, 0);
>  }
>  
> -void
> -xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt, uint32_t exceptions)
> +void xehp_emit_state_compute_mode(struct intel_bb *ibb, struct gpgpu_shader *shdr)
>  {
> -
>  	uint32_t dword_length = intel_graphics_ver(ibb->devid) >= IP_VER(20, 0);
>  
>  	intel_bb_out(ibb, XEHP_STATE_COMPUTE_MODE | dword_length);
> -	intel_bb_out(ibb, vrt ? (0x10001) << 10 : 0); /* Enable variable number of threads */
> +	intel_bb_out(ibb, (shdr->vrt != VRT_DISABLED)
> +				? (0x10001 << 10) /* Enable variable number of threads */
> +				: 0);
>  
>  	if (dword_length)
> -		intel_bb_out(ibb, exceptions);
> +		intel_bb_out(ibb, shdr->exceptions);
>  }
>  
>  void
> diff --git a/lib/gpu_cmds.h b/lib/gpu_cmds.h
> index ddfe0da656cc..5737dd4bc77a 100644
> --- a/lib/gpu_cmds.h
> +++ b/lib/gpu_cmds.h
> @@ -138,7 +138,7 @@ xehp_fill_interface_descriptor(struct intel_bb *ibb,
>  			       struct xehp_interface_descriptor_data *idd);
>  
>  void
> -xehp_emit_state_compute_mode(struct intel_bb *ibb, bool vrt, uint32_t exceptions);
> +xehp_emit_state_compute_mode(struct intel_bb *ibb, struct gpgpu_shader *shdr);
>  
>  void
>  xe3p_fill_interface_descriptor(struct intel_bb *ibb,
> diff --git a/tests/intel/xe_cw_post_sync.c b/tests/intel/xe_cw_post_sync.c
> index b679b0f29d57..bcd0ed6e3dfa 100644
> --- a/tests/intel/xe_cw_post_sync.c
> +++ b/tests/intel/xe_cw_post_sync.c
> @@ -150,7 +150,7 @@ static void *thread1_fn(void *arg)
>  		     PIPELINE_SELECT_GPGPU);
>  
>  	xe3p_emit_state_base_address(ibb);
> -	xehp_emit_state_compute_mode(ibb, shader1->vrt != VRT_DISABLED, 0);
> +	xehp_emit_state_compute_mode(ibb, shader1);
>  
>  	inline_data1 = intel_bb_ptr(ibb) + 4 * 32;
>  	width = w_dim.x * 16;
> @@ -165,7 +165,7 @@ static void *thread1_fn(void *arg)
>  			 xe_canonical_va(t_data->fd, short_buf->addr.offset),
>  			 short_buf, w_dim.x);
>  
> -	xehp_emit_state_compute_mode(ibb, shader2->vrt != VRT_DISABLED, 0);
> +	xehp_emit_state_compute_mode(ibb, shader2);
>  	inline_data2 = intel_bb_ptr(ibb) + 4 * 32;
>  	xe3p_emit_compute_walk2(ibb, 0, 0, width, w_dim.y, &idd2,
>  				w_dim.x * w_dim.y, NULL);
> 
> -- 
> 2.55.0
> 
