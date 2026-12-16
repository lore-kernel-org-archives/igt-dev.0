Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE94D606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jlhTI5E8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58757112A8E;
	Wed, 16 Dec 2026 18:51:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2492A10EE7F
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447002; x=1828983002;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=Z30oTzmkSDau6Sm1NnADMqE5AAZyH6e+8ZFhkru5bgk=;
 b=jlhTI5E8a37xdQwC5qNkD52BEktvM5jZeFlY7xPAR6pDt1dVTomBuXE+
 YjiGZ5yoohxw+bAGELdvU+ufVXJi0/EN+yKBZE3eq0rQV9RZhYkC5UE64
 B0bYbEea1MG0L0Raxa8Xgnc9z/t0pxmwhU2ht7z0FJWBeZ6CEG6vu8Kag
 UeD9zS4lMMfRwV05inKjMYmVRmk6+eO4TaIKDzkQIvbYcZYoSR8DJk2j6
 sRlYZKV3MG7A/AqUPozTgUgr7RVvpV6vRjme/FvOXyJ75xrPwinG5lumY
 JhuaYHXcvARXu10WiQfzJKB9TKOS0plk/hs+d/jMkbsqyLi+sLO7TRage w==;
X-CSE-ConnectionGUID: XJ2/q5pxRces0fh5MPtJ1A==
X-CSE-MsgGUID: BQx0YxeOQ+G0UEHZN0W00A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6465536"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6465536"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:50:01 -0800
X-CSE-ConnectionGUID: cRc0H7mUTPa3Gu05t+xvUQ==
X-CSE-MsgGUID: 5KRCwZVRTdG72CWgTVCG8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17389349"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:50:00 -0800
Date: Wed, 16 Dec 2026 19:49:57 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 3/7] tools/intel_vbt_decode: unify eDP data rate
 override printing
Message-ID: <x2r6rbyuchuo3oaancsmzxdyqicbtur4yyo3dxjkegana5wxol@izhgwl4l4glt>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, igt-dev@lists.freedesktop.org
References: <cover.1797337500.git.jani.nikula@intel.com>
 <b4c0cdbc1574434619dc2aad4c226e6355f66dc2.1797337500.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <b4c0cdbc1574434619dc2aad4c226e6355f66dc2.1797337500.git.jani.nikula@intel.com>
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
On 2026-12-15 at 14:26:20 +0200, Jani Nikula wrote:
> The eDP data rate override is printed differently depending on whether
> there's a value or not. Always print it the same way, with the "(none)"
> on the following line like the values would be.
> 
> This is primarily to help subsequent changes.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  tools/intel_vbt_decode.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
> index 81865a44f45d..cb0b483663ba 100644
> --- a/tools/intel_vbt_decode.c
> +++ b/tools/intel_vbt_decode.c
> @@ -1143,13 +1143,12 @@ static void dump_edp_data_rate_override(uint32_t edp_data_rate_override)
>  
>  	edp_data_rate_override &= BDB_263_VBT_EDP_RATES_MASK;
>  
> -	printf("\t\teDP data rate override:");
> +	printf("\t\teDP data rate override:\n");
>  
>  	if (!edp_data_rate_override) {
> -		printf(" (none)\n");
> +		printf("\t\t\t(none)\n");
>  		return;
>  	}
> -	printf("\n");
>  
>  	for (i = 0; i < BDB_263_VBT_EDP_NUM_RATES; i++)
>  		if (link_rates[i][0] & edp_data_rate_override)
> -- 
> 2.47.3
> 
