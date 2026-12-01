Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F15606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 17:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BzgZ53dT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BF3E10FB0E;
	Tue,  1 Dec 2026 17:03:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28DAF10FB0A
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 17:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796144567; x=1827680567;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=WQVlHUZy/VUbTQ1x7D+ZuCyUmB8OZniE0MW06JJNINU=;
 b=BzgZ53dTwk5YQOKzRRRvnbLASd5fLq8ov7jA5pdO+ykEcmsduSnrvZC3
 m0yxCJ2dTjs3sSOC1CjrrFSsnm4UlMt7QSCqCVmL+ka3opACFpyxOp9Hm
 fl85vk+/ZWatTs92mGj/i/FpK4Wsdu2s6OWhAwLMTzO+aNSb/ENoRW6Wo
 1+SjBxhxbGQ7PUTtbE7MrPVp/7WjKgJxTCd5S2G4x2nHXFYkz5VmJ21sP
 ZpW5acN86GcRsqq+JoGJzFd73HlNJ0j3Zz4h4lEW/v9hI+43+ThfxY7gn
 S0tAChA3B7C52HozlXxj5pm/clFC1jONcJAKs+MnU9Gka5b72lYhF7SNA g==;
X-CSE-ConnectionGUID: BHqgpwuNRVWLnqguSdJiHg==
X-CSE-MsgGUID: b/sF3kSKTSOKGDmz8IdA2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4938612"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4938612"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:02:45 -0800
X-CSE-ConnectionGUID: mIk+Ws9WRtKyJPjjEqPW9A==
X-CSE-MsgGUID: 8jyTYPVKRYi3q+iEhVjmJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13581333"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:02:44 -0800
Date: Tue, 1 Dec 2026 18:02:41 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Roy <rongh7426@gmail.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 2/2] tests/kms_bw: Skip when pipe CRCs aren't
 supported
Message-ID: <gh3avfq5g3pz66vgmdof7q7o3ngfbletaco7utitfo2l2zxm5q@33kic2igrryq>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Roy <rongh7426@gmail.com>, igt-dev@lists.freedesktop.org
References: <20261126162433.665660-1-rongh7426@gmail.com>
 <20261126162433.665660-2-rongh7426@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126162433.665660-2-rongh7426@gmail.com>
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

Hi Roy,
On 2026-11-27 at 00:24:33 +0800, Roy wrote:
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
> This change and its description were written with the help of an AI
> coding assistant (Claude); the test runs above were done on real
> hardware.
> 
> Signed-off-by: Roy <rongh7426@gmail.com>

Please address my comments, add full name and resend,
after that this series is ready for merge.

Regards,
Kamil

> ---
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
