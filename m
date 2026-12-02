Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67340606A322
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 13:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m70u2vfN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 196D31121A9;
	Wed,  2 Dec 2026 13:24:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5661A10E41D
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 13:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796217820; x=1827753820;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=/shKEARFxmsQrI/qP1Tb7NLqB2j0oGL4a/GOtRySmu4=;
 b=m70u2vfN4G7mHgNeTtfC6e+GEipOo/L09ILfD9mDrjgfh8xRTyGns4Jz
 uTQ01uH38cVsm5k/ytqQiy8tirRwTudtzNuBju6uEanMy3PGa9IJ9+N7s
 O/ipodJBXHEvAhN6TDPbqUtCOQ/sKH6gn9tO+FO23dd5Zb4abiO11ONa8
 v10sxyehhoQLkgXWGmhSWD1Ebmg0EzBWs4iA1eEvuBP2c7qywCriKO2+X
 r4T4IhyRgheyj6fa8uVYFXHdjDnoowMGVW351kBzRFeEzUIxqCZwXsrbB
 6hzhCUIDqajTnYmXdXHcDxW6NkRtB3ohej0/HBVtWrWboiVRtoBNnNeKi g==;
X-CSE-ConnectionGUID: IyGKDOvjRkKsZThEiwgS6A==
X-CSE-MsgGUID: kjQd6CMQS4ueDUNu2zWz8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5054313"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5054313"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:23:40 -0800
X-CSE-ConnectionGUID: 1vLYd5wzS1GJ3SirNs9Nqg==
X-CSE-MsgGUID: ds1adafWSJuxBz/RIXUT8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13503558"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:23:39 -0800
Date: Wed, 2 Dec 2026 14:23:17 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: igt-dev@lists.freedesktop.org, Swati Sharma <swati2.sharma@intel.com>, 
 Karthik B S <karthik.b.s@intel.com>
Subject: Re: [PATCH i-g-t v2 2/2] tests/kms_bw: Skip when pipe CRCs aren't
 supported
Message-ID: <yjjwrhwl6pw4xqqkfshszcqxyn55xi7vrs3xzxvyamrwuuonvg@dae2ljfgobm2>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Lin Tzu Yang <rongh7426@gmail.com>, igt-dev@lists.freedesktop.org, 
 Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>
References: <20261202101647.945186-1-rongh7426@gmail.com>
 <20261202101647.945186-2-rongh7426@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202101647.945186-2-rongh7426@gmail.com>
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
On 2026-12-02 at 18:16:47 +0800, Lin Tzu Yang wrote:
> Every subtest collects pipe CRCs, but the test never checks that the
> driver supports them. On a driver without CRC support each subtest that
> gets past the mode checks fails in pipe_crc_new() instead of skipping.
> On a Raspberry Pi 5 (vc4) that is 32 failures:
> 
>   (kms_bw) igt_pipe_crc-CRITICAL: Failed assertion: pipe_crc->ctl_fd != -1
>   (kms_bw) igt_pipe_crc-CRITICAL: Last errno: 2, No such file or directory
>   Subtest linear-tiling-1-displays-target-1920x1080p: FAIL
> 
> Add igt_require_pipe_crc() to the fixture, as other CRC-based tests do.
> 
> Tested on a Raspberry Pi 5 (Raspberry Pi OS kernel 6.18.39): 32 fail and
> 96 skip before, all 128 subtests skip after with "crtc-0/crc/control"
> missing.
> 
> Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>

Applied both, thanks!

btw no need for test as it was already tested by series
https://patchwork.freedesktop.org/series/179773/


Regards,
Kamil

> ---
> v2:
> - Move the note about AI use below the --- line, and use my full name
>   in the author and Signed-off-by (Kamil).
> - Add Kamil's Reviewed-by.
> 
> This change was written with the help of an AI coding assistant
> (Claude); the test runs were done on real hardware.
> 
>  tests/kms_bw.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/tests/kms_bw.c b/tests/kms_bw.c
> index 10bb520..a56b4ee 100644
> --- a/tests/kms_bw.c
> +++ b/tests/kms_bw.c
> @@ -336,6 +336,7 @@ int igt_main()
>  		igt_display_require(&data.display, data.fd);
>  		igt_require(data.display.is_atomic);
>  		igt_display_require_output(&data.display);
> +		igt_require_pipe_crc(data.fd);
>  
>  	}
>  
> -- 
> 2.51.1.windows.1
> 
