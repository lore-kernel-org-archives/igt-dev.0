Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AAD606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gBZ7ZjpL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37E5F10E171;
	Wed, 16 Dec 2026 18:46:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C80410E171
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797446710; x=1828982710;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=OpE1EX49tdKuVX3g6tmNPpqyhAM6vTO4mhxqcb03huI=;
 b=gBZ7ZjpLccikly4AFchmoYaBX1ShUJd7RMMMb9jgMWNCrBUOZiwTRm5l
 Hu1fHUDfUZtbND1KgBGZ6o9UszVTE60HHLpVfj0WNgoZypltyrlVxZxjo
 hH4B4Dny6tz+7gngMpwD2MaWD9Fmm//FqHDECrbNpxZeghK6m7swHIc2D
 oOD1siACABCqnY/86hdnMF6RaqmtZ3iNEufiUQeRpvhXuU87i5oY0L07b
 H3fMVe/3s88+h6m7ZduR0fAT4KVrowGN7G85fVI3VUKT9DDoz3nXGfSDw
 6mzg8akQvjk7i6xI9eE5Vi0W5wu8XXTTMgyvSdMyedP0k/MO/Krzm4Cjo w==;
X-CSE-ConnectionGUID: tBBG+pPSRTm4EnpUdnsXtA==
X-CSE-MsgGUID: NaEdnUSzSQW680XwRCMAhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6455775"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6455775"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:45:10 -0800
X-CSE-ConnectionGUID: VyFmj0gnT62QmwG9smEGPw==
X-CSE-MsgGUID: Ukw7NRUxTgCo82R+pYOa7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17946120"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:45:09 -0800
Date: Wed, 16 Dec 2026 19:44:51 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Subject: Re: [PATCH i-g-t 1/7] tools/intel_vbt_decode: fix black border
 bottom printing
Message-ID: <45itflbdbiyyxk33xsbll5j2bg3bv2jrnrjzb36y7lggtj3iwx@7qntyafx6sye>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, igt-dev@lists.freedesktop.org, 
 Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
References: <cover.1797337500.git.jani.nikula@intel.com>
 <bf8b31ba85092965963542240ad6722ef68a244a.1797337500.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bf8b31ba85092965963542240ad6722ef68a244a.1797337500.git.jani.nikula@intel.com>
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
On 2026-12-15 at 14:26:18 +0200, Jani Nikula wrote:
> The black border bottom printing repeats top. Fix it.
> 
> Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
> Fixes: 364533f8f449 ("tools/intel_vbt_decode: Decode the end of the LFP data")
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  tools/intel_vbt_decode.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
> index 9451a77318ae..3cff35e52eac 100644
> --- a/tools/intel_vbt_decode.c
> +++ b/tools/intel_vbt_decode.c
> @@ -1843,7 +1843,7 @@ static void dump_lfp_data(struct context *context,
>  
>  		printf("\t\tBlack border:\n");
>  		printf("\t\t  Top: %d\n", tail->black_border[i].top);
> -		printf("\t\t  Bottom: %d\n", tail->black_border[i].top);
> +		printf("\t\t  Bottom: %d\n", tail->black_border[i].bottom);
>  		printf("\t\t  Left: %d\n", tail->black_border[i].left);
>  		printf("\t\t  Right: %d\n", tail->black_border[i].right);
>  
> -- 
> 2.47.3
> 
