Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C45606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 09:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nr+zb8ue
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B03CC113504;
	Fri, 18 Dec 2026 09:35:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A5A5113504
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797586451; x=1829122451;
 h=date:from:to:subject:message-id:references:mime-version:
 in-reply-to; bh=KTHwiMQiQft+rgN91NgIqQ5hprh3tnmNVHPaVWEaCX4=;
 b=Nr+zb8ue8lM8U66eM817nrZdxYGXrfVuxraGwt8JpvQ+t1L6SuB6XVbP
 oo0zWybyas9BysFneUAT9lGnLyO7JE11bA6cKZeM9thY42VhQQu+WYODp
 ppWD1g34q+6tXoDukPgKvrMt/TYchKMoig4yGmSzh8nGrbAgk/HOmJwRl
 HlffN83BseI+ey4RGibbV1LzEbBrwmbSC5it/LYbNTH/boFWOyMlmkcQc
 chdnMGv5W1DnDn3GuLlwkXM9HE41bqSoLCI5s1VAzGeqelnBOXmwoca8/
 1+0umjsOvfBvyiqSrUIQDrHYJ3Y1R2Im2jEoO4vz6S4D/TdH4q8nK7MDJ A==;
X-CSE-ConnectionGUID: t5NEvCCSQBqYYhTGEYcj+g==
X-CSE-MsgGUID: dEiufi45R2ybsKA7LRFo3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6757043"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6757043"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:34:11 -0800
X-CSE-ConnectionGUID: JzYiC3x7RbeXdajROc2dyw==
X-CSE-MsgGUID: WXIiMJVkSIaA3N8J0JGj9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17878950"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.102])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:34:04 -0800
Date: Fri, 18 Dec 2026 10:34:00 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: igt-dev@lists.freedesktop.org
Subject: Re: =?utf-8?Q?=E2=9C=97_Xe=2ECI=2EFULL=3A_failure_for_tests=2Fint?=
 =?utf-8?Q?el=2Fxe=5Fexec=5Fsystem=5Fallocator?= =?utf-8?Q?=3A?= Fix mem/file
 leakage in backed
Message-ID: <oens5ggdbve3ditvj4u4kdmlia47tzoggwyue5ba7um4jqj5k3@rgnfsqqpl2ov>
References: <20261216181712.1447858-2-zbigniew.kempczynski@intel.com>
 <179753393379.24092.5710901600719296509@4e37c511c3a2>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179753393379.24092.5710901600719296509@4e37c511c3a2>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 06:58:53PM +0000, Patchwork wrote:
>    Patch Details
> 
>    Series:  tests/intel/xe_exec_system_allocator: Fix mem/file leakage in     
>             backed                                                            
>    URL:     https://patchwork.freedesktop.org/series/181870/                  
>    State:   failure                                                           
>    Details: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16343/index.html  
> 
>         CI Bug Log - changes from XEIGT_9248_FULL -> XEIGTPW_16343_FULL
> 
> Summary
> 
>    FAILURE
> 
>    Serious unknown changes coming with XEIGTPW_16343_FULL absolutely need to
>    be
>    verified manually.
> 
>    If you think the reported changes have nothing to do with the changes
>    introduced in XEIGTPW_16343_FULL, please notify your bug team
>    (I915-ci-infra@lists.freedesktop.org) to allow them
>    to document this new failure mode, which will reduce false positives in
>    CI.
> 
> Participating hosts (0 -> 3)
> 
>    Additional (3): shard-bmg shard-ptl shard-lnl
> 
> Possible new issues
> 
>    Here are the unknown changes that may have been introduced in
>    XEIGTPW_16343_FULL:
> 
>   IGT changes
> 
>     Possible regressions
> 
>      * igt@kms_multipipe_modeset@basic-max-pipe-crc-check:
>           * shard-bmg: NOTRUN -> SKIP
>           * shard-ptl: NOTRUN -> SKIP
>           * shard-lnl: NOTRUN -> SKIP

Change is not related to the above skip.

--
Zbigniew

> 
>     Suppressed
> 
>    The following results come from untrusted machines, tests, or statuses.
>    They do not affect the overall result.
> 
>      * {igt@kms_multipipe_modeset@connected-outputs-crc-check}:
>           * shard-ptl: NOTRUN -> SKIP
>           * shard-lnl: NOTRUN -> SKIP
> 
> Known issues
> 
>    Here are the changes found in XEIGTPW_16343_FULL that come from known
>    issues:
> 
>   IGT changes
> 
>     Issues hit
> 
>      * igt@intel_hwmon@hwmon-read:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1125 / Intel XE#7312) +1
>             other test skip
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7225) +1 other test skip
>      * igt@intel_hwmon@hwmon-write:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#9904)
>      * igt@kms_3d@basic:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6011)
>      * igt@kms_addfb_basic@addfb25-y-tiled-small-legacy:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5765)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1466)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2233)
>      * igt@kms_addfb_basic@invalid-smem-bo-on-discrete:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#3157)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#3157)
>      * igt@kms_atomic_transition@plane-all-modeset-transition-fencing:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5947) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#3279) +1 other test skip
>      * igt@kms_atomic_transition@plane-all-modeset-transition-internal-panels:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2370)
>      * igt@kms_big_fb@4-tiled-16bpp-rotate-270:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5901) +19 other tests skip
>      * igt@kms_big_fb@4-tiled-32bpp-rotate-90:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2327) +22 other tests skip
>      * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-hflip-async-flip:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6925) +3 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#3658 / Intel XE#7360) +3
>             other tests skip
>      * igt@kms_big_fb@linear-32bpp-rotate-90:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1407) +27 other tests skip
>      * igt@kms_big_fb@linear-max-hw-stride-32bpp-rotate-180-hflip:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7059 / Intel XE#7085) +3
>             other tests skip
>      * igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-180-hflip:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7059 / Intel XE#7085) +2
>             other tests skip
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7085) +2 other tests skip
>      * igt@kms_big_fb@y-tiled-32bpp-rotate-0:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1124) +63 other tests skip
>      * igt@kms_big_fb@y-tiled-addfb:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2328 / Intel XE#7367) +1
>             other test skip
>      * igt@kms_big_fb@y-tiled-addfb-size-offset-overflow:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5851) +2 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1477 / Intel XE#7361) +1
>             other test skip
>      * igt@kms_big_fb@y-tiled-addfb-size-overflow:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5855) +2 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1428 / Intel XE#7387) +1
>             other test skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#610 / Intel XE#7387) +1 other
>             test skip
>      * igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-180:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1124) +56 other tests skip
>      * igt@kms_big_fb@yf-tiled-64bpp-rotate-180:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5808) +88 other tests skip
>      * igt@kms_big_fb@yf-tiled-addfb:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5850) +2 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1467 / Intel XE#7367) +1
>             other test skip
>      * igt@kms_big_fb@yf-tiled-addfb-size-offset-overflow:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#607 / Intel XE#7361) +1 other
>             test skip
>      * igt@kms_bw@connected-linear-tiling-3-displays-target-2160x1440p:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7679) +7 other tests skip
>      * igt@kms_bw@connected-linear-tiling-3-displays-target-2560x1440p:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7679) +7 other tests skip
>      * igt@kms_bw@connected-linear-tiling-4-displays-target-2160x1440p:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7679) +11 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8365) +7 other tests skip
>      * igt@kms_bw@linear-tiling-1-displays-target-1920x1080p:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#367) +12 other tests skip
>      * igt@kms_bw@linear-tiling-2-displays-target-2560x1440p:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#367) +10 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#367) +7 other tests skip
>      * igt@kms_ccs@bad-pixel-format-4-tiled-mtl-rc-ccs-cc:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5822) +94 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2887) +89 other tests skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs@pipe-c-edp-1:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5823 / Intel XE#6918) +29
>             other tests skip
>      * igt@kms_ccs@crc-primary-basic-4-tiled-bmg-ccs@pipe-c-edp-1:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2669 / Intel XE#7389) +19
>             other tests skip
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs@pipe-a-edp-1:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2669 / Intel XE#3433 / Intel
>             XE#7389) +3 other tests skip
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs@pipe-c-dp-2:
> 
>           * shard-bmg: NOTRUN -> DMESG-WARN (Intel XE#9906) +99 other tests
>             dmesg-warn
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-mc-ccs:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#3432) +9 other tests skip
>      * igt@kms_ccs@crc-primary-suspend-yf-tiled-ccs:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#3432) +10 other tests skip
>      * igt@kms_ccs@random-ccs-data-4-tiled-dg2-rc-ccs:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2887) +82 other tests skip
>      * igt@kms_ccs@random-ccs-data-4-tiled-lnl-ccs@pipe-c-dp-1:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2652) +53 other tests skip
>      * igt@kms_cdclk@mode-rejected-max-dotclock:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9311)
>      * igt@kms_cdclk@mode-transition:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9205) +4 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9204 / Intel XE#9205) +1
>             other test skip
>      * igt@kms_cdclk@mode-transition-all-outputs:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2724 / Intel XE#7449) +2
>             other tests skip
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7008)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7008)
>      * igt@kms_cdclk@mode-transition@pipe-b-edp-1:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9205) +1 other test skip
>      * igt@kms_cdclk@plane-scaling:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9204 / Intel XE#9219) +1
>             other test skip
>      * igt@kms_cdclk@plane-scaling@pipe-b-edp-1:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9219) +4 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9219) +1 other test skip
>      * igt@kms_chamelium_audio@dp-audio-after-suspend:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2252) +1 other test skip
>      * igt@kms_chamelium_color@ctm-0-25:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2325 / Intel XE#7358) +9
>             other tests skip
>      * igt@kms_chamelium_color@ctm-blue-to-red:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5824) +9 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#306 / Intel XE#7358) +10
>             other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-lut1d:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7358) +20 other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8391) +19 other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-lut1d-lut1d:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7358) +19 other tests skip
>      * igt@kms_chamelium_edid@dp-edid-change-during-hibernate:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2252) +42 other tests skip
>      * igt@kms_chamelium_edid@hdmi-edid-change-during-suspend:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#2252) +44 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#373) +46 other tests skip
>      * igt@kms_chamelium_hpd@dp-hpd-after-runtime-suspend-d3hot:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9671) +1 other test skip
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9671) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9671) +1 other test skip
>      * igt@kms_chamelium_sharpness_filter@filter-basic:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6507 / Intel XE#7358)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6507)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6507 / Intel XE#7358)
>      * igt@kms_color_pipeline@plane-ctm3x4@pipe-a-plane-3:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6969) +76 other tests skip
>      * igt@kms_color_pipeline@plane-lut1d-ctm3x4@pipe-a-plane-4:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6969) +55 other tests skip
>      * igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-a-plane-3:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6969) +74 other tests skip
>      * igt@kms_color_pipeline@plane-lut3d-green-only:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6969 / Intel XE#7006) +1
>             other test skip
>      * igt@kms_color_pipeline@plane-lut3d-green-only@pipe-d-plane-4:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6969 / Intel XE#7006) +1
>             other test skip
>      * igt@kms_content_protection@atomic-dpms-hdcp14:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#3304 / Intel XE#7374)
>      * igt@kms_content_protection@atomic-dpms-hdcp14@pipe-a-dp-1:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#3304)
>      * igt@kms_content_protection@content-type-change:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7642) +3 other tests skip
>      * igt@kms_content_protection@dp-mst-lic-type-1:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2390 / Intel XE#6974) +2
>             other tests skip
>      * igt@kms_content_protection@dp-mst-type-0:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5832 / Intel XE#6974) +3
>             other tests skip
>      * igt@kms_content_protection@dp-mst-type-0-hdcp14:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6974) +3 other tests skip
>      * igt@kms_content_protection@dp-mst-type-0-suspend-resume:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6974) +3 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6974) +3 other tests skip
>      * igt@kms_content_protection@dp-mst-type-1:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#307 / Intel XE#6974) +3 other
>             tests skip
>      * igt@kms_content_protection@legacy:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#1178 / Intel XE#3304 / Intel
>             XE#7374) +17 other tests fail
>      * igt@kms_content_protection@lic-type-0:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7642) +14 other tests skip
>      * igt@kms_content_protection@mei-interface:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5845)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1468 / Intel XE#7396)
>      * igt@kms_content_protection@suspend-resume:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7642) +14 other tests skip
>      * igt@kms_content_protection@uevent-hdcp14:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#6707 / Intel XE#7439) +3
>             other tests fail
>      * igt@kms_cursor_crc@cursor-offscreen-128x42:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2320) +25 other tests skip
>      * igt@kms_cursor_crc@cursor-onscreen-512x512:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5846) +8 other tests skip
>      * igt@kms_cursor_crc@cursor-rapid-movement-64x21:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5900) +26 other tests skip
>      * igt@kms_cursor_crc@cursor-sliding-512x512:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2321 / Intel XE#7355) +9
>             other tests skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2321 / Intel XE#7355) +8
>             other tests skip
>      * igt@kms_cursor_crc@cursor-sliding-64x21:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1424) +29 other tests skip
>      * igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#309 / Intel XE#7343) +28
>             other tests skip
>      * igt@kms_cursor_legacy@2x-nonblocking-modeset-vs-cursor-atomic:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5962) +18 other tests skip
>      * igt@kms_cursor_legacy@cursorb-vs-flipa-varying-size:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5962 / Intel XE#7343) +5
>             other tests skip
>      * igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6035) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#323 / Intel XE#6035) +2 other
>             tests skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2286 / Intel XE#6035) +1
>             other test skip
>      * igt@kms_dirtyfb@drrs-dirtyfb-ioctl:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5958)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1508)
>      * igt@kms_dirtyfb@fbc-dirtyfb-ioctl:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4210 / Intel XE#7467)
>      * igt@kms_dirtyfb@psr-dirtyfb-ioctl:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1508) +1 other test skip
>      * igt@kms_display_modes@extended-mode-basic:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#4302)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4302)
>      * igt@kms_dither@fb-8bpc-vs-panel-6bpc@pipe-a-hdmi-a-3:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1340 / Intel XE#7435)
>      * igt@kms_dp_link_training@non-uhbr-mst:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9536)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9536)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9536)
>      * igt@kms_dp_link_training@non-uhbr-mst-direct-train:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9532)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9532)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9532)
>      * igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9528)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9528)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9528)
>      * igt@kms_dp_link_training@non-uhbr-sst:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9530)
>      * igt@kms_dp_link_training@non-uhbr-sst-direct-train:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9534)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9534)
>      * igt@kms_dp_link_training@non-uhbr-sst-tbtalt-train:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9539)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9539)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9539)
>      * igt@kms_dp_link_training@uhbr-mst:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9533)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9533)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9533)
>      * igt@kms_dp_link_training@uhbr-mst-direct-train:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9527)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9527)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9527)
>      * igt@kms_dp_link_training@uhbr-mst-tbtalt-train:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9531)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9531)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9531)
>      * igt@kms_dp_link_training@uhbr-sst:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9535)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9535)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9535)
>      * igt@kms_dp_link_training@uhbr-sst-direct-train:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9529)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9529)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9529)
>      * igt@kms_dp_link_training@uhbr-sst-tbtalt-train:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9537)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9537)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9537)
>      * igt@kms_dp_linktrain_fallback@dp-fallback:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9009) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9009) +1 other test skip
>      * igt@kms_dp_linktrain_fallback@dsc-fallback:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7227)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4331 / Intel XE#7227)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4331 / Intel XE#7227)
>      * igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fallback:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9009)
>      * igt@kms_dsc@dsc-basic-bigjoiner:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8265) +21 other tests skip
>      * igt@kms_dsc@dsc-fractional-bpp:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5907) +21 other tests skip
>      * igt@kms_dsc@dsc-with-output-formats-bigjoiner:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8265) +23 other tests skip
>      * igt@kms_fbc_dirty_rect@fbc-dirty-rectangle-dirtyfb-tests:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4422 / Intel XE#7442) +1
>             other test skip
>      * igt@kms_fbc_dirty_rect@fbc-dirty-rectangle-out-visible-area:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4422 / Intel XE#7442) +2
>             other tests skip
>      * igt@kms_fbcon_fbt@fbc-suspend:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4156 / Intel XE#7425) +1
>             other test skip
>      * igt@kms_fbcon_fbt@psr-suspend:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8680) +1 other test skip
>      * igt@kms_feature_discovery@chamelium:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2372 / Intel XE#7359)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7359)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#701 / Intel XE#7359)
>      * igt@kms_feature_discovery@display-2x:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#702 / Intel XE#7344)
>      * igt@kms_feature_discovery@display-3x:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#703 / Intel XE#7448)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2373 / Intel XE#7448)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7448)
>      * igt@kms_feature_discovery@display-4x:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7344) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1138 / Intel XE#7344)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1138 / Intel XE#7344)
>      * igt@kms_feature_discovery@dp-mst:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#2375)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1137 / Intel XE#2375)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2375)
>      * igt@kms_feature_discovery@dsc:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8586) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8586) +1 other test skip
>      * igt@kms_feature_discovery@hdr:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9287) +1 other test skip
>      * igt@kms_feature_discovery@psr1:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2374 / Intel XE#6127)
>      * igt@kms_feature_discovery@psr2:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2374 / Intel XE#6128)
>      * igt@kms_flip@2x-flip-vs-rmfb-interruptible:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1421) +42 other tests skip
>      * igt@kms_flip@2x-flip-vs-suspend-interruptible:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#2316) +40 other tests skip
>      * igt@kms_flip@flip-vs-expired-vblank-interruptible@b-edp1:
> 
>           * shard-lnl: NOTRUN -> FAIL (Intel XE#301) +1 other test fail
>      * igt@kms_flip@plain-flip-fb-recreate-interruptible@b-dp2:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#3098) +1 other test fail
>      * igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-upscaling:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7178 / Intel XE#7349) +3
>             other tests skip
>      * igt@kms_flip_scaled_crc@flip-32bpp-linear-to-32bpp-linear-reflect-x:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7179) +3 other tests skip
>      * igt@kms_flip_scaled_crc@flip-32bpp-xtile-to-64bpp-xtile-downscaling@pipe-a-default-mode:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1397 / Intel XE#7385 / Intel
>             XE#9144) +8 other tests skip
>      * igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytileccs-downscaling:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7178) +30 other tests skip
>      * igt@kms_flip_scaled_crc@flip-32bpp-yuv-linear-to-32bpp-yuv-linear-reflect-x:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7179) +3 other tests skip
>      * igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7178 / Intel XE#7349) +3
>             other tests skip
>      * igt@kms_flip_scaled_crc@flip-64bpp-linear-to-32bpp-linear-downscaling:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5828) +11 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1397 / Intel XE#1745 / Intel
>             XE#7385 / Intel XE#9144) +8 other tests skip
>      * igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-upscaling:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7178 / Intel XE#7351) +23
>             other tests skip
>      * igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-16bpp-ytile-downscaling:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7178 / Intel XE#7351) +21
>             other tests skip
>      * igt@kms_flip_scaled_crc@flip-nv12-linear-to-nv12-linear-reflect-x:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7179) +2 other tests skip
>      * igt@kms_force_connector_basic@prune-stale-modes:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#352) +2 other tests skip
>      * igt@kms_frontbuffer_tracking@drrs-modesetfrombusy:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5800 / Intel XE#6312) +68
>             other tests skip
>      * igt@kms_frontbuffer_tracking@drrshdr-2p-primscrn-pri-indfb-draw-mmap-wc:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7905) +287 other tests skip
>      * igt@kms_frontbuffer_tracking@drrshdr-abgr161616f-draw-render:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7061) +35 other tests skip
>      * igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-spr-indfb-onoff:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4141) +82 other tests skip
>      * igt@kms_frontbuffer_tracking@fbc-tiling-y:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5865 / Intel XE#7399) +2
>             other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrs-1p-offscreen-pri-indfb-draw-blt:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6312) +98 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrs-1p-offscreen-pri-indfb-draw-mmap-wc:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6312) +91 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrs-2p-scndscrn-pri-shrfb-draw-render:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2311) +332 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrs-abgr161616f-draw-blt:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7061 / Intel XE#7356) +28
>             other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7061 / Intel XE#7356) +29
>             other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrs-argb161616f-draw-render:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7061 / Intel XE#7356) +28
>             other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrs-rgb101010-draw-blt:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6312 / Intel XE#651) +74
>             other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrs-tiling-y:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1469 / Intel XE#7399) +2
>             other tests skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2352 / Intel XE#7399) +2
>             other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrshdr-tiling-y:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7399) +2 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-abgr161616f-draw-mmap-wc:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7061) +31 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-rgb565-draw-mmap-wc:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7865) +160 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-tiling-y:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7399) +2 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-pri-indfb-draw-blt:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5812) +498 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-y:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7399) +2 other tests skip
>      * igt@kms_frontbuffer_tracking@plane-fbc-rte:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2350 / Intel XE#7503)
>      * igt@kms_frontbuffer_tracking@psr-2p-primscrn-indfb-plflip-blt:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2313) +336 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-pri-indfb-draw-render:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#656 / Intel XE#7905) +239
>             other tests skip
>      * igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-indfb-plflip-blt:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7865) +171 other tests skip
>      * igt@kms_frontbuffer_tracking@psrhdr-abgr161616f-draw-blt:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7061) +30 other tests skip
>      * igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9878)
>      * igt@kms_hdmi_audio_bw@suspend-mem-audio-recovery:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9312) +3 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9312) +4 other tests skip
>      * igt@kms_hdmi_inject@inject-4k:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1470)
>      * igt@kms_hdmi_inject@inject-audio:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1470 / Intel XE#2853)
>      * igt@kms_hdr@brightness-with-hdr:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#3374 / Intel XE#3544)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#3544)
>      * igt@kms_hdr@invalid-hdr:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1503)
>      * igt@kms_hdr@invalid-metadata-sizes:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1503) +4 other tests skip
>      * igt@kms_hdr@static-toggle-dpms:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5917 / Intel XE#6174) +5
>             other tests skip
>      * igt@kms_joiner@basic-big-joiner:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6901) +1 other test skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6901) +1 other test skip
>      * igt@kms_joiner@basic-force-big-joiner:
> 
>           * shard-ptl: NOTRUN -> DMESG-WARN (Intel XE#9686) +1 other test
>             dmesg-warn
>      * igt@kms_joiner@basic-force-big-joiner@single:
> 
>           * shard-lnl: NOTRUN -> DMESG-WARN (Intel XE#9686) +1 other test
>             dmesg-warn
>      * igt@kms_joiner@basic-max-non-joiner:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5873)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4298 / Intel XE#5873)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4298 / Intel XE#5873)
>      * igt@kms_joiner@basic-ultra-joiner:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6900 / Intel XE#7362) +3
>             other tests skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6911 / Intel XE#7378) +1
>             other test skip
>      * igt@kms_joiner@invalid-modeset-big-joiner:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6901) +1 other test skip
>      * igt@kms_joiner@invalid-modeset-force-ultra-joiner:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6911 / Intel XE#7466) +1
>             other test skip
>      * igt@kms_joiner@invalid-modeset-ultra-joiner:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6900) +3 other tests skip
>      * igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7173 / Intel XE#7294)
>      * igt@kms_mst@mst-suspend-read-crc:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8348)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8348)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8348)
>      * igt@kms_panel_fitting@legacy:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2486) +1 other test skip
>      * igt@kms_pipe_stress@stress-xrgb8888-yftiled:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6912 / Intel XE#7375)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6912 / Intel XE#7375)
>      * igt@kms_pipe_stress@stress-xrgb8888-ytiled:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4329 / Intel XE#6912 / Intel
>             XE#7375)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6912) +2 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4329 / Intel XE#6912 / Intel
>             XE#7375)
>      * igt@kms_plane@pixel-format-4-tiled-lnl-ccs-modifier@pipe-a-plane-5:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8303) +3 other tests skip
>      * igt@kms_plane@pixel-format-4-tiled-modifier@pipe-a-plane-5:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8303) +5 other tests skip
>      * igt@kms_plane@pixel-format-4-tiled-modifier@pipe-b-plane-5:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8303) +1 other test skip
>      * igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-cc-modifier:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7283) +27 other tests skip
>      * igt@kms_plane@pixel-format-x-tiled-modifier-source-clamping:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7283) +27 other tests skip
>      * igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier-source-clamping:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7283) +26 other tests skip
>      * igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8076)
>      * igt@kms_plane_lowres@tiling-none@pipe-b-edp-1:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5844) +9 other tests skip
>      * igt@kms_plane_lowres@tiling-x@pipe-b-edp-1:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#599 / Intel XE#7382) +11
>             other tests skip
>      * igt@kms_plane_lowres@tiling-y:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5946) +2 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#599) +1 other test skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2393) +1 other test skip
>      * igt@kms_plane_multiple@2x-tiling-none:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#4596 / Intel XE#5854) +3
>             other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4596 / Intel XE#5854) +4
>             other tests skip
>      * igt@kms_plane_multiple@2x-tiling-yf:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#5021 / Intel XE#7377)
>      * igt@kms_plane_multiple@tiling-y:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5020) +1 other test skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#5020 / Intel XE#7348)
>      * igt@kms_plane_multiple@tiling-yf:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#5020 / Intel XE#7348) +1
>             other test skip
>      * igt@kms_plane_scaling@2x-scaler-multi-pipe:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5879 / Intel XE#7343)
>      * igt@kms_plane_scaling@intel-max-src-size:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5959 / Intel XE#9779)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#3307 / Intel XE#9779)
>      * igt@kms_plane_scaling@plane-downscale-max-crc-linear:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#9780) +9 other tests fail
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9779) +11 other tests skip
>      * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-pixel-formats@pipe-a:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6886) +1 other test skip
>      * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-pixel-formats@pipe-b:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2763 / Intel XE#6886) +1
>             other test skip
>      * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9779) +11 other tests skip
>      * igt@kms_plane_scaling@plane-upscale-max-crc-x-tiled:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9779) +15 other tests skip
>      * igt@kms_pm_backlight@bad-brightness:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7376 / Intel XE#7760 / Intel
>             XE#870) +3 other tests skip
>      * igt@kms_pm_backlight@brightness-with-dpms:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2938 / Intel XE#7376 / Intel
>             XE#7760)
>      * igt@kms_pm_dc@dc3co-framedrop-check:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8395 / Intel XE#8396) +7
>             other tests skip
>      * igt@kms_pm_dc@dc3co-framedrop-check@pr-xrgb8888:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8395 / Intel XE#8396) +7
>             other tests skip
>      * igt@kms_pm_dc@dc3co-vpb-framegap:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8395 / Intel XE#8396) +7
>             other tests skip
>      * igt@kms_pm_dc@dc3co-vpb-framegap@psr2-xrgb8888:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8396) +7 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8396) +7 other tests skip
>      * igt@kms_pm_dc@dc3co-vpb-simulation@psr2-xrgb8888:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8396) +7 other tests skip
>      * igt@kms_pm_dc@dc5-dpms-negative:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#1131)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1131)
>      * igt@kms_pm_dc@dc5-dpms-suspend-resume:
> 
>           * shard-lnl: NOTRUN -> FAIL (Intel XE#8399)
>      * igt@kms_pm_dc@dc5-psr:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7794)
>      * igt@kms_pm_dc@dc5-psr-suspend-resume:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8854)
>      * igt@kms_pm_dc@dc5-retention-flops:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#3309 / Intel XE#7368)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#3309 / Intel XE#7368)
>      * igt@kms_pm_dc@deep-pkgc:
> 
>           * shard-ptl: NOTRUN -> FAIL (Intel XE#7395)
>           * shard-lnl: NOTRUN -> FAIL (Intel XE#2029 / Intel XE#7395)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2505 / Intel XE#7447)
>      * igt@kms_pm_lpsp@kms-lpsp:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2499)
>      * igt@kms_pm_rpm@dpms-lpsp:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1439 / Intel XE#3141 / Intel
>             XE#7383 / Intel XE#836) +3 other tests skip
>      * igt@kms_pm_rpm@dpms-mode-unset-lpsp:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1439 / Intel XE#7402 / Intel
>             XE#836)
>      * igt@kms_pm_rpm@dpms-mode-unset-non-lpsp:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5810)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1439 / Intel XE#7402 / Intel
>             XE#836)
>      * igt@kms_pm_rpm@modeset-non-lpsp-stress:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5849) +2 other tests skip
>      * igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1439 / Intel XE#3141 / Intel
>             XE#7383) +3 other tests skip
>      * igt@kms_pm_rpm@package-g7:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6813)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6813)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6814 / Intel XE#7428)
>      * igt@kms_psr2_sf@fbc-pr-overlay-primary-update-sf-dmg-area:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7304) +23 other tests skip
>      * igt@kms_psr2_sf@fbc-psr2-overlay-plane-update-continuous-sf@pipe-b-edp-1:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4608 / Intel XE#7304) +11
>             other tests skip
>      * igt@kms_psr2_sf@fbc-psr2-overlay-plane-update-sf-dmg-area:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5858 / Intel XE#7304) +19
>             other tests skip
>      * igt@kms_psr2_sf@fbc-psr2-overlay-plane-update-sf-dmg-area@pipe-a-edp-1:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5858) +9 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4608) +11 other tests skip
>      * igt@kms_psr2_sf@fbc-psr2-overlay-primary-update-sf-dmg-area:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2893 / Intel XE#4608 / Intel
>             XE#7304) +11 other tests skip
>      * igt@kms_psr2_sf@pr-overlay-plane-move-continuous-sf:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2893 / Intel XE#7304) +24
>             other tests skip
>      * igt@kms_psr2_sf@psr2-plane-move-sf-dmg-area:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1489) +46 other tests skip
>      * igt@kms_psr2_su@frontbuffer-xrgb8888:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7413) +3 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1128 / Intel XE#7413) +3
>             other tests skip
>      * igt@kms_psr2_su@page_flip-xrgb8888:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2387 / Intel XE#7429) +3
>             other tests skip
>      * igt@kms_psr@fbc-pr-cursor-plane-move:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#1406) +23 other tests skip
>      * igt@kms_psr@fbc-psr2-no-drrs@edp-1:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#1406 / Intel XE#5835) +23
>             other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1406 / Intel XE#4609 / Intel
>             XE#7345) +12 other tests skip
>      * igt@kms_psr@fbc-psr2-sprite-render:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1406 / Intel XE#7345) +12
>             other tests skip
>      * igt@kms_psr@pr-sprite-render:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1406) +25 other tests skip
>      * igt@kms_psr@psr2-no-drrs:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2234 / Intel XE#2850) +69
>             other tests skip
>      * igt@kms_psr@psr2-primary-render:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2234)
>      * igt@kms_psr_stress_test@flip-primary-invalidate-overlay:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7795) +1 other test skip
>      * igt@kms_rotation_crc@primary-rotation-90:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#3904 / Intel XE#7342) +12
>             other tests skip
>      * igt@kms_rotation_crc@primary-x-tiled-reflect-x-0:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5813) +3 other tests skip
>      * igt@kms_rotation_crc@primary-y-tiled-reflect-x-180:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2330 / Intel XE#5813) +1
>             other test skip
>      * igt@kms_rotation_crc@primary-y-tiled-reflect-x-90:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5821) +12 other tests skip
>      * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-0:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1127 / Intel XE#5813) +3
>             other tests skip
>      * igt@kms_rotation_crc@sprite-rotation-90:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#3904 / Intel XE#7342) +10
>             other tests skip
>      * igt@kms_scaling_modes@scaling-mode-center:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2413) +2 other tests skip
>      * igt@kms_setmode@basic-clone-single-crtc:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1435 / Intel XE#8695) +1
>             other test skip
>      * igt@kms_setmode@invalid-clone-single-crtc:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5910) +4 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1435 / Intel XE#9142) +4
>             other tests skip
>      * igt@kms_sharpness_filter@invalid-filter-with-scaling-mode:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6503) +10 other tests skip
>      * igt@kms_tiled_display@basic-test-pattern:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#1729 / Intel XE#7424)
>      * igt@kms_tiled_display@basic-test-pattern-with-chamelium:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5848) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#362 / Intel XE#5848) +1 other
>             test skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2426 / Intel XE#5848)
>      * igt@kms_tv_load_detect@load-detect:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5857)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#330 / Intel XE#5857)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2450 / Intel XE#5857)
>      * igt@kms_vrr@cmrr-desktop-mode:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9277) +2 other tests skip
>      * igt@kms_vrr@cmrr-desktop-mode@pipe-a-edp-1:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9277 / Intel XE#9278)
>      * igt@kms_vrr@cmrr-video-mode:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9271) +2 other tests skip
>      * igt@kms_vrr@flip-suspend:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1499 / Intel XE#9271) +7
>             other tests skip
>      * igt@kms_vrr@lobf:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2168 / Intel XE#7444)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5950 / Intel XE#9277)
>      * igt@kms_vrr@lobf-dc3co:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8397)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8397)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8397)
>      * igt@kms_vrr@lobf@pipe-a-edp-1:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7638 / Intel XE#9277)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7638 / Intel XE#9271)
>      * igt@kms_vrr@negative-basic:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5949 / Intel XE#9277)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1499 / Intel XE#9271) +3
>             other tests skip
>      * igt@kms_vrr@seamless-rr-switch-drrs:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5948 / Intel XE#9277) +1
>             other test skip
>      * igt@kms_vrr@seamless-rr-switch-virtual-bottom-up@pipe-a-edp-1:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9271) +5 other tests skip
>      * igt@kms_vrr@seamless-rr-switch-virtual-top-down@pipe-a-edp-1:
> 
>           * shard-lnl: NOTRUN -> FAIL (Intel XE#9979) +1 other test fail
>      * igt@sriov_basic@enable-vfs-bind-unbind-each-numvfs-all:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1091 / Intel XE#2849) +1
>             other test skip
>      * igt@sriov_basic@pf-unbind-with-vfs-enabled-numvfs-all:
> 
>           * shard-ptl: NOTRUN -> ABORT (Intel XE#8868) +1 other test abort
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8866) +1 other test skip
>           * shard-bmg: NOTRUN -> ABORT (Intel XE#8868) +1 other test abort
>      * igt@xe_ccs@vm-bind-decompress:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7644) +1 other test skip
>      * igt@xe_ccs@vm-bind-fault-mode-decompress:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7644) +1 other test skip
>      * igt@xe_compute@ccs-mode-basic:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6599) +2 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1447 / Intel XE#7471)
>      * igt@xe_compute@ccs-mode-compute-kernel:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1447 / Intel XE#7469)
>      * igt@xe_compute@eu-busy-10s:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6599) +2 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6592 / Intel XE#6645 / Intel
>             XE#7391)
>      * igt@xe_compute_preempt@compute-preempt-many-vram-evict:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5191) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#5191 / Intel XE#7316 / Intel
>             XE#7346) +1 other test skip
>      * igt@xe_configfs@survivability-mode:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8428)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8428)
>      * igt@xe_create@create-big-vram:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1062 / Intel XE#7318 / Intel
>             XE#7457)
>      * igt@xe_create@multigpu-create-massive-size:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5878)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7319 / Intel XE#7350 / Intel
>             XE#944)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2504 / Intel XE#7319 / Intel
>             XE#7350)
>      * igt@xe_cw_post_sync@walker-post-sync:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8608)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8608)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8608)
>      * igt@xe_err_injection@inject_core_compute_corr_error_once:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9769) +3 other tests skip
>      * igt@xe_err_injection@inject_core_compute_uncorr_error:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9769) +3 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9769) +3 other tests skip
>      * igt@xe_evict@evict-beng-large-external-cm:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6540 / Intel XE#688) +69
>             other tests skip
>      * igt@xe_evict@evict-cm-threads-small:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5764) +59 other tests skip
>      * igt@xe_evict@evict-threads-small-multi-queue:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8370) +7 other tests skip
>      * igt@xe_evict_ccs@evict-overcommit-parallel-instantfree-reopen:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6144) +6 other tests skip
>      * igt@xe_exec_balancer@many-parallel-userptr-invalidate-race:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7482) +120 other tests skip
>      * igt@xe_exec_balancer@once-parallel-userptr-invalidate:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7482) +114 other tests skip
>      * igt@xe_exec_basic@multigpu-many-execqueues-many-vm-bindexecqueue-userptr:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2322 / Intel XE#7372) +44
>             other tests skip
>      * igt@xe_exec_basic@multigpu-no-exec-userptr:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5575 / Intel XE#7484) +47
>             other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1392) +53 other tests skip
>      * igt@xe_exec_fault_mode@many-execqueues-multi-queue-prefetch:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8374) +74 other tests skip
>      * igt@xe_exec_fault_mode@twice-multi-queue-userptr:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8374) +74 other tests skip
>      * igt@xe_exec_fault_mode@twice-multi-queue-userptr-imm:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8374) +79 other tests skip
>      * igt@xe_exec_mix_modes@exec-multi-queue-spinner-interrupted-lr:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9003)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9003)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9003)
>      * igt@xe_exec_multi_queue@many-execs-preempt-mode-fault-userptr-invalidate:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8364) +169 other tests skip
>      * igt@xe_exec_multi_queue@many-queues-preempt-mode-userptr:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8364) +183 other tests skip
>      * igt@xe_exec_multi_queue@max-queues-preempt-mode-priority:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8364) +171 other tests skip
>      * igt@xe_exec_reset@gt-stress-reset-concurrent-submit-sync:
> 
>           * shard-bmg: NOTRUN -> DMESG-WARN (Intel XE#8652)
>      * igt@xe_exec_reset@multi-queue-cat-error-on-secondary:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8369) +12 other tests skip
>      * igt@xe_exec_reset@multi-queue-gt-reset:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8369) +12 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8369) +13 other tests skip
>      * igt@xe_exec_sip@oob-exception-disabled-nosip@drm_xe_engine_class_compute0:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9670) +9 other tests skip
>      * igt@xe_exec_sip@oob-exception-disabled-nosip@drm_xe_engine_class_render0:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9956) +4 other tests skip
>      * igt@xe_exec_sip@oob-exception-disabled-sip@drm_xe_engine_class_render0:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9956) +4 other tests skip
>      * igt@xe_exec_sip@oob-exception-mode-enabled-sip@drm_xe_engine_class_compute0:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9617 / Intel XE#9956) +9
>             other tests skip
>      * igt@xe_exec_sip@oob-exception-thread-enabled-nosip@drm_xe_engine_class_render0:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9956) +4 other tests skip
>      * igt@xe_exec_sip@oob-exception-thread-enabled-sip@drm_xe_engine_class_compute0:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9966) +9 other tests skip
>      * igt@xe_exec_system_allocator@pat-index-madvise-pat-idx-wt-single-vma:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6196) +3 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6196) +3 other tests skip
>      * igt@xe_exec_threads@threads-multi-queue-cm-shared-vm-rebind:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8378) +57 other tests skip
>      * igt@xe_exec_threads@threads-multi-queue-mixed-many-groups:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8780) +2 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8780) +2 other tests skip
>      * igt@xe_exec_threads@threads-multi-queue-mixed-many-groups-priority:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8780) +2 other tests skip
>      * igt@xe_exec_threads@threads-multi-queue-mixed-shared-vm-rebind:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8378) +52 other tests skip
>      * igt@xe_exec_threads@threads-multi-queue-mixed-shared-vm-userptr-rebind:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8378) +50 other tests skip
>      * igt@xe_fault_injection@exec-queue-create-fail-xe_pxp_exec_queue_add:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6281 / Intel XE#7426)
>      * igt@xe_gpgpu_fill@offset-4x4:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7954)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7954)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7954)
>      * igt@xe_gt_freq@freq_suspend:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7070)
>      * igt@xe_live_ktest@xe_bo@xe_bo_evict_kunit:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5775) +1 other test skip
>      * igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2229)
>      * igt@xe_live_ktest@xe_migrate@xe_migrate_access_memory_kunit:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9657)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9657)
>      * igt@xe_live_ktest@xe_migrate@xe_validate_ccs_kunit:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2229) +1 other test skip
>      * igt@xe_madvise@atomic-global:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7980) +2 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7980) +2 other tests skip
>      * igt@xe_media_fill@media-fill:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5830 / Intel XE#7453)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#560 / Intel XE#7321 / Intel
>             XE#7453)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2459 / Intel XE#2596 / Intel
>             XE#7321 / Intel XE#7453)
>      * igt@xe_mempage_offline@inject-single-page:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9203) +1 other test skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9203) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9203) +1 other test skip
>      * igt@xe_mmap@pci-membarrier:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5100 / Intel XE#7408) +3
>             other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#5100 / Intel XE#7322 / Intel
>             XE#7408) +3 other tests skip
>      * igt@xe_mmap@small-bar:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#512 / Intel XE#7323 / Intel
>             XE#7384)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#586 / Intel XE#7323 / Intel
>             XE#7384)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5867)
>      * igt@xe_mmap@vram:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1416)
>      * igt@xe_multigpu_svm@mgpu-atomic-op-conflict:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6964) +20 other tests skip
>      * igt@xe_multigpu_svm@mgpu-concurrent-access-prefetch:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6964) +18 other tests skip
>      * igt@xe_multigpu_svm@mgpu-pagefault-conflict:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6964) +18 other tests skip
>      * igt@xe_noexec_ping_pong@basic:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6259 / Intel XE#7406)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6259 / Intel XE#7324 / Intel
>             XE#7406)
>      * igt@xe_oa@oa-tlb-invalidate:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2248 / Intel XE#7325 / Intel
>             XE#7393)
>      * igt@xe_page_reclaim@basic-mixed:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7793) +11 other tests skip
>      * igt@xe_page_reclaim@binds-null-vma:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7793) +12 other tests skip
>      * igt@xe_page_reclaim@pat-index-xd:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7793) +12 other tests skip
>      * igt@xe_pat@l2-flush-opt-svm-pat-restrict:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7590) +2 other tests skip
>      * igt@xe_pat@pat-index-xehpc:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5777 / Intel XE#7590)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1420 / Intel XE#2838 / Intel
>             XE#7590)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1420 / Intel XE#7590)
>      * igt@xe_pat@pat-index-xelp:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5771 / Intel XE#7590)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7590 / Intel XE#977)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2245 / Intel XE#7590)
>      * igt@xe_pat@pat-index-xelpg:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2236 / Intel XE#7590)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5780 / Intel XE#7590)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7590 / Intel XE#979)
>      * igt@xe_pat@pat-sw-hw-compare:
> 
>           * shard-ptl: NOTRUN -> FAIL (Intel XE#7695) +2 other tests fail
>      * igt@xe_pat@pat-sw-hw-reset-compare:
> 
>           * shard-lnl: NOTRUN -> FAIL (Intel XE#7695) +2 other tests fail
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#7695) +1 other test fail
>      * igt@xe_pat@xa-app-transient-media-off:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7590 / Intel XE#7772) +2
>             other tests skip
>      * igt@xe_pat@xa-app-transient-media-on:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7590) +2 other tests skip
>      * igt@xe_peer2peer@read:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6588) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1061 / Intel XE#7326 / Intel
>             XE#7353) +1 other test skip
>      * igt@xe_peer2peer@write:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2427 / Intel XE#6953 / Intel
>             XE#7326 / Intel XE#7353) +1 other test skip
>      * igt@xe_pm@d3cold-basic:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2284 / Intel XE#366 / Intel
>             XE#7370) +7 other tests skip
>      * igt@xe_pm@d3cold-i2c:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#5694 / Intel XE#7370)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#5694 / Intel XE#7370)
>      * igt@xe_pm@d3cold-mmap-vram:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5741) +8 other tests skip
>      * igt@xe_pm@d3cold-mocs:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#2284 / Intel XE#7370)
>      * igt@xe_pm@d3hot-i2c:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5742 / Intel XE#7400)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#5742 / Intel XE#7328 / Intel
>             XE#7400)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#5742 / Intel XE#7328 / Intel
>             XE#7400)
>      * igt@xe_pm@d3hot-mmap-vram:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5834)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#1948)
>      * igt@xe_pm@s2idle-d3cold-basic-exec:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2284 / Intel XE#7370) +5
>             other tests skip
>      * igt@xe_pm@s3-mocs:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6867) +8 other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#584 / Intel XE#7369) +10
>             other tests skip
>      * igt@xe_pm@s4-basic:
> 
>           * shard-lnl: NOTRUN -> DMESG-WARN (Intel XE#7727)
>      * igt@xe_pm@vram-d3cold-threshold:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5611 / Intel XE#7456)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#579 / Intel XE#7329 / Intel
>             XE#7456)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#579 / Intel XE#7329 / Intel
>             XE#7517)
>      * igt@xe_pm_residency@aspm_link_residency:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7271)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7271)
>      * igt@xe_pm_residency@gt-c6-freeze@gt0:
> 
>           * shard-bmg: NOTRUN -> DMESG-FAIL (Intel XE#9906) +2 other tests
>             dmesg-fail
>      * igt@xe_pmt@pmt-api:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9887)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9887)
>      * igt@xe_pmu@all-fn-engine-activity-load@engine-drm_xe_engine_class_video_enhance0:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7347) +14 other tests skip
>      * igt@xe_pmu@fn-engine-activity-sched-if-idle:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4650 / Intel XE#7347) +2
>             other tests skip
>      * igt@xe_prefetch_fault@l2-prefetch-fault-svm:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8815) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8815) +1 other test skip
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8815) +1 other test skip
>      * igt@xe_prefetch_fault@prefetch-fault:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7599) +1 other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7599) +1 other test skip
>      * igt@xe_prefetch_fault@prefetch-fault-svm:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7599) +1 other test skip
>      * igt@xe_pxp@pxp-termination-key-update-post-suspend:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4733 / Intel XE#7417) +15
>             other tests skip
>      * igt@xe_query@multigpu-query-invalid-cs-cycles:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#944) +14 other tests skip
>      * igt@xe_query@multigpu-query-pxp-status:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#944) +16 other tests skip
>      * igt@xe_query@multigpu-query-uc-fw-version-huc:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6019) +15 other tests skip
>      * igt@xe_ras@gpu-health:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9588)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9588)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9588)
>      * igt@xe_sriov_admin@bulk-exec-quantum-vfs-disabled:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7174) +7 other tests skip
>      * igt@xe_sriov_auto_provisioning@fair-allocation:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4130 / Intel XE#7366) +5
>             other tests skip
>      * igt@xe_sriov_flr@flr-basic:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7569)
>      * igt@xe_sriov_flr@flr-twice:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#6569)
>      * igt@xe_sriov_flr@flr-vf1-clear:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#3342) +1 other test skip
>      * igt@xe_sriov_flr@flr-vfs-parallel:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#4273) +1 other test skip
>      * igt@xe_sriov_scheduling@equal-throughput-normal-priority:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8339) +4 other tests skip
>      * igt@xe_sriov_vfio@region-info:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#7724) +2 other tests skip
>      * igt@xe_sriov_vram@vf-access-beyond:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6376 / Intel XE#7422) +2
>             other tests skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#6376 / Intel XE#7330 / Intel
>             XE#7422) +3 other tests skip
>      * igt@xe_survivability@i2c-functionality:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8415 / Intel XE#8432) +1
>             other test skip
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#8415) +1 other test skip
>      * igt@xe_survivability@runtime-survivability:
> 
>           * shard-bmg: NOTRUN -> DMESG-WARN (Intel XE#9365)
>      * igt@xe_vm@out-of-memory:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5745 / Intel XE#7892)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#5745 / Intel XE#7892)
>      * igt@xe_vm@overcommit-nonfault-vram-lr-defer:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9597) +4 other tests skip
>      * igt@xe_vm@overcommit-nonfault-vram-lr-external-nodefer:
> 
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9597) +4 other tests skip
>      * igt@xe_wedged@basic-wedged:
> 
>           * shard-ptl: NOTRUN -> DMESG-WARN (Intel XE#8963)
>           * shard-lnl: NOTRUN -> DMESG-WARN (Intel XE#8963)
>           * shard-bmg: NOTRUN -> DMESG-WARN (Intel XE#8963)
>      * igt@xe_wedged@cold-reset-wedged:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9747)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9747)
>           * shard-lnl: NOTRUN -> SKIP (Intel XE#9747)
> 
>    {name}: This element is suppressed. This means it is ignored when
>    computing
>    the status of the difference (SUCCESS, WARNING, or FAILURE).
> 
> Build changes
> 
>      * IGT: IGT_9248 -> IGTPW_16343
>      * Linux: xe-6391-28c99edb8b3f9605c3f094523b09a2b2c20dbcfe ->
>        xe-6397-800b8d4df8f4cdc8de3189daabe4cd8789a13b4e
> 
>    IGTPW_16343: 16343
>    IGT_9248: 9248
>    xe-6391-28c99edb8b3f9605c3f094523b09a2b2c20dbcfe:
>    28c99edb8b3f9605c3f094523b09a2b2c20dbcfe
>    xe-6397-800b8d4df8f4cdc8de3189daabe4cd8789a13b4e:
>    800b8d4df8f4cdc8de3189daabe4cd8789a13b4e
