Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9F6606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DvmibnpR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E475110E0C6;
	Mon, 14 Dec 2026 19:20:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D917A10E328
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 19:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797275992; x=1828811992;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=3VX0mYbjqVvBXyve74KjwyA8/NPGISThlVevZWgDn3Q=;
 b=DvmibnpR5VZxIBOSYsaYBCX0LjFWsdBOnl4PmF2pjrtVDL1LbGZfYbQP
 WwljvmizT6SrS5YK+Tk9C4umI0649y5k5+XozNqC2EFv93RA46X5SGmzX
 nQ9fxGVJO3/whuUSIgyDd0s4GBAl8pRDOPwLozCW8fw7n+VnnDBSMZEu1
 Jh69lrIJCjj5TXYlQUpRqqtQDv/rmHCBSSJoaPq6m90fHIVnbgMdaj1Ss
 zYv4KrOvO/ZzusAcH7oWQBsSA1oCETkm1bEPl7DTNa0cKHGS6420LZy6B
 5z0vmoQ832MCPg+dwq25dIQsNx4UJoPrmJkJDFni5njAwlvTXDIiSDBb5 g==;
X-CSE-ConnectionGUID: PMuI6EV2RgSkzdt98QMikw==
X-CSE-MsgGUID: VONdEcooSEayXBKyLrWWGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6168084"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6168084"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:19:51 -0800
X-CSE-ConnectionGUID: qN6Hy52aTlmgd5WxNsdnxg==
X-CSE-MsgGUID: ZkkHw0VMSEm4ZGV334pjDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16774014"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.248])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:19:49 -0800
Date: Mon, 14 Dec 2026 20:19:46 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH 08/16] lib/gpgpu_fill: Pass inline data as a pointer to
 the struct
Message-ID: <bf2klvwn4yoolghrwwrsrjl53ejyv5xmxc7esia3zo6hhyuy44@kgagisrkxrjt>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-8-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-xe3p_lib_changes-v1-8-93a5a8f34274@intel.com>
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

On Fri, Dec 11, 2026 at 03:31:00PM +0100, Andrzej Hajda wrote:
> From: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
> 
> Long argument list in function call is not much readable. Replace
> it to the pointer to the struct.
> 
> Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

This one likely shouldn't be reviewed by me.

Andrzej, may you review this patch?

--
Zbigniew

> ---
>  lib/gpgpu_fill.c | 16 +++++++++++++---
>  lib/gpu_cmds.c   | 20 +++++++++-----------
>  lib/gpu_cmds.h   |  8 ++------
>  lib/xehp_media.h | 19 +++++++++++++++++++
>  4 files changed, 43 insertions(+), 20 deletions(-)
> 
> diff --git a/lib/gpgpu_fill.c b/lib/gpgpu_fill.c
> index d5e6f6a999df..acdec6efaef0 100644
> --- a/lib/gpgpu_fill.c
> +++ b/lib/gpgpu_fill.c
> @@ -490,6 +490,7 @@ void xe3p_gpgpu_fillfunc(int fd,
>  	struct intel_bb *ibb;
>  	struct gpgpu_shader *kernel;
>  	struct xe3p_interface_descriptor_data idd;
> +	struct compute_walker2_inline_data idata;
>  
>  	ibb = intel_bb_create(fd, PAGE_SIZE);
>  	intel_bb_add_intel_buf(ibb, buf, true);
> @@ -507,9 +508,18 @@ void xe3p_gpgpu_fillfunc(int fd,
>  		  PIPELINE_SELECT_GPGPU);
>  	xe3p_emit_state_base_address(ibb);
>  	xehp_emit_state_compute_mode(ibb, kernel);
> -	xe3p_emit_fill_compute_walk2(ibb, buf->width * buf->bpp / 8, buf->height,
> -				     xe_canonical_va(fd, buf->addr.offset),
> -				     x, y, width, height, &idd, color);
> +
> +	idata.fill.addr = xe_canonical_va(fd, buf->addr.offset);
> +	idata.fill.addr_lo = (uint32_t)xe_canonical_va(fd, buf->addr.offset);
> +	idata.fill.addr_hi = (uint32_t)(xe_canonical_va(fd, buf->addr.offset) >> 32);
> +	idata.fill.color = (uint32_t)color;
> +	idata.fill.width = buf->width * buf->bpp / 8;
> +	idata.fill.height = buf->height;
> +	idata.fill.rect_width = width;
> +	idata.fill.rect_height = height;
> +	idata.fill.rect_x = x;
> +	idata.fill.rect_y = y;
> +	xe3p_emit_fill_compute_walk2(ibb, &idata, &idd);
>  
>  	intel_bb_out(ibb, MI_BATCH_BUFFER_END);
>  	intel_bb_ptr_align(ibb, 32);
> diff --git a/lib/gpu_cmds.c b/lib/gpu_cmds.c
> index 6a87b1a423ee..c3519f50eaf0 100644
> --- a/lib/gpu_cmds.c
> +++ b/lib/gpu_cmds.c
> @@ -1472,20 +1472,18 @@ xe3p_emit_compute_walk2(struct intel_bb *ibb,
>  
>  void
>  xe3p_emit_fill_compute_walk2(struct intel_bb *ibb,
> -			     unsigned int buf_width, unsigned int buf_height,
> -			     uint64_t buf_addr,
> -			     unsigned int x, unsigned int y,
> -			     unsigned int width, unsigned int height,
> -			     struct xe3p_interface_descriptor_data *pidd,
> -			     uint8_t color)
> +			     struct compute_walker2_inline_data *idata,
> +			     struct xe3p_interface_descriptor_data *pidd)
>  {
>  	struct xe3p_cw2_gpgpu_fill_data filldata = {
> -		.buf_width = buf_width,
> -		.buf_height = buf_height,
> -		.buf_addr = buf_addr,
> -		.color = color,
> +		.buf_width = idata->fill.width,
> +		.buf_height = idata->fill.height,
> +		.buf_addr = idata->fill.addr,
> +		.color = idata->fill.color,
>  	};
>  
> -	__xe3p_emit_compute_walk2(ibb, x, y, width, height,
> +	__xe3p_emit_compute_walk2(ibb,
> +				  idata->fill.rect_x, idata->fill.rect_y,
> +				  idata->fill.rect_width, idata->fill.rect_height,
>  				  pidd, 64, NULL, &filldata);
>  }
> diff --git a/lib/gpu_cmds.h b/lib/gpu_cmds.h
> index 5737dd4bc77a..16d3a7801481 100644
> --- a/lib/gpu_cmds.h
> +++ b/lib/gpu_cmds.h
> @@ -176,11 +176,7 @@ xe3p_emit_compute_walk2(struct intel_bb *ibb,
>  
>  void
>  xe3p_emit_fill_compute_walk2(struct intel_bb *ibb,
> -			     unsigned int buf_width, unsigned int buf_height,
> -			     uint64_t buf_addr,
> -			     unsigned int x, unsigned int y,
> -			     unsigned int width, unsigned int height,
> -			     struct xe3p_interface_descriptor_data *pidd,
> -			     uint8_t color);
> +			     struct compute_walker2_inline_data *idata,
> +			     struct xe3p_interface_descriptor_data *pidd);
>  
>  #endif /* GPU_CMDS_H */
> diff --git a/lib/xehp_media.h b/lib/xehp_media.h
> index c88e0dfb6289..a7b2431df653 100644
> --- a/lib/xehp_media.h
> +++ b/lib/xehp_media.h
> @@ -276,4 +276,23 @@ struct xehp_surface_state {
>  	} ss15;
>  };
>  
> +struct compute_walker2_inline_data {
> +	union {
> +		uint32_t dw[16];
> +
> +		struct {
> +			uint64_t addr;			/* buffer addr */
> +			uint32_t addr_lo;		/* buffer addr lo */
> +			uint32_t addr_hi;		/* buffer addr hi */
> +			uint32_t color;			/* color for gpgpu fill */
> +			uint32_t width;			/* buffer width */
> +			uint32_t height;		/* buffer height */
> +			uint32_t rect_width;		/* operating rect width */
> +			uint32_t rect_height;		/* operating rect height */
> +			uint32_t rect_x;		/* rect x-position */
> +			uint32_t rect_y;		/* rect y-position */
> +		} fill;
> +	};
> +};
> +
>  #endif /* XEHP_MEDIA_H */
> 
> -- 
> 2.55.0
> 
