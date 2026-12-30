Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF10E606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qg6xtth9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6057F10E4AF;
	Wed, 30 Dec 2026 09:29:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8296810EB12
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 09:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798622887; x=1830158887;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=yZvYBQK2YjnQS8yJQ0qH/w0LqqCM4MCsJDmPK5SG5PM=;
 b=Qg6xtth9GlXz0T4ZLyJzNMYpz2o+NcG5qXa2NlufsZgP7bFW+DoJ6Sg2
 HdF0+115z5LFL+Sox1Ac4oXhL+XvLqsQzAy7jbJ3tu/pG2w/pO6NKxo04
 rMUJL1s96gIHQchr2lWFygpTngfaBZpXRxfbFBByZK2Q2JFSX0xa1QiX/
 6tSbW6UEF7vfBQZYG8ayM2xkAGryjtUe1FGd6Bh4wQQkJlf93jEd8dFTi
 fwGhqopk6VBVGyRoECuE8jT0S2g9pM2C9lMM4io7FUa2nzPXa2UyL1PO7
 EFUXEfT0zgKzaMFYuQ+bvPL3uuhY4knlknSnPQmBoDTJ833F+Dl4oIfrG Q==;
X-CSE-ConnectionGUID: zqgqy5uVQA2Dof2pXiGvWg==
X-CSE-MsgGUID: PP0Z9fLeQVimyy5YQQsjgw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7464615"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7464615"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:28:06 -0800
X-CSE-ConnectionGUID: x5BGxbSPQHa5yvJC/wPBtA==
X-CSE-MsgGUID: nbE7mbZ6QqOzyRJ04D6Hpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="21355888"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.68])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:28:06 -0800
Date: Wed, 30 Dec 2026 10:28:03 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Jan Maslak <jan.maslak@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 2/7] lib/rendercopy: Set SURFTYPE_NULL and
 D32_FLOAT on null depth buffer
Message-ID: <fgarmyxt4h3fkgewin2sa2myjidnz7ppv3ejmwarnfhp7dj7pg@a5sliegmb3zj>
References: <20261221125514.3986729-1-jan.maslak@intel.com>
 <20261221125514.3986729-3-jan.maslak@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221125514.3986729-3-jan.maslak@intel.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 01:55:08PM +0100, Jan Maslak wrote:
> gen9_emit_depth() leaves SurfaceType and SurfaceFormat at 0, which are
> reserved values, and used the Gen9 layout on Gen12 even though Gen12
> moved SurfaceFormat from bits 20:18 to bits 26:24.
> 
> Use GFX12_3DSTATE_DEPTH_BUFFER on Gen12 (below IP 12.50) and program
> SURFTYPE_NULL and D32_FLOAT (matching Mesa) when no depth buffer is
> bound.

Interesting, it seems we programmed this before to reserved values.
Thanks for noticing this and fixing it.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> 
> Signed-off-by: Jan Maslak <jan.maslak@intel.com>
> ---
>  lib/rendercopy_gen9.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/lib/rendercopy_gen9.c b/lib/rendercopy_gen9.c
> index 51d28588f7..7e97d532a8 100644
> --- a/lib/rendercopy_gen9.c
> +++ b/lib/rendercopy_gen9.c
> @@ -1047,14 +1047,26 @@ gen9_emit_depth(struct intel_bb *ibb)
>  
>  	if (intel_gen(ibb->devid) >= 20) {
>  		igt_genxml_emit(ibb, GFX20_3DSTATE_DEPTH_BUFFER, db) {
> +			db.SurfaceType = GFX20_SURFTYPE_NULL;
> +			db.SurfaceFormat = GFX20_D32_FLOAT;
>  			db.MOCS = mocs;
>  		}
>  	} else if (intel_graphics_ver(ibb->devid) >= IP_VER(12, 50)) {
>  		igt_genxml_emit(ibb, GFX125_3DSTATE_DEPTH_BUFFER, db) {
> +			db.SurfaceType = GFX125_SURFTYPE_NULL;
> +			db.SurfaceFormat = GFX125_D32_FLOAT;
> +			db.MOCS = mocs;
> +		}
> +	} else if (intel_gen(ibb->devid) >= 12) {
> +		igt_genxml_emit(ibb, GFX12_3DSTATE_DEPTH_BUFFER, db) {
> +			db.SurfaceType = GFX12_SURFTYPE_NULL;
> +			db.SurfaceFormat = GFX12_D32_FLOAT;
>  			db.MOCS = mocs;
>  		}
>  	} else {
>  		igt_genxml_emit(ibb, GFX9_3DSTATE_DEPTH_BUFFER, db) {
> +			db.SurfaceType = GFX9_SURFTYPE_NULL;
> +			db.SurfaceFormat = GFX9_D32_FLOAT;
>  			db.MOCS = mocs;
>  		}
>  	}
> -- 
> 2.43.0
> 
