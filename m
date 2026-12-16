Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4988606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iX1Y9H36
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5337410E3E1;
	Wed, 16 Dec 2026 18:52:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBB2C10E4FC
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447112; x=1828983112;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=sC+By76DsyCnFZsQnAJY408e1IC2lEMFxCqy/9lMN68=;
 b=iX1Y9H36redbyIuyoArl4XSC2VZIVHuXNZcbvU2WnpdtNIyKK4flLJc0
 v9/yrFM3u9NjRw1y29p5em1tFkm21NsYMxpPuY1TMZWwQlgkpC9Otar44
 OT9A3VYBPF/t7ztTZj+tMw/DRM0RY8D6etPvGlbqOMflXLPWyEfqEHUmK
 /9Y2/ojdYUP2K8VJZrnLuL345U/tDXt6mBxzVbTaL9S9wU6dBI7gRlW1n
 hus/JsadclSJDDu43QPn9fowPqFZ4e8sZ6WZnOJbOYHnYJlfXjblyfA32
 gY0iltPu7+3kBYnbWoOlTp8tzIkyWiu5ib83hnWhFP4KbBGBA1IiN6W72 Q==;
X-CSE-ConnectionGUID: 0uwDOfrYQUWCGTH47NKeLA==
X-CSE-MsgGUID: Cld7KuyoQwyHfEXUFS4NCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6456345"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6456345"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:51:52 -0800
X-CSE-ConnectionGUID: x0zQq4PTSOmfwaDx4zGFHQ==
X-CSE-MsgGUID: 0209A2cdT8ynYcN4xKQafA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17947888"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:51:51 -0800
Date: Wed, 16 Dec 2026 19:51:48 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 4/7] tools/intel_vbt_decode: add
 videomode_color_format() and dual_link_mode() helpers
Message-ID: <tyluvsf4edib7i45geedkmru7vjhmlgnlzixy6wrndwds53epn@hza6ie6gkxis>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, igt-dev@lists.freedesktop.org
References: <cover.1797337500.git.jani.nikula@intel.com>
 <acd308a09e0edc0c6923b27805c5de57e65e89ea.1797337500.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <acd308a09e0edc0c6923b27805c5de57e65e89ea.1797337500.git.jani.nikula@intel.com>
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
On 2026-12-15 at 14:26:21 +0200, Jani Nikula wrote:
> Add videomode_color_format() and dual_link_mode() for returning the
> strings for what is obvious from their names. This is to unify the field
> printing to help the subsequent changes.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  tools/intel_vbt_decode.c | 53 ++++++++++++++++++++++++++--------------
>  1 file changed, 35 insertions(+), 18 deletions(-)
> 
> diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
> index cb0b483663ba..e853a2bb13ed 100644
> --- a/tools/intel_vbt_decode.c
> +++ b/tools/intel_vbt_decode.c
> @@ -2860,6 +2860,38 @@ static void dump_fixed_set_mode(struct context *context,
>  	printf("\tY Res: %d\n", f->y_res);
>  }
>  
> +static const char *videomode_color_format(int format)
> +{
> +	switch (format) {
> +	case 0:
> +		return "Not supported";
> +	case PIXEL_FORMAT_RGB565:
> +		return "RGB565";
> +	case PIXEL_FORMAT_RGB666:
> +		return "RGB666";
> +	case PIXEL_FORMAT_RGB666_LOOSELY_PACKED:
> +		return "RGB666 Loosely Packed";
> +	case PIXEL_FORMAT_RGB888:
> +		return "RGB888";
> +	default:
> +		return "Unknown";
> +	}
> +}
> +
> +static const char *dual_link_mode(int dual_link)
> +{
> +	switch (dual_link) {
> +	case DUAL_LINK_NOT_SUPPORTED:
> +		return "Not supported";
> +	case DUAL_LINK_FRONT_BACK:
> +		return "Front Back mode";
> +	case DUAL_LINK_PIXEL_ALT:
> +		return "Pixel Alternative Mode";
> +	default:
> +		return "Unknown";
> +	}
> +}
> +
>  static void dump_mipi_config(struct context *context,
>  			     const struct bdb_block *block)
>  {
> @@ -2879,17 +2911,8 @@ static void dump_mipi_config(struct context *context,
>  		printf("\t\t\tBTA disable: %s\n", config->bta_disable ? "Disabled" : "Enabled");
>  		printf("\t\t\tPanel Rotation: %d degrees\n", config->rotation * 90);
>  
> -		printf("\t\t\tVideo Mode Color Format: ");
> -		if (config->videomode_color_format == 0)
> -			printf("Not supported\n");
> -		else if (config->videomode_color_format == 1)
> -			printf("RGB565\n");
> -		else if (config->videomode_color_format == 2)
> -			printf("RGB666\n");
> -		else if (config->videomode_color_format == 3)
> -			printf("RGB666 Loosely Packed\n");
> -		else if (config->videomode_color_format == 4)
> -			printf("RGB888\n");
> +		printf("\t\t\tVideo Mode Color Format: %s\n",
> +		       videomode_color_format(config->videomode_color_format));
>  		printf("\t\t\tPPS GPIO Pins: %s \n",
>  		       config->pwm_blc ? "Using SOC" : "Using PMIC");
>  		printf("\t\t\tCABC Support: %s\n",
> @@ -2907,13 +2930,7 @@ static void dump_mipi_config(struct context *context,
>  		printf("\t\tPort Desc\n");
>  		printf("\t\t\tPixel overlap: %d\n", config->pixel_overlap);
>  		printf("\t\t\tLane Count: %d\n", config->lane_cnt + 1);
> -		printf("\t\t\tDual Link Support: ");
> -		if (config->dual_link == 0)
> -			printf("not supported\n");
> -		else if (config->dual_link == 1)
> -			printf("Front Back mode\n");
> -		else
> -			printf("Pixel Alternative Mode\n");
> +		printf("\t\t\tDual Link Support: %s\n", dual_link_mode(config->dual_link));
>  
>  		printf("\t\tDphy Flags\n");
>  		printf("\t\t\tClock Stop: %s\n",
> -- 
> 2.47.3
> 
