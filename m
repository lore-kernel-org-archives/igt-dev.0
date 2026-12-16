Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3AA606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XY1LClo0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D09910EE7F;
	Wed, 16 Dec 2026 18:50:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73ED910EE7F
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797446950; x=1828982950;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=UD33szVMs44trrJIylilXQkBVv0RvnR2ELEzsuhaRtg=;
 b=XY1LClo0sTji29NDuLdSa4X4jJ14Mcw4mmrJZ9V7ThmGvmW4wLyXYGNI
 DTmLD5sbI01MzXoUlkNAK4GjfexyyF9B3dHRA7f28ClmgDLu0lkueV85E
 wpG13dfvA4pnAjesgmKdU0ga44cXuXtHCctPnxRzWQXPTynY5DK+OFZGI
 747iNcD2HX6HQULVKhKJLCXgTNJPue420rGcsREUD6J3/6aIVJYev9LGC
 2rufjgnoulB2eGVJhvXRXobQ+G2W7BwQlvWLYQkR97HOLhGoM2QRm3OeX
 m0yNGQnneGY3TVROHCgoBRm0mXR0ZwcBiQdftPhKFLqPNj6CU1LlXIW9c g==;
X-CSE-ConnectionGUID: UVW7EMTFSrqw1+siANUjxQ==
X-CSE-MsgGUID: rhyJOmtUScubCqkgmtRQMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6465495"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6465495"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:49:09 -0800
X-CSE-ConnectionGUID: dnnxrKLRTJCqJrim7ghYuQ==
X-CSE-MsgGUID: daFfLTdJTWSWzJw0S0r9hA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17364610"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:49:09 -0800
Date: Wed, 16 Dec 2026 19:49:05 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 2/7] tools/intel_vbt_decode: always use tabs for
 indent
Message-ID: <ik5p6x7emsrupebf6jppzaeij56wpaculdt3frnrjywn6skupw@o72tl6g5hmvv>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, igt-dev@lists.freedesktop.org
References: <cover.1797337500.git.jani.nikula@intel.com>
 <bb80a3e0f6a6605550651d5def504ac9b39eda1d.1797337500.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <bb80a3e0f6a6605550651d5def504ac9b39eda1d.1797337500.git.jani.nikula@intel.com>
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

Hi Jani,
On 2026-12-15 at 14:26:19 +0200, Jani Nikula wrote:
> The printing sometimes uses mixed tabs and spaces for indent. Sometimes
> the space is the new indent level, and sometimes it's extra indent in
> addition to existing tab indent. Unify on tabs only.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> 

One nit found by checkpatch.pl, see below.


> ---
> 
> This seems like the easiest diff to review:
> 
> git show --word-diff=plain --word-diff-regex='.'
> ---
>  tools/intel_vbt_decode.c | 68 ++++++++++++++++++++--------------------
>  1 file changed, 34 insertions(+), 34 deletions(-)
> 
> diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
> index 3cff35e52eac..81865a44f45d 100644
> --- a/tools/intel_vbt_decode.c
> +++ b/tools/intel_vbt_decode.c
> @@ -1723,10 +1723,10 @@ print_detail_timing_data(const struct bdb_edid_dtd *dvo_timing)
>  				 dvo_timing->hsync_pulse_width_lo);
>  	total = display +
>  		((dvo_timing->hblank_hi << 8) | dvo_timing->hblank_lo);
> -	printf("\t\t  hdisplay: %d\n", display);
> -	printf("\t\t  hsync [%d, %d] %s\n", sync_start, sync_end,
> +	printf("\t\t\thdisplay: %d\n", display);
> +	printf("\t\t\thsync [%d, %d] %s\n", sync_start, sync_end,
>  	       dvo_timing->hsync_positive ? "+sync" : "-sync");
> -	printf("\t\t  htotal: %d\n", total);
> +	printf("\t\t\thtotal: %d\n", total);
>  
>  	display = (dvo_timing->vactive_hi << 8) | dvo_timing->vactive_lo;
>  	sync_start = display + ((dvo_timing->vsync_off_hi << 8) |
> @@ -1735,12 +1735,12 @@ print_detail_timing_data(const struct bdb_edid_dtd *dvo_timing)
>  				 dvo_timing->vsync_pulse_width_lo);
>  	total = display +
>  		((dvo_timing->vblank_hi << 8) | dvo_timing->vblank_lo);
> -	printf("\t\t  vdisplay: %d\n", display);
> -	printf("\t\t  vsync [%d, %d] %s\n", sync_start, sync_end,
> +	printf("\t\t\tvdisplay: %d\n", display);
> +	printf("\t\t\tvsync [%d, %d] %s\n", sync_start, sync_end,
>  	       dvo_timing->vsync_positive ? "+sync" : "-sync");
> -	printf("\t\t  vtotal: %d\n", total);
> +	printf("\t\t\tvtotal: %d\n", total);
>  
> -	printf("\t\t  clock: %d\n", dvo_timing->clock * 10);
> +	printf("\t\t\tclock: %d\n", dvo_timing->clock * 10);
>  }
>  
>  static char *decode_pnp_id(u16 mfg_name, char str[4])
> @@ -1759,12 +1759,12 @@ static void dump_pnp_id(const struct bdb_edid_pnp_id *pnp_id)
>  {
>  	char mfg[4];
>  
> -	printf("\t\t  Mfg name: %s (0x%x)\n",
> +	printf("\t\t\tMfg name: %s (0x%x)\n",
>  	       decode_pnp_id(pnp_id->mfg_name, mfg), pnp_id->mfg_name);
> -	printf("\t\t  Product code: %u\n", pnp_id->product_code);
> -	printf("\t\t  Serial: %u\n", pnp_id->serial);
> -	printf("\t\t  Mfg week: %d\n", pnp_id->mfg_week);
> -	printf("\t\t  Mfg year: %d\n", 1990 + pnp_id->mfg_year);
> +	printf("\t\t\tProduct code: %u\n", pnp_id->product_code);
> +	printf("\t\t\tSerial: %u\n", pnp_id->serial);
> +	printf("\t\t\tMfg week: %d\n", pnp_id->mfg_week);
> +	printf("\t\t\tMfg year: %d\n", 1990 + pnp_id->mfg_year);
>  }
>  
>  static void dump_lfp_data(struct context *context,
> @@ -1797,15 +1797,15 @@ static void dump_lfp_data(struct context *context,
>  		printf("\t\tResolution: %dx%d\n",
>  		       fp_timing->x_res, fp_timing->y_res);
>  		printf("\t\tFP timing data:\n");
> -		printf("\t\t  LVDS: 0x%08lx\n",
> +		printf("\t\t\tLVDS: 0x%08lx\n",
>  		       (unsigned long)fp_timing->lvds_reg_val);
> -		printf("\t\t  PP_ON_DELAYS: 0x%08lx\n",
> +		printf("\t\t\tPP_ON_DELAYS: 0x%08lx\n",
>  		       (unsigned long)fp_timing->pp_on_reg_val);
> -		printf("\t\t  PP_OFF_DELAYS: 0x%08lx\n",
> +		printf("\t\t\tPP_OFF_DELAYS: 0x%08lx\n",
>  		       (unsigned long)fp_timing->pp_off_reg_val);
> -		printf("\t\t  PP_DIVISOR: 0x%08lx\n",
> +		printf("\t\t\tPP_DIVISOR: 0x%08lx\n",
>  		       (unsigned long)fp_timing->pp_cycle_reg_val);
> -		printf("\t\t  PFIT: 0x%08lx\n",
> +		printf("\t\t\tPFIT: 0x%08lx\n",
>  		       (unsigned long)fp_timing->pfit_reg_val);
>  
>  		printf("\t\tDVO timing:\n");
> @@ -1842,10 +1842,10 @@ static void dump_lfp_data(struct context *context,
>  			continue;
>  
>  		printf("\t\tBlack border:\n");
> -		printf("\t\t  Top: %d\n", tail->black_border[i].top);
> -		printf("\t\t  Bottom: %d\n", tail->black_border[i].bottom);
> -		printf("\t\t  Left: %d\n", tail->black_border[i].left);
> -		printf("\t\t  Right: %d\n", tail->black_border[i].right);
> +		printf("\t\t\tTop: %d\n", tail->black_border[i].top);
> +		printf("\t\t\tBottom: %d\n", tail->black_border[i].bottom);
> +		printf("\t\t\tLeft: %d\n", tail->black_border[i].left);
> +		printf("\t\t\tRight: %d\n", tail->black_border[i].right);
>  
>  		if (context->bdb->version < 231)
>  			continue;
> @@ -2877,10 +2877,10 @@ static void dump_mipi_config(struct context *context,
>  		printf("\tPanel %d%s\n", i, panel_str(context, i));
>  
>  		printf("\t\tGeneral Param\n");
> -		printf("\t\t\t BTA disable: %s\n", config->bta_disable ? "Disabled" : "Enabled");
> -		printf("\t\t\t Panel Rotation: %d degrees\n", config->rotation * 90);
> +		printf("\t\t\tBTA disable: %s\n", config->bta_disable ? "Disabled" : "Enabled");
> +		printf("\t\t\tPanel Rotation: %d degrees\n", config->rotation * 90);
>  
> -		printf("\t\t\t Video Mode Color Format: ");
> +		printf("\t\t\tVideo Mode Color Format: ");
>  		if (config->videomode_color_format == 0)
>  			printf("Not supported\n");
>  		else if (config->videomode_color_format == 1)
> @@ -2891,24 +2891,24 @@ static void dump_mipi_config(struct context *context,
>  			printf("RGB666 Loosely Packed\n");
>  		else if (config->videomode_color_format == 4)
>  			printf("RGB888\n");
> -		printf("\t\t\t PPS GPIO Pins: %s \n",
> +		printf("\t\t\tPPS GPIO Pins: %s \n",

You can remove space before '\n'.
With above fixed this is
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil
>  		       config->pwm_blc ? "Using SOC" : "Using PMIC");
> -		printf("\t\t\t CABC Support: %s\n",
> +		printf("\t\t\tCABC Support: %s\n",
>  		       config->cabc_supported ? "supported" : "not supported");
> -		printf("\t\t\t Mode: %s\n",
> +		printf("\t\t\tMode: %s\n",
>  		       config->is_cmd_mode ? "COMMAND" : "VIDEO");
> -		printf("\t\t\t Video transfer mode: %s (0x%x)\n",
> +		printf("\t\t\tVideo transfer mode: %s (0x%x)\n",
>  		       config->video_transfer_mode == 1 ? "non-burst with sync pulse" :
>  		       config->video_transfer_mode == 2 ? "non-burst with sync events" :
>  		       config->video_transfer_mode == 3 ? "burst" : "<unknown>",
>  		       config->video_transfer_mode);
> -		printf("\t\t\t Dithering: %s\n",
> +		printf("\t\t\tDithering: %s\n",
>  		       config->enable_dithering ? "done in Display Controller" : "done in Panel Controller");
>  
>  		printf("\t\tPort Desc\n");
> -		printf("\t\t\t Pixel overlap: %d\n", config->pixel_overlap);
> -		printf("\t\t\t Lane Count: %d\n", config->lane_cnt + 1);
> -		printf("\t\t\t Dual Link Support: ");
> +		printf("\t\t\tPixel overlap: %d\n", config->pixel_overlap);
> +		printf("\t\t\tLane Count: %d\n", config->lane_cnt + 1);
> +		printf("\t\t\tDual Link Support: ");
>  		if (config->dual_link == 0)
>  			printf("not supported\n");
>  		else if (config->dual_link == 1)
> @@ -2917,9 +2917,9 @@ static void dump_mipi_config(struct context *context,
>  			printf("Pixel Alternative Mode\n");
>  
>  		printf("\t\tDphy Flags\n");
> -		printf("\t\t\t Clock Stop: %s\n",
> +		printf("\t\t\tClock Stop: %s\n",
>  		       config->enable_clk_stop ? "ENABLED" : "DISABLED");
> -		printf("\t\t\t EOT disabled: %s\n\n",
> +		printf("\t\t\tEOT disabled: %s\n\n",
>  		       config->eot_pkt_disabled ? "EOT not to be sent" : "EOT to be sent");
>  
>  		printf("\t\tHSTxTimeOut: 0x%x\n", config->hs_tx_timeout);
> -- 
> 2.47.3
> 
