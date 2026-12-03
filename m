Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECDB606A330
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 13:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M5c8rw9+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 559E810E703;
	Thu,  3 Dec 2026 13:11:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 708E510E741
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 13:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796303413; x=1827839413;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=fiPgOuSbh3cNex1wFCGpabli1d6CcdLJrwqzExZBoAQ=;
 b=M5c8rw9+Kbd1KR5NJpTXd/n7iuhtqRd9Rt572tkh+KWgaekMn2E2+/2p
 jFd5h1djkHMb3m/uA7l5i1YYwYahSJ5lmUY/q5hdCbjo1pjK1+bQu3JYn
 TFYPvZoNOjnrCOA9z1KID6LeYLQKDIfDhQQ9qFQLYg4Oc7id936O9WiXU
 YGboO1lViD+HPj1iU2yMC6oAWn51PXH1TQjNu2jLZbt77BA3CostHvcLz
 3LlTj3t2uj0LQmEBceEbkDpRXaBJwlUqH0UzYDawAQ/n6P5Lg7VJVRuuh
 zGK8yMpzW2YS6UfuatAawZyxXr6uYuDbqmbRdra66MYvzXgu4aTveWNmE g==;
X-CSE-ConnectionGUID: 82n5SP73SaO10aPLehNDog==
X-CSE-MsgGUID: 1UHTN2cdQ5+jXDA2kWwzGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5341620"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5341620"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:10:12 -0800
X-CSE-ConnectionGUID: 1em/Tp/4Tua8ws1EecYcZg==
X-CSE-MsgGUID: GZzIc5lhSYaAXqLlNfKttw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="14314566"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:10:11 -0800
Date: Thu, 3 Dec 2026 14:10:08 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Avandhica S R <avandhica.s.r@intel.com>
Cc: igt-dev@lists.freedesktop.org, sowmiya.s@intel.com
Subject: Re: [PATCH i-g-t v1] tests/intel/kms_fbcon_fbt: Fix Do not drop DRM
 master in restore_fbcon()
Message-ID: <ob22rdipiuxgv7udfje26zbssgiejzxnofomolz2u7fhal6gcl@cvfmkw6rg52i>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Avandhica S R <avandhica.s.r@intel.com>, igt-dev@lists.freedesktop.org,
 sowmiya.s@intel.com
References: <20261203031519.998942-1-avandhica.s.r@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203031519.998942-1-avandhica.s.r@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Avandhica,
On 2026-12-03 at 08:45:19 +0530, Avandhica S R wrote:

please simplify subject as 'Fix Do not' seems redundant,
for example better:

[PATCH i-g-t v1] tests/intel/kms_fbcon_fbt: Fix function restore_fbcon()

or

[PATCH i-g-t v1] tests/intel/kms_fbcon_fbt: Do not drop DRM master in restore_fbcon()

> igt_device_drop_master(drm->fd); at restore_fbcon drops

Do not cite something that already is in patch, rather describe
why it is needed. Example:

When restore_fbcon() drops master then next subtests start failing.
If yes, maybe better to add some init function in affected subtests
and explicitly set master?

My guess it is only visible when someone runs

sudo build/tests/intel/kms_fbcon_fbt

so its impact is limited?

Regards,
Kamil

> the master and for the next subtest it enters without
> master fd and tries to unset all crtcs that makes test
> assertion to fail.
> 
> Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
> ---
>  tests/intel/kms_fbcon_fbt.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/tests/intel/kms_fbcon_fbt.c b/tests/intel/kms_fbcon_fbt.c
> index 378d0ea8a..17c7a989f 100644
> --- a/tests/intel/kms_fbcon_fbt.c
> +++ b/tests/intel/kms_fbcon_fbt.c
> @@ -343,7 +343,6 @@ static void restore_fbcon(struct drm_info *drm)
>  {
>  	kmstest_unset_all_crtcs(drm->fd, drm->res);
>  	igt_remove_fb(drm->fd, &drm->fb);
> -	igt_device_drop_master(drm->fd);
>  	kmstest_set_vt_text_mode();
>  }
>  
> -- 
> 2.53.0
> 
