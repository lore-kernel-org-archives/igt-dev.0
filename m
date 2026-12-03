Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD69606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 16:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BXlBpj6Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31C5810E781;
	Thu,  3 Dec 2026 16:20:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 419B210E781
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 16:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796314774; x=1827850774;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=MEjn0V+c4lQQz717Jp7GvFYXOpXSNFQVobwAcfGkTE4=;
 b=BXlBpj6YaC+tiYiS92IF+799q5EZOJ0kt9pPWJ5OzSq2Sr6RQ2ucwOUQ
 jLWx/NskJ4a5tiI/Ny7h8mod/IYi0V2fH1E8lsoefuEj5NWtRJHhJTQzE
 0fCmt5WSce+hHihxJbUiNNlzu/956n83YriwisLyTnNKJPL4Pl+gk/7Dt
 20hTiRXNWwnAHjmjNIohhMUkP6BxWQ4OorlIZ9nOBQvJ1MFEhV6iboW83
 ihabo3gcitti5+jeyO6EeeDCp2ICLPTFkqCisnpfjxoKk53wuz6HKewcf
 Bd3Btwi7HOspXi87hBORJu+YjbgKimxcB4dgzf5exetpYVzKR9YTKBTuK w==;
X-CSE-ConnectionGUID: wxsm8827S6m7XLMKe1WErQ==
X-CSE-MsgGUID: dfhUHF1FTuGI0cekvwq2EQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5297887"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5297887"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 08:19:33 -0800
X-CSE-ConnectionGUID: oJmqV80+Q32fpvWcLRuwXA==
X-CSE-MsgGUID: FGkUuHDXT4CFCyzTBblAfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="15596469"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 08:19:32 -0800
Date: Thu, 3 Dec 2026 17:19:14 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: nishit.sharma@intel.com
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH] tests/intel/xe_exec_multi_queue: Limit driver debug logs
 in CI runs
Message-ID: <eb24f6orswu2f4sbqv6f6oiugrtjmtj4nvlo6rhi6yo52wnykp@vmpr3sr67z4j>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 nishit.sharma@intel.com, igt-dev@lists.freedesktop.org
References: <20261203053712.458944-1-nishit.sharma@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203053712.458944-1-nishit.sharma@intel.com>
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

Hi nishit.sharma,
On 2026-12-03 at 05:37:12 +0000, nishit.sharma@intel.com wrote:
> From: Nishit Sharma <nishit.sharma@intel.com>
> 
> The subtests involved migration generates a DRM_UT_DRIVER debug
> message for each migrated chunk, exceeding the CI runner's log-size
> limit on large-VRAM devices.
> 
> Signed-off-by: Nishit Sharma <nishit.sharma@intel.com>
> ---
>  tests/intel/xe_exec_multi_queue.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/tests/intel/xe_exec_multi_queue.c b/tests/intel/xe_exec_multi_queue.c
> index b9f72968b..a34a23e4d 100644
> --- a/tests/intel/xe_exec_multi_queue.c
> +++ b/tests/intel/xe_exec_multi_queue.c
> @@ -14,6 +14,7 @@
>  #include "igt.h"
>  #include "xe_drm.h"
>  #include "igt_core.h"
> +#include "igt_sysfs.h"
>  #include "lib/igt_syncobj.h"
>  
>  #include "xe/xe_ioctl.h"
> @@ -1106,10 +1107,23 @@ int igt_main()
>  		{ NULL },
>  	};
>  	int fd, gt, class;
> +	int dir;
>  
>  	igt_fixture() {
>  		fd = drm_open_driver(DRIVER_XE);
>  		igt_require(xe_has_multi_queue_engine(fd));
> +
> +		dir = igt_sysfs_drm_module_params_open();
> +		if (dir >= 0) {
> +			int debug_mask = igt_drm_debug_mask_get(dir);
> +			unsigned int bit_to_clear = DRM_UT_DRIVER;
> +
> +			close(dir);
> +			if (debug_mask > 0 && (debug_mask & bit_to_clear)) {
> +				igt_install_exit_handler(igt_drm_debug_mask_reset_exit_handler);
> +				update_debug_mask_if_ci(debug_mask & ~bit_to_clear);
> +			}
> +		}
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

>  	}
>  
>  	igt_subtest_f("sanity")
> -- 
> 2.43.0
> 
