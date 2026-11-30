Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21F5606A332
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 13:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mv6rWIwz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9388010E2E3;
	Mon, 30 Nov 2026 13:57:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FECD10E2E3
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 13:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796046958; x=1827582958;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=Ng8x8hsy4Yj1BwcX3rwUB1+MhyZPqUyyGtET9wLzHT0=;
 b=Mv6rWIwzsDdgILkNZzAWzmXAQ0cIcK76jHHsjrE5ebiJwO4AMtZMezLV
 vRdHNMSOmOuorUq73keRDI13zXSPN3J6O+Wwr0WliXxYfsjvEQUZ8ktUc
 nOC0ylW6rK6okGtU7eQPIZcd2cfkH7SAzlNwuhqYMKovduzNAZXCEwuoz
 zjUI5HSLZ16Fli1eQu231LZ3G3cSi7MEL1pAPh5k2K2p3hBCC8/vpUyUP
 iLvrCSH+G4LGQHPa79lzaU4PPGUDeyLnROylV30T8FRKA4zpOdIdSw9qd
 HWJMsUPLQSTFTHPOp7dDW0+InPSJLjrt+JHEeHjADeijbCpxoZD8nqXdv g==;
X-CSE-ConnectionGUID: JDxx4PK7QTOpWGQ7Ewhi2g==
X-CSE-MsgGUID: YAH2dUboT32qmrfYSSlT9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4840439"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4840439"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:55:57 -0800
X-CSE-ConnectionGUID: 6FwD/fxqTDy+0AOFFlVvAw==
X-CSE-MsgGUID: 2nsjybaMSYuk0Ikegqvzng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12830043"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:55:56 -0800
Date: Mon, 30 Nov 2026 14:55:36 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: igt-dev@lists.freedesktop.org, jani.nikula@intel.com
Subject: Re: [PATCH i-g-t v2] tests/kms_vblank: Query the pipe under test in
 the invalid subtest
Message-ID: <nm6tacxsa36xd7ed6vjtj5zwqkkjuiusrzlfeestjxzfrjsq4l@wpc4nmhevyjd>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Lin Tzu Yang <rongh7426@gmail.com>, igt-dev@lists.freedesktop.org,
 jani.nikula@intel.com
References: <20261126030034.641144-1-rongh7426@gmail.com>
 <20261130115104.842861-1-rongh7426@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130115104.842861-1-rongh7426@gmail.com>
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

Hi Lin,
On 2026-11-30 at 19:51:04 +0800, Lin Tzu Yang wrote:
> invalid_subtest() sets up data->crtc but builds its vblank requests
> without the pipe flag, so every request goes to CRTC 0. The other
> subtests add igt_crtc_get_vbl_flag(data->crtc).
> 
> That breaks on hardware where the output under test can't be driven by
> CRTC 0. On a Raspberry Pi 5 (vc4), HDMI-A-1 only works with pipe C, so
> CRTC 0 is off and the first, valid query already fails:
> 
>   Starting dynamic subtest: pipe-C-HDMI-A-1
>   (kms_vblank) CRITICAL: Failed assertion: wait_vblank(fd, &vbl) == 0
>   (kms_vblank) CRITICAL: Last errno: 22, Invalid argument
>   Subtest invalid: FAIL
> 
> The invalid-flag checks after it have the same problem: with CRTC 0
> off, an -EINVAL can't tell a rejected flag from a CRTC that isn't
> running.
> 
> Add the pipe flag to the valid query and to the invalid-flag checks.
> The final check, which asks for an out-of-range pipe on purpose, is
> left as is.
> 
> Tested on a Raspberry Pi 5 (Raspberry Pi OS kernel 6.18.39): the
> invalid subtest fails before and passes after.
> 
> Reviewed-by: Jani Nikula <jani.nikula@intel.com>
> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
> ---
> v2:
> - Move the note about AI use below the --- line (Kamil).
> - Use my full name in the author and Signed-off-by (Kamil).
> - Add Jani's Reviewed-by.
> 
> This change was written with the help of an AI coding assistant
> (Claude); the test runs were done on real hardware.
> 
>  tests/kms_vblank.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)

Applied, thanks!

Regards,
Kamil

> 
> diff --git a/tests/kms_vblank.c b/tests/kms_vblank.c
> index 47b733a..018bc6f 100644
> --- a/tests/kms_vblank.c
> +++ b/tests/kms_vblank.c
> @@ -582,12 +582,14 @@ static void invalid_subtest(data_t *data, int fd)
>  	union drm_wait_vblank vbl;
>  	unsigned long valid_flags;
>  	igt_output_t *output = data->output;
> +	uint32_t crtc_flag;
>  
>  	prepare_crtc(data, fd, output);
> +	crtc_flag = igt_crtc_get_vbl_flag(data->crtc);
>  
>  	/* First check all is well with a simple query */
>  	memset(&vbl, 0, sizeof(vbl));
> -	vbl.request.type = _DRM_VBLANK_RELATIVE;
> +	vbl.request.type = _DRM_VBLANK_RELATIVE | crtc_flag;
>  	igt_assert_eq(wait_vblank(fd, &vbl), 0);
>  
>  	valid_flags = (_DRM_VBLANK_TYPES_MASK |
> @@ -596,7 +598,7 @@ static void invalid_subtest(data_t *data, int fd)
>  
>  	/* pick some interesting invalid permutations */
>  	memset(&vbl, 0, sizeof(vbl));
> -	vbl.request.type = _DRM_VBLANK_RELATIVE | ~valid_flags;
> +	vbl.request.type = _DRM_VBLANK_RELATIVE | crtc_flag | ~valid_flags;
>  	igt_assert_eq(wait_vblank(fd, &vbl), -EINVAL);
>  	for (int bit = 0; bit < 32; bit++) {
>  		int err;
> @@ -605,7 +607,7 @@ static void invalid_subtest(data_t *data, int fd)
>  			continue;
>  
>  		memset(&vbl, 0, sizeof(vbl));
> -		vbl.request.type = _DRM_VBLANK_RELATIVE | (1 << bit);
> +		vbl.request.type = _DRM_VBLANK_RELATIVE | crtc_flag | (1 << bit);
>  		err = wait_vblank(fd, &vbl);
>  		igt_assert_f(err == -EINVAL,
>  			     "vblank wait with invalid request.type bit %d [0x%08x] did not report -EINVAL, got %d\n",
> -- 
> 2.51.1.windows.1
> 
