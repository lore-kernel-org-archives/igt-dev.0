Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1462F606A332
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 14:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eDiGXFuP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2EAE113723;
	Fri, 18 Dec 2026 14:29:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF0AF113723
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 14:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797604103; x=1829140103;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=UsdUN9ejx/1L14KSnY/oDbuZzlHB9NbZrV0B+15IzB0=;
 b=eDiGXFuPEfkhnaqlSnPu8Hv6foI83VnhYZOGbpT045bSOearsuhCZHR+
 HkB6YyCWf2TWWP5p0RlnrzJv6YOdIRj3CzCGI3QOl2c4IrvZCrMpuH0VX
 Jhd6X3OWv4gyzAZEGW1tU6gIjHSV/Vh43NsNb+EeoBPKxjUUl2hxJIRUa
 UONPq7/ux6RMi0tjRdoiMK0PoYRlPn3MVGHBE2xrj88r01t0wUWTOqCdQ
 t3tNbteQDRaQrt/qXAjbx/sYgReWFeZSdjuSukuPK85q2VuFBC+cwGidE
 lTaa70pCuH2LsGTK07I7Lf97l0klu69xunLTiLCB/r9kU2ufQh298eQ7n Q==;
X-CSE-ConnectionGUID: jGFdH26tQai6HDxvKwkFdg==
X-CSE-MsgGUID: aABtXan0SiW6KE7k7Eqptg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6643717"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6643717"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:28:22 -0800
X-CSE-ConnectionGUID: PRANrTjRTWGhWqvtG241NA==
X-CSE-MsgGUID: Y5WOZmmWRp2HtT3X+gvVEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17913188"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:28:20 -0800
Date: Fri, 18 Dec 2026 15:28:17 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, bbrotherton@google.comi, 
 Jeevan B <jeevan.b@intel.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, 
 Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Subject: Re: [PATCH i-g-t 3/4] tests/intel/kms_flip_tiling: Fix old_fb
 lifetime and lost-event hang
Message-ID: <tkxesxdviomclvy3yrcqm6cwchcytinhx3xznghicarttj5czz@b5diqeatrpnj>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org,
 bbrotherton@google.comi, Jeevan B <jeevan.b@intel.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, 
 Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
References: <20261217175110.2726334-1-markyacoub@google.com>
 <20261217175110.2726334-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217175110.2726334-4-markyacoub@google.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,
On 2026-12-17 at 12:50:53 -0500, Mark Yacoub wrote:
> If a dynamic subtest skips or fails before reaching the end of
> test_flip_tiling(), data->old_fb[] is left behind and later overwritten,
> leaking FBs. Also, handle_lost_event() ignores the select() return value
> and blocks forever in drmHandleEvent() if no pageflip event arrives.
> 
> Remove old_fb[] right after the first try_commit() replaces it on
> screen, preserve active old_fb[] (and drop uncommitted fb[]) when a
> prior iteration exited before committing, remove old_fb[] in
> test_cleanup(), and only call drmHandleEvent() when select() returns 1.
> 
> Signed-off-by: Mark Yacoub <markyacoub@google.com>
> ---
>  tests/intel/kms_flip_tiling.c | 25 ++++++++++++++++++-------
>  1 file changed, 18 insertions(+), 7 deletions(-)

Please add few Intel devs on cc, here
Jeevan B <jeevan.b@intel.com>
Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>
Swati Sharma <swati2.sharma@intel.com>
Ville Syrjälä <ville.syrjala@linux.intel.com>



Regards,
Kamil

> 
> diff --git a/tests/intel/kms_flip_tiling.c b/tests/intel/kms_flip_tiling.c
> index ff79e1458..aac48e409 100644
> --- a/tests/intel/kms_flip_tiling.c
> +++ b/tests/intel/kms_flip_tiling.c
> @@ -115,7 +115,17 @@ test_flip_tiling(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
>  	igt_crc_t reference_crc, crc;
>  	int fb_id, ret;
>  
> -	memcpy(&data->old_fb, &data->fb, sizeof(data->fb));
> +	if (data->old_fb[0].fb_id || data->old_fb[1].fb_id) {
> +		/*
> +		 * An earlier iteration exited before committing fb[], so old_fb[]
> +		 * may still be on screen: keep it and drop the uncommitted fb[].
> +		 */
> +		igt_remove_fb(data->drm_fd, &data->fb[0]);
> +		igt_remove_fb(data->drm_fd, &data->fb[1]);
> +	} else {
> +		memcpy(&data->old_fb, &data->fb, sizeof(data->fb));
> +	}
> +	memset(&data->fb, 0, sizeof(data->fb));
>  
>  	mode = igt_output_get_mode(output);
>  
> @@ -139,6 +149,9 @@ test_flip_tiling(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
>  	igt_require_f(try_commit(&data->display) == 0,
>  		      "commit failed with " IGT_MODIFIER_FMT "\n",
>  		      IGT_MODIFIER_ARGS(modifier[1]));
> +	/* fb[1] replaced old_fb[] on screen. */
> +	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
> +	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
>  	crtc_crc_new(data, crtc);
>  	igt_pipe_crc_get_current(data->drm_fd, data->pipe_crc, &reference_crc);
>  
> @@ -164,9 +177,6 @@ test_flip_tiling(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
>  	/* Get a crc and compare with the reference. */
>  	igt_pipe_crc_get_current(data->drm_fd, data->pipe_crc, &crc);
>  	igt_assert_crc_equal(&reference_crc, &crc);
> -
> -	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
> -	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
>  }
>  
>  static void test_cleanup(data_t *data, igt_output_t *output)
> @@ -181,6 +191,8 @@ static void test_cleanup(data_t *data, igt_output_t *output)
>  
>  	igt_remove_fb(data->drm_fd, &data->fb[0]);
>  	igt_remove_fb(data->drm_fd, &data->fb[1]);
> +	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
> +	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
>  }
>  
>  static void handle_lost_event(data_t *data) {
> @@ -200,11 +212,10 @@ static void handle_lost_event(data_t *data) {
>  	// TODO: if still failed may need to reset/restart everything to
>  	// avoid consecutive tests failing.
>  
> -	igt_assert(drmHandleEvent(data->drm_fd, &evctx) == 0);
> +	if (ret == 1)
> +		igt_assert(drmHandleEvent(data->drm_fd, &evctx) == 0);
>  
>  	data->flipevent_in_queue = false;
> -	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
> -	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
>  }
>  
>  static data_t data = {};
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
