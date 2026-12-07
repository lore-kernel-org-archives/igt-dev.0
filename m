Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BDE606A31D
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 10:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EjbxDQ77
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91EE610F1D7;
	Mon,  7 Dec 2026 10:39:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF2BF10E00E
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 10:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796639894; x=1828175894;
 h=date:from:to:subject:message-id:references:mime-version:
 in-reply-to; bh=2WL+JmFgXZnZEZiyw+ekRpth+cbjg1KdpJD5UJUgD5o=;
 b=EjbxDQ77MkJ0NFf/zQD65aVs0bUy5dFd/KqBpp7dAfnggnutJU6N511F
 +37WePCtVIKtAAdNBVAbY+TwaSGP1ibXZLymNmTlHoosP9dM41tbfCy/n
 ZoYAAj8fSZFkeywqUnkNuGHOSKJ4oaUEyliG1EeUp5Q8HI7LgowtBm+Sy
 sLd8vmMy6evSHCMk+p6vdmDa0UpEbnybeuC9Z0AqH7SADx0ZDT1woBJKp
 OIHPA0LhboDeyf/EFPGjna4Hx7/jkeioEg7gWyIB9lMb9wzacDj+Eq6J+
 MaTJZiebHiQGYnlXB4ssCTv2UwOoOQ2Qm8IRC0vm+yyiOGaRp0OM8Pcyq A==;
X-CSE-ConnectionGUID: B7NXSCU9Q7aFwVRpeOBDiQ==
X-CSE-MsgGUID: xhWVGOQhTuOPUQuldH4cbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="173563"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="173563"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:38:13 -0800
X-CSE-ConnectionGUID: RPdr7ri+T12oQLlghsLExQ==
X-CSE-MsgGUID: 5N9HAbZ7TgmIy4+ZAtJQnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14670060"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.237])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:38:13 -0800
Date: Mon, 7 Dec 2026 11:38:10 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: igt-dev@lists.freedesktop.org
Subject: Re: =?utf-8?Q?=E2=9C=97_i915=2ECI=2EFull=3A_failure_fo?=
 =?utf-8?Q?r?= lib/intel_chipset: Check pci device class for default device
Message-ID: <sy6lglnhfzvsl4pzhnr2bsv5s2ph46iqho5d5z65cgdwyarbkx@2jahg5ol5njl>
References: <20261203172547.1445863-2-zbigniew.kempczynski@intel.com>
 <179644207158.46084.4513543825264367870@8b00d9f022d5>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179644207158.46084.4513543825264367870@8b00d9f022d5>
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

On Sat, Dec 05, 2026 at 03:41:11AM +0000, Patchwork wrote:
>    Patch Details
> 
>    Series:  lib/intel_chipset: Check pci device class for default device    
>    URL:     https://patchwork.freedesktop.org/series/180449/                
>    State:   failure                                                         
>    Details: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16263/index.html 
> 
>         CI Bug Log - changes from CI_DRM_19670_full -> IGTPW_16263_full
> 
> Summary
> 
>    FAILURE
> 
>    Serious unknown changes coming with IGTPW_16263_full absolutely need to be
>    verified manually.
> 
>    If you think the reported changes have nothing to do with the changes
>    introduced in IGTPW_16263_full, please notify your bug team
>    (I915-ci-infra@lists.freedesktop.org) to allow them
>    to document this new failure mode, which will reduce false positives in
>    CI.
> 
>    External URL:
>    https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16263/index.html
> 
> Participating hosts (9 -> 8)
> 
>    Missing (1): shard-snb
> 
> Possible new issues
> 
>    Here are the unknown changes that may have been introduced in
>    IGTPW_16263_full:
> 
>   IGT changes
> 
>     Possible regressions
> 
>      * igt@perf_pmu@all-busy-idle-check-all:
>           * shard-dg2: PASS -> FAIL
>           * shard-dg1: PASS -> FAIL
>           * shard-mtlp: PASS -> FAIL

Unrelated to the change.

--
Zbigniew

> 
> Known issues
> 
>    Here are the changes found in IGTPW_16263_full that come from known
>    issues:
> 
>   IGT changes
> 
>     Issues hit
> 
>      * igt@api_intel_bb@blit-reloc-keep-cache:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#8411)
>      * igt@api_intel_bb@blit-reloc-purge-cache:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#8411) +2 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#8411) +1 other test skip
>      * igt@api_intel_bb@crc32:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#6230)
>      * igt@device_reset@cold-reset-bound:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#11078)
>           * shard-dg2: NOTRUN -> SKIP (i915#11078)
>      * igt@gem_basic@multigpu-create-close:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#7697)
>           * shard-glk11: NOTRUN -> SKIP (i915#17697)
>      * igt@gem_caching@reads:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4873) +1 other test skip
>      * igt@gem_ccs@block-multicopy-inplace:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3555 / i915#9323)
>           * shard-dg1: NOTRUN -> SKIP (i915#3555 / i915#9323)
>           * shard-mtlp: NOTRUN -> SKIP (i915#3555 / i915#9323)
>      * igt@gem_ccs@ctrl-surf-copy:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17499) +3 other tests skip
>      * igt@gem_ccs@suspend-resume:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17499)
>      * igt@gem_change_handle@new_handle_equals_old_handle:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17971) +1 other test skip
>      * igt@gem_change_handle@new_handle_exceeds_int_max:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17971) +3 other tests skip
>      * igt@gem_change_handle@new_handle_taken:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17971) +3 other tests skip
>      * igt@gem_change_handle@sanity:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17971)
>           * shard-dg2: NOTRUN -> SKIP (i915#17971) +1 other test skip
>           * shard-dg1: NOTRUN -> SKIP (i915#17971)
>           * shard-mtlp: NOTRUN -> SKIP (i915#17971)
>      * igt@gem_close_race@multigpu-basic-process:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#7697)
>      * igt@gem_close_race@multigpu-basic-threads:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17568)
>      * igt@gem_compute@compute-square:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17552)
>      * igt@gem_create@create-ext-cpu-access-sanity-check:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17513)
>      * igt@gem_ctx_isolation@preservation-s3@rcs0:
> 
>           * shard-mtlp: PASS -> FAIL (i915#17176) +2 other tests fail
>      * igt@gem_ctx_isolation@preservation-s3@vcs1:
> 
>           * shard-mtlp: PASS -> ABORT (i915#17146)
>      * igt@gem_ctx_param@set-priority-not-supported:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17444)
>      * igt@gem_ctx_persistence@engines-hang@bcs0:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17527)
>      * igt@gem_ctx_persistence@heartbeat-hostile:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#8555)
>      * igt@gem_ctx_sseu@engines:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#280)
>      * igt@gem_ctx_sseu@mmap-args:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#280)
>      * igt@gem_exec_balancer@bonded-pair:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4771)
>      * igt@gem_exec_balancer@bonded-sync:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4771)
>      * igt@gem_exec_balancer@parallel-balancer:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#4525)
>      * igt@gem_exec_balancer@parallel-bb-first:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17547)
>      * igt@gem_exec_balancer@parallel-ordering:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17547) +1 other test skip
>      * igt@gem_exec_balancer@sliced:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4812)
>      * igt@gem_exec_endless@dispatch@bcs0:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17571)
>      * igt@gem_exec_fence@submit67:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4812)
>      * igt@gem_exec_flush@basic-uc-set-default:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3539) +1 other test skip
>      * igt@gem_exec_flush@basic-wb-prw-default:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3539 / i915#4852) +2 other tests
>             skip
>      * igt@gem_exec_params@rsvd2-dirt:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17565)
>      * igt@gem_exec_params@secure-non-root:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17523)
>           * shard-dg2: NOTRUN -> SKIP (i915#17416)
>           * shard-rkl: NOTRUN -> SKIP (i915#17416)
>           * shard-dg1: NOTRUN -> SKIP (i915#17416)
>           * shard-mtlp: NOTRUN -> SKIP (i915#17416)
>      * igt@gem_exec_reloc@basic-cpu-read:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#3281)
>      * igt@gem_exec_reloc@basic-gtt-cpu-active:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3281) +14 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#3281) +2 other tests skip
>      * igt@gem_exec_reloc@basic-gtt-noreloc:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#3281) +7 other tests skip
>      * igt@gem_exec_reloc@basic-gtt-read:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3281) +8 other tests skip
>      * igt@gem_exec_schedule@reorder-wide:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4537 / i915#4812) +1 other test
>             skip
>      * igt@gem_exec_suspend@basic-s0:
> 
>           * shard-rkl: PASS -> INCOMPLETE (i915#13356) +1 other test
>             incomplete
>      * igt@gem_fence_thrash@bo-write-verify-y:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4860) +3 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#4860)
>      * igt@gem_fenced_exec_thrash@too-many-fences:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4860) +1 other test skip
>      * igt@gem_lmem_swapping@basic:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17503) +2 other tests skip
>      * igt@gem_lmem_swapping@massive:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#4613) +1 other test skip
>      * igt@gem_lmem_swapping@parallel-random:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17503 / i915#4613) +1 other test
>             skip
>      * igt@gem_lmem_swapping@smem-oom:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#4613) +3 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#4613) +1 other test skip
>           * shard-glk10: NOTRUN -> SKIP (i915#17503)
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#4613)
>      * igt@gem_madvise@dontneed-before-exec:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#3282) +5 other tests skip
>      * igt@gem_mmap@basic:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#4083)
>      * igt@gem_mmap_gtt@coherency:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17582)
>      * igt@gem_mmap_wc@bad-offset:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4083) +2 other tests skip
>      * igt@gem_mmap_wc@copy:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4083) +2 other tests skip
>      * igt@gem_pread@self:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#3282)
>      * igt@gem_pwrite@basic-exhaustion:
> 
>           * shard-glk: NOTRUN -> WARN (i915#14702 / i915#2658)
>      * igt@gem_pxp@create-regular-buffer:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17521)
>      * igt@gem_pxp@create-regular-context-2:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17521) +3 other tests skip
>      * igt@gem_pxp@dmabuf-shared-protected-dst-is-context-refcounted:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4270) +5 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#4270)
>      * igt@gem_pxp@hw-rejects-pxp-context:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#13717)
>      * igt@gem_readwrite@beyond-eob:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3282) +5 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#3282) +2 other tests skip
>      * igt@gem_render_copy@linear-to-vebox-y-tiled:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#8428) +3 other tests skip
>      * igt@gem_render_copy@yf-tiled-ccs-to-linear:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#5190 / i915#8428) +3 other tests
>             skip
>      * igt@gem_render_copy@yf-tiled-to-vebox-x-tiled:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17492)
>      * igt@gem_set_tiling_vs_pwrite:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3282) +8 other tests skip
>      * igt@gem_softpin@evict-snoop:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17551)
>      * igt@gem_softpin@evict-snoop-interruptible:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17551)
>      * igt@gem_softpin@noreloc-s3:
> 
>           * shard-glk: PASS -> INCOMPLETE (i915#13356 / i915#13809 /
>             i915#16193)
>      * igt@gem_tiled_pread_basic@basic:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15656)
>      * igt@gem_tiled_pread_pwrite:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4079) +1 other test skip
>      * igt@gem_userptr_blits@coherency-sync:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17433 / i915#3297)
>           * shard-tglu: NOTRUN -> SKIP (i915#17433 / i915#3297)
>           * shard-mtlp: NOTRUN -> SKIP (i915#3297) +2 other tests skip
>      * igt@gem_userptr_blits@coherency-unsync:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17507)
>      * igt@gem_userptr_blits@invalid-mmap-offset-unsync:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3297) +1 other test skip
>      * igt@gem_userptr_blits@map-fixed-invalidate-busy:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3297 / i915#4880)
>           * shard-dg1: NOTRUN -> SKIP (i915#3297 / i915#4880)
>      * igt@gem_userptr_blits@readonly-unsync:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17507)
>           * shard-tglu: NOTRUN -> SKIP (i915#3297)
>      * igt@gen3_render_linear_blits:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17455) +2 other tests skip
>      * igt@gen3_render_tiledy_blits:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17578)
>      * igt@gen7_exec_parse@basic-offset:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17505) +2 other tests skip
>      * igt@gen7_exec_parse@oacontrol-tracking:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17455) +5 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#17455)
>      * igt@gen9_exec_parse@bb-chained:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#2527)
>           * shard-mtlp: NOTRUN -> SKIP (i915#2856)
>      * igt@gen9_exec_parse@bb-oversize:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#16871)
>      * igt@gen9_exec_parse@bb-start-far:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#2856) +3 other tests skip
>      * igt@gen9_exec_parse@cmd-crossing-page:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#2527 / i915#2856) +1 other test
>             skip
>      * igt@gen9_exec_parse@secure-batches:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#2527)
>      * igt@i915_drm_fdinfo@all-busy-idle-check-all:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#14123)
>      * igt@i915_drm_fdinfo@most-busy-idle-check-all:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#14073) +6 other tests skip
>      * igt@i915_drm_fdinfo@most-busy-idle-check-all@vecs1:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#14073) +23 other tests skip
>      * igt@i915_module_load@fault-injection@intel_connector_register:
> 
>           * shard-glk11: NOTRUN -> ABORT (i915#15342) +1 other test abort
>      * igt@i915_module_load@fault-injection@intel_gt_init-enodev:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17600) +4 other tests skip
>      * igt@i915_pm_freq_api@freq-suspend@gt1:
> 
>           * shard-mtlp: PASS -> FAIL (i915#17828) +2 other tests fail
>      * igt@i915_pm_freq_mult@media-freq:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17699) +1 other test skip
>      * igt@i915_pm_freq_mult@media-freq@gt0:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#6590) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#6590) +1 other test skip
>      * igt@i915_pm_freq_mult@media-freq@gt1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#6590) +2 other tests skip
>      * igt@i915_pm_rc6_residency@media-rc6-accuracy:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#16080 / i915#16166)
>           * shard-dg1: NOTRUN -> SKIP (i915#16080 / i915#16166)
>           * shard-mtlp: NOTRUN -> SKIP (i915#16080 / i915#16166)
>           * shard-glk: NOTRUN -> SKIP (i915#17541)
>           * shard-dg2: NOTRUN -> SKIP (i915#16080 / i915#16166)
>      * igt@i915_pm_rc6_residency@rc6-idle:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17690)
>      * igt@i915_pm_rpm@gem-execbuf-stress-pc8:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#17450)
>      * igt@i915_pm_sseu@full-enable:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#4387)
>      * igt@i915_query@query-topology-coherent-slice-mask:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#6188)
>           * shard-dg2: NOTRUN -> SKIP (i915#6188)
>      * igt@i915_query@test-query-geometry-subslices:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#5723)
>           * shard-glk11: NOTRUN -> SKIP (i915#17673)
>      * igt@i915_suspend@debugfs-reader:
> 
>           * shard-mtlp: PASS -> FAIL (i915#17170 / i915#17171)
>      * igt@i915_suspend@fence-restore-untiled:
> 
>           * shard-rkl: PASS -> INCOMPLETE (i915#4817)
>      * igt@i915_suspend@forcewake:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#13356 / i915#16182 /
>             i915#4817)
>      * igt@kms_addfb_basic@addfb25-framebuffer-vs-set-tiling:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4212) +2 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#4212)
>      * igt@kms_addfb_basic@addfb25-x-tiled-legacy:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4212) +2 other tests skip
>      * igt@kms_async_flips@alternate-sync-async-flip-atomic@pipe-a-hdmi-a-1:
> 
>           * shard-glk: PASS -> FAIL (i915#14888) +1 other test fail
>      * igt@kms_async_flips@async-flip-suspend-resume:
> 
>           * shard-rkl: PASS -> INCOMPLETE (i915#12761)
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#12761 / i915#13356)
>      * igt@kms_async_flips@async-flip-suspend-resume@pipe-a-hdmi-a-2:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#12761 / i915#13356 /
>             i915#14995)
>           * shard-rkl: NOTRUN -> INCOMPLETE (i915#12761)
>      * igt@kms_async_flips@async-flip-with-page-flip-events-linear:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17562)
>      * igt@kms_atomic@atomic-plane-damage:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17485)
>      * igt@kms_atomic@plane-primary-overlay-mutable-zpos:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17485)
>      * igt@kms_atomic_transition@plane-all-modeset-transition-fencing-internal-panels:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#1769 / i915#3555)
>      * igt@kms_atomic_transition@plane-all-modeset-transition-internal-panels:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#1769 / i915#3555)
>      * igt@kms_atomic_transition@plane-all-modeset-transition-internal-panels@pipe-a-edp-1:
> 
>           * shard-mtlp: PASS -> FAIL (i915#5956) +1 other test fail
>      * igt@kms_big_fb@4-tiled-16bpp-rotate-180:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#4538 / i915#5286) +1 other test
>             skip
>      * igt@kms_big_fb@4-tiled-64bpp-rotate-90:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17431) +4 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#17431) +1 other test skip
>      * igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17432 / i915#5286) +3 other
>             tests skip
>           * shard-glk11: NOTRUN -> SKIP (i915#17478) +2 other tests skip
>      * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip:
> 
>           * shard-mtlp: PASS -> FAIL (i915#15733 / i915#5138)
>      * igt@kms_big_fb@linear-64bpp-rotate-270:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17500) +2 other tests skip
>      * igt@kms_big_fb@linear-64bpp-rotate-90:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17431 / i915#3638) +2 other tests
>             skip
>      * igt@kms_big_fb@linear-max-hw-stride-32bpp-rotate-180-hflip:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#3828) +1 other test skip
>      * igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-0-hflip:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3828)
>      * igt@kms_big_fb@x-tiled-32bpp-rotate-90:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17431 / i915#3638)
>      * igt@kms_big_fb@x-tiled-64bpp-rotate-270:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17500) +2 other tests skip
>      * igt@kms_big_fb@x-tiled-max-hw-stride-64bpp-rotate-0-hflip:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17500) +7 other tests skip
>      * igt@kms_big_fb@y-tiled-8bpp-rotate-90:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4538 / i915#5190) +9 other tests
>             skip
>           * shard-dg1: NOTRUN -> SKIP (i915#3638)
>           * shard-tglu: NOTRUN -> SKIP (i915#17431) +2 other tests skip
>      * igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-0-hflip:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#17432) +5 other tests skip
>      * igt@kms_big_fb@yf-tiled-64bpp-rotate-90:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#4538) +3 other tests skip
>      * igt@kms_big_fb@yf-tiled-8bpp-rotate-180:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17478) +2 other tests skip
>      * igt@kms_big_fb@yf-tiled-8bpp-rotate-270:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17432) +6 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#4538)
>      * igt@kms_big_fb@yf-tiled-addfb-size-offset-overflow:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17432)
>      * igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-hflip-async-flip:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17478) +4 other tests skip
>      * igt@kms_ccs@bad-aux-stride-y-tiled-gen12-rc-ccs@pipe-c-hdmi-a-2:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17490 / i915#17491) +13 other
>             tests skip
>      * igt@kms_ccs@bad-pixel-format-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17490 / i915#17491) +9 other
>             tests skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#12313)
>      * igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs-cc@pipe-c-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14098 / i915#6095) +46 other
>             tests skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-mtl-mc-ccs@pipe-a-hdmi-a-2:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17491) +40 other tests skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#6095) +66 other tests skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs@pipe-d-hdmi-a-1:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#10307 / i915#10434 / i915#6095)
>             +1 other test skip
>      * igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-mc-ccs@pipe-a-hdmi-a-1:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17491) +6 other tests skip
>      * igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17490 / i915#17491) +1 other
>             test skip
>      * igt@kms_ccs@crc-primary-basic-yf-tiled-ccs@pipe-c-hdmi-a-1:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17491) +34 other tests skip
>      * igt@kms_ccs@crc-primary-rotation-180-4-tiled-dg2-rc-ccs-cc:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#6095) +89 other tests skip
>      * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-mc-ccs@pipe-a-hdmi-a-3:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#10307 / i915#6095) +147 other
>             tests skip
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-rc-ccs@pipe-c-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14098 / i915#14544 / i915#6095)
>             +8 other tests skip
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-lnl-ccs:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17525)
>           * shard-rkl: NOTRUN -> SKIP (i915#12805)
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-b-edp-1:
> 
>           * shard-mtlp: NOTRUN -> FAIL (i915#17158)
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-c-edp-1:
> 
>           * shard-mtlp: NOTRUN -> INCOMPLETE (i915#15582) +1 other test
>             incomplete
>      * igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs:
> 
>           * shard-rkl: PASS -> INCOMPLETE (i915#14694 / i915#15582)
>      * igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc@pipe-c-hdmi-a-3:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#6095) +17 other tests skip
>      * igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs@pipe-a-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> INCOMPLETE (i915#14694 / i915#15582)
>      * igt@kms_ccs@crc-primary-suspend-yf-tiled-ccs:
> 
>           * shard-glk10: NOTRUN -> INCOMPLETE (i915#13356 / i915#15582) +1
>             other test incomplete
>      * igt@kms_ccs@random-ccs-data-4-tiled-dg2-mc-ccs@pipe-c-edp-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#6095) +54 other tests skip
>      * igt@kms_ccs@random-ccs-data-4-tiled-lnl-ccs:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17525) +1 other test skip
>           * shard-rkl: NOTRUN -> SKIP (i915#12313)
>      * igt@kms_ccs@random-ccs-data-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#6095) +8 other tests
>             skip
>      * igt@kms_ccs@random-ccs-data-yf-tiled-ccs@pipe-a-hdmi-a-3:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#6095) +183 other tests skip
>      * igt@kms_cdclk@mode-rejected-max-dotclock:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17550)
>      * igt@kms_cdclk@mode-transition:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3742) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#3742) +2 other tests skip
>      * igt@kms_cdclk@mode-transition-all-outputs:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16017)
>           * shard-dg1: NOTRUN -> SKIP (i915#3742)
>           * shard-mtlp: NOTRUN -> SKIP (i915#16017)
>           * shard-glk10: NOTRUN -> SKIP (i915#17550)
>      * igt@kms_chamelium_audio@dp-audio:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#11151 / i915#7828) +8 other
>             tests skip
>      * igt@kms_chamelium_audio@hdmi-audio:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17483) +1 other test skip
>      * igt@kms_chamelium_color@ctm-0-25:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17427)
>      * igt@kms_chamelium_color@ctm-0-50:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17489)
>      * igt@kms_chamelium_color@ctm-green-to-red:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17427) +6 other tests skip
>      * igt@kms_chamelium_color@degamma:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17427) +5 other tests skip
>      * igt@kms_chamelium_color@gamma:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17489)
>      * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lut1d:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#17427) +2 other tests skip
>           * shard-tglu: NOTRUN -> SKIP (i915#17427) +5 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#17427) +5 other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt709-lim-lut1d:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17497) +1 other test skip
>      * igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17497) +2 other tests skip
>           * shard-tglu: NOTRUN -> SKIP (i915#16471 / i915#17427)
>      * igt@kms_chamelium_color_pipeline@plane-lut1d-pre-ctm3x4:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16471 / i915#17427) +1 other test
>             skip
>      * igt@kms_chamelium_color_pipeline@plane-lut3d-green-only:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16471 / i915#17427)
>      * igt@kms_chamelium_edid@dp-edid-change-during-suspend:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#11151 / i915#7828) +8 other tests
>             skip
>      * igt@kms_chamelium_edid@hdmi-edid-change-during-suspend:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17483) +3 other tests skip
>      * igt@kms_chamelium_edid@hdmi-edid-read:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#11151 / i915#7828) +6 other tests
>             skip
>      * igt@kms_chamelium_edid@hdmi-mode-timings:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17483) +6 other tests skip
>      * igt@kms_chamelium_frames@hdmi-crc-single:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#11151 / i915#14544 / i915#7828)
>      * igt@kms_chamelium_hpd@dp-hpd-after-runtime-suspend-d3hot:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#11151)
>      * igt@kms_chamelium_hpd@dp-hpd-for-each-pipe:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#11151 / i915#7828) +2 other
>             tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#11151 / i915#7828)
>      * igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#11151)
>      * igt@kms_color@background-color@pipe-a-background-color:
> 
>           * shard-glk: NOTRUN -> FAIL (i915#17133) +3 other tests fail
>      * igt@kms_color@deep-color:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#3555 / i915#9979)
>      * igt@kms_color_pipeline@plane-ctm3x4@pipe-a-plane-4:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16990) +11 other tests skip
>      * igt@kms_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17510) +1 other test skip
>      * igt@kms_color_pipeline@plane-lut1d:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17510) +2 other tests skip
>      * igt@kms_color_pipeline@plane-lut1d-post-ctm3x4@pipe-d-plane-5:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#16990) +15 other tests skip
>      * igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-b-plane-4:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16990) +15 other tests skip
>      * igt@kms_content_protection@atomic-dpms:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17508)
>           * shard-dg2: NOTRUN -> SKIP (i915#15865)
>           * shard-rkl: NOTRUN -> SKIP (i915#15865) +1 other test skip
>           * shard-dg1: NOTRUN -> SKIP (i915#15865)
>      * igt@kms_content_protection@atomic-hdcp14:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17508) +1 other test skip
>      * igt@kms_content_protection@atomic-hdcp14@pipe-a-dp-2:
> 
>           * shard-dg2: NOTRUN -> FAIL (i915#15539) +1 other test fail
>      * igt@kms_content_protection@dp-mst-lic-type-0:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17502)
>           * shard-rkl: NOTRUN -> SKIP (i915#15330 / i915#3116)
>      * igt@kms_content_protection@lic-type-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15865) +1 other test skip
>      * igt@kms_content_protection@mei-interface:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15865) +3 other tests skip
>      * igt@kms_cursor_crc@cursor-offscreen-512x170:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#13049)
>      * igt@kms_cursor_crc@cursor-onscreen-128x42:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#8814) +1 other test skip
>      * igt@kms_cursor_crc@cursor-onscreen-512x512:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17533) +1 other test skip
>      * igt@kms_cursor_crc@cursor-onscreen-max-size:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3555) +1 other test skip
>      * igt@kms_cursor_crc@cursor-random-512x512:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#13049) +2 other tests skip
>      * igt@kms_cursor_crc@cursor-rapid-movement-32x32:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3555) +5 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#3555)
>           * shard-mtlp: NOTRUN -> SKIP (i915#3555 / i915#8814)
>           * shard-glk11: NOTRUN -> SKIP (i915#17504)
>      * igt@kms_cursor_crc@cursor-rapid-movement-512x170:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#13049) +1 other test skip
>      * igt@kms_cursor_crc@cursor-sliding-128x42:
> 
>           * shard-rkl: PASS -> FAIL (i915#13566) +4 other tests fail
>      * igt@kms_cursor_crc@cursor-sliding-32x32:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17504)
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#3555)
>      * igt@kms_cursor_crc@cursor-sliding-512x170:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#13049 / i915#3359) +1 other test
>             skip
>      * igt@kms_cursor_crc@cursor-sliding-64x21@pipe-a-hdmi-a-1:
> 
>           * shard-rkl: NOTRUN -> FAIL (i915#13566) +9 other tests fail
>           * shard-tglu: PASS -> FAIL (i915#13566) +4 other tests fail
>      * igt@kms_cursor_legacy@basic-busy-flip-before-cursor-atomic:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#16119 / i915#4213)
>      * igt@kms_cursor_legacy@basic-busy-flip-before-cursor-legacy:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#4103) +1 other test skip
>      * igt@kms_cursor_legacy@cursora-vs-flipb-atomic-transitions-varying-size:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#13046 / i915#17454 / i915#5354)
>             +2 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#17428 / i915#9809)
>      * igt@kms_cursor_legacy@flip-vs-cursor-atomic-transitions:
> 
>           * shard-glk: NOTRUN -> FAIL (i915#15804)
>      * igt@kms_cursor_legacy@modeset-atomic-cursor-hotspot:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#9067)
>           * shard-tglu: NOTRUN -> SKIP (i915#9067)
>           * shard-mtlp: NOTRUN -> SKIP (i915#9067)
>           * shard-glk11: NOTRUN -> SKIP (i915#17549)
>      * igt@kms_dirtyfb@psr-dirtyfb-ioctl:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#9833)
>      * igt@kms_dither@fb-8bpc-vs-panel-6bpc@pipe-a-hdmi-a-1:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3804)
>      * igt@kms_dp_link_training@non-uhbr-mst:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17289)
>      * igt@kms_dp_link_training@non-uhbr-mst-direct-train:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17287)
>           * shard-glk: NOTRUN -> SKIP (i915#17519)
>      * igt@kms_dp_link_training@non-uhbr-sst:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17288)
>      * igt@kms_dp_link_training@uhbr-mst-direct-train:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17477)
>      * igt@kms_dp_link_training@uhbr-sst-tbtalt-train:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17285) +1 other test skip
>      * igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fallback:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17548)
>      * igt@kms_dsc@dsc-fractional-bpp-with-bpc-ultrajoiner:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17458)
>      * igt@kms_dsc@dsc-with-bpc-bigjoiner:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#16361) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#16361) +4 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#16361) +3 other tests skip
>      * igt@kms_dsc@dsc-with-bpc-formats-bigjoiner:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17458) +1 other test skip
>      * igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17458) +3 other tests skip
>      * igt@kms_dsc@dsc-with-formats-bigjoiner:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16361) +2 other tests skip
>      * igt@kms_dsc@dsc-with-output-formats-with-bpc:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16361) +3 other tests skip
>      * igt@kms_fbcon_fbt@psr-suspend:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#16680)
>      * igt@kms_feature_discovery@chamelium:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16084)
>      * igt@kms_feature_discovery@display-2x:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#16081)
>      * igt@kms_feature_discovery@hdr:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16600)
>      * igt@kms_flip@2x-blocking-wf_vblank:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#9934) +9 other tests skip
>      * igt@kms_flip@2x-flip-vs-modeset:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#9934) +2 other tests
>             skip
>      * igt@kms_flip@2x-flip-vs-suspend:
> 
>           * shard-glk11: NOTRUN -> INCOMPLETE (i915#12745 / i915#13356 /
>             i915#17183 / i915#4839)
>      * igt@kms_flip@2x-flip-vs-suspend@ac-hdmi-a1-hdmi-a2:
> 
>           * shard-glk11: NOTRUN -> INCOMPLETE (i915#12745 / i915#13356 /
>             i915#17183)
>      * igt@kms_flip@2x-nonexisting-fb:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#3637 / i915#9934) +6 other tests
>             skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#3637 / i915#9934) +2 other tests
>             skip
>           * shard-dg1: NOTRUN -> SKIP (i915#9934)
>      * igt@kms_flip@2x-single-buffer-flip-vs-dpms-off-vs-modeset:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#9934) +5 other tests skip
>      * igt@kms_flip@flip-vs-fences-interruptible:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#8381) +1 other test skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#8381)
>      * igt@kms_flip@flip-vs-suspend:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#12745 / i915#13356 /
>             i915#17183 / i915#4839)
>      * igt@kms_flip@flip-vs-suspend-interruptible:
> 
>           * shard-mtlp: PASS -> FAIL (i915#17214) +1 other test fail
>      * igt@kms_flip@flip-vs-suspend@a-hdmi-a1:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#12745 / i915#13356 /
>             i915#17183)
>      * igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-64bpp-4tile-upscaling:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17484) +2 other tests skip
>      * igt@kms_flip_scaled_crc@flip-32bpp-xtile-to-64bpp-xtile-downscaling:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17522) +3 other tests skip
>      * igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-downscaling:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17493)
>      * igt@kms_flip_scaled_crc@flip-32bpp-ytileccs-to-64bpp-ytile-downscaling@pipe-a-valid-mode:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17522) +3 other tests skip
>      * igt@kms_flip_scaled_crc@flip-32bpp-ytileccs-to-64bpp-ytile-upscaling:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15643) +1 other test skip
>      * igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-16bpp-4tile-downscaling:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15643) +1 other test skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#3555 / i915#8810 / i915#8813)
>           * shard-glk10: NOTRUN -> SKIP (i915#17484)
>      * igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-16bpp-4tile-downscaling@pipe-a-default-mode:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#8810 / i915#8813)
>      * igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytile-downscaling:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15643 / i915#5190) +3 other tests
>             skip
>      * igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15643) +2 other tests skip
>           * shard-glk11: NOTRUN -> SKIP (i915#17493)
>           * shard-dg2: NOTRUN -> SKIP (i915#15643)
>      * igt@kms_force_connector_basic@force-load-detect:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17465)
>           * shard-tglu: NOTRUN -> SKIP (i915#17452)
>      * igt@kms_frontbuffer_tracking@fbc-1p-primscrn-pri-shrfb-draw-mmap-wc:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#15990 / i915#8708) +3 other tests
>             skip
>      * igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-wc:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15990 / i915#8708) +22 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@fbc-2p-primscrn-spr-indfb-draw-mmap-wc:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15991 / i915#17428 / i915#1825)
>             +21 other tests skip
>      * igt@kms_frontbuffer_tracking@fbc-tiling-y:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#10055)
>           * shard-dg2: NOTRUN -> SKIP (i915#10055) +1 other test skip
>      * igt@kms_frontbuffer_tracking@fbchdr-1p-offscreen-pri-shrfb-draw-pwrite:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15989) +14 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-cur-indfb-onoff:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15989) +21 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-indfb-draw-mmap-cpu:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15989) +25 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-onoff:
> 
>           * shard-rkl: PASS -> SKIP (i915#15989) +4 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-cur-indfb-draw-mmap-gtt:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15990) +9 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-2p-scndscrn-pri-indfb-draw-pwrite:
> 
>           * shard-glk: PASS -> SKIP (i915#17517) +5 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-suspend:
> 
>           * shard-glk10: NOTRUN -> INCOMPLETE (i915#13356 / i915#16056 /
>             i915#16593)
>      * igt@kms_frontbuffer_tracking@fbchdr-tiling-4:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#5439)
>      * igt@kms_frontbuffer_tracking@fbcpsr-1p-offscreen-pri-shrfb-draw-blt:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#15102) +6 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-1p-offscreen-pri-shrfb-draw-mmap-gtt:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15104 / i915#15990) +1 other
>             test skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-spr-indfb-draw-blt:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17482) +84 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-cur-indfb-draw-mmap-gtt:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17428 / i915#1825) +9 other tests
>             skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-pri-shrfb-draw-render:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15991 / i915#5354) +30 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-spr-indfb-draw-mmap-gtt:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17428 / i915#1825)
>             +1 other test skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-pri-indfb-draw-mmap-gtt:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15990 / i915#8708) +4 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-spr-indfb-draw-blt:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17428) +77 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-spr-indfb-move:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17482) +15 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-offscreen-pri-indfb-draw-blt:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#15102) +6 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-shrfb-plflip-blt:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#17428) +10 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-pri-indfb-draw-mmap-wc:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15990) +35 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#15990) +6 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-shrfb-fliptrack-mmap-gtt:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17428) +9 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-pwrite:
> 
>           * shard-dg2: PASS -> SKIP (i915#15989) +11 other tests skip
>      * igt@kms_frontbuffer_tracking@hdr-2p-primscrn-spr-indfb-fullscreen:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15991) +39 other tests skip
>      * igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-spr-indfb-move:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15991 / i915#17428) +28 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@hdr-modesetfrombusy:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#15989) +4 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#15989) +21 other tests skip
>      * igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-mmap-gtt:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17517) +26 other tests skip
>      * igt@kms_frontbuffer_tracking@pipe-fbc-rte:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#9766)
>           * shard-glk: NOTRUN -> SKIP (i915#17534)
>      * igt@kms_frontbuffer_tracking@psr-1p-offscreen-pri-indfb-draw-mmap-gtt:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15102) +46 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-1p-offscreen-pri-indfb-draw-mmap-wc:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15104 / i915#15990) +1 other test
>             skip
>      * igt@kms_frontbuffer_tracking@psr-1p-primscrn-spr-indfb-draw-blt:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15102) +29 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-pri-shrfb-draw-mmap-wc:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17428) +96 other tests skip
>      * igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-cur-indfb-draw-render:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17482) +42 other tests skip
>      * igt@kms_frontbuffer_tracking@psrhdr-farfromfence-mmap-gtt:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15102) +49 other tests skip
>      * igt@kms_hdmi_audio_bw@dpms-audio-recovery:
> 
>           * shard-dg2: PASS -> SKIP (i915#17357)
>      * igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17964)
>           * shard-glk10: NOTRUN -> SKIP (i915#17964)
>      * igt@kms_hdr@bpc-switch:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17498)
>      * igt@kms_hdr@bpc-switch-dpms:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16644 / i915#3555 / i915#8228)
>      * igt@kms_hdr@brightness-with-hdr:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#12713 / i915#16490)
>           * shard-rkl: NOTRUN -> SKIP (i915#12713 / i915#16644)
>           * shard-tglu: NOTRUN -> SKIP (i915#12713)
>      * igt@kms_hdr@invalid-metadata-sizes:
> 
>           * shard-dg2: PASS -> SKIP (i915#16518 / i915#3555 / i915#8228) +1
>             other test skip
>      * igt@kms_hdr@static-swap:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17498) +2 other tests skip
>           * shard-tglu: NOTRUN -> SKIP (i915#3555 / i915#8228)
>      * igt@kms_hdr@static-toggle-suspend:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16518 / i915#3555 / i915#8228)
>           * shard-mtlp: NOTRUN -> SKIP (i915#12713 / i915#16490 / i915#3555 /
>             i915#8228)
>      * igt@kms_joiner@invalid-modeset-big-joiner:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15460)
>      * igt@kms_joiner@invalid-modeset-force-ultra-joiner:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15458) +1 other test skip
>      * igt@kms_mst@mst-suspend-read-crc:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#16451)
>      * igt@kms_panel_fitting@atomic-fastset:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17577)
>           * shard-dg2: NOTRUN -> SKIP (i915#6301)
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#6301)
>           * shard-dg1: NOTRUN -> SKIP (i915#6301)
>      * igt@kms_pipe_b_c_ivb@pipe-b-double-modeset-then-modeset-pipe-c:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17455) +1 other test skip
>      * igt@kms_pipe_stress@stress-xrgb8888-yftiled:
> 
>           * shard-glk11: NOTRUN -> DMESG-WARN (i915#118) +1 other test
>             dmesg-warn
>           * shard-dg2: NOTRUN -> SKIP (i915#14712)
>      * igt@kms_pipe_stress@stress-xrgb8888-ytiled:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#13705)
>      * igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier-source-clamping:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15709)
>      * igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17479) +1 other test skip
>      * igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-modifier:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15709) +4 other tests skip
>           * shard-glk10: NOTRUN -> SKIP (i915#17479)
>      * igt@kms_plane@pixel-format-4-tiled-mtl-mc-ccs-modifier-source-clamping:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15709) +3 other tests skip
>      * igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-cc-modifier:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17479) +1 other test skip
>      * igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-cc-modifier-source-clamping:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15709) +2 other tests skip
>      * igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-4:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17494) +1 other test skip
>      * igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#15709) +1 other test
>             skip
>      * igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-cc-modifier@pipe-b-plane-7:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#16386) +1 other test skip
>      * igt@kms_plane@pixel-format-yf-tiled-ccs-modifier-source-clamping:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#15709)
>      * igt@kms_plane@pixel-format-yf-tiled-modifier@pipe-a-plane-4:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17494) +1 other test skip
>      * igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16112)
>      * igt@kms_plane_lowres@tiling-4:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17509)
>      * igt@kms_plane_multiple@2x-tiling-none:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#13958) +1 other test skip
>      * igt@kms_plane_multiple@2x-tiling-x:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#13958 / i915#14544)
>           * shard-mtlp: NOTRUN -> SKIP (i915#13958)
>      * igt@kms_plane_multiple@tiling-4:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17542)
>      * igt@kms_plane_scaling@2x-scaler-multi-pipe:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17428 / i915#17454) +3 other
>             tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-4-tiled:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17528)
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-rgb565:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17843) +2 other tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-yuyv:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17833) +17 other tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-2-y210:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17843) +17 other tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-4-xv36:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#17843) +11 other tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-xyuv8888:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17878) +8 other tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-yf-tiled:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17832) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#17832)
>      * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17832)
>      * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-y-tiled:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#17832) +1 other test skip
>      * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-rgb565:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17843) +5 other tests skip
>      * igt@kms_pm_backlight@brightness-with-dpms:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#12343)
>      * igt@kms_pm_backlight@fade:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#12343 / i915#9812)
>      * igt@kms_pm_backlight@fade-with-suspend:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#12343 / i915#5354) +1 other test
>             skip
>      * igt@kms_pm_dc@dc5-dpms-negative:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#13441)
>      * igt@kms_pm_dc@dc5-psr:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15948)
>      * igt@kms_pm_dc@dc5-psr-suspend-resume:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17495)
>      * igt@kms_pm_dc@dc5-retention-flops:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3828)
>           * shard-mtlp: NOTRUN -> SKIP (i915#3828)
>           * shard-glk11: NOTRUN -> SKIP (i915#17553)
>      * igt@kms_pm_dc@dc6-psr:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17564)
>      * igt@kms_pm_dc@dc9-dpms:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15739)
>      * igt@kms_pm_lpsp@screens-disabled:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17573)
>      * igt@kms_pm_rpm@dpms-mode-unset-lpsp:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#15073)
>      * igt@kms_pm_rpm@dpms-mode-unset-non-lpsp:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15073)
>      * igt@kms_pm_rpm@dpms-non-lpsp:
> 
>           * shard-rkl: PASS -> SKIP (i915#15073)
>      * igt@kms_pm_rpm@fences-dpms:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4077) +8 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#4077)
>           * shard-mtlp: NOTRUN -> SKIP (i915#4077) +3 other tests skip
>      * igt@kms_pm_rpm@modeset-lpsp:
> 
>           * shard-dg2: PASS -> SKIP (i915#15073) +1 other test skip
>      * igt@kms_pm_rpm@modeset-non-lpsp:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15073) +1 other test skip
>      * igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait:
> 
>           * shard-dg1: PASS -> SKIP (i915#15073)
>           * shard-tglu: NOTRUN -> SKIP (i915#15073)
>      * igt@kms_pm_rpm@modeset-pc8-residency-stress:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17434 / i915#17450) +1 other test
>             skip
>           * shard-tglu: NOTRUN -> SKIP (i915#17434 / i915#17450)
>      * igt@kms_pm_rpm@pc8-residency:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17710)
>      * igt@kms_psr2_sf@fbc-pr-plane-move-sf-dmg-area:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#11520) +4 other tests skip
>      * igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-exceed-sf:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#11520) +7 other tests skip
>      * igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-sf:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#11520 / i915#14544) +2 other
>             tests skip
>      * igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-sf@pipe-a-edp-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#9808)
>      * igt@kms_psr2_sf@pr-cursor-plane-move-continuous-exceed-fully-sf:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#11520) +3 other tests skip
>      * igt@kms_psr2_sf@pr-overlay-plane-move-continuous-exceed-fully-sf:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#11520) +10 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#12316) +5 other tests skip
>      * igt@kms_psr2_sf@pr-overlay-plane-update-continuous-sf:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#11520) +6 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#11520) +1 other test skip
>      * igt@kms_psr2_sf@psr2-primary-plane-update-sf-dmg-area-big-fb:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#11520)
>      * igt@kms_psr2_su@frontbuffer-xrgb8888:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#9683)
>           * shard-mtlp: NOTRUN -> SKIP (i915#4348)
>      * igt@kms_psr2_su@page_flip-nv12:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#9683)
>      * igt@kms_psr2_su@page_flip-xrgb8888:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#9683)
>      * igt@kms_psr@fbc-pr-primary-mmap-gtt:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17480) +7 other tests skip
>      * igt@kms_psr@fbc-psr-cursor-blt@edp-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#9688) +6 other tests skip
>      * igt@kms_psr@fbc-psr-no-drrs:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#9732) +21 other tests skip
>      * igt@kms_psr@fbc-psr-sprite-plane-move:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17480) +17 other tests skip
>      * igt@kms_psr@psr-cursor-blt:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17480) +4 other tests skip
>      * igt@kms_psr@psr-cursor-mmap-cpu:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#1072 / i915#9732) +3 other tests
>             skip
>      * igt@kms_psr@psr-cursor-plane-move:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17480 / i915#9732)
>      * igt@kms_psr@psr2-cursor-blt:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#1072 / i915#9732) +17 other tests
>             skip
>      * igt@kms_psr@psr2-cursor-mmap-gtt:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#1072 / i915#9732) +21 other tests
>             skip
>      * igt@kms_psr@psr2-sprite-mmap-cpu:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#1072 / i915#14544 / i915#9732) +3
>             other tests skip
>      * igt@kms_psr_stress_test@flip-primary-invalidate-overlay:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15949)
>           * shard-tglu: NOTRUN -> SKIP (i915#15949)
>           * shard-glk: NOTRUN -> SKIP (i915#17554) +1 other test skip
>      * igt@kms_rotation_crc@exhaust-fences:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4235)
>      * igt@kms_rotation_crc@primary-4-tiled-reflect-x-0:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#5289)
>      * igt@kms_rotation_crc@primary-y-tiled-reflect-x-90:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15867 / i915#5190)
>           * shard-glk11: NOTRUN -> SKIP (i915#17488)
>      * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17432 / i915#5289)
>           * shard-tglu: NOTRUN -> SKIP (i915#17432 / i915#5289)
>           * shard-mtlp: NOTRUN -> SKIP (i915#15867) +1 other test skip
>      * igt@kms_selftest@drm_framebuffer@drm_test_framebuffer_create:
> 
>           * shard-glk: NOTRUN -> ABORT (i915#13179) +1 other test abort
>      * igt@kms_selftest@drm_framebuffer@drm_test_framebuffer_free:
> 
>           * shard-glk: NOTRUN -> DMESG-FAIL (i915#13179)
>      * igt@kms_setmode@invalid-clone-exclusive-crtc:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17463)
>      * igt@kms_tv_load_detect@load-detect:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17445)
>      * igt@kms_vblank@ts-continuation-dpms-suspend:
> 
>           * shard-mtlp: PASS -> INCOMPLETE (i915#12276) +1 other test
>             incomplete
>      * igt@kms_vrr@flip-basic-fastset:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17520)
>      * igt@kms_vrr@flip-dpms:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15243 / i915#3555)
>           * shard-mtlp: NOTRUN -> SKIP (i915#3555 / i915#8808)
>      * igt@kms_vrr@flip-suspend:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#3555) +5 other tests skip
>      * igt@kms_vrr@seamless-rr-switch-vrr:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#9906)
>      * igt@perf@gen12-mi-rpc:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17536)
>      * igt@perf@gen12-oa-tlb-invalidate:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17536)
>      * igt@perf@global-sseu-config:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#7387)
>      * igt@perf@mi-rpc:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#2434)
>      * igt@perf@per-context-mode-unprivileged:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17704)
>      * igt@perf@unprivileged-single-ctx-counters:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17704)
>      * igt@perf_pmu@busy-double-start@vecs1:
> 
>           * shard-dg2: PASS -> FAIL (i915#4349) +6 other tests fail
>      * igt@perf_pmu@rc6-all-gts:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#8516) +1 other test skip
>      * igt@perf_pmu@rc6-suspend:
> 
>           * shard-glk11: NOTRUN -> INCOMPLETE (i915#13356 / i915#16236)
>      * igt@perf_pmu@rc6@other-idle-gt0:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17583)
>      * igt@perf_pmu@render-node-busy@vcs0:
> 
>           * shard-mtlp: PASS -> FAIL (i915#4349) +3 other tests fail
>      * igt@perf_pmu@render-node-busy@vcs1:
> 
>           * shard-dg1: PASS -> FAIL (i915#4349) +2 other tests fail
>      * igt@prime_udl@share-import:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16420)
>           * shard-mtlp: NOTRUN -> SKIP (i915#16420)
>      * igt@prime_udl@share-import-addfb:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#16420)
>      * igt@prime_vgem@basic-fence-read:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17448 / i915#3291 / i915#3708) +1
>             other test skip
>      * igt@prime_vgem@basic-read:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#3708) +1 other test skip
>      * igt@prime_vgem@coherency-gtt:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17467)
>      * igt@prime_vgem@fence-flip-hang:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17448)
>      * igt@prime_vgem@fence-read-hang:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3708)
> 
>     Possible fixes
> 
>      * igt@gem_ccs@suspend-resume:
> 
>           * shard-dg2: INCOMPLETE (i915#13356 / i915#16348) -> PASS +1 other
>             test pass
>      * igt@gem_exec_suspend@basic-s0:
> 
>           * shard-dg2: INCOMPLETE (i915#13356) -> PASS +1 other test pass
>      * igt@gem_exec_suspend@basic-s4-devices:
> 
>           * shard-mtlp: ABORT (i915#7975) -> PASS +1 other test pass
>      * igt@gem_softpin@allocator-evict:
> 
>           * shard-dg2: INCOMPLETE -> PASS +1 other test pass
>      * igt@gem_workarounds@suspend-resume-context:
> 
>           * shard-rkl: INCOMPLETE (i915#13356 / i915#17880) -> PASS
>      * igt@gem_workarounds@suspend-resume-fd:
> 
>           * shard-glk: INCOMPLETE (i915#13356 / i915#14586) -> PASS
>      * igt@i915_suspend@fence-restore-untiled:
> 
>           * shard-glk: INCOMPLETE (i915#13356 / i915#16182 / i915#4817) ->
>             PASS
>      * igt@kms_async_flips@async-flip-suspend-resume@pipe-d-edp-1:
> 
>           * shard-mtlp: FAIL (i915#17150) -> PASS +1 other test pass
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc@pipe-b-edp-1:
> 
>           * shard-mtlp: INCOMPLETE (i915#15582) -> PASS +1 other test pass
>      * igt@kms_cursor_crc@cursor-sliding-256x85:
> 
>           * shard-rkl: FAIL (i915#13566) -> PASS +2 other tests pass
>      * igt@kms_cursor_crc@cursor-sliding-256x85@pipe-d-hdmi-a-1:
> 
>           * shard-tglu: FAIL (i915#13566) -> PASS +2 other tests pass
>      * igt@kms_dp_link_training@non-uhbr-sst:
> 
>           * shard-dg2: SKIP (i915#17288) -> PASS
>      * igt@kms_flip@flip-vs-suspend:
> 
>           * shard-mtlp: INCOMPLETE (i915#16472 / i915#6113) -> PASS +1 other
>             test pass
>      * igt@kms_flip@flip-vs-suspend-interruptible:
> 
>           * shard-rkl: INCOMPLETE (i915#16276) -> PASS
>      * igt@kms_flip_tiling@flip-change-tiling@pipe-b-edp-1-4-to-linear:
> 
>           * shard-mtlp: DMESG-FAIL (i915#16175) -> PASS +1 other test pass
>      * igt@kms_flip_tiling@flip-change-tiling@pipe-b-edp-1-linear-to-4:
> 
>           * shard-mtlp: FAIL (i915#15733) -> PASS +2 other tests pass
>      * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-shrfb-msflip-blt:
> 
>           * shard-dg2: SKIP (i915#15989) -> PASS +7 other tests pass
>      * igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-pwrite:
> 
>           * shard-rkl: SKIP (i915#15989) -> PASS +9 other tests pass
>      * igt@kms_hdr@bpc-switch-suspend:
> 
>           * shard-mtlp: ABORT (i915#17224) -> PASS +1 other test pass
>      * igt@kms_hdr@static-swap:
> 
>           * shard-dg2: SKIP (i915#16518 / i915#3555 / i915#8228) -> PASS
>      * igt@kms_hdr@static-toggle:
> 
>           * shard-rkl: SKIP (i915#16644 / i915#3555 / i915#8228) -> PASS
>      * igt@kms_pipe_crc_basic@suspend-read-crc:
> 
>           * shard-rkl: INCOMPLETE (i915#12756 / i915#13476) -> PASS
>      * igt@kms_pm_dc@dc5-dpms-suspend-resume:
> 
>           * shard-rkl: INCOMPLETE (i915#16943) -> PASS
>      * igt@kms_pm_rpm@modeset-lpsp-stress:
> 
>           * shard-dg1: SKIP (i915#15073) -> PASS +2 other tests pass
>      * igt@kms_pm_rpm@modeset-non-lpsp:
> 
>           * shard-dg2: SKIP (i915#15073) -> PASS
>      * igt@kms_pm_rpm@modeset-non-lpsp-stress:
> 
>           * shard-rkl: SKIP (i915#15073) -> PASS
>      * igt@kms_vblank@ts-continuation-suspend:
> 
>           * shard-rkl: INCOMPLETE (i915#12276) -> PASS
>      * igt@perf_pmu@busy-hang@vcs1:
> 
>           * shard-mtlp: FAIL (i915#4349) -> PASS +4 other tests pass
>      * igt@perf_pmu@render-node-busy-idle@vcs0:
> 
>           * shard-rkl: FAIL (i915#4349) -> PASS +2 other tests pass
> 
>     Warnings
> 
>      * igt@api_intel_bb@crc32:
> 
>           * shard-rkl: SKIP (i915#6230) -> SKIP (i915#14544 / i915#6230)
>      * igt@api_intel_bb@object-reloc-purge-cache:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#8411) -> SKIP (i915#8411)
>      * igt@gem_change_handle@race_change_export_import:
> 
>           * shard-rkl: SKIP (i915#17971) -> SKIP (i915#14544 / i915#17971) +1
>             other test skip
>      * igt@gem_create@create-ext-set-pat:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#8562) -> SKIP (i915#8562)
>      * igt@gem_ctx_isolation@preservation-s3:
> 
>           * shard-mtlp: FAIL (i915#17176) -> ABORT (i915#17146)
>      * igt@gem_ctx_param@set-priority-not-supported:
> 
>           * shard-rkl: SKIP (i915#17444) -> SKIP (i915#14544 / i915#17444)
>      * igt@gem_ctx_sseu@engines:
> 
>           * shard-rkl: SKIP (i915#280) -> SKIP (i915#14544 / i915#280)
>      * igt@gem_exec_capture@capture-recoverable:
> 
>           * shard-rkl: SKIP (i915#6344) -> SKIP (i915#14544 / i915#6344)
>      * igt@gem_exec_reloc@basic-gtt-cpu:
> 
>           * shard-rkl: SKIP (i915#3281) -> SKIP (i915#14544 / i915#3281) +4
>             other tests skip
>      * igt@gem_exec_reloc@basic-gtt-cpu-noreloc:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#3281) -> SKIP (i915#3281) +1
>             other test skip
>      * igt@gem_lmem_swapping@parallel-random-verify:
> 
>           * shard-rkl: SKIP (i915#4613) -> SKIP (i915#14544 / i915#4613)
>      * igt@gem_lmem_swapping@parallel-random-verify-ccs:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#4613) -> SKIP (i915#4613) +1
>             other test skip
>      * igt@gem_partial_pwrite_pread@reads-snoop:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#3282) -> SKIP (i915#3282)
>      * igt@gem_pread@display:
> 
>           * shard-rkl: SKIP (i915#3282) -> SKIP (i915#14544 / i915#3282) +4
>             other tests skip
>      * igt@gem_set_tiling_vs_blt@tiled-to-untiled:
> 
>           * shard-rkl: SKIP (i915#8411) -> SKIP (i915#14544 / i915#8411)
>      * igt@gem_userptr_blits@coherency-unsync:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#3297) -> SKIP (i915#3297)
>      * igt@gem_userptr_blits@relocations:
> 
>           * shard-rkl: SKIP (i915#3281 / i915#3297) -> SKIP (i915#14544 /
>             i915#3281 / i915#3297)
>      * igt@gen7_exec_parse@batch-without-end:
> 
>           * shard-rkl: SKIP (i915#17455) -> SKIP (i915#14544 / i915#17455) +2
>             other tests skip
>      * igt@gen9_exec_parse@basic-rejected-ctx-param:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#2527) -> SKIP (i915#2527)
>      * igt@i915_pm_freq_api@freq-basic-api:
> 
>           * shard-rkl: SKIP (i915#8399) -> SKIP (i915#14544 / i915#8399)
>      * igt@i915_power@sanity:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#7984) -> SKIP (i915#7984)
>      * igt@kms_atomic@plane-primary-overlay-mutable-zpos:
> 
>           * shard-rkl: SKIP (i915#9531) -> SKIP (i915#14544 / i915#9531)
>      * igt@kms_big_fb@4-tiled-16bpp-rotate-0:
> 
>           * shard-rkl: SKIP (i915#4538 / i915#5286) -> SKIP (i915#14544 /
>             i915#4538 / i915#5286) +4 other tests skip
>      * igt@kms_big_fb@4-tiled-16bpp-rotate-90:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#4538 / i915#5286) -> SKIP
>             (i915#4538 / i915#5286) +3 other tests skip
>      * igt@kms_big_fb@linear-64bpp-rotate-270:
> 
>           * shard-rkl: SKIP (i915#17431 / i915#3638) -> SKIP (i915#14544 /
>             i915#17431 / i915#3638)
>      * igt@kms_big_fb@x-tiled-64bpp-rotate-90:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#17431 / i915#3638) -> SKIP
>             (i915#17431 / i915#3638)
>      * igt@kms_big_fb@yf-tiled-8bpp-rotate-0:
> 
>           * shard-rkl: SKIP (i915#4538) -> SKIP (i915#14544 / i915#4538) +2
>             other tests skip
>      * igt@kms_ccs@bad-pixel-format-4-tiled-mtl-rc-ccs-cc:
> 
>           * shard-rkl: SKIP (i915#14098 / i915#14544 / i915#6095) -> SKIP
>             (i915#14098 / i915#6095) +8 other tests skip
>      * igt@kms_ccs@bad-pixel-format-4-tiled-mtl-rc-ccs-cc@pipe-a-hdmi-a-2:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#6095) -> SKIP (i915#6095) +5
>             other tests skip
>      * igt@kms_ccs@crc-primary-suspend-yf-tiled-ccs:
> 
>           * shard-rkl: SKIP (i915#14098 / i915#6095) -> SKIP (i915#14098 /
>             i915#14544 / i915#6095) +8 other tests skip
>      * igt@kms_ccs@crc-primary-suspend-yf-tiled-ccs@pipe-a-hdmi-a-2:
> 
>           * shard-rkl: SKIP (i915#6095) -> SKIP (i915#14544 / i915#6095) +6
>             other tests skip
>      * igt@kms_chamelium_color@ctm-0-50:
> 
>           * shard-rkl: SKIP (i915#17427) -> SKIP (i915#14544 / i915#17427) +2
>             other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4-lut1d:
> 
>           * shard-rkl: SKIP (i915#16471 / i915#17427) -> SKIP (i915#14544 /
>             i915#16471 / i915#17427) +1 other test skip
>      * igt@kms_chamelium_color_pipeline@plane-lut1d-post-ctm3x4:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#16471 / i915#17427) -> SKIP
>             (i915#16471 / i915#17427) +1 other test skip
>      * igt@kms_chamelium_frames@hdmi-crc-multiple:
> 
>           * shard-rkl: SKIP (i915#11151 / i915#7828) -> SKIP (i915#11151 /
>             i915#14544 / i915#7828) +4 other tests skip
>      * igt@kms_chamelium_frames@hdmi-frame-dump:
> 
>           * shard-rkl: SKIP (i915#11151 / i915#14544 / i915#7828) -> SKIP
>             (i915#11151 / i915#7828) +2 other tests skip
>      * igt@kms_content_protection@dp-mst-lic-type-1:
> 
>           * shard-rkl: SKIP (i915#15330 / i915#3116) -> SKIP (i915#14544 /
>             i915#15330 / i915#3116)
>      * igt@kms_content_protection@dp-mst-type-0:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#15330 / i915#3116) -> SKIP
>             (i915#15330 / i915#3116)
>      * igt@kms_content_protection@lic-type-0-hdcp14:
> 
>           * shard-rkl: SKIP (i915#15865) -> SKIP (i915#14544 / i915#15865)
>      * igt@kms_content_protection@mei-interface:
> 
>           * shard-dg1: SKIP (i915#15865) -> SKIP (i915#9433)
>      * igt@kms_content_protection@uevent-hdcp14:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#15865) -> SKIP (i915#15865)
>      * igt@kms_cursor_crc@cursor-onscreen-512x512:
> 
>           * shard-dg2: SKIP (i915#13049) -> SKIP (i915#13049 / i915#3359)
>      * igt@kms_cursor_crc@cursor-sliding-512x512:
> 
>           * shard-dg2: SKIP (i915#13049 / i915#3359) -> SKIP (i915#13049) +1
>             other test skip
>           * shard-rkl: SKIP (i915#13049 / i915#14544) -> SKIP (i915#13049)
>      * igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy:
> 
>           * shard-rkl: SKIP (i915#17428) -> SKIP (i915#14544 / i915#17428)
>             +45 other tests skip
>      * igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size:
> 
>           * shard-rkl: SKIP (i915#4103) -> SKIP (i915#14544 / i915#4103)
>      * igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#4103) -> SKIP (i915#4103) +2
>             other tests skip
>      * igt@kms_dp_link_training@uhbr-sst:
> 
>           * shard-rkl: SKIP (i915#13748 / i915#14544) -> SKIP (i915#13748)
>      * igt@kms_dsc@dsc-basic:
> 
>           * shard-rkl: SKIP (i915#16361) -> SKIP (i915#14544 / i915#16361) +3
>             other tests skip
>      * igt@kms_dsc@dsc-with-formats-ultrajoiner:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#16361) -> SKIP (i915#16361) +1
>             other test skip
>      * igt@kms_fbcon_fbt@psr-suspend:
> 
>           * shard-rkl: SKIP (i915#16680) -> SKIP (i915#14544 / i915#16680)
>      * igt@kms_feature_discovery@dsc:
> 
>           * shard-rkl: SKIP (i915#16600) -> SKIP (i915#14544 / i915#16600)
>      * igt@kms_flip@2x-single-buffer-flip-vs-dpms-off-vs-modeset:
> 
>           * shard-rkl: SKIP (i915#9934) -> SKIP (i915#14544 / i915#9934) +3
>             other tests skip
>      * igt@kms_flip@flip-vs-suspend-interruptible:
> 
>           * shard-glk: INCOMPLETE (i915#12745 / i915#13356 / i915#17183 /
>             i915#4839 / i915#6113) -> INCOMPLETE (i915#12314 / i915#12745 /
>             i915#13356 / i915#17183 / i915#4839)
>      * igt@kms_flip@flip-vs-suspend-interruptible@a-hdmi-a1:
> 
>           * shard-glk: INCOMPLETE (i915#12745 / i915#13356 / i915#17183) ->
>             INCOMPLETE (i915#12314 / i915#12745 / i915#13356 / i915#17183)
>      * igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-32bpp-yftileccs-downscaling:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#15643) -> SKIP (i915#15643)
>      * igt@kms_flip_scaled_crc@flip-p010-4tile-to-p016-4tile:
> 
>           * shard-rkl: SKIP (i915#15643) -> SKIP (i915#14544 / i915#15643) +2
>             other tests skip
>      * igt@kms_frontbuffer_tracking@fbc-2p-primscrn-pri-shrfb-draw-mmap-gtt:
> 
>           * shard-rkl: SKIP (i915#17428 / i915#1825) -> SKIP (i915#14544 /
>             i915#17428 / i915#1825) +3 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-1p-primscrn-shrfb-msflip-blt:
> 
>           * shard-rkl: SKIP (i915#15102) -> SKIP (i915#14544 / i915#15102)
>             +15 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-indfb-msflip-blt:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#17428) -> SKIP (i915#17428)
>             +14 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-farfromfence-mmap-gtt:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#15102) -> SKIP (i915#15102) +9
>             other tests skip
>      * igt@kms_joiner@basic-max-non-joiner:
> 
>           * shard-rkl: SKIP (i915#13688) -> SKIP (i915#13688 / i915#14544)
>      * igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier-source-clamping:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#15709) -> SKIP (i915#15709)
>      * igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-modifier-source-clamping:
> 
>           * shard-rkl: SKIP (i915#15709) -> SKIP (i915#14544 / i915#15709) +1
>             other test skip
>      * igt@kms_plane_lowres@tiling-yf:
> 
>           * shard-rkl: SKIP (i915#3555) -> SKIP (i915#14544 / i915#3555) +1
>             other test skip
>      * igt@kms_pm_backlight@basic-brightness:
> 
>           * shard-rkl: SKIP (i915#12343 / i915#14544 / i915#5354) -> SKIP
>             (i915#12343 / i915#5354)
>      * igt@kms_pm_backlight@fade:
> 
>           * shard-rkl: SKIP (i915#12343 / i915#5354) -> SKIP (i915#12343 /
>             i915#14544 / i915#5354)
>      * igt@kms_pm_dc@dc5-pageflip-negative:
> 
>           * shard-rkl: SKIP (i915#9685) -> SKIP (i915#14544 / i915#9685)
>      * igt@kms_pm_dc@dc5-psr:
> 
>           * shard-rkl: SKIP (i915#15948) -> SKIP (i915#14544 / i915#15948)
>      * igt@kms_pm_dc@dc6-psr:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#15948) -> SKIP (i915#15948)
>      * igt@kms_psr2_sf@psr2-cursor-plane-move-continuous-exceed-fully-sf:
> 
>           * shard-rkl: SKIP (i915#11520 / i915#14544) -> SKIP (i915#11520)
>      * igt@kms_psr2_sf@psr2-overlay-primary-update-sf-dmg-area:
> 
>           * shard-rkl: SKIP (i915#11520) -> SKIP (i915#11520 / i915#14544) +4
>             other tests skip
>      * igt@kms_psr@fbc-psr2-sprite-render:
> 
>           * shard-rkl: SKIP (i915#1072 / i915#9732) -> SKIP (i915#1072 /
>             i915#14544 / i915#9732) +7 other tests skip
>      * igt@kms_psr@psr-cursor-render:
> 
>           * shard-rkl: SKIP (i915#1072 / i915#14544 / i915#9732) -> SKIP
>             (i915#1072 / i915#9732) +6 other tests skip
>      * igt@kms_psr_stress_test@invalidate-primary-flip-overlay:
> 
>           * shard-rkl: SKIP (i915#15949) -> SKIP (i915#14544 / i915#15949)
>      * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-90:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#17432 / i915#5289) -> SKIP
>             (i915#17432 / i915#5289)
>      * igt@kms_rotation_crc@sprite-rotation-270:
> 
>           * shard-dg2: SKIP (i915#12755 / i915#15867) -> SKIP (i915#15867)
>      * igt@kms_rotation_crc@sprite-rotation-90:
> 
>           * shard-dg2: SKIP (i915#15867) -> SKIP (i915#12755 / i915#15867) +1
>             other test skip
>      * igt@kms_tiled_display@basic-test-pattern:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#8623) -> SKIP (i915#8623)
>      * igt@kms_vrr@max-min:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#9906) -> SKIP (i915#9906) +1
>             other test skip
>      * igt@prime_vgem@basic-write:
> 
>           * shard-rkl: SKIP (i915#17448 / i915#3291 / i915#3708) -> SKIP
>             (i915#14544 / i915#17448 / i915#3291 / i915#3708)
> 
>    {name}: This element is suppressed. This means it is ignored when
>    computing
>    the status of the difference (SUCCESS, WARNING, or FAILURE).
> 
> Build changes
> 
>      * CI: CI-20190529 -> None
>      * IGT: IGT_9227 -> IGTPW_16263
>      * Piglit: piglit_4509 -> None
> 
>    CI-20190529: 20190529
>    CI_DRM_19670: a6654a9826252d6fb3e62c97eda441704d6591c1 @
>    git://anongit.freedesktop.org/gfx-ci/linux
>    IGTPW_16263: 16263
>    IGT_9227: 9227
>    piglit_4509: fdc5a4ca11124ab8413c7988896eec4c97336694 @
>    git://anongit.freedesktop.org/piglit
