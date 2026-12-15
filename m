Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D71606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MYdTJp8X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B14C10FE3F;
	Tue, 15 Dec 2026 11:54:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5E6710FE13
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797335606; x=1828871606;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=IJmnpfv5zD9hbERZMlKg5kVS0nSSdPOkyiSukJAT5tI=;
 b=MYdTJp8XtY7r9HIDEkTgPyaxEkZmnJ2BpEiUZip5UPg9rjV1l+3zqNc8
 EZDRSHCWCYir6viK02imcEYfVYgY7hm93+u3F2EWshVENrDTTMU5EUAg2
 tQptiwXQ3eFLHfxCjLspvjKs31aIf6+nGuIoJR++Najk6gEvjtKwFex6A
 KGCuXCTOzMFqi6fkjtnFfPKWYnH8dlfvP6dxtI47+kmLLAL9qSO0RVidQ
 xoEpwTPdYbkfKPdLDQ+3RWmjRG9JeXoSe0ttNwm4lQbLxITc1NX9dUSGg
 jjZAIFKQvERhOHRzPksK4gvQmTEMmkiJ3ECkKlUTj7XZVQJzsfpOEXhys A==;
X-CSE-ConnectionGUID: 50RRATKZQoWysHKAT4tl1Q==
X-CSE-MsgGUID: TOuu+sE5Tdin/SkQJzv8Dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6373411"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6373411"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:53:26 -0800
X-CSE-ConnectionGUID: r5BPGTOJRqGfKUsS+PqLJg==
X-CSE-MsgGUID: N4L69CtwSRaPqLd34I4Xzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17482217"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:53:25 -0800
Date: Tue, 15 Dec 2026 12:53:22 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t] tools/intel_vbt_decode: decode panel PnP ID date
 properly
Message-ID: <5y66c2xx4k5sdavjnlckce5rgn5e672vryq7mf5ecjiuxwczpi@2tvbhhlqlx5j>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, igt-dev@lists.freedesktop.org
References: <20261215103009.1584729-1-jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215103009.1584729-1-jani.nikula@intel.com>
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

Hi Jani,
On 2026-12-15 at 12:30:09 +0200, Jani Nikula wrote:
> Decode the PnP ID date according to spec.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
LGTM
Acked-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  tools/intel_vbt_decode.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
> index 9451a77318ae..0ecb65ad2b74 100644
> --- a/tools/intel_vbt_decode.c
> +++ b/tools/intel_vbt_decode.c
> @@ -1757,14 +1757,20 @@ static char *decode_pnp_id(u16 mfg_name, char str[4])
>  
>  static void dump_pnp_id(const struct bdb_edid_pnp_id *pnp_id)
>  {
> +	int week = pnp_id->mfg_week;
> +	int year = pnp_id->mfg_year + 1990;
>  	char mfg[4];
>  
> -	printf("\t\t  Mfg name: %s (0x%x)\n",
> +	printf("\t\t  Manufacturer name: %s (0x%x)\n",
>  	       decode_pnp_id(pnp_id->mfg_name, mfg), pnp_id->mfg_name);
>  	printf("\t\t  Product code: %u\n", pnp_id->product_code);
> -	printf("\t\t  Serial: %u\n", pnp_id->serial);
> -	printf("\t\t  Mfg week: %d\n", pnp_id->mfg_week);
> -	printf("\t\t  Mfg year: %d\n", 1990 + pnp_id->mfg_year);
> +	printf("\t\t  Serial number: %u\n", pnp_id->serial);
> +	if (week == 0xff)
> +		printf("\t\t  Model year: %d\n", year);
> +	else if (!week)
> +		printf("\t\t  Year of manufacture: %d\n", year);
> +	else
> +		printf("\t\t  Week/year of manufacture: %d/%d\n", week, year);
>  }
>  
>  static void dump_lfp_data(struct context *context,
> -- 
> 2.47.3
> 
