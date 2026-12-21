Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4650606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 09:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i4iY4nYv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AB5810EED9;
	Mon, 21 Dec 2026 09:14:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6E6510E088
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 09:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797844381; x=1829380381;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=LxWX05fF+6/knQSEDVIr+7PD9gG4jV+sQpGDPX9dUTs=;
 b=i4iY4nYv2edI281EP5ykkdL8mA0qjPic8Rny3O8kJVSgrPbXNdc+TKrY
 Y/AidMe/Bh/AS3z6JfsU1/QlSzkqzKOxCP1Pou7IXcT50N9HcubYDRZZn
 Aa99oB7ZBmGIyIURvtEahBZi6Ki04x6EvRYv8m4d+0BTeNb4IsTir1B2n
 4lhXzQiOM4D+EHTZWBBN/sxMaZ/5IhFZZte162T+o/ZtXsiqtMxSP0GNo
 C6kfDo+5xQBe21s68fOYpU+tYr/YMfbOC9Mk1Z7PqlxG+uuBdvjL4drRS
 dQZuHmDXPHRbQbDtnyhqCGbctdOmYgerOiJmWTG2WsXU6CjZX60MzJXjB Q==;
X-CSE-ConnectionGUID: FZO7BTbQQvyL60415i/Xvg==
X-CSE-MsgGUID: U7JtofURSnSTP63KArG1jA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6929895"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6929895"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:13:01 -0800
X-CSE-ConnectionGUID: BL1BtAIrSXqFtFOzHEvtIA==
X-CSE-MsgGUID: aCbOE0LcQZauIzo4z77rXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18928410"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.119])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:12:59 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, Karthik B S
 <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t 1/5] lib/igt_kms: Keep fitting modes on -E2BIG and
 -ENAVAIL
In-Reply-To: <20261218164323.1371258-2-markyacoub@google.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261218164323.1371258-1-markyacoub@google.com>
 <20261218164323.1371258-2-markyacoub@google.com>
Date: Mon, 21 Dec 2026 11:12:56 +0200
Message-ID: <bfaa1556bedcfedf19120f43fa1ca274d9788cfb@intel.com>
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
> Qualcomm msm DPU returns -E2BIG from atomic_check when a mode exceeds
> bandwidth, core clock, linewidth, or layer-mixer limits, and -ENAVAIL
> when simultaneous wide modes exhaust hardware blocks in
> dpu_rm_reserve(). Because __override_all_active_output_modes_to_fit_bw()
> only retries on -ENOSPC and -EINVAL, it stops on the first -E2BIG or
> -ENAVAIL without trying lower modes.
>
> Treat -E2BIG and -ENAVAIL like -ENOSPC and -EINVAL in the mode-fitting
> loop so igt_fit_modes_in_bw() continues stepping down to lower modes.

What the heck is the driver doing returning "No XENIX semaphores
available" to userspace?!?

Could the driver be fixed before userspace code relying on silly errno
values propagates?

BR,
Jani.


>
> Cc: Karthik B S <karthik.b.s@intel.com>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Signed-off-by: Mark Yacoub <markyacoub@google.com>
> ---
>  lib/igt_kms.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/lib/igt_kms.c b/lib/igt_kms.c
> index 6c843d823..30ef9f9ff 100644
> --- a/lib/igt_kms.c
> +++ b/lib/igt_kms.c
> @@ -5604,7 +5604,13 @@ bool __override_all_active_output_modes_to_fit_bw(igt_display_t *display,
>  
>  		if (!ret)
>  			return true;
> -		else if (ret != -ENOSPC && ret != -EINVAL)
> +#ifdef ENAVAIL
> +		/* msm DPU: no free HW blocks; ENAVAIL is Linux-only */
> +		if (ret == -ENAVAIL)
> +			continue;
> +#endif
> +		/* msm DPU: -E2BIG for clock/bw/width */
> +		if (ret != -ENOSPC && ret != -EINVAL && ret != -E2BIG)
>  			return false;
>  	}

-- 
Jani Nikula, Intel
