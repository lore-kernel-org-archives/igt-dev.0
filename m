Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019D0606A322
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 14:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=li5apvrG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA6B211227A;
	Wed,  2 Dec 2026 14:53:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F466112255
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 14:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223139; x=1827759139;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=1PHIPdZ20AtGj3AlbyRZWUpddGwdqnofPPFfHrt647I=;
 b=li5apvrG7Sg840Z+UDpXVBPOKJH9Ii5Lk3mC58uyzgHx/nObtN7abDAV
 Yh5H805BZVDehEuD6dPCiJ/COGLMRavmWyQHbFyTv0tkZ54uBuc8Fyaiw
 Z+AnrUsC1WLcoRgH4kUZHrUXYlPXjNu3r1z1FnQqDGzUVGP3ROKJD6aHV
 QOEgJFeiRAEJy+Sv/u4X7FHP2emiUcBBWtH9WS9SlYp8/Hx4REqwxMlj5
 UyRK0NDX78a3FVM5OzJqpX7map8lK9sT59jV8fBenYzQD0vHJXbMmMoai
 XTnalQbaQDL7eXuykb9zEAPoaaKJmQBDeRY4HvqY9/XM5JRMYzvA4I7CV g==;
X-CSE-ConnectionGUID: 4CCLaun3Sz2wo67FYTrjIg==
X-CSE-MsgGUID: zHrs4bMdSN2t3ASWA2MZ0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5035700"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5035700"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:52:19 -0800
X-CSE-ConnectionGUID: Aa3q9erER4KlzZHz3w6wiA==
X-CSE-MsgGUID: VWAhyOgqQnqt3AFjsggUsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15300687"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:52:18 -0800
Date: Wed, 2 Dec 2026 15:52:15 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Avandhica S R <avandhica.s.r@intel.com>
Cc: igt-dev@lists.freedesktop.org, sowmiya.s@intel.com
Subject: Re: [PATCH i-g-t v3 1/3] tests/kms_plane_multiple: Fix plane count
 and shuffle bugs
Message-ID: <h2ga64c6p5udcjvgn6xl3xssqic4ybv25w5trppz2fzay2e2qr@mjw2xy72wruy>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Avandhica S R <avandhica.s.r@intel.com>, igt-dev@lists.freedesktop.org,
 sowmiya.s@intel.com
References: <20261127051010.937287-1-avandhica.s.r@intel.com>
 <20261127051010.937287-2-avandhica.s.r@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127051010.937287-2-avandhica.s.r@intel.com>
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
On 2026-11-27 at 10:40:08 +0530, Avandhica S R wrote:
> Use the CRTC's actual plane count for memory allocations,
> fixed the shuffle randomization range and used try_commit
> instead of commit for unsupported plane combinations so
> that the test skips rather than asserting.

Please split it even more, one topic fixed per patch,
my first impression was that this patch 'shuffled bugs'...

This is not review, few nits spotted, see below.

> 
> v2:
> - separate fix and feature patch (kamil)
> 
> v3:
> - keep fix for plane count and shuffle range as one separate
> patch (kamil)
> - use prefix for test in subject (kamil)
> 
> Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
> ---
>  tests/kms_plane_multiple.c | 55 +++++++++++++++++++-------------------
>  1 file changed, 28 insertions(+), 27 deletions(-)
> 
> diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
> index 0d338eeb5..1d53eba92 100644
> --- a/tests/kms_plane_multiple.c
> +++ b/tests/kms_plane_multiple.c
> @@ -105,19 +105,19 @@ struct {
>  /*
>   * Common code across all tests, acting on data_t
>   */
> -static void test_init(data_t *data, igt_crtc_t *crtc, int n_planes)
> +static void test_init(data_t *data, igt_crtc_t *crtc)
>  {
>  	data->pipe_crc1 = igt_crtc_crc_new(crtc,
>  					   IGT_PIPE_CRC_SOURCE_AUTO);
>  
> -	data->plane1 = calloc(n_planes, sizeof(*data->plane1));
> +	data->plane1 = calloc(crtc->n_planes, sizeof(*data->plane1));
>  	igt_assert_f(data->plane1 != NULL, "Failed to allocate memory for planes\n");
>  
> -	data->fb1 = calloc(n_planes, sizeof(struct igt_fb));
> +	data->fb1 = calloc(crtc->n_planes, sizeof(struct igt_fb));
>  	igt_assert_f(data->fb1 != NULL, "Failed to allocate memory for FBs\n");
>  }
>  
> -static void test_fini(data_t *data, igt_output_t *output, int n_planes)
> +static void test_fini(data_t *data, igt_output_t *output)
>  {
>  	/* reset the constraint on the pipe */
>  	igt_output_set_crtc(output, NULL);
> @@ -212,7 +212,7 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_t *color,
>  	int *y;
>  	int *size;
>  	int i;
> -	int* suffle;
> +	int *suffle;

Style fixes should go in separate patch.

>  
>  	igt_output_set_crtc(output,
>  			    crtc);
> @@ -242,13 +242,13 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_t *color,
>  		int n, m;
>  		int a, b;
>  
> -		n = rand() % (crtc->n_planes-1);
> -		m = rand() % (crtc->n_planes-1);
> +		n = rand() % (crtc->n_planes);
> +		m = rand() % (crtc->n_planes);
>  
>  		/*
>  		 * keep primary plane at its place for test's sake.
>  		 */
> -		if(n == primary->index || m == primary->index)
> +		if (n == primary->index || m == primary->index)
>  			continue;
>  
>  		a = suffle[n];
> @@ -306,10 +306,10 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_t *color,
>  	create_fb_for_mode_position(data, output, mode, color, x, y,
>  				    size, size, modifier, max_planes, &fb[primary->index]);
>  	igt_plane_set_fb(plane[primary->index], &fb[primary->index]);
> -	free((void*)x);
> -	free((void*)y);
> -	free((void*)size);
> -	free((void*)suffle);
> +	free((void *)x);
> +	free((void *)y);
> +	free((void *)size);
> +	free((void *)suffle);
>  }
>  
>  /*
> @@ -331,7 +331,7 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
>  	color_t blue  = { 0.0f, 0.0f, 1.0f };
>  	igt_crc_t crc;
>  	igt_plane_t *plane;
> -	int i;
> +	int i, ret;
>  	int err, c = 0;
>  	int iterations = max(1, opt.iterations);
>  	bool loop_forever;
> @@ -349,7 +349,7 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
>  			iterations, iterations > 1 ? "iterations" : "iteration");
>  	}
>  
> -	test_init(data, crtc, n_planes);
> +	test_init(data, crtc);
>  
>  	get_reference_crc(data, output,
>  			  crtc,
> @@ -370,7 +370,7 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
>  		igt_output_set_crtc(output, NULL);
>  		igt_display_commit2(&data->display, COMMIT_ATOMIC);
>  
> -		for (int x = 0; x < c; x++)
> +		for (int x = 0; x < crtc->n_planes; x++)

Here I am not sure if this is proper, test specifically count 'c'
so this change is imho strange, but I am not KMS dev so can be
wrong here.

>  			igt_remove_fb(data->drm_fd, &data->fb1[x]);
>  	} while (!err && c < n_planes);
>  
> @@ -388,7 +388,8 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
>  		prepare_planes(data, crtc, &blue,
>  			       data->plane1, modifier, c, output, data->fb1);
>  
> -		igt_display_commit2(&data->display, COMMIT_ATOMIC);
> +		ret = igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
> +		igt_skip_on(ret != 0);
>  		igt_pipe_crc_start(data->pipe_crc1);
>  
>  		igt_pipe_crc_get_current(data->display.drm_fd, data->pipe_crc1, &crc);
> @@ -402,13 +403,12 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
>  		igt_output_set_crtc(output, NULL);
>  		igt_display_commit2(&data->display, COMMIT_ATOMIC);
>  
> -		for (int x = 0; x < c; x++)
> +		for (int x = 0; x < crtc->n_planes; x++)

Same here.

>  			igt_remove_fb(data->drm_fd, &data->fb1[x]);
>  
>  		i++;
>  	}
> -
> -	test_fini(data, output, n_planes);
> +	test_fini(data, output);
>  }
>  
>  static void
> @@ -430,23 +430,23 @@ test_plane_position(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
>  }
>  
>  static void test_init_2_display(data_t *data, igt_crtc_t *crtc1,
> -				igt_crtc_t *crtc2, int n_planes)
> +				igt_crtc_t *crtc2)
>  {

This change, dropping n_planes in favour of using crtc's should
go in separate patch.

>  	data->pipe_crc1 = igt_crtc_crc_new(crtc1,
>  					   IGT_PIPE_CRC_SOURCE_AUTO);
>  	data->pipe_crc2 = igt_crtc_crc_new(crtc2,
>  					   IGT_PIPE_CRC_SOURCE_AUTO);
>  
> -	data->plane1 = calloc(n_planes, sizeof(*data->plane1));
> +	data->plane1 = calloc(crtc1->n_planes, sizeof(*data->plane1));
>  	igt_assert_f(data->plane1 != NULL, "Failed to allocate memory for planes\n");
>  
> -	data->plane2 = calloc(n_planes, sizeof(*data->plane2));
> +	data->plane2 = calloc(crtc2->n_planes, sizeof(*data->plane2));
>  	igt_assert_f(data->plane2 != NULL, "Failed to allocate memory for planes\n");
>  
> -	data->fb1 = calloc(n_planes, sizeof(struct igt_fb));
> +	data->fb1 = calloc(crtc1->n_planes, sizeof(struct igt_fb));
>  	igt_assert_f(data->fb1 != NULL, "Failed to allocate memory for FBs\n");
>  
> -	data->fb2 = calloc(n_planes, sizeof(struct igt_fb));
> +	data->fb2 = calloc(crtc2->n_planes, sizeof(struct igt_fb));
>  	igt_assert_f(data->fb2 != NULL, "Failed to allocate memory for FBs\n");
>  }
>  
> @@ -480,7 +480,7 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
>  {
>  	color_t blue  = { 0.0f, 0.0f, 1.0f };
>  	igt_crc_t crc1, crc2;
> -	int n_planes;
> +	int n_planes, ret;
>  
>  	n_planes = min(crtc1->n_planes, crtc2->n_planes);
>  	if (!opt.all_planes)
> @@ -494,7 +494,7 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
>  	 */
>  
>  	test_init_2_display(data, crtc1,
> -			    crtc2, n_planes);
> +			    crtc2);
>  	get_reference_crc(data, output1,
>  			  crtc1,
>  			  data->pipe_crc1, &blue,
> @@ -511,7 +511,8 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
>  		       data->plane2,
>  		       modifier, 2, output2, data->fb2);
>  
> -	igt_display_commit2(&data->display, COMMIT_ATOMIC);
> +	ret = igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
> +	igt_skip_on(ret != 0);

This one looks like a change in behaviour, not a fix?



Regards,
Kamil

>  	igt_pipe_crc_start(data->pipe_crc1);
>  	igt_pipe_crc_start(data->pipe_crc2);
>  
> -- 
> 2.53.0
> 
