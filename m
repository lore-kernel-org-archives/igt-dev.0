Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB94606A332
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 09:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lFrESXBA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F87110E8B8;
	Mon, 21 Dec 2026 09:29:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CA1110E8B8
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 09:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797845287; x=1829381287;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=aJzBmCx1FPXow52eIZrJBqfkVLRZVZDfAIdI2m9V0IM=;
 b=lFrESXBAK7dM5ZjAN0wGsdXQC3rSRxAlfYbT0rFkwNqTgVbtKanokwvd
 KMwWfu4o49796sUdNMFKf+AGwdqXDAkk+DtPvwcAYCU1c6uo18iH7qBsA
 G/2FaWI4+xDqki+yDrx6hcjMe/CUVknQi+uhpXbsQfltDEV+DMwxkgDpo
 KNm1FtBNx4C8YRlXa0JKQJWB+99d6ml68WWpIwWEy7oh5w5MQECBQcHbX
 J1SOXGIRuT1Sa/w7x1qLssokM9DNYaiZa5PDiJz/ftyuA7rl3Er4QqzET
 SSmci1pQX4zUd+SuuHnA/FpdCOANvnHhWsNmdZfW/DnRjVuw8/DCObE09 g==;
X-CSE-ConnectionGUID: ebEvSeVbQk+rhNJ6W/47jA==
X-CSE-MsgGUID: OO2hdVvaTsKTE5l30CWR8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6865072"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6865072"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:28:06 -0800
X-CSE-ConnectionGUID: YmZzOl+aQWasupoFINDvkw==
X-CSE-MsgGUID: MCYaH7U5SaaJvV/sNgSL6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18981172"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.119])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:28:04 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, Kunal Joshi
 <kunal1.joshi@intel.com>, Suraj Kandpal <suraj.kandpal@intel.com>, Swati
 Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t 3/5] tests/intel/kms_mst: Fit modes with primary
 planes attached
In-Reply-To: <20261218164323.1371258-4-markyacoub@google.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261218164323.1371258-1-markyacoub@google.com>
 <20261218164323.1371258-4-markyacoub@google.com>
Date: Mon, 21 Dec 2026 11:28:01 +0200
Message-ID: <c95013df062a8ea33549e1d2f4ccc8635c108291@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Mark Yacoub <markyacoub@google.com> wrote:
> run_mst_subset_and_verify() calls igt_fit_modes_in_bw() before any
> primary plane framebuffer is attached. Drivers such as amdgpu reject
> an active CRTC with no primary plane with -EINVAL, and drivers such as
> msm DPU omit plane fetch bandwidth when no primary plane is attached.
>
> Attach a single XRGB8888 linear framebuffer sized to the max mode
> dimensions across active outputs to each primary plane during the
> TEST_ONLY mode-fitting probe, then detach and remove it before
> creating the per-output framebuffers.
>
> Cc: Kunal Joshi <kunal1.joshi@intel.com>
> Cc: Suraj Kandpal <suraj.kandpal@intel.com>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Signed-off-by: Mark Yacoub <markyacoub@google.com>
> ---
>  tests/intel/kms_mst.c | 42 +++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 41 insertions(+), 1 deletion(-)
>
> diff --git a/tests/intel/kms_mst.c b/tests/intel/kms_mst.c
> index 8b04cd3cf..fcbbe1238 100644
> --- a/tests/intel/kms_mst.c
> +++ b/tests/intel/kms_mst.c
> @@ -155,6 +155,46 @@ static void create_fbs_for_outputs(int drm_fd, igt_output_t **outputs,
>  	}
>  }
>  
> +/*
> + * Fit modes with primary planes attached: some drivers reject an enabled CRTC
> + * without a primary plane, or skip plane bandwidth in the TEST_ONLY probe.
> + */
> +static bool fit_modes_with_primary_fb(igt_display_t *display,
> +				      igt_output_t **outputs, int num_outputs)
> +{
> +	igt_plane_t *primaries[MAX_MST_OUTPUT];
> +	uint16_t width = 0, height = 0;
> +	drmModeModeInfo *mode;
> +	struct igt_fb fb;
> +	bool fitted;
> +	int i;
> +
> +	for (i = 0; i < num_outputs; i++) {

for_each_output(), or one of the variants? Ditto everywhere.

There's been lot of commits in the past to move to the iterators to
remove error prone boilerplate.

> +		primaries[i] = igt_output_get_plane_type(outputs[i],
> +							 DRM_PLANE_TYPE_PRIMARY);
> +		for_each_connector_mode(outputs[i], mode) {
> +			width = max(width, mode->hdisplay);
> +			height = max(height, mode->vdisplay);
> +		}
> +	}
> +	if (!width || !height)
> +		return false;
> +
> +	/* Only used in TEST_ONLY commits, so its contents do not matter. */
> +	igt_create_fb(display->drm_fd, width, height, DRM_FORMAT_XRGB8888,
> +		      DRM_FORMAT_MOD_LINEAR, &fb);
> +	for (i = 0; i < num_outputs; i++)
> +		igt_plane_set_fb(primaries[i], &fb);
> +
> +	fitted = igt_fit_modes_in_bw(display);
> +
> +	for (i = 0; i < num_outputs; i++)
> +		igt_plane_set_fb(primaries[i], NULL);
> +	igt_remove_fb(display->drm_fd, &fb);
> +
> +	return fitted;
> +}
> +
>  static void run_mst_subset_and_verify(igt_display_t *display,
>  				      igt_output_t **active_outputs,
>  				      int num_active,
> @@ -183,7 +223,7 @@ static void run_mst_subset_and_verify(igt_display_t *display,
>  
>  	select_non_joiner_modes(drm_fd, active_outputs, num_active);
>  
> -	igt_require_f(igt_fit_modes_in_bw(display),
> +	igt_require_f(fit_modes_with_primary_fb(display, active_outputs, num_active),
>  		      "Unable to fit modes in bw\n");
>  
>  	create_fbs_for_outputs(drm_fd, active_outputs, num_active, fbs);

-- 
Jani Nikula, Intel
