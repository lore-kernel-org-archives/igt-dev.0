Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F5C606A31D
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EgULERPj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 982BC10F1F6;
	Mon,  7 Dec 2026 10:40:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8E1610E00E
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 10:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796639916; x=1828175916;
 h=date:from:to:subject:message-id:references:mime-version:
 in-reply-to; bh=5qKdTQ+LlI9oi7froTgrZK3Wabz8lc4yl0lSVkCpC9I=;
 b=EgULERPjYRmS3AqF26l0zsMBJEXu4qInjnyZ0ABErH6S35IbCHW4BthW
 pU5r6lgTwPqa421tc0BbwDIk+Iyhplh2SRdjjpk6Wm5nS6WO2czBIcKWS
 6S6euxFFargL3JSgDJRXdCueqvUo4idWgChMLS0HfqRlx3ofgqeGzxFth
 ZwYwnLf1NnAhkOb/atSgUwCrD0gx9KyfI4RMxg3o16RLvHvR0lL/Ct5Hd
 PMdHS6bvvKcc2hFqbwb9k3qogx6/KJR/YEItc0N0OvDKjl3r2Uy/ABSds
 7hZ46FsDADTnbc+Tf5diOkdQCFb4SBuNLTuYq8xJ1chEuhL+W3R+fm/nw g==;
X-CSE-ConnectionGUID: CeENlslSTS62sYtgjH6FDQ==
X-CSE-MsgGUID: ZcyC+VNnRCinRJqklSDMjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="173570"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="173570"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:38:35 -0800
X-CSE-ConnectionGUID: tottvIHrTdeClrVRFsVMRA==
X-CSE-MsgGUID: NMXxMGZ8SIuBCe27FbTP7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14670111"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.237])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:38:35 -0800
Date: Mon, 7 Dec 2026 11:38:32 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: igt-dev@lists.freedesktop.org
Subject: Re: =?utf-8?B?4pyXIFhlLkNJLkZVTEw6IGZhaWx1cmUgZm8=?= =?utf-8?Q?r?=
 lib/intel_chipset: Check pci device class for default device
Message-ID: <nzq2weisktznhbiw4j2ugw5rv4udeivvy2urs6oe5pkyjn5hpt@2ujjnd3qeh2c>
References: <20261203172547.1445863-2-zbigniew.kempczynski@intel.com>
 <179647755750.47536.4934017956271654958@8b00d9f022d5>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179647755750.47536.4934017956271654958@8b00d9f022d5>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 01:32:37PM +0000, Patchwork wrote:
>    Patch Details
> 
>    Series:  lib/intel_chipset: Check pci device class for default device     
>    URL:     https://patchwork.freedesktop.org/series/180449/                 
>    State:   failure                                                          
>    Details: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16263/index.html 
> 
>         CI Bug Log - changes from XEIGT_9227_FULL -> XEIGTPW_16263_FULL
> 
> Summary
> 
>    FAILURE
> 
>    Serious unknown changes coming with XEIGTPW_16263_FULL absolutely need to
>    be
>    verified manually.
> 
>    If you think the reported changes have nothing to do with the changes
>    introduced in XEIGTPW_16263_FULL, please notify your bug team
>    (I915-ci-infra@lists.freedesktop.org) to allow them
>    to document this new failure mode, which will reduce false positives in
>    CI.
> 
> Participating hosts (3 -> 3)
> 
>    No changes in participating hosts
> 
> Possible new issues
> 
>    Here are the unknown changes that may have been introduced in
>    XEIGTPW_16263_FULL:
> 
>   IGT changes
> 
>     Possible regressions
> 
>      * igt@kms_bw@linear-tiling-2-displays-target-3840x2160p:
> 
>           * shard-bmg: NOTRUN -> ABORT +13 other tests abort
>      * igt@kms_hdr@static-toggle-suspend@pipe-a-dp-2-xrgb16161616f:
> 
>           * shard-bmg: NOTRUN -> DMESG-WARN +2 other tests dmesg-warn
>      * igt@xe_fault_injection@vm-create-fail-xe_vm_create_scratch:
> 
>           * shard-bmg: PASS -> ABORT +9 other tests abort
>      * igt@xe_gt_freq@freq_range_idle:
> 
>           * shard-ptl: PASS -> FAIL
>           * shard-lnl: PASS -> FAIL

Unrelated to the change.

--
Zbigniew

> 
>     Warnings
> 
>      * igt@kms_hdr@static-toggle-suspend:
>           * shard-bmg: DMESG-WARN -> ABORT
> 
> Known issues
> 
>    Here are the changes found in XEIGTPW_16263_FULL that come from known
>    issues:
> 
>   IGT changes
> 
>     Issues hit
> 
>      * igt@kms_atomic_transition@plane-all-modeset-transition:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5947)
>      * igt@kms_atomic_transition@plane-all-modeset-transition-fencing-internal-panels:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2370)
>      * igt@kms_big_fb@linear-32bpp-rotate-270:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2327) +3 other tests skip
>      * igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-180-hflip:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7059 / Intel XE#7085)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7085)
>      * igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-180-async-flip:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1124) +10 other tests skip
>      * igt@kms_big_fb@y-tiled-max-hw-stride-64bpp-rotate-0-hflip-async-flip:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5808) +5 other tests skip
>      * igt@kms_big_fb@yf-tiled-addfb:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2328 / Intel XE#7367)
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5850)
>      * igt@kms_bw@connected-linear-tiling-4-displays-target-1920x1080p:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7679)
>      * igt@kms_bw@linear-tiling-1-displays-target-3840x2160p:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#367) +1 other test skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-lnl-ccs@pipe-c-dp-2:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2652) +8 other tests skip
>      * igt@kms_ccs@bad-rotation-90-y-tiled-gen12-rc-ccs-cc:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2887) +13 other tests skip
>      * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-mc-ccs:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5822) +8 other tests skip
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-mc-ccs:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#3432) +3 other tests skip
>      * igt@kms_chamelium_color@ctm-0-25:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2325 / Intel XE#7358)
>      * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt709-lim:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7358) +2 other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8391) +2 other tests skip
>      * igt@kms_chamelium_hpd@common-hpd-after-suspend:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2252) +11 other tests skip
>      * igt@kms_chamelium_hpd@dp-hpd-after-hibernate:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#2252) +2 other tests skip
>      * igt@kms_chamelium_hpd@dp-hpd-after-runtime-suspend-d3hot:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9671)
>      * igt@kms_color_pipeline@plane-lut1d-lut1d@pipe-b-plane-3:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6969) +7 other tests skip
>      * igt@kms_color_pipeline@plane-lut1d-post-ctm3x4@pipe-b-plane-4:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6969) +23 other tests skip
>      * igt@kms_content_protection@dp-mst-lic-type-1:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2390 / Intel XE#6974)
>      * igt@kms_content_protection@dp-mst-type-0-hdcp14:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6974)
>      * igt@kms_content_protection@legacy:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#1178 / Intel XE#3304 / Intel
>             XE#7374) +9 other tests fail
>      * igt@kms_content_protection@type1:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7642)
>      * igt@kms_content_protection@uevent-hdcp14:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#6707 / Intel XE#7439) +1
>             other test fail
>      * igt@kms_cursor_crc@cursor-offscreen-256x85:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2320) +3 other tests skip
>      * igt@kms_cursor_crc@cursor-random-512x512:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2321 / Intel XE#7355) +1
>             other test skip
>      * igt@kms_cursor_crc@cursor-sliding-max-size:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5900) +2 other tests skip
>      * igt@kms_cursor_legacy@short-busy-flip-before-cursor-toggle:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2286 / Intel XE#6035)
>      * igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9528)
>      * igt@kms_dp_linktrain_fallback@dsc-fallback:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4331 / Intel XE#7227)
>      * igt@kms_dsc@dsc-with-output-formats-bigjoiner:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8265) +4 other tests skip
>      * igt@kms_fbc_dirty_rect@fbc-dirty-rectangle-different-formats:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4422 / Intel XE#7442)
>      * igt@kms_fbcon_fbt@fbc-suspend:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4156 / Intel XE#7425) +1
>             other test skip
>      * igt@kms_feature_discovery@dp-mst:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2375)
>      * igt@kms_feature_discovery@psr1:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2374 / Intel XE#6127)
>      * igt@kms_flip@2x-plain-flip-fb-recreate-interruptible:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#2316) +1 other test skip
>      * igt@kms_flip@flip-vs-expired-vblank-interruptible:
> 
>           * shard-lnl: PASS -> FAIL (Intel XE#301) +1 other test fail
>      * igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-downscaling:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7178) +2 other tests skip
>      * igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tiledg2rcccs-upscaling:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7178 / Intel XE#7349)
>      * igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-downscaling:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7178 / Intel XE#7351) +4
>             other tests skip
>      * igt@kms_flip_scaled_crc@flip-p016-linear-to-p016-linear-reflect-x:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7179)
>      * igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-pri-indfb-draw-blt:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6312) +7 other tests skip
>      * igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-spr-indfb-onoff:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4141) +18 other tests skip
>      * igt@kms_frontbuffer_tracking@fbc-argb161616f-draw-mmap-wc:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7061 / Intel XE#7356)
>      * igt@kms_frontbuffer_tracking@fbcdrrs-1p-primscrn-indfb-pgflip-blt:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5800 / Intel XE#6312) +6
>             other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrshdr-rgb565-draw-blt:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2311) +78 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcdrrshdr-tiling-y:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7399) +1 other test skip
>      * igt@kms_frontbuffer_tracking@fbchdr-1p-offscreen-pri-shrfb-draw-render:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7865) +9 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-abgr161616f-draw-blt:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7061) +1 other test skip
>      * igt@kms_frontbuffer_tracking@fbchdr-argb161616f-draw-render:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7061) +6 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-abgr161616f-draw-render:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7061 / Intel XE#7356) +8
>             other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-tiling-y:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2352 / Intel XE#7399) +1
>             other test skip
>      * igt@kms_frontbuffer_tracking@hdr-2p-primscrn-cur-indfb-draw-mmap-wc:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5812) +33 other tests skip
>      * igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-pri-shrfb-draw-render:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2313) +68 other tests skip
>      * igt@kms_joiner@basic-big-joiner:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6901)
>      * igt@kms_joiner@basic-max-non-joiner:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5873)
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4298 / Intel XE#5873)
>      * igt@kms_joiner@invalid-modeset-force-ultra-joiner:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6911 / Intel XE#7466)
>      * igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7173)
>      * igt@kms_multipipe_modeset@basic-max-pipe-crc-check:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7591)
>      * igt@kms_plane@pixel-format-y-tiled-ccs-modifier-source-clamping:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7283) +8 other tests skip
>      * igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-cc-modifier:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7283) +1 other test skip
>      * igt@kms_plane_multiple@2x-tiling-none:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#4596 / Intel XE#5854)
>      * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9779) +3 other tests skip
>      * igt@kms_plane_scaling@plane-upscale-max-crc-y-tiled:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9779)
>      * igt@kms_pm_backlight@basic-brightness:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7376 / Intel XE#7760 / Intel
>             XE#870)
>      * igt@kms_pm_rpm@dpms-mode-unset-lpsp:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1439 / Intel XE#7402 / Intel
>             XE#836)
>      * igt@kms_pm_rpm@modeset-lpsp-stress:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1439 / Intel XE#3141 / Intel
>             XE#7383 / Intel XE#836)
>      * igt@kms_psr2_sf@fbc-pr-overlay-plane-update-continuous-sf:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7304) +1 other test skip
>      * igt@kms_psr2_sf@psr2-primary-plane-update-sf-dmg-area-big-fb:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1489) +11 other tests skip
>      * igt@kms_psr2_su@frontbuffer-xrgb8888:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7413)
>      * igt@kms_psr2_su@page_flip-p010:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2387 / Intel XE#7429) +1
>             other test skip
>      * igt@kms_psr@fbc-psr2-basic:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2234 / Intel XE#2850) +11
>             other tests skip
>      * igt@kms_psr@fbc-psr2-primary-page-flip@edp-1:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#1406 / Intel XE#5835) +1
>             other test skip
>      * igt@kms_psr@pr-basic:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#1406) +1 other test skip
>      * igt@kms_psr@psr2-primary-render:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2234)
>      * igt@kms_rotation_crc@primary-4-tiled-reflect-x-0:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5821) +1 other test skip
>      * igt@kms_rotation_crc@primary-rotation-90:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#3904 / Intel XE#7342) +3
>             other tests skip
>      * igt@kms_rotation_crc@primary-y-tiled-reflect-x-0:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2330 / Intel XE#5813)
>      * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-0:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5813)
>      * igt@kms_sharpness_filter@invalid-filter-with-scaling-mode:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6503) +5 other tests skip
>      * igt@kms_vblank@ts-continuation-suspend:
> 
>           * shard-bmg: NOTRUN -> DMESG-WARN (Intel XE#9906) +16 other tests
>             dmesg-warn
>      * igt@kms_vrr@flip-dpms@pipe-a-edp-1:
> 
>           * shard-ptl: PASS -> FAIL (Intel XE#4227 / Intel XE#7397) +1 other
>             test fail
>      * igt@kms_vrr@lobf:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2168 / Intel XE#7444)
>      * igt@kms_vrr@max-min:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#1499 / Intel XE#9271) +2
>             other tests skip
>      * igt@xe_compute@ccs-mode-compute-kernel:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6599)
>      * igt@xe_compute@eu-busy-10s:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6599)
>      * igt@xe_create@multigpu-create-massive-size:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2504 / Intel XE#7319 / Intel
>             XE#7350)
>      * igt@xe_cw_post_sync@walker-post-sync:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8608)
>      * igt@xe_err_injection@inject_core_compute_uncorr_error:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#9769)
>      * igt@xe_evict@evict-cm-threads-small-multi-queue:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8370) +1 other test skip
>      * igt@xe_evict@evict-mixed-threads-large-multi-vm:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5764) +4 other tests skip
>      * igt@xe_exec_balancer@once-cm-parallel-userptr:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#7482) +8 other tests skip
>      * igt@xe_exec_basic@multigpu-many-execqueues-many-vm-bindexecqueue-userptr:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2322 / Intel XE#7372) +8
>             other tests skip
>      * igt@xe_exec_basic@multigpu-many-execqueues-many-vm-bindexecqueue-userptr-rebind:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#5575 / Intel XE#7484) +5
>             other tests skip
>      * igt@xe_exec_fault_mode@many-multi-queue-userptr-invalidate-race-prefetch:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8374) +2 other tests skip
>      * igt@xe_exec_fault_mode@twice-multi-queue-imm:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8374) +15 other tests skip
>      * igt@xe_exec_mix_modes@exec-multi-queue-spinner-interrupted-lr:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#9003)
>      * igt@xe_exec_multi_queue@few-execs-basic-smem:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8364) +15 other tests skip
>      * igt@xe_exec_multi_queue@two-queues-priority:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8364) +38 other tests skip
>      * igt@xe_exec_reset@multi-queue-gt-reset:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8369) +2 other tests skip
>      * igt@xe_exec_reset@multi-queue-long-spin-many-queue-switch:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8369)
>      * igt@xe_exec_threads@threads-multi-queue-cm-userptr:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8378) +2 other tests skip
>      * igt@xe_exec_threads@threads-multi-queue-many-groups:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8780)
>      * igt@xe_exec_threads@threads-multi-queue-mixed-shared-vm-userptr-rebind:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8378) +13 other tests skip
>      * igt@xe_mmap@small-bar:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#586 / Intel XE#7323 / Intel
>             XE#7384)
>      * igt@xe_multigpu_svm@mgpu-pagefault-basic:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#6964) +5 other tests skip
>      * igt@xe_multigpu_svm@mgpu-xgpu-access-basic:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6964)
>      * igt@xe_page_reclaim@prl-max-entries:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7793) +4 other tests skip
>      * igt@xe_pat@pat-index-xelp:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2245 / Intel XE#7590)
>      * igt@xe_pat@pat-index-xelpg:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2236 / Intel XE#7590)
>      * igt@xe_pat@pat-sw-hw-suspend:
> 
>           * shard-ptl: NOTRUN -> FAIL (Intel XE#7695)
>      * igt@xe_peer2peer@write:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2427 / Intel XE#6953 / Intel
>             XE#7326 / Intel XE#7353)
>      * igt@xe_pm@d3cold-mmap-system:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#2284 / Intel XE#7370) +2
>             other tests skip
>      * igt@xe_pm@d3hot-i2c:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#5742 / Intel XE#7328 / Intel
>             XE#7400)
>      * igt@xe_pm@s3-basic:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#6867)
>      * igt@xe_pm@s4-basic-exec:
> 
>           * shard-ptl: PASS -> ABORT (Intel XE#9362) +1 other test abort
>      * igt@xe_pm@s4-multiple-execs:
> 
>           * shard-ptl: PASS -> DMESG-WARN (Intel XE#7727)
>      * igt@xe_pm@s4-vm-bind-unbind-all:
> 
>           * shard-lnl: PASS -> ABORT (Intel XE#9362)
>      * igt@xe_prefetch_fault@l2-prefetch-fault:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#8815)
>      * igt@xe_prefetch_fault@l2-prefetch-fault-svm:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8815)
>      * igt@xe_prefetch_fault@prefetch-fault-svm:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#7599)
>      * igt@xe_pxp@display-pxp-fb:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#4733 / Intel XE#7417) +3
>             other tests skip
>      * igt@xe_query@multigpu-query-invalid-query:
> 
>           * shard-bmg: NOTRUN -> SKIP (Intel XE#944) +1 other test skip
>      * igt@xe_sriov_flr@flr-vf1-clear:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#6569)
>      * igt@xe_sriov_flr@flr-vfs-parallel:
> 
>           * shard-bmg: PASS -> FAIL (Intel XE#6569)
>      * igt@xe_survivability@runtime-survivability:
> 
>           * shard-ptl: NOTRUN -> SKIP (Intel XE#8415 / Intel XE#8432)
>      * igt@xe_vm@bind-array-enobufs:
> 
>           * shard-bmg: NOTRUN -> FAIL (Intel XE#9424)
>      * igt@xe_wedged@basic-wedged:
> 
>           * shard-ptl: NOTRUN -> DMESG-WARN (Intel XE#8963)
>           * shard-bmg: NOTRUN -> DMESG-WARN (Intel XE#8963)
> 
>     Possible fixes
> 
>      * igt@kms_flip@flip-vs-expired-vblank@a-edp1:
> 
>           * shard-lnl: FAIL (Intel XE#301) -> PASS +1 other test pass
>      * igt@kms_hdr@invalid-hdr:
> 
>           * shard-bmg: SKIP (Intel XE#1503) -> PASS
>      * igt@kms_vrr@flip-basic:
> 
>           * shard-lnl: FAIL (Intel XE#4227 / Intel XE#7397) -> PASS +1 other
>             test pass
>      * igt@xe_exec_reset@long-spin-comp-reuse-many-preempt-threads:
> 
>           * shard-ptl: FAIL (Intel XE#7850) -> PASS
>      * igt@xe_oa@create-destroy-userspace-config:
> 
>           * shard-bmg: ABORT -> PASS +4 other tests pass
>      * igt@xe_pm@s4-exec-after:
> 
>           * shard-ptl: ABORT (Intel XE#9476) -> PASS
>      * igt@xe_pm@s4-mocs:
> 
>           * shard-ptl: ABORT (Intel XE#9362) -> PASS
>      * igt@xe_sriov_flr@flr-each-isolation:
> 
>           * shard-bmg: FAIL (Intel XE#6569) -> PASS
> 
>     Warnings
> 
>      * igt@kms_bw@linear-tiling-4-displays-target-1920x1080p:
> 
>           * shard-bmg: ABORT -> SKIP (Intel XE#367)
>      * igt@kms_flip@flip-vs-suspend:
> 
>           * shard-bmg: ABORT -> DMESG-WARN (Intel XE#9906) +2 other tests
>             dmesg-warn
> 
> Build changes
> 
>      * IGT: IGT_9227 -> IGTPW_16263
>      * Linux: xe-6296-6c52f47aacb26f5876a49f010c8d5a97b7a9a321 ->
>        xe-6297-a6654a9826252d6fb3e62c97eda441704d6591c1
> 
>    IGTPW_16263: 16263
>    IGT_9227: 9227
>    xe-6296-6c52f47aacb26f5876a49f010c8d5a97b7a9a321:
>    6c52f47aacb26f5876a49f010c8d5a97b7a9a321
>    xe-6297-a6654a9826252d6fb3e62c97eda441704d6591c1:
>    a6654a9826252d6fb3e62c97eda441704d6591c1
