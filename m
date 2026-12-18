Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046E6606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 09:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MIzl6cLi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF210113516;
	Fri, 18 Dec 2026 09:36:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A821113512
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797586476; x=1829122476;
 h=date:from:to:subject:message-id:references:mime-version:
 in-reply-to; bh=VFeWZCGDsvS9XNieZe/cDaE1mAIQoyLvrloGXI4u9AY=;
 b=MIzl6cLipWkG4i6boU7kwSTvMOM41ReAa51m2Qi9r2fQKcI1iHzqk4O8
 LwPeZQtg8km1IWL8zx7HN/ASCNWHp8eYknLOCu4ba0Ur7fWBOtptsTdhj
 Se71x2vl513+uU5KltWwxiuGIt0mZfWrbc17Fcj5ypEdOgLspqvAPhQLh
 1pPPDLJyY1xu6UosjeindAcYz7sjXeAeYJdf1iIn/MMWIJkNJyRn9tXPx
 r8OBw9TRaxo2D10XGNzjCxBbM6t53VUUCc5j4cldvkwy1kUcEKD84aUdf
 yE0A1v6DDStqNCI0UJetizuqpCQT44z5lpMBL0BqNC9LoQDNvPoKRuu9F A==;
X-CSE-ConnectionGUID: By0GZbFERwSyGrm6a4NrSA==
X-CSE-MsgGUID: WUfyNULxTmqaa4FsJq/gzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6679519"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6679519"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:34:35 -0800
X-CSE-ConnectionGUID: lxJQXOLdTbyoHRFgbHjnxg==
X-CSE-MsgGUID: PFYHl9CWQSi+5NSg+Ur8bQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18241179"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.102])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 01:34:34 -0800
Date: Fri, 18 Dec 2026 10:34:32 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: igt-dev@lists.freedesktop.org
Subject: Re: =?utf-8?Q?=E2=9C=97_i915=2ECI=2EFull=3A_failure_for_tests=2Fi?=
 =?utf-8?Q?ntel=2Fxe=5Fexec=5Fsystem=5Fallocator?= =?utf-8?Q?=3A?= Fix
 mem/file leakage in backed
Message-ID: <2lo7pb3p2uff6rmeyovocvizq2equggwghnbcbfengrdvr2b4u@w4ca5nhemz77>
References: <20261216181712.1447858-2-zbigniew.kempczynski@intel.com>
 <179756574143.26028.6058192323036636756@4e37c511c3a2>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179756574143.26028.6058192323036636756@4e37c511c3a2>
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

On Fri, Dec 18, 2026 at 03:49:01AM +0000, Patchwork wrote:
>    Patch Details
> 
>    Series:  tests/intel/xe_exec_system_allocator: Fix mem/file leakage in     
>             backed                                                            
>    URL:     https://patchwork.freedesktop.org/series/181870/                  
>    State:   failure                                                           
>    Details: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16343/index.html   
> 
>         CI Bug Log - changes from CI_DRM_19766_full -> IGTPW_16343_full
> 
> Summary
> 
>    FAILURE
> 
>    Serious unknown changes coming with IGTPW_16343_full absolutely need to be
>    verified manually.
> 
>    If you think the reported changes have nothing to do with the changes
>    introduced in IGTPW_16343_full, please notify your bug team
>    (I915-ci-infra@lists.freedesktop.org) to allow them
>    to document this new failure mode, which will reduce false positives in
>    CI.
> 
>    External URL:
>    https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16343/index.html
> 
> Participating hosts (9 -> 8)
> 
>    Missing (1): shard-snb
> 
> Possible new issues
> 
>    Here are the unknown changes that may have been introduced in
>    IGTPW_16343_full:
> 
>   IGT changes
> 
>     Possible regressions
> 
>      * igt@kms_multipipe_modeset@basic-max-pipe-crc-check:
> 
>           * shard-glk: NOTRUN -> SKIP
>      * igt@perf_pmu@rc6-suspend:
> 
>           * shard-mtlp: PASS -> FAIL

Change is not related bo above fail.

--
Zbigniew

> 
>     Warnings
> 
>      * igt@kms_multipipe_modeset@basic-max-pipe-crc-check:
>           * shard-rkl: SKIP (i915#14544) -> SKIP
> 
> Known issues
> 
>    Here are the changes found in IGTPW_16343_full that come from known
>    issues:
> 
>   IGT changes
> 
>     Issues hit
> 
>      * igt@api_intel_bb@crc32:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#6230)
>      * igt@device_reset@cold-reset-bound:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17537)
>      * igt@device_reset@unbind-cold-reset-rebind:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17537)
>      * igt@dmabuf@dma-buf-fence-chain:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17712)
>      * igt@gem_bad_reloc@negative-reloc-lut:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3281) +7 other tests skip
>      * igt@gem_basic@multigpu-create-close:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#7697)
>           * shard-dg1: NOTRUN -> SKIP (i915#7697)
>           * shard-tglu: NOTRUN -> SKIP (i915#7697) +1 other test skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#7697)
>           * shard-dg2: NOTRUN -> SKIP (i915#7697)
>      * igt@gem_ccs@block-copy-compressed:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#3555 / i915#9323) +1 other test
>             skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#3555 / i915#9323)
>      * igt@gem_ccs@block-multicopy-compressed:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17499)
>           * shard-rkl: NOTRUN -> SKIP (i915#9323)
>      * igt@gem_ccs@ctrl-surf-copy:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17499) +2 other tests skip
>      * igt@gem_ccs@suspend-resume:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#9323)
>      * igt@gem_change_handle@change_prime:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17971) +2 other tests skip
>      * igt@gem_change_handle@new_handle_equals_old_handle:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17971)
>      * igt@gem_change_handle@new_handle_taken:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17971) +1 other test skip
>      * igt@gem_change_handle@race_change_create_close:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#17971) +1 other test skip
>           * shard-dg1: NOTRUN -> SKIP (i915#17971)
>      * igt@gem_change_handle@race_change_export_import:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17971) +2 other tests skip
>      * igt@gem_close_race@multigpu-basic-process:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17568)
>      * igt@gem_compute@compute-square:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17552)
>      * igt@gem_create@create-ext-cpu-access-sanity-check:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#6335)
>           * shard-glk: NOTRUN -> SKIP (i915#17513)
>      * igt@gem_create@create-ext-set-pat:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#8562)
>      * igt@gem_ctx_isolation@preservation-s3@ccs0:
> 
>           * shard-mtlp: NOTRUN -> FAIL (i915#17176)
>      * igt@gem_ctx_persistence@hang:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17527)
>      * igt@gem_ctx_persistence@heartbeat-hang:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#8555)
>           * shard-dg1: NOTRUN -> SKIP (i915#8555)
>      * igt@gem_ctx_persistence@heartbeat-hostile:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#8555) +1 other test skip
>      * igt@gem_ctx_sseu@invalid-args:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17496)
>      * igt@gem_ctx_sseu@mmap-args:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#280) +1 other test skip
>      * igt@gem_eio@hibernate:
> 
>           * shard-mtlp: PASS -> DMESG-WARN (i915#17198)
>      * igt@gem_eio@in-flight-suspend:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#13356 / i915#13390)
>      * igt@gem_eio@kms:
> 
>           * shard-rkl: NOTRUN -> DMESG-WARN (i915#13363)
>      * igt@gem_eio@reset-stress@blt:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15314)
>      * igt@gem_exec_balancer@bonded-true-hang:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4812) +1 other test skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#4812) +1 other test skip
>      * igt@gem_exec_balancer@parallel-contexts:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17547)
>      * igt@gem_exec_balancer@parallel-dmabuf-import-out-fence:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#4525)
>      * igt@gem_exec_balancer@parallel-ordering:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17547) +5 other tests skip
>           * shard-tglu: NOTRUN -> SKIP (i915#4525) +2 other tests skip
>      * igt@gem_exec_capture@capture:
> 
>           * shard-mtlp: NOTRUN -> FAIL (i915#16904) +1 other test fail
>      * igt@gem_exec_capture@capture-invisible@smem0:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#6334) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#6334) +1 other test skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#6334) +1 other test skip
>      * igt@gem_exec_endless@dispatch@bcs0:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17571)
>      * igt@gem_exec_flush@basic-uc-ro-default:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#3539 / i915#4852) +1 other test
>             skip
>      * igt@gem_exec_flush@basic-uc-rw-default:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3539 / i915#4852)
>      * igt@gem_exec_params@rsvd2-dirt:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17453)
>      * igt@gem_exec_params@secure-non-master:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17416) +2 other tests skip
>      * igt@gem_exec_reloc@basic-cpu-gtt-noreloc:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3281) +5 other tests skip
>      * igt@gem_exec_reloc@basic-wc-cpu-noreloc:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#3281) +2 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#3281) +5 other tests skip
>      * igt@gem_exec_schedule@preempt-queue-contexts:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#4812) +2 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#4537 / i915#4812)
>           * shard-dg2: NOTRUN -> SKIP (i915#4537 / i915#4812)
>      * igt@gem_exec_suspend@basic-s3:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#13196 / i915#13356) +1
>             other test incomplete
>      * igt@gem_fenced_exec_thrash@no-spare-fences-busy-interruptible:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4860)
>      * igt@gem_huc_copy@huc-copy:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17456 / i915#2190)
>      * igt@gem_lmem_evict@dontneed-evict-race:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17605 / i915#4613)
>           * shard-rkl: NOTRUN -> SKIP (i915#4613 / i915#7582)
>           * shard-tglu: NOTRUN -> SKIP (i915#4613 / i915#7582)
>      * igt@gem_lmem_swapping@heavy-verify-multi-ccs:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17503 / i915#4613) +4 other tests
>             skip
>           * shard-rkl: NOTRUN -> SKIP (i915#4613) +2 other tests skip
>      * igt@gem_lmem_swapping@smem-oom:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#4613) +2 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#4613) +1 other test skip
>           * shard-glk10: NOTRUN -> SKIP (i915#17503) +1 other test skip
>      * igt@gem_media_fill@media-fill:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#8289)
>      * igt@gem_media_vme:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#284)
>           * shard-glk: NOTRUN -> SKIP (i915#17543)
>      * igt@gem_mmap_gtt@basic-small-copy:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4077) +4 other tests skip
>      * igt@gem_mmap_gtt@basic-write-read:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4077) +10 other tests skip
>      * igt@gem_mmap_gtt@coherency:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17582)
>      * igt@gem_mmap_gtt@flink-race:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#4077) +4 other tests skip
>      * igt@gem_mmap_wc@invalid-flags:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4083) +1 other test skip
>           * shard-dg1: NOTRUN -> SKIP (i915#4083)
>           * shard-mtlp: NOTRUN -> SKIP (i915#4083) +1 other test skip
>      * igt@gem_partial_pwrite_pread@writes-after-reads-display:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#3282)
>      * igt@gem_partial_pwrite_pread@writes-after-reads-uncached:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#3282) +1 other test skip
>      * igt@gem_pread@bench:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3282) +1 other test skip
>      * igt@gem_pread@exhaustion:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3282)
>           * shard-dg1: NOTRUN -> SKIP (i915#3282)
>           * shard-tglu: NOTRUN -> WARN (i915#2658) +1 other test warn
>      * igt@gem_pwrite@basic-exhaustion:
> 
>           * shard-glk: NOTRUN -> WARN (i915#14702 / i915#2658)
>      * igt@gem_pxp@hw-rejects-pxp-buffer:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#13398) +1 other test skip
>      * igt@gem_pxp@protected-encrypted-src-copy-not-readible:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4270) +1 other test skip
>           * shard-dg1: NOTRUN -> SKIP (i915#4270) +1 other test skip
>      * igt@gem_pxp@verify-pxp-key-change-after-suspend-resume:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17521) +6 other tests skip
>      * igt@gem_render_copy@linear-to-vebox-yf-tiled:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17492)
>      * igt@gem_render_copy@y-tiled-to-vebox-y-tiled:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#8428) +5 other tests skip
>      * igt@gem_render_copy@yf-tiled-to-vebox-linear:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17492) +4 other tests skip
>           * shard-dg2: NOTRUN -> SKIP (i915#5190 / i915#8428) +5 other tests
>             skip
>      * igt@gem_set_tiling_vs_blt@untiled-to-tiled:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#8411)
>      * igt@gem_set_tiling_vs_gtt:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4079)
>      * igt@gem_softpin@evict-snoop-interruptible:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17551)
>      * igt@gem_softpin@noreloc-s3:
> 
>           * shard-rkl: PASS -> INCOMPLETE (i915#13809 / i915#16226)
>      * igt@gem_tiled_pread_basic@basic:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15657)
>      * igt@gem_userptr_blits@access-control:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17507) +2 other tests skip
>      * igt@gem_userptr_blits@create-destroy-unsync:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3297) +3 other tests skip
>      * igt@gem_userptr_blits@readonly-unsync:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17507) +2 other tests skip
>      * igt@gem_userptr_blits@unsync-unmap-cycles:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#3297)
>      * igt@gen7_exec_parse@basic-offset:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#17455) +3 other tests skip
>      * igt@gen7_exec_parse@basic-rejected:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17455) +5 other tests skip
>      * igt@gen7_exec_parse@chained-batch:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17505) +2 other tests skip
>           * shard-rkl: NOTRUN -> SKIP (i915#17455) +4 other tests skip
>      * igt@gen7_exec_parse@oacontrol-tracking:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17455) +5 other tests skip
>      * igt@gen9_exec_parse@batch-zero-length:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#2856) +4 other tests skip
>      * igt@gen9_exec_parse@bb-oversize:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#2527)
>           * shard-glk: NOTRUN -> SKIP (i915#16871)
>      * igt@gen9_exec_parse@bb-start-cmd:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#2527) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#2527 / i915#2856) +3 other tests
>             skip
>      * igt@gen9_exec_parse@bb-start-out:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#2856) +2 other tests skip
>      * igt@gen9_exec_parse@unaligned-access:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#2527) +2 other tests skip
>      * igt@i915_drm_fdinfo@virtual-busy:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#14118)
>           * shard-dg1: NOTRUN -> SKIP (i915#14118)
>           * shard-mtlp: NOTRUN -> SKIP (i915#14118)
>      * igt@i915_fb_tiling@basic-x-tiling:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#13786)
>           * shard-dg1: NOTRUN -> SKIP (i915#13786)
>           * shard-mtlp: NOTRUN -> SKIP (i915#13786)
>      * igt@i915_hangman@gt-engine-error@bcs0:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17580) +1 other test skip
>      * igt@i915_module_load@resize-bar:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17566)
>      * igt@i915_pm_freq_api@freq-reset:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17526) +1 other test skip
>      * igt@i915_pm_freq_api@freq-reset-multiple:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#8399)
>      * igt@i915_pm_freq_api@freq-suspend:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#8399) +1 other test skip
>      * igt@i915_pm_freq_mult@media-freq@gt0:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#6590) +1 other test skip
>      * igt@i915_pm_rc6_residency@media-rc6-accuracy:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#16080 / i915#16166)
>           * shard-glk: NOTRUN -> SKIP (i915#17541)
>      * igt@i915_pm_rc6_residency@rc6-fence:
> 
>           * shard-tglu: NOTRUN -> WARN (i915#13790 / i915#2681) +1 other test
>             warn
>      * igt@i915_pm_rc6_residency@rc6-idle:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17690)
>           * shard-rkl: NOTRUN -> SKIP (i915#14498)
>      * igt@i915_pm_rpm@system-suspend-execbuf:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#13356 / i915#15172)
>      * igt@i915_pm_rps@basic-api:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#11681 / i915#6621)
>      * igt@i915_pm_rps@min-max-config-loaded:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#11681 / i915#6621)
>      * igt@i915_pm_rps@reset:
> 
>           * shard-mtlp: PASS -> FAIL (i915#15365)
>      * igt@i915_query@hwconfig_table:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17584)
>      * igt@i915_query@query-topology-coherent-slice-mask:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#6188)
>      * igt@i915_query@query-topology-known-pci-ids:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17574)
>           * shard-rkl: NOTRUN -> SKIP (i915#16109)
>      * igt@i915_query@test-query-geometry-subslices:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#5723)
>      * igt@i915_suspend@debugfs-reader:
> 
>           * shard-rkl: PASS -> INCOMPLETE (i915#4817) +1 other test
>             incomplete
>      * igt@i915_suspend@fence-restore-tiled2untiled:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#13356 / i915#16182 /
>             i915#4817) +1 other test incomplete
>      * igt@kms_addfb_basic@addfb25-framebuffer-vs-set-tiling:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4212) +1 other test skip
>      * igt@kms_addfb_basic@clobberred-modifier:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4212)
>           * shard-dg1: NOTRUN -> SKIP (i915#4212)
>      * igt@kms_async_flips@async-flip-suspend-resume:
> 
>           * shard-mtlp: PASS -> ABORT (i915#17146) +1 other test abort
>      * igt@kms_async_flips@async-flip-with-page-flip-events-linear:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17562)
>      * igt@kms_atomic@atomic-plane-damage:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17485)
>      * igt@kms_atomic_transition@plane-all-modeset-transition-fencing-internal-panels:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#1769 / i915#3555)
>      * igt@kms_atomic_transition@plane-all-modeset-transition-internal-panels:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#1769)
>      * igt@kms_big_fb@4-tiled-32bpp-rotate-0:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#4538 / i915#5286) +2 other tests
>             skip
>      * igt@kms_big_fb@4-tiled-addfb-size-offset-overflow:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#5286)
>           * shard-glk: NOTRUN -> SKIP (i915#17557)
>      * igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#4538 / i915#5286)
>      * igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17432 / i915#5286) +6 other
>             tests skip
>      * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip:
> 
>           * shard-mtlp: PASS -> FAIL (i915#15733 / i915#5138)
>      * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip-async-flip:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#4538 / i915#5286)
>      * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-async-flip:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17478)
>      * igt@kms_big_fb@linear-64bpp-rotate-90:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17431 / i915#3638) +6 other tests
>             skip
>      * igt@kms_big_fb@linear-max-hw-stride-32bpp-rotate-0-hflip:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3828)
>      * igt@kms_big_fb@linear-max-hw-stride-32bpp-rotate-180-hflip:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#3828) +1 other test skip
>           * shard-glk: NOTRUN -> SKIP (i915#17524) +1 other test skip
>      * igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-0-hflip:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#3828)
>      * igt@kms_big_fb@x-tiled-16bpp-rotate-90:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17431) +2 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#3638) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#17431) +1 other test skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#17431) +2 other tests skip
>      * igt@kms_big_fb@x-tiled-64bpp-rotate-90:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17500) +3 other tests skip
>      * igt@kms_big_fb@y-tiled-64bpp-rotate-90:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17500) +10 other tests skip
>      * igt@kms_big_fb@yf-tiled-16bpp-rotate-270:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#4538) +3 other tests skip
>      * igt@kms_big_fb@yf-tiled-16bpp-rotate-90:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4538 / i915#5190) +4 other tests
>             skip
>      * igt@kms_big_fb@yf-tiled-64bpp-rotate-180:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17478) +11 other tests skip
>      * igt@kms_big_fb@yf-tiled-addfb-size-offset-overflow:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#17432)
>           * shard-tglu: NOTRUN -> SKIP (i915#17432) +5 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#6187) +1 other test skip
>           * shard-dg2: NOTRUN -> SKIP (i915#5190)
>      * igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#4538) +1 other test skip
>      * igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-180-hflip-async-flip:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#17432) +7 other tests skip
>      * igt@kms_busy@extended-modeset-hang-newfb-with-reset:
> 
>           * shard-rkl: PASS -> DMESG-WARN (i915#13363)
>      * igt@kms_busy@extended-modeset-hang-newfb-with-reset@pipe-a:
> 
>           * shard-rkl: PASS -> DMESG-WARN (i915#17147)
>      * igt@kms_ccs@bad-rotation-90-4-tiled-lnl-ccs:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#12313) +1 other test skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc@pipe-b-hdmi-a-4:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#6095) +193 other tests skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs@pipe-d-hdmi-a-1:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#10307 / i915#10434 / i915#6095)
>             +5 other tests skip
>      * igt@kms_ccs@bad-rotation-90-y-tiled-gen12-rc-ccs:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17490 / i915#17491) +7 other
>             tests skip
>      * igt@kms_ccs@bad-rotation-90-y-tiled-gen12-rc-ccs@pipe-a-hdmi-a-1:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17491) +23 other tests skip
>      * igt@kms_ccs@ccs-on-another-bo-y-tiled-gen12-mc-ccs@pipe-b-edp-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#6095) +79 other tests skip
>      * igt@kms_ccs@ccs-on-another-bo-y-tiled-gen12-mc-ccs@pipe-b-hdmi-a-1:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#6095) +79 other tests skip
>      * igt@kms_ccs@crc-primary-basic-4-tiled-lnl-ccs:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#12313)
>      * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#6095) +3 other tests
>             skip
>      * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs@pipe-c-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14098 / i915#14544 / i915#6095)
>             +1 other test skip
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#12805)
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-rc-ccs-cc:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17490 / i915#17491) +49 other
>             tests skip
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-c-edp-1:
> 
>           * shard-mtlp: PASS -> FAIL (i915#17158)
>      * igt@kms_ccs@crc-primary-suspend-y-tiled-ccs@pipe-a-hdmi-a-1:
> 
>           * shard-glk11: NOTRUN -> INCOMPLETE (i915#13356 / i915#15582) +1
>             other test incomplete
>      * igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc@pipe-d-hdmi-a-1:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#6095) +19 other tests skip
>      * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-bmg-ccs:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#12313) +1 other test skip
>      * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-mtl-mc-ccs@pipe-a-hdmi-a-3:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#10307 / i915#6095) +170 other
>             tests skip
>      * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-mtl-mc-ccs@pipe-b-hdmi-a-1:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17491) +9 other tests skip
>      * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-mtl-rc-ccs@pipe-a-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#6095) +71 other tests skip
>      * igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs@pipe-c-hdmi-a-1:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14098 / i915#6095) +49 other
>             tests skip
>      * igt@kms_ccs@missing-ccs-buffer-y-tiled-gen12-rc-ccs:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17490 / i915#17491) +3 other
>             tests skip
>      * igt@kms_ccs@random-ccs-data-4-tiled-bmg-ccs:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17525) +5 other tests skip
>           * shard-dg2: NOTRUN -> SKIP (i915#12313) +1 other test skip
>           * shard-rkl: NOTRUN -> SKIP (i915#12313 / i915#14544) +1 other test
>             skip
>      * igt@kms_ccs@random-ccs-data-4-tiled-lnl-ccs:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#12313) +2 other tests skip
>           * shard-glk10: NOTRUN -> SKIP (i915#17525)
>      * igt@kms_ccs@random-ccs-data-y-tiled-gen12-rc-ccs@pipe-a-hdmi-a-1:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17491) +140 other tests skip
>      * igt@kms_cdclk@mode-rejected-max-dotclock:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17099)
>      * igt@kms_cdclk@mode-transition:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17550) +2 other tests skip
>           * shard-tglu: NOTRUN -> SKIP (i915#3742)
>      * igt@kms_cdclk@mode-transition@pipe-b-edp-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#13781) +4 other tests skip
>      * igt@kms_cdclk@plane-scaling:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3742)
>      * igt@kms_chamelium_audio@dp-audio:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#11151 / i915#7828) +8 other
>             tests skip
>      * igt@kms_chamelium_color@ctm-0-75:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17427)
>      * igt@kms_chamelium_color@ctm-max:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17489) +3 other tests skip
>      * igt@kms_chamelium_color@gamma:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17427) +4 other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020-lim:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#17427)
>           * shard-dg1: NOTRUN -> SKIP (i915#17427)
>      * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020-lim-lut1d:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17497) +1 other test skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#17427) +2 other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt709:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17497) +4 other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt709-lut1d:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17427) +2 other tests skip
>      * igt@kms_chamelium_color_pipeline@plane-lut1d-lut1d:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#16471 / i915#17427) +1 other
>             test skip
>           * shard-glk11: NOTRUN -> SKIP (i915#17497)
>      * igt@kms_chamelium_color_pipeline@plane-lut3d-green-only:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16471 / i915#17427)
>      * igt@kms_chamelium_edid@dp-mode-timings:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#11151 / i915#7828) +8 other tests
>             skip
>      * igt@kms_chamelium_edid@vga-edid-read:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#11151 / i915#14544 / i915#7828)
>             +1 other test skip
>      * igt@kms_chamelium_hpd@dp-hpd-after-runtime-suspend-d3hot:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#11151) +1 other test skip
>      * igt@kms_chamelium_hpd@dp-hpd-storm-disable:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#11151 / i915#7828) +6 other tests
>             skip
>      * igt@kms_chamelium_hpd@dp-hpd-with-enabled-mode:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17483) +2 other tests skip
>      * igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#11151)
>      * igt@kms_chamelium_hpd@hdmi-hpd-enable-disable-mode:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17483)
>      * igt@kms_chamelium_hpd@hdmi-hpd-for-each-pipe:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17483) +19 other tests skip
>      * igt@kms_chamelium_hpd@vga-hpd-enable-disable-mode:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#11151 / i915#7828) +11 other
>             tests skip
>      * igt@kms_chamelium_hpd@vga-hpd-fast:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#11151 / i915#7828) +10 other
>             tests skip
>      * igt@kms_color_pipeline@plane-ctm3x4-lut1d@pipe-b-plane-4:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#16990) +31 other tests skip
>      * igt@kms_color_pipeline@plane-ctm3x4-lut1d@pipe-c-plane-3:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16990) +11 other tests skip
>      * igt@kms_color_pipeline@plane-ctm3x4-lut1d@pipe-c-plane-5:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#16990) +31 other tests skip
>      * igt@kms_color_pipeline@plane-lut1d:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17510)
>      * igt@kms_color_pipeline@plane-lut1d-ctm3x4@pipe-a-plane-4:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#16990) +23 other tests skip
>      * igt@kms_color_pipeline@plane-lut1d-ctm3x4@pipe-d-plane-3:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16990) +15 other tests skip
>      * igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17510) +5 other tests skip
>      * igt@kms_content_protection@atomic:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17508)
>      * igt@kms_content_protection@atomic-dpms:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17508) +4 other tests skip
>      * igt@kms_content_protection@atomic-dpms-hdcp14:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15865)
>           * shard-dg1: NOTRUN -> SKIP (i915#15865) +1 other test skip
>      * igt@kms_content_protection@dp-mst-lic-type-0:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17502)
>      * igt@kms_content_protection@dp-mst-lic-type-0-hdcp14:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15330)
>           * shard-glk10: NOTRUN -> SKIP (i915#17502)
>      * igt@kms_content_protection@dp-mst-type-0:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15330 / i915#3116)
>      * igt@kms_content_protection@dp-mst-type-0-hdcp14:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15330)
>      * igt@kms_content_protection@lic-type-0-hdcp14:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17508)
>      * igt@kms_content_protection@srm:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15865) +4 other tests skip
>      * igt@kms_content_protection@type1:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15865) +3 other tests skip
>      * igt@kms_content_protection@uevent:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15865) +2 other tests skip
>      * igt@kms_content_protection@uevent@pipe-a-dp-2:
> 
>           * shard-dg2: NOTRUN -> FAIL (i915#1339) +1 other test fail
>      * igt@kms_cursor_crc@cursor-offscreen-512x512:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17533) +3 other tests skip
>           * shard-tglu: NOTRUN -> SKIP (i915#13049) +1 other test skip
>      * igt@kms_cursor_crc@cursor-onscreen-32x32:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3555) +7 other tests skip
>      * igt@kms_cursor_crc@cursor-onscreen-512x170:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#13049 / i915#3359) +1 other test
>             skip
>           * shard-glk10: NOTRUN -> SKIP (i915#17533)
>      * igt@kms_cursor_crc@cursor-onscreen-max-size:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17504)
>      * igt@kms_cursor_crc@cursor-random-128x42:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#8814) +3 other tests skip
>      * igt@kms_cursor_crc@cursor-sliding-128x42@pipe-c-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> FAIL (i915#13566) +8 other tests fail
>      * igt@kms_cursor_crc@cursor-sliding-256x85@pipe-d-hdmi-a-1:
> 
>           * shard-tglu: NOTRUN -> FAIL (i915#13566) +4 other tests fail
>      * igt@kms_cursor_crc@cursor-sliding-max-size:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17504) +3 other tests skip
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#3555)
>      * igt@kms_cursor_legacy@2x-long-nonblocking-modeset-vs-cursor-atomic:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17428 / i915#17454) +1 other
>             test skip
>      * igt@kms_cursor_legacy@basic-busy-flip-before-cursor-atomic:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#4103)
>           * shard-rkl: NOTRUN -> SKIP (i915#4103) +1 other test skip
>           * shard-dg1: NOTRUN -> SKIP (i915#4103)
>           * shard-mtlp: NOTRUN -> SKIP (i915#16119 / i915#4213) +1 other test
>             skip
>      * igt@kms_cursor_legacy@cursora-vs-flipb-atomic-transitions-varying-size:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#13046 / i915#17454 / i915#5354)
>             +2 other tests skip
>      * igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#17428 / i915#9809) +3 other
>             tests skip
>      * igt@kms_cursor_legacy@flip-vs-cursor-atomic-transitions-varying-size:
> 
>           * shard-glk: NOTRUN -> FAIL (i915#15804)
>      * igt@kms_cursor_legacy@modeset-atomic-cursor-hotspot:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17549)
>           * shard-rkl: NOTRUN -> SKIP (i915#9067)
>      * igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#4103)
>      * igt@kms_cursor_legacy@short-busy-flip-before-cursor-toggle:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17457) +1 other test skip
>      * igt@kms_dirtyfb@drrs-dirtyfb-ioctl:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17515)
>      * igt@kms_dirtyfb@psr-dirtyfb-ioctl:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#9723)
>      * igt@kms_display_modes@extended-mode-basic:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#13691)
>      * igt@kms_dither@fb-8bpc-vs-panel-6bpc:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3555 / i915#3804)
>      * igt@kms_dither@fb-8bpc-vs-panel-6bpc@pipe-a-hdmi-a-2:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#3804)
>      * igt@kms_dither@fb-8bpc-vs-panel-8bpc:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3555) +1 other test skip
>           * shard-dg1: NOTRUN -> SKIP (i915#3555) +1 other test skip
>      * igt@kms_dp_link_training@non-uhbr-mst:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17560)
>           * shard-rkl: NOTRUN -> SKIP (i915#17289)
>      * igt@kms_dp_link_training@non-uhbr-mst-direct-train:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17519)
>           * shard-rkl: NOTRUN -> SKIP (i915#17287)
>      * igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17291)
>      * igt@kms_dp_link_training@non-uhbr-sst:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17664)
>      * igt@kms_dp_link_training@non-uhbr-sst-direct-train:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17506)
>           * shard-dg2: PASS -> SKIP (i915#17286)
>      * igt@kms_dp_link_training@uhbr-mst:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17477) +1 other test skip
>      * igt@kms_dp_link_training@uhbr-mst-direct-train:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17285)
>      * igt@kms_dp_link_training@uhbr-sst:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17477)
>      * igt@kms_dp_linktrain_fallback@dp-fallback:
> 
>           * shard-dg2: PASS -> SKIP (i915#16867)
>      * igt@kms_dp_linktrain_fallback@dsc-fallback:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#13707)
>           * shard-rkl: NOTRUN -> SKIP (i915#13707 / i915#14544)
>           * shard-dg1: NOTRUN -> SKIP (i915#13707)
>           * shard-tglu: NOTRUN -> SKIP (i915#13707)
>           * shard-mtlp: NOTRUN -> SKIP (i915#13707)
>           * shard-glk: NOTRUN -> SKIP (i915#17680)
>      * igt@kms_dsc@dsc-fractional-bpp-bigjoiner:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#16361) +4 other tests skip
>      * igt@kms_dsc@dsc-fractional-bpp-with-bpc:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17458) +2 other tests skip
>           * shard-dg2: NOTRUN -> SKIP (i915#16361) +1 other test skip
>      * igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17458) +5 other tests skip
>      * igt@kms_dsc@dsc-with-output-formats-with-bpc-ultrajoiner:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16361) +4 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#16361) +1 other test skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#16361) +3 other tests skip
>      * igt@kms_fbcon_fbt@fbc-suspend:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#13356 / i915#9878)
>      * igt@kms_fbcon_fbt@psr:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16680)
>      * igt@kms_fbcon_fbt@psr-suspend:
> 
>           * shard-mtlp: PASS -> FAIL (i915#17189 / i915#17349)
>      * igt@kms_feature_discovery@display-3x:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16081)
>      * igt@kms_feature_discovery@dp-mst:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17570)
>      * igt@kms_feature_discovery@hdr:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16600)
>           * shard-rkl: NOTRUN -> SKIP (i915#16600)
>           * shard-dg1: NOTRUN -> SKIP (i915#16600)
>           * shard-mtlp: NOTRUN -> SKIP (i915#16600)
>      * igt@kms_feature_discovery@vrr:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17539) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#16600) +1 other test skip
>      * igt@kms_flip@2x-dpms-vs-vblank-race-interruptible:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#9934)
>      * igt@kms_flip@2x-flip-vs-expired-vblank:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#3637 / i915#9934) +6 other tests
>             skip
>      * igt@kms_flip@2x-flip-vs-fences-interruptible:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#8381)
>           * shard-dg1: NOTRUN -> SKIP (i915#8381)
>           * shard-mtlp: NOTRUN -> SKIP (i915#8381) +1 other test skip
>      * igt@kms_flip@2x-flip-vs-suspend:
> 
>           * shard-glk11: NOTRUN -> INCOMPLETE (i915#12745 / i915#13356 /
>             i915#17183 / i915#4839)
>      * igt@kms_flip@2x-flip-vs-suspend-interruptible:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#12745 / i915#13356 /
>             i915#17183 / i915#4839)
>      * igt@kms_flip@2x-flip-vs-suspend-interruptible@ac-hdmi-a1-hdmi-a2:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#12745 / i915#13356 /
>             i915#17183)
>      * igt@kms_flip@2x-flip-vs-suspend@ac-hdmi-a1-hdmi-a2:
> 
>           * shard-glk11: NOTRUN -> INCOMPLETE (i915#12745 / i915#13356 /
>             i915#17183)
>      * igt@kms_flip@2x-plain-flip:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#9934) +10 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#9934) +4 other tests skip
>           * shard-tglu: NOTRUN -> SKIP (i915#3637 / i915#9934) +11 other
>             tests skip
>      * igt@kms_flip@2x-single-buffer-flip-vs-dpms-off-vs-modeset-interruptible:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#9934) +5 other tests skip
>      * igt@kms_flip@flip-vs-suspend:
> 
>           * shard-rkl: PASS -> INCOMPLETE (i915#16276 / i915#6113) +1 other
>             test incomplete
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#12314 / i915#12745 /
>             i915#13356 / i915#17183 / i915#4839 / i915#6113)
>      * igt@kms_flip@flip-vs-suspend@a-hdmi-a1:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#12314 / i915#12745 /
>             i915#13356 / i915#17183 / i915#6113)
>      * igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-64bpp-4tile-upscaling:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17484) +5 other tests skip
>      * igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytilegen12rcccs-downscaling:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17493) +1 other test skip
>      * igt@kms_flip_scaled_crc@flip-32bpp-ytileccs-to-64bpp-ytile-downscaling:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17522) +5 other tests skip
>      * igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-16bpp-4tile-upscaling:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#15643)
>      * igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-16bpp-xtile-downscaling:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#3555 / i915#8810 / i915#8813) +1
>             other test skip
>      * igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-32bpp-yftile-upscaling:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15643) +5 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#15643) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#15643) +3 other tests skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#15643) +2 other tests skip
>           * shard-dg2: NOTRUN -> SKIP (i915#15643)
>      * igt@kms_force_connector_basic@force-load-detect:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17452)
>      * igt@kms_frontbuffer_tracking@fbc-2p-indfb-fliptrack-mmap-gtt:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15990 / i915#8708) +11 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@fbc-suspend:
> 
>           * shard-mtlp: NOTRUN -> FAIL (i915#17276)
>      * igt@kms_frontbuffer_tracking@fbc-tiling-4:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#5439)
>      * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-cur-indfb-onoff:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15989) +25 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-spr-indfb-draw-pwrite:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15991 / i915#17428) +37 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-2p-scndscrn-pri-indfb-draw-mmap-gtt:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15990) +7 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-rgb101010-draw-blt:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15989) +9 other tests skip
>      * igt@kms_frontbuffer_tracking@fbchdr-tiling-4:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17559) +1 other test skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-1p-indfb-fliptrack-mmap-gtt:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15990 / i915#8708) +7 other tests
>             skip
>           * shard-dg1: NOTRUN -> SKIP (i915#15990 / i915#8708) +6 other tests
>             skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-indfb-pgflip-blt:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15102) +52 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-pri-shrfb-draw-mmap-cpu:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#15102) +3 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-2p-rte:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15991 / i915#5354) +12 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-rgb565-draw-blt:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15102) +15 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsr-tiling-4:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17559)
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-pri-shrfb-draw-mmap-cpu:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#15102) +11 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-spr-indfb-draw-mmap-gtt:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15102) +49 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-cur-indfb-draw-mmap-gtt:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#15990) +11 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-pri-indfb-draw-mmap-wc:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15990) +12 other tests skip
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17428) +2 other
>             tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-rgb101010-draw-mmap-wc:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15989) +35 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-y:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#10055)
>           * shard-dg2: NOTRUN -> SKIP (i915#10055)
>      * igt@kms_frontbuffer_tracking@hdr-1p-pri-indfb-multidraw:
> 
>           * shard-dg2: PASS -> SKIP (i915#15989) +10 other tests skip
>      * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-cur-indfb-move:
> 
>           * shard-glk: PASS -> SKIP (i915#17517)
>      * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-blt:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15989) +26 other tests skip
>      * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-spr-indfb-draw-mmap-cpu:
> 
>           * shard-rkl: PASS -> SKIP (i915#15989) +4 other tests skip
>      * igt@kms_frontbuffer_tracking@hdr-2p-primscrn-cur-indfb-draw-mmap-wc:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17517) +69 other tests skip
>      * igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-pwrite:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#15989) +8 other tests skip
>      * igt@kms_frontbuffer_tracking@hdr-suspend:
> 
>           * shard-glk10: NOTRUN -> INCOMPLETE (i915#13356 / i915#16056 /
>             i915#16593)
>      * igt@kms_frontbuffer_tracking@psr-1p-offscreen-pri-indfb-draw-mmap-gtt:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15104 / i915#15990)
>      * igt@kms_frontbuffer_tracking@psr-1p-primscrn-pri-indfb-draw-mmap-cpu:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17482) +176 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-1p-primscrn-spr-indfb-onoff:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17482) +9 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-2p-primscrn-spr-indfb-draw-mmap-wc:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17428 / i915#1825) +7 other tests
>             skip
>      * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-pri-shrfb-draw-mmap-wc:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17428) +95 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-pri-shrfb-draw-pwrite:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17482) +26 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-pri-shrfb-draw-render:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15991 / i915#17428 / i915#1825)
>             +21 other tests skip
>      * igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-cur-indfb-draw-blt:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#17428) +23 other tests skip
>      * igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-indfb-msflip-blt:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#15991) +15 other tests skip
>      * igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-cur-indfb-move:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17428) +93 other tests skip
>      * igt@kms_hdmi_audio_bw@dpms-audio-recovery:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#17103) +1 other test skip
>      * igt@kms_hdr@bpc-switch:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#16518 / i915#3555 / i915#8228)
>           * shard-rkl: NOTRUN -> SKIP (i915#16644 / i915#3555 / i915#8228) +1
>             other test skip
>           * shard-dg1: NOTRUN -> SKIP (i915#3555 / i915#8228)
>           * shard-glk10: NOTRUN -> SKIP (i915#17498)
>      * igt@kms_hdr@bpc-switch-suspend:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17498)
>      * igt@kms_hdr@static-swap:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#3555 / i915#8228) +1 other test
>             skip
>      * igt@kms_joiner@basic-big-joiner:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15460)
>      * igt@kms_joiner@basic-force-ultra-joiner:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17567)
>           * shard-dg2: NOTRUN -> SKIP (i915#15458)
>           * shard-rkl: NOTRUN -> SKIP (i915#15458)
>           * shard-dg1: NOTRUN -> SKIP (i915#15458)
>           * shard-tglu: NOTRUN -> SKIP (i915#15458)
>           * shard-mtlp: NOTRUN -> SKIP (i915#15458)
>      * igt@kms_joiner@invalid-modeset-big-joiner:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17512)
>           * shard-mtlp: NOTRUN -> SKIP (i915#15460)
>      * igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15638 / i915#15722)
>      * igt@kms_mst@mst-suspend-read-crc:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#16451)
>           * shard-dg2: NOTRUN -> SKIP (i915#16451)
>           * shard-rkl: NOTRUN -> SKIP (i915#16451)
>           * shard-dg1: NOTRUN -> SKIP (i915#16451)
>           * shard-tglu: NOTRUN -> SKIP (i915#16451)
>      * igt@kms_panel_fitting@atomic-fastset:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17577) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#6301)
>      * igt@kms_pipe_b_c_ivb@disable-pipe-b-enable-pipe-c:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17540)
>      * igt@kms_pipe_b_c_ivb@pipe-b-double-modeset-then-modeset-pipe-c:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#17455) +3 other tests skip
>           * shard-glk: NOTRUN -> SKIP (i915#17540) +2 other tests skip
>      * igt@kms_pipe_b_c_ivb@pipe-b-dpms-off-modeset-pipe-c:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17455)
>      * igt@kms_pipe_stress@stress-xrgb8888-4tiled:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17601)
>      * igt@kms_pipe_stress@stress-xrgb8888-yftiled:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#14712)
>           * shard-glk: NOTRUN -> DMESG-FAIL (i915#118 / i915#16396)
>      * igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier-source-clamping:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15709) +5 other tests skip
>      * igt@kms_plane@pixel-format-4-tiled-mtl-mc-ccs-modifier-source-clamping:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15709) +4 other tests skip
>           * shard-dg2: NOTRUN -> SKIP (i915#15709) +2 other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#15709)
>      * igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-modifier-source-clamping:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17479) +2 other tests skip
>      * igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-5:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#16386) +3 other tests skip
>      * igt@kms_plane@pixel-format-y-tiled-ccs-modifier@pipe-a-plane-4:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17494) +1 other test skip
>      * igt@kms_plane@pixel-format-y-tiled-modifier:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15709) +2 other tests skip
>      * igt@kms_plane@pixel-format-y-tiled-modifier@pipe-a-plane-4:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17494) +5 other tests skip
>      * igt@kms_plane@pixel-format-y-tiled-modifier@pipe-b-plane-7:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#16386) +1 other test skip
>           * shard-tglu: NOTRUN -> SKIP (i915#16386) +1 other test skip
>      * igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17700)
>           * shard-mtlp: NOTRUN -> SKIP (i915#16112)
>      * igt@kms_plane@plane-panning-bottom-right-suspend:
> 
>           * shard-mtlp: PASS -> FAIL (i915#17208) +1 other test fail
>      * igt@kms_plane_alpha_blend@alpha-basic:
> 
>           * shard-glk: NOTRUN -> FAIL (i915#12178)
>      * igt@kms_plane_alpha_blend@alpha-basic@pipe-a-hdmi-a-1:
> 
>           * shard-glk: NOTRUN -> FAIL (i915#7862) +1 other test fail
>      * igt@kms_plane_lowres@tiling-4:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17509)
>           * shard-tglu: NOTRUN -> SKIP (i915#3555) +1 other test skip
>           * shard-mtlp: NOTRUN -> SKIP (i915#10226 / i915#11614 / i915#3555 /
>             i915#8821)
>      * igt@kms_plane_lowres@tiling-4@pipe-c-edp-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#11614 / i915#3582) +3 other
>             tests skip
>      * igt@kms_plane_lowres@tiling-y:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#3555 / i915#8821)
>      * igt@kms_plane_multiple@2x-tiling-4:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#13958)
>           * shard-glk10: NOTRUN -> SKIP (i915#17586)
>      * igt@kms_plane_multiple@2x-tiling-y:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#13958)
>      * igt@kms_plane_multiple@tiling-4:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17542)
>           * shard-rkl: NOTRUN -> SKIP (i915#14259)
>           * shard-dg1: NOTRUN -> SKIP (i915#14259)
>           * shard-tglu: NOTRUN -> SKIP (i915#14259)
>      * igt@kms_plane_multiple@tiling-y:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#14259)
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-180-4-tiled:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17528)
>           * shard-rkl: NOTRUN -> SKIP (i915#17832)
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-yuyv:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17833) +44 other tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-2-y210:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17843) +17 other tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-xyuv8888:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17878) +8 other tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-y210:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#17843) +47 other tests skip
>      * igt@kms_plane_scaling@plane-downscale-max-crc-yf-tiled:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17832)
>           * shard-mtlp: NOTRUN -> SKIP (i915#17832)
>      * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled@pipe-c-hdmi-a-1-rgb565:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17843) +8 other tests skip
>      * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-1-xrgb16161616f:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#17843) +11 other tests skip
>      * igt@kms_pm_backlight@basic-brightness:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#12343 / i915#9812)
>      * igt@kms_pm_backlight@brightness-with-dpms:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#12343)
>      * igt@kms_pm_backlight@fade:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17462)
>      * igt@kms_pm_backlight@fade-with-dpms:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17462)
>      * igt@kms_pm_backlight@fade-with-suspend:
> 
>           * shard-mtlp: PASS -> INCOMPLETE (i915#17032)
>      * igt@kms_pm_dc@dc5-psr:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15948)
>      * igt@kms_pm_dc@dc6-psr:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17564)
>      * igt@kms_pm_dc@dc9-dpms:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#18107)
>      * igt@kms_pm_lpsp@screens-disabled:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#8430)
>           * shard-mtlp: NOTRUN -> SKIP (i915#8430)
>      * igt@kms_pm_rpm@dpms-lpsp:
> 
>           * shard-rkl: PASS -> SKIP (i915#15073) +1 other test skip
>      * igt@kms_pm_rpm@modeset-lpsp:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#15073)
>      * igt@kms_pm_rpm@modeset-lpsp-stress-no-wait:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#15073)
>           * shard-dg1: NOTRUN -> SKIP (i915#15073)
>      * igt@kms_pm_rpm@modeset-non-lpsp:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15073) +1 other test skip
>      * igt@kms_pm_rpm@modeset-non-lpsp-stress:
> 
>           * shard-dg2: PASS -> SKIP (i915#15073) +3 other tests skip
>      * igt@kms_pm_rpm@modeset-pc8-residency-stress:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17709)
>           * shard-rkl: NOTRUN -> SKIP (i915#17434 / i915#17450)
>      * igt@kms_pm_rpm@package-g7:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15403)
>      * igt@kms_pm_rpm@system-suspend-idle:
> 
>           * shard-rkl: PASS -> INCOMPLETE (i915#14419)
>      * igt@kms_pm_rpm@system-suspend-modeset:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#10553 / i915#13356)
>           * shard-dg2: PASS -> SKIP (i915#17764)
>      * igt@kms_prime@d3hot:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#6524)
>      * igt@kms_properties@colorop-properties-atomic:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17481)
>      * igt@kms_properties@colorop-properties-legacy:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17481)
>      * igt@kms_psr2_sf@fbc-pr-overlay-plane-update-sf-dmg-area:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#11520) +14 other tests skip
>      * igt@kms_psr2_sf@fbc-pr-overlay-primary-update-sf-dmg-area:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#11520) +9 other tests skip
>      * igt@kms_psr2_sf@fbc-psr2-cursor-plane-update-sf@pipe-b-edp-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#9808) +2 other tests skip
>      * igt@kms_psr2_sf@pr-cursor-plane-move-continuous-exceed-sf:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#12316) +2 other tests skip
>      * igt@kms_psr2_sf@pr-cursor-plane-update-sf:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#11520) +11 other tests skip
>      * igt@kms_psr2_sf@pr-primary-plane-update-sf-dmg-area:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#11520) +3 other tests skip
>      * igt@kms_psr2_sf@psr2-overlay-plane-move-continuous-exceed-fully-sf:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#11520) +3 other tests skip
>      * igt@kms_psr2_sf@psr2-overlay-plane-move-continuous-sf:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#11520) +3 other tests skip
>      * igt@kms_psr2_su@page_flip-nv12:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17546)
>           * shard-mtlp: NOTRUN -> SKIP (i915#4348)
>      * igt@kms_psr@fbc-pr-primary-mmap-gtt:
> 
>           * shard-glk11: NOTRUN -> SKIP (i915#17480) +2 other tests skip
>      * igt@kms_psr@fbc-pr-sprite-render:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#9732) +19 other tests skip
>      * igt@kms_psr@fbc-psr-primary-page-flip@edp-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#9688) +14 other tests skip
>      * igt@kms_psr@fbc-psr2-cursor-mmap-gtt:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17480) +42 other tests skip
>      * igt@kms_psr@pr-primary-render:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#1072 / i915#9732) +8 other tests
>             skip
>           * shard-rkl: NOTRUN -> SKIP (i915#1072 / i915#14544 / i915#9732) +3
>             other tests skip
>           * shard-dg1: NOTRUN -> SKIP (i915#1072 / i915#9732) +6 other tests
>             skip
>      * igt@kms_psr@psr-primary-mmap-gtt:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17480 / i915#9732) +2 other tests
>             skip
>      * igt@kms_psr@psr-primary-mmap-gtt@edp-1:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#4077 / i915#9688) +1 other test
>             skip
>      * igt@kms_psr@psr-primary-page-flip:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17480 / i915#9732)
>      * igt@kms_psr@psr2-cursor-mmap-gtt:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#1072 / i915#9732) +19 other tests
>             skip
>      * igt@kms_psr@psr2-no-drrs:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17480) +5 other tests skip
>      * igt@kms_psr_stress_test@invalidate-primary-flip-overlay:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#15949)
>      * igt@kms_rotation_crc@multiplane-rotation:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#15492 / i915#16184)
>      * igt@kms_rotation_crc@primary-4-tiled-reflect-x-0:
> 
>           * shard-dg1: NOTRUN -> SKIP (i915#5289)
>           * shard-tglu: NOTRUN -> SKIP (i915#5289)
>      * igt@kms_rotation_crc@primary-4-tiled-reflect-x-180:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#5289) +1 other test skip
>      * igt@kms_rotation_crc@primary-y-tiled-reflect-x-0:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#5289)
>      * igt@kms_rotation_crc@primary-y-tiled-reflect-x-90:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17488) +1 other test skip
>      * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-90:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#17432 / i915#5289)
>      * igt@kms_rotation_crc@sprite-rotation-90:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#15867) +2 other tests skip
>      * igt@kms_rotation_crc@sprite-rotation-90-pos-100-0:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#12755 / i915#15867)
>      * igt@kms_scaling_modes@scaling-mode-full-aspect:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17501)
>      * igt@kms_selftest@drm_framebuffer:
> 
>           * shard-glk: NOTRUN -> ABORT (i915#13179) +1 other test abort
>      * igt@kms_setmode@invalid-clone-exclusive-crtc:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17463)
>      * igt@kms_tiled_display@basic-test-pattern-with-chamelium:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#8623)
>           * shard-mtlp: NOTRUN -> SKIP (i915#8623)
>      * igt@kms_vblank@ts-continuation-suspend@pipe-c-hdmi-a-1:
> 
>           * shard-glk: NOTRUN -> INCOMPLETE (i915#12276 / i915#13356) +1
>             other test incomplete
>      * igt@kms_vrr@flip-basic:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#18088 / i915#3555 / i915#8808)
>      * igt@kms_vrr@flip-dpms:
> 
>           * shard-glk10: NOTRUN -> SKIP (i915#17520)
>      * igt@kms_vrr@flip-suspend:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#15243 / i915#18089 / i915#3555)
>      * igt@kms_vrr@max-min:
> 
>           * shard-tglu: NOTRUN -> SKIP (i915#18089 / i915#9906)
>      * igt@kms_vrr@negative-basic:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17520) +4 other tests skip
>           * shard-rkl: NOTRUN -> SKIP (i915#18089 / i915#3555 / i915#9906)
>      * igt@kms_vrr@seamless-rr-switch-virtual-top-down:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#18102)
>           * shard-rkl: NOTRUN -> SKIP (i915#18089)
>           * shard-dg1: NOTRUN -> SKIP (i915#18089)
>           * shard-mtlp: NOTRUN -> SKIP (i915#18088)
>      * igt@kms_vrr@seamless-rr-switch-vrr:
> 
>           * shard-rkl: NOTRUN -> SKIP (i915#18089 / i915#9906)
>      * igt@perf@gen12-group-exclusive-stream-ctx-handle:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17536) +1 other test skip
>      * igt@perf@global-sseu-config:
> 
>           * shard-mtlp: NOTRUN -> SKIP (i915#7387)
>           * shard-dg2: NOTRUN -> SKIP (i915#7387)
>      * igt@perf_pmu@busy-double-start:
> 
>           * shard-mtlp: NOTRUN -> FAIL (i915#4349) +2 other tests fail
>      * igt@perf_pmu@busy-double-start@vecs1:
> 
>           * shard-dg2: PASS -> FAIL (i915#4349) +4 other tests fail
>      * igt@perf_pmu@most-busy-idle-check-all:
> 
>           * shard-dg2: PASS -> FAIL (i915#15997) +1 other test fail
>           * shard-dg1: PASS -> FAIL (i915#15997) +1 other test fail
>           * shard-mtlp: PASS -> FAIL (i915#15997) +1 other test fail
>      * igt@prime_udl@share-import:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#16420)
>      * igt@prime_vgem@basic-fence-read:
> 
>           * shard-dg2: NOTRUN -> SKIP (i915#3291 / i915#3708) +1 other test
>             skip
>           * shard-rkl: NOTRUN -> SKIP (i915#14544 / i915#17448 / i915#3291 /
>             i915#3708)
>           * shard-dg1: NOTRUN -> SKIP (i915#3708)
>           * shard-mtlp: NOTRUN -> SKIP (i915#3708)
>      * igt@prime_vgem@coherency-gtt:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17467)
>      * igt@tools_test@sysfs_l3_parity:
> 
>           * shard-glk: NOTRUN -> SKIP (i915#17545)
> 
>     Possible fixes
> 
>      * igt@gem_ctx_freq@sysfs@gt0:
> 
>           * shard-dg2: FAIL (i915#9561) -> PASS +1 other test pass
>      * igt@gem_exec_suspend@basic-s0:
> 
>           * shard-dg2: INCOMPLETE (i915#13356) -> PASS +1 other test pass
>      * igt@gem_exec_suspend@basic-s3@smem:
> 
>           * shard-mtlp: INCOMPLETE (i915#13356) -> PASS +1 other test pass
>      * igt@gem_linear_blits@interruptible:
> 
>           * shard-dg1: FAIL -> PASS
>      * igt@gem_workarounds@suspend-resume-context:
> 
>           * shard-glk: INCOMPLETE (i915#13356) -> PASS
>      * igt@i915_suspend@forcewake:
> 
>           * shard-mtlp: ABORT (i915#17217) -> PASS
>      * igt@i915_suspend@sysfs-reader:
> 
>           * shard-rkl: INCOMPLETE (i915#4817) -> PASS
>      * igt@kms_3d@basic:
> 
>           * shard-mtlp: SKIP (i915#15726) -> PASS
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-d-edp-1:
> 
>           * shard-mtlp: FAIL (i915#17158) -> PASS +1 other test pass
>      * igt@kms_cursor_crc@cursor-onscreen-128x42:
> 
>           * shard-rkl: FAIL (i915#13566) -> PASS +1 other test pass
>      * igt@kms_cursor_crc@cursor-onscreen-256x85:
> 
>           * shard-tglu: FAIL (i915#13566) -> PASS +5 other tests pass
>      * igt@kms_cursor_crc@cursor-suspend:
> 
>           * shard-rkl: INCOMPLETE (i915#12358 / i915#14152) -> PASS
>      * igt@kms_dither@fb-8bpc-vs-panel-6bpc:
> 
>           * shard-dg2: SKIP (i915#3555) -> PASS
>      * igt@kms_flip@blocking-wf_vblank@d-hdmi-a1:
> 
>           * shard-dg2: FAIL (i915#14600) -> PASS +1 other test pass
>      * igt@kms_flip@flip-vs-expired-vblank:
> 
>           * shard-dg2: FAIL (i915#13027) -> PASS
>      * igt@kms_flip_tiling@flip-change-tiling:
> 
>           * shard-mtlp: DMESG-FAIL (i915#16175) -> PASS
>      * igt@kms_flip_tiling@flip-change-tiling@pipe-a-edp-1-linear-to-4-rc-ccs:
> 
>           * shard-mtlp: FAIL (i915#15733) -> PASS +2 other tests pass
>      * igt@kms_flip_tiling@flip-change-tiling@pipe-a-edp-1-linear-to-4-rc-ccs-cc:
> 
>           * shard-mtlp: DMESG-WARN (i915#16175) -> PASS
>      * igt@kms_frontbuffer_tracking@fbchdr-1p-pri-indfb-multidraw:
> 
>           * shard-glk: SKIP (i915#17517) -> PASS +6 other tests pass
>      * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-indfb-pgflip-blt:
> 
>           * shard-rkl: SKIP (i915#15989) -> PASS +7 other tests pass
>      * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-shrfb-draw-render:
> 
>           * shard-dg2: SKIP (i915#15989) -> PASS +10 other tests pass
>      * igt@kms_hdr@static-toggle-dpms:
> 
>           * shard-dg2: SKIP (i915#16518 / i915#3555 / i915#8228) -> PASS
>      * igt@kms_joiner@invalid-modeset-force-big-joiner:
> 
>           * shard-dg2: SKIP (i915#15459) -> PASS
>      * igt@kms_pipe_crc_basic@suspend-read-crc:
> 
>           * shard-rkl: INCOMPLETE (i915#12756 / i915#13476) -> PASS
>      * igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled:
> 
>           * shard-glk: DMESG-FAIL (i915#17914) -> PASS
>      * igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-b-hdmi-a-1-xrgb8888:
> 
>           * shard-glk: DMESG-FAIL (i915#118) -> PASS
>      * igt@kms_pm_lpsp@kms-lpsp:
> 
>           * shard-dg2: SKIP (i915#9340) -> PASS
>      * igt@kms_pm_rpm@modeset-lpsp-stress:
> 
>           * shard-rkl: SKIP (i915#15073) -> PASS +1 other test pass
>      * igt@kms_pm_rpm@modeset-non-lpsp:
> 
>           * shard-dg2: SKIP (i915#15073) -> PASS
>      * igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait:
> 
>           * shard-dg1: SKIP (i915#15073) -> PASS +1 other test pass
>      * igt@perf_pmu@busy-idle@bcs0:
> 
>           * shard-mtlp: FAIL (i915#4349) -> PASS +5 other tests pass
>      * igt@perf_pmu@busy-idle@vcs0:
> 
>           * shard-dg2: FAIL (i915#4349) -> PASS +5 other tests pass
>           * shard-dg1: FAIL (i915#4349) -> PASS +3 other tests pass
> 
>     Warnings
> 
>      * igt@device_reset@unbind-cold-reset-rebind:
> 
>           * shard-rkl: SKIP (i915#11078 / i915#14544) -> SKIP (i915#11078)
>      * igt@gem_ccs@block-copy-compressed:
> 
>           * shard-rkl: SKIP (i915#3555 / i915#9323) -> SKIP (i915#14544 /
>             i915#3555 / i915#9323)
>      * igt@gem_ccs@large-ctrl-surf-copy:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#17854) -> SKIP (i915#17854)
>      * igt@gem_change_handle@change_prime:
> 
>           * shard-rkl: SKIP (i915#17971) -> SKIP (i915#14544 / i915#17971)
>      * igt@gem_create@create-ext-cpu-access-big:
> 
>           * shard-rkl: SKIP (i915#6335) -> SKIP (i915#14544 / i915#6335)
>      * igt@gem_ctx_isolation@preservation-s3:
> 
>           * shard-mtlp: ABORT (i915#17146 / i915#17906) -> FAIL (i915#17176)
>             +1 other test fail
>      * igt@gem_ctx_sseu@invalid-args:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#280) -> SKIP (i915#280)
>      * igt@gem_exec_balancer@parallel-keep-submit-fence:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#4525) -> SKIP (i915#4525)
>      * igt@gem_exec_flush@basic-batch-kernel-default-cmd:
> 
>           * shard-rkl: SKIP (i915#3711) -> SKIP (i915#14544 / i915#3711)
>      * igt@gem_exec_reloc@basic-cpu-gtt-active:
> 
>           * shard-rkl: SKIP (i915#3281) -> SKIP (i915#14544 / i915#3281) +1
>             other test skip
>      * igt@gem_exec_reloc@basic-cpu-noreloc:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#3281) -> SKIP (i915#3281) +4
>             other tests skip
>      * igt@gem_huc_copy@huc-copy:
> 
>           * shard-rkl: SKIP (i915#2190) -> SKIP (i915#14544 / i915#2190)
>      * igt@gem_lmem_swapping@parallel-random:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#4613) -> SKIP (i915#4613)
>      * igt@gem_pwrite@basic-random:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#3282) -> SKIP (i915#3282) +3
>             other tests skip
>      * igt@gem_readwrite@new-obj:
> 
>           * shard-rkl: SKIP (i915#3282) -> SKIP (i915#14544 / i915#3282) +1
>             other test skip
>      * igt@gem_userptr_blits@coherency-sync:
> 
>           * shard-rkl: SKIP (i915#17433 / i915#3297) -> SKIP (i915#14544 /
>             i915#17433 / i915#3297)
>      * igt@gen7_exec_parse@load-register-reg:
> 
>           * shard-rkl: SKIP (i915#17455) -> SKIP (i915#14544 / i915#17455)
>      * igt@gen9_exec_parse@batch-without-end:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#2527) -> SKIP (i915#2527) +1
>             other test skip
>      * igt@gen9_exec_parse@bb-start-param:
> 
>           * shard-rkl: SKIP (i915#2527) -> SKIP (i915#14544 / i915#2527)
>      * igt@i915_power@sanity:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#7984) -> SKIP (i915#7984)
>      * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#4538 / i915#5286) -> SKIP
>             (i915#4538 / i915#5286) +1 other test skip
>      * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180:
> 
>           * shard-rkl: SKIP (i915#4538 / i915#5286) -> SKIP (i915#14544 /
>             i915#4538 / i915#5286) +1 other test skip
>      * igt@kms_big_fb@linear-max-hw-stride-32bpp-rotate-180-hflip:
> 
>           * shard-rkl: SKIP (i915#3828) -> SKIP (i915#14544 / i915#3828)
>      * igt@kms_big_fb@y-tiled-8bpp-rotate-90:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#17431 / i915#3638) -> SKIP
>             (i915#17431 / i915#3638) +1 other test skip
>      * igt@kms_big_fb@yf-tiled-16bpp-rotate-180:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#4538) -> SKIP (i915#4538) +1
>             other test skip
>      * igt@kms_big_fb@yf-tiled-addfb:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#17432) -> SKIP (i915#17432)
>      * igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip:
> 
>           * shard-rkl: SKIP (i915#4538) -> SKIP (i915#14544 / i915#4538) +2
>             other tests skip
>      * igt@kms_ccs@bad-pixel-format-4-tiled-mtl-mc-ccs@pipe-b-hdmi-a-2:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#6095) -> SKIP (i915#6095) +5
>             other tests skip
>      * igt@kms_ccs@bad-pixel-format-4-tiled-mtl-rc-ccs-cc:
> 
>           * shard-rkl: SKIP (i915#14098 / i915#14544 / i915#6095) -> SKIP
>             (i915#14098 / i915#6095) +7 other tests skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs:
> 
>           * shard-rkl: SKIP (i915#12313) -> SKIP (i915#12313 / i915#14544)
>      * igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs-cc@pipe-a-hdmi-a-2:
> 
>           * shard-rkl: SKIP (i915#6095) -> SKIP (i915#14544 / i915#6095) +1
>             other test skip
>      * igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs-cc@pipe-c-hdmi-a-2:
> 
>           * shard-rkl: SKIP (i915#14098 / i915#6095) -> SKIP (i915#14098 /
>             i915#14544 / i915#6095) +3 other tests skip
>      * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-d-edp-1:
> 
>           * shard-mtlp: FAIL (i915#17158) -> INCOMPLETE (i915#15582) +1 other
>             test incomplete
>      * igt@kms_cdclk@mode-transition-all-outputs:
> 
>           * shard-rkl: SKIP (i915#3742) -> SKIP (i915#14544 / i915#3742)
>      * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt709:
> 
>           * shard-rkl: SKIP (i915#17427) -> SKIP (i915#14544 / i915#17427)
>      * igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4:
> 
>           * shard-rkl: SKIP (i915#16471 / i915#17427) -> SKIP (i915#14544 /
>             i915#16471 / i915#17427)
>      * igt@kms_chamelium_frames@dp-frame-dump:
> 
>           * shard-rkl: SKIP (i915#11151 / i915#7828) -> SKIP (i915#11151 /
>             i915#14544 / i915#7828) +1 other test skip
>      * igt@kms_chamelium_hpd@dp-hpd-after-suspend:
> 
>           * shard-rkl: SKIP (i915#11151 / i915#14544 / i915#7828) -> SKIP
>             (i915#11151 / i915#7828) +1 other test skip
>      * igt@kms_content_protection@legacy:
> 
>           * shard-dg2: FAIL (i915#15539) -> SKIP (i915#15865)
>      * igt@kms_content_protection@legacy-hdcp14:
> 
>           * shard-rkl: SKIP (i915#15865) -> SKIP (i915#14544 / i915#15865) +1
>             other test skip
>      * igt@kms_cursor_crc@cursor-random-512x170:
> 
>           * shard-dg2: SKIP (i915#13049) -> SKIP (i915#13049 / i915#3359) +2
>             other tests skip
>      * igt@kms_cursor_crc@cursor-random-512x512:
> 
>           * shard-rkl: SKIP (i915#13049) -> SKIP (i915#13049 / i915#14544)
>      * igt@kms_cursor_crc@cursor-sliding-512x512:
> 
>           * shard-dg2: SKIP (i915#13049 / i915#3359) -> SKIP (i915#13049)
>      * igt@kms_cursor_legacy@cursora-vs-flipb-varying-size:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#17428) -> SKIP (i915#17428)
>             +17 other tests skip
>      * igt@kms_dsc@dsc-fractional-bpp:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#16361) -> SKIP (i915#16361)
>      * igt@kms_dsc@dsc-fractional-bpp-with-bpc-ultrajoiner:
> 
>           * shard-rkl: SKIP (i915#16361) -> SKIP (i915#14544 / i915#16361)
>      * igt@kms_feature_discovery@dsc:
> 
>           * shard-rkl: SKIP (i915#16600) -> SKIP (i915#14544 / i915#16600)
>      * igt@kms_flip@2x-flip-vs-absolute-wf_vblank-interruptible:
> 
>           * shard-rkl: SKIP (i915#9934) -> SKIP (i915#14544 / i915#9934)
>      * igt@kms_flip@2x-flip-vs-suspend:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#9934) -> SKIP (i915#9934)
>      * igt@kms_flip_scaled_crc@flip-32bpp-yftileccs-to-64bpp-yftile-upscaling:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#15643) -> SKIP (i915#15643)
>      * igt@kms_frontbuffer_tracking@fbc-2p-primscrn-pri-indfb-draw-mmap-wc:
> 
>           * shard-rkl: SKIP (i915#17428 / i915#1825) -> SKIP (i915#14544 /
>             i915#17428 / i915#1825)
>      * igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-pri-shrfb-draw-render:
> 
>           * shard-rkl: SKIP (i915#17428) -> SKIP (i915#14544 / i915#17428)
>             +24 other tests skip
>      * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-rte:
> 
>           * shard-rkl: SKIP (i915#15102) -> SKIP (i915#14544 / i915#15102)
>             +18 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-1p-primscrn-indfb-plflip-blt:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#15102) -> SKIP (i915#15102)
>             +11 other tests skip
>      * igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#17428 / i915#1825) -> SKIP
>             (i915#17428 / i915#1825) +1 other test skip
>      * igt@kms_hdr@brightness-with-hdr:
> 
>           * shard-mtlp: SKIP (i915#12713 / i915#16490) -> SKIP (i915#1187 /
>             i915#12713 / i915#16490)
>      * igt@kms_joiner@invalid-modeset-big-joiner:
> 
>           * shard-rkl: SKIP (i915#15460) -> SKIP (i915#14544 / i915#15460)
>      * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-2-y210:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#17843) -> SKIP (i915#17843) +8
>             other tests skip
>      * igt@kms_pm_backlight@bad-brightness:
> 
>           * shard-rkl: SKIP (i915#12343 / i915#5354) -> SKIP (i915#12343 /
>             i915#14544 / i915#5354)
>      * igt@kms_pm_backlight@fade-with-dpms:
> 
>           * shard-rkl: SKIP (i915#12343 / i915#14544 / i915#5354) -> SKIP
>             (i915#12343 / i915#5354)
>      * igt@kms_pm_dc@dc9-dpms:
> 
>           * shard-rkl: SKIP (i915#14544 / i915#15739) -> SKIP (i915#15739)
>      * igt@kms_pm_lpsp@kms-lpsp:
> 
>           * shard-dg1: SKIP (i915#3828) -> SKIP (i915#9340)
>      * igt@kms_psr2_sf@pr-overlay-plane-update-continuous-sf:
> 
>           * shard-rkl: SKIP (i915#11520 / i915#14544) -> SKIP (i915#11520) +2
>             other tests skip
>      * igt@kms_psr2_sf@psr2-plane-move-sf-dmg-area:
> 
>           * shard-rkl: SKIP (i915#11520) -> SKIP (i915#11520 / i915#14544)
>      * igt@kms_psr2_su@page_flip-xrgb8888:
> 
>           * shard-rkl: SKIP (i915#9683) -> SKIP (i915#14544 / i915#9683)
>      * igt@kms_psr@fbc-psr2-sprite-render:
> 
>           * shard-rkl: SKIP (i915#1072 / i915#9732) -> SKIP (i915#1072 /
>             i915#14544 / i915#9732) +6 other tests skip
>      * igt@kms_psr@psr-cursor-mmap-cpu:
> 
>           * shard-rkl: SKIP (i915#1072 / i915#14544 / i915#9732) -> SKIP
>             (i915#1072 / i915#9732) +3 other tests skip
>      * igt@kms_rotation_crc@primary-y-tiled-reflect-x-270:
> 
>           * shard-dg2: SKIP (i915#15867 / i915#5190) -> SKIP (i915#12755 /
>             i915#15867 / i915#5190)
>      * igt@kms_rotation_crc@sprite-rotation-270:
> 
>           * shard-dg2: SKIP (i915#12755 / i915#15867) -> SKIP (i915#15867)
>      * igt@kms_vrr@flip-basic-fastset:
> 
>           * shard-dg2: SKIP (i915#18088 / i915#18102 / i915#9906) -> SKIP
>             (i915#18102 / i915#9906)
>      * igt@kms_vrr@flipline:
> 
>           * shard-dg2: SKIP (i915#15243 / i915#18102 / i915#3555) -> SKIP
>             (i915#15243 / i915#18088 / i915#18102 / i915#3555) +1 other test
>             skip
>      * igt@kms_vrr@seamless-rr-switch-virtual-bottom-up:
> 
>           * shard-dg2: SKIP (i915#18088 / i915#18102) -> SKIP (i915#18102)
> 
> Build changes
> 
>      * CI: CI-20190529 -> None
>      * IGT: IGT_9248 -> IGTPW_16343
>      * Piglit: piglit_4509 -> None
> 
>    CI-20190529: 20190529
>    CI_DRM_19766: 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e @
>    git://anongit.freedesktop.org/gfx-ci/linux
>    IGTPW_16343: 16343
>    IGT_9248: 9248
>    piglit_4509: fdc5a4ca11124ab8413c7988896eec4c97336694 @
>    git://anongit.freedesktop.org/piglit
