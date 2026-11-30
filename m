Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0821C606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 12:42:30 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F3DE10E067;
	Mon, 30 Nov 2026 12:42:29 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B926510EF84;
 Mon, 30 Nov 2026 12:41:28 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2086904181041015822=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=97_i915=2ECI=2EFull=3A_failure_for_series_starting_with_=5B?=
 =?utf-8?q?1/9=5D_tests/amdgpu/amd=5Ffuzzing=5Fkfd=3A_fix_skip=3D=3D2_permis?=
 =?utf-8?q?sive_IOCTL_handling?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: vitaly.prosyak@amd.com
Cc: igt-dev@lists.freedesktop.org
Date: Mon, 30 Nov 2026 12:41:28 -0000
Message-ID: <179604248870.10301.17709273645309485084@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130012256.65432-1-vitaly.prosyak@amd.com>
In-Reply-To: <20261130012256.65432-1-vitaly.prosyak@amd.com>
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
Reply-To: igt-dev@lists.freedesktop.org
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>

--===============2086904181041015822==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: series starting with [1/9] tests/amdgpu/amd_fuzzing_kfd: fix skip==2 permissive IOCTL handling
URL   : https://patchwork.freedesktop.org/series/179971/
State : failure

== Summary ==

CI Bug Log - changes from IGT_9211_full -> IGTPW_16238_full
====================================================

Summary
-------

  **FAILURE**

  Serious unknown changes coming with IGTPW_16238_full absolutely need to be
  verified manually.
  
  If you think the reported changes have nothing to do with the changes
  introduced in IGTPW_16238_full, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
  to document this new failure mode, which will reduce false positives in CI.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/index.html

Participating hosts (9 -> 8)
------------------------------

  Missing    (1): shard-snb 

Possible new issues
-------------------

  Here are the unknown changes that may have been introduced in IGTPW_16238_full:

### IGT changes ###

#### Possible regressions ####

  * igt@fbdev@read:
    - shard-dg2:          [PASS][1] -> ([FAIL][2], [FAIL][3])
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-3/igt@fbdev@read.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@fbdev@read.html
   [3]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@fbdev@read.html
    - shard-dg1:          [PASS][4] -> ([FAIL][5], [FAIL][6])
   [4]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg1-15/igt@fbdev@read.html
   [5]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@fbdev@read.html
   [6]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@fbdev@read.html

  * igt@kms_content_protection@uevent-hdcp14@pipe-a-dp-2:
    - shard-dg2:          NOTRUN -> [FAIL][7]
   [7]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@uevent-hdcp14@pipe-a-dp-2.html

  * igt@perf_pmu@rc6-suspend:
    - shard-mtlp:         [PASS][8] -> ([PASS][9], [FAIL][10])
   [8]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-1/igt@perf_pmu@rc6-suspend.html
   [9]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@perf_pmu@rc6-suspend.html
   [10]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@perf_pmu@rc6-suspend.html

  
#### Warnings ####

  * igt@kms_content_protection@uevent-hdcp14:
    - shard-dg2:          [SKIP][11] ([i915#15865]) -> [FAIL][12]
   [11]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-7/igt@kms_content_protection@uevent-hdcp14.html
   [12]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@uevent-hdcp14.html

  
New tests
---------

  New tests have been introduced between IGT_9211_full and IGTPW_16238_full:

### New IGT tests (3) ###

  * igt@kms_properties@colorop-properties-legacy@pipe-a-hdmi-a-2:
    - Statuses : 1 pass(s)
    - Exec time: [0.42] s

  * igt@kms_properties@colorop-properties-legacy@pipe-b-hdmi-a-2:
    - Statuses : 1 pass(s)
    - Exec time: [0.37] s

  * igt@kms_properties@colorop-properties-legacy@pipe-c-hdmi-a-2:
    - Statuses : 1 pass(s)
    - Exec time: [0.41] s

  

Known issues
------------

  Here are the changes found in IGTPW_16238_full that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@api_intel_bb@crc32:
    - shard-glk:          NOTRUN -> ([SKIP][13], [SKIP][14]) ([i915#17576])
   [13]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@api_intel_bb@crc32.html
   [14]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@api_intel_bb@crc32.html

  * igt@api_intel_bb@object-reloc-keep-cache:
    - shard-mtlp:         NOTRUN -> [SKIP][15] ([i915#8411])
   [15]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@api_intel_bb@object-reloc-keep-cache.html

  * igt@api_intel_bb@object-reloc-purge-cache:
    - shard-dg2:          NOTRUN -> ([SKIP][16], [SKIP][17]) ([i915#8411])
   [16]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@api_intel_bb@object-reloc-purge-cache.html
   [17]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@api_intel_bb@object-reloc-purge-cache.html
    - shard-dg1:          NOTRUN -> ([SKIP][18], [SKIP][19]) ([i915#8411])
   [18]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@api_intel_bb@object-reloc-purge-cache.html
   [19]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@api_intel_bb@object-reloc-purge-cache.html

  * igt@device_reset@cold-reset-bound:
    - shard-tglu:         NOTRUN -> [SKIP][20] ([i915#11078])
   [20]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@device_reset@cold-reset-bound.html
    - shard-glk:          NOTRUN -> ([SKIP][21], [SKIP][22]) ([i915#17537]) +1 other test ( 2 skip )
   [21]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@device_reset@cold-reset-bound.html
   [22]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@device_reset@cold-reset-bound.html

  * igt@device_reset@unbind-cold-reset-rebind:
    - shard-dg1:          NOTRUN -> ([SKIP][23], [SKIP][24]) ([i915#11078])
   [23]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@device_reset@unbind-cold-reset-rebind.html
   [24]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@device_reset@unbind-cold-reset-rebind.html
    - shard-dg2:          NOTRUN -> ([SKIP][25], [SKIP][26]) ([i915#11078])
   [25]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@device_reset@unbind-cold-reset-rebind.html
   [26]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@device_reset@unbind-cold-reset-rebind.html

  * igt@gem_bad_reloc@negative-reloc-bltcopy:
    - shard-mtlp:         NOTRUN -> [SKIP][27] ([i915#3281]) +1 other test skip
   [27]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_bad_reloc@negative-reloc-bltcopy.html

  * igt@gem_caching@read-writes:
    - shard-mtlp:         NOTRUN -> ([SKIP][28], [SKIP][29]) ([i915#4873])
   [28]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_caching@read-writes.html
   [29]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@gem_caching@read-writes.html

  * igt@gem_ccs@block-multicopy-compressed:
    - shard-glk:          NOTRUN -> ([SKIP][30], [SKIP][31]) ([i915#17499])
   [30]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@gem_ccs@block-multicopy-compressed.html
   [31]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@gem_ccs@block-multicopy-compressed.html
    - shard-tglu:         NOTRUN -> [SKIP][32] ([i915#9323])
   [32]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@gem_ccs@block-multicopy-compressed.html

  * igt@gem_ccs@block-multicopy-inplace:
    - shard-glk11:        NOTRUN -> [SKIP][33] ([i915#17499])
   [33]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_ccs@block-multicopy-inplace.html

  * igt@gem_ccs@ctrl-surf-copy-new-ctx:
    - shard-glk10:        NOTRUN -> [SKIP][34] ([i915#17499])
   [34]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_ccs@ctrl-surf-copy-new-ctx.html

  * igt@gem_ccs@suspend-resume@xmajor-compressed-compfmt0-lmem0-lmem0:
    - shard-dg2:          [PASS][35] -> [INCOMPLETE][36] ([i915#13356] / [i915#16348])
   [35]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-8/igt@gem_ccs@suspend-resume@xmajor-compressed-compfmt0-lmem0-lmem0.html
   [36]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@gem_ccs@suspend-resume@xmajor-compressed-compfmt0-lmem0-lmem0.html

  * igt@gem_close_race@multigpu-basic-process:
    - shard-mtlp:         NOTRUN -> [SKIP][37] ([i915#7697])
   [37]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@gem_close_race@multigpu-basic-process.html
    - shard-glk10:        NOTRUN -> [SKIP][38] ([i915#17568])
   [38]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_close_race@multigpu-basic-process.html

  * igt@gem_compute@compute-square:
    - shard-glk:          NOTRUN -> [SKIP][39] ([i915#17552])
   [39]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_compute@compute-square.html
    - shard-glk10:        NOTRUN -> [SKIP][40] ([i915#17552])
   [40]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_compute@compute-square.html

  * igt@gem_create@create-ext-cpu-access-big:
    - shard-mtlp:         NOTRUN -> ([SKIP][41], [SKIP][42]) ([i915#6335])
   [41]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_create@create-ext-cpu-access-big.html
   [42]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@gem_create@create-ext-cpu-access-big.html
    - shard-dg2:          NOTRUN -> [FAIL][43] ([i915#15454])
   [43]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_create@create-ext-cpu-access-big.html

  * igt@gem_create@create-ext-set-pat:
    - shard-glk11:        NOTRUN -> [SKIP][44] ([i915#17530])
   [44]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_create@create-ext-set-pat.html
    - shard-glk:          NOTRUN -> [SKIP][45] ([i915#17530])
   [45]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_create@create-ext-set-pat.html

  * igt@gem_ctx_freq@sysfs@gt0:
    - shard-dg2:          NOTRUN -> ([FAIL][46], [PASS][47]) ([i915#9561]) +1 other test ( 1 fail, 1 pass )
   [46]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_ctx_freq@sysfs@gt0.html
   [47]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_ctx_freq@sysfs@gt0.html

  * igt@gem_ctx_isolation@preservation-s3@vecs0:
    - shard-mtlp:         [PASS][48] -> ([FAIL][49], [FAIL][50]) ([i915#17176])
   [48]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-5/igt@gem_ctx_isolation@preservation-s3@vecs0.html
   [49]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@gem_ctx_isolation@preservation-s3@vecs0.html
   [50]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_ctx_isolation@preservation-s3@vecs0.html

  * igt@gem_ctx_param@set-priority-not-supported:
    - shard-glk10:        NOTRUN -> [SKIP][51] ([i915#17535])
   [51]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_ctx_param@set-priority-not-supported.html
    - shard-rkl:          NOTRUN -> [SKIP][52] ([i915#17444])
   [52]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_ctx_param@set-priority-not-supported.html

  * igt@gem_ctx_persistence@hang:
    - shard-glk10:        NOTRUN -> [SKIP][53] ([i915#17527])
   [53]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_ctx_persistence@hang.html

  * igt@gem_ctx_persistence@heartbeat-hostile:
    - shard-dg2:          NOTRUN -> [SKIP][54] ([i915#8555])
   [54]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_ctx_persistence@heartbeat-hostile.html

  * igt@gem_ctx_persistence@heartbeat-stop:
    - shard-dg2:          NOTRUN -> ([SKIP][55], [SKIP][56]) ([i915#8555])
   [55]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_ctx_persistence@heartbeat-stop.html
   [56]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_ctx_persistence@heartbeat-stop.html
    - shard-dg1:          NOTRUN -> ([SKIP][57], [SKIP][58]) ([i915#8555])
   [57]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_ctx_persistence@heartbeat-stop.html
   [58]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_ctx_persistence@heartbeat-stop.html

  * igt@gem_ctx_sseu@engines:
    - shard-mtlp:         NOTRUN -> ([SKIP][59], [SKIP][60]) ([i915#280])
   [59]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@gem_ctx_sseu@engines.html
   [60]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@gem_ctx_sseu@engines.html

  * igt@gem_ctx_sseu@invalid-args:
    - shard-dg2:          NOTRUN -> ([SKIP][61], [SKIP][62]) ([i915#280])
   [61]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_ctx_sseu@invalid-args.html
   [62]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_ctx_sseu@invalid-args.html
    - shard-rkl:          NOTRUN -> ([SKIP][63], [SKIP][64]) ([i915#280])
   [63]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@gem_ctx_sseu@invalid-args.html
   [64]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_ctx_sseu@invalid-args.html
    - shard-dg1:          NOTRUN -> ([SKIP][65], [SKIP][66]) ([i915#280])
   [65]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@gem_ctx_sseu@invalid-args.html
   [66]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@gem_ctx_sseu@invalid-args.html
    - shard-glk10:        NOTRUN -> [SKIP][67] ([i915#17496])
   [67]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_ctx_sseu@invalid-args.html
    - shard-glk:          NOTRUN -> [SKIP][68] ([i915#17496])
   [68]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gem_ctx_sseu@invalid-args.html

  * igt@gem_eio@hibernate:
    - shard-mtlp:         [PASS][69] -> ([PASS][70], [INCOMPLETE][71]) ([i915#17190] / [i915#7975])
   [69]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-2/igt@gem_eio@hibernate.html
   [70]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@gem_eio@hibernate.html
   [71]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@gem_eio@hibernate.html

  * igt@gem_eio@in-flight-suspend:
    - shard-mtlp:         NOTRUN -> ([INCOMPLETE][72], [INCOMPLETE][73]) ([i915#17190])
   [72]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@gem_eio@in-flight-suspend.html
   [73]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_eio@in-flight-suspend.html

  * igt@gem_eio@kms:
    - shard-rkl:          NOTRUN -> ([DMESG-WARN][74], [DMESG-WARN][75]) ([i915#13363])
   [74]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_eio@kms.html
   [75]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_eio@kms.html
    - shard-tglu:         [PASS][76] -> [DMESG-WARN][77] ([i915#13363])
   [76]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-5/igt@gem_eio@kms.html
   [77]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@gem_eio@kms.html

  * igt@gem_exec_balancer@bonded-dual:
    - shard-dg2:          NOTRUN -> ([SKIP][78], [SKIP][79]) ([i915#4771]) +1 other test ( 2 skip )
   [78]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_exec_balancer@bonded-dual.html
   [79]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_exec_balancer@bonded-dual.html

  * igt@gem_exec_balancer@bonded-pair:
    - shard-mtlp:         NOTRUN -> [SKIP][80] ([i915#4771])
   [80]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@gem_exec_balancer@bonded-pair.html

  * igt@gem_exec_balancer@bonded-sync:
    - shard-dg2:          NOTRUN -> [SKIP][81] ([i915#4771])
   [81]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_exec_balancer@bonded-sync.html
    - shard-dg1:          NOTRUN -> ([SKIP][82], [SKIP][83]) ([i915#4771]) +2 other tests ( 2 skip )
   [82]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_exec_balancer@bonded-sync.html
   [83]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_exec_balancer@bonded-sync.html

  * igt@gem_exec_balancer@invalid-bonds:
    - shard-dg2:          NOTRUN -> [SKIP][84] ([i915#4036])
   [84]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_exec_balancer@invalid-bonds.html
    - shard-dg1:          NOTRUN -> ([SKIP][85], [SKIP][86]) ([i915#4036])
   [85]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@gem_exec_balancer@invalid-bonds.html
   [86]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@gem_exec_balancer@invalid-bonds.html

  * igt@gem_exec_balancer@parallel-balancer:
    - shard-glk11:        NOTRUN -> [SKIP][87] ([i915#17547]) +1 other test skip
   [87]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_exec_balancer@parallel-balancer.html

  * igt@gem_exec_balancer@parallel-bb-first:
    - shard-glk10:        NOTRUN -> [SKIP][88] ([i915#17547]) +1 other test skip
   [88]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_exec_balancer@parallel-bb-first.html
    - shard-glk:          NOTRUN -> [SKIP][89] ([i915#17547]) +1 other test skip
   [89]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gem_exec_balancer@parallel-bb-first.html

  * igt@gem_exec_balancer@parallel-keep-in-fence:
    - shard-tglu:         NOTRUN -> ([SKIP][90], [SKIP][91]) ([i915#4525])
   [90]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@gem_exec_balancer@parallel-keep-in-fence.html
   [91]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@gem_exec_balancer@parallel-keep-in-fence.html

  * igt@gem_exec_balancer@parallel-keep-submit-fence:
    - shard-rkl:          NOTRUN -> [SKIP][92] ([i915#4525])
   [92]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_exec_balancer@parallel-keep-submit-fence.html
    - shard-tglu:         NOTRUN -> [SKIP][93] ([i915#4525])
   [93]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@gem_exec_balancer@parallel-keep-submit-fence.html

  * igt@gem_exec_balancer@parallel-ordering:
    - shard-glk:          NOTRUN -> ([SKIP][94], [SKIP][95]) ([i915#17547]) +1 other test ( 2 skip )
   [94]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@gem_exec_balancer@parallel-ordering.html
   [95]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@gem_exec_balancer@parallel-ordering.html
    - shard-rkl:          NOTRUN -> ([SKIP][96], [SKIP][97]) ([i915#14544] / [i915#4525])
   [96]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_exec_balancer@parallel-ordering.html
   [97]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_exec_balancer@parallel-ordering.html

  * igt@gem_exec_balancer@parallel-out-fence:
    - shard-rkl:          NOTRUN -> ([SKIP][98], [SKIP][99]) ([i915#4525])
   [98]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_balancer@parallel-out-fence.html
   [99]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@gem_exec_balancer@parallel-out-fence.html

  * igt@gem_exec_balancer@sliced:
    - shard-dg2:          NOTRUN -> ([SKIP][100], [SKIP][101]) ([i915#4812])
   [100]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_exec_balancer@sliced.html
   [101]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_exec_balancer@sliced.html

  * igt@gem_exec_capture@capture-recoverable:
    - shard-tglu:         NOTRUN -> [SKIP][102] ([i915#6344])
   [102]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@gem_exec_capture@capture-recoverable.html
    - shard-glk10:        NOTRUN -> [SKIP][103] ([i915#17711])
   [103]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_exec_capture@capture-recoverable.html

  * igt@gem_exec_fence@concurrent:
    - shard-mtlp:         NOTRUN -> ([SKIP][104], [SKIP][105]) ([i915#4812]) +1 other test ( 2 skip )
   [104]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_exec_fence@concurrent.html
   [105]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@gem_exec_fence@concurrent.html

  * igt@gem_exec_flush@basic-uc-rw-default:
    - shard-dg2:          NOTRUN -> ([SKIP][106], [SKIP][107]) ([i915#3539] / [i915#4852]) +1 other test ( 2 skip )
   [106]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_exec_flush@basic-uc-rw-default.html
   [107]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_exec_flush@basic-uc-rw-default.html
    - shard-dg1:          NOTRUN -> ([SKIP][108], [SKIP][109]) ([i915#3539] / [i915#4852]) +1 other test ( 2 skip )
   [108]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_exec_flush@basic-uc-rw-default.html
   [109]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_exec_flush@basic-uc-rw-default.html

  * igt@gem_exec_params@secure-non-root:
    - shard-glk10:        NOTRUN -> [SKIP][110] ([i915#17523])
   [110]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_exec_params@secure-non-root.html
    - shard-glk:          NOTRUN -> [SKIP][111] ([i915#17523]) +1 other test skip
   [111]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gem_exec_params@secure-non-root.html
    - shard-tglu:         NOTRUN -> [SKIP][112] ([i915#17416])
   [112]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@gem_exec_params@secure-non-root.html

  * igt@gem_exec_reloc@basic-cpu-gtt-noreloc:
    - shard-dg2:          NOTRUN -> ([SKIP][113], [SKIP][114]) ([i915#3281]) +9 other tests ( 2 skip )
   [113]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_exec_reloc@basic-cpu-gtt-noreloc.html
   [114]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_exec_reloc@basic-cpu-gtt-noreloc.html

  * igt@gem_exec_reloc@basic-cpu-read-noreloc:
    - shard-mtlp:         NOTRUN -> ([SKIP][115], [SKIP][116]) ([i915#3281]) +2 other tests ( 2 skip )
   [115]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_exec_reloc@basic-cpu-read-noreloc.html
   [116]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@gem_exec_reloc@basic-cpu-read-noreloc.html

  * igt@gem_exec_reloc@basic-gtt-wc-noreloc:
    - shard-rkl:          NOTRUN -> ([SKIP][117], [SKIP][118]) ([i915#3281]) +7 other tests ( 2 skip )
   [117]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_reloc@basic-gtt-wc-noreloc.html
   [118]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_exec_reloc@basic-gtt-wc-noreloc.html
    - shard-dg1:          NOTRUN -> ([SKIP][119], [SKIP][120]) ([i915#3281]) +7 other tests ( 2 skip )
   [119]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_exec_reloc@basic-gtt-wc-noreloc.html
   [120]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_exec_reloc@basic-gtt-wc-noreloc.html

  * igt@gem_exec_reloc@basic-range:
    - shard-rkl:          NOTRUN -> [SKIP][121] ([i915#3281]) +1 other test skip
   [121]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@gem_exec_reloc@basic-range.html

  * igt@gem_exec_reloc@basic-wc-cpu-noreloc:
    - shard-dg1:          NOTRUN -> [SKIP][122] ([i915#3281]) +3 other tests skip
   [122]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gem_exec_reloc@basic-wc-cpu-noreloc.html

  * igt@gem_exec_reloc@basic-wc-gtt:
    - shard-dg2:          NOTRUN -> [SKIP][123] ([i915#3281]) +3 other tests skip
   [123]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_exec_reloc@basic-wc-gtt.html

  * igt@gem_exec_reloc@basic-write-gtt-noreloc:
    - shard-rkl:          NOTRUN -> ([SKIP][124], [SKIP][125]) ([i915#14544] / [i915#3281])
   [124]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_exec_reloc@basic-write-gtt-noreloc.html
   [125]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_exec_reloc@basic-write-gtt-noreloc.html

  * igt@gem_exec_schedule@preempt-queue:
    - shard-mtlp:         NOTRUN -> ([SKIP][126], [SKIP][127]) ([i915#4537] / [i915#4812])
   [126]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@gem_exec_schedule@preempt-queue.html
   [127]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@gem_exec_schedule@preempt-queue.html
    - shard-dg2:          NOTRUN -> [SKIP][128] ([i915#4537] / [i915#4812])
   [128]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_exec_schedule@preempt-queue.html

  * igt@gem_exec_schedule@reorder-wide:
    - shard-dg2:          NOTRUN -> ([SKIP][129], [SKIP][130]) ([i915#4537] / [i915#4812]) +2 other tests ( 2 skip )
   [129]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_exec_schedule@reorder-wide.html
   [130]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_exec_schedule@reorder-wide.html
    - shard-dg1:          NOTRUN -> ([SKIP][131], [SKIP][132]) ([i915#4812]) +2 other tests ( 2 skip )
   [131]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_exec_schedule@reorder-wide.html
   [132]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_exec_schedule@reorder-wide.html

  * igt@gem_exec_schedule@semaphore-power:
    - shard-rkl:          NOTRUN -> [SKIP][133] ([i915#7276])
   [133]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_schedule@semaphore-power.html
    - shard-dg1:          NOTRUN -> [SKIP][134] ([i915#4812])
   [134]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_exec_schedule@semaphore-power.html

  * igt@gem_exec_suspend@basic-s0:
    - shard-rkl:          [PASS][135] -> [INCOMPLETE][136] ([i915#13356]) +1 other test incomplete
   [135]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-4/igt@gem_exec_suspend@basic-s0.html
   [136]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_exec_suspend@basic-s0.html

  * igt@gem_fence_thrash@bo-copy:
    - shard-dg1:          NOTRUN -> [SKIP][137] ([i915#4860]) +1 other test skip
   [137]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gem_fence_thrash@bo-copy.html

  * igt@gem_fence_thrash@bo-write-verify-none:
    - shard-dg1:          NOTRUN -> ([SKIP][138], [SKIP][139]) ([i915#4860]) +2 other tests ( 2 skip )
   [138]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_fence_thrash@bo-write-verify-none.html
   [139]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@gem_fence_thrash@bo-write-verify-none.html

  * igt@gem_fence_thrash@bo-write-verify-x:
    - shard-dg2:          NOTRUN -> ([SKIP][140], [SKIP][141]) ([i915#4860]) +3 other tests ( 2 skip )
   [140]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_fence_thrash@bo-write-verify-x.html
   [141]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_fence_thrash@bo-write-verify-x.html
    - shard-mtlp:         NOTRUN -> [SKIP][142] ([i915#4860])
   [142]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@gem_fence_thrash@bo-write-verify-x.html

  * igt@gem_gtt_cpu_tlb:
    - shard-mtlp:         NOTRUN -> ([SKIP][143], [SKIP][144]) ([i915#4077]) +5 other tests ( 2 skip )
   [143]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_gtt_cpu_tlb.html
   [144]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@gem_gtt_cpu_tlb.html

  * igt@gem_huc_copy@huc-copy:
    - shard-tglu:         NOTRUN -> [SKIP][145] ([i915#2190])
   [145]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@gem_huc_copy@huc-copy.html

  * igt@gem_lmem_evict@dontneed-evict-race:
    - shard-glk10:        NOTRUN -> [SKIP][146] ([i915#17605])
   [146]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_lmem_evict@dontneed-evict-race.html
    - shard-mtlp:         NOTRUN -> [SKIP][147] ([i915#4613])
   [147]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_lmem_evict@dontneed-evict-race.html

  * igt@gem_lmem_swapping@basic:
    - shard-glk11:        NOTRUN -> [SKIP][148] ([i915#17503])
   [148]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_lmem_swapping@basic.html

  * igt@gem_lmem_swapping@heavy-multi:
    - shard-rkl:          NOTRUN -> [SKIP][149] ([i915#4613])
   [149]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_lmem_swapping@heavy-multi.html

  * igt@gem_lmem_swapping@heavy-random:
    - shard-glk:          NOTRUN -> [SKIP][150] ([i915#17503] / [i915#4613]) +4 other tests skip
   [150]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gem_lmem_swapping@heavy-random.html
    - shard-rkl:          NOTRUN -> ([SKIP][151], [SKIP][152]) ([i915#14544] / [i915#4613]) +1 other test ( 2 skip )
   [151]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_lmem_swapping@heavy-random.html
   [152]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_lmem_swapping@heavy-random.html

  * igt@gem_lmem_swapping@heavy-verify-random:
    - shard-mtlp:         NOTRUN -> ([SKIP][153], [SKIP][154]) ([i915#4613]) +1 other test ( 2 skip )
   [153]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_lmem_swapping@heavy-verify-random.html
   [154]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@gem_lmem_swapping@heavy-verify-random.html

  * igt@gem_lmem_swapping@heavy-verify-random-ccs:
    - shard-tglu:         NOTRUN -> [SKIP][155] ([i915#4613]) +1 other test skip
   [155]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@gem_lmem_swapping@heavy-verify-random-ccs.html

  * igt@gem_lmem_swapping@massive:
    - shard-glk:          NOTRUN -> ([SKIP][156], [SKIP][157]) ([i915#17503] / [i915#4613]) +2 other tests ( 2 skip )
   [156]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gem_lmem_swapping@massive.html
   [157]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_lmem_swapping@massive.html

  * igt@gem_lmem_swapping@parallel-random-engines:
    - shard-glk10:        NOTRUN -> [SKIP][158] ([i915#17503]) +3 other tests skip
   [158]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_lmem_swapping@parallel-random-engines.html

  * igt@gem_lmem_swapping@parallel-random-verify-ccs:
    - shard-rkl:          NOTRUN -> ([SKIP][159], [SKIP][160]) ([i915#4613]) +1 other test ( 2 skip )
   [159]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_lmem_swapping@parallel-random-verify-ccs.html
   [160]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_lmem_swapping@parallel-random-verify-ccs.html
    - shard-dg1:          NOTRUN -> ([SKIP][161], [SKIP][162]) ([i915#12193])
   [161]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_lmem_swapping@parallel-random-verify-ccs.html
   [162]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_lmem_swapping@parallel-random-verify-ccs.html

  * igt@gem_lmem_swapping@parallel-random-verify-ccs@lmem0:
    - shard-dg1:          NOTRUN -> ([SKIP][163], [SKIP][164]) ([i915#4565])
   [163]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_lmem_swapping@parallel-random-verify-ccs@lmem0.html
   [164]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_lmem_swapping@parallel-random-verify-ccs@lmem0.html

  * igt@gem_lmem_swapping@random:
    - shard-tglu:         NOTRUN -> ([SKIP][165], [SKIP][166]) ([i915#4613]) +1 other test ( 2 skip )
   [165]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@gem_lmem_swapping@random.html
   [166]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@gem_lmem_swapping@random.html

  * igt@gem_mmap@bad-object:
    - shard-dg1:          NOTRUN -> ([SKIP][167], [SKIP][168]) ([i915#4083]) +8 other tests ( 2 skip )
   [167]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_mmap@bad-object.html
   [168]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_mmap@bad-object.html

  * igt@gem_mmap@pf-nonblock:
    - shard-dg1:          NOTRUN -> [SKIP][169] ([i915#4083])
   [169]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_mmap@pf-nonblock.html

  * igt@gem_mmap@short-mmap:
    - shard-mtlp:         NOTRUN -> ([SKIP][170], [SKIP][171]) ([i915#4083]) +3 other tests ( 2 skip )
   [170]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@gem_mmap@short-mmap.html
   [171]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_mmap@short-mmap.html

  * igt@gem_mmap_gtt@basic-small-bo-tiledx:
    - shard-dg2:          NOTRUN -> [SKIP][172] ([i915#4077]) +4 other tests skip
   [172]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_mmap_gtt@basic-small-bo-tiledx.html

  * igt@gem_mmap_gtt@basic-write-cpu-read-gtt:
    - shard-glk10:        NOTRUN -> [SKIP][173] ([i915#17572])
   [173]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_mmap_gtt@basic-write-cpu-read-gtt.html
    - shard-glk:          NOTRUN -> [SKIP][174] ([i915#17572])
   [174]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_mmap_gtt@basic-write-cpu-read-gtt.html

  * igt@gem_mmap_gtt@coherency:
    - shard-glk11:        NOTRUN -> [SKIP][175] ([i915#17582])
   [175]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_mmap_gtt@coherency.html
    - shard-glk:          NOTRUN -> [SKIP][176] ([i915#17582])
   [176]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gem_mmap_gtt@coherency.html

  * igt@gem_mmap_gtt@cpuset-medium-copy-xy:
    - shard-dg2:          NOTRUN -> ([SKIP][177], [SKIP][178]) ([i915#4077]) +5 other tests ( 2 skip )
   [177]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_mmap_gtt@cpuset-medium-copy-xy.html
   [178]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_mmap_gtt@cpuset-medium-copy-xy.html
    - shard-dg1:          NOTRUN -> ([SKIP][179], [SKIP][180]) ([i915#4077]) +5 other tests ( 2 skip )
   [179]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_mmap_gtt@cpuset-medium-copy-xy.html
   [180]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_mmap_gtt@cpuset-medium-copy-xy.html

  * igt@gem_mmap_gtt@hang-busy:
    - shard-tglu:         [PASS][181] -> ([PASS][182], [INCOMPLETE][183]) ([i915#17933])
   [181]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-5/igt@gem_mmap_gtt@hang-busy.html
   [182]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@gem_mmap_gtt@hang-busy.html
   [183]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@gem_mmap_gtt@hang-busy.html

  * igt@gem_mmap_wc@close:
    - shard-dg2:          NOTRUN -> ([SKIP][184], [SKIP][185]) ([i915#4083]) +7 other tests ( 2 skip )
   [184]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_mmap_wc@close.html
   [185]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@gem_mmap_wc@close.html

  * igt@gem_partial_pwrite_pread@reads:
    - shard-rkl:          NOTRUN -> ([SKIP][186], [SKIP][187]) ([i915#3282]) +1 other test ( 2 skip )
   [186]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_partial_pwrite_pread@reads.html
   [187]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_partial_pwrite_pread@reads.html

  * igt@gem_partial_pwrite_pread@reads-snoop:
    - shard-mtlp:         NOTRUN -> [SKIP][188] ([i915#3282])
   [188]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_partial_pwrite_pread@reads-snoop.html

  * igt@gem_partial_pwrite_pread@reads-uncached:
    - shard-dg2:          NOTRUN -> ([SKIP][189], [SKIP][190]) ([i915#3282]) +5 other tests ( 2 skip )
   [189]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_partial_pwrite_pread@reads-uncached.html
   [190]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_partial_pwrite_pread@reads-uncached.html
    - shard-dg1:          NOTRUN -> ([SKIP][191], [SKIP][192]) ([i915#3282]) +7 other tests ( 2 skip )
   [191]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_partial_pwrite_pread@reads-uncached.html
   [192]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_partial_pwrite_pread@reads-uncached.html

  * igt@gem_partial_pwrite_pread@write-display:
    - shard-dg1:          NOTRUN -> [SKIP][193] ([i915#3282])
   [193]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_partial_pwrite_pread@write-display.html
    - shard-mtlp:         NOTRUN -> ([SKIP][194], [SKIP][195]) ([i915#3282]) +1 other test ( 2 skip )
   [194]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_partial_pwrite_pread@write-display.html
   [195]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@gem_partial_pwrite_pread@write-display.html

  * igt@gem_partial_pwrite_pread@writes-after-reads-display:
    - shard-dg2:          NOTRUN -> [SKIP][196] ([i915#3282]) +2 other tests skip
   [196]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_partial_pwrite_pread@writes-after-reads-display.html

  * igt@gem_pread@display:
    - shard-rkl:          NOTRUN -> [SKIP][197] ([i915#3282]) +1 other test skip
   [197]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_pread@display.html

  * igt@gem_pread@exhaustion:
    - shard-tglu:         NOTRUN -> [WARN][198] ([i915#2658])
   [198]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@gem_pread@exhaustion.html

  * igt@gem_pwrite@basic-exhaustion:
    - shard-glk:          NOTRUN -> [WARN][199] ([i915#14702] / [i915#2658])
   [199]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@gem_pwrite@basic-exhaustion.html

  * igt@gem_pxp@hw-rejects-pxp-buffer:
    - shard-rkl:          NOTRUN -> ([SKIP][200], [SKIP][201]) ([i915#13717])
   [200]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_pxp@hw-rejects-pxp-buffer.html
   [201]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_pxp@hw-rejects-pxp-buffer.html
    - shard-tglu:         NOTRUN -> [SKIP][202] ([i915#13398])
   [202]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@gem_pxp@hw-rejects-pxp-buffer.html
    - shard-mtlp:         NOTRUN -> [SKIP][203] ([i915#13398])
   [203]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@gem_pxp@hw-rejects-pxp-buffer.html

  * igt@gem_pxp@regular-baseline-src-copy-readible:
    - shard-dg2:          NOTRUN -> ([SKIP][204], [SKIP][205]) ([i915#4270]) +2 other tests ( 2 skip )
   [204]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_pxp@regular-baseline-src-copy-readible.html
   [205]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_pxp@regular-baseline-src-copy-readible.html
    - shard-dg1:          NOTRUN -> ([SKIP][206], [SKIP][207]) ([i915#4270]) +3 other tests ( 2 skip )
   [206]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_pxp@regular-baseline-src-copy-readible.html
   [207]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_pxp@regular-baseline-src-copy-readible.html

  * igt@gem_pxp@reject-modify-context-protection-off-3:
    - shard-glk:          NOTRUN -> ([SKIP][208], [SKIP][209]) ([i915#17521]) +5 other tests ( 2 skip )
   [208]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@gem_pxp@reject-modify-context-protection-off-3.html
   [209]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@gem_pxp@reject-modify-context-protection-off-3.html
    - shard-dg2:          NOTRUN -> [SKIP][210] ([i915#4270])
   [210]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_pxp@reject-modify-context-protection-off-3.html

  * igt@gem_pxp@reject-modify-context-protection-on:
    - shard-glk11:        NOTRUN -> [SKIP][211] ([i915#17521]) +1 other test skip
   [211]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_pxp@reject-modify-context-protection-on.html

  * igt@gem_pxp@verify-pxp-execution-after-suspend-resume:
    - shard-glk10:        NOTRUN -> [SKIP][212] ([i915#17521]) +3 other tests skip
   [212]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_pxp@verify-pxp-execution-after-suspend-resume.html
    - shard-glk:          NOTRUN -> [SKIP][213] ([i915#17521])
   [213]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gem_pxp@verify-pxp-execution-after-suspend-resume.html

  * igt@gem_render_copy@linear-to-vebox-yf-tiled:
    - shard-dg2:          NOTRUN -> [SKIP][214] ([i915#5190] / [i915#8428])
   [214]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@gem_render_copy@linear-to-vebox-yf-tiled.html

  * igt@gem_render_copy@y-tiled-ccs-to-y-tiled-ccs:
    - shard-mtlp:         NOTRUN -> [SKIP][215] ([i915#8428]) +1 other test skip
   [215]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@gem_render_copy@y-tiled-ccs-to-y-tiled-ccs.html

  * igt@gem_render_copy@y-tiled-ccs-to-yf-tiled-mc-ccs:
    - shard-glk:          NOTRUN -> ([SKIP][216], [SKIP][217]) ([i915#17492]) +1 other test ( 2 skip )
   [216]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_render_copy@y-tiled-ccs-to-yf-tiled-mc-ccs.html
   [217]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@gem_render_copy@y-tiled-ccs-to-yf-tiled-mc-ccs.html

  * igt@gem_render_copy@y-tiled-mc-ccs-to-yf-tiled-ccs:
    - shard-glk10:        NOTRUN -> [SKIP][218] ([i915#17492]) +6 other tests skip
   [218]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_render_copy@y-tiled-mc-ccs-to-yf-tiled-ccs.html
    - shard-glk:          NOTRUN -> [SKIP][219] ([i915#17492]) +4 other tests skip
   [219]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_render_copy@y-tiled-mc-ccs-to-yf-tiled-ccs.html

  * igt@gem_render_copy@yf-tiled-ccs-to-y-tiled:
    - shard-dg2:          NOTRUN -> ([SKIP][220], [SKIP][221]) ([i915#5190] / [i915#8428]) +4 other tests ( 2 skip )
   [220]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@gem_render_copy@yf-tiled-ccs-to-y-tiled.html
   [221]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_render_copy@yf-tiled-ccs-to-y-tiled.html

  * igt@gem_render_copy@yf-tiled-to-vebox-linear:
    - shard-glk11:        NOTRUN -> [SKIP][222] ([i915#17492])
   [222]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_render_copy@yf-tiled-to-vebox-linear.html

  * igt@gem_render_tiled_blits@basic:
    - shard-dg1:          NOTRUN -> ([SKIP][223], [SKIP][224]) ([i915#4079])
   [223]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_render_tiled_blits@basic.html
   [224]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_render_tiled_blits@basic.html
    - shard-mtlp:         NOTRUN -> [SKIP][225] ([i915#4079])
   [225]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@gem_render_tiled_blits@basic.html

  * igt@gem_set_tiling_vs_blt@tiled-to-untiled:
    - shard-dg2:          NOTRUN -> ([SKIP][226], [SKIP][227]) ([i915#4079]) +1 other test ( 2 skip )
   [226]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_set_tiling_vs_blt@tiled-to-untiled.html
   [227]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_set_tiling_vs_blt@tiled-to-untiled.html
    - shard-rkl:          NOTRUN -> [SKIP][228] ([i915#8411])
   [228]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_set_tiling_vs_blt@tiled-to-untiled.html
    - shard-dg1:          NOTRUN -> [SKIP][229] ([i915#4079])
   [229]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_set_tiling_vs_blt@tiled-to-untiled.html

  * igt@gem_softpin@evict-snoop:
    - shard-rkl:          NOTRUN -> [SKIP][230] ([i915#17430])
   [230]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@gem_softpin@evict-snoop.html
    - shard-dg1:          NOTRUN -> ([SKIP][231], [SKIP][232]) ([i915#4885])
   [231]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_softpin@evict-snoop.html
   [232]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_softpin@evict-snoop.html
    - shard-glk:          NOTRUN -> ([SKIP][233], [SKIP][234]) ([i915#17551])
   [233]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@gem_softpin@evict-snoop.html
   [234]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@gem_softpin@evict-snoop.html
    - shard-dg2:          NOTRUN -> ([SKIP][235], [SKIP][236]) ([i915#4885])
   [235]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_softpin@evict-snoop.html
   [236]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_softpin@evict-snoop.html

  * igt@gem_softpin@noreloc-s3:
    - shard-glk:          [PASS][237] -> [INCOMPLETE][238] ([i915#13356] / [i915#13809] / [i915#16193])
   [237]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk6/igt@gem_softpin@noreloc-s3.html
   [238]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@gem_softpin@noreloc-s3.html
    - shard-rkl:          [PASS][239] -> ([INCOMPLETE][240], [PASS][241]) ([i915#13809] / [i915#16226])
   [239]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@gem_softpin@noreloc-s3.html
   [240]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_softpin@noreloc-s3.html
   [241]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_softpin@noreloc-s3.html

  * igt@gem_tiled_blits@basic:
    - shard-mtlp:         NOTRUN -> [SKIP][242] ([i915#4077]) +1 other test skip
   [242]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_tiled_blits@basic.html

  * igt@gem_unfence_active_buffers:
    - shard-dg1:          NOTRUN -> ([SKIP][243], [SKIP][244]) ([i915#4879])
   [243]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@gem_unfence_active_buffers.html
   [244]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_unfence_active_buffers.html

  * igt@gem_userptr_blits@coherency-unsync:
    - shard-mtlp:         NOTRUN -> ([SKIP][245], [SKIP][246]) ([i915#3297])
   [245]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@gem_userptr_blits@coherency-unsync.html
   [246]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_userptr_blits@coherency-unsync.html

  * igt@gem_userptr_blits@create-destroy-unsync:
    - shard-dg2:          NOTRUN -> ([SKIP][247], [SKIP][248]) ([i915#3297])
   [247]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_userptr_blits@create-destroy-unsync.html
   [248]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_userptr_blits@create-destroy-unsync.html
    - shard-rkl:          NOTRUN -> ([SKIP][249], [SKIP][250]) ([i915#3297]) +1 other test ( 2 skip )
   [249]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_userptr_blits@create-destroy-unsync.html
   [250]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@gem_userptr_blits@create-destroy-unsync.html
    - shard-dg1:          NOTRUN -> [SKIP][251] ([i915#3297])
   [251]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gem_userptr_blits@create-destroy-unsync.html

  * igt@gem_userptr_blits@dmabuf-sync:
    - shard-glk:          NOTRUN -> ([SKIP][252], [SKIP][253]) ([i915#17507] / [i915#3323])
   [252]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@gem_userptr_blits@dmabuf-sync.html
   [253]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@gem_userptr_blits@dmabuf-sync.html
    - shard-dg1:          NOTRUN -> ([SKIP][254], [SKIP][255]) ([i915#3297])
   [254]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_userptr_blits@dmabuf-sync.html
   [255]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_userptr_blits@dmabuf-sync.html

  * igt@gem_userptr_blits@map-fixed-invalidate:
    - shard-dg2:          NOTRUN -> [SKIP][256] ([i915#3297] / [i915#4880])
   [256]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_userptr_blits@map-fixed-invalidate.html
    - shard-dg1:          NOTRUN -> ([SKIP][257], [SKIP][258]) ([i915#3297] / [i915#4880])
   [257]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@gem_userptr_blits@map-fixed-invalidate.html
   [258]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@gem_userptr_blits@map-fixed-invalidate.html

  * igt@gem_userptr_blits@readonly-pwrite-unsync:
    - shard-glk:          NOTRUN -> [SKIP][259] ([i915#17507]) +3 other tests skip
   [259]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gem_userptr_blits@readonly-pwrite-unsync.html

  * igt@gem_userptr_blits@readonly-unsync:
    - shard-rkl:          NOTRUN -> [SKIP][260] ([i915#3297])
   [260]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_userptr_blits@readonly-unsync.html

  * igt@gem_userptr_blits@relocations:
    - shard-dg2:          NOTRUN -> [SKIP][261] ([i915#3281] / [i915#3297])
   [261]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@gem_userptr_blits@relocations.html
    - shard-dg1:          NOTRUN -> [SKIP][262] ([i915#3281] / [i915#3297])
   [262]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gem_userptr_blits@relocations.html

  * igt@gem_userptr_blits@unsync-overlap:
    - shard-glk10:        NOTRUN -> [SKIP][263] ([i915#17507]) +2 other tests skip
   [263]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_userptr_blits@unsync-overlap.html

  * igt@gem_userptr_blits@unsync-unmap-cycles:
    - shard-glk11:        NOTRUN -> [SKIP][264] ([i915#17507]) +1 other test skip
   [264]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_userptr_blits@unsync-unmap-cycles.html
    - shard-dg2:          NOTRUN -> [SKIP][265] ([i915#3297])
   [265]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_userptr_blits@unsync-unmap-cycles.html

  * igt@gem_workarounds@suspend-resume-context:
    - shard-glk11:        NOTRUN -> [INCOMPLETE][266] ([i915#13356])
   [266]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_workarounds@suspend-resume-context.html

  * igt@gem_workarounds@suspend-resume-fd:
    - shard-glk11:        NOTRUN -> [INCOMPLETE][267] ([i915#13356] / [i915#14586])
   [267]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_workarounds@suspend-resume-fd.html

  * igt@gen3_render_linear_blits:
    - shard-glk10:        NOTRUN -> [SKIP][268] ([i915#17555])
   [268]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gen3_render_linear_blits.html

  * igt@gen3_render_mixed_blits:
    - shard-glk10:        NOTRUN -> [SKIP][269] ([i915#17532])
   [269]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gen3_render_mixed_blits.html
    - shard-dg2:          NOTRUN -> ([SKIP][270], [SKIP][271]) ([i915#17455]) +4 other tests ( 2 skip )
   [270]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gen3_render_mixed_blits.html
   [271]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gen3_render_mixed_blits.html

  * igt@gen3_render_tiledy_blits:
    - shard-glk:          NOTRUN -> ([SKIP][272], [SKIP][273]) ([i915#17578])
   [272]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gen3_render_tiledy_blits.html
   [273]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gen3_render_tiledy_blits.html

  * igt@gen7_exec_parse@basic-allocation:
    - shard-dg2:          NOTRUN -> [SKIP][274] ([i915#17455]) +1 other test skip
   [274]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gen7_exec_parse@basic-allocation.html

  * igt@gen7_exec_parse@basic-offset:
    - shard-rkl:          NOTRUN -> ([SKIP][275], [SKIP][276]) ([i915#17455]) +2 other tests ( 2 skip )
   [275]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gen7_exec_parse@basic-offset.html
   [276]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gen7_exec_parse@basic-offset.html
    - shard-mtlp:         NOTRUN -> [SKIP][277] ([i915#17455]) +1 other test skip
   [277]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gen7_exec_parse@basic-offset.html

  * igt@gen7_exec_parse@bitmasks:
    - shard-glk:          NOTRUN -> ([SKIP][278], [SKIP][279]) ([i915#17505]) +1 other test ( 2 skip )
   [278]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@gen7_exec_parse@bitmasks.html
   [279]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gen7_exec_parse@bitmasks.html

  * igt@gen7_exec_parse@chained-batch:
    - shard-glk:          NOTRUN -> [SKIP][280] ([i915#17505])
   [280]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gen7_exec_parse@chained-batch.html
    - shard-rkl:          NOTRUN -> ([SKIP][281], [SKIP][282]) ([i915#14544] / [i915#17455])
   [281]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gen7_exec_parse@chained-batch.html
   [282]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gen7_exec_parse@chained-batch.html

  * igt@gen7_exec_parse@load-register-reg:
    - shard-tglu:         NOTRUN -> ([SKIP][283], [SKIP][284]) ([i915#17455]) +1 other test ( 2 skip )
   [283]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@gen7_exec_parse@load-register-reg.html
   [284]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@gen7_exec_parse@load-register-reg.html

  * igt@gen7_exec_parse@oacontrol-tracking:
    - shard-tglu:         NOTRUN -> [SKIP][285] ([i915#17455]) +2 other tests skip
   [285]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@gen7_exec_parse@oacontrol-tracking.html

  * igt@gen9_exec_parse@bb-oversize:
    - shard-rkl:          NOTRUN -> [SKIP][286] ([i915#2527]) +1 other test skip
   [286]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gen9_exec_parse@bb-oversize.html

  * igt@gen9_exec_parse@bb-secure:
    - shard-dg2:          NOTRUN -> [SKIP][287] ([i915#2856]) +1 other test skip
   [287]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gen9_exec_parse@bb-secure.html

  * igt@gen9_exec_parse@bb-start-cmd:
    - shard-tglu:         NOTRUN -> [SKIP][288] ([i915#2527] / [i915#2856])
   [288]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@gen9_exec_parse@bb-start-cmd.html

  * igt@gen9_exec_parse@bb-start-param:
    - shard-rkl:          NOTRUN -> ([SKIP][289], [SKIP][290]) ([i915#2527]) +2 other tests ( 2 skip )
   [289]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gen9_exec_parse@bb-start-param.html
   [290]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@gen9_exec_parse@bb-start-param.html

  * igt@gen9_exec_parse@cmd-crossing-page:
    - shard-dg1:          NOTRUN -> [SKIP][291] ([i915#2527])
   [291]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gen9_exec_parse@cmd-crossing-page.html

  * igt@gen9_exec_parse@shadow-peek:
    - shard-dg2:          NOTRUN -> ([SKIP][292], [SKIP][293]) ([i915#2856]) +2 other tests ( 2 skip )
   [292]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gen9_exec_parse@shadow-peek.html
   [293]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gen9_exec_parse@shadow-peek.html
    - shard-dg1:          NOTRUN -> ([SKIP][294], [SKIP][295]) ([i915#2527]) +3 other tests ( 2 skip )
   [294]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gen9_exec_parse@shadow-peek.html
   [295]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gen9_exec_parse@shadow-peek.html

  * igt@gen9_exec_parse@unaligned-jump:
    - shard-mtlp:         NOTRUN -> [SKIP][296] ([i915#2856]) +1 other test skip
   [296]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gen9_exec_parse@unaligned-jump.html

  * igt@gen9_exec_parse@valid-registers:
    - shard-tglu:         NOTRUN -> ([SKIP][297], [SKIP][298]) ([i915#2527] / [i915#2856]) +1 other test ( 2 skip )
   [297]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@gen9_exec_parse@valid-registers.html
   [298]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@gen9_exec_parse@valid-registers.html

  * igt@gpu_buddy@gpu_buddy:
    - shard-tglu:         NOTRUN -> [SKIP][299] ([i915#15678])
   [299]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@gpu_buddy@gpu_buddy.html

  * igt@i915_drm_fdinfo@busy-idle-check-all@rcs0:
    - shard-mtlp:         NOTRUN -> ([SKIP][300], [SKIP][301]) ([i915#11527]) +6 other tests ( 2 skip )
   [300]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@i915_drm_fdinfo@busy-idle-check-all@rcs0.html
   [301]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@i915_drm_fdinfo@busy-idle-check-all@rcs0.html

  * igt@i915_drm_fdinfo@busy-idle-check-all@vcs0:
    - shard-dg2:          NOTRUN -> ([SKIP][302], [SKIP][303]) ([i915#11527]) +7 other tests ( 2 skip )
   [302]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@i915_drm_fdinfo@busy-idle-check-all@vcs0.html
   [303]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@i915_drm_fdinfo@busy-idle-check-all@vcs0.html

  * igt@i915_drm_fdinfo@busy-idle-check-all@vcs1:
    - shard-dg1:          NOTRUN -> ([SKIP][304], [SKIP][305]) ([i915#11527]) +5 other tests ( 2 skip )
   [304]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@i915_drm_fdinfo@busy-idle-check-all@vcs1.html
   [305]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@i915_drm_fdinfo@busy-idle-check-all@vcs1.html

  * igt@i915_drm_fdinfo@isolation@rcs0:
    - shard-dg2:          NOTRUN -> [SKIP][306] ([i915#14073]) +7 other tests skip
   [306]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_drm_fdinfo@isolation@rcs0.html
    - shard-dg1:          NOTRUN -> ([SKIP][307], [SKIP][308]) ([i915#14073]) +11 other tests ( 2 skip )
   [307]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@i915_drm_fdinfo@isolation@rcs0.html
   [308]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@i915_drm_fdinfo@isolation@rcs0.html

  * igt@i915_drm_fdinfo@most-busy-check-all@vcs1:
    - shard-dg1:          NOTRUN -> [SKIP][309] ([i915#14073]) +5 other tests skip
   [309]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@i915_drm_fdinfo@most-busy-check-all@vcs1.html

  * igt@i915_drm_fdinfo@most-busy-check-all@vecs0:
    - shard-dg2:          NOTRUN -> ([SKIP][310], [SKIP][311]) ([i915#14073]) +7 other tests ( 2 skip )
   [310]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@i915_drm_fdinfo@most-busy-check-all@vecs0.html
   [311]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@i915_drm_fdinfo@most-busy-check-all@vecs0.html

  * igt@i915_drm_fdinfo@virtual-busy-idle-all:
    - shard-dg2:          NOTRUN -> ([SKIP][312], [SKIP][313]) ([i915#14118])
   [312]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@i915_drm_fdinfo@virtual-busy-idle-all.html
   [313]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@i915_drm_fdinfo@virtual-busy-idle-all.html
    - shard-dg1:          NOTRUN -> ([SKIP][314], [SKIP][315]) ([i915#14118])
   [314]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@i915_drm_fdinfo@virtual-busy-idle-all.html
   [315]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@i915_drm_fdinfo@virtual-busy-idle-all.html

  * igt@i915_hangman@gt-engine-error@bcs0:
    - shard-glk10:        NOTRUN -> [SKIP][316] ([i915#17580]) +1 other test skip
   [316]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@i915_hangman@gt-engine-error@bcs0.html
    - shard-glk:          NOTRUN -> [SKIP][317] ([i915#17580])
   [317]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@i915_hangman@gt-engine-error@bcs0.html

  * igt@i915_module_load@fault-injection:
    - shard-dg2:          NOTRUN -> ([ABORT][318], [ABORT][319]) ([i915#15342] / [i915#15481])
   [318]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_module_load@fault-injection.html
   [319]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@i915_module_load@fault-injection.html
    - shard-dg1:          NOTRUN -> ([ABORT][320], [ABORT][321]) ([i915#15342] / [i915#15481])
   [320]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@i915_module_load@fault-injection.html
   [321]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@i915_module_load@fault-injection.html

  * igt@i915_module_load@fault-injection@__uc_init:
    - shard-dg2:          NOTRUN -> ([ABORT][322], [ABORT][323]) ([i915#15481])
   [322]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_module_load@fault-injection@__uc_init.html
   [323]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@i915_module_load@fault-injection@__uc_init.html
    - shard-dg1:          NOTRUN -> ([ABORT][324], [ABORT][325]) ([i915#15481])
   [324]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@i915_module_load@fault-injection@__uc_init.html
   [325]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@i915_module_load@fault-injection@__uc_init.html

  * igt@i915_module_load@fault-injection@intel_connector_register:
    - shard-dg1:          NOTRUN -> ([DMESG-WARN][326], [DMESG-WARN][327]) ([i915#15342])
   [326]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@i915_module_load@fault-injection@intel_connector_register.html
   [327]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@i915_module_load@fault-injection@intel_connector_register.html
    - shard-glk:          NOTRUN -> ([ABORT][328], [ABORT][329]) ([i915#15342]) +1 other test ( 2 abort )
   [328]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@i915_module_load@fault-injection@intel_connector_register.html
   [329]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@i915_module_load@fault-injection@intel_connector_register.html
    - shard-dg2:          NOTRUN -> ([DMESG-WARN][330], [DMESG-WARN][331]) ([i915#15342])
   [330]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_module_load@fault-injection@intel_connector_register.html
   [331]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@i915_module_load@fault-injection@intel_connector_register.html

  * igt@i915_module_load@fault-injection@intel_gt_init-enodev:
    - shard-glk:          NOTRUN -> ([SKIP][332], [SKIP][333]) ([i915#17600]) +4 other tests ( 2 skip )
   [332]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@i915_module_load@fault-injection@intel_gt_init-enodev.html
   [333]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@i915_module_load@fault-injection@intel_gt_init-enodev.html

  * igt@i915_module_load@resize-bar:
    - shard-mtlp:         NOTRUN -> ([SKIP][334], [SKIP][335]) ([i915#6412])
   [334]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@i915_module_load@resize-bar.html
   [335]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@i915_module_load@resize-bar.html

  * igt@i915_pm_freq_api@freq-basic-api:
    - shard-glk:          NOTRUN -> ([SKIP][336], [SKIP][337]) ([i915#17526])
   [336]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@i915_pm_freq_api@freq-basic-api.html
   [337]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@i915_pm_freq_api@freq-basic-api.html

  * igt@i915_pm_freq_api@freq-suspend:
    - shard-tglu:         NOTRUN -> ([SKIP][338], [SKIP][339]) ([i915#8399]) +1 other test ( 2 skip )
   [338]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@i915_pm_freq_api@freq-suspend.html
   [339]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@i915_pm_freq_api@freq-suspend.html

  * igt@i915_pm_freq_mult@media-freq:
    - shard-glk10:        NOTRUN -> [SKIP][340] ([i915#17699]) +1 other test skip
   [340]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@i915_pm_freq_mult@media-freq.html

  * igt@i915_pm_rc6_residency@media-rc6-accuracy:
    - shard-tglu:         NOTRUN -> ([SKIP][341], [SKIP][342]) ([i915#16080] / [i915#16166])
   [341]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@i915_pm_rc6_residency@media-rc6-accuracy.html
   [342]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@i915_pm_rc6_residency@media-rc6-accuracy.html
    - shard-glk:          NOTRUN -> ([SKIP][343], [SKIP][344]) ([i915#17541])
   [343]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@i915_pm_rc6_residency@media-rc6-accuracy.html
   [344]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@i915_pm_rc6_residency@media-rc6-accuracy.html

  * igt@i915_pm_rc6_residency@rc6-idle:
    - shard-glk10:        NOTRUN -> [SKIP][345] ([i915#17690])
   [345]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@i915_pm_rc6_residency@rc6-idle.html
    - shard-glk:          NOTRUN -> [SKIP][346] ([i915#17690])
   [346]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@i915_pm_rc6_residency@rc6-idle.html

  * igt@i915_pm_rpm@system-suspend:
    - shard-glk:          NOTRUN -> [INCOMPLETE][347] ([i915#13356]) +1 other test incomplete
   [347]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@i915_pm_rpm@system-suspend.html

  * igt@i915_pm_rps@basic-api:
    - shard-dg1:          NOTRUN -> ([SKIP][348], [SKIP][349]) ([i915#11681] / [i915#6621])
   [348]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@i915_pm_rps@basic-api.html
   [349]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@i915_pm_rps@basic-api.html
    - shard-dg2:          NOTRUN -> [SKIP][350] ([i915#11681] / [i915#6621])
   [350]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_pm_rps@basic-api.html

  * igt@i915_pm_rps@thresholds:
    - shard-mtlp:         NOTRUN -> ([SKIP][351], [SKIP][352]) ([i915#11681])
   [351]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@i915_pm_rps@thresholds.html
   [352]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@i915_pm_rps@thresholds.html

  * igt@i915_pm_rps@thresholds-park:
    - shard-dg2:          NOTRUN -> ([SKIP][353], [SKIP][354]) ([i915#11681])
   [353]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@i915_pm_rps@thresholds-park.html
   [354]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@i915_pm_rps@thresholds-park.html
    - shard-dg1:          NOTRUN -> [SKIP][355] ([i915#11681])
   [355]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@i915_pm_rps@thresholds-park.html

  * igt@i915_query@hwconfig_table:
    - shard-tglu:         NOTRUN -> ([SKIP][356], [SKIP][357]) ([i915#6245])
   [356]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@i915_query@hwconfig_table.html
   [357]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@i915_query@hwconfig_table.html
    - shard-glk10:        NOTRUN -> [SKIP][358] ([i915#17584])
   [358]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@i915_query@hwconfig_table.html

  * igt@i915_query@query-topology-coherent-slice-mask:
    - shard-dg2:          NOTRUN -> ([SKIP][359], [SKIP][360]) ([i915#6188])
   [359]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@i915_query@query-topology-coherent-slice-mask.html
   [360]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@i915_query@query-topology-coherent-slice-mask.html

  * igt@i915_query@query-topology-known-pci-ids:
    - shard-glk:          NOTRUN -> [SKIP][361] ([i915#17574])
   [361]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@i915_query@query-topology-known-pci-ids.html

  * igt@i915_query@test-query-geometry-subslices:
    - shard-rkl:          NOTRUN -> ([SKIP][362], [SKIP][363]) ([i915#5723])
   [362]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@i915_query@test-query-geometry-subslices.html
   [363]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@i915_query@test-query-geometry-subslices.html

  * igt@i915_selftest@mock:
    - shard-tglu:         [PASS][364] -> ([ABORT][365], [PASS][366]) ([i915#17076]) +1 other test ( 1 abort, 1 pass )
   [364]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-9/igt@i915_selftest@mock.html
   [365]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@i915_selftest@mock.html
   [366]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@i915_selftest@mock.html

  * igt@i915_suspend@basic-s3-without-i915:
    - shard-tglu:         NOTRUN -> ([INCOMPLETE][367], [INCOMPLETE][368]) ([i915#4817] / [i915#7443])
   [367]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@i915_suspend@basic-s3-without-i915.html
   [368]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@i915_suspend@basic-s3-without-i915.html

  * igt@i915_suspend@fence-restore-tiled2untiled:
    - shard-glk:          [PASS][369] -> ([INCOMPLETE][370], [INCOMPLETE][371]) ([i915#13356] / [i915#16182] / [i915#4817])
   [369]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk2/igt@i915_suspend@fence-restore-tiled2untiled.html
   [370]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@i915_suspend@fence-restore-tiled2untiled.html
   [371]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@i915_suspend@fence-restore-tiled2untiled.html

  * igt@i915_suspend@fence-restore-untiled:
    - shard-tglu:         [PASS][372] -> ([ABORT][373], [ABORT][374]) ([i915#15840])
   [372]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-4/igt@i915_suspend@fence-restore-untiled.html
   [373]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@i915_suspend@fence-restore-untiled.html
   [374]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@i915_suspend@fence-restore-untiled.html

  * igt@i915_suspend@sysfs-reader:
    - shard-dg1:          NOTRUN -> [ABORT][375] ([i915#17844]) +6 other tests abort
   [375]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@i915_suspend@sysfs-reader.html
    - shard-glk:          NOTRUN -> ([INCOMPLETE][376], [INCOMPLETE][377]) ([i915#13356] / [i915#16182] / [i915#4817])
   [376]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@i915_suspend@sysfs-reader.html
   [377]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@i915_suspend@sysfs-reader.html

  * igt@intel_hwmon@hwmon-read:
    - shard-tglu:         NOTRUN -> [SKIP][378] ([i915#7707])
   [378]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@intel_hwmon@hwmon-read.html

  * igt@intel_hwmon@hwmon-write:
    - shard-tglu:         NOTRUN -> ([SKIP][379], [SKIP][380]) ([i915#7707])
   [379]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@intel_hwmon@hwmon-write.html
   [380]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@intel_hwmon@hwmon-write.html
    - shard-glk10:        NOTRUN -> [SKIP][381] ([i915#11680])
   [381]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@intel_hwmon@hwmon-write.html

  * igt@kms_addfb_basic@basic-x-tiled-legacy:
    - shard-dg2:          NOTRUN -> ([SKIP][382], [SKIP][383]) ([i915#4212]) +1 other test ( 2 skip )
   [382]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_addfb_basic@basic-x-tiled-legacy.html
   [383]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_addfb_basic@basic-x-tiled-legacy.html
    - shard-dg1:          NOTRUN -> [SKIP][384] ([i915#4212])
   [384]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_addfb_basic@basic-x-tiled-legacy.html

  * igt@kms_addfb_basic@framebuffer-vs-set-tiling:
    - shard-dg1:          NOTRUN -> ([SKIP][385], [SKIP][386]) ([i915#4212])
   [385]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_addfb_basic@framebuffer-vs-set-tiling.html
   [386]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_addfb_basic@framebuffer-vs-set-tiling.html

  * igt@kms_addfb_basic@invalid-smem-bo-on-discrete:
    - shard-tglu:         NOTRUN -> ([SKIP][387], [SKIP][388]) ([i915#12454] / [i915#12712])
   [387]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_addfb_basic@invalid-smem-bo-on-discrete.html
   [388]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_addfb_basic@invalid-smem-bo-on-discrete.html

  * igt@kms_async_flips@async-flip-suspend-resume@pipe-c-edp-1:
    - shard-mtlp:         NOTRUN -> [FAIL][389] ([i915#17150])
   [389]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_async_flips@async-flip-suspend-resume@pipe-c-edp-1.html

  * igt@kms_async_flips@async-flip-suspend-resume@pipe-d-edp-1:
    - shard-mtlp:         NOTRUN -> [INCOMPLETE][390] ([i915#17037]) +1 other test incomplete
   [390]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_async_flips@async-flip-suspend-resume@pipe-d-edp-1.html

  * igt@kms_atomic@plane-primary-overlay-mutable-zpos:
    - shard-glk:          NOTRUN -> ([SKIP][391], [SKIP][392]) ([i915#17485])
   [391]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_atomic@plane-primary-overlay-mutable-zpos.html
   [392]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_atomic@plane-primary-overlay-mutable-zpos.html

  * igt@kms_atomic_transition@plane-all-modeset-transition@pipe-a-hdmi-a-1:
    - shard-tglu:         NOTRUN -> ([PASS][393], [FAIL][394]) ([i915#15662]) +1 other test ( 1 fail, 1 pass )
   [393]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_atomic_transition@plane-all-modeset-transition@pipe-a-hdmi-a-1.html
   [394]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_atomic_transition@plane-all-modeset-transition@pipe-a-hdmi-a-1.html

  * igt@kms_big_fb@4-tiled-32bpp-rotate-0:
    - shard-tglu:         NOTRUN -> [SKIP][395] ([i915#17432] / [i915#5286])
   [395]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_big_fb@4-tiled-32bpp-rotate-0.html

  * igt@kms_big_fb@4-tiled-64bpp-rotate-180:
    - shard-glk:          NOTRUN -> [SKIP][396] ([i915#17478]) +8 other tests skip
   [396]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_big_fb@4-tiled-64bpp-rotate-180.html
    - shard-mtlp:         [PASS][397] -> ([FAIL][398], [PASS][399]) ([i915#15733] / [i915#5138])
   [397]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-1/igt@kms_big_fb@4-tiled-64bpp-rotate-180.html
   [398]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_big_fb@4-tiled-64bpp-rotate-180.html
   [399]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_big_fb@4-tiled-64bpp-rotate-180.html

  * igt@kms_big_fb@4-tiled-64bpp-rotate-270:
    - shard-dg2:          NOTRUN -> ([SKIP][400], [SKIP][401]) ([i915#17431]) +3 other tests ( 2 skip )
   [400]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_big_fb@4-tiled-64bpp-rotate-270.html
   [401]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_big_fb@4-tiled-64bpp-rotate-270.html

  * igt@kms_big_fb@4-tiled-8bpp-rotate-90:
    - shard-mtlp:         NOTRUN -> ([SKIP][402], [SKIP][403]) ([i915#17431]) +1 other test ( 2 skip )
   [402]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@kms_big_fb@4-tiled-8bpp-rotate-90.html
   [403]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_big_fb@4-tiled-8bpp-rotate-90.html

  * igt@kms_big_fb@4-tiled-addfb-size-offset-overflow:
    - shard-tglu:         NOTRUN -> [SKIP][404] ([i915#5286]) +1 other test skip
   [404]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_big_fb@4-tiled-addfb-size-offset-overflow.html

  * igt@kms_big_fb@4-tiled-addfb-size-overflow:
    - shard-glk:          NOTRUN -> ([SKIP][405], [SKIP][406]) ([i915#17544])
   [405]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_big_fb@4-tiled-addfb-size-overflow.html
   [406]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_big_fb@4-tiled-addfb-size-overflow.html

  * igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip:
    - shard-rkl:          NOTRUN -> [SKIP][407] ([i915#4538] / [i915#5286]) +3 other tests skip
   [407]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html

  * igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-async-flip:
    - shard-dg1:          NOTRUN -> ([SKIP][408], [SKIP][409]) ([i915#4538] / [i915#5286]) +3 other tests ( 2 skip )
   [408]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-async-flip.html
   [409]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-async-flip.html
    - shard-glk10:        NOTRUN -> [SKIP][410] ([i915#17478]) +8 other tests skip
   [410]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-async-flip.html

  * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0:
    - shard-tglu:         NOTRUN -> ([SKIP][411], [SKIP][412]) ([i915#17432] / [i915#5286]) +4 other tests ( 2 skip )
   [411]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0.html
   [412]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0.html

  * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-async-flip:
    - shard-rkl:          NOTRUN -> ([SKIP][413], [SKIP][414]) ([i915#4538] / [i915#5286]) +2 other tests ( 2 skip )
   [413]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-async-flip.html
   [414]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-async-flip.html

  * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip:
    - shard-rkl:          NOTRUN -> ([SKIP][415], [SKIP][416]) ([i915#14544] / [i915#4538] / [i915#5286]) +1 other test ( 2 skip )
   [415]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip.html
   [416]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip.html

  * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-async-flip:
    - shard-dg1:          NOTRUN -> [SKIP][417] ([i915#4538] / [i915#5286]) +3 other tests skip
   [417]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-async-flip.html
    - shard-glk11:        NOTRUN -> [SKIP][418] ([i915#17478]) +1 other test skip
   [418]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-async-flip.html

  * igt@kms_big_fb@linear-16bpp-rotate-270:
    - shard-glk10:        NOTRUN -> [SKIP][419] ([i915#17500]) +5 other tests skip
   [419]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_big_fb@linear-16bpp-rotate-270.html

  * igt@kms_big_fb@linear-32bpp-rotate-270:
    - shard-tglu:         NOTRUN -> ([SKIP][420], [SKIP][421]) ([i915#17431]) +2 other tests ( 2 skip )
   [420]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_big_fb@linear-32bpp-rotate-270.html
   [421]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_big_fb@linear-32bpp-rotate-270.html

  * igt@kms_big_fb@linear-32bpp-rotate-90:
    - shard-mtlp:         NOTRUN -> [SKIP][422] ([i915#17431])
   [422]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_big_fb@linear-32bpp-rotate-90.html

  * igt@kms_big_fb@linear-8bpp-rotate-270:
    - shard-dg1:          NOTRUN -> ([SKIP][423], [SKIP][424]) ([i915#3638]) +4 other tests ( 2 skip )
   [423]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_big_fb@linear-8bpp-rotate-270.html
   [424]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_big_fb@linear-8bpp-rotate-270.html

  * igt@kms_big_fb@linear-8bpp-rotate-90:
    - shard-glk11:        NOTRUN -> [SKIP][425] ([i915#17500]) +3 other tests skip
   [425]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_big_fb@linear-8bpp-rotate-90.html

  * igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-0-hflip:
    - shard-glk:          NOTRUN -> ([SKIP][426], [SKIP][427]) ([i915#17524])
   [426]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-0-hflip.html
   [427]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-0-hflip.html

  * igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-180-hflip:
    - shard-rkl:          NOTRUN -> ([SKIP][428], [SKIP][429]) ([i915#3828])
   [428]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-180-hflip.html
   [429]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-180-hflip.html
    - shard-tglu:         NOTRUN -> ([SKIP][430], [SKIP][431]) ([i915#3828])
   [430]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-180-hflip.html
   [431]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-180-hflip.html
    - shard-mtlp:         NOTRUN -> [SKIP][432] ([i915#3828])
   [432]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-180-hflip.html

  * igt@kms_big_fb@x-tiled-32bpp-rotate-90:
    - shard-tglu:         NOTRUN -> [SKIP][433] ([i915#17431])
   [433]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_big_fb@x-tiled-32bpp-rotate-90.html

  * igt@kms_big_fb@x-tiled-64bpp-rotate-270:
    - shard-dg2:          NOTRUN -> [SKIP][434] ([i915#17431]) +1 other test skip
   [434]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_big_fb@x-tiled-64bpp-rotate-270.html

  * igt@kms_big_fb@x-tiled-max-hw-stride-64bpp-rotate-180-hflip:
    - shard-glk:          NOTRUN -> ([SKIP][435], [SKIP][436]) ([i915#17500]) +9 other tests ( 2 skip )
   [435]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_big_fb@x-tiled-max-hw-stride-64bpp-rotate-180-hflip.html
   [436]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_big_fb@x-tiled-max-hw-stride-64bpp-rotate-180-hflip.html

  * igt@kms_big_fb@y-tiled-64bpp-rotate-0:
    - shard-dg2:          NOTRUN -> ([SKIP][437], [SKIP][438]) ([i915#4538] / [i915#5190]) +12 other tests ( 2 skip )
   [437]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_big_fb@y-tiled-64bpp-rotate-0.html
   [438]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_big_fb@y-tiled-64bpp-rotate-0.html

  * igt@kms_big_fb@y-tiled-64bpp-rotate-270:
    - shard-glk:          NOTRUN -> [SKIP][439] ([i915#17500]) +4 other tests skip
   [439]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_big_fb@y-tiled-64bpp-rotate-270.html

  * igt@kms_big_fb@y-tiled-8bpp-rotate-90:
    - shard-rkl:          NOTRUN -> [SKIP][440] ([i915#17431] / [i915#3638]) +1 other test skip
   [440]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_big_fb@y-tiled-8bpp-rotate-90.html
    - shard-dg1:          NOTRUN -> [SKIP][441] ([i915#3638])
   [441]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_big_fb@y-tiled-8bpp-rotate-90.html

  * igt@kms_big_fb@y-tiled-addfb-size-overflow:
    - shard-dg2:          NOTRUN -> ([SKIP][442], [SKIP][443]) ([i915#5190]) +3 other tests ( 2 skip )
   [442]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_big_fb@y-tiled-addfb-size-overflow.html
   [443]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_big_fb@y-tiled-addfb-size-overflow.html

  * igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip:
    - shard-mtlp:         NOTRUN -> ([SKIP][444], [SKIP][445]) ([i915#17432]) +3 other tests ( 2 skip )
   [444]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html
   [445]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html

  * igt@kms_big_fb@y-tiled-max-hw-stride-64bpp-rotate-0-async-flip:
    - shard-mtlp:         NOTRUN -> [SKIP][446] ([i915#17432]) +1 other test skip
   [446]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_big_fb@y-tiled-max-hw-stride-64bpp-rotate-0-async-flip.html

  * igt@kms_big_fb@yf-tiled-32bpp-rotate-270:
    - shard-dg1:          NOTRUN -> [SKIP][447] ([i915#4538]) +1 other test skip
   [447]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_big_fb@yf-tiled-32bpp-rotate-270.html

  * igt@kms_big_fb@yf-tiled-32bpp-rotate-90:
    - shard-dg2:          NOTRUN -> [SKIP][448] ([i915#4538] / [i915#5190]) +5 other tests skip
   [448]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_big_fb@yf-tiled-32bpp-rotate-90.html
    - shard-rkl:          NOTRUN -> ([SKIP][449], [SKIP][450]) ([i915#4538]) +1 other test ( 2 skip )
   [449]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_big_fb@yf-tiled-32bpp-rotate-90.html
   [450]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_big_fb@yf-tiled-32bpp-rotate-90.html

  * igt@kms_big_fb@yf-tiled-64bpp-rotate-90:
    - shard-rkl:          NOTRUN -> ([SKIP][451], [SKIP][452]) ([i915#14544] / [i915#4538]) +1 other test ( 2 skip )
   [451]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@yf-tiled-64bpp-rotate-90.html
   [452]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@yf-tiled-64bpp-rotate-90.html

  * igt@kms_big_fb@yf-tiled-8bpp-rotate-270:
    - shard-tglu:         NOTRUN -> ([SKIP][453], [SKIP][454]) ([i915#17432]) +3 other tests ( 2 skip )
   [453]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_big_fb@yf-tiled-8bpp-rotate-270.html
   [454]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_big_fb@yf-tiled-8bpp-rotate-270.html

  * igt@kms_big_fb@yf-tiled-addfb:
    - shard-rkl:          NOTRUN -> ([SKIP][455], [SKIP][456]) ([i915#17432])
   [455]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@yf-tiled-addfb.html
   [456]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_big_fb@yf-tiled-addfb.html
    - shard-tglu:         NOTRUN -> [SKIP][457] ([i915#17432])
   [457]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_big_fb@yf-tiled-addfb.html

  * igt@kms_big_fb@yf-tiled-addfb-size-overflow:
    - shard-dg1:          NOTRUN -> ([SKIP][458], [SKIP][459]) ([i915#17432]) +1 other test ( 2 skip )
   [458]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_big_fb@yf-tiled-addfb-size-overflow.html
   [459]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_big_fb@yf-tiled-addfb-size-overflow.html

  * igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180-async-flip:
    - shard-dg1:          NOTRUN -> ([SKIP][460], [SKIP][461]) ([i915#4538]) +5 other tests ( 2 skip )
   [460]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180-async-flip.html
   [461]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180-async-flip.html

  * igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-async-flip:
    - shard-glk:          NOTRUN -> ([SKIP][462], [SKIP][463]) ([i915#17478]) +6 other tests ( 2 skip )
   [462]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-async-flip.html
   [463]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-async-flip.html

  * igt@kms_ccs@bad-aux-stride-4-tiled-mtl-rc-ccs-cc@pipe-a-hdmi-a-3:
    - shard-dg2:          NOTRUN -> [SKIP][464] ([i915#10307] / [i915#6095]) +148 other tests skip
   [464]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_ccs@bad-aux-stride-4-tiled-mtl-rc-ccs-cc@pipe-a-hdmi-a-3.html

  * igt@kms_ccs@bad-pixel-format-y-tiled-gen12-mc-ccs:
    - shard-dg2:          NOTRUN -> ([SKIP][465], [SKIP][466]) ([i915#10307] / [i915#6095]) +45 other tests ( 2 skip )
   [465]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_ccs@bad-pixel-format-y-tiled-gen12-mc-ccs.html
   [466]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_ccs@bad-pixel-format-y-tiled-gen12-mc-ccs.html
    - shard-dg1:          NOTRUN -> ([SKIP][467], [SKIP][468]) ([i915#6095]) +15 other tests ( 2 skip )
   [467]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_ccs@bad-pixel-format-y-tiled-gen12-mc-ccs.html
   [468]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_ccs@bad-pixel-format-y-tiled-gen12-mc-ccs.html

  * igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs:
    - shard-tglu:         NOTRUN -> ([SKIP][469], [SKIP][470]) ([i915#12313])
   [469]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs.html
   [470]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs.html

  * igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs@pipe-c-edp-1:
    - shard-mtlp:         NOTRUN -> [SKIP][471] ([i915#6095]) +4 other tests skip
   [471]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs@pipe-c-edp-1.html

  * igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:
    - shard-rkl:          NOTRUN -> [SKIP][472] ([i915#6095]) +97 other tests skip
   [472]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html

  * igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2:
    - shard-glk:          NOTRUN -> ([SKIP][473], [SKIP][474]) ([i915#17490] / [i915#17491]) +25 other tests ( 2 skip )
   [473]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2.html
   [474]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2.html

  * igt@kms_ccs@crc-primary-basic-4-tiled-bmg-ccs:
    - shard-dg2:          NOTRUN -> [SKIP][475] ([i915#12313]) +1 other test skip
   [475]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_ccs@crc-primary-basic-4-tiled-bmg-ccs.html

  * igt@kms_ccs@crc-primary-basic-4-tiled-mtl-rc-ccs-cc:
    - shard-glk10:        NOTRUN -> [SKIP][476] ([i915#17490] / [i915#17491]) +37 other tests skip
   [476]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_ccs@crc-primary-basic-4-tiled-mtl-rc-ccs-cc.html

  * igt@kms_ccs@crc-primary-basic-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-1:
    - shard-glk:          NOTRUN -> ([SKIP][477], [SKIP][478]) ([i915#17491]) +74 other tests ( 2 skip )
   [477]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_ccs@crc-primary-basic-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-1.html
   [478]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_ccs@crc-primary-basic-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-1.html

  * igt@kms_ccs@crc-primary-basic-y-tiled-gen12-rc-ccs@pipe-c-hdmi-a-1:
    - shard-glk11:        NOTRUN -> [SKIP][479] ([i915#17491]) +24 other tests skip
   [479]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_ccs@crc-primary-basic-y-tiled-gen12-rc-ccs@pipe-c-hdmi-a-1.html

  * igt@kms_ccs@crc-primary-basic-y-tiled-gen12-rc-ccs@pipe-d-edp-1:
    - shard-mtlp:         NOTRUN -> ([SKIP][480], [SKIP][481]) ([i915#6095]) +44 other tests ( 2 skip )
   [480]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_ccs@crc-primary-basic-y-tiled-gen12-rc-ccs@pipe-d-edp-1.html
   [481]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_ccs@crc-primary-basic-y-tiled-gen12-rc-ccs@pipe-d-edp-1.html

  * igt@kms_ccs@crc-primary-rotation-180-4-tiled-bmg-ccs:
    - shard-dg1:          NOTRUN -> ([SKIP][482], [SKIP][483]) ([i915#12313]) +2 other tests ( 2 skip )
   [482]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_ccs@crc-primary-rotation-180-4-tiled-bmg-ccs.html
   [483]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_ccs@crc-primary-rotation-180-4-tiled-bmg-ccs.html
    - shard-rkl:          NOTRUN -> ([SKIP][484], [SKIP][485]) ([i915#12313])
   [484]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@crc-primary-rotation-180-4-tiled-bmg-ccs.html
   [485]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_ccs@crc-primary-rotation-180-4-tiled-bmg-ccs.html

  * igt@kms_ccs@crc-primary-rotation-180-4-tiled-dg2-rc-ccs-cc:
    - shard-tglu:         NOTRUN -> ([SKIP][486], [SKIP][487]) ([i915#6095]) +74 other tests ( 2 skip )
   [486]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_ccs@crc-primary-rotation-180-4-tiled-dg2-rc-ccs-cc.html
   [487]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_ccs@crc-primary-rotation-180-4-tiled-dg2-rc-ccs-cc.html

  * igt@kms_ccs@crc-primary-rotation-180-4-tiled-lnl-ccs:
    - shard-tglu:         NOTRUN -> [SKIP][488] ([i915#12313])
   [488]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_ccs@crc-primary-rotation-180-4-tiled-lnl-ccs.html

  * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2:
    - shard-glk:          NOTRUN -> [SKIP][489] ([i915#17490] / [i915#17491]) +27 other tests skip
   [489]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2.html

  * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs-cc@pipe-c-hdmi-a-1:
    - shard-glk10:        NOTRUN -> [SKIP][490] ([i915#17491]) +94 other tests skip
   [490]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs-cc@pipe-c-hdmi-a-1.html

  * igt@kms_ccs@crc-primary-rotation-180-y-tiled-gen12-mc-ccs:
    - shard-tglu:         NOTRUN -> [SKIP][491] ([i915#6095]) +24 other tests skip
   [491]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_ccs@crc-primary-rotation-180-y-tiled-gen12-mc-ccs.html

  * igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs:
    - shard-glk:          NOTRUN -> [SKIP][492] ([i915#17525]) +4 other tests skip
   [492]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs.html
    - shard-dg2:          NOTRUN -> [SKIP][493] ([i915#12805])
   [493]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs.html
    - shard-glk11:        NOTRUN -> [SKIP][494] ([i915#17525])
   [494]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs.html

  * igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-rc-ccs:
    - shard-rkl:          NOTRUN -> ([SKIP][495], [SKIP][496]) ([i915#14098] / [i915#6095]) +11 other tests ( 2 skip )
   [495]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-rc-ccs.html
   [496]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-rc-ccs.html

  * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-a-hdmi-a-3:
    - shard-dg2:          NOTRUN -> [SKIP][497] ([i915#6095]) +7 other tests skip
   [497]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-a-hdmi-a-3.html

  * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-lnl-ccs:
    - shard-glk10:        NOTRUN -> [SKIP][498] ([i915#17525]) +1 other test skip
   [498]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-lnl-ccs.html

  * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-mtl-rc-ccs-cc@pipe-d-hdmi-a-1:
    - shard-dg2:          NOTRUN -> [SKIP][499] ([i915#10307] / [i915#10434] / [i915#6095]) +3 other tests skip
   [499]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-mtl-rc-ccs-cc@pipe-d-hdmi-a-1.html

  * igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs:
    - shard-rkl:          NOTRUN -> ([SKIP][500], [SKIP][501]) ([i915#14098] / [i915#14544] / [i915#6095]) +14 other tests ( 2 skip )
   [500]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs.html
   [501]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs.html

  * igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs@pipe-a-hdmi-a-2:
    - shard-rkl:          NOTRUN -> ([SKIP][502], [SKIP][503]) ([i915#14544] / [i915#6095]) +18 other tests ( 2 skip )
   [502]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs@pipe-a-hdmi-a-2.html
   [503]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs@pipe-a-hdmi-a-2.html

  * igt@kms_ccs@missing-ccs-buffer-yf-tiled-ccs@pipe-b-hdmi-a-1:
    - shard-dg1:          NOTRUN -> [SKIP][504] ([i915#6095]) +225 other tests skip
   [504]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_ccs@missing-ccs-buffer-yf-tiled-ccs@pipe-b-hdmi-a-1.html

  * igt@kms_ccs@random-ccs-data-4-tiled-bmg-ccs:
    - shard-glk:          NOTRUN -> ([SKIP][505], [SKIP][506]) ([i915#17525]) +2 other tests ( 2 skip )
   [505]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_ccs@random-ccs-data-4-tiled-bmg-ccs.html
   [506]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_ccs@random-ccs-data-4-tiled-bmg-ccs.html
    - shard-dg2:          NOTRUN -> ([SKIP][507], [SKIP][508]) ([i915#12313])
   [507]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_ccs@random-ccs-data-4-tiled-bmg-ccs.html
   [508]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_ccs@random-ccs-data-4-tiled-bmg-ccs.html

  * igt@kms_ccs@random-ccs-data-4-tiled-dg2-mc-ccs@pipe-c-hdmi-a-2:
    - shard-rkl:          NOTRUN -> [SKIP][509] ([i915#14098] / [i915#6095]) +51 other tests skip
   [509]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@random-ccs-data-4-tiled-dg2-mc-ccs@pipe-c-hdmi-a-2.html

  * igt@kms_ccs@random-ccs-data-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:
    - shard-rkl:          NOTRUN -> ([SKIP][510], [SKIP][511]) ([i915#6095]) +6 other tests ( 2 skip )
   [510]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@random-ccs-data-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html
   [511]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_ccs@random-ccs-data-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html

  * igt@kms_ccs@random-ccs-data-y-tiled-gen12-rc-ccs@pipe-a-hdmi-a-1:
    - shard-glk:          NOTRUN -> [SKIP][512] ([i915#17491]) +71 other tests skip
   [512]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_ccs@random-ccs-data-y-tiled-gen12-rc-ccs@pipe-a-hdmi-a-1.html

  * igt@kms_ccs@random-ccs-data-y-tiled-gen12-rc-ccs@pipe-c-hdmi-a-2:
    - shard-glk11:        NOTRUN -> [SKIP][513] ([i915#17490] / [i915#17491]) +9 other tests skip
   [513]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_ccs@random-ccs-data-y-tiled-gen12-rc-ccs@pipe-c-hdmi-a-2.html

  * igt@kms_cdclk@mode-rejected-max-dotclock:
    - shard-tglu:         NOTRUN -> ([SKIP][514], [SKIP][515]) ([i915#17099])
   [514]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cdclk@mode-rejected-max-dotclock.html
   [515]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_cdclk@mode-rejected-max-dotclock.html

  * igt@kms_cdclk@mode-transition:
    - shard-glk:          NOTRUN -> [SKIP][516] ([i915#17550])
   [516]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_cdclk@mode-transition.html
    - shard-dg1:          NOTRUN -> ([SKIP][517], [SKIP][518]) ([i915#3742]) +1 other test ( 2 skip )
   [517]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_cdclk@mode-transition.html
   [518]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_cdclk@mode-transition.html
    - shard-glk10:        NOTRUN -> [SKIP][519] ([i915#17550])
   [519]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_cdclk@mode-transition.html

  * igt@kms_cdclk@mode-transition-all-outputs:
    - shard-rkl:          NOTRUN -> [SKIP][520] ([i915#3742])
   [520]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_cdclk@mode-transition-all-outputs.html

  * igt@kms_cdclk@mode-transition@pipe-d-hdmi-a-3:
    - shard-dg2:          NOTRUN -> [SKIP][521] ([i915#13781]) +9 other tests skip
   [521]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_cdclk@mode-transition@pipe-d-hdmi-a-3.html

  * igt@kms_chamelium_color@ctm-limited-range:
    - shard-mtlp:         NOTRUN -> ([SKIP][522], [SKIP][523]) ([i915#17427])
   [522]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_chamelium_color@ctm-limited-range.html
   [523]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_chamelium_color@ctm-limited-range.html
    - shard-glk11:        NOTRUN -> [SKIP][524] ([i915#17489])
   [524]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_chamelium_color@ctm-limited-range.html

  * igt@kms_chamelium_color@ctm-max:
    - shard-glk:          NOTRUN -> ([SKIP][525], [SKIP][526]) ([i915#17489]) +3 other tests ( 2 skip )
   [525]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_chamelium_color@ctm-max.html
   [526]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_chamelium_color@ctm-max.html
    - shard-rkl:          NOTRUN -> ([SKIP][527], [SKIP][528]) ([i915#17427]) +1 other test ( 2 skip )
   [527]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_chamelium_color@ctm-max.html
   [528]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_chamelium_color@ctm-max.html

  * igt@kms_chamelium_color@ctm-red-to-blue:
    - shard-dg2:          NOTRUN -> [SKIP][529] ([i915#17427]) +2 other tests skip
   [529]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_chamelium_color@ctm-red-to-blue.html

  * igt@kms_chamelium_color@degamma:
    - shard-dg2:          NOTRUN -> ([SKIP][530], [SKIP][531]) ([i915#17427]) +6 other tests ( 2 skip )
   [530]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_chamelium_color@degamma.html
   [531]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_chamelium_color@degamma.html
    - shard-rkl:          NOTRUN -> [SKIP][532] ([i915#17427])
   [532]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_chamelium_color@degamma.html
    - shard-dg1:          NOTRUN -> [SKIP][533] ([i915#17427]) +2 other tests skip
   [533]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_chamelium_color@degamma.html

  * igt@kms_chamelium_color@gamma:
    - shard-glk:          NOTRUN -> [SKIP][534] ([i915#17489]) +2 other tests skip
   [534]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_chamelium_color@gamma.html
    - shard-tglu:         NOTRUN -> [SKIP][535] ([i915#17427]) +1 other test skip
   [535]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_chamelium_color@gamma.html
    - shard-glk10:        NOTRUN -> [SKIP][536] ([i915#17489]) +1 other test skip
   [536]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_chamelium_color@gamma.html

  * igt@kms_chamelium_color_pipeline@plane-ctm3x4:
    - shard-mtlp:         NOTRUN -> ([SKIP][537], [SKIP][538]) ([i915#16464] / [i915#16471] / [i915#17427])
   [537]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_chamelium_color_pipeline@plane-ctm3x4.html
   [538]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_chamelium_color_pipeline@plane-ctm3x4.html
    - shard-dg2:          NOTRUN -> ([SKIP][539], [SKIP][540]) ([i915#16471] / [i915#17427])
   [539]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_chamelium_color_pipeline@plane-ctm3x4.html
   [540]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_chamelium_color_pipeline@plane-ctm3x4.html
    - shard-dg1:          NOTRUN -> ([SKIP][541], [SKIP][542]) ([i915#16471] / [i915#17427])
   [541]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_chamelium_color_pipeline@plane-ctm3x4.html
   [542]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_chamelium_color_pipeline@plane-ctm3x4.html

  * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d:
    - shard-tglu:         NOTRUN -> ([SKIP][543], [SKIP][544]) ([i915#17427]) +3 other tests ( 2 skip )
   [543]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html
   [544]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html
    - shard-glk10:        NOTRUN -> [SKIP][545] ([i915#17497]) +1 other test skip
   [545]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html

  * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lut1d:
    - shard-dg1:          NOTRUN -> ([SKIP][546], [SKIP][547]) ([i915#17427]) +6 other tests ( 2 skip )
   [546]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lut1d.html
   [547]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lut1d.html

  * igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4:
    - shard-glk:          NOTRUN -> ([SKIP][548], [SKIP][549]) ([i915#17497]) +2 other tests ( 2 skip )
   [548]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4.html
   [549]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4.html

  * igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4-lut1d:
    - shard-rkl:          NOTRUN -> ([SKIP][550], [SKIP][551]) ([i915#16471] / [i915#17427]) +1 other test ( 2 skip )
   [550]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4-lut1d.html
   [551]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4-lut1d.html

  * igt@kms_chamelium_color_pipeline@plane-lut3d-green-only:
    - shard-glk:          NOTRUN -> [SKIP][552] ([i915#17497]) +2 other tests skip
   [552]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_chamelium_color_pipeline@plane-lut3d-green-only.html
    - shard-dg2:          NOTRUN -> [SKIP][553] ([i915#16471] / [i915#17427])
   [553]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_chamelium_color_pipeline@plane-lut3d-green-only.html
    - shard-rkl:          NOTRUN -> [SKIP][554] ([i915#16471] / [i915#17427])
   [554]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_chamelium_color_pipeline@plane-lut3d-green-only.html
    - shard-glk11:        NOTRUN -> [SKIP][555] ([i915#17497])
   [555]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_chamelium_color_pipeline@plane-lut3d-green-only.html

  * igt@kms_chamelium_edid@dp-edid-change-during-suspend:
    - shard-tglu:         NOTRUN -> [SKIP][556] ([i915#11151] / [i915#7828]) +3 other tests skip
   [556]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_chamelium_edid@dp-edid-change-during-suspend.html

  * igt@kms_chamelium_edid@dp-edid-stress-resolution-non-4k:
    - shard-glk10:        NOTRUN -> [SKIP][557] ([i915#17483]) +8 other tests skip
   [557]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_chamelium_edid@dp-edid-stress-resolution-non-4k.html

  * igt@kms_chamelium_edid@hdmi-edid-read:
    - shard-rkl:          NOTRUN -> ([SKIP][558], [SKIP][559]) ([i915#11151] / [i915#7828]) +2 other tests ( 2 skip )
   [558]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_chamelium_edid@hdmi-edid-read.html
   [559]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_chamelium_edid@hdmi-edid-read.html
    - shard-dg1:          NOTRUN -> [SKIP][560] ([i915#11151] / [i915#7828]) +3 other tests skip
   [560]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_chamelium_edid@hdmi-edid-read.html

  * igt@kms_chamelium_frames@dp-crc-fast:
    - shard-rkl:          NOTRUN -> [SKIP][561] ([i915#11151] / [i915#7828])
   [561]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_chamelium_frames@dp-crc-fast.html

  * igt@kms_chamelium_frames@dp-crc-single:
    - shard-tglu:         NOTRUN -> ([SKIP][562], [SKIP][563]) ([i915#11151] / [i915#7828]) +7 other tests ( 2 skip )
   [562]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_chamelium_frames@dp-crc-single.html
   [563]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_chamelium_frames@dp-crc-single.html

  * igt@kms_chamelium_frames@hdmi-crc-nonplanar-formats:
    - shard-dg2:          NOTRUN -> [SKIP][564] ([i915#11151] / [i915#7828]) +5 other tests skip
   [564]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_chamelium_frames@hdmi-crc-nonplanar-formats.html
    - shard-mtlp:         NOTRUN -> ([SKIP][565], [SKIP][566]) ([i915#11151] / [i915#7828]) +1 other test ( 2 skip )
   [565]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_chamelium_frames@hdmi-crc-nonplanar-formats.html
   [566]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_chamelium_frames@hdmi-crc-nonplanar-formats.html

  * igt@kms_chamelium_frames@hdmi-frame-dump:
    - shard-mtlp:         NOTRUN -> [SKIP][567] ([i915#11151] / [i915#7828]) +2 other tests skip
   [567]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_chamelium_frames@hdmi-frame-dump.html

  * igt@kms_chamelium_hpd@dp-hpd-fast:
    - shard-glk:          NOTRUN -> ([SKIP][568], [SKIP][569]) ([i915#17483]) +9 other tests ( 2 skip )
   [568]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_chamelium_hpd@dp-hpd-fast.html
   [569]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_chamelium_hpd@dp-hpd-fast.html

  * igt@kms_chamelium_hpd@dp-hpd-storm:
    - shard-dg2:          NOTRUN -> ([SKIP][570], [SKIP][571]) ([i915#11151] / [i915#7828]) +8 other tests ( 2 skip )
   [570]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_chamelium_hpd@dp-hpd-storm.html
   [571]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_chamelium_hpd@dp-hpd-storm.html

  * igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot:
    - shard-glk11:        NOTRUN -> [SKIP][572] ([i915#17483]) +4 other tests skip
   [572]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot.html
    - shard-dg2:          NOTRUN -> [SKIP][573] ([i915#11151])
   [573]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot.html
    - shard-rkl:          NOTRUN -> [SKIP][574] ([i915#11151])
   [574]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot.html

  * igt@kms_chamelium_hpd@hdmi-hpd-with-enabled-mode:
    - shard-glk:          NOTRUN -> [SKIP][575] ([i915#17483]) +10 other tests skip
   [575]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_chamelium_hpd@hdmi-hpd-with-enabled-mode.html

  * igt@kms_chamelium_hpd@vga-hpd-fast:
    - shard-rkl:          NOTRUN -> ([SKIP][576], [SKIP][577]) ([i915#11151] / [i915#14544] / [i915#7828]) +1 other test ( 2 skip )
   [576]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_chamelium_hpd@vga-hpd-fast.html
   [577]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_chamelium_hpd@vga-hpd-fast.html
    - shard-dg1:          NOTRUN -> ([SKIP][578], [SKIP][579]) ([i915#11151] / [i915#7828]) +10 other tests ( 2 skip )
   [578]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_chamelium_hpd@vga-hpd-fast.html
   [579]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_chamelium_hpd@vga-hpd-fast.html

  * igt@kms_color@background-color:
    - shard-glk10:        NOTRUN -> [FAIL][580] ([i915#17133]) +3 other tests fail
   [580]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_color@background-color.html

  * igt@kms_color@background-color@pipe-a-background-color:
    - shard-glk:          NOTRUN -> [FAIL][581] ([i915#17133]) +3 other tests fail
   [581]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_color@background-color@pipe-a-background-color.html

  * igt@kms_color_pipeline@plane-ctm3x4-lut1d:
    - shard-glk10:        NOTRUN -> [SKIP][582] ([i915#17510]) +3 other tests skip
   [582]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_color_pipeline@plane-ctm3x4-lut1d.html

  * igt@kms_color_pipeline@plane-ctm3x4-lut1d@pipe-c-plane-5:
    - shard-tglu:         NOTRUN -> [SKIP][583] ([i915#16990]) +15 other tests skip
   [583]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_color_pipeline@plane-ctm3x4-lut1d@pipe-c-plane-5.html

  * igt@kms_color_pipeline@plane-ctm3x4@pipe-a-plane-4:
    - shard-rkl:          NOTRUN -> [SKIP][584] ([i915#16990]) +5 other tests skip
   [584]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_color_pipeline@plane-ctm3x4@pipe-a-plane-4.html

  * igt@kms_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020:
    - shard-glk11:        NOTRUN -> [SKIP][585] ([i915#17510]) +1 other test skip
   [585]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020.html

  * igt@kms_color_pipeline@plane-lut1d-ctm3x4:
    - shard-glk:          NOTRUN -> [SKIP][586] ([i915#17510]) +5 other tests skip
   [586]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_color_pipeline@plane-lut1d-ctm3x4.html

  * igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4:
    - shard-glk:          NOTRUN -> ([SKIP][587], [SKIP][588]) ([i915#17510]) +2 other tests ( 2 skip )
   [587]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4.html
   [588]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4.html

  * igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-b-plane-4:
    - shard-dg2:          NOTRUN -> ([SKIP][589], [SKIP][590]) ([i915#16990]) +7 other tests ( 2 skip )
   [589]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-b-plane-4.html
   [590]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-b-plane-4.html

  * igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-d-plane-4:
    - shard-dg1:          NOTRUN -> ([SKIP][591], [SKIP][592]) ([i915#16990]) +15 other tests ( 2 skip )
   [591]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-d-plane-4.html
   [592]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-d-plane-4.html

  * igt@kms_content_protection@atomic:
    - shard-glk:          NOTRUN -> ([SKIP][593], [SKIP][594]) ([i915#17508]) +3 other tests ( 2 skip )
   [593]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_content_protection@atomic.html
   [594]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_content_protection@atomic.html

  * igt@kms_content_protection@atomic-dpms-hdcp14@pipe-a-dp-2:
    - shard-dg2:          NOTRUN -> [FAIL][595] ([i915#15539]) +1 other test fail
   [595]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@atomic-dpms-hdcp14@pipe-a-dp-2.html

  * igt@kms_content_protection@content-type-change:
    - shard-glk:          NOTRUN -> [SKIP][596] ([i915#17508]) +2 other tests skip
   [596]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_content_protection@content-type-change.html
    - shard-rkl:          NOTRUN -> ([SKIP][597], [SKIP][598]) ([i915#15865]) +1 other test ( 2 skip )
   [597]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_content_protection@content-type-change.html
   [598]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_content_protection@content-type-change.html
    - shard-dg1:          NOTRUN -> [SKIP][599] ([i915#15865])
   [599]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_content_protection@content-type-change.html
    - shard-glk11:        NOTRUN -> [SKIP][600] ([i915#17508])
   [600]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_content_protection@content-type-change.html

  * igt@kms_content_protection@dp-mst-lic-type-0-hdcp14:
    - shard-glk11:        NOTRUN -> [SKIP][601] ([i915#17502])
   [601]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_content_protection@dp-mst-lic-type-0-hdcp14.html

  * igt@kms_content_protection@dp-mst-lic-type-1:
    - shard-dg2:          NOTRUN -> ([SKIP][602], [SKIP][603]) ([i915#15330] / [i915#3299]) +2 other tests ( 2 skip )
   [602]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_content_protection@dp-mst-lic-type-1.html
   [603]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@dp-mst-lic-type-1.html
    - shard-dg1:          NOTRUN -> ([SKIP][604], [SKIP][605]) ([i915#15330] / [i915#3299])
   [604]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_content_protection@dp-mst-lic-type-1.html
   [605]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_content_protection@dp-mst-lic-type-1.html

  * igt@kms_content_protection@dp-mst-type-0:
    - shard-glk:          NOTRUN -> ([SKIP][606], [SKIP][607]) ([i915#17502]) +1 other test ( 2 skip )
   [606]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_content_protection@dp-mst-type-0.html
   [607]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_content_protection@dp-mst-type-0.html
    - shard-dg1:          NOTRUN -> [SKIP][608] ([i915#15330] / [i915#3299]) +1 other test skip
   [608]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_content_protection@dp-mst-type-0.html

  * igt@kms_content_protection@dp-mst-type-0-hdcp14:
    - shard-tglu:         NOTRUN -> ([SKIP][609], [SKIP][610]) ([i915#15330])
   [609]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_content_protection@dp-mst-type-0-hdcp14.html
   [610]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_content_protection@dp-mst-type-0-hdcp14.html

  * igt@kms_content_protection@dp-mst-type-0-suspend-resume:
    - shard-glk10:        NOTRUN -> [SKIP][611] ([i915#17502]) +2 other tests skip
   [611]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_content_protection@dp-mst-type-0-suspend-resume.html

  * igt@kms_content_protection@dp-mst-type-1-suspend-resume:
    - shard-glk:          NOTRUN -> [SKIP][612] ([i915#17502]) +1 other test skip
   [612]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_content_protection@dp-mst-type-1-suspend-resume.html
    - shard-dg2:          NOTRUN -> ([SKIP][613], [SKIP][614]) ([i915#15330])
   [613]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@dp-mst-type-1-suspend-resume.html
   [614]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_content_protection@dp-mst-type-1-suspend-resume.html
    - shard-dg1:          NOTRUN -> ([SKIP][615], [SKIP][616]) ([i915#15330])
   [615]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_content_protection@dp-mst-type-1-suspend-resume.html
   [616]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_content_protection@dp-mst-type-1-suspend-resume.html

  * igt@kms_content_protection@legacy:
    - shard-mtlp:         NOTRUN -> [SKIP][617] ([i915#15865]) +1 other test skip
   [617]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_content_protection@legacy.html

  * igt@kms_content_protection@lic-type-1:
    - shard-rkl:          NOTRUN -> [SKIP][618] ([i915#15865])
   [618]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_content_protection@lic-type-1.html

  * igt@kms_content_protection@mei-interface:
    - shard-tglu:         NOTRUN -> ([SKIP][619], [SKIP][620]) ([i915#15865]) +3 other tests ( 2 skip )
   [619]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_content_protection@mei-interface.html
   [620]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_content_protection@mei-interface.html

  * igt@kms_content_protection@srm:
    - shard-glk10:        NOTRUN -> [SKIP][621] ([i915#17508]) +2 other tests skip
   [621]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_content_protection@srm.html

  * igt@kms_content_protection@type1:
    - shard-dg2:          NOTRUN -> ([SKIP][622], [SKIP][623]) ([i915#15865]) +2 other tests ( 2 skip )
   [622]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_content_protection@type1.html
   [623]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_content_protection@type1.html
    - shard-rkl:          NOTRUN -> ([SKIP][624], [SKIP][625]) ([i915#14544] / [i915#15865]) +1 other test ( 2 skip )
   [624]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_content_protection@type1.html
   [625]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_content_protection@type1.html
    - shard-dg1:          NOTRUN -> ([SKIP][626], [SKIP][627]) ([i915#15865]) +3 other tests ( 2 skip )
   [626]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_content_protection@type1.html
   [627]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_content_protection@type1.html

  * igt@kms_content_protection@uevent:
    - shard-mtlp:         NOTRUN -> ([SKIP][628], [SKIP][629]) ([i915#15865]) +1 other test ( 2 skip )
   [628]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_content_protection@uevent.html
   [629]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_content_protection@uevent.html

  * igt@kms_content_protection@uevent-hdcp14:
    - shard-tglu:         NOTRUN -> [SKIP][630] ([i915#15865]) +1 other test skip
   [630]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_content_protection@uevent-hdcp14.html

  * igt@kms_cursor_crc@cursor-offscreen-32x10:
    - shard-dg2:          NOTRUN -> ([SKIP][631], [SKIP][632]) ([i915#3555]) +5 other tests ( 2 skip )
   [631]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_cursor_crc@cursor-offscreen-32x10.html
   [632]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_cursor_crc@cursor-offscreen-32x10.html

  * igt@kms_cursor_crc@cursor-offscreen-512x170:
    - shard-glk:          NOTRUN -> ([SKIP][633], [SKIP][634]) ([i915#17533])
   [633]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_cursor_crc@cursor-offscreen-512x170.html
   [634]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_cursor_crc@cursor-offscreen-512x170.html
    - shard-rkl:          NOTRUN -> ([SKIP][635], [SKIP][636]) ([i915#13049] / [i915#14544])
   [635]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_crc@cursor-offscreen-512x170.html
   [636]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_crc@cursor-offscreen-512x170.html
    - shard-dg1:          NOTRUN -> [SKIP][637] ([i915#13049])
   [637]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_cursor_crc@cursor-offscreen-512x170.html

  * igt@kms_cursor_crc@cursor-offscreen-max-size:
    - shard-glk11:        NOTRUN -> [SKIP][638] ([i915#17504])
   [638]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_crc@cursor-offscreen-max-size.html

  * igt@kms_cursor_crc@cursor-onscreen-32x10:
    - shard-glk:          NOTRUN -> ([SKIP][639], [SKIP][640]) ([i915#17504]) +3 other tests ( 2 skip )
   [639]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_cursor_crc@cursor-onscreen-32x10.html
   [640]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_cursor_crc@cursor-onscreen-32x10.html

  * igt@kms_cursor_crc@cursor-onscreen-32x32:
    - shard-dg1:          NOTRUN -> ([SKIP][641], [SKIP][642]) ([i915#3555]) +7 other tests ( 2 skip )
   [641]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_cursor_crc@cursor-onscreen-32x32.html
   [642]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_cursor_crc@cursor-onscreen-32x32.html

  * igt@kms_cursor_crc@cursor-onscreen-512x512:
    - shard-mtlp:         NOTRUN -> ([SKIP][643], [SKIP][644]) ([i915#13049] / [i915#3359]) +1 other test ( 2 skip )
   [643]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_cursor_crc@cursor-onscreen-512x512.html
   [644]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_cursor_crc@cursor-onscreen-512x512.html
    - shard-glk11:        NOTRUN -> [SKIP][645] ([i915#17533]) +1 other test skip
   [645]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_crc@cursor-onscreen-512x512.html
    - shard-dg2:          NOTRUN -> ([SKIP][646], [SKIP][647]) ([i915#13049]) +1 other test ( 2 skip )
   [646]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_cursor_crc@cursor-onscreen-512x512.html
   [647]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_cursor_crc@cursor-onscreen-512x512.html
    - shard-dg1:          NOTRUN -> ([SKIP][648], [SKIP][649]) ([i915#13049]) +1 other test ( 2 skip )
   [648]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_cursor_crc@cursor-onscreen-512x512.html
   [649]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_cursor_crc@cursor-onscreen-512x512.html

  * igt@kms_cursor_crc@cursor-onscreen-64x21@pipe-a-hdmi-a-1:
    - shard-tglu:         [PASS][650] -> ([FAIL][651], [FAIL][652]) ([i915#13566]) +1 other test ( 2 fail )
   [650]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-4/igt@kms_cursor_crc@cursor-onscreen-64x21@pipe-a-hdmi-a-1.html
   [651]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_crc@cursor-onscreen-64x21@pipe-a-hdmi-a-1.html
   [652]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_cursor_crc@cursor-onscreen-64x21@pipe-a-hdmi-a-1.html

  * igt@kms_cursor_crc@cursor-random-128x42@pipe-c-hdmi-a-1:
    - shard-rkl:          NOTRUN -> [FAIL][653] ([i915#13566]) +6 other tests fail
   [653]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_cursor_crc@cursor-random-128x42@pipe-c-hdmi-a-1.html

  * igt@kms_cursor_crc@cursor-random-256x85:
    - shard-rkl:          [PASS][654] -> ([FAIL][655], [PASS][656]) ([i915#13566])
   [654]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@kms_cursor_crc@cursor-random-256x85.html
   [655]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_crc@cursor-random-256x85.html
   [656]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_cursor_crc@cursor-random-256x85.html

  * igt@kms_cursor_crc@cursor-random-256x85@pipe-a-hdmi-a-1:
    - shard-tglu:         [PASS][657] -> [FAIL][658] ([i915#13566]) +2 other tests fail
   [657]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-2/igt@kms_cursor_crc@cursor-random-256x85@pipe-a-hdmi-a-1.html
   [658]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_cursor_crc@cursor-random-256x85@pipe-a-hdmi-a-1.html

  * igt@kms_cursor_crc@cursor-random-64x21:
    - shard-rkl:          [PASS][659] -> ([FAIL][660], [FAIL][661]) ([i915#13566])
   [659]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_cursor_crc@cursor-random-64x21.html
   [660]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_cursor_crc@cursor-random-64x21.html
   [661]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_cursor_crc@cursor-random-64x21.html
    - shard-tglu:         NOTRUN -> ([FAIL][662], [FAIL][663]) ([i915#13566]) +1 other test ( 2 fail )
   [662]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_crc@cursor-random-64x21.html
   [663]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_cursor_crc@cursor-random-64x21.html

  * igt@kms_cursor_crc@cursor-random-64x21@pipe-a-hdmi-a-1:
    - shard-rkl:          NOTRUN -> ([FAIL][664], [FAIL][665]) ([i915#13566])
   [664]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_cursor_crc@cursor-random-64x21@pipe-a-hdmi-a-1.html
   [665]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_cursor_crc@cursor-random-64x21@pipe-a-hdmi-a-1.html

  * igt@kms_cursor_crc@cursor-rapid-movement-512x170:
    - shard-glk:          NOTRUN -> [SKIP][666] ([i915#17533]) +1 other test skip
   [666]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_cursor_crc@cursor-rapid-movement-512x170.html

  * igt@kms_cursor_crc@cursor-rapid-movement-64x21:
    - shard-mtlp:         NOTRUN -> ([SKIP][667], [SKIP][668]) ([i915#8814])
   [667]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_cursor_crc@cursor-rapid-movement-64x21.html
   [668]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_cursor_crc@cursor-rapid-movement-64x21.html

  * igt@kms_cursor_crc@cursor-sliding-512x170:
    - shard-glk10:        NOTRUN -> [SKIP][669] ([i915#17533])
   [669]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_cursor_crc@cursor-sliding-512x170.html
    - shard-dg2:          NOTRUN -> ([SKIP][670], [SKIP][671]) ([i915#13049] / [i915#3359])
   [670]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_cursor_crc@cursor-sliding-512x170.html
   [671]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_cursor_crc@cursor-sliding-512x170.html
    - shard-tglu:         NOTRUN -> ([SKIP][672], [SKIP][673]) ([i915#13049])
   [672]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_cursor_crc@cursor-sliding-512x170.html
   [673]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_cursor_crc@cursor-sliding-512x170.html

  * igt@kms_cursor_crc@cursor-sliding-max-size:
    - shard-glk:          NOTRUN -> [SKIP][674] ([i915#17504]) +1 other test skip
   [674]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_cursor_crc@cursor-sliding-max-size.html
    - shard-dg1:          NOTRUN -> [SKIP][675] ([i915#3555]) +4 other tests skip
   [675]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_cursor_crc@cursor-sliding-max-size.html
    - shard-glk10:        NOTRUN -> [SKIP][676] ([i915#17504]) +1 other test skip
   [676]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_cursor_crc@cursor-sliding-max-size.html

  * igt@kms_cursor_crc@cursor-suspend:
    - shard-mtlp:         [PASS][677] -> ([ABORT][678], [PASS][679]) ([i915#17213]) +1 other test ( 1 abort, 1 pass )
   [677]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-6/igt@kms_cursor_crc@cursor-suspend.html
   [678]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_cursor_crc@cursor-suspend.html
   [679]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_cursor_crc@cursor-suspend.html
    - shard-glk11:        NOTRUN -> [INCOMPLETE][680] ([i915#12358] / [i915#13356] / [i915#14152] / [i915#7882])
   [680]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_crc@cursor-suspend.html
    - shard-glk:          NOTRUN -> [INCOMPLETE][681] ([i915#12358] / [i915#13356] / [i915#14152] / [i915#7882])
   [681]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_cursor_crc@cursor-suspend.html

  * igt@kms_cursor_crc@cursor-suspend@pipe-a-hdmi-a-1:
    - shard-glk11:        NOTRUN -> [INCOMPLETE][682] ([i915#12358] / [i915#13356] / [i915#14152])
   [682]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_crc@cursor-suspend@pipe-a-hdmi-a-1.html
    - shard-glk:          NOTRUN -> [INCOMPLETE][683] ([i915#12358] / [i915#13356] / [i915#14152])
   [683]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_cursor_crc@cursor-suspend@pipe-a-hdmi-a-1.html

  * igt@kms_cursor_legacy@2x-long-cursor-vs-flip-atomic:
    - shard-tglu:         NOTRUN -> [SKIP][684] ([i915#17428] / [i915#17454]) +1 other test skip
   [684]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_legacy@2x-long-cursor-vs-flip-atomic.html
    - shard-mtlp:         NOTRUN -> ([SKIP][685], [SKIP][686]) ([i915#17428] / [i915#9809])
   [685]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_cursor_legacy@2x-long-cursor-vs-flip-atomic.html
   [686]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_cursor_legacy@2x-long-cursor-vs-flip-atomic.html

  * igt@kms_cursor_legacy@basic-busy-flip-before-cursor-atomic:
    - shard-dg2:          NOTRUN -> ([SKIP][687], [SKIP][688]) ([i915#4103]) +1 other test ( 2 skip )
   [687]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-atomic.html
   [688]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-atomic.html
    - shard-rkl:          NOTRUN -> [SKIP][689] ([i915#14544] / [i915#4103])
   [689]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-atomic.html
    - shard-glk11:        NOTRUN -> [SKIP][690] ([i915#17457])
   [690]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-atomic.html
    - shard-glk:          NOTRUN -> [SKIP][691] ([i915#17457])
   [691]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-atomic.html

  * igt@kms_cursor_legacy@basic-busy-flip-before-cursor-legacy:
    - shard-dg2:          NOTRUN -> [SKIP][692] ([i915#4103])
   [692]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-legacy.html

  * igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size:
    - shard-rkl:          NOTRUN -> [SKIP][693] ([i915#4103])
   [693]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size.html
    - shard-dg1:          NOTRUN -> ([SKIP][694], [SKIP][695]) ([i915#4103]) +2 other tests ( 2 skip )
   [694]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size.html
   [695]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size.html
    - shard-tglu:         NOTRUN -> ([SKIP][696], [SKIP][697]) ([i915#4103]) +1 other test ( 2 skip )
   [696]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size.html
   [697]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size.html
    - shard-mtlp:         NOTRUN -> ([SKIP][698], [SKIP][699]) ([i915#16119] / [i915#4213])
   [698]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size.html
   [699]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size.html

  * igt@kms_cursor_legacy@cursorb-vs-flipa-toggle:
    - shard-mtlp:         NOTRUN -> [SKIP][700] ([i915#17428] / [i915#9809])
   [700]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_cursor_legacy@cursorb-vs-flipa-toggle.html

  * igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions-varying-size:
    - shard-tglu:         NOTRUN -> ([SKIP][701], [SKIP][702]) ([i915#17428] / [i915#17454]) +5 other tests ( 2 skip )
   [701]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions-varying-size.html
   [702]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions-varying-size.html

  * igt@kms_cursor_legacy@cursorb-vs-flipb-legacy:
    - shard-dg2:          NOTRUN -> ([SKIP][703], [SKIP][704]) ([i915#13046] / [i915#17454] / [i915#5354]) +5 other tests ( 2 skip )
   [703]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_cursor_legacy@cursorb-vs-flipb-legacy.html
   [704]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_cursor_legacy@cursorb-vs-flipb-legacy.html

  * igt@kms_cursor_legacy@flip-vs-cursor-atomic-transitions:
    - shard-glk:          NOTRUN -> ([FAIL][705], [FAIL][706]) ([i915#15804])
   [705]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_cursor_legacy@flip-vs-cursor-atomic-transitions.html
   [706]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_cursor_legacy@flip-vs-cursor-atomic-transitions.html

  * igt@kms_cursor_legacy@modeset-atomic-cursor-hotspot:
    - shard-glk:          NOTRUN -> [SKIP][707] ([i915#17549])
   [707]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_cursor_legacy@modeset-atomic-cursor-hotspot.html

  * igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions:
    - shard-glk:          NOTRUN -> ([SKIP][708], [SKIP][709]) ([i915#17457]) +1 other test ( 2 skip )
   [708]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions.html
   [709]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions.html

  * igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size:
    - shard-rkl:          NOTRUN -> ([SKIP][710], [SKIP][711]) ([i915#4103])
   [710]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size.html
   [711]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size.html

  * igt@kms_cursor_legacy@short-busy-flip-before-cursor-toggle:
    - shard-tglu:         NOTRUN -> [SKIP][712] ([i915#4103])
   [712]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_legacy@short-busy-flip-before-cursor-toggle.html

  * igt@kms_dirtyfb@drrs-dirtyfb-ioctl:
    - shard-glk:          NOTRUN -> ([SKIP][713], [SKIP][714]) ([i915#17515])
   [713]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html
   [714]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html
    - shard-dg2:          NOTRUN -> [SKIP][715] ([i915#9833])
   [715]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html
    - shard-dg1:          NOTRUN -> ([SKIP][716], [SKIP][717]) ([i915#9723])
   [716]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html
   [717]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html
    - shard-mtlp:         NOTRUN -> ([SKIP][718], [SKIP][719]) ([i915#9833])
   [718]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html
   [719]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html

  * igt@kms_dirtyfb@psr-dirtyfb-ioctl:
    - shard-rkl:          NOTRUN -> ([SKIP][720], [SKIP][721]) ([i915#9723])
   [720]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_dirtyfb@psr-dirtyfb-ioctl.html
   [721]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_dirtyfb@psr-dirtyfb-ioctl.html
    - shard-glk10:        NOTRUN -> [SKIP][722] ([i915#17515])
   [722]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_dirtyfb@psr-dirtyfb-ioctl.html

  * igt@kms_dp_link_training@non-uhbr-mst:
    - shard-glk:          NOTRUN -> [SKIP][723] ([i915#17560])
   [723]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_dp_link_training@non-uhbr-mst.html

  * igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train:
    - shard-rkl:          NOTRUN -> ([SKIP][724], [SKIP][725]) ([i915#17291])
   [724]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train.html
   [725]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train.html
    - shard-glk10:        NOTRUN -> [SKIP][726] ([i915#17616])
   [726]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train.html
    - shard-glk:          NOTRUN -> [SKIP][727] ([i915#17616])
   [727]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train.html

  * igt@kms_dp_link_training@uhbr-mst:
    - shard-glk10:        NOTRUN -> [SKIP][728] ([i915#17477])
   [728]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_dp_link_training@uhbr-mst.html
    - shard-tglu:         NOTRUN -> ([SKIP][729], [SKIP][730]) ([i915#13748])
   [729]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_dp_link_training@uhbr-mst.html
   [730]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_dp_link_training@uhbr-mst.html

  * igt@kms_dp_link_training@uhbr-sst:
    - shard-rkl:          NOTRUN -> ([SKIP][731], [SKIP][732]) ([i915#13748])
   [731]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_dp_link_training@uhbr-sst.html
   [732]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_dp_link_training@uhbr-sst.html
    - shard-mtlp:         NOTRUN -> [SKIP][733] ([i915#17292])
   [733]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_dp_link_training@uhbr-sst.html

  * igt@kms_dp_link_training@uhbr-sst-tbtalt-train:
    - shard-glk:          NOTRUN -> ([SKIP][734], [SKIP][735]) ([i915#17477])
   [734]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.html
   [735]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.html
    - shard-mtlp:         NOTRUN -> ([SKIP][736], [SKIP][737]) ([i915#17295])
   [736]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.html
   [737]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.html

  * igt@kms_dp_linktrain_fallback@dp-fallback:
    - shard-glk11:        NOTRUN -> [SKIP][738] ([i915#17625])
   [738]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_dp_linktrain_fallback@dp-fallback.html
    - shard-dg2:          NOTRUN -> ([SKIP][739], [SKIP][740]) ([i915#16867])
   [739]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_dp_linktrain_fallback@dp-fallback.html
   [740]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_dp_linktrain_fallback@dp-fallback.html
    - shard-dg1:          NOTRUN -> [SKIP][741] ([i915#16867])
   [741]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_dp_linktrain_fallback@dp-fallback.html

  * igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fallback:
    - shard-glk:          NOTRUN -> ([SKIP][742], [SKIP][743]) ([i915#17548])
   [742]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fallback.html
   [743]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fallback.html
    - shard-dg2:          NOTRUN -> [SKIP][744] ([i915#16867])
   [744]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fallback.html
    - shard-dg1:          NOTRUN -> ([SKIP][745], [SKIP][746]) ([i915#16867])
   [745]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fallback.html
   [746]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fallback.html

  * igt@kms_draw_crc@draw-method-mmap-gtt:
    - shard-dg1:          NOTRUN -> ([SKIP][747], [SKIP][748]) ([i915#8812]) +1 other test ( 2 skip )
   [747]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_draw_crc@draw-method-mmap-gtt.html
   [748]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_draw_crc@draw-method-mmap-gtt.html
    - shard-mtlp:         NOTRUN -> ([SKIP][749], [SKIP][750]) ([i915#3555] / [i915#8812])
   [749]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_draw_crc@draw-method-mmap-gtt.html
   [750]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_draw_crc@draw-method-mmap-gtt.html
    - shard-dg2:          NOTRUN -> [SKIP][751] ([i915#8812])
   [751]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_draw_crc@draw-method-mmap-gtt.html

  * igt@kms_draw_crc@draw-method-mmap-wc:
    - shard-dg2:          NOTRUN -> ([SKIP][752], [SKIP][753]) ([i915#8812])
   [752]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_draw_crc@draw-method-mmap-wc.html
   [753]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_draw_crc@draw-method-mmap-wc.html

  * igt@kms_dsc@dsc-basic:
    - shard-rkl:          NOTRUN -> [SKIP][754] ([i915#16361])
   [754]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_dsc@dsc-basic.html
    - shard-tglu:         NOTRUN -> ([SKIP][755], [SKIP][756]) ([i915#16361]) +2 other tests ( 2 skip )
   [755]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_dsc@dsc-basic.html
   [756]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_dsc@dsc-basic.html

  * igt@kms_dsc@dsc-fractional-bpp:
    - shard-dg2:          NOTRUN -> ([SKIP][757], [SKIP][758]) ([i915#16361]) +4 other tests ( 2 skip )
   [757]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_dsc@dsc-fractional-bpp.html
   [758]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_dsc@dsc-fractional-bpp.html
    - shard-rkl:          NOTRUN -> ([SKIP][759], [SKIP][760]) ([i915#14544] / [i915#16361])
   [759]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_dsc@dsc-fractional-bpp.html
   [760]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_dsc@dsc-fractional-bpp.html

  * igt@kms_dsc@dsc-fractional-bpp-bigjoiner:
    - shard-dg1:          NOTRUN -> ([SKIP][761], [SKIP][762]) ([i915#16361]) +5 other tests ( 2 skip )
   [761]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_dsc@dsc-fractional-bpp-bigjoiner.html
   [762]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_dsc@dsc-fractional-bpp-bigjoiner.html

  * igt@kms_dsc@dsc-with-bpc-formats:
    - shard-glk:          NOTRUN -> ([SKIP][763], [SKIP][764]) ([i915#17458]) +4 other tests ( 2 skip )
   [763]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_dsc@dsc-with-bpc-formats.html
   [764]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_dsc@dsc-with-bpc-formats.html

  * igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner:
    - shard-glk:          NOTRUN -> [SKIP][765] ([i915#17458]) +3 other tests skip
   [765]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner.html
    - shard-dg2:          NOTRUN -> [SKIP][766] ([i915#16361]) +1 other test skip
   [766]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner.html

  * igt@kms_dsc@dsc-with-output-formats-bigjoiner:
    - shard-glk10:        NOTRUN -> [SKIP][767] ([i915#17458]) +4 other tests skip
   [767]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_dsc@dsc-with-output-formats-bigjoiner.html

  * igt@kms_dsc@dsc-with-output-formats-with-bpc:
    - shard-glk11:        NOTRUN -> [SKIP][768] ([i915#17458]) +3 other tests skip
   [768]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_dsc@dsc-with-output-formats-with-bpc.html

  * igt@kms_dsc@dsc-with-output-formats-with-bpc-bigjoiner:
    - shard-rkl:          NOTRUN -> ([SKIP][769], [SKIP][770]) ([i915#16361]) +1 other test ( 2 skip )
   [769]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_dsc@dsc-with-output-formats-with-bpc-bigjoiner.html
   [770]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_dsc@dsc-with-output-formats-with-bpc-bigjoiner.html

  * igt@kms_fbcon_fbt@fbc-suspend:
    - shard-tglu:         NOTRUN -> [ABORT][771] ([i915#15840])
   [771]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_fbcon_fbt@fbc-suspend.html

  * igt@kms_fbcon_fbt@psr:
    - shard-dg2:          NOTRUN -> ([SKIP][772], [SKIP][773]) ([i915#16680])
   [772]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_fbcon_fbt@psr.html
   [773]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_fbcon_fbt@psr.html
    - shard-rkl:          NOTRUN -> ([SKIP][774], [SKIP][775]) ([i915#16680])
   [774]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_fbcon_fbt@psr.html
   [775]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_fbcon_fbt@psr.html
    - shard-dg1:          NOTRUN -> [SKIP][776] ([i915#16680])
   [776]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_fbcon_fbt@psr.html
    - shard-glk11:        NOTRUN -> [SKIP][777] ([i915#17516])
   [777]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_fbcon_fbt@psr.html
    - shard-glk:          NOTRUN -> [SKIP][778] ([i915#17516])
   [778]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_fbcon_fbt@psr.html

  * igt@kms_fbcon_fbt@psr-suspend:
    - shard-mtlp:         [PASS][779] -> ([INCOMPLETE][780], [PASS][781]) ([i915#17907])
   [779]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-4/igt@kms_fbcon_fbt@psr-suspend.html
   [780]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_fbcon_fbt@psr-suspend.html
   [781]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_fbcon_fbt@psr-suspend.html

  * igt@kms_feature_discovery@chamelium:
    - shard-tglu:         NOTRUN -> ([SKIP][782], [SKIP][783]) ([i915#2065])
   [782]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_feature_discovery@chamelium.html
   [783]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_feature_discovery@chamelium.html

  * igt@kms_feature_discovery@display-2x:
    - shard-mtlp:         NOTRUN -> ([SKIP][784], [SKIP][785]) ([i915#16081])
   [784]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_feature_discovery@display-2x.html
   [785]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_feature_discovery@display-2x.html

  * igt@kms_feature_discovery@display-3x:
    - shard-dg2:          NOTRUN -> ([SKIP][786], [SKIP][787]) ([i915#16081])
   [786]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_feature_discovery@display-3x.html
   [787]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_feature_discovery@display-3x.html
    - shard-dg1:          NOTRUN -> ([SKIP][788], [SKIP][789]) ([i915#16081])
   [788]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_feature_discovery@display-3x.html
   [789]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_feature_discovery@display-3x.html
    - shard-glk10:        NOTRUN -> [SKIP][790] ([i915#17679])
   [790]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_feature_discovery@display-3x.html
    - shard-glk:          NOTRUN -> [SKIP][791] ([i915#17679])
   [791]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_feature_discovery@display-3x.html

  * igt@kms_feature_discovery@display-4x:
    - shard-tglu:         NOTRUN -> ([SKIP][792], [SKIP][793]) ([i915#16081])
   [792]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_feature_discovery@display-4x.html
   [793]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_feature_discovery@display-4x.html

  * igt@kms_feature_discovery@dp-mst:
    - shard-glk10:        NOTRUN -> [SKIP][794] ([i915#17570])
   [794]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_feature_discovery@dp-mst.html
    - shard-glk:          NOTRUN -> [SKIP][795] ([i915#17570])
   [795]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_feature_discovery@dp-mst.html
    - shard-dg2:          NOTRUN -> ([SKIP][796], [SKIP][797]) ([i915#16599])
   [796]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_feature_discovery@dp-mst.html
   [797]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_feature_discovery@dp-mst.html
    - shard-dg1:          NOTRUN -> ([SKIP][798], [SKIP][799]) ([i915#16599])
   [798]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_feature_discovery@dp-mst.html
   [799]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_feature_discovery@dp-mst.html

  * igt@kms_feature_discovery@hdr:
    - shard-glk:          NOTRUN -> [SKIP][800] ([i915#17539])
   [800]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_feature_discovery@hdr.html

  * igt@kms_feature_discovery@psr2:
    - shard-tglu:         NOTRUN -> [SKIP][801] ([i915#658])
   [801]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_feature_discovery@psr2.html

  * igt@kms_feature_discovery@vrr:
    - shard-glk:          NOTRUN -> ([SKIP][802], [SKIP][803]) ([i915#17539])
   [802]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_feature_discovery@vrr.html
   [803]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_feature_discovery@vrr.html
    - shard-dg2:          NOTRUN -> ([SKIP][804], [SKIP][805]) ([i915#16600])
   [804]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_feature_discovery@vrr.html
   [805]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_feature_discovery@vrr.html
    - shard-rkl:          NOTRUN -> [SKIP][806] ([i915#16600])
   [806]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_feature_discovery@vrr.html
    - shard-dg1:          NOTRUN -> ([SKIP][807], [SKIP][808]) ([i915#16600])
   [807]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_feature_discovery@vrr.html
   [808]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_feature_discovery@vrr.html

  * igt@kms_fence_pin_leak:
    - shard-dg2:          NOTRUN -> ([SKIP][809], [SKIP][810]) ([i915#4881])
   [809]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_fence_pin_leak.html
   [810]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_fence_pin_leak.html
    - shard-dg1:          NOTRUN -> ([SKIP][811], [SKIP][812]) ([i915#4881])
   [811]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_fence_pin_leak.html
   [812]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_fence_pin_leak.html

  * igt@kms_flip@2x-dpms-vs-vblank-race:
    - shard-rkl:          NOTRUN -> ([SKIP][813], [SKIP][814]) ([i915#9934]) +3 other tests ( 2 skip )
   [813]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_flip@2x-dpms-vs-vblank-race.html
   [814]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_flip@2x-dpms-vs-vblank-race.html

  * igt@kms_flip@2x-flip-vs-dpms-on-nop:
    - shard-rkl:          NOTRUN -> ([SKIP][815], [SKIP][816]) ([i915#14544] / [i915#9934])
   [815]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_flip@2x-flip-vs-dpms-on-nop.html
   [816]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_flip@2x-flip-vs-dpms-on-nop.html
    - shard-tglu:         NOTRUN -> ([SKIP][817], [SKIP][818]) ([i915#9934])
   [817]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_flip@2x-flip-vs-dpms-on-nop.html
   [818]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_flip@2x-flip-vs-dpms-on-nop.html
    - shard-mtlp:         NOTRUN -> ([SKIP][819], [SKIP][820]) ([i915#9934])
   [819]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_flip@2x-flip-vs-dpms-on-nop.html
   [820]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_flip@2x-flip-vs-dpms-on-nop.html

  * igt@kms_flip@2x-flip-vs-panning:
    - shard-dg1:          NOTRUN -> ([SKIP][821], [SKIP][822]) ([i915#9934]) +8 other tests ( 2 skip )
   [821]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_flip@2x-flip-vs-panning.html
   [822]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_flip@2x-flip-vs-panning.html

  * igt@kms_flip@2x-flip-vs-suspend:
    - shard-mtlp:         NOTRUN -> ([SKIP][823], [SKIP][824]) ([i915#3637] / [i915#9934]) +4 other tests ( 2 skip )
   [823]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_flip@2x-flip-vs-suspend.html
   [824]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_flip@2x-flip-vs-suspend.html

  * igt@kms_flip@2x-flip-vs-suspend-interruptible:
    - shard-glk:          NOTRUN -> ([INCOMPLETE][825], [INCOMPLETE][826]) ([i915#12314] / [i915#12745] / [i915#13356] / [i915#17183] / [i915#4839])
   [825]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_flip@2x-flip-vs-suspend-interruptible.html
   [826]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_flip@2x-flip-vs-suspend-interruptible.html

  * igt@kms_flip@2x-flip-vs-suspend-interruptible@ac-hdmi-a1-hdmi-a2:
    - shard-glk:          NOTRUN -> ([INCOMPLETE][827], [INCOMPLETE][828]) ([i915#12314] / [i915#12745] / [i915#13356] / [i915#17183])
   [827]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_flip@2x-flip-vs-suspend-interruptible@ac-hdmi-a1-hdmi-a2.html
   [828]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_flip@2x-flip-vs-suspend-interruptible@ac-hdmi-a1-hdmi-a2.html

  * igt@kms_flip@2x-flip-vs-wf_vblank-interruptible:
    - shard-dg2:          NOTRUN -> [SKIP][829] ([i915#9934]) +2 other tests skip
   [829]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_flip@2x-flip-vs-wf_vblank-interruptible.html

  * igt@kms_flip@2x-modeset-vs-vblank-race:
    - shard-tglu:         NOTRUN -> ([SKIP][830], [SKIP][831]) ([i915#3637] / [i915#9934]) +1 other test ( 2 skip )
   [830]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_flip@2x-modeset-vs-vblank-race.html
   [831]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_flip@2x-modeset-vs-vblank-race.html

  * igt@kms_flip@2x-modeset-vs-vblank-race-interruptible:
    - shard-tglu:         NOTRUN -> [SKIP][832] ([i915#3637] / [i915#9934]) +1 other test skip
   [832]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_flip@2x-modeset-vs-vblank-race-interruptible.html

  * igt@kms_flip@2x-plain-flip-fb-recreate:
    - shard-mtlp:         NOTRUN -> [SKIP][833] ([i915#3637] / [i915#9934])
   [833]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_flip@2x-plain-flip-fb-recreate.html

  * igt@kms_flip@2x-plain-flip-fb-recreate-interruptible:
    - shard-dg1:          NOTRUN -> [SKIP][834] ([i915#9934]) +3 other tests skip
   [834]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_flip@2x-plain-flip-fb-recreate-interruptible.html

  * igt@kms_flip@2x-single-buffer-flip-vs-dpms-off-vs-modeset-interruptible:
    - shard-rkl:          NOTRUN -> [SKIP][835] ([i915#9934]) +1 other test skip
   [835]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_flip@2x-single-buffer-flip-vs-dpms-off-vs-modeset-interruptible.html

  * igt@kms_flip@2x-wf_vblank-ts-check:
    - shard-dg2:          NOTRUN -> ([SKIP][836], [SKIP][837]) ([i915#9934]) +10 other tests ( 2 skip )
   [836]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_flip@2x-wf_vblank-ts-check.html
   [837]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_flip@2x-wf_vblank-ts-check.html

  * igt@kms_flip@flip-vs-expired-vblank:
    - shard-dg2:          NOTRUN -> ([PASS][838], [FAIL][839]) ([i915#13027])
   [838]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_flip@flip-vs-expired-vblank.html
   [839]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_flip@flip-vs-expired-vblank.html

  * igt@kms_flip@flip-vs-expired-vblank@a-hdmi-a3:
    - shard-dg2:          NOTRUN -> [FAIL][840] ([i915#13027])
   [840]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_flip@flip-vs-expired-vblank@a-hdmi-a3.html

  * igt@kms_flip@flip-vs-fences-interruptible:
    - shard-mtlp:         NOTRUN -> ([SKIP][841], [SKIP][842]) ([i915#8381])
   [841]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_flip@flip-vs-fences-interruptible.html
   [842]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_flip@flip-vs-fences-interruptible.html

  * igt@kms_flip@flip-vs-suspend-interruptible:
    - shard-glk:          NOTRUN -> [INCOMPLETE][843] ([i915#12745] / [i915#13356] / [i915#17183] / [i915#4839])
   [843]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_flip@flip-vs-suspend-interruptible.html
    - shard-glk11:        NOTRUN -> [INCOMPLETE][844] ([i915#12745] / [i915#13356] / [i915#17183] / [i915#4839])
   [844]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_flip@flip-vs-suspend-interruptible.html

  * igt@kms_flip@flip-vs-suspend-interruptible@a-hdmi-a1:
    - shard-glk:          NOTRUN -> [INCOMPLETE][845] ([i915#12745] / [i915#13356] / [i915#17183])
   [845]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_flip@flip-vs-suspend-interruptible@a-hdmi-a1.html
    - shard-glk11:        NOTRUN -> [INCOMPLETE][846] ([i915#12745] / [i915#13356] / [i915#17183])
   [846]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_flip@flip-vs-suspend-interruptible@a-hdmi-a1.html

  * igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling:
    - shard-glk:          NOTRUN -> ([SKIP][847], [SKIP][848]) ([i915#17484]) +6 other tests ( 2 skip )
   [847]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling.html
   [848]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling.html

  * igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-upscaling:
    - shard-dg1:          NOTRUN -> ([SKIP][849], [SKIP][850]) ([i915#15643]) +7 other tests ( 2 skip )
   [849]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-upscaling.html
   [850]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-upscaling.html

  * igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-64bpp-4tile-upscaling:
    - shard-rkl:          NOTRUN -> [SKIP][851] ([i915#15643])
   [851]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-64bpp-4tile-upscaling.html

  * igt@kms_flip_scaled_crc@flip-32bpp-linear-to-64bpp-linear-downscaling@pipe-a-valid-mode:
    - shard-glk11:        NOTRUN -> [SKIP][852] ([i915#17522]) +1 other test skip
   [852]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_flip_scaled_crc@flip-32bpp-linear-to-64bpp-linear-downscaling@pipe-a-valid-mode.html

  * igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-upscaling:
    - shard-mtlp:         NOTRUN -> ([SKIP][853], [SKIP][854]) ([i915#15643]) +1 other test ( 2 skip )
   [853]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-upscaling.html
   [854]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-upscaling.html
    - shard-dg1:          NOTRUN -> [SKIP][855] ([i915#15643])
   [855]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-upscaling.html

  * igt@kms_flip_scaled_crc@flip-32bpp-yftileccs-to-64bpp-yftile-upscaling:
    - shard-glk:          NOTRUN -> ([SKIP][856], [SKIP][857]) ([i915#17493])
   [856]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_flip_scaled_crc@flip-32bpp-yftileccs-to-64bpp-yftile-upscaling.html
   [857]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_flip_scaled_crc@flip-32bpp-yftileccs-to-64bpp-yftile-upscaling.html

  * igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytileccs-downscaling:
    - shard-tglu:         NOTRUN -> [SKIP][858] ([i915#15643])
   [858]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytileccs-downscaling.html

  * igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling:
    - shard-glk10:        NOTRUN -> [SKIP][859] ([i915#17493])
   [859]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling.html
    - shard-glk:          NOTRUN -> [SKIP][860] ([i915#17493])
   [860]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling.html

  * igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-upscaling:
    - shard-rkl:          NOTRUN -> ([SKIP][861], [SKIP][862]) ([i915#15643]) +2 other tests ( 2 skip )
   [861]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-upscaling.html
   [862]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-upscaling.html

  * igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling:
    - shard-glk10:        NOTRUN -> [SKIP][863] ([i915#17484]) +1 other test skip
   [863]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling.html
    - shard-glk:          NOTRUN -> [SKIP][864] ([i915#17484])
   [864]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling.html

  * igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-upscaling:
    - shard-glk10:        NOTRUN -> [SKIP][865] ([i915#17522]) +5 other tests skip
   [865]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-upscaling.html

  * igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-upscaling@pipe-a-valid-mode:
    - shard-glk:          NOTRUN -> [SKIP][866] ([i915#17522]) +7 other tests skip
   [866]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-upscaling@pipe-a-valid-mode.html

  * igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-downscaling:
    - shard-dg2:          NOTRUN -> ([SKIP][867], [SKIP][868]) ([i915#15643]) +2 other tests ( 2 skip )
   [867]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-downscaling.html
   [868]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-downscaling.html

  * igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-32bpp-yftile-upscaling:
    - shard-tglu:         NOTRUN -> ([SKIP][869], [SKIP][870]) ([i915#15643]) +2 other tests ( 2 skip )
   [869]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-32bpp-yftile-upscaling.html
   [870]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-32bpp-yftile-upscaling.html

  * igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-16bpp-ytile-upscaling:
    - shard-dg2:          NOTRUN -> [SKIP][871] ([i915#15643] / [i915#5190])
   [871]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-16bpp-ytile-upscaling.html

  * igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytile-downscaling:
    - shard-dg2:          NOTRUN -> ([SKIP][872], [SKIP][873]) ([i915#15643] / [i915#5190]) +2 other tests ( 2 skip )
   [872]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytile-downscaling.html
   [873]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytile-downscaling.html

  * igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling:
    - shard-dg2:          NOTRUN -> [SKIP][874] ([i915#15643]) +1 other test skip
   [874]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling.html

  * igt@kms_force_connector_basic@force-edid:
    - shard-mtlp:         [PASS][875] -> [SKIP][876] ([i915#15672])
   [875]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-2/igt@kms_force_connector_basic@force-edid.html
   [876]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_force_connector_basic@force-edid.html

  * igt@kms_force_connector_basic@force-load-detect:
    - shard-glk11:        NOTRUN -> [SKIP][877] ([i915#17465])
   [877]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_force_connector_basic@force-load-detect.html
    - shard-dg2:          NOTRUN -> [SKIP][878] ([i915#17452])
   [878]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_force_connector_basic@force-load-detect.html
    - shard-mtlp:         NOTRUN -> ([SKIP][879], [SKIP][880]) ([i915#17452])
   [879]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_force_connector_basic@force-load-detect.html
   [880]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_force_connector_basic@force-load-detect.html

  * igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-indfb-draw-mmap-wc:
    - shard-dg1:          NOTRUN -> [SKIP][881] ([i915#15104] / [i915#15990])
   [881]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-indfb-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-shrfb-draw-mmap-gtt:
    - shard-dg2:          NOTRUN -> ([SKIP][882], [SKIP][883]) ([i915#15104] / [i915#15990]) +2 other tests ( 2 skip )
   [882]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-shrfb-draw-mmap-gtt.html
   [883]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-shrfb-draw-mmap-gtt.html
    - shard-dg1:          NOTRUN -> ([SKIP][884], [SKIP][885]) ([i915#15104] / [i915#15990]) +1 other test ( 2 skip )
   [884]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-shrfb-draw-mmap-gtt.html
   [885]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-shrfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-gtt:
    - shard-rkl:          NOTRUN -> ([SKIP][886], [SKIP][887]) ([i915#14544] / [i915#17428] / [i915#1825])
   [886]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-gtt.html
   [887]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-gtt.html
    - shard-mtlp:         NOTRUN -> ([SKIP][888], [SKIP][889]) ([i915#15990] / [i915#8708]) +1 other test ( 2 skip )
   [888]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-gtt.html
   [889]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-wc:
    - shard-dg2:          NOTRUN -> ([SKIP][890], [SKIP][891]) ([i915#15990] / [i915#8708]) +22 other tests ( 2 skip )
   [890]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-wc.html
   [891]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@fbc-2p-primscrn-indfb-plflip-blt:
    - shard-rkl:          NOTRUN -> ([SKIP][892], [SKIP][893]) ([i915#17428]) +45 other tests ( 2 skip )
   [892]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-indfb-plflip-blt.html
   [893]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-indfb-plflip-blt.html

  * igt@kms_frontbuffer_tracking@fbc-2p-primscrn-pri-indfb-draw-blt:
    - shard-mtlp:         NOTRUN -> ([SKIP][894], [SKIP][895]) ([i915#15991] / [i915#17428] / [i915#1825]) +17 other tests ( 2 skip )
   [894]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-pri-indfb-draw-blt.html
   [895]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-pri-indfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@fbc-2p-primscrn-spr-indfb-draw-blt:
    - shard-dg2:          NOTRUN -> [SKIP][896] ([i915#15991] / [i915#5354]) +17 other tests skip
   [896]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-spr-indfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-cur-indfb-draw-render:
    - shard-dg1:          NOTRUN -> [SKIP][897] ([i915#17428]) +37 other tests skip
   [897]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-cur-indfb-draw-render.html

  * igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-pri-indfb-draw-mmap-wc:
    - shard-rkl:          NOTRUN -> ([SKIP][898], [SKIP][899]) ([i915#17428] / [i915#1825]) +6 other tests ( 2 skip )
   [898]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-pri-indfb-draw-mmap-wc.html
   [899]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-pri-indfb-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@fbc-suspend:
    - shard-glk:          NOTRUN -> [INCOMPLETE][900] ([i915#10056] / [i915#13356] / [i915#16593])
   [900]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_frontbuffer_tracking@fbc-suspend.html

  * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-indfb-draw-pwrite:
    - shard-tglu:         NOTRUN -> [SKIP][901] ([i915#15989]) +9 other tests skip
   [901]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-indfb-draw-pwrite.html

  * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-shrfb-draw-render:
    - shard-rkl:          NOTRUN -> ([SKIP][902], [PASS][903]) ([i915#15989])
   [902]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-shrfb-draw-render.html
   [903]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-shrfb-draw-render.html

  * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-blt:
    - shard-glk:          NOTRUN -> [SKIP][904] ([i915#17517]) +42 other tests skip
   [904]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-mmap-cpu:
    - shard-dg2:          NOTRUN -> ([SKIP][905], [SKIP][906]) ([i915#15989]) +8 other tests ( 2 skip )
   [905]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-mmap-cpu.html
   [906]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-mmap-cpu.html

  * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-fullscreen:
    - shard-dg1:          NOTRUN -> [SKIP][907] ([i915#15989]) +1 other test skip
   [907]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-fullscreen.html

  * igt@kms_frontbuffer_tracking@fbchdr-1p-shrfb-fliptrack-mmap-gtt:
    - shard-mtlp:         NOTRUN -> [SKIP][908] ([i915#15990]) +3 other tests skip
   [908]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_frontbuffer_tracking@fbchdr-1p-shrfb-fliptrack-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-indfb-pgflip-blt:
    - shard-mtlp:         NOTRUN -> [SKIP][909] ([i915#15991] / [i915#17428]) +8 other tests skip
   [909]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-indfb-pgflip-blt.html

  * igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-pri-indfb-draw-blt:
    - shard-mtlp:         NOTRUN -> ([SKIP][910], [SKIP][911]) ([i915#15991] / [i915#17428]) +12 other tests ( 2 skip )
   [910]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-pri-indfb-draw-blt.html
   [911]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-pri-indfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-spr-indfb-move:
    - shard-glk:          NOTRUN -> ([SKIP][912], [SKIP][913]) ([i915#17517]) +33 other tests ( 2 skip )
   [912]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-spr-indfb-move.html
   [913]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-spr-indfb-move.html

  * igt@kms_frontbuffer_tracking@fbchdr-2p-scndscrn-pri-indfb-draw-mmap-gtt:
    - shard-glk:          [PASS][914] -> ([SKIP][915], [PASS][916]) ([i915#17517]) +1 other test ( 1 pass, 1 skip )
   [914]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk8/igt@kms_frontbuffer_tracking@fbchdr-2p-scndscrn-pri-indfb-draw-mmap-gtt.html
   [915]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@fbchdr-2p-scndscrn-pri-indfb-draw-mmap-gtt.html
   [916]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_frontbuffer_tracking@fbchdr-2p-scndscrn-pri-indfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@fbchdr-indfb-scaledprimary:
    - shard-dg1:          NOTRUN -> ([SKIP][917], [SKIP][918]) ([i915#15989]) +16 other tests ( 2 skip )
   [917]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_frontbuffer_tracking@fbchdr-indfb-scaledprimary.html
   [918]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_frontbuffer_tracking@fbchdr-indfb-scaledprimary.html

  * igt@kms_frontbuffer_tracking@fbchdr-rgb565-draw-blt:
    - shard-dg2:          NOTRUN -> ([PASS][919], [SKIP][920]) ([i915#15989]) +2 other tests ( 1 pass, 1 skip )
   [919]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_frontbuffer_tracking@fbchdr-rgb565-draw-blt.html
   [920]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_tracking@fbchdr-rgb565-draw-blt.html

  * igt@kms_frontbuffer_tracking@fbchdr-tiling-4:
    - shard-tglu:         NOTRUN -> [SKIP][921] ([i915#5439])
   [921]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_frontbuffer_tracking@fbchdr-tiling-4.html

  * igt@kms_frontbuffer_tracking@fbchdr-tiling-y:
    - shard-dg2:          NOTRUN -> [SKIP][922] ([i915#10055])
   [922]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@fbchdr-tiling-y.html

  * igt@kms_frontbuffer_tracking@fbcpsr-1p-offscreen-pri-shrfb-draw-blt:
    - shard-dg2:          NOTRUN -> ([SKIP][923], [SKIP][924]) ([i915#15102]) +35 other tests ( 2 skip )
   [923]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_frontbuffer_tracking@fbcpsr-1p-offscreen-pri-shrfb-draw-blt.html
   [924]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_frontbuffer_tracking@fbcpsr-1p-offscreen-pri-shrfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw-mmap-gtt:
    - shard-rkl:          NOTRUN -> [SKIP][925] ([i915#14544] / [i915#15102])
   [925]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-pri-shrfb-draw-mmap-wc:
    - shard-dg1:          NOTRUN -> [SKIP][926] ([i915#15990] / [i915#8708]) +6 other tests skip
   [926]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-pri-shrfb-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-pri-indfb-draw-blt:
    - shard-glk10:        NOTRUN -> [SKIP][927] ([i915#17482]) +100 other tests skip
   [927]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-pri-indfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-cur-indfb-draw-mmap-wc:
    - shard-rkl:          NOTRUN -> [SKIP][928] ([i915#17428] / [i915#1825])
   [928]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-cur-indfb-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-cur-indfb-onoff:
    - shard-mtlp:         NOTRUN -> [SKIP][929] ([i915#15991] / [i915#17428] / [i915#1825]) +3 other tests skip
   [929]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-cur-indfb-onoff.html

  * igt@kms_frontbuffer_tracking@fbcpsr-rgb565-draw-mmap-wc:
    - shard-dg1:          NOTRUN -> ([SKIP][930], [SKIP][931]) ([i915#15990] / [i915#8708]) +23 other tests ( 2 skip )
   [930]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_frontbuffer_tracking@fbcpsr-rgb565-draw-mmap-wc.html
   [931]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_frontbuffer_tracking@fbcpsr-rgb565-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@fbcpsr-tiling-4:
    - shard-glk10:        NOTRUN -> [SKIP][932] ([i915#17559])
   [932]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.html
    - shard-tglu:         NOTRUN -> ([SKIP][933], [SKIP][934]) ([i915#5439])
   [933]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.html
   [934]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-indfb-pgflip-blt:
    - shard-tglu:         NOTRUN -> ([SKIP][935], [SKIP][936]) ([i915#15102]) +28 other tests ( 2 skip )
   [935]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-indfb-pgflip-blt.html
   [936]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-indfb-pgflip-blt.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-shrfb-plflip-blt:
    - shard-dg1:          NOTRUN -> [SKIP][937] ([i915#15102]) +10 other tests skip
   [937]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-shrfb-plflip-blt.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-spr-indfb-draw-blt:
    - shard-rkl:          NOTRUN -> ([SKIP][938], [SKIP][939]) ([i915#15102]) +19 other tests ( 2 skip )
   [938]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-spr-indfb-draw-blt.html
   [939]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-spr-indfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-rte:
    - shard-rkl:          NOTRUN -> ([SKIP][940], [SKIP][941]) ([i915#14544] / [i915#15102]) +6 other tests ( 2 skip )
   [940]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-rte.html
   [941]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-rte.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-cur-indfb-draw-mmap-gtt:
    - shard-dg1:          NOTRUN -> [SKIP][942] ([i915#15990]) +14 other tests skip
   [942]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-cur-indfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-4:
    - shard-glk:          NOTRUN -> ([SKIP][943], [SKIP][944]) ([i915#17559])
   [943]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-4.html
   [944]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-4.html
    - shard-dg1:          NOTRUN -> ([SKIP][945], [SKIP][946]) ([i915#5439])
   [945]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-4.html
   [946]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-4.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-y:
    - shard-dg1:          NOTRUN -> ([SKIP][947], [SKIP][948]) ([i915#15102]) +43 other tests ( 2 skip )
   [947]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-y.html
   [948]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-y.html
    - shard-dg2:          NOTRUN -> ([SKIP][949], [SKIP][950]) ([i915#10055])
   [949]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-y.html
   [950]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-y.html

  * igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-pwrite:
    - shard-rkl:          [PASS][951] -> ([SKIP][952], [SKIP][953]) ([i915#15989]) +2 other tests ( 2 skip )
   [951]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-pwrite.html
   [952]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-pwrite.html
   [953]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-pwrite.html

  * igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-render:
    - shard-dg2:          [PASS][954] -> [SKIP][955] ([i915#15989])
   [954]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-11/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-render.html
   [955]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-render.html

  * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-cur-indfb-draw-blt:
    - shard-rkl:          NOTRUN -> [SKIP][956] ([i915#15989]) +4 other tests skip
   [956]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-cur-indfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-blt:
    - shard-tglu:         NOTRUN -> ([SKIP][957], [SKIP][958]) ([i915#15989]) +12 other tests ( 2 skip )
   [957]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-blt.html
   [958]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-gtt:
    - shard-glk:          [PASS][959] -> ([SKIP][960], [SKIP][961]) ([i915#17517]) +3 other tests ( 2 skip )
   [959]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk8/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-gtt.html
   [960]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-gtt.html
   [961]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-blt:
    - shard-glk:          [PASS][962] -> [SKIP][963] ([i915#17517]) +2 other tests skip
   [962]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk8/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-blt.html
   [963]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-blt.html
    - shard-rkl:          [PASS][964] -> ([SKIP][965], [PASS][966]) ([i915#15989]) +2 other tests ( 1 pass, 1 skip )
   [964]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-blt.html
   [965]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-blt.html
   [966]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-mmap-wc:
    - shard-dg2:          NOTRUN -> ([SKIP][967], [SKIP][968]) ([i915#15990]) +31 other tests ( 2 skip )
   [967]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-mmap-wc.html
   [968]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-pwrite:
    - shard-dg2:          NOTRUN -> [SKIP][969] ([i915#15989]) +2 other tests skip
   [969]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-pwrite.html

  * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-render:
    - shard-dg2:          [PASS][970] -> ([SKIP][971], [SKIP][972]) ([i915#15989]) +3 other tests ( 2 skip )
   [970]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-11/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-render.html
   [971]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-render.html
   [972]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-render.html

  * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-shrfb-pgflip-blt:
    - shard-mtlp:         NOTRUN -> [SKIP][973] ([i915#15989]) +4 other tests skip
   [973]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-shrfb-pgflip-blt.html

  * igt@kms_frontbuffer_tracking@hdr-2p-primscrn-cur-indfb-draw-mmap-gtt:
    - shard-tglu:         NOTRUN -> ([SKIP][974], [SKIP][975]) ([i915#17428]) +80 other tests ( 2 skip )
   [974]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_frontbuffer_tracking@hdr-2p-primscrn-cur-indfb-draw-mmap-gtt.html
   [975]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_frontbuffer_tracking@hdr-2p-primscrn-cur-indfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-cur-indfb-move:
    - shard-rkl:          NOTRUN -> [SKIP][976] ([i915#14544] / [i915#17428]) +1 other test skip
   [976]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-cur-indfb-move.html

  * igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-pri-shrfb-draw-mmap-gtt:
    - shard-glk:          NOTRUN -> ([SKIP][977], [PASS][978]) ([i915#17517]) +15 other tests ( 1 pass, 1 skip )
   [977]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-pri-shrfb-draw-mmap-gtt.html
   [978]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-pri-shrfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-mmap-wc:
    - shard-dg2:          NOTRUN -> [SKIP][979] ([i915#15990]) +13 other tests skip
   [979]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-mmap-wc.html
    - shard-rkl:          NOTRUN -> ([SKIP][980], [SKIP][981]) ([i915#15989]) +13 other tests ( 2 skip )
   [980]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-mmap-wc.html
   [981]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@hdr-suspend:
    - shard-glk10:        NOTRUN -> [INCOMPLETE][982] ([i915#13356] / [i915#16056] / [i915#16593])
   [982]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_frontbuffer_tracking@hdr-suspend.html

  * igt@kms_frontbuffer_tracking@psr-1p-offscreen-pri-shrfb-draw-blt:
    - shard-tglu:         NOTRUN -> [SKIP][983] ([i915#15102]) +20 other tests skip
   [983]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_frontbuffer_tracking@psr-1p-offscreen-pri-shrfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@psr-1p-primscrn-cur-indfb-move:
    - shard-rkl:          NOTRUN -> [SKIP][984] ([i915#15102]) +14 other tests skip
   [984]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_frontbuffer_tracking@psr-1p-primscrn-cur-indfb-move.html

  * igt@kms_frontbuffer_tracking@psr-1p-primscrn-pri-indfb-draw-mmap-cpu:
    - shard-glk:          NOTRUN -> [SKIP][985] ([i915#17482]) +102 other tests skip
   [985]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_frontbuffer_tracking@psr-1p-primscrn-pri-indfb-draw-mmap-cpu.html

  * igt@kms_frontbuffer_tracking@psr-2p-primscrn-cur-indfb-onoff:
    - shard-glk11:        NOTRUN -> [SKIP][986] ([i915#17482]) +42 other tests skip
   [986]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_frontbuffer_tracking@psr-2p-primscrn-cur-indfb-onoff.html

  * igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt:
    - shard-dg2:          NOTRUN -> [SKIP][987] ([i915#15990] / [i915#8708]) +3 other tests skip
   [987]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-render:
    - shard-dg2:          NOTRUN -> ([SKIP][988], [SKIP][989]) ([i915#15991] / [i915#5354]) +39 other tests ( 2 skip )
   [988]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-render.html
   [989]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-render.html

  * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-spr-indfb-draw-mmap-cpu:
    - shard-glk:          NOTRUN -> ([SKIP][990], [SKIP][991]) ([i915#17482]) +110 other tests ( 2 skip )
   [990]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-spr-indfb-draw-mmap-cpu.html
   [991]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-spr-indfb-draw-mmap-cpu.html

  * igt@kms_frontbuffer_tracking@psrhdr-1p-offscreen-pri-indfb-draw-pwrite:
    - shard-mtlp:         NOTRUN -> ([SKIP][992], [SKIP][993]) ([i915#15989]) +8 other tests ( 2 skip )
   [992]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_frontbuffer_tracking@psrhdr-1p-offscreen-pri-indfb-draw-pwrite.html
   [993]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_frontbuffer_tracking@psrhdr-1p-offscreen-pri-indfb-draw-pwrite.html

  * igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-cur-indfb-draw-mmap-wc:
    - shard-dg1:          NOTRUN -> ([SKIP][994], [SKIP][995]) ([i915#15990]) +28 other tests ( 2 skip )
   [994]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-cur-indfb-draw-mmap-wc.html
   [995]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-cur-indfb-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@psrhdr-2p-pri-indfb-multidraw:
    - shard-dg2:          NOTRUN -> ([SKIP][996], [SKIP][997]) ([i915#15991]) +43 other tests ( 2 skip )
   [996]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_tracking@psrhdr-2p-pri-indfb-multidraw.html
   [997]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@psrhdr-2p-pri-indfb-multidraw.html

  * igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-cur-indfb-draw-blt:
    - shard-dg1:          NOTRUN -> ([SKIP][998], [SKIP][999]) ([i915#17428]) +90 other tests ( 2 skip )
   [998]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-cur-indfb-draw-blt.html
   [999]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-cur-indfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-pri-indfb-draw-mmap-gtt:
    - shard-mtlp:         NOTRUN -> ([SKIP][1000], [SKIP][1001]) ([i915#15990]) +6 other tests ( 2 skip )
   [1000]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-pri-indfb-draw-mmap-gtt.html
   [1001]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-pri-indfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-pri-shrfb-draw-blt:
    - shard-tglu:         NOTRUN -> [SKIP][1002] ([i915#17428]) +32 other tests skip
   [1002]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-pri-shrfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-pri-shrfb-draw-blt:
    - shard-dg2:          NOTRUN -> [SKIP][1003] ([i915#15991]) +17 other tests skip
   [1003]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-pri-shrfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-pri-shrfb-draw-render:
    - shard-rkl:          NOTRUN -> ([SKIP][1004], [SKIP][1005]) ([i915#14544] / [i915#17428]) +7 other tests ( 2 skip )
   [1004]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-pri-shrfb-draw-render.html
   [1005]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-pri-shrfb-draw-render.html

  * igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-spr-indfb-draw-render:
    - shard-rkl:          NOTRUN -> [SKIP][1006] ([i915#17428]) +23 other tests skip
   [1006]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-spr-indfb-draw-render.html

  * igt@kms_frontbuffer_tracking@psrhdr-slowdraw:
    - shard-dg2:          NOTRUN -> [SKIP][1007] ([i915#15102]) +18 other tests skip
   [1007]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_frontbuffer_tracking@psrhdr-slowdraw.html

  * igt@kms_hdmi_audio_bw@audio-bw-hblank160:
    - shard-dg2:          [PASS][1008] -> ([PASS][1009], [SKIP][1010]) ([i915#17357]) +1 other test ( 1 pass, 1 skip )
   [1008]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-7/igt@kms_hdmi_audio_bw@audio-bw-hblank160.html
   [1009]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_hdmi_audio_bw@audio-bw-hblank160.html
   [1010]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_hdmi_audio_bw@audio-bw-hblank160.html

  * igt@kms_hdmi_audio_bw@audio-bw-hblank80:
    - shard-tglu:         [PASS][1011] -> [FAIL][1012] ([i915#17104])
   [1011]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-2/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html
   [1012]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html

  * igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery:
    - shard-tglu:         NOTRUN -> ([FAIL][1013], [FAIL][1014]) ([i915#17101] / [i915#17108] / [i915#17188])
   [1013]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.html
   [1014]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.html
    - shard-glk11:        NOTRUN -> [FAIL][1015] ([i915#17101] / [i915#17108])
   [1015]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.html

  * igt@kms_hdr@bpc-switch:
    - shard-glk:          NOTRUN -> ([SKIP][1016], [SKIP][1017]) ([i915#17498]) +1 other test ( 2 skip )
   [1016]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_hdr@bpc-switch.html
   [1017]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_hdr@bpc-switch.html

  * igt@kms_hdr@bpc-switch-dpms:
    - shard-rkl:          [PASS][1018] -> ([SKIP][1019], [SKIP][1020]) ([i915#16644] / [i915#3555] / [i915#8228])
   [1018]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_hdr@bpc-switch-dpms.html
   [1019]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_hdr@bpc-switch-dpms.html
   [1020]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_hdr@bpc-switch-dpms.html

  * igt@kms_hdr@invalid-metadata-sizes:
    - shard-dg2:          NOTRUN -> [SKIP][1021] ([i915#16518] / [i915#3555] / [i915#8228]) +1 other test skip
   [1021]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_hdr@invalid-metadata-sizes.html

  * igt@kms_hdr@static-toggle:
    - shard-tglu:         NOTRUN -> ([SKIP][1022], [SKIP][1023]) ([i915#3555] / [i915#8228]) +1 other test ( 2 skip )
   [1022]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_hdr@static-toggle.html
   [1023]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_hdr@static-toggle.html

  * igt@kms_hdr@static-toggle-dpms:
    - shard-glk10:        NOTRUN -> [SKIP][1024] ([i915#17498]) +1 other test skip
   [1024]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_hdr@static-toggle-dpms.html
    - shard-glk:          NOTRUN -> [SKIP][1025] ([i915#17498]) +1 other test skip
   [1025]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_hdr@static-toggle-dpms.html

  * igt@kms_hdr@static-toggle-suspend:
    - shard-dg2:          NOTRUN -> ([SKIP][1026], [SKIP][1027]) ([i915#16518] / [i915#3555] / [i915#8228]) +1 other test ( 2 skip )
   [1026]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_hdr@static-toggle-suspend.html
   [1027]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_hdr@static-toggle-suspend.html
    - shard-rkl:          NOTRUN -> ([INCOMPLETE][1028], [SKIP][1029]) ([i915#15436] / [i915#16644] / [i915#3555] / [i915#8228])
   [1028]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_hdr@static-toggle-suspend.html
   [1029]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_hdr@static-toggle-suspend.html
    - shard-dg1:          NOTRUN -> ([SKIP][1030], [SKIP][1031]) ([i915#3555] / [i915#8228]) +4 other tests ( 2 skip )
   [1030]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_hdr@static-toggle-suspend.html
   [1031]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_hdr@static-toggle-suspend.html
    - shard-glk11:        NOTRUN -> [SKIP][1032] ([i915#17498])
   [1032]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_hdr@static-toggle-suspend.html

  * igt@kms_hdr@static-toggle-suspend@pipe-a-hdmi-a-2-xrgb2101010:
    - shard-rkl:          NOTRUN -> [INCOMPLETE][1033] ([i915#15436])
   [1033]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_hdr@static-toggle-suspend@pipe-a-hdmi-a-2-xrgb2101010.html

  * igt@kms_joiner@basic-max-non-joiner:
    - shard-glk:          NOTRUN -> [SKIP][1034] ([i915#17575])
   [1034]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_joiner@basic-max-non-joiner.html

  * igt@kms_joiner@basic-ultra-joiner:
    - shard-glk:          NOTRUN -> [SKIP][1035] ([i915#17567])
   [1035]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_joiner@basic-ultra-joiner.html
    - shard-glk10:        NOTRUN -> [SKIP][1036] ([i915#17567])
   [1036]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_joiner@basic-ultra-joiner.html

  * igt@kms_joiner@invalid-modeset-big-joiner:
    - shard-mtlp:         NOTRUN -> [SKIP][1037] ([i915#15460])
   [1037]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_joiner@invalid-modeset-big-joiner.html
    - shard-glk10:        NOTRUN -> [SKIP][1038] ([i915#17512])
   [1038]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_joiner@invalid-modeset-big-joiner.html

  * igt@kms_joiner@invalid-modeset-ultra-joiner:
    - shard-tglu:         NOTRUN -> ([SKIP][1039], [SKIP][1040]) ([i915#15458]) +1 other test ( 2 skip )
   [1039]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_joiner@invalid-modeset-ultra-joiner.html
   [1040]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_joiner@invalid-modeset-ultra-joiner.html
    - shard-dg2:          NOTRUN -> ([SKIP][1041], [SKIP][1042]) ([i915#15458])
   [1041]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_joiner@invalid-modeset-ultra-joiner.html
   [1042]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_joiner@invalid-modeset-ultra-joiner.html
    - shard-dg1:          NOTRUN -> [SKIP][1043] ([i915#15458])
   [1043]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_joiner@invalid-modeset-ultra-joiner.html

  * igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner:
    - shard-dg2:          NOTRUN -> ([SKIP][1044], [SKIP][1045]) ([i915#15638] / [i915#15722])
   [1044]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner.html
   [1045]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner.html
    - shard-dg1:          NOTRUN -> ([SKIP][1046], [SKIP][1047]) ([i915#15638] / [i915#15722])
   [1046]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner.html
   [1047]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner.html
    - shard-glk10:        NOTRUN -> [SKIP][1048] ([i915#17617])
   [1048]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner.html

  * igt@kms_mst@mst-suspend-read-crc:
    - shard-mtlp:         NOTRUN -> ([SKIP][1049], [SKIP][1050]) ([i915#16451])
   [1049]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_mst@mst-suspend-read-crc.html
   [1050]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@kms_mst@mst-suspend-read-crc.html
    - shard-glk:          NOTRUN -> ([SKIP][1051], [SKIP][1052]) ([i915#17579])
   [1051]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_mst@mst-suspend-read-crc.html
   [1052]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_mst@mst-suspend-read-crc.html
    - shard-dg2:          NOTRUN -> ([SKIP][1053], [SKIP][1054]) ([i915#16451])
   [1053]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_mst@mst-suspend-read-crc.html
   [1054]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_mst@mst-suspend-read-crc.html
    - shard-rkl:          NOTRUN -> ([SKIP][1055], [SKIP][1056]) ([i915#14544] / [i915#16451])
   [1055]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_mst@mst-suspend-read-crc.html
   [1056]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_mst@mst-suspend-read-crc.html
    - shard-dg1:          NOTRUN -> ([SKIP][1057], [SKIP][1058]) ([i915#16451])
   [1057]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_mst@mst-suspend-read-crc.html
   [1058]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_mst@mst-suspend-read-crc.html
    - shard-tglu:         NOTRUN -> ([SKIP][1059], [SKIP][1060]) ([i915#16451])
   [1059]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_mst@mst-suspend-read-crc.html
   [1060]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_mst@mst-suspend-read-crc.html

  * igt@kms_multipipe_modeset@basic-max-pipe-crc-check:
    - shard-glk10:        NOTRUN -> [SKIP][1061] ([i915#17701])
   [1061]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_multipipe_modeset@basic-max-pipe-crc-check.html
    - shard-glk:          NOTRUN -> [SKIP][1062] ([i915#17701])
   [1062]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_multipipe_modeset@basic-max-pipe-crc-check.html

  * igt@kms_panel_fitting@legacy:
    - shard-tglu:         NOTRUN -> [SKIP][1063] ([i915#6301])
   [1063]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_panel_fitting@legacy.html

  * igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes:
    - shard-dg1:          NOTRUN -> ([SKIP][1064], [SKIP][1065]) ([i915#17455]) +5 other tests ( 2 skip )
   [1064]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes.html
   [1065]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes.html
    - shard-glk10:        NOTRUN -> [SKIP][1066] ([i915#17540])
   [1066]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes.html
    - shard-glk:          NOTRUN -> [SKIP][1067] ([i915#17540])
   [1067]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes.html

  * igt@kms_pipe_b_c_ivb@pipe-b-dpms-off-modeset-pipe-c:
    - shard-glk:          NOTRUN -> ([SKIP][1068], [SKIP][1069]) ([i915#17540])
   [1068]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_pipe_b_c_ivb@pipe-b-dpms-off-modeset-pipe-c.html
   [1069]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_pipe_b_c_ivb@pipe-b-dpms-off-modeset-pipe-c.html

  * igt@kms_pipe_stress@stress-xrgb8888-yftiled:
    - shard-tglu:         NOTRUN -> ([SKIP][1070], [SKIP][1071]) ([i915#14712])
   [1070]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_pipe_stress@stress-xrgb8888-yftiled.html
   [1071]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_pipe_stress@stress-xrgb8888-yftiled.html

  * igt@kms_pipe_stress@stress-xrgb8888-ytiled:
    - shard-mtlp:         NOTRUN -> ([SKIP][1072], [SKIP][1073]) ([i915#13705])
   [1072]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_pipe_stress@stress-xrgb8888-ytiled.html
   [1073]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_pipe_stress@stress-xrgb8888-ytiled.html

  * igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier:
    - shard-glk10:        NOTRUN -> [SKIP][1074] ([i915#17479]) +6 other tests skip
   [1074]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier.html
    - shard-dg1:          NOTRUN -> ([SKIP][1075], [SKIP][1076]) ([i915#15709]) +2 other tests ( 2 skip )
   [1075]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier.html
   [1076]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier.html

  * igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier-source-clamping:
    - shard-mtlp:         NOTRUN -> [SKIP][1077] ([i915#15709])
   [1077]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier-source-clamping.html

  * igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier-source-clamping:
    - shard-mtlp:         NOTRUN -> ([SKIP][1078], [SKIP][1079]) ([i915#15709]) +1 other test ( 2 skip )
   [1078]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier-source-clamping.html
   [1079]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier-source-clamping.html

  * igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier:
    - shard-glk11:        NOTRUN -> [SKIP][1080] ([i915#17479]) +1 other test skip
   [1080]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier.html

  * igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier@pipe-a-plane-5:
    - shard-dg2:          NOTRUN -> [SKIP][1081] ([i915#16386]) +1 other test skip
   [1081]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier@pipe-a-plane-5.html

  * igt@kms_plane@pixel-format-4-tiled-mtl-mc-ccs-modifier-source-clamping:
    - shard-rkl:          NOTRUN -> ([SKIP][1082], [SKIP][1083]) ([i915#15709])
   [1082]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_plane@pixel-format-4-tiled-mtl-mc-ccs-modifier-source-clamping.html
   [1083]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane@pixel-format-4-tiled-mtl-mc-ccs-modifier-source-clamping.html

  * igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-modifier:
    - shard-tglu:         NOTRUN -> [SKIP][1084] ([i915#15709]) +3 other tests skip
   [1084]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-modifier.html

  * igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-4:
    - shard-glk:          NOTRUN -> ([SKIP][1085], [SKIP][1086]) ([i915#17494]) +1 other test ( 2 skip )
   [1085]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-4.html
   [1086]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-4.html

  * igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-5:
    - shard-dg2:          NOTRUN -> ([SKIP][1087], [SKIP][1088]) ([i915#16386]) +1 other test ( 2 skip )
   [1087]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-5.html
   [1088]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-5.html

  * igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-7:
    - shard-dg1:          NOTRUN -> [SKIP][1089] ([i915#16386]) +1 other test skip
   [1089]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-7.html

  * igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier:
    - shard-dg2:          NOTRUN -> ([SKIP][1090], [SKIP][1091]) ([i915#15709])
   [1090]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier.html
   [1091]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier.html

  * igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-cc-modifier-source-clamping:
    - shard-glk:          NOTRUN -> [SKIP][1092] ([i915#17479]) +4 other tests skip
   [1092]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-cc-modifier-source-clamping.html

  * igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-modifier-source-clamping:
    - shard-glk:          NOTRUN -> ([SKIP][1093], [SKIP][1094]) ([i915#17479]) +1 other test ( 2 skip )
   [1093]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-modifier-source-clamping.html
   [1094]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-modifier-source-clamping.html
    - shard-dg2:          NOTRUN -> [SKIP][1095] ([i915#15709]) +2 other tests skip
   [1095]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-modifier-source-clamping.html

  * igt@kms_plane@pixel-format-yf-tiled-modifier-source-clamping:
    - shard-tglu:         NOTRUN -> ([SKIP][1096], [SKIP][1097]) ([i915#15709]) +2 other tests ( 2 skip )
   [1096]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_plane@pixel-format-yf-tiled-modifier-source-clamping.html
   [1097]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_plane@pixel-format-yf-tiled-modifier-source-clamping.html

  * igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y:
    - shard-glk:          NOTRUN -> ([SKIP][1098], [SKIP][1099]) ([i915#17700])
   [1098]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y.html
   [1099]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y.html
    - shard-dg2:          NOTRUN -> ([SKIP][1100], [SKIP][1101]) ([i915#16112])
   [1100]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y.html
   [1101]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y.html
    - shard-dg1:          NOTRUN -> ([SKIP][1102], [SKIP][1103]) ([i915#16112])
   [1102]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y.html
   [1103]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y.html

  * igt@kms_plane@plane-panning-bottom-right-suspend:
    - shard-dg1:          NOTRUN -> ([ABORT][1104], [ABORT][1105]) ([i915#17844]) +4 other tests ( 2 abort )
   [1104]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_plane@plane-panning-bottom-right-suspend.html
   [1105]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_plane@plane-panning-bottom-right-suspend.html

  * igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a:
    - shard-dg2:          NOTRUN -> ([ABORT][1106], [ABORT][1107]) ([i915#17844]) +6 other tests ( 2 abort )
   [1106]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a.html
   [1107]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a.html
    - shard-rkl:          [PASS][1108] -> ([INCOMPLETE][1109], [INCOMPLETE][1110]) ([i915#14412]) +1 other test ( 2 incomplete )
   [1108]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-4/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a.html
   [1109]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a.html
   [1110]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a.html

  * igt@kms_plane@plane-panning-bottom-right-suspend@pipe-b:
    - shard-glk:          NOTRUN -> ([INCOMPLETE][1111], [INCOMPLETE][1112]) ([i915#13026] / [i915#13356])
   [1111]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-b.html
   [1112]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-b.html

  * igt@kms_plane_alpha_blend@constant-alpha-max:
    - shard-glk:          NOTRUN -> ([FAIL][1113], [FAIL][1114]) ([i915#10647] / [i915#12169])
   [1113]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane_alpha_blend@constant-alpha-max.html
   [1114]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_plane_alpha_blend@constant-alpha-max.html

  * igt@kms_plane_alpha_blend@constant-alpha-max@pipe-c-hdmi-a-1:
    - shard-glk:          NOTRUN -> ([FAIL][1115], [FAIL][1116]) ([i915#10647]) +1 other test ( 2 fail )
   [1115]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane_alpha_blend@constant-alpha-max@pipe-c-hdmi-a-1.html
   [1116]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_plane_alpha_blend@constant-alpha-max@pipe-c-hdmi-a-1.html

  * igt@kms_plane_lowres@tiling-4:
    - shard-glk:          NOTRUN -> [SKIP][1117] ([i915#17509])
   [1117]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_plane_lowres@tiling-4.html
    - shard-glk10:        NOTRUN -> [SKIP][1118] ([i915#17509])
   [1118]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane_lowres@tiling-4.html

  * igt@kms_plane_lowres@tiling-y:
    - shard-dg2:          NOTRUN -> ([SKIP][1119], [SKIP][1120]) ([i915#8821])
   [1119]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_plane_lowres@tiling-y.html
   [1120]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_plane_lowres@tiling-y.html

  * igt@kms_plane_lowres@tiling-yf:
    - shard-dg2:          NOTRUN -> ([SKIP][1121], [SKIP][1122]) ([i915#3555] / [i915#8821])
   [1121]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane_lowres@tiling-yf.html
   [1122]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_plane_lowres@tiling-yf.html
    - shard-rkl:          NOTRUN -> ([SKIP][1123], [SKIP][1124]) ([i915#14544] / [i915#3555]) +1 other test ( 2 skip )
   [1123]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_plane_lowres@tiling-yf.html
   [1124]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane_lowres@tiling-yf.html
    - shard-tglu:         NOTRUN -> ([SKIP][1125], [SKIP][1126]) ([i915#3555]) +2 other tests ( 2 skip )
   [1125]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_plane_lowres@tiling-yf.html
   [1126]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_plane_lowres@tiling-yf.html
    - shard-mtlp:         NOTRUN -> ([SKIP][1127], [SKIP][1128]) ([i915#3555] / [i915#8821])
   [1127]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_plane_lowres@tiling-yf.html
   [1128]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_plane_lowres@tiling-yf.html

  * igt@kms_plane_multiple@2x-tiling-x:
    - shard-dg2:          NOTRUN -> [SKIP][1129] ([i915#13958])
   [1129]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_plane_multiple@2x-tiling-x.html
    - shard-rkl:          NOTRUN -> ([SKIP][1130], [SKIP][1131]) ([i915#13958])
   [1130]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_plane_multiple@2x-tiling-x.html
   [1131]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane_multiple@2x-tiling-x.html
    - shard-dg1:          NOTRUN -> ([SKIP][1132], [SKIP][1133]) ([i915#13958])
   [1132]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_plane_multiple@2x-tiling-x.html
   [1133]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_plane_multiple@2x-tiling-x.html

  * igt@kms_plane_multiple@2x-tiling-yf:
    - shard-dg1:          NOTRUN -> [SKIP][1134] ([i915#13958])
   [1134]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_plane_multiple@2x-tiling-yf.html
    - shard-dg2:          NOTRUN -> ([SKIP][1135], [SKIP][1136]) ([i915#13958])
   [1135]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane_multiple@2x-tiling-yf.html
   [1136]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_plane_multiple@2x-tiling-yf.html

  * igt@kms_plane_multiple@tiling-4:
    - shard-glk10:        NOTRUN -> [SKIP][1137] ([i915#17542])
   [1137]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane_multiple@tiling-4.html
    - shard-glk:          NOTRUN -> [SKIP][1138] ([i915#17542])
   [1138]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_plane_multiple@tiling-4.html

  * igt@kms_plane_multiple@tiling-yf:
    - shard-dg1:          NOTRUN -> ([SKIP][1139], [SKIP][1140]) ([i915#14259])
   [1139]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_plane_multiple@tiling-yf.html
   [1140]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_plane_multiple@tiling-yf.html
    - shard-tglu:         NOTRUN -> ([SKIP][1141], [SKIP][1142]) ([i915#14259])
   [1141]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_plane_multiple@tiling-yf.html
   [1142]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_plane_multiple@tiling-yf.html
    - shard-dg2:          NOTRUN -> ([SKIP][1143], [SKIP][1144]) ([i915#14259])
   [1143]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane_multiple@tiling-yf.html
   [1144]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_plane_multiple@tiling-yf.html

  * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-180-x-tiled@pipe-c-hdmi-a-1-xyuv8888:
    - shard-glk11:        NOTRUN -> [SKIP][1145] ([i915#17833]) +17 other tests skip
   [1145]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-180-x-tiled@pipe-c-hdmi-a-1-xyuv8888.html

  * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-yuyv:
    - shard-glk:          NOTRUN -> ([SKIP][1146], [SKIP][1147]) ([i915#17833]) +35 other tests ( 2 skip )
   [1146]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-yuyv.html
   [1147]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-yuyv.html

  * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-2-y210:
    - shard-rkl:          NOTRUN -> [SKIP][1148] ([i915#17843]) +26 other tests skip
   [1148]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-2-y210.html

  * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-1-xv36:
    - shard-tglu:         NOTRUN -> ([SKIP][1149], [SKIP][1150]) ([i915#17843]) +11 other tests ( 2 skip )
   [1149]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-1-xv36.html
   [1150]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-1-xv36.html

  * igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled:
    - shard-dg2:          NOTRUN -> ([SKIP][1151], [SKIP][1152]) ([i915#17832]) +1 other test ( 2 skip )
   [1151]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled.html
   [1152]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled.html

  * igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-a-hdmi-a-1-xyuv8888:
    - shard-glk10:        NOTRUN -> [SKIP][1153] ([i915#17833]) +8 other tests skip
   [1153]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-a-hdmi-a-1-xyuv8888.html

  * igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-b-hdmi-a-1-yuyv:
    - shard-glk:          NOTRUN -> [SKIP][1154] ([i915#17833]) +8 other tests skip
   [1154]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-b-hdmi-a-1-yuyv.html

  * igt@kms_plane_scaling@plane-downscale-max-crc-yf-tiled:
    - shard-mtlp:         NOTRUN -> [SKIP][1155] ([i915#17832])
   [1155]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_plane_scaling@plane-downscale-max-crc-yf-tiled.html

  * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-pixel-formats@pipe-b:
    - shard-mtlp:         NOTRUN -> [SKIP][1156] ([i915#15329]) +1 other test skip
   [1156]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-pixel-formats@pipe-b.html

  * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-b:
    - shard-glk:          NOTRUN -> [SKIP][1157] ([i915#17529]) +1 other test skip
   [1157]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-b.html

  * igt@kms_plane_scaling@plane-upscale-max-crc-4-tiled:
    - shard-glk:          NOTRUN -> [SKIP][1158] ([i915#17528]) +2 other tests skip
   [1158]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_plane_scaling@plane-upscale-max-crc-4-tiled.html
    - shard-dg1:          NOTRUN -> [SKIP][1159] ([i915#17832])
   [1159]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_plane_scaling@plane-upscale-max-crc-4-tiled.html
    - shard-glk11:        NOTRUN -> [SKIP][1160] ([i915#17528])
   [1160]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_plane_scaling@plane-upscale-max-crc-4-tiled.html

  * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled:
    - shard-glk:          NOTRUN -> ([SKIP][1161], [SKIP][1162]) ([i915#17528])
   [1161]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled.html
   [1162]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled.html
    - shard-tglu:         NOTRUN -> ([SKIP][1163], [SKIP][1164]) ([i915#17832]) +1 other test ( 2 skip )
   [1163]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled.html
   [1164]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled.html

  * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled@pipe-a-hdmi-a-1-xrgb16161616f:
    - shard-tglu:         NOTRUN -> [SKIP][1165] ([i915#17843]) +11 other tests skip
   [1165]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled@pipe-a-hdmi-a-1-xrgb16161616f.html

  * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-rgb565:
    - shard-glk10:        NOTRUN -> [SKIP][1166] ([i915#17843]) +2 other tests skip
   [1166]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-rgb565.html

  * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled:
    - shard-dg2:          NOTRUN -> [SKIP][1167] ([i915#17832])
   [1167]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled.html

  * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-1-xv36:
    - shard-dg1:          NOTRUN -> [SKIP][1168] ([i915#17843]) +35 other tests skip
   [1168]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-1-xv36.html

  * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-rgb565:
    - shard-glk:          NOTRUN -> ([SKIP][1169], [SKIP][1170]) ([i915#17843]) +5 other tests ( 2 skip )
   [1169]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-rgb565.html
   [1170]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-rgb565.html

  * igt@kms_plane_scaling@plane-upscale-max-crc-yf-tiled:
    - shard-rkl:          NOTRUN -> [SKIP][1171] ([i915#17832])
   [1171]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_plane_scaling@plane-upscale-max-crc-yf-tiled.html

  * igt@kms_pm_backlight@bad-brightness:
    - shard-glk10:        NOTRUN -> [SKIP][1172] ([i915#17462]) +1 other test skip
   [1172]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_pm_backlight@bad-brightness.html

  * igt@kms_pm_backlight@fade:
    - shard-tglu:         NOTRUN -> ([SKIP][1173], [SKIP][1174]) ([i915#12343] / [i915#9812]) +1 other test ( 2 skip )
   [1173]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_pm_backlight@fade.html
   [1174]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_pm_backlight@fade.html

  * igt@kms_pm_backlight@fade-with-dpms:
    - shard-dg1:          NOTRUN -> ([SKIP][1175], [SKIP][1176]) ([i915#12343] / [i915#5354])
   [1175]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_pm_backlight@fade-with-dpms.html
   [1176]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_pm_backlight@fade-with-dpms.html
    - shard-dg2:          NOTRUN -> ([SKIP][1177], [SKIP][1178]) ([i915#12343] / [i915#5354])
   [1177]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_pm_backlight@fade-with-dpms.html
   [1178]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_pm_backlight@fade-with-dpms.html

  * igt@kms_pm_dc@dc5-dpms-suspend-resume:
    - shard-glk:          NOTRUN -> ([INCOMPLETE][1179], [INCOMPLETE][1180]) ([i915#13356] / [i915#16938])
   [1179]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_pm_dc@dc5-dpms-suspend-resume.html
   [1180]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_pm_dc@dc5-dpms-suspend-resume.html
    - shard-mtlp:         [PASS][1181] -> ([ABORT][1182], [PASS][1183]) ([i915#17224])
   [1181]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-1/igt@kms_pm_dc@dc5-dpms-suspend-resume.html
   [1182]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_pm_dc@dc5-dpms-suspend-resume.html
   [1183]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_pm_dc@dc5-dpms-suspend-resume.html

  * igt@kms_pm_dc@dc5-pageflip-negative:
    - shard-glk:          NOTRUN -> ([SKIP][1184], [SKIP][1185]) ([i915#17495]) +1 other test ( 2 skip )
   [1184]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_pm_dc@dc5-pageflip-negative.html
   [1185]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_pm_dc@dc5-pageflip-negative.html

  * igt@kms_pm_dc@dc5-psr:
    - shard-glk:          NOTRUN -> ([SKIP][1186], [SKIP][1187]) ([i915#17564])
   [1186]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_pm_dc@dc5-psr.html
   [1187]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_pm_dc@dc5-psr.html

  * igt@kms_pm_dc@dc5-psr-suspend-resume:
    - shard-dg2:          NOTRUN -> ([SKIP][1188], [SKIP][1189]) ([i915#16914])
   [1188]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_pm_dc@dc5-psr-suspend-resume.html
   [1189]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_pm_dc@dc5-psr-suspend-resume.html
    - shard-dg1:          NOTRUN -> [SKIP][1190] ([i915#16914])
   [1190]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_pm_dc@dc5-psr-suspend-resume.html

  * igt@kms_pm_dc@dc5-retention-flops:
    - shard-glk:          NOTRUN -> ([SKIP][1191], [SKIP][1192]) ([i915#17553])
   [1191]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_pm_dc@dc5-retention-flops.html
   [1192]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_pm_dc@dc5-retention-flops.html

  * igt@kms_pm_dc@dc6-dpms:
    - shard-rkl:          NOTRUN -> ([FAIL][1193], [FAIL][1194]) ([i915#16479])
   [1193]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_pm_dc@dc6-dpms.html
   [1194]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_pm_dc@dc6-dpms.html
    - shard-glk10:        NOTRUN -> [SKIP][1195] ([i915#17703])
   [1195]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_pm_dc@dc6-dpms.html

  * igt@kms_pm_dc@dc9-dpms:
    - shard-glk:          NOTRUN -> ([SKIP][1196], [SKIP][1197]) ([i915#17703])
   [1196]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_pm_dc@dc9-dpms.html
   [1197]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_pm_dc@dc9-dpms.html

  * igt@kms_pm_lpsp@screens-disabled:
    - shard-tglu:         NOTRUN -> [SKIP][1198] ([i915#8430])
   [1198]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_pm_lpsp@screens-disabled.html

  * igt@kms_pm_rpm@dpms-lpsp:
    - shard-dg1:          [PASS][1199] -> ([SKIP][1200], [PASS][1201]) ([i915#15073])
   [1199]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg1-14/igt@kms_pm_rpm@dpms-lpsp.html
   [1200]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_pm_rpm@dpms-lpsp.html
   [1201]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_pm_rpm@dpms-lpsp.html
    - shard-glk:          NOTRUN -> ([SKIP][1202], [SKIP][1203]) ([i915#15073]) +1 other test ( 2 skip )
   [1202]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_pm_rpm@dpms-lpsp.html
   [1203]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_pm_rpm@dpms-lpsp.html

  * igt@kms_pm_rpm@dpms-mode-unset-lpsp:
    - shard-glk11:        NOTRUN -> [SKIP][1204] ([i915#15073])
   [1204]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_pm_rpm@dpms-mode-unset-lpsp.html

  * igt@kms_pm_rpm@modeset-lpsp-stress:
    - shard-dg2:          [PASS][1205] -> ([SKIP][1206], [PASS][1207]) ([i915#15073]) +1 other test ( 1 pass, 1 skip )
   [1205]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-11/igt@kms_pm_rpm@modeset-lpsp-stress.html
   [1206]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_pm_rpm@modeset-lpsp-stress.html
   [1207]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_pm_rpm@modeset-lpsp-stress.html

  * igt@kms_pm_rpm@modeset-non-lpsp:
    - shard-dg1:          NOTRUN -> ([SKIP][1208], [PASS][1209]) ([i915#15073])
   [1208]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_pm_rpm@modeset-non-lpsp.html
   [1209]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_pm_rpm@modeset-non-lpsp.html

  * igt@kms_pm_rpm@modeset-non-lpsp-stress:
    - shard-rkl:          [PASS][1210] -> ([SKIP][1211], [PASS][1212]) ([i915#15073]) +1 other test ( 1 pass, 1 skip )
   [1210]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_pm_rpm@modeset-non-lpsp-stress.html
   [1211]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_pm_rpm@modeset-non-lpsp-stress.html
   [1212]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_pm_rpm@modeset-non-lpsp-stress.html

  * igt@kms_pm_rpm@modeset-pc8-residency-stress:
    - shard-glk:          NOTRUN -> [SKIP][1213] ([i915#17709])
   [1213]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_pm_rpm@modeset-pc8-residency-stress.html
    - shard-glk10:        NOTRUN -> [SKIP][1214] ([i915#17709])
   [1214]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_pm_rpm@modeset-pc8-residency-stress.html

  * igt@kms_pm_rpm@package-g7:
    - shard-tglu:         NOTRUN -> [SKIP][1215] ([i915#15403])
   [1215]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_pm_rpm@package-g7.html
    - shard-mtlp:         NOTRUN -> ([SKIP][1216], [SKIP][1217]) ([i915#15403])
   [1216]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_pm_rpm@package-g7.html
   [1217]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_pm_rpm@package-g7.html
    - shard-dg2:          NOTRUN -> [SKIP][1218] ([i915#15403])
   [1218]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_pm_rpm@package-g7.html
    - shard-rkl:          NOTRUN -> ([SKIP][1219], [SKIP][1220]) ([i915#15403])
   [1219]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_pm_rpm@package-g7.html
   [1220]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_pm_rpm@package-g7.html
    - shard-dg1:          NOTRUN -> ([SKIP][1221], [SKIP][1222]) ([i915#15403])
   [1221]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_pm_rpm@package-g7.html
   [1222]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_pm_rpm@package-g7.html

  * igt@kms_pm_rpm@pc8-residency:
    - shard-glk:          NOTRUN -> ([SKIP][1223], [SKIP][1224]) ([i915#17710])
   [1223]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_pm_rpm@pc8-residency.html
   [1224]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_pm_rpm@pc8-residency.html
    - shard-dg2:          NOTRUN -> [SKIP][1225] ([i915#17434] / [i915#17450])
   [1225]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_pm_rpm@pc8-residency.html
    - shard-dg1:          NOTRUN -> ([SKIP][1226], [SKIP][1227]) ([i915#17434] / [i915#17450])
   [1226]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_pm_rpm@pc8-residency.html
   [1227]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_pm_rpm@pc8-residency.html
    - shard-mtlp:         NOTRUN -> ([SKIP][1228], [SKIP][1229]) ([i915#17450])
   [1228]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_pm_rpm@pc8-residency.html
   [1229]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_pm_rpm@pc8-residency.html

  * igt@kms_pm_rpm@pm-caching:
    - shard-dg1:          NOTRUN -> [SKIP][1230] ([i915#4077]) +3 other tests skip
   [1230]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_pm_rpm@pm-caching.html

  * igt@kms_pm_rpm@system-suspend-idle:
    - shard-rkl:          [PASS][1231] -> ([PASS][1232], [INCOMPLETE][1233]) ([i915#14419])
   [1231]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_pm_rpm@system-suspend-idle.html
   [1232]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_pm_rpm@system-suspend-idle.html
   [1233]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_pm_rpm@system-suspend-idle.html

  * igt@kms_prime@basic-crc-hybrid:
    - shard-dg2:          NOTRUN -> ([SKIP][1234], [SKIP][1235]) ([i915#6524] / [i915#6805]) +2 other tests ( 2 skip )
   [1234]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_prime@basic-crc-hybrid.html
   [1235]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_prime@basic-crc-hybrid.html
    - shard-dg1:          NOTRUN -> [SKIP][1236] ([i915#6524]) +1 other test skip
   [1236]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_prime@basic-crc-hybrid.html
    - shard-glk:          NOTRUN -> ([SKIP][1237], [SKIP][1238]) ([i915#17569])
   [1237]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_prime@basic-crc-hybrid.html
   [1238]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_prime@basic-crc-hybrid.html

  * igt@kms_prime@basic-modeset-hybrid:
    - shard-rkl:          NOTRUN -> ([SKIP][1239], [SKIP][1240]) ([i915#6524])
   [1239]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_prime@basic-modeset-hybrid.html
   [1240]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_prime@basic-modeset-hybrid.html
    - shard-dg1:          NOTRUN -> ([SKIP][1241], [SKIP][1242]) ([i915#6524])
   [1241]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_prime@basic-modeset-hybrid.html
   [1242]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_prime@basic-modeset-hybrid.html
    - shard-tglu:         NOTRUN -> ([SKIP][1243], [SKIP][1244]) ([i915#6524])
   [1243]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_prime@basic-modeset-hybrid.html
   [1244]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_prime@basic-modeset-hybrid.html

  * igt@kms_properties@colorop-properties-atomic:
    - shard-glk:          NOTRUN -> ([SKIP][1245], [SKIP][1246]) ([i915#17481])
   [1245]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_properties@colorop-properties-atomic.html
   [1246]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_properties@colorop-properties-atomic.html

  * igt@kms_psr2_sf@fbc-pr-cursor-plane-move-continuous-exceed-fully-sf:
    - shard-tglu:         NOTRUN -> [SKIP][1247] ([i915#11520]) +2 other tests skip
   [1247]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_psr2_sf@fbc-pr-cursor-plane-move-continuous-exceed-fully-sf.html

  * igt@kms_psr2_sf@fbc-pr-cursor-plane-move-continuous-exceed-sf:
    - shard-glk10:        NOTRUN -> [SKIP][1248] ([i915#11520]) +8 other tests skip
   [1248]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr2_sf@fbc-pr-cursor-plane-move-continuous-exceed-sf.html
    - shard-dg1:          NOTRUN -> [SKIP][1249] ([i915#11520]) +2 other tests skip
   [1249]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_psr2_sf@fbc-pr-cursor-plane-move-continuous-exceed-sf.html

  * igt@kms_psr2_sf@fbc-pr-cursor-plane-update-sf:
    - shard-mtlp:         NOTRUN -> [SKIP][1250] ([i915#12316])
   [1250]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_psr2_sf@fbc-pr-cursor-plane-update-sf.html

  * igt@kms_psr2_sf@fbc-pr-overlay-plane-move-continuous-exceed-sf:
    - shard-glk:          NOTRUN -> [SKIP][1251] ([i915#11520]) +9 other tests skip
   [1251]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_psr2_sf@fbc-pr-overlay-plane-move-continuous-exceed-sf.html

  * igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-exceed-sf:
    - shard-dg2:          NOTRUN -> ([SKIP][1252], [SKIP][1253]) ([i915#11520]) +11 other tests ( 2 skip )
   [1252]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-exceed-sf.html
   [1253]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-exceed-sf.html

  * igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-sf:
    - shard-rkl:          NOTRUN -> ([SKIP][1254], [SKIP][1255]) ([i915#11520]) +5 other tests ( 2 skip )
   [1254]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-sf.html
   [1255]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-sf.html

  * igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf@pipe-a-edp-1:
    - shard-mtlp:         NOTRUN -> ([SKIP][1256], [SKIP][1257]) ([i915#9808])
   [1256]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf@pipe-a-edp-1.html
   [1257]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf@pipe-a-edp-1.html

  * igt@kms_psr2_sf@fbc-psr2-overlay-primary-update-sf-dmg-area:
    - shard-rkl:          NOTRUN -> [SKIP][1258] ([i915#11520]) +1 other test skip
   [1258]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_psr2_sf@fbc-psr2-overlay-primary-update-sf-dmg-area.html

  * igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area:
    - shard-glk11:        NOTRUN -> [SKIP][1259] ([i915#11520]) +4 other tests skip
   [1259]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area.html

  * igt@kms_psr2_sf@pr-overlay-plane-update-continuous-sf:
    - shard-tglu:         NOTRUN -> ([SKIP][1260], [SKIP][1261]) ([i915#11520]) +5 other tests ( 2 skip )
   [1260]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_psr2_sf@pr-overlay-plane-update-continuous-sf.html
   [1261]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_psr2_sf@pr-overlay-plane-update-continuous-sf.html

  * igt@kms_psr2_sf@pr-overlay-plane-update-sf-dmg-area:
    - shard-mtlp:         NOTRUN -> ([SKIP][1262], [SKIP][1263]) ([i915#12316]) +3 other tests ( 2 skip )
   [1262]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_psr2_sf@pr-overlay-plane-update-sf-dmg-area.html
   [1263]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_psr2_sf@pr-overlay-plane-update-sf-dmg-area.html

  * igt@kms_psr2_sf@psr2-overlay-plane-update-sf-dmg-area:
    - shard-dg2:          NOTRUN -> [SKIP][1264] ([i915#11520]) +3 other tests skip
   [1264]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_psr2_sf@psr2-overlay-plane-update-sf-dmg-area.html

  * igt@kms_psr2_sf@psr2-overlay-primary-update-sf-dmg-area:
    - shard-glk:          NOTRUN -> ([SKIP][1265], [SKIP][1266]) ([i915#11520]) +11 other tests ( 2 skip )
   [1265]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_psr2_sf@psr2-overlay-primary-update-sf-dmg-area.html
   [1266]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_psr2_sf@psr2-overlay-primary-update-sf-dmg-area.html
    - shard-rkl:          NOTRUN -> ([SKIP][1267], [SKIP][1268]) ([i915#11520] / [i915#14544])
   [1267]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr2_sf@psr2-overlay-primary-update-sf-dmg-area.html
   [1268]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_psr2_sf@psr2-overlay-primary-update-sf-dmg-area.html

  * igt@kms_psr2_sf@psr2-primary-plane-update-sf-dmg-area-big-fb:
    - shard-dg1:          NOTRUN -> ([SKIP][1269], [SKIP][1270]) ([i915#11520]) +12 other tests ( 2 skip )
   [1269]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_psr2_sf@psr2-primary-plane-update-sf-dmg-area-big-fb.html
   [1270]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_psr2_sf@psr2-primary-plane-update-sf-dmg-area-big-fb.html

  * igt@kms_psr2_su@frontbuffer-xrgb8888:
    - shard-glk:          NOTRUN -> [SKIP][1271] ([i915#17546]) +2 other tests skip
   [1271]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_psr2_su@frontbuffer-xrgb8888.html
    - shard-dg2:          NOTRUN -> [SKIP][1272] ([i915#9683])
   [1272]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_psr2_su@frontbuffer-xrgb8888.html
    - shard-dg1:          NOTRUN -> [SKIP][1273] ([i915#9683])
   [1273]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_psr2_su@frontbuffer-xrgb8888.html

  * igt@kms_psr2_su@page_flip-nv12:
    - shard-glk11:        NOTRUN -> [SKIP][1274] ([i915#17546])
   [1274]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_psr2_su@page_flip-nv12.html

  * igt@kms_psr2_su@page_flip-p010:
    - shard-glk10:        NOTRUN -> [SKIP][1275] ([i915#17546]) +1 other test skip
   [1275]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr2_su@page_flip-p010.html
    - shard-dg2:          NOTRUN -> ([SKIP][1276], [SKIP][1277]) ([i915#9683])
   [1276]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_psr2_su@page_flip-p010.html
   [1277]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_psr2_su@page_flip-p010.html
    - shard-dg1:          NOTRUN -> ([SKIP][1278], [SKIP][1279]) ([i915#9683])
   [1278]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_psr2_su@page_flip-p010.html
   [1279]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_psr2_su@page_flip-p010.html

  * igt@kms_psr@fbc-pr-primary-blt:
    - shard-mtlp:         NOTRUN -> ([SKIP][1280], [SKIP][1281]) ([i915#9688]) +12 other tests ( 2 skip )
   [1280]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_psr@fbc-pr-primary-blt.html
   [1281]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_psr@fbc-pr-primary-blt.html

  * igt@kms_psr@fbc-pr-sprite-render:
    - shard-dg1:          NOTRUN -> ([SKIP][1282], [SKIP][1283]) ([i915#1072] / [i915#9732]) +22 other tests ( 2 skip )
   [1282]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_psr@fbc-pr-sprite-render.html
   [1283]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_psr@fbc-pr-sprite-render.html

  * igt@kms_psr@fbc-pr-suspend:
    - shard-dg2:          NOTRUN -> ([SKIP][1284], [SKIP][1285]) ([i915#1072] / [i915#9732]) +27 other tests ( 2 skip )
   [1284]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_psr@fbc-pr-suspend.html
   [1285]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_psr@fbc-pr-suspend.html

  * igt@kms_psr@fbc-psr-no-drrs:
    - shard-tglu:         NOTRUN -> ([SKIP][1286], [SKIP][1287]) ([i915#9732]) +20 other tests ( 2 skip )
   [1286]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_psr@fbc-psr-no-drrs.html
   [1287]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_psr@fbc-psr-no-drrs.html

  * igt@kms_psr@fbc-psr-primary-mmap-cpu:
    - shard-glk11:        NOTRUN -> [SKIP][1288] ([i915#17480]) +6 other tests skip
   [1288]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_psr@fbc-psr-primary-mmap-cpu.html

  * igt@kms_psr@fbc-psr2-cursor-mmap-cpu:
    - shard-glk:          NOTRUN -> [SKIP][1289] ([i915#17480]) +19 other tests skip
   [1289]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_psr@fbc-psr2-cursor-mmap-cpu.html

  * igt@kms_psr@fbc-psr2-sprite-blt:
    - shard-glk10:        NOTRUN -> [SKIP][1290] ([i915#17480]) +20 other tests skip
   [1290]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr@fbc-psr2-sprite-blt.html

  * igt@kms_psr@fbc-psr2-sprite-plane-move:
    - shard-glk:          NOTRUN -> ([SKIP][1291], [SKIP][1292]) ([i915#17480]) +17 other tests ( 2 skip )
   [1291]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_psr@fbc-psr2-sprite-plane-move.html
   [1292]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_psr@fbc-psr2-sprite-plane-move.html

  * igt@kms_psr@fbc-psr2-sprite-render:
    - shard-rkl:          NOTRUN -> [SKIP][1293] ([i915#1072] / [i915#9732]) +7 other tests skip
   [1293]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_psr@fbc-psr2-sprite-render.html

  * igt@kms_psr@pr-sprite-plane-onoff:
    - shard-dg1:          NOTRUN -> [SKIP][1294] ([i915#1072] / [i915#9732]) +10 other tests skip
   [1294]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_psr@pr-sprite-plane-onoff.html

  * igt@kms_psr@pr-suspend:
    - shard-rkl:          NOTRUN -> ([SKIP][1295], [SKIP][1296]) ([i915#1072] / [i915#14544] / [i915#9732]) +3 other tests ( 2 skip )
   [1295]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr@pr-suspend.html
   [1296]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_psr@pr-suspend.html

  * igt@kms_psr@psr-cursor-plane-move:
    - shard-glk:          NOTRUN -> [SKIP][1297] ([i915#17480] / [i915#9732])
   [1297]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_psr@psr-cursor-plane-move.html

  * igt@kms_psr@psr-primary-mmap-gtt:
    - shard-glk10:        NOTRUN -> [SKIP][1298] ([i915#17480] / [i915#9732])
   [1298]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr@psr-primary-mmap-gtt.html

  * igt@kms_psr@psr-suspend:
    - shard-dg2:          NOTRUN -> [SKIP][1299] ([i915#1072] / [i915#9732]) +8 other tests skip
   [1299]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_psr@psr-suspend.html

  * igt@kms_psr@psr2-cursor-mmap-gtt:
    - shard-rkl:          NOTRUN -> ([SKIP][1300], [SKIP][1301]) ([i915#1072] / [i915#9732]) +11 other tests ( 2 skip )
   [1300]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_psr@psr2-cursor-mmap-gtt.html
   [1301]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_psr@psr2-cursor-mmap-gtt.html

  * igt@kms_psr@psr2-sprite-mmap-gtt:
    - shard-tglu:         NOTRUN -> [SKIP][1302] ([i915#9732]) +6 other tests skip
   [1302]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_psr@psr2-sprite-mmap-gtt.html

  * igt@kms_psr_stress_test@flip-primary-invalidate-overlay:
    - shard-tglu:         NOTRUN -> ([SKIP][1303], [SKIP][1304]) ([i915#15949])
   [1303]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_psr_stress_test@flip-primary-invalidate-overlay.html
   [1304]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_psr_stress_test@flip-primary-invalidate-overlay.html

  * igt@kms_psr_stress_test@invalidate-primary-flip-overlay:
    - shard-glk10:        NOTRUN -> [SKIP][1305] ([i915#17554])
   [1305]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr_stress_test@invalidate-primary-flip-overlay.html

  * igt@kms_rotation_crc@multiplane-rotation-cropping-bottom:
    - shard-glk:          NOTRUN -> [INCOMPLETE][1306] ([i915#15500] / [i915#16184])
   [1306]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_rotation_crc@multiplane-rotation-cropping-bottom.html

  * igt@kms_rotation_crc@primary-4-tiled-reflect-x-180:
    - shard-tglu:         NOTRUN -> [SKIP][1307] ([i915#5289])
   [1307]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_rotation_crc@primary-4-tiled-reflect-x-180.html

  * igt@kms_rotation_crc@primary-rotation-270:
    - shard-dg2:          NOTRUN -> ([SKIP][1308], [SKIP][1309]) ([i915#12755] / [i915#15867]) +1 other test ( 2 skip )
   [1308]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_rotation_crc@primary-rotation-270.html
   [1309]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_rotation_crc@primary-rotation-270.html

  * igt@kms_rotation_crc@primary-x-tiled-reflect-x-180:
    - shard-glk:          NOTRUN -> ([SKIP][1310], [SKIP][1311]) ([i915#17488])
   [1310]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_rotation_crc@primary-x-tiled-reflect-x-180.html
   [1311]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_rotation_crc@primary-x-tiled-reflect-x-180.html

  * igt@kms_rotation_crc@primary-y-tiled-reflect-x-0:
    - shard-glk10:        NOTRUN -> [SKIP][1312] ([i915#17488]) +2 other tests skip
   [1312]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_rotation_crc@primary-y-tiled-reflect-x-0.html
    - shard-glk:          NOTRUN -> [SKIP][1313] ([i915#17488])
   [1313]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_rotation_crc@primary-y-tiled-reflect-x-0.html

  * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-0:
    - shard-tglu:         NOTRUN -> [SKIP][1314] ([i915#17432] / [i915#5289])
   [1314]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-0.html

  * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270:
    - shard-mtlp:         NOTRUN -> ([SKIP][1315], [SKIP][1316]) ([i915#15867])
   [1315]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270.html
   [1316]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270.html

  * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-90:
    - shard-rkl:          NOTRUN -> [SKIP][1317] ([i915#17432] / [i915#5289])
   [1317]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-90.html

  * igt@kms_scaling_modes@scaling-mode-center:
    - shard-glk:          NOTRUN -> ([SKIP][1318], [SKIP][1319]) ([i915#17501]) +1 other test ( 2 skip )
   [1318]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_scaling_modes@scaling-mode-center.html
   [1319]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_scaling_modes@scaling-mode-center.html

  * igt@kms_scaling_modes@scaling-mode-full:
    - shard-tglu:         NOTRUN -> [SKIP][1320] ([i915#3555]) +2 other tests skip
   [1320]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_scaling_modes@scaling-mode-full.html
    - shard-glk10:        NOTRUN -> [SKIP][1321] ([i915#17501])
   [1321]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_scaling_modes@scaling-mode-full.html

  * igt@kms_scaling_modes@scaling-mode-none:
    - shard-mtlp:         NOTRUN -> [SKIP][1322] ([i915#3555] / [i915#5030] / [i915#9041])
   [1322]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_scaling_modes@scaling-mode-none.html

  * igt@kms_scaling_modes@scaling-mode-none@pipe-a-edp-1:
    - shard-mtlp:         NOTRUN -> [SKIP][1323] ([i915#5030]) +2 other tests skip
   [1323]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_scaling_modes@scaling-mode-none@pipe-a-edp-1.html

  * igt@kms_scaling_modes@scaling-mode-none@pipe-d-edp-1:
    - shard-mtlp:         NOTRUN -> [SKIP][1324] ([i915#5030] / [i915#9041])
   [1324]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_scaling_modes@scaling-mode-none@pipe-d-edp-1.html

  * igt@kms_selftest@drm_framebuffer:
    - shard-rkl:          NOTRUN -> [ABORT][1325] ([i915#13179]) +1 other test abort
   [1325]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_selftest@drm_framebuffer.html
    - shard-glk10:        NOTRUN -> [ABORT][1326] ([i915#13179]) +1 other test abort
   [1326]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_selftest@drm_framebuffer.html

  * igt@kms_setmode@invalid-clone-exclusive-crtc:
    - shard-glk10:        NOTRUN -> [SKIP][1327] ([i915#17463])
   [1327]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_setmode@invalid-clone-exclusive-crtc.html
    - shard-glk:          NOTRUN -> [SKIP][1328] ([i915#17463])
   [1328]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_setmode@invalid-clone-exclusive-crtc.html

  * igt@kms_setmode@invalid-clone-single-crtc:
    - shard-dg2:          NOTRUN -> [SKIP][1329] ([i915#3555]) +3 other tests skip
   [1329]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_setmode@invalid-clone-single-crtc.html
    - shard-rkl:          NOTRUN -> ([SKIP][1330], [SKIP][1331]) ([i915#3555]) +4 other tests ( 2 skip )
   [1330]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_setmode@invalid-clone-single-crtc.html
   [1331]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_setmode@invalid-clone-single-crtc.html

  * igt@kms_tiled_display@basic-test-pattern:
    - shard-glk11:        NOTRUN -> [FAIL][1332] ([i915#10959])
   [1332]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_tiled_display@basic-test-pattern.html
    - shard-glk:          NOTRUN -> [FAIL][1333] ([i915#10959])
   [1333]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_tiled_display@basic-test-pattern.html
    - shard-dg2:          NOTRUN -> [SKIP][1334] ([i915#8623])
   [1334]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_tiled_display@basic-test-pattern.html

  * igt@kms_tiled_display@basic-test-pattern-with-chamelium:
    - shard-tglu:         NOTRUN -> ([SKIP][1335], [SKIP][1336]) ([i915#8623])
   [1335]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html
   [1336]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html

  * igt@kms_tv_load_detect@load-detect:
    - shard-glk10:        NOTRUN -> [SKIP][1337] ([i915#17558])
   [1337]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_tv_load_detect@load-detect.html
    - shard-glk:          NOTRUN -> [SKIP][1338] ([i915#17558])
   [1338]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_tv_load_detect@load-detect.html
    - shard-dg2:          NOTRUN -> [SKIP][1339] ([i915#17445])
   [1339]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_tv_load_detect@load-detect.html
    - shard-dg1:          NOTRUN -> [SKIP][1340] ([i915#17445])
   [1340]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_tv_load_detect@load-detect.html

  * igt@kms_vblank@ts-continuation-dpms-suspend:
    - shard-glk11:        NOTRUN -> [INCOMPLETE][1341] ([i915#12276] / [i915#13356]) +1 other test incomplete
   [1341]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_vblank@ts-continuation-dpms-suspend.html

  * igt@kms_vblank@ts-continuation-dpms-suspend@pipe-a-hdmi-a-1:
    - shard-dg2:          NOTRUN -> [ABORT][1342] ([i915#17844]) +5 other tests abort
   [1342]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_vblank@ts-continuation-dpms-suspend@pipe-a-hdmi-a-1.html

  * igt@kms_vblank@ts-continuation-dpms-suspend@pipe-c-hdmi-a-1:
    - shard-glk:          NOTRUN -> [INCOMPLETE][1343] ([i915#12276] / [i915#13356]) +1 other test incomplete
   [1343]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_vblank@ts-continuation-dpms-suspend@pipe-c-hdmi-a-1.html

  * igt@kms_vrr@flip-basic:
    - shard-mtlp:         NOTRUN -> ([SKIP][1344], [SKIP][1345]) ([i915#3555] / [i915#8808])
   [1344]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_vrr@flip-basic.html
   [1345]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_vrr@flip-basic.html

  * igt@kms_vrr@flip-dpms:
    - shard-dg2:          NOTRUN -> ([SKIP][1346], [SKIP][1347]) ([i915#15243] / [i915#3555]) +1 other test ( 2 skip )
   [1346]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_vrr@flip-dpms.html
   [1347]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_vrr@flip-dpms.html

  * igt@kms_vrr@flip-suspend:
    - shard-glk11:        NOTRUN -> [SKIP][1348] ([i915#17520])
   [1348]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_vrr@flip-suspend.html

  * igt@kms_vrr@flipline:
    - shard-glk10:        NOTRUN -> [SKIP][1349] ([i915#17520]) +2 other tests skip
   [1349]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_vrr@flipline.html

  * igt@kms_vrr@negative-basic:
    - shard-glk:          NOTRUN -> [SKIP][1350] ([i915#17520]) +2 other tests skip
   [1350]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_vrr@negative-basic.html

  * igt@kms_vrr@seamless-rr-switch-virtual:
    - shard-glk:          NOTRUN -> ([SKIP][1351], [SKIP][1352]) ([i915#17520]) +1 other test ( 2 skip )
   [1351]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_vrr@seamless-rr-switch-virtual.html
   [1352]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_vrr@seamless-rr-switch-virtual.html

  * igt@kms_vrr@seamless-rr-switch-vrr:
    - shard-tglu:         NOTRUN -> ([SKIP][1353], [SKIP][1354]) ([i915#9906]) +1 other test ( 2 skip )
   [1353]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_vrr@seamless-rr-switch-vrr.html
   [1354]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_vrr@seamless-rr-switch-vrr.html

  * igt@perf@gen12-unprivileged-single-ctx-counters:
    - shard-glk:          NOTRUN -> ([SKIP][1355], [SKIP][1356]) ([i915#17536])
   [1355]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@perf@gen12-unprivileged-single-ctx-counters.html
   [1356]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@perf@gen12-unprivileged-single-ctx-counters.html

  * igt@perf@gen8-unprivileged-single-ctx-counters:
    - shard-mtlp:         NOTRUN -> ([SKIP][1357], [SKIP][1358]) ([i915#17455])
   [1357]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@perf@gen8-unprivileged-single-ctx-counters.html
   [1358]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@perf@gen8-unprivileged-single-ctx-counters.html
    - shard-dg2:          NOTRUN -> ([SKIP][1359], [SKIP][1360]) ([i915#2436])
   [1359]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@perf@gen8-unprivileged-single-ctx-counters.html
   [1360]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@perf@gen8-unprivileged-single-ctx-counters.html
    - shard-dg1:          NOTRUN -> [SKIP][1361] ([i915#17455]) +1 other test skip
   [1361]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@perf@gen8-unprivileged-single-ctx-counters.html

  * igt@perf@unprivileged-single-ctx-counters:
    - shard-dg1:          NOTRUN -> [SKIP][1362] ([i915#17455] / [i915#2433])
   [1362]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@perf@unprivileged-single-ctx-counters.html

  * igt@perf_pmu@busy-double-start@vcs1:
    - shard-mtlp:         [PASS][1363] -> [FAIL][1364] ([i915#4349])
   [1363]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-6/igt@perf_pmu@busy-double-start@vcs1.html
   [1364]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@perf_pmu@busy-double-start@vcs1.html

  * igt@perf_pmu@event-wait:
    - shard-glk:          NOTRUN -> [SKIP][1365] ([i915#17698]) +1 other test skip
   [1365]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@perf_pmu@event-wait.html

  * igt@perf_pmu@event-wait@rcs0:
    - shard-glk10:        NOTRUN -> [SKIP][1366] ([i915#17698]) +1 other test skip
   [1366]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@perf_pmu@event-wait@rcs0.html

  * igt@perf_pmu@module-unload:
    - shard-dg2:          NOTRUN -> [FAIL][1367] ([i915#17119])
   [1367]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@perf_pmu@module-unload.html
    - shard-dg1:          NOTRUN -> [FAIL][1368] ([i915#17119])
   [1368]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@perf_pmu@module-unload.html
    - shard-glk10:        NOTRUN -> [FAIL][1369] ([i915#17119])
   [1369]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@perf_pmu@module-unload.html

  * igt@perf_pmu@rc6-suspend:
    - shard-rkl:          [PASS][1370] -> ([INCOMPLETE][1371], [PASS][1372]) ([i915#13520])
   [1370]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@perf_pmu@rc6-suspend.html
   [1371]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@perf_pmu@rc6-suspend.html
   [1372]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@perf_pmu@rc6-suspend.html

  * igt@perf_pmu@rc6@other-idle-gt0:
    - shard-glk10:        NOTRUN -> [SKIP][1373] ([i915#17583])
   [1373]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@perf_pmu@rc6@other-idle-gt0.html

  * igt@prime_udl@share-import:
    - shard-glk:          NOTRUN -> ([SKIP][1374], [SKIP][1375]) ([i915#16420])
   [1374]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@prime_udl@share-import.html
   [1375]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@prime_udl@share-import.html

  * igt@prime_udl@share-import-addfb:
    - shard-glk10:        NOTRUN -> [SKIP][1376] ([i915#16420])
   [1376]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk10/igt@prime_udl@share-import-addfb.html
    - shard-glk:          NOTRUN -> [SKIP][1377] ([i915#16420])
   [1377]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@prime_udl@share-import-addfb.html
    - shard-dg2:          NOTRUN -> ([SKIP][1378], [SKIP][1379]) ([i915#16420])
   [1378]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@prime_udl@share-import-addfb.html
   [1379]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@prime_udl@share-import-addfb.html
    - shard-dg1:          NOTRUN -> ([SKIP][1380], [SKIP][1381]) ([i915#16420])
   [1380]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@prime_udl@share-import-addfb.html
   [1381]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@prime_udl@share-import-addfb.html

  * igt@prime_vgem@basic-gtt:
    - shard-dg2:          NOTRUN -> ([SKIP][1382], [SKIP][1383]) ([i915#3708] / [i915#4077])
   [1382]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@prime_vgem@basic-gtt.html
   [1383]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@prime_vgem@basic-gtt.html
    - shard-dg1:          NOTRUN -> ([SKIP][1384], [SKIP][1385]) ([i915#3708] / [i915#4077])
   [1384]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@prime_vgem@basic-gtt.html
   [1385]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@prime_vgem@basic-gtt.html

  * igt@prime_vgem@basic-read:
    - shard-dg2:          NOTRUN -> [SKIP][1386] ([i915#3291] / [i915#3708])
   [1386]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@prime_vgem@basic-read.html

  * igt@prime_vgem@coherency-gtt:
    - shard-mtlp:         NOTRUN -> [SKIP][1387] ([i915#3708] / [i915#4077])
   [1387]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@prime_vgem@coherency-gtt.html

  * igt@prime_vgem@fence-flip-hang:
    - shard-glk:          NOTRUN -> [SKIP][1388] ([i915#17467])
   [1388]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@prime_vgem@fence-flip-hang.html
    - shard-dg2:          NOTRUN -> ([SKIP][1389], [SKIP][1390]) ([i915#3708]) +1 other test ( 2 skip )
   [1389]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@prime_vgem@fence-flip-hang.html
   [1390]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@prime_vgem@fence-flip-hang.html
    - shard-dg1:          NOTRUN -> ([SKIP][1391], [SKIP][1392]) ([i915#3708]) +2 other tests ( 2 skip )
   [1391]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@prime_vgem@fence-flip-hang.html
   [1392]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@prime_vgem@fence-flip-hang.html

  * igt@prime_vgem@fence-write-hang:
    - shard-glk:          NOTRUN -> ([SKIP][1393], [SKIP][1394]) ([i915#17467]) +1 other test ( 2 skip )
   [1393]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@prime_vgem@fence-write-hang.html
   [1394]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@prime_vgem@fence-write-hang.html
    - shard-rkl:          NOTRUN -> ([SKIP][1395], [SKIP][1396]) ([i915#17448] / [i915#3708])
   [1395]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@prime_vgem@fence-write-hang.html
   [1396]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@prime_vgem@fence-write-hang.html

  
#### Possible fixes ####

  * igt@gem_ctx_isolation@preservation-s3:
    - shard-rkl:          [INCOMPLETE][1397] ([i915#13356]) -> [PASS][1398] +1 other test pass
   [1397]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_ctx_isolation@preservation-s3.html
   [1398]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_ctx_isolation@preservation-s3.html

  * igt@gem_workarounds@suspend-resume:
    - shard-glk:          [INCOMPLETE][1399] ([i915#13356] / [i915#14586]) -> ([PASS][1400], [PASS][1401])
   [1399]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk8/igt@gem_workarounds@suspend-resume.html
   [1400]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@gem_workarounds@suspend-resume.html
   [1401]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gem_workarounds@suspend-resume.html
    - shard-rkl:          [INCOMPLETE][1402] ([i915#13356] / [i915#17880]) -> ([PASS][1403], [PASS][1404])
   [1402]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_workarounds@suspend-resume.html
   [1403]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@gem_workarounds@suspend-resume.html
   [1404]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@gem_workarounds@suspend-resume.html

  * igt@gem_workarounds@suspend-resume-context:
    - shard-rkl:          [INCOMPLETE][1405] ([i915#13356] / [i915#17880]) -> [PASS][1406]
   [1405]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@gem_workarounds@suspend-resume-context.html
   [1406]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_workarounds@suspend-resume-context.html

  * igt@gem_workarounds@suspend-resume-fd:
    - shard-glk:          [INCOMPLETE][1407] ([i915#13356] / [i915#14586]) -> [PASS][1408]
   [1407]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk5/igt@gem_workarounds@suspend-resume-fd.html
   [1408]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_workarounds@suspend-resume-fd.html

  * igt@i915_pm_rpm@system-suspend-execbuf:
    - shard-rkl:          [INCOMPLETE][1409] ([i915#13356]) -> ([PASS][1410], [PASS][1411])
   [1409]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@i915_pm_rpm@system-suspend-execbuf.html
   [1410]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@i915_pm_rpm@system-suspend-execbuf.html
   [1411]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@i915_pm_rpm@system-suspend-execbuf.html

  * igt@i915_suspend@basic-s3-without-i915:
    - shard-glk:          [INCOMPLETE][1412] ([i915#13356] / [i915#16182] / [i915#4817]) -> [PASS][1413]
   [1412]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk8/igt@i915_suspend@basic-s3-without-i915.html
   [1413]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@i915_suspend@basic-s3-without-i915.html

  * igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-hflip:
    - shard-mtlp:         [FAIL][1414] ([i915#15733] / [i915#5138]) -> ([PASS][1415], [PASS][1416])
   [1414]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-1/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-hflip.html
   [1415]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-hflip.html
   [1416]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-hflip.html

  * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc:
    - shard-mtlp:         [FAIL][1417] ([i915#17158]) -> ([PASS][1418], [PASS][1419]) +1 other test ( 2 pass )
   [1417]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-8/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc.html
   [1418]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc.html
   [1419]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc.html

  * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-c-edp-1:
    - shard-mtlp:         [INCOMPLETE][1420] ([i915#15582]) -> ([PASS][1421], [PASS][1422]) +1 other test ( 2 pass )
   [1420]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-4/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-c-edp-1.html
   [1421]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-c-edp-1.html
   [1422]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-c-edp-1.html

  * igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs:
    - shard-tglu:         [ABORT][1423] ([i915#15840]) -> ([PASS][1424], [PASS][1425]) +1 other test ( 2 pass )
   [1423]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-10/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs.html
   [1424]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs.html
   [1425]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs.html

  * igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc:
    - shard-rkl:          [INCOMPLETE][1426] ([i915#14694] / [i915#15582]) -> ([PASS][1427], [PASS][1428])
   [1426]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc.html
   [1427]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc.html
   [1428]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc.html

  * igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc@pipe-a-hdmi-a-2:
    - shard-rkl:          [INCOMPLETE][1429] ([i915#14694] / [i915#15582]) -> [PASS][1430]
   [1429]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc@pipe-a-hdmi-a-2.html
   [1430]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc@pipe-a-hdmi-a-2.html

  * igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs@pipe-b-hdmi-a-1:
    - shard-tglu:         [INCOMPLETE][1431] ([i915#15582]) -> ([PASS][1432], [PASS][1433])
   [1431]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-10/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs@pipe-b-hdmi-a-1.html
   [1432]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs@pipe-b-hdmi-a-1.html
   [1433]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs@pipe-b-hdmi-a-1.html

  * igt@kms_cursor_crc@cursor-onscreen-128x42:
    - shard-rkl:          [FAIL][1434] ([i915#13566]) -> ([PASS][1435], [PASS][1436]) +1 other test ( 2 pass )
   [1434]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@kms_cursor_crc@cursor-onscreen-128x42.html
   [1435]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_crc@cursor-onscreen-128x42.html
   [1436]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_cursor_crc@cursor-onscreen-128x42.html
    - shard-tglu:         [FAIL][1437] ([i915#13566]) -> [PASS][1438] +2 other tests pass
   [1437]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-7/igt@kms_cursor_crc@cursor-onscreen-128x42.html
   [1438]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_crc@cursor-onscreen-128x42.html

  * igt@kms_cursor_crc@cursor-onscreen-128x42@pipe-a-hdmi-a-1:
    - shard-rkl:          [FAIL][1439] ([i915#13566]) -> [PASS][1440] +1 other test pass
   [1439]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@kms_cursor_crc@cursor-onscreen-128x42@pipe-a-hdmi-a-1.html
   [1440]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_cursor_crc@cursor-onscreen-128x42@pipe-a-hdmi-a-1.html

  * igt@kms_flip@flip-vs-expired-vblank-interruptible@a-hdmi-a2:
    - shard-glk:          [FAIL][1441] ([i915#13027]) -> [PASS][1442] +1 other test pass
   [1441]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk3/igt@kms_flip@flip-vs-expired-vblank-interruptible@a-hdmi-a2.html
   [1442]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_flip@flip-vs-expired-vblank-interruptible@a-hdmi-a2.html

  * igt@kms_flip@flip-vs-suspend:
    - shard-mtlp:         [INCOMPLETE][1443] ([i915#16472] / [i915#6113]) -> ([PASS][1444], [PASS][1445]) +1 other test ( 2 pass )
   [1443]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-4/igt@kms_flip@flip-vs-suspend.html
   [1444]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_flip@flip-vs-suspend.html
   [1445]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_flip@flip-vs-suspend.html

  * igt@kms_frontbuffer_tracking@fbcpsr-suspend:
    - shard-mtlp:         [FAIL][1446] ([i915#17276]) -> ([PASS][1447], [PASS][1448])
   [1446]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-5/igt@kms_frontbuffer_tracking@fbcpsr-suspend.html
   [1447]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_frontbuffer_tracking@fbcpsr-suspend.html
   [1448]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@kms_frontbuffer_tracking@fbcpsr-suspend.html

  * igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shrfb-draw-blt:
    - shard-rkl:          [SKIP][1449] ([i915#15989]) -> [PASS][1450]
   [1449]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shrfb-draw-blt.html
   [1450]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shrfb-draw-blt.html

  * igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shrfb-draw-render:
    - shard-dg2:          [SKIP][1451] ([i915#15989]) -> [PASS][1452] +4 other tests pass
   [1451]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-5/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shrfb-draw-render.html
   [1452]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shrfb-draw-render.html

  * igt@kms_hdmi_audio_bw@audio-bw-hblank80:
    - shard-dg2:          [SKIP][1453] ([i915#17357]) -> ([PASS][1454], [PASS][1455])
   [1453]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-11/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html
   [1454]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html
   [1455]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html

  * igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a:
    - shard-glk:          [INCOMPLETE][1456] ([i915#13026] / [i915#13356]) -> ([PASS][1457], [PASS][1458])
   [1456]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk2/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a.html
   [1457]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a.html
   [1458]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a.html

  * igt@kms_pm_rpm@dpms-mode-unset-lpsp:
    - shard-dg2:          [SKIP][1459] ([i915#15073]) -> [PASS][1460]
   [1459]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-5/igt@kms_pm_rpm@dpms-mode-unset-lpsp.html
   [1460]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_pm_rpm@dpms-mode-unset-lpsp.html

  * igt@kms_pm_rpm@dpms-mode-unset-non-lpsp:
    - shard-rkl:          [SKIP][1461] ([i915#15073]) -> ([PASS][1462], [PASS][1463])
   [1461]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@kms_pm_rpm@dpms-mode-unset-non-lpsp.html
   [1462]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_pm_rpm@dpms-mode-unset-non-lpsp.html
   [1463]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_pm_rpm@dpms-mode-unset-non-lpsp.html

  * igt@kms_pm_rpm@modeset-lpsp:
    - shard-rkl:          [SKIP][1464] ([i915#14544] / [i915#15073]) -> [PASS][1465]
   [1464]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_pm_rpm@modeset-lpsp.html
   [1465]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_pm_rpm@modeset-lpsp.html

  * igt@kms_vblank@ts-continuation-suspend:
    - shard-mtlp:         [ABORT][1466] -> ([PASS][1467], [PASS][1468]) +1 other test ( 2 pass )
   [1466]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-4/igt@kms_vblank@ts-continuation-suspend.html
   [1467]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_vblank@ts-continuation-suspend.html
   [1468]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_vblank@ts-continuation-suspend.html

  * igt@perf_pmu@busy-double-start@rcs0:
    - shard-mtlp:         [FAIL][1469] ([i915#4349]) -> [PASS][1470] +1 other test pass
   [1469]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-6/igt@perf_pmu@busy-double-start@rcs0.html
   [1470]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@perf_pmu@busy-double-start@rcs0.html

  * igt@perf_pmu@multi-client@vcs1:
    - shard-tglu:         [FAIL][1471] ([i915#4349]) -> ([PASS][1472], [PASS][1473]) +2 other tests ( 2 pass )
   [1471]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-7/igt@perf_pmu@multi-client@vcs1.html
   [1472]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@perf_pmu@multi-client@vcs1.html
   [1473]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@perf_pmu@multi-client@vcs1.html

  
#### Warnings ####

  * igt@device_reset@cold-reset-bound:
    - shard-rkl:          [SKIP][1474] ([i915#11078] / [i915#14544]) -> ([SKIP][1475], [SKIP][1476]) ([i915#11078])
   [1474]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@device_reset@cold-reset-bound.html
   [1475]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@device_reset@cold-reset-bound.html
   [1476]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@device_reset@cold-reset-bound.html

  * igt@gem_basic@multigpu-create-close:
    - shard-rkl:          [SKIP][1477] ([i915#14544] / [i915#7697]) -> ([SKIP][1478], [SKIP][1479]) ([i915#7697])
   [1477]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_basic@multigpu-create-close.html
   [1478]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_basic@multigpu-create-close.html
   [1479]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_basic@multigpu-create-close.html

  * igt@gem_ccs@block-multicopy-inplace:
    - shard-rkl:          [SKIP][1480] ([i915#3555] / [i915#9323]) -> [SKIP][1481] ([i915#14544] / [i915#3555] / [i915#9323])
   [1480]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@gem_ccs@block-multicopy-inplace.html
   [1481]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_ccs@block-multicopy-inplace.html

  * igt@gem_ccs@ctrl-surf-copy-new-ctx:
    - shard-rkl:          [SKIP][1482] ([i915#9323]) -> ([SKIP][1483], [SKIP][1484]) ([i915#14544] / [i915#9323])
   [1482]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@gem_ccs@ctrl-surf-copy-new-ctx.html
   [1483]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_ccs@ctrl-surf-copy-new-ctx.html
   [1484]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_ccs@ctrl-surf-copy-new-ctx.html

  * igt@gem_ccs@suspend-resume:
    - shard-dg2:          [ABORT][1485] ([i915#17844]) -> ([INCOMPLETE][1486], [ABORT][1487]) ([i915#13356] / [i915#16348] / [i915#17844]) +1 other test ( 1 abort, 1 incomplete )
   [1485]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-8/igt@gem_ccs@suspend-resume.html
   [1486]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_ccs@suspend-resume.html
   [1487]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@gem_ccs@suspend-resume.html
    - shard-rkl:          [SKIP][1488] ([i915#14544] / [i915#9323]) -> ([SKIP][1489], [SKIP][1490]) ([i915#9323]) +1 other test ( 2 skip )
   [1488]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_ccs@suspend-resume.html
   [1489]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_ccs@suspend-resume.html
   [1490]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@gem_ccs@suspend-resume.html

  * igt@gem_ctx_isolation@preservation-s3:
    - shard-mtlp:         [FAIL][1491] ([i915#17176]) -> ([FAIL][1492], [ABORT][1493]) ([i915#17146] / [i915#17176]) +1 other test ( 1 abort, 1 fail )
   [1491]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-5/igt@gem_ctx_isolation@preservation-s3.html
   [1492]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_ctx_isolation@preservation-s3.html
   [1493]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@gem_ctx_isolation@preservation-s3.html

  * igt@gem_exec_balancer@parallel-bb-first:
    - shard-rkl:          [SKIP][1494] ([i915#4525]) -> ([SKIP][1495], [SKIP][1496]) ([i915#14544] / [i915#4525])
   [1494]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-4/igt@gem_exec_balancer@parallel-bb-first.html
   [1495]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_exec_balancer@parallel-bb-first.html
   [1496]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_exec_balancer@parallel-bb-first.html

  * igt@gem_exec_balancer@parallel-keep-in-fence:
    - shard-rkl:          [SKIP][1497] ([i915#14544] / [i915#4525]) -> [SKIP][1498] ([i915#4525])
   [1497]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_exec_balancer@parallel-keep-in-fence.html
   [1498]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_balancer@parallel-keep-in-fence.html

  * igt@gem_exec_params@secure-non-root:
    - shard-rkl:          [SKIP][1499] ([i915#14544] / [i915#17416]) -> ([SKIP][1500], [SKIP][1501]) ([i915#17416])
   [1499]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_exec_params@secure-non-root.html
   [1500]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_exec_params@secure-non-root.html
   [1501]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@gem_exec_params@secure-non-root.html

  * igt@gem_exec_reloc@basic-cpu-gtt:
    - shard-rkl:          [SKIP][1502] ([i915#14544] / [i915#3281]) -> ([SKIP][1503], [SKIP][1504]) ([i915#3281]) +3 other tests ( 2 skip )
   [1502]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_exec_reloc@basic-cpu-gtt.html
   [1503]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_reloc@basic-cpu-gtt.html
   [1504]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_exec_reloc@basic-cpu-gtt.html

  * igt@gem_exec_reloc@basic-gtt-cpu:
    - shard-rkl:          [SKIP][1505] ([i915#14544] / [i915#3281]) -> [SKIP][1506] ([i915#3281]) +1 other test skip
   [1505]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_exec_reloc@basic-gtt-cpu.html
   [1506]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_exec_reloc@basic-gtt-cpu.html

  * igt@gem_exec_reloc@basic-wc:
    - shard-rkl:          [SKIP][1507] ([i915#3281]) -> ([SKIP][1508], [SKIP][1509]) ([i915#14544] / [i915#3281]) +2 other tests ( 2 skip )
   [1507]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@gem_exec_reloc@basic-wc.html
   [1508]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_exec_reloc@basic-wc.html
   [1509]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_exec_reloc@basic-wc.html

  * igt@gem_exec_suspend@basic-s0:
    - shard-dg2:          [ABORT][1510] ([i915#17844]) -> ([ABORT][1511], [INCOMPLETE][1512]) ([i915#13356] / [i915#17844]) +1 other test ( 1 abort, 1 incomplete )
   [1510]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-3/igt@gem_exec_suspend@basic-s0.html
   [1511]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_exec_suspend@basic-s0.html
   [1512]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@gem_exec_suspend@basic-s0.html

  * igt@gem_lmem_swapping@parallel-random-verify:
    - shard-rkl:          [SKIP][1513] ([i915#14544] / [i915#4613]) -> ([SKIP][1514], [SKIP][1515]) ([i915#4613]) +1 other test ( 2 skip )
   [1513]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_lmem_swapping@parallel-random-verify.html
   [1514]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_lmem_swapping@parallel-random-verify.html
   [1515]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@gem_lmem_swapping@parallel-random-verify.html

  * igt@gem_lmem_swapping@verify-random-ccs:
    - shard-rkl:          [SKIP][1516] ([i915#4613]) -> ([SKIP][1517], [SKIP][1518]) ([i915#14544] / [i915#4613])
   [1516]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@gem_lmem_swapping@verify-random-ccs.html
   [1517]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_lmem_swapping@verify-random-ccs.html
   [1518]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_lmem_swapping@verify-random-ccs.html

  * igt@gem_partial_pwrite_pread@writes-after-reads-snoop:
    - shard-rkl:          [SKIP][1519] ([i915#14544] / [i915#3282]) -> ([SKIP][1520], [SKIP][1521]) ([i915#3282])
   [1519]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@gem_partial_pwrite_pread@writes-after-reads-snoop.html
   [1520]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@gem_partial_pwrite_pread@writes-after-reads-snoop.html
   [1521]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_partial_pwrite_pread@writes-after-reads-snoop.html

  * igt@gem_partial_pwrite_pread@writes-after-reads-uncached:
    - shard-rkl:          [SKIP][1522] ([i915#3282]) -> ([SKIP][1523], [SKIP][1524]) ([i915#14544] / [i915#3282]) +6 other tests ( 2 skip )
   [1522]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@gem_partial_pwrite_pread@writes-after-reads-uncached.html
   [1523]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_partial_pwrite_pread@writes-after-reads-uncached.html
   [1524]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_partial_pwrite_pread@writes-after-reads-uncached.html

  * igt@gem_userptr_blits@readonly-pwrite-unsync:
    - shard-rkl:          [SKIP][1525] ([i915#3297]) -> ([SKIP][1526], [SKIP][1527]) ([i915#14544] / [i915#3297])
   [1525]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@gem_userptr_blits@readonly-pwrite-unsync.html
   [1526]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_userptr_blits@readonly-pwrite-unsync.html
   [1527]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_userptr_blits@readonly-pwrite-unsync.html

  * igt@gen9_exec_parse@batch-without-end:
    - shard-rkl:          [SKIP][1528] ([i915#2527]) -> ([SKIP][1529], [SKIP][1530]) ([i915#14544] / [i915#2527]) +1 other test ( 2 skip )
   [1528]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@gen9_exec_parse@batch-without-end.html
   [1529]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gen9_exec_parse@batch-without-end.html
   [1530]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gen9_exec_parse@batch-without-end.html

  * igt@i915_module_load@fault-injection@__uc_init:
    - shard-rkl:          [SKIP][1531] ([i915#15479]) -> ([SKIP][1532], [SKIP][1533]) ([i915#14544] / [i915#15479]) +4 other tests ( 2 skip )
   [1531]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@i915_module_load@fault-injection@__uc_init.html
   [1532]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@i915_module_load@fault-injection@__uc_init.html
   [1533]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@i915_module_load@fault-injection@__uc_init.html

  * igt@i915_pm_freq_api@freq-reset:
    - shard-rkl:          [SKIP][1534] ([i915#8399]) -> ([SKIP][1535], [SKIP][1536]) ([i915#14544] / [i915#8399])
   [1534]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-4/igt@i915_pm_freq_api@freq-reset.html
   [1535]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@i915_pm_freq_api@freq-reset.html
   [1536]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@i915_pm_freq_api@freq-reset.html

  * igt@i915_pm_freq_mult@media-freq@gt0:
    - shard-rkl:          [SKIP][1537] ([i915#6590]) -> ([SKIP][1538], [SKIP][1539]) ([i915#14544] / [i915#6590]) +1 other test ( 2 skip )
   [1537]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@i915_pm_freq_mult@media-freq@gt0.html
   [1538]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@i915_pm_freq_mult@media-freq@gt0.html
   [1539]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@i915_pm_freq_mult@media-freq@gt0.html

  * igt@i915_pm_rc6_residency@media-rc6-accuracy:
    - shard-rkl:          [SKIP][1540] ([i915#14544] / [i915#16080] / [i915#16166]) -> [SKIP][1541] ([i915#16080] / [i915#16166])
   [1540]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@i915_pm_rc6_residency@media-rc6-accuracy.html
   [1541]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@i915_pm_rc6_residency@media-rc6-accuracy.html

  * igt@i915_query@hwconfig_table:
    - shard-rkl:          [SKIP][1542] ([i915#6245]) -> ([SKIP][1543], [SKIP][1544]) ([i915#14544] / [i915#6245])
   [1542]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@i915_query@hwconfig_table.html
   [1543]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@i915_query@hwconfig_table.html
   [1544]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@i915_query@hwconfig_table.html

  * igt@kms_async_flips@alternate-sync-async-flip-atomic:
    - shard-dg1:          [FAIL][1545] ([i915#14888]) -> ([FAIL][1546], [PASS][1547]) ([i915#14888])
   [1545]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg1-14/igt@kms_async_flips@alternate-sync-async-flip-atomic.html
   [1546]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_async_flips@alternate-sync-async-flip-atomic.html
   [1547]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_async_flips@alternate-sync-async-flip-atomic.html

  * igt@kms_big_fb@4-tiled-addfb-size-overflow:
    - shard-rkl:          [SKIP][1548] ([i915#14544] / [i915#5286]) -> ([SKIP][1549], [SKIP][1550]) ([i915#5286])
   [1548]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_big_fb@4-tiled-addfb-size-overflow.html
   [1549]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@4-tiled-addfb-size-overflow.html
   [1550]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_big_fb@4-tiled-addfb-size-overflow.html

  * igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip:
    - shard-rkl:          [SKIP][1551] ([i915#4538] / [i915#5286]) -> ([SKIP][1552], [SKIP][1553]) ([i915#14544] / [i915#4538] / [i915#5286]) +1 other test ( 2 skip )
   [1551]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip.html
   [1552]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip.html
   [1553]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip.html

  * igt@kms_big_fb@y-tiled-64bpp-rotate-270:
    - shard-rkl:          [SKIP][1554] ([i915#17431] / [i915#3638]) -> ([SKIP][1555], [SKIP][1556]) ([i915#14544] / [i915#17431] / [i915#3638])
   [1554]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_big_fb@y-tiled-64bpp-rotate-270.html
   [1555]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@y-tiled-64bpp-rotate-270.html
   [1556]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@y-tiled-64bpp-rotate-270.html

  * igt@kms_big_fb@yf-tiled-addfb-size-overflow:
    - shard-rkl:          [SKIP][1557] ([i915#17432]) -> [SKIP][1558] ([i915#14544] / [i915#17432])
   [1557]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_big_fb@yf-tiled-addfb-size-overflow.html
   [1558]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@yf-tiled-addfb-size-overflow.html

  * igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip:
    - shard-rkl:          [SKIP][1559] ([i915#4538]) -> ([SKIP][1560], [SKIP][1561]) ([i915#14544] / [i915#4538]) +1 other test ( 2 skip )
   [1559]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html
   [1560]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html
   [1561]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html

  * igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-hflip:
    - shard-rkl:          [SKIP][1562] ([i915#14544] / [i915#4538]) -> ([SKIP][1563], [SKIP][1564]) ([i915#4538])
   [1562]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-hflip.html
   [1563]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-hflip.html
   [1564]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-hflip.html

  * igt@kms_ccs@bad-pixel-format-4-tiled-mtl-mc-ccs:
    - shard-rkl:          [SKIP][1565] ([i915#14098] / [i915#6095]) -> ([SKIP][1566], [SKIP][1567]) ([i915#14098] / [i915#14544] / [i915#6095]) +8 other tests ( 2 skip )
   [1565]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_ccs@bad-pixel-format-4-tiled-mtl-mc-ccs.html
   [1566]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_ccs@bad-pixel-format-4-tiled-mtl-mc-ccs.html
   [1567]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@bad-pixel-format-4-tiled-mtl-mc-ccs.html

  * igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs:
    - shard-rkl:          [SKIP][1568] ([i915#12313] / [i915#14544]) -> [SKIP][1569] ([i915#12313])
   [1568]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs.html
   [1569]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs.html

  * igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc:
    - shard-rkl:          [SKIP][1570] ([i915#14098] / [i915#14544] / [i915#6095]) -> ([SKIP][1571], [SKIP][1572]) ([i915#14098] / [i915#6095]) +2 other tests ( 2 skip )
   [1570]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc.html
   [1571]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc.html
   [1572]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc.html

  * igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc@pipe-a-hdmi-a-2:
    - shard-rkl:          [SKIP][1573] ([i915#14544] / [i915#6095]) -> [SKIP][1574] ([i915#6095]) +3 other tests skip
   [1573]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc@pipe-a-hdmi-a-2.html
   [1574]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc@pipe-a-hdmi-a-2.html

  * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:
    - shard-rkl:          [SKIP][1575] ([i915#6095]) -> ([SKIP][1576], [SKIP][1577]) ([i915#14544] / [i915#6095]) +3 other tests ( 2 skip )
   [1575]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html
   [1576]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html
   [1577]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html

  * igt@kms_ccs@crc-primary-suspend-4-tiled-lnl-ccs:
    - shard-rkl:          [SKIP][1578] ([i915#12805] / [i915#14544]) -> ([SKIP][1579], [SKIP][1580]) ([i915#12805])
   [1578]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_ccs@crc-primary-suspend-4-tiled-lnl-ccs.html
   [1579]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_ccs@crc-primary-suspend-4-tiled-lnl-ccs.html
   [1580]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@crc-primary-suspend-4-tiled-lnl-ccs.html

  * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-d-edp-1:
    - shard-mtlp:         [FAIL][1581] ([i915#17158]) -> [INCOMPLETE][1582] ([i915#15582]) +1 other test incomplete
   [1581]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-mtlp-4/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-d-edp-1.html
   [1582]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-d-edp-1.html

  * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-lnl-ccs:
    - shard-rkl:          [SKIP][1583] ([i915#12313]) -> ([SKIP][1584], [SKIP][1585]) ([i915#12313] / [i915#14544]) +1 other test ( 2 skip )
   [1583]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-lnl-ccs.html
   [1584]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-lnl-ccs.html
   [1585]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-lnl-ccs.html

  * igt@kms_ccs@random-ccs-data-y-tiled-ccs@pipe-c-hdmi-a-2:
    - shard-rkl:          [SKIP][1586] ([i915#14098] / [i915#14544] / [i915#6095]) -> [SKIP][1587] ([i915#14098] / [i915#6095]) +2 other tests skip
   [1586]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_ccs@random-ccs-data-y-tiled-ccs@pipe-c-hdmi-a-2.html
   [1587]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@random-ccs-data-y-tiled-ccs@pipe-c-hdmi-a-2.html

  * igt@kms_cdclk@mode-transition:
    - shard-rkl:          [SKIP][1588] ([i915#3742]) -> ([SKIP][1589], [SKIP][1590]) ([i915#14544] / [i915#3742])
   [1588]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_cdclk@mode-transition.html
   [1589]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cdclk@mode-transition.html
   [1590]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_cdclk@mode-transition.html

  * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020-lim:
    - shard-rkl:          [SKIP][1591] ([i915#14544] / [i915#17427]) -> [SKIP][1592] ([i915#17427])
   [1591]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020-lim.html
   [1592]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020-lim.html

  * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d:
    - shard-rkl:          [SKIP][1593] ([i915#17427]) -> ([SKIP][1594], [SKIP][1595]) ([i915#14544] / [i915#17427]) +1 other test ( 2 skip )
   [1593]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html
   [1594]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html
   [1595]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html

  * igt@kms_chamelium_color_pipeline@plane-lut1d-lut1d:
    - shard-rkl:          [SKIP][1596] ([i915#16471] / [i915#17427]) -> ([SKIP][1597], [SKIP][1598]) ([i915#14544] / [i915#16471] / [i915#17427]) +1 other test ( 2 skip )
   [1596]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_chamelium_color_pipeline@plane-lut1d-lut1d.html
   [1597]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_chamelium_color_pipeline@plane-lut1d-lut1d.html
   [1598]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_chamelium_color_pipeline@plane-lut1d-lut1d.html

  * igt@kms_chamelium_frames@dp-frame-dump:
    - shard-rkl:          [SKIP][1599] ([i915#11151] / [i915#14544] / [i915#7828]) -> ([SKIP][1600], [SKIP][1601]) ([i915#11151] / [i915#7828])
   [1599]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_chamelium_frames@dp-frame-dump.html
   [1600]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_chamelium_frames@dp-frame-dump.html
   [1601]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_chamelium_frames@dp-frame-dump.html

  * igt@kms_chamelium_hpd@dp-hpd-for-each-pipe:
    - shard-rkl:          [SKIP][1602] ([i915#11151] / [i915#14544] / [i915#7828]) -> [SKIP][1603] ([i915#11151] / [i915#7828])
   [1602]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_chamelium_hpd@dp-hpd-for-each-pipe.html
   [1603]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_chamelium_hpd@dp-hpd-for-each-pipe.html

  * igt@kms_chamelium_hpd@hdmi-hpd-with-enabled-mode:
    - shard-rkl:          [SKIP][1604] ([i915#11151] / [i915#7828]) -> ([SKIP][1605], [SKIP][1606]) ([i915#11151] / [i915#14544] / [i915#7828]) +5 other tests ( 2 skip )
   [1604]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_chamelium_hpd@hdmi-hpd-with-enabled-mode.html
   [1605]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_chamelium_hpd@hdmi-hpd-with-enabled-mode.html
   [1606]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_chamelium_hpd@hdmi-hpd-with-enabled-mode.html

  * igt@kms_content_protection@atomic-hdcp14:
    - shard-rkl:          [SKIP][1607] ([i915#15865]) -> ([SKIP][1608], [SKIP][1609]) ([i915#14544] / [i915#15865])
   [1607]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_content_protection@atomic-hdcp14.html
   [1608]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_content_protection@atomic-hdcp14.html
   [1609]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_content_protection@atomic-hdcp14.html

  * igt@kms_content_protection@dp-mst-lic-type-1:
    - shard-rkl:          [SKIP][1610] ([i915#15330] / [i915#3116]) -> ([SKIP][1611], [SKIP][1612]) ([i915#14544] / [i915#15330] / [i915#3116]) +1 other test ( 2 skip )
   [1610]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@kms_content_protection@dp-mst-lic-type-1.html
   [1611]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_content_protection@dp-mst-lic-type-1.html
   [1612]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_content_protection@dp-mst-lic-type-1.html

  * igt@kms_content_protection@dp-mst-type-1-suspend-resume:
    - shard-rkl:          [SKIP][1613] ([i915#15330]) -> ([SKIP][1614], [SKIP][1615]) ([i915#14544] / [i915#15330])
   [1613]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_content_protection@dp-mst-type-1-suspend-resume.html
   [1614]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_content_protection@dp-mst-type-1-suspend-resume.html
   [1615]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_content_protection@dp-mst-type-1-suspend-resume.html

  * igt@kms_cursor_crc@cursor-onscreen-max-size:
    - shard-rkl:          [SKIP][1616] ([i915#14544] / [i915#3555]) -> ([SKIP][1617], [SKIP][1618]) ([i915#3555]) +1 other test ( 2 skip )
   [1616]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_cursor_crc@cursor-onscreen-max-size.html
   [1617]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_crc@cursor-onscreen-max-size.html
   [1618]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_cursor_crc@cursor-onscreen-max-size.html

  * igt@kms_cursor_crc@cursor-random-512x170:
    - shard-rkl:          [SKIP][1619] ([i915#13049]) -> ([SKIP][1620], [SKIP][1621]) ([i915#13049] / [i915#14544]) +1 other test ( 2 skip )
   [1619]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_cursor_crc@cursor-random-512x170.html
   [1620]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_crc@cursor-random-512x170.html
   [1621]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_cursor_crc@cursor-random-512x170.html

  * igt@kms_cursor_crc@cursor-rapid-movement-32x32:
    - shard-rkl:          [SKIP][1622] ([i915#3555]) -> ([SKIP][1623], [SKIP][1624]) ([i915#14544] / [i915#3555])
   [1622]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_cursor_crc@cursor-rapid-movement-32x32.html
   [1623]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_crc@cursor-rapid-movement-32x32.html
   [1624]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_crc@cursor-rapid-movement-32x32.html

  * igt@kms_cursor_crc@cursor-sliding-128x42@pipe-d-hdmi-a-1:
    - shard-tglu:         [FAIL][1625] ([i915#13566]) -> ([PASS][1626], [FAIL][1627]) ([i915#13566]) +5 other tests ( 1 fail, 1 pass )
   [1625]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-7/igt@kms_cursor_crc@cursor-sliding-128x42@pipe-d-hdmi-a-1.html
   [1626]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_cursor_crc@cursor-sliding-128x42@pipe-d-hdmi-a-1.html
   [1627]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_cursor_crc@cursor-sliding-128x42@pipe-d-hdmi-a-1.html

  * igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy:
    - shard-rkl:          [SKIP][1628] ([i915#17428]) -> ([SKIP][1629], [SKIP][1630]) ([i915#14544] / [i915#17428]) +59 other tests ( 2 skip )
   [1628]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy.html
   [1629]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy.html
   [1630]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy.html

  * igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions:
    - shard-rkl:          [SKIP][1631] ([i915#4103]) -> ([SKIP][1632], [SKIP][1633]) ([i915#14544] / [i915#4103])
   [1631]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions.html
   [1632]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions.html
   [1633]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions.html

  * igt@kms_display_modes@extended-mode-basic:
    - shard-rkl:          [SKIP][1634] ([i915#13691]) -> ([SKIP][1635], [SKIP][1636]) ([i915#13691] / [i915#14544])
   [1634]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-4/igt@kms_display_modes@extended-mode-basic.html
   [1635]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_display_modes@extended-mode-basic.html
   [1636]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_display_modes@extended-mode-basic.html

  * igt@kms_dither@fb-8bpc-vs-panel-6bpc:
    - shard-dg2:          [SKIP][1637] ([i915#3555]) -> ([SKIP][1638], [PASS][1639]) ([i915#3555])
   [1637]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-4/igt@kms_dither@fb-8bpc-vs-panel-6bpc.html
   [1638]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_dither@fb-8bpc-vs-panel-6bpc.html
   [1639]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_dither@fb-8bpc-vs-panel-6bpc.html

  * igt@kms_dp_link_training@uhbr-mst:
    - shard-rkl:          [SKIP][1640] ([i915#13748]) -> ([SKIP][1641], [SKIP][1642]) ([i915#13748] / [i915#14544])
   [1640]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@kms_dp_link_training@uhbr-mst.html
   [1641]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_dp_link_training@uhbr-mst.html
   [1642]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_dp_link_training@uhbr-mst.html

  * igt@kms_dp_link_training@uhbr-sst-tbtalt-train:
    - shard-rkl:          [SKIP][1643] ([i915#17285]) -> ([SKIP][1644], [SKIP][1645]) ([i915#14544] / [i915#17285])
   [1643]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.html
   [1644]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.html
   [1645]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.html

  * igt@kms_dsc@dsc-with-formats-ultrajoiner:
    - shard-rkl:          [SKIP][1646] ([i915#16361]) -> [SKIP][1647] ([i915#14544] / [i915#16361])
   [1646]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_dsc@dsc-with-formats-ultrajoiner.html
   [1647]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_dsc@dsc-with-formats-ultrajoiner.html

  * igt@kms_dsc@dsc-with-output-formats:
    - shard-rkl:          [SKIP][1648] ([i915#14544] / [i915#16361]) -> ([SKIP][1649], [SKIP][1650]) ([i915#16361]) +1 other test ( 2 skip )
   [1648]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_dsc@dsc-with-output-formats.html
   [1649]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_dsc@dsc-with-output-formats.html
   [1650]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_dsc@dsc-with-output-formats.html

  * igt@kms_dsc@dsc-with-output-formats-with-bpc-ultrajoiner:
    - shard-rkl:          [SKIP][1651] ([i915#16361]) -> ([SKIP][1652], [SKIP][1653]) ([i915#14544] / [i915#16361]) +1 other test ( 2 skip )
   [1651]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@kms_dsc@dsc-with-output-formats-with-bpc-ultrajoiner.html
   [1652]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_dsc@dsc-with-output-formats-with-bpc-ultrajoiner.html
   [1653]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_dsc@dsc-with-output-formats-with-bpc-ultrajoiner.html

  * igt@kms_feature_discovery@chamelium:
    - shard-rkl:          [SKIP][1654] ([i915#14544] / [i915#16084]) -> ([SKIP][1655], [SKIP][1656]) ([i915#16084])
   [1654]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_feature_discovery@chamelium.html
   [1655]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_feature_discovery@chamelium.html
   [1656]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_feature_discovery@chamelium.html

  * igt@kms_feature_discovery@dp-mst:
    - shard-rkl:          [SKIP][1657] ([i915#16599]) -> ([SKIP][1658], [SKIP][1659]) ([i915#14544] / [i915#16599])
   [1657]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@kms_feature_discovery@dp-mst.html
   [1658]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_feature_discovery@dp-mst.html
   [1659]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_feature_discovery@dp-mst.html

  * igt@kms_flip@2x-flip-vs-panning:
    - shard-rkl:          [SKIP][1660] ([i915#9934]) -> ([SKIP][1661], [SKIP][1662]) ([i915#14544] / [i915#9934]) +5 other tests ( 2 skip )
   [1660]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_flip@2x-flip-vs-panning.html
   [1661]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_flip@2x-flip-vs-panning.html
   [1662]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_flip@2x-flip-vs-panning.html

  * igt@kms_flip@2x-flip-vs-panning-vs-hang:
    - shard-rkl:          [SKIP][1663] ([i915#14544] / [i915#9934]) -> [SKIP][1664] ([i915#9934])
   [1663]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_flip@2x-flip-vs-panning-vs-hang.html
   [1664]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_flip@2x-flip-vs-panning-vs-hang.html

  * igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-downscaling:
    - shard-rkl:          [SKIP][1665] ([i915#15643]) -> ([SKIP][1666], [SKIP][1667]) ([i915#14544] / [i915#15643]) +2 other tests ( 2 skip )
   [1665]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-downscaling.html
   [1666]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-downscaling.html
   [1667]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-downscaling.html

  * igt@kms_frontbuffer_tracking@fbchdr-rgb101010-draw-mmap-gtt:
    - shard-glk:          [SKIP][1668] ([i915#17517]) -> ([PASS][1669], [SKIP][1670]) ([i915#17517]) +5 other tests ( 1 pass, 1 skip )
   [1668]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk2/igt@kms_frontbuffer_tracking@fbchdr-rgb101010-draw-mmap-gtt.html
   [1669]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_frontbuffer_tracking@fbchdr-rgb101010-draw-mmap-gtt.html
   [1670]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@fbchdr-rgb101010-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw-mmap-cpu:
    - shard-rkl:          [SKIP][1671] ([i915#14544] / [i915#15102]) -> ([SKIP][1672], [SKIP][1673]) ([i915#15102]) +9 other tests ( 2 skip )
   [1671]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw-mmap-cpu.html
   [1672]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw-mmap-cpu.html
   [1673]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw-mmap-cpu.html

  * igt@kms_frontbuffer_tracking@fbcpsr-tiling-4:
    - shard-rkl:          [SKIP][1674] ([i915#5439]) -> ([SKIP][1675], [SKIP][1676]) ([i915#14544] / [i915#5439])
   [1674]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.html
   [1675]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.html
   [1676]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-cur-indfb-draw-render:
    - shard-rkl:          [SKIP][1677] ([i915#15102]) -> [SKIP][1678] ([i915#14544] / [i915#15102])
   [1677]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-cur-indfb-draw-render.html
   [1678]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-cur-indfb-draw-render.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-cur-indfb-draw-pwrite:
    - shard-rkl:          [SKIP][1679] ([i915#17428]) -> [SKIP][1680] ([i915#14544] / [i915#17428]) +2 other tests skip
   [1679]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-cur-indfb-draw-pwrite.html
   [1680]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-cur-indfb-draw-pwrite.html

  * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-pri-indfb-draw-mmap-cpu:
    - shard-rkl:          [SKIP][1681] ([i915#14544] / [i915#17428]) -> [SKIP][1682] ([i915#17428]) +5 other tests skip
   [1681]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-pri-indfb-draw-mmap-cpu.html
   [1682]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-pri-indfb-draw-mmap-cpu.html

  * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-cpu:
    - shard-dg2:          [SKIP][1683] ([i915#15989]) -> ([SKIP][1684], [PASS][1685]) ([i915#15989]) +2 other tests ( 1 pass, 1 skip )
   [1683]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-6/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-cpu.html
   [1684]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-cpu.html
   [1685]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-cpu.html

  * igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-shrfb-pgflip-blt:
    - shard-rkl:          [SKIP][1686] ([i915#14544] / [i915#17428]) -> ([SKIP][1687], [SKIP][1688]) ([i915#17428]) +10 other tests ( 2 skip )
   [1686]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-shrfb-pgflip-blt.html
   [1687]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-shrfb-pgflip-blt.html
   [1688]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-shrfb-pgflip-blt.html

  * igt@kms_frontbuffer_tracking@hdr-farfromfence-mmap-gtt:
    - shard-rkl:          [SKIP][1689] ([i915#15989]) -> ([SKIP][1690], [PASS][1691]) ([i915#15989]) +11 other tests ( 1 pass, 1 skip )
   [1689]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_frontbuffer_tracking@hdr-farfromfence-mmap-gtt.html
   [1690]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@hdr-farfromfence-mmap-gtt.html
   [1691]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-farfromfence-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@psr-1p-primscrn-shrfb-msflip-blt:
    - shard-rkl:          [SKIP][1692] ([i915#14544] / [i915#15102]) -> [SKIP][1693] ([i915#15102]) +5 other tests skip
   [1692]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-1p-primscrn-shrfb-msflip-blt.html
   [1693]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_frontbuffer_tracking@psr-1p-primscrn-shrfb-msflip-blt.html

  * igt@kms_frontbuffer_tracking@psr-2p-primscrn-cur-indfb-draw-mmap-wc:
    - shard-rkl:          [SKIP][1694] ([i915#14544] / [i915#17428] / [i915#1825]) -> [SKIP][1695] ([i915#17428] / [i915#1825]) +1 other test skip
   [1694]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-2p-primscrn-cur-indfb-draw-mmap-wc.html
   [1695]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_frontbuffer_tracking@psr-2p-primscrn-cur-indfb-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt:
    - shard-rkl:          [SKIP][1696] ([i915#17428] / [i915#1825]) -> ([SKIP][1697], [SKIP][1698]) ([i915#14544] / [i915#17428] / [i915#1825]) +6 other tests ( 2 skip )
   [1696]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-4/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt.html
   [1697]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt.html
   [1698]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt.html

  * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-cur-indfb-draw-mmap-wc:
    - shard-rkl:          [SKIP][1699] ([i915#14544] / [i915#17428] / [i915#1825]) -> ([SKIP][1700], [SKIP][1701]) ([i915#17428] / [i915#1825])
   [1699]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-cur-indfb-draw-mmap-wc.html
   [1700]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-cur-indfb-draw-mmap-wc.html
   [1701]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-cur-indfb-draw-mmap-wc.html

  * igt@kms_frontbuffer_tracking@psr-indfb-scaledprimary:
    - shard-rkl:          [SKIP][1702] ([i915#15102]) -> ([SKIP][1703], [SKIP][1704]) ([i915#14544] / [i915#15102]) +32 other tests ( 2 skip )
   [1702]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_frontbuffer_tracking@psr-indfb-scaledprimary.html
   [1703]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@psr-indfb-scaledprimary.html
   [1704]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-indfb-scaledprimary.html

  * igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery:
    - shard-dg2:          [ABORT][1705] ([i915#17844]) -> ([SKIP][1706], [ABORT][1707]) ([i915#17357] / [i915#17844])
   [1705]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-8/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.html
   [1706]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.html
   [1707]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.html
    - shard-rkl:          [ABORT][1708] ([i915#15132]) -> [FAIL][1709] ([i915#17122] / [i915#17137])
   [1708]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-4/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.html
   [1709]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.html

  * igt@kms_hdr@static-toggle:
    - shard-rkl:          [SKIP][1710] ([i915#16644] / [i915#3555] / [i915#8228]) -> ([PASS][1711], [SKIP][1712]) ([i915#16644] / [i915#3555] / [i915#8228])
   [1710]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_hdr@static-toggle.html
   [1711]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_hdr@static-toggle.html
   [1712]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_hdr@static-toggle.html

  * igt@kms_joiner@basic-force-ultra-joiner:
    - shard-rkl:          [SKIP][1713] ([i915#15458]) -> ([SKIP][1714], [SKIP][1715]) ([i915#14544] / [i915#15458])
   [1713]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@kms_joiner@basic-force-ultra-joiner.html
   [1714]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_joiner@basic-force-ultra-joiner.html
   [1715]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_joiner@basic-force-ultra-joiner.html

  * igt@kms_pipe_b_c_ivb@disable-pipe-b-enable-pipe-c:
    - shard-rkl:          [SKIP][1716] ([i915#14544] / [i915#17455]) -> [SKIP][1717] ([i915#17455]) +1 other test skip
   [1716]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_pipe_b_c_ivb@disable-pipe-b-enable-pipe-c.html
   [1717]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_pipe_b_c_ivb@disable-pipe-b-enable-pipe-c.html

  * igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes:
    - shard-rkl:          [SKIP][1718] ([i915#17455]) -> ([SKIP][1719], [SKIP][1720]) ([i915#14544] / [i915#17455])
   [1718]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes.html
   [1719]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes.html
   [1720]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes.html

  * igt@kms_pipe_stress@stress-xrgb8888-ytiled:
    - shard-glk:          [DMESG-WARN][1721] ([i915#118]) -> [DMESG-FAIL][1722] ([i915#118])
   [1721]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-glk1/igt@kms_pipe_stress@stress-xrgb8888-ytiled.html
   [1722]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_pipe_stress@stress-xrgb8888-ytiled.html

  * igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier-source-clamping:
    - shard-rkl:          [SKIP][1723] ([i915#15709]) -> ([SKIP][1724], [SKIP][1725]) ([i915#14544] / [i915#15709]) +4 other tests ( 2 skip )
   [1723]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier-source-clamping.html
   [1724]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier-source-clamping.html
   [1725]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier-source-clamping.html

  * igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier:
    - shard-rkl:          [SKIP][1726] ([i915#14544] / [i915#15709]) -> ([SKIP][1727], [SKIP][1728]) ([i915#15709]) +1 other test ( 2 skip )
   [1726]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier.html
   [1727]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier.html
   [1728]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier.html

  * igt@kms_plane_multiple@2x-tiling-y:
    - shard-rkl:          [SKIP][1729] ([i915#13958]) -> ([SKIP][1730], [SKIP][1731]) ([i915#13958] / [i915#14544])
   [1729]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@kms_plane_multiple@2x-tiling-y.html
   [1730]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_plane_multiple@2x-tiling-y.html
   [1731]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_plane_multiple@2x-tiling-y.html

  * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation:
    - shard-rkl:          [SKIP][1732] ([i915#15329] / [i915#17832] / [i915#3555]) -> ([SKIP][1733], [SKIP][1734]) ([i915#14544] / [i915#15329] / [i915#17832] / [i915#3555])
   [1732]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation.html
   [1733]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation.html
   [1734]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation.html

  * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-b:
    - shard-rkl:          [SKIP][1735] ([i915#15329]) -> ([SKIP][1736], [SKIP][1737]) ([i915#14544] / [i915#15329]) +1 other test ( 2 skip )
   [1735]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-b.html
   [1736]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-b.html
   [1737]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-b.html

  * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-c:
    - shard-rkl:          [SKIP][1738] ([i915#15329] / [i915#17832]) -> ([SKIP][1739], [SKIP][1740]) ([i915#14544] / [i915#15329] / [i915#17832])
   [1738]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-c.html
   [1739]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-c.html
   [1740]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-c.html

  * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled:
    - shard-rkl:          [SKIP][1741] ([i915#14544] / [i915#17832]) -> ([SKIP][1742], [SKIP][1743]) ([i915#17832])
   [1741]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled.html
   [1742]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled.html
   [1743]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled.html

  * igt@kms_pm_backlight@fade-with-dpms:
    - shard-rkl:          [SKIP][1744] ([i915#12343] / [i915#5354]) -> ([SKIP][1745], [SKIP][1746]) ([i915#12343] / [i915#14544] / [i915#5354])
   [1744]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-8/igt@kms_pm_backlight@fade-with-dpms.html
   [1745]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_pm_backlight@fade-with-dpms.html
   [1746]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_pm_backlight@fade-with-dpms.html

  * igt@kms_pm_dc@dc5-pageflip-negative:
    - shard-rkl:          [SKIP][1747] ([i915#9685]) -> ([SKIP][1748], [SKIP][1749]) ([i915#14544] / [i915#9685])
   [1747]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_pm_dc@dc5-pageflip-negative.html
   [1748]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_pm_dc@dc5-pageflip-negative.html
   [1749]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_pm_dc@dc5-pageflip-negative.html

  * igt@kms_pm_lpsp@kms-lpsp:
    - shard-rkl:          [SKIP][1750] ([i915#9340]) -> ([SKIP][1751], [SKIP][1752]) ([i915#3828] / [i915#9340])
   [1750]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-4/igt@kms_pm_lpsp@kms-lpsp.html
   [1751]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_pm_lpsp@kms-lpsp.html
   [1752]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_pm_lpsp@kms-lpsp.html

  * igt@kms_pm_rpm@dpms-lpsp:
    - shard-dg2:          [SKIP][1753] ([i915#15073]) -> ([PASS][1754], [SKIP][1755]) ([i915#15073])
   [1753]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-6/igt@kms_pm_rpm@dpms-lpsp.html
   [1754]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_pm_rpm@dpms-lpsp.html
   [1755]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_pm_rpm@dpms-lpsp.html
    - shard-rkl:          [SKIP][1756] ([i915#14544] / [i915#15073]) -> ([SKIP][1757], [PASS][1758]) ([i915#15073])
   [1756]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_pm_rpm@dpms-lpsp.html
   [1757]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_pm_rpm@dpms-lpsp.html
   [1758]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_pm_rpm@dpms-lpsp.html

  * igt@kms_pm_rpm@dpms-non-lpsp:
    - shard-dg1:          [SKIP][1759] ([i915#15073]) -> ([PASS][1760], [SKIP][1761]) ([i915#15073])
   [1759]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg1-14/igt@kms_pm_rpm@dpms-non-lpsp.html
   [1760]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_pm_rpm@dpms-non-lpsp.html
   [1761]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_pm_rpm@dpms-non-lpsp.html

  * igt@kms_pm_rpm@modeset-non-lpsp:
    - shard-rkl:          [SKIP][1762] ([i915#15073]) -> ([PASS][1763], [SKIP][1764]) ([i915#15073])
   [1762]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_pm_rpm@modeset-non-lpsp.html
   [1763]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_pm_rpm@modeset-non-lpsp.html
   [1764]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_pm_rpm@modeset-non-lpsp.html

  * igt@kms_pm_rpm@modeset-non-lpsp-stress:
    - shard-tglu:         [SKIP][1765] ([i915#17764]) -> [SKIP][1766] ([i915#15073])
   [1765]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-tglu-10/igt@kms_pm_rpm@modeset-non-lpsp-stress.html
   [1766]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_pm_rpm@modeset-non-lpsp-stress.html

  * igt@kms_pm_rpm@system-suspend-idle:
    - shard-dg2:          [ABORT][1767] ([i915#17844]) -> ([ABORT][1768], [INCOMPLETE][1769]) ([i915#14419] / [i915#17844])
   [1767]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-11/igt@kms_pm_rpm@system-suspend-idle.html
   [1768]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_pm_rpm@system-suspend-idle.html
   [1769]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_pm_rpm@system-suspend-idle.html

  * igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area:
    - shard-rkl:          [SKIP][1770] ([i915#11520]) -> [SKIP][1771] ([i915#11520] / [i915#14544])
   [1770]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area.html
   [1771]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area.html

  * igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area:
    - shard-rkl:          [SKIP][1772] ([i915#11520]) -> ([SKIP][1773], [SKIP][1774]) ([i915#11520] / [i915#14544]) +7 other tests ( 2 skip )
   [1772]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-5/igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area.html
   [1773]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area.html
   [1774]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area.html

  * igt@kms_psr2_sf@pr-cursor-plane-move-continuous-sf:
    - shard-rkl:          [SKIP][1775] ([i915#11520] / [i915#14544]) -> [SKIP][1776] ([i915#11520]) +1 other test skip
   [1775]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_psr2_sf@pr-cursor-plane-move-continuous-sf.html
   [1776]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_psr2_sf@pr-cursor-plane-move-continuous-sf.html

  * igt@kms_psr@fbc-psr2-dpms:
    - shard-rkl:          [SKIP][1777] ([i915#1072] / [i915#14544] / [i915#9732]) -> ([SKIP][1778], [SKIP][1779]) ([i915#1072] / [i915#9732])
   [1777]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_psr@fbc-psr2-dpms.html
   [1778]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_psr@fbc-psr2-dpms.html
   [1779]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_psr@fbc-psr2-dpms.html

  * igt@kms_psr@pr-sprite-plane-move:
    - shard-rkl:          [SKIP][1780] ([i915#1072] / [i915#9732]) -> [SKIP][1781] ([i915#1072] / [i915#14544] / [i915#9732])
   [1780]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@kms_psr@pr-sprite-plane-move.html
   [1781]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr@pr-sprite-plane-move.html

  * igt@kms_psr@psr-sprite-plane-onoff:
    - shard-rkl:          [SKIP][1782] ([i915#1072] / [i915#9732]) -> ([SKIP][1783], [SKIP][1784]) ([i915#1072] / [i915#14544] / [i915#9732]) +13 other tests ( 2 skip )
   [1782]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_psr@psr-sprite-plane-onoff.html
   [1783]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr@psr-sprite-plane-onoff.html
   [1784]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_psr@psr-sprite-plane-onoff.html

  * igt@kms_psr@psr2-cursor-plane-move:
    - shard-rkl:          [SKIP][1785] ([i915#1072] / [i915#14544] / [i915#9732]) -> [SKIP][1786] ([i915#1072] / [i915#9732]) +1 other test skip
   [1785]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_psr@psr2-cursor-plane-move.html
   [1786]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_psr@psr2-cursor-plane-move.html

  * igt@kms_psr_stress_test@flip-primary-invalidate-overlay:
    - shard-rkl:          [SKIP][1787] ([i915#14544] / [i915#15949]) -> ([SKIP][1788], [SKIP][1789]) ([i915#15949])
   [1787]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_psr_stress_test@flip-primary-invalidate-overlay.html
   [1788]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_psr_stress_test@flip-primary-invalidate-overlay.html
   [1789]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_psr_stress_test@flip-primary-invalidate-overlay.html

  * igt@kms_rotation_crc@bad-tiling:
    - shard-dg2:          [SKIP][1790] ([i915#15867]) -> [SKIP][1791] ([i915#12755] / [i915#15867])
   [1790]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-11/igt@kms_rotation_crc@bad-tiling.html
   [1791]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_rotation_crc@bad-tiling.html

  * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270:
    - shard-dg2:          [SKIP][1792] ([i915#12755] / [i915#15867] / [i915#5190]) -> [SKIP][1793] ([i915#15867] / [i915#5190])
   [1792]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-dg2-4/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270.html
   [1793]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270.html

  * igt@kms_vrr@flip-dpms:
    - shard-rkl:          [SKIP][1794] ([i915#15243] / [i915#3555]) -> ([SKIP][1795], [SKIP][1796]) ([i915#14544] / [i915#15243] / [i915#3555])
   [1794]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-7/igt@kms_vrr@flip-dpms.html
   [1795]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_vrr@flip-dpms.html
   [1796]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_vrr@flip-dpms.html

  * igt@kms_vrr@negative-basic:
    - shard-rkl:          [SKIP][1797] ([i915#3555] / [i915#9906]) -> ([SKIP][1798], [SKIP][1799]) ([i915#14544] / [i915#3555] / [i915#9906])
   [1797]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-3/igt@kms_vrr@negative-basic.html
   [1798]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_vrr@negative-basic.html
   [1799]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_vrr@negative-basic.html

  * igt@kms_vrr@seamless-rr-switch-vrr:
    - shard-rkl:          [SKIP][1800] ([i915#14544] / [i915#9906]) -> [SKIP][1801] ([i915#9906])
   [1800]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@kms_vrr@seamless-rr-switch-vrr.html
   [1801]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_vrr@seamless-rr-switch-vrr.html

  * igt@perf@mi-rpc:
    - shard-rkl:          [SKIP][1802] ([i915#14544] / [i915#2434]) -> [SKIP][1803] ([i915#2434])
   [1802]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-6/igt@perf@mi-rpc.html
   [1803]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@perf@mi-rpc.html

  * igt@prime_udl@share-import-addfb:
    - shard-rkl:          [SKIP][1804] ([i915#16420]) -> ([SKIP][1805], [SKIP][1806]) ([i915#14544] / [i915#16420])
   [1804]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-4/igt@prime_udl@share-import-addfb.html
   [1805]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@prime_udl@share-import-addfb.html
   [1806]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@prime_udl@share-import-addfb.html

  * igt@prime_vgem@fence-flip-hang:
    - shard-rkl:          [SKIP][1807] ([i915#17448] / [i915#3708]) -> ([SKIP][1808], [SKIP][1809]) ([i915#14544] / [i915#17448] / [i915#3708])
   [1807]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9211/shard-rkl-2/igt@prime_vgem@fence-flip-hang.html
   [1808]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@prime_vgem@fence-flip-hang.html
   [1809]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@prime_vgem@fence-flip-hang.html

  
  {name}: This element is suppressed. This means it is ignored when computing
          the status of the difference (SUCCESS, WARNING, or FAILURE).

  [i915#10055]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10055
  [i915#10056]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10056
  [i915#10307]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10307
  [i915#10434]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10434
  [i915#10647]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10647
  [i915#1072]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072
  [i915#10959]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10959
  [i915#11078]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11078
  [i915#11151]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11151
  [i915#11520]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11520
  [i915#11527]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11527
  [i915#11680]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11680
  [i915#11681]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11681
  [i915#118]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/118
  [i915#12169]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12169
  [i915#12193]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12193
  [i915#12276]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12276
  [i915#12313]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12313
  [i915#12314]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12314
  [i915#12316]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12316
  [i915#12343]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343
  [i915#12358]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12358
  [i915#12454]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12454
  [i915#12712]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12712
  [i915#12745]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12745
  [i915#12755]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12755
  [i915#12805]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12805
  [i915#13026]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13026
  [i915#13027]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13027
  [i915#13046]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13046
  [i915#13049]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13049
  [i915#13179]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13179
  [i915#13356]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13356
  [i915#13363]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13363
  [i915#13398]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13398
  [i915#13520]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13520
  [i915#13566]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13566
  [i915#13691]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13691
  [i915#13705]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13705
  [i915#13717]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13717
  [i915#13748]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13748
  [i915#13781]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13781
  [i915#13809]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13809
  [i915#13958]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13958
  [i915#14073]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14073
  [i915#14098]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14098
  [i915#14118]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14118
  [i915#14152]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14152
  [i915#14259]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14259
  [i915#14412]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14412
  [i915#14419]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14419
  [i915#14544]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544
  [i915#14586]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14586
  [i915#14694]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14694
  [i915#14702]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14702
  [i915#14712]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14712
  [i915#14888]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14888
  [i915#15073]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15073
  [i915#15102]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15102
  [i915#15104]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15104
  [i915#15132]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15132
  [i915#15243]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15243
  [i915#15329]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15329
  [i915#15330]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15330
  [i915#15342]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15342
  [i915#15403]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15403
  [i915#15436]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15436
  [i915#15454]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15454
  [i915#15458]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15458
  [i915#15460]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15460
  [i915#15479]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15479
  [i915#15481]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15481
  [i915#15500]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15500
  [i915#15539]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15539
  [i915#15582]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15582
  [i915#15638]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15638
  [i915#15643]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15643
  [i915#15662]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15662
  [i915#15672]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15672
  [i915#15678]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15678
  [i915#15709]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15709
  [i915#15722]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15722
  [i915#15733]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15733
  [i915#15804]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15804
  [i915#15840]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15840
  [i915#15865]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15865
  [i915#15867]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15867
  [i915#15949]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15949
  [i915#15989]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15989
  [i915#15990]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15990
  [i915#15991]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15991
  [i915#16056]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16056
  [i915#16080]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16080
  [i915#16081]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16081
  [i915#16084]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16084
  [i915#16112]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16112
  [i915#16119]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16119
  [i915#16166]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16166
  [i915#16182]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16182
  [i915#16184]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16184
  [i915#16193]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16193
  [i915#16226]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16226
  [i915#16348]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16348
  [i915#16361]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16361
  [i915#16386]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16386
  [i915#16420]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16420
  [i915#16451]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16451
  [i915#16464]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16464
  [i915#16471]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16471
  [i915#16472]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16472
  [i915#16479]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16479
  [i915#16518]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16518
  [i915#16593]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16593
  [i915#16599]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16599
  [i915#16600]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16600
  [i915#16644]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16644
  [i915#16680]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16680
  [i915#16867]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16867
  [i915#16914]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16914
  [i915#16938]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16938
  [i915#16990]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16990
  [i915#17037]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17037
  [i915#17076]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17076
  [i915#17099]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17099
  [i915#17101]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17101
  [i915#17104]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17104
  [i915#17108]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17108
  [i915#17119]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17119
  [i915#17122]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17122
  [i915#17133]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17133
  [i915#17137]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17137
  [i915#17146]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17146
  [i915#17150]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17150
  [i915#17158]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17158
  [i915#17176]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17176
  [i915#17183]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17183
  [i915#17188]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17188
  [i915#17190]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17190
  [i915#17213]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17213
  [i915#17224]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17224
  [i915#17276]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17276
  [i915#17285]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17285
  [i915#17291]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17291
  [i915#17292]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17292
  [i915#17295]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17295
  [i915#17357]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17357
  [i915#17416]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17416
  [i915#17427]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17427
  [i915#17428]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428
  [i915#17430]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17430
  [i915#17431]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17431
  [i915#17432]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17432
  [i915#17434]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17434
  [i915#17444]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17444
  [i915#17445]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17445
  [i915#17448]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17448
  [i915#17450]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17450
  [i915#17452]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17452
  [i915#17454]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17454
  [i915#17455]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17455
  [i915#17457]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17457
  [i915#17458]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17458
  [i915#17462]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462
  [i915#17463]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17463
  [i915#17465]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17465
  [i915#17467]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17467
  [i915#17477]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17477
  [i915#17478]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17478
  [i915#17479]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17479
  [i915#17480]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17480
  [i915#17481]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17481
  [i915#17482]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17482
  [i915#17483]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17483
  [i915#17484]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17484
  [i915#17485]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17485
  [i915#17488]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17488
  [i915#17489]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17489
  [i915#17490]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17490
  [i915#17491]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17491
  [i915#17492]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17492
  [i915#17493]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17493
  [i915#17494]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17494
  [i915#17495]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17495
  [i915#17496]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17496
  [i915#17497]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17497
  [i915#17498]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17498
  [i915#17499]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17499
  [i915#17500]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17500
  [i915#17501]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17501
  [i915#17502]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17502
  [i915#17503]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17503
  [i915#17504]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17504
  [i915#17505]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17505
  [i915#17507]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17507
  [i915#17508]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17508
  [i915#17509]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17509
  [i915#17510]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17510
  [i915#17512]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17512
  [i915#17515]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17515
  [i915#17516]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17516
  [i915#17517]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17517
  [i915#17520]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17520
  [i915#17521]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17521
  [i915#17522]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17522
  [i915#17523]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17523
  [i915#17524]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17524
  [i915#17525]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17525
  [i915#17526]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17526
  [i915#17527]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17527
  [i915#17528]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17528
  [i915#17529]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17529
  [i915#17530]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17530
  [i915#17532]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17532
  [i915#17533]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17533
  [i915#17535]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17535
  [i915#17536]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17536
  [i915#17537]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17537
  [i915#17539]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17539
  [i915#17540]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17540
  [i915#17541]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17541
  [i915#17542]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17542
  [i915#17544]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17544
  [i915#17546]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17546
  [i915#17547]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17547
  [i915#17548]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17548
  [i915#17549]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17549
  [i915#17550]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17550
  [i915#17551]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17551
  [i915#17552]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17552
  [i915#17553]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17553
  [i915#17554]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17554
  [i915#17555]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17555
  [i915#17558]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17558
  [i915#17559]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17559
  [i915#17560]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17560
  [i915#17564]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17564
  [i915#17567]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17567
  [i915#17568]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17568
  [i915#17569]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17569
  [i915#17570]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17570
  [i915#17572]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17572
  [i915#17574]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17574
  [i915#17575]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17575
  [i915#17576]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17576
  [i915#17578]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17578
  [i915#17579]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17579
  [i915#17580]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17580
  [i915#17582]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17582
  [i915#17583]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17583
  [i915#17584]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17584
  [i915#17600]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17600
  [i915#17605]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17605
  [i915#17616]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17616
  [i915#17617]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17617
  [i915#17625]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17625
  [i915#17679]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17679
  [i915#17690]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17690
  [i915#17698]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17698
  [i915#17699]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17699
  [i915#17700]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17700
  [i915#17701]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17701
  [i915#17703]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17703
  [i915#17709]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17709
  [i915#17710]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17710
  [i915#17711]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17711
  [i915#17764]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17764
  [i915#17832]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17832
  [i915#17833]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17833
  [i915#17843]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17843
  [i915#17844]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17844
  [i915#17880]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17880
  [i915#17907]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17907
  [i915#17933]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17933
  [i915#1825]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1825
  [i915#2065]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2065
  [i915#2190]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2190
  [i915#2433]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2433
  [i915#2434]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2434
  [i915#2436]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2436
  [i915#2527]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2527
  [i915#2658]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2658
  [i915#280]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/280
  [i915#2856]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2856
  [i915#3116]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3116
  [i915#3281]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3281
  [i915#3282]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3282
  [i915#3291]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3291
  [i915#3297]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3297
  [i915#3299]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3299
  [i915#3323]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3323
  [i915#3359]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3359
  [i915#3539]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3539
  [i915#3555]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555
  [i915#3637]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3637
  [i915#3638]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3638
  [i915#3708]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3708
  [i915#3742]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3742
  [i915#3828]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3828
  [i915#4036]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4036
  [i915#4077]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4077
  [i915#4079]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4079
  [i915#4083]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4083
  [i915#4103]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4103
  [i915#4212]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4212
  [i915#4213]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4213
  [i915#4270]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4270
  [i915#4349]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4349
  [i915#4525]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4525
  [i915#4537]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4537
  [i915#4538]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4538
  [i915#4565]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4565
  [i915#4613]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4613
  [i915#4771]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4771
  [i915#4812]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4812
  [i915#4817]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4817
  [i915#4839]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4839
  [i915#4852]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4852
  [i915#4860]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4860
  [i915#4873]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4873
  [i915#4879]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4879
  [i915#4880]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4880
  [i915#4881]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4881
  [i915#4885]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4885
  [i915#5030]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5030
  [i915#5138]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5138
  [i915#5190]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5190
  [i915#5286]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5286
  [i915#5289]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5289
  [i915#5354]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354
  [i915#5439]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5439
  [i915#5723]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5723
  [i915#6095]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6095
  [i915#6113]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6113
  [i915#6188]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6188
  [i915#6245]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6245
  [i915#6301]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6301
  [i915#6335]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6335
  [i915#6344]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6344
  [i915#6412]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6412
  [i915#6524]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6524
  [i915#658]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/658
  [i915#6590]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6590
  [i915#6621]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6621
  [i915#6805]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6805
  [i915#7276]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7276
  [i915#7443]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7443
  [i915#7697]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7697
  [i915#7707]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7707
  [i915#7828]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7828
  [i915#7882]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7882
  [i915#7975]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7975
  [i915#8228]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8228
  [i915#8381]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8381
  [i915#8399]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8399
  [i915#8411]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8411
  [i915#8428]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8428
  [i915#8430]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8430
  [i915#8555]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8555
  [i915#8623]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8623
  [i915#8708]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8708
  [i915#8808]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8808
  [i915#8812]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8812
  [i915#8814]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8814
  [i915#8821]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8821
  [i915#9041]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9041
  [i915#9323]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9323
  [i915#9340]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9340
  [i915#9561]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9561
  [i915#9683]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9683
  [i915#9685]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9685
  [i915#9688]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9688
  [i915#9723]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9723
  [i915#9732]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9732
  [i915#9808]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9808
  [i915#9809]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9809
  [i915#9812]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9812
  [i915#9833]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9833
  [i915#9906]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9906
  [i915#9934]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9934


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9211 -> IGTPW_16238

  CI-20190529: 20190529
  CI_DRM_19627: e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16238: 16238
  IGT_9211: 9211

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/index.html

--===============2086904181041015822==
Content-Type: text/html; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable


<!DOCTYPE html>
<html xmlns=3D"http://www.w3.org/1999/xhtml">
 <head>
  <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DUTF-8"/>
  <title>Project List - Patchwork</title>
  <style id=3D"css-table-select" type=3D"text/css">
   td { padding: 2pt; }
  </style>
</head>
<body>


<b>Patch Details</b>
<table>
<tr><td><b>Series:</b></td><td>series starting with [1/9] tests/amdgpu/amd_=
fuzzing_kfd: fix skip=3D=3D2 permissive IOCTL handling</td></tr>
<tr><td><b>URL:</b></td><td><a href=3D"https://patchwork.freedesktop.org/se=
ries/179971/">https://patchwork.freedesktop.org/series/179971/</a></td></tr>
<tr><td><b>State:</b></td><td>failure</td></tr>

    <tr><td><b>Details:</b></td><td><a href=3D"https://intel-gfx-ci.01.org/=
tree/drm-tip/IGTPW_16238/index.html">https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9211_full -&gt; IGTPW_16238_full</h1>
<h2>Summary</h2>
<p><strong>FAILURE</strong></p>
<p>Serious unknown changes coming with IGTPW_16238_full absolutely need to =
be<br />
  verified manually.</p>
<p>If you think the reported changes have nothing to do with the changes<br=
 />
  introduced in IGTPW_16238_full, please notify your bug team (I915-ci-infr=
a@lists.freedesktop.org) to allow them<br />
  to document this new failure mode, which will reduce false positives in C=
I.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/index=
.html</p>
<h2>Participating hosts (9 -&gt; 8)</h2>
<p>Missing    (1): shard-snb </p>
<h2>Possible new issues</h2>
<p>Here are the unknown changes that may have been introduced in IGTPW_1623=
8_full:</p>
<h3>IGT changes</h3>
<h4>Possible regressions</h4>
<ul>
<li>
<p>igt@fbdev@read:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-3/igt@fbdev@read.html">PASS</a> -&gt; (<a href=3D"https=
://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@fbdev@read.=
html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg2-8/igt@fbdev@read.html">FAIL</a>)</li>
<li>shard-dg1:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg1-15/igt@fbdev@read.html">PASS</a> -&gt; (<a href=3D"http=
s://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@fbdev@rea=
d.html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-dg1-18/igt@fbdev@read.html">FAIL</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@uevent-hdcp14@pipe-a-dp-2:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@uevent-hd=
cp14@pipe-a-dp-2.html">FAIL</a></li>
</ul>
</li>
<li>
<p>igt@perf_pmu@rc6-suspend:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-1/igt@perf_pmu@rc6-suspend.html">PASS</a> -&gt; (<a hr=
ef=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt=
@perf_pmu@rc6-suspend.html">PASS</a>, <a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@perf_pmu@rc6-suspend.html">FAIL=
</a>)</li>
</ul>
</li>
</ul>
<h4>Warnings</h4>
<ul>
<li>igt@kms_content_protection@uevent-hdcp14:<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-7/igt@kms_content_protection@uevent-hdcp14.html">SKIP</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1586=
5">i915#15865</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@uevent-hdcp14.html">F=
AIL</a></li>
</ul>
</li>
</ul>
<h2>New tests</h2>
<p>New tests have been introduced between IGT_9211_full and IGTPW_16238_ful=
l:</p>
<h3>New IGT tests (3)</h3>
<ul>
<li>
<p>igt@kms_properties@colorop-properties-legacy@pipe-a-hdmi-a-2:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.42] s</li>
</ul>
</li>
<li>
<p>igt@kms_properties@colorop-properties-legacy@pipe-b-hdmi-a-2:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.37] s</li>
</ul>
</li>
<li>
<p>igt@kms_properties@colorop-properties-legacy@pipe-c-hdmi-a-2:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.41] s</li>
</ul>
</li>
</ul>
<h2>Known issues</h2>
<p>Here are the changes found in IGTPW_16238_full that come from known issu=
es:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>
<p>igt@api_intel_bb@crc32:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@api_intel_bb@crc32.html">SKIP</a>=
, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk=
2/igt@api_intel_bb@crc32.html">SKIP</a>) (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/17576">i915#17576</a>)</li>
</ul>
</li>
<li>
<p>igt@api_intel_bb@object-reloc-keep-cache:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@api_intel_bb@object-reloc-keep-c=
ache.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/8411">i915#8411</a>)</li>
</ul>
</li>
<li>
<p>igt@api_intel_bb@object-reloc-purge-cache:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@api_intel_bb@object-reloc-purge-=
cache.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg2-4/igt@api_intel_bb@object-reloc-purge-cache.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8=
411">i915#8411</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@api_intel_bb@object-reloc-purge=
-cache.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-dg1-18/igt@api_intel_bb@object-reloc-purge-cache.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/8411">i915#8411</a>)</li>
</ul>
</li>
<li>
<p>igt@device_reset@cold-reset-bound:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@device_reset@cold-reset-bound.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/11078">i915#11078</a>)</li>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@device_reset@cold-reset-bound.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-glk6/igt@device_reset@cold-reset-bound.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17537">i915#17537</=
a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@device_reset@unbind-cold-reset-rebind:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@device_reset@unbind-cold-reset-=
rebind.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-dg1-18/igt@device_reset@unbind-cold-reset-rebind.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/11078">i915#11078</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@device_reset@unbind-cold-reset-r=
ebind.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg2-5/igt@device_reset@unbind-cold-reset-rebind.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
1078">i915#11078</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_bad_reloc@negative-reloc-bltcopy:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_bad_reloc@negative-reloc-blt=
copy.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/3281">i915#3281</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_caching@read-writes:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_caching@read-writes.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-mtlp-3/igt@gem_caching@read-writes.html">SKIP</a>) (<a href=3D"https://=
gitlab.freedesktop.org/drm/i915/kernel/-/issues/4873">i915#4873</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ccs@block-multicopy-compressed:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@gem_ccs@block-multicopy-compresse=
d.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-glk4/igt@gem_ccs@block-multicopy-compressed.html">SKIP</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17499">i9=
15#17499</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@gem_ccs@block-multicopy-compress=
ed.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/9323">i915#9323</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ccs@block-multicopy-inplace:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_ccs@block-multicopy-inplace.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/17499">i915#17499</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ccs@ctrl-surf-copy-new-ctx:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_ccs@ctrl-surf-copy-new-ctx.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/17499">i915#17499</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ccs@suspend-resume@xmajor-compressed-compfmt0-lmem0-lmem0:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-8/igt@gem_ccs@suspend-resume@xmajor-compressed-compfmt0=
-lmem0-lmem0.html">PASS</a> -&gt; <a href=3D"https://intel-gfx-ci.01.org/tr=
ee/drm-tip/IGTPW_16238/shard-dg2-7/igt@gem_ccs@suspend-resume@xmajor-compre=
ssed-compfmt0-lmem0-lmem0.html">INCOMPLETE</a> (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16348">i915#16348</=
a>)</li>
</ul>
</li>
<li>
<p>igt@gem_close_race@multigpu-basic-process:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@gem_close_race@multigpu-basic-pr=
ocess.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/7697">i915#7697</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_close_race@multigpu-basic-pro=
cess.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17568">i915#17568</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_compute@compute-square:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_compute@compute-square.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17552">i915#17552</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_compute@compute-square.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17552">i915#17552</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_create@create-ext-cpu-access-big:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_create@create-ext-cpu-acces=
s-big.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-mtlp-6/igt@gem_create@create-ext-cpu-access-big.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6=
335">i915#6335</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_create@create-ext-cpu-access-=
big.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/15454">i915#15454</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_create@create-ext-set-pat:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_create@create-ext-set-pat.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17530">i915#17530</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_create@create-ext-set-pat.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/17530">i915#17530</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ctx_freq@sysfs@gt0:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_ctx_freq@sysfs@gt0.html">FAI=
L</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-dg2-8/igt@gem_ctx_freq@sysfs@gt0.html">PASS</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/9561">i915#9561</a>) +1 other t=
est ( 1 fail, 1 pass )</li>
</ul>
</li>
<li>
<p>igt@gem_ctx_isolation@preservation-s3@vecs0:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-5/igt@gem_ctx_isolation@preservation-s3@vecs0.html">PA=
SS</a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-mtlp-3/igt@gem_ctx_isolation@preservation-s3@vecs0.html">FAIL</a>,=
 <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp=
-1/igt@gem_ctx_isolation@preservation-s3@vecs0.html">FAIL</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17176">i915#17176</=
a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ctx_param@set-priority-not-supported:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_ctx_param@set-priority-not-su=
pported.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/17535">i915#17535</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_ctx_param@set-priority-not-su=
pported.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/17444">i915#17444</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ctx_persistence@hang:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_ctx_persistence@hang.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17527">i915#17527</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ctx_persistence@heartbeat-hostile:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_ctx_persistence@heartbeat-hos=
tile.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/8555">i915#8555</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ctx_persistence@heartbeat-stop:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_ctx_persistence@heartbeat-st=
op.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-dg2-8/igt@gem_ctx_persistence@heartbeat-stop.html">SKIP</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8555">i=
915#8555</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_ctx_persistence@heartbeat-s=
top.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-dg1-18/igt@gem_ctx_persistence@heartbeat-stop.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8555"=
>i915#8555</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ctx_sseu@engines:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@gem_ctx_sseu@engines.html">SKIP=
</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard=
-mtlp-7/igt@gem_ctx_sseu@engines.html">SKIP</a>) (<a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/280">i915#280</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ctx_sseu@invalid-args:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_ctx_sseu@invalid-args.html">=
SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-dg2-4/igt@gem_ctx_sseu@invalid-args.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/280">i915#280</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@gem_ctx_sseu@invalid-args.html">=
SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-rkl-7/igt@gem_ctx_sseu@invalid-args.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/280">i915#280</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@gem_ctx_sseu@invalid-args.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-dg1-15/igt@gem_ctx_sseu@invalid-args.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/280">i915#280</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_ctx_sseu@invalid-args.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17496">i915#17496</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gem_ctx_sseu@invalid-args.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17496">i915#17496</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_eio@hibernate:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-2/igt@gem_eio@hibernate.html">PASS</a> -&gt; (<a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@g=
em_eio@hibernate.html">PASS</a>, <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-mtlp-3/igt@gem_eio@hibernate.html">INCOMPLETE</=
a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/171=
90">i915#17190</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/7975">i915#7975</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_eio@in-flight-suspend:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@gem_eio@in-flight-suspend.html"=
>INCOMPLETE</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-mtlp-1/igt@gem_eio@in-flight-suspend.html">INCOMPLETE</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17190">i915=
#17190</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_eio@kms:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_eio@kms.html">DMESG-WARN</a>=
, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl=
-8/igt@gem_eio@kms.html">DMESG-WARN</a>) (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/13363">i915#13363</a>)</li>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-5/igt@gem_eio@kms.html">PASS</a> -&gt; <a href=3D"http=
s://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@gem_eio@k=
ms.html">DMESG-WARN</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/13363">i915#13363</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@bonded-dual:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_exec_balancer@bonded-dual.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-dg2-4/igt@gem_exec_balancer@bonded-dual.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4771">i915#4771=
</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@bonded-pair:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@gem_exec_balancer@bonded-pair.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/4771">i915#4771</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@bonded-sync:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_exec_balancer@bonded-sync.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/4771">i915#4771</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_exec_balancer@bonded-sync.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-dg1-14/igt@gem_exec_balancer@bonded-sync.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4771">i915#4771=
</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@invalid-bonds:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_exec_balancer@invalid-bonds.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/4036">i915#4036</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@gem_exec_balancer@invalid-bonds=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-dg1-17/igt@gem_exec_balancer@invalid-bonds.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4036">i915#=
4036</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@parallel-balancer:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_exec_balancer@parallel-balanc=
er.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/17547">i915#17547</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@parallel-bb-first:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_exec_balancer@parallel-bb-fir=
st.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/17547">i915#17547</a>) +1 other test skip</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gem_exec_balancer@parallel-bb-firs=
t.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/17547">i915#17547</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@parallel-keep-in-fence:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@gem_exec_balancer@parallel-keep=
-in-fence.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-tglu-8/igt@gem_exec_balancer@parallel-keep-in-fence.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/4525">i915#4525</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@parallel-keep-submit-fence:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_exec_balancer@parallel-keep-s=
ubmit-fence.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/4525">i915#4525</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@gem_exec_balancer@parallel-keep-=
submit-fence.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/4525">i915#4525</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@parallel-ordering:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@gem_exec_balancer@parallel-orderi=
ng.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-glk4/igt@gem_exec_balancer@parallel-ordering.html">SKIP</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17547">=
i915#17547</a>) +1 other test ( 2 skip )</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_exec_balancer@parallel-order=
ing.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-rkl-3/igt@gem_exec_balancer@parallel-ordering.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544=
">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/4525">i915#4525</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@parallel-out-fence:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_balancer@parallel-out-f=
ence.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-rkl-2/igt@gem_exec_balancer@parallel-out-fence.html">SKIP</=
a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/452=
5">i915#4525</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@sliced:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_exec_balancer@sliced.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-dg2-8/igt@gem_exec_balancer@sliced.html">SKIP</a>) (<a href=3D"https://=
gitlab.freedesktop.org/drm/i915/kernel/-/issues/4812">i915#4812</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_capture@capture-recoverable:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@gem_exec_capture@capture-recover=
able.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/6344">i915#6344</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_exec_capture@capture-recovera=
ble.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/17711">i915#17711</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_fence@concurrent:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_exec_fence@concurrent.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-mtlp-4/igt@gem_exec_fence@concurrent.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4812">i915#4812</a>) +1=
 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_flush@basic-uc-rw-default:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_exec_flush@basic-uc-rw-defau=
lt.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-dg2-8/igt@gem_exec_flush@basic-uc-rw-default.html">SKIP</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3539">i=
915#3539</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/4852">i915#4852</a>) +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_exec_flush@basic-uc-rw-defa=
ult.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-dg1-14/igt@gem_exec_flush@basic-uc-rw-default.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3539"=
>i915#3539</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/4852">i915#4852</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_params@secure-non-root:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_exec_params@secure-non-root.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/17523">i915#17523</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gem_exec_params@secure-non-root.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/17523">i915#17523</a>) +1 other test skip</li>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@gem_exec_params@secure-non-root.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/17416">i915#17416</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-cpu-gtt-noreloc:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_exec_reloc@basic-cpu-gtt-nor=
eloc.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-dg2-8/igt@gem_exec_reloc@basic-cpu-gtt-noreloc.html">SKIP</=
a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/328=
1">i915#3281</a>) +9 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-cpu-read-noreloc:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_exec_reloc@basic-cpu-read-n=
oreloc.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-mtlp-8/igt@gem_exec_reloc@basic-cpu-read-noreloc.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/3281">i915#3281</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-gtt-wc-noreloc:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_reloc@basic-gtt-wc-nore=
loc.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-rkl-3/igt@gem_exec_reloc@basic-gtt-wc-noreloc.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3281"=
>i915#3281</a>) +7 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_exec_reloc@basic-gtt-wc-nor=
eloc.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-dg1-14/igt@gem_exec_reloc@basic-gtt-wc-noreloc.html">SKIP</=
a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/328=
1">i915#3281</a>) +7 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-range:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@gem_exec_reloc@basic-range.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/3281">i915#3281</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-wc-cpu-noreloc:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gem_exec_reloc@basic-wc-cpu-nore=
loc.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/3281">i915#3281</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-wc-gtt:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_exec_reloc@basic-wc-gtt.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/3281">i915#3281</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-write-gtt-noreloc:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_exec_reloc@basic-write-gtt-n=
oreloc.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-rkl-6/igt@gem_exec_reloc@basic-write-gtt-noreloc.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/3281">i915#3281</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_schedule@preempt-queue:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@gem_exec_schedule@preempt-queue=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-mtlp-4/igt@gem_exec_schedule@preempt-queue.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4537">i915#=
4537</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/4812">i915#4812</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_exec_schedule@preempt-queue.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/4537">i915#4537</a> / <a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/4812">i915#4812</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_schedule@reorder-wide:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_exec_schedule@reorder-wide.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-dg2-4/igt@gem_exec_schedule@reorder-wide.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4537">i915#4537=
</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4=
812">i915#4812</a>) +2 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_exec_schedule@reorder-wide.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg1-18/igt@gem_exec_schedule@reorder-wide.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4812">i915#48=
12</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_schedule@semaphore-power:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_schedule@semaphore-power=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/7276">i915#7276</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_exec_schedule@semaphore-powe=
r.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/4812">i915#4812</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_suspend@basic-s0:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-4/igt@gem_exec_suspend@basic-s0.html">PASS</a> -&gt; <a=
 href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/i=
gt@gem_exec_suspend@basic-s0.html">INCOMPLETE</a> (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a>) +1 other =
test incomplete</li>
</ul>
</li>
<li>
<p>igt@gem_fence_thrash@bo-copy:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gem_fence_thrash@bo-copy.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/4860">i915#4860</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_fence_thrash@bo-write-verify-none:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_fence_thrash@bo-write-verif=
y-none.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-dg1-17/igt@gem_fence_thrash@bo-write-verify-none.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/4860">i915#4860</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_fence_thrash@bo-write-verify-x:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_fence_thrash@bo-write-verify=
-x.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-dg2-4/igt@gem_fence_thrash@bo-write-verify-x.html">SKIP</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4860">i=
915#4860</a>) +3 other tests ( 2 skip )</li>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@gem_fence_thrash@bo-write-verify=
-x.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/4860">i915#4860</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_gtt_cpu_tlb:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_gtt_cpu_tlb.html">SKIP</a>,=
 <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp=
-5/igt@gem_gtt_cpu_tlb.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/4077">i915#4077</a>) +5 other tests ( 2 ski=
p )</li>
</ul>
</li>
<li>
<p>igt@gem_huc_copy@huc-copy:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@gem_huc_copy@huc-copy.html">SKIP=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/21=
90">i915#2190</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_evict@dontneed-evict-race:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_lmem_evict@dontneed-evict-rac=
e.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/17605">i915#17605</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_lmem_evict@dontneed-evict-ra=
ce.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/4613">i915#4613</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@basic:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_lmem_swapping@basic.html">SKI=
P</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
7503">i915#17503</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@heavy-multi:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_lmem_swapping@heavy-multi.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/4613">i915#4613</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@heavy-random:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gem_lmem_swapping@heavy-random.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17503">i915#17503</a> / <a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/4613">i915#4613</a>) +4 other tests skip</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_lmem_swapping@heavy-random.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-3/igt@gem_lmem_swapping@heavy-random.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#145=
44</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/4613">i915#4613</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@heavy-verify-random:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_lmem_swapping@heavy-verify-=
random.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-mtlp-5/igt@gem_lmem_swapping@heavy-verify-random.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/4613">i915#4613</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@heavy-verify-random-ccs:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@gem_lmem_swapping@heavy-verify-r=
andom-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/4613">i915#4613</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@massive:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gem_lmem_swapping@massive.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-glk3/igt@gem_lmem_swapping@massive.html">SKIP</a>) (<a href=3D"https://=
gitlab.freedesktop.org/drm/i915/kernel/-/issues/17503">i915#17503</a> / <a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4613">i915#=
4613</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@parallel-random-engines:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_lmem_swapping@parallel-random=
-engines.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/17503">i915#17503</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@parallel-random-verify-ccs:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_lmem_swapping@parallel-rando=
m-verify-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-rkl-3/igt@gem_lmem_swapping@parallel-random-verify-=
ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/4613">i915#4613</a>) +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_lmem_swapping@parallel-rand=
om-verify-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-dg1-18/igt@gem_lmem_swapping@parallel-random-verif=
y-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/12193">i915#12193</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@parallel-random-verify-ccs@lmem0:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_lmem_swapping@parallel-rand=
om-verify-ccs@lmem0.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/=
tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_lmem_swapping@parallel-random=
-verify-ccs@lmem0.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/4565">i915#4565</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@random:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@gem_lmem_swapping@random.html">=
SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-tglu-10/igt@gem_lmem_swapping@random.html">SKIP</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4613">i915#4613</a>) +1 =
other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_mmap@bad-object:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_mmap@bad-object.html">SKIP<=
/a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-=
dg1-14/igt@gem_mmap@bad-object.html">SKIP</a>) (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/4083">i915#4083</a>) +8 other tests=
 ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_mmap@pf-nonblock:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_mmap@pf-nonblock.html">SKIP<=
/a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/408=
3">i915#4083</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_mmap@short-mmap:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@gem_mmap@short-mmap.html">SKIP<=
/a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-=
mtlp-1/igt@gem_mmap@short-mmap.html">SKIP</a>) (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/4083">i915#4083</a>) +3 other tests=
 ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_mmap_gtt@basic-small-bo-tiledx:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_mmap_gtt@basic-small-bo-tiled=
x.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/4077">i915#4077</a>) +4 other tests skip</li>
</ul>
</li>
<li>
<p>igt@gem_mmap_gtt@basic-write-cpu-read-gtt:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_mmap_gtt@basic-write-cpu-read=
-gtt.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17572">i915#17572</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_mmap_gtt@basic-write-cpu-read-=
gtt.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/17572">i915#17572</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_mmap_gtt@coherency:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_mmap_gtt@coherency.html">SKIP=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17=
582">i915#17582</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@gem_mmap_gtt@coherency.html">SKIP<=
/a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/175=
82">i915#17582</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_mmap_gtt@cpuset-medium-copy-xy:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gem_mmap_gtt@cpuset-medium-copy-=
xy.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-dg2-8/igt@gem_mmap_gtt@cpuset-medium-copy-xy.html">SKIP</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4077">i=
915#4077</a>) +5 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_mmap_gtt@cpuset-medium-copy=
-xy.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-dg1-18/igt@gem_mmap_gtt@cpuset-medium-copy-xy.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4077"=
>i915#4077</a>) +5 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_mmap_gtt@hang-busy:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-5/igt@gem_mmap_gtt@hang-busy.html">PASS</a> -&gt; (<a =
href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/i=
gt@gem_mmap_gtt@hang-busy.html">PASS</a>, <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@gem_mmap_gtt@hang-busy.html=
">INCOMPLETE</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/17933">i915#17933</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_mmap_wc@close:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_mmap_wc@close.html">SKIP</a=
>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg=
2-7/igt@gem_mmap_wc@close.html">SKIP</a>) (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/4083">i915#4083</a>) +7 other tests ( 2 =
skip )</li>
</ul>
</li>
<li>
<p>igt@gem_partial_pwrite_pread@reads:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_partial_pwrite_pread@reads.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-8/igt@gem_partial_pwrite_pread@reads.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3282">i915#3282=
</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_partial_pwrite_pread@reads-snoop:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gem_partial_pwrite_pread@reads-s=
noop.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/3282">i915#3282</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_partial_pwrite_pread@reads-uncached:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_partial_pwrite_pread@reads-u=
ncached.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-dg2-4/igt@gem_partial_pwrite_pread@reads-uncached.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/3282">i915#3282</a>) +5 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_partial_pwrite_pread@reads-=
uncached.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-dg1-18/igt@gem_partial_pwrite_pread@reads-uncached.html=
">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/3282">i915#3282</a>) +7 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_partial_pwrite_pread@write-display:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_partial_pwrite_pread@write-d=
isplay.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/3282">i915#3282</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_partial_pwrite_pread@write-=
display.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-mtlp-4/igt@gem_partial_pwrite_pread@write-display.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/3282">i915#3282</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_partial_pwrite_pread@writes-after-reads-display:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_partial_pwrite_pread@writes-=
after-reads-display.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/3282">i915#3282</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@gem_pread@display:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_pread@display.html">SKIP</a> =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3282">i=
915#3282</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_pread@exhaustion:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@gem_pread@exhaustion.html">WARN<=
/a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/265=
8">i915#2658</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_pwrite@basic-exhaustion:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@gem_pwrite@basic-exhaustion.html">=
WARN</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/14702">i915#14702</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/2658">i915#2658</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_pxp@hw-rejects-pxp-buffer:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_pxp@hw-rejects-pxp-buffer.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-rkl-3/igt@gem_pxp@hw-rejects-pxp-buffer.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13717">i915#137=
17</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@gem_pxp@hw-rejects-pxp-buffer.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/13398">i915#13398</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@gem_pxp@hw-rejects-pxp-buffer.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/13398">i915#13398</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_pxp@regular-baseline-src-copy-readible:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_pxp@regular-baseline-src-cop=
y-readible.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-dg2-4/igt@gem_pxp@regular-baseline-src-copy-readible.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/4270">i915#4270</a>) +2 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_pxp@regular-baseline-src-co=
py-readible.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-dg1-14/igt@gem_pxp@regular-baseline-src-copy-readibl=
e.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/4270">i915#4270</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_pxp@reject-modify-context-protection-off-3:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@gem_pxp@reject-modify-context-pro=
tection-off-3.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-glk4/igt@gem_pxp@reject-modify-context-protection-=
off-3.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17521">i915#17521</a>) +5 other tests ( 2 skip )</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_pxp@reject-modify-context-pro=
tection-off-3.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/4270">i915#4270</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_pxp@reject-modify-context-protection-on:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_pxp@reject-modify-context-pro=
tection-on.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17521">i915#17521</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_pxp@verify-pxp-execution-after-suspend-resume:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_pxp@verify-pxp-execution-afte=
r-suspend-resume.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/17521">i915#17521</a>) +3 other tests skip</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gem_pxp@verify-pxp-execution-after=
-suspend-resume.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/17521">i915#17521</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_render_copy@linear-to-vebox-yf-tiled:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@gem_render_copy@linear-to-vebox-y=
f-tiled.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/5190">i915#5190</a> / <a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/8428">i915#8428</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_render_copy@y-tiled-ccs-to-y-tiled-ccs:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@gem_render_copy@y-tiled-ccs-to-y=
-tiled-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/8428">i915#8428</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_render_copy@y-tiled-ccs-to-yf-tiled-mc-ccs:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_render_copy@y-tiled-ccs-to-yf=
-tiled-mc-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-glk6/igt@gem_render_copy@y-tiled-ccs-to-yf-tiled-m=
c-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17492">i915#17492</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_render_copy@y-tiled-mc-ccs-to-yf-tiled-ccs:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_render_copy@y-tiled-mc-ccs-to=
-yf-tiled-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/17492">i915#17492</a>) +6 other tests skip</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_render_copy@y-tiled-mc-ccs-to-=
yf-tiled-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/17492">i915#17492</a>) +4 other tests skip</li>
</ul>
</li>
<li>
<p>igt@gem_render_copy@yf-tiled-ccs-to-y-tiled:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@gem_render_copy@yf-tiled-ccs-to-=
y-tiled.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-dg2-8/igt@gem_render_copy@yf-tiled-ccs-to-y-tiled.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/5190">i915#5190</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/8428">i915#8428</a>) +4 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_render_copy@yf-tiled-to-vebox-linear:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_render_copy@yf-tiled-to-vebox=
-linear.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/17492">i915#17492</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_render_tiled_blits@basic:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_render_tiled_blits@basic.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-dg1-18/igt@gem_render_tiled_blits@basic.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4079">i915#4079=
</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@gem_render_tiled_blits@basic.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/4079">i915#4079</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_set_tiling_vs_blt@tiled-to-untiled:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_set_tiling_vs_blt@tiled-to-=
untiled.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-dg2-8/igt@gem_set_tiling_vs_blt@tiled-to-untiled.html">S=
KIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/4079">i915#4079</a>) +1 other test ( 2 skip )</li>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_set_tiling_vs_blt@tiled-to-un=
tiled.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/8411">i915#8411</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@gem_set_tiling_vs_blt@tiled-to-u=
ntiled.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/4079">i915#4079</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_softpin@evict-snoop:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@gem_softpin@evict-snoop.html">SKI=
P</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
7430">i915#17430</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gem_softpin@evict-snoop.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-dg1-14/igt@gem_softpin@evict-snoop.html">SKIP</a>) (<a href=3D"https://=
gitlab.freedesktop.org/drm/i915/kernel/-/issues/4885">i915#4885</a>)</li>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@gem_softpin@evict-snoop.html">SKI=
P</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-glk2/igt@gem_softpin@evict-snoop.html">SKIP</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/17551">i915#17551</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@gem_softpin@evict-snoop.html">SK=
IP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-dg2-5/igt@gem_softpin@evict-snoop.html">SKIP</a>) (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/4885">i915#4885</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_softpin@noreloc-s3:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk6/igt@gem_softpin@noreloc-s3.html">PASS</a> -&gt; <a hre=
f=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@ge=
m_softpin@noreloc-s3.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13809">i915#13809</a> / =
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16193">i=
915#16193</a>)</li>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@gem_softpin@noreloc-s3.html">PASS</a> -&gt; (<a h=
ref=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt=
@gem_softpin@noreloc-s3.html">INCOMPLETE</a>, <a href=3D"https://intel-gfx-=
ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_softpin@noreloc-s3.h=
tml">PASS</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/13809">i915#13809</a> / <a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/16226">i915#16226</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_tiled_blits@basic:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@gem_tiled_blits@basic.html">SKIP=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/40=
77">i915#4077</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_unfence_active_buffers:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@gem_unfence_active_buffers.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-dg1-13/igt@gem_unfence_active_buffers.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4879">i915#4879</a>)<=
/li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@coherency-unsync:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@gem_userptr_blits@coherency-uns=
ync.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-mtlp-1/igt@gem_userptr_blits@coherency-unsync.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3297"=
>i915#3297</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@create-destroy-unsync:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gem_userptr_blits@create-destroy=
-unsync.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-dg2-5/igt@gem_userptr_blits@create-destroy-unsync.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/3297">i915#3297</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_userptr_blits@create-destroy=
-unsync.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-rkl-2/igt@gem_userptr_blits@create-destroy-unsync.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/3297">i915#3297</a>) +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gem_userptr_blits@create-destroy=
-unsync.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/3297">i915#3297</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@dmabuf-sync:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@gem_userptr_blits@dmabuf-sync.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-glk2/igt@gem_userptr_blits@dmabuf-sync.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17507">i915#17507</=
a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/332=
3">i915#3323</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@gem_userptr_blits@dmabuf-sync.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-dg1-18/igt@gem_userptr_blits@dmabuf-sync.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3297">i915#3297=
</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@map-fixed-invalidate:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gem_userptr_blits@map-fixed-inval=
idate.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/3297">i915#3297</a> / <a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/4880">i915#4880</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@gem_userptr_blits@map-fixed-inv=
alidate.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-dg1-15/igt@gem_userptr_blits@map-fixed-invalidate.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/3297">i915#3297</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/4880">i915#4880</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@readonly-pwrite-unsync:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gem_userptr_blits@readonly-pwrite-=
unsync.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17507">i915#17507</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@readonly-unsync:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_userptr_blits@readonly-unsync=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/3297">i915#3297</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@relocations:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@gem_userptr_blits@relocations.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/3281">i915#3281</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/3297">i915#3297</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gem_userptr_blits@relocations.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/3281">i915#3281</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/3297">i915#3297</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@unsync-overlap:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gem_userptr_blits@unsync-overlap.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/17507">i915#17507</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@unsync-unmap-cycles:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_userptr_blits@unsync-unmap-cy=
cles.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17507">i915#17507</a>) +1 other test skip</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gem_userptr_blits@unsync-unmap-c=
ycles.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/3297">i915#3297</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_workarounds@suspend-resume-context:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_workarounds@suspend-resume-co=
ntext.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/13356">i915#13356</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_workarounds@suspend-resume-fd:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@gem_workarounds@suspend-resume-fd=
.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/13356">i915#13356</a> / <a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/14586">i915#14586</a>)</li>
</ul>
</li>
<li>
<p>igt@gen3_render_linear_blits:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gen3_render_linear_blits.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17555">i915#17555</a>)</li>
</ul>
</li>
<li>
<p>igt@gen3_render_mixed_blits:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@gen3_render_mixed_blits.html">SKI=
P</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
7532">i915#17532</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@gen3_render_mixed_blits.html">SK=
IP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-dg2-3/igt@gen3_render_mixed_blits.html">SKIP</a>) (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/17455">i915#17455</a>) +4 oth=
er tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gen3_render_tiledy_blits:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gen3_render_tiledy_blits.html">SK=
IP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-glk1/igt@gen3_render_tiledy_blits.html">SKIP</a>) (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/17578">i915#17578</a>)</li>
</ul>
</li>
<li>
<p>igt@gen7_exec_parse@basic-allocation:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@gen7_exec_parse@basic-allocation.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/17455">i915#17455</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gen7_exec_parse@basic-offset:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gen7_exec_parse@basic-offset.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-rkl-7/igt@gen7_exec_parse@basic-offset.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17455">i915#17455</=
a>) +2 other tests ( 2 skip )</li>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gen7_exec_parse@basic-offset.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17455">i915#17455</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gen7_exec_parse@bitmasks:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk4/igt@gen7_exec_parse@bitmasks.html">SK=
IP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-glk5/igt@gen7_exec_parse@bitmasks.html">SKIP</a>) (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/17505">i915#17505</a>) +1 oth=
er test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gen7_exec_parse@chained-batch:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@gen7_exec_parse@chained-batch.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/17505">i915#17505</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gen7_exec_parse@chained-batch.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-rkl-6/igt@gen7_exec_parse@chained-batch.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#145=
44</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17455">i915#17455</a>)</li>
</ul>
</li>
<li>
<p>igt@gen7_exec_parse@load-register-reg:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@gen7_exec_parse@load-register-r=
eg.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-tglu-10/igt@gen7_exec_parse@load-register-reg.html">SKIP</a>)=
 (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17455"=
>i915#17455</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gen7_exec_parse@oacontrol-tracking:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@gen7_exec_parse@oacontrol-track=
ing.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/17455">i915#17455</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@gen9_exec_parse@bb-oversize:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gen9_exec_parse@bb-oversize.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/2527">i915#2527</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gen9_exec_parse@bb-secure:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@gen9_exec_parse@bb-secure.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/2856">i915#2856</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gen9_exec_parse@bb-start-cmd:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@gen9_exec_parse@bb-start-cmd.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/2527">i915#2527</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/2856">i915#2856</a>)</li>
</ul>
</li>
<li>
<p>igt@gen9_exec_parse@bb-start-param:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gen9_exec_parse@bb-start-param.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-2/igt@gen9_exec_parse@bb-start-param.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2527">i915#2527=
</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gen9_exec_parse@cmd-crossing-page:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@gen9_exec_parse@cmd-crossing-pag=
e.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/2527">i915#2527</a>)</li>
</ul>
</li>
<li>
<p>igt@gen9_exec_parse@shadow-peek:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@gen9_exec_parse@shadow-peek.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-dg2-8/igt@gen9_exec_parse@shadow-peek.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2856">i915#2856</a>) =
+2 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@gen9_exec_parse@shadow-peek.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-dg1-14/igt@gen9_exec_parse@shadow-peek.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2527">i915#2527</a>=
) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gen9_exec_parse@unaligned-jump:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@gen9_exec_parse@unaligned-jump.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/2856">i915#2856</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gen9_exec_parse@valid-registers:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@gen9_exec_parse@valid-registers=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-tglu-9/igt@gen9_exec_parse@valid-registers.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2527">i915#=
2527</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/2856">i915#2856</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gpu_buddy@gpu_buddy:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@gpu_buddy@gpu_buddy.html">SKIP</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1567=
8">i915#15678</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_drm_fdinfo@busy-idle-check-all@rcs0:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@i915_drm_fdinfo@busy-idle-check=
-all@rcs0.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-mtlp-3/igt@i915_drm_fdinfo@busy-idle-check-all@rcs0.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/11527">i915#11527</a>) +6 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@i915_drm_fdinfo@busy-idle-check-all@vcs0:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@i915_drm_fdinfo@busy-idle-check=
-all@vcs0.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-dg2-7/igt@i915_drm_fdinfo@busy-idle-check-all@vcs0.htm=
l">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/11527">i915#11527</a>) +7 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@i915_drm_fdinfo@busy-idle-check-all@vcs1:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@i915_drm_fdinfo@busy-idle-check=
-all@vcs1.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-dg1-19/igt@i915_drm_fdinfo@busy-idle-check-all@vcs1.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/11527">i915#11527</a>) +5 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@i915_drm_fdinfo@isolation@rcs0:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_drm_fdinfo@isolation@rcs0.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/14073">i915#14073</a>) +7 other tests skip</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@i915_drm_fdinfo@isolation@rcs0.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg1-18/igt@i915_drm_fdinfo@isolation@rcs0.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14073">i915#1=
4073</a>) +11 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@i915_drm_fdinfo@most-busy-check-all@vcs1:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@i915_drm_fdinfo@most-busy-check-=
all@vcs1.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/14073">i915#14073</a>) +5 other tests skip</li>
</ul>
</li>
<li>
<p>igt@i915_drm_fdinfo@most-busy-check-all@vecs0:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@i915_drm_fdinfo@most-busy-check-=
all@vecs0.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-dg2-4/igt@i915_drm_fdinfo@most-busy-check-all@vecs0.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/14073">i915#14073</a>) +7 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@i915_drm_fdinfo@virtual-busy-idle-all:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@i915_drm_fdinfo@virtual-busy-idl=
e-all.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg2-8/igt@i915_drm_fdinfo@virtual-busy-idle-all.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
4118">i915#14118</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@i915_drm_fdinfo@virtual-busy-id=
le-all.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-dg1-14/igt@i915_drm_fdinfo@virtual-busy-idle-all.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/14118">i915#14118</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_hangman@gt-engine-error@bcs0:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@i915_hangman@gt-engine-error@bcs0=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/17580">i915#17580</a>) +1 other test skip</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@i915_hangman@gt-engine-error@bcs0.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/17580">i915#17580</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_module_load@fault-injection:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_module_load@fault-injection=
.html">ABORT</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-dg2-5/igt@i915_module_load@fault-injection.html">ABORT</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15342">i9=
15#15342</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/15481">i915#15481</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@i915_module_load@fault-injectio=
n.html">ABORT</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-dg1-14/igt@i915_module_load@fault-injection.html">ABORT</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15342">=
i915#15342</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/15481">i915#15481</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_module_load@fault-injection@__uc_init:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_module_load@fault-injection=
@__uc_init.html">ABORT</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-dg2-5/igt@i915_module_load@fault-injection@__uc_init=
.html">ABORT</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/15481">i915#15481</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@i915_module_load@fault-injectio=
n@__uc_init.html">ABORT</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-dg1-14/igt@i915_module_load@fault-injection@__uc_in=
it.html">ABORT</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/15481">i915#15481</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_module_load@fault-injection@intel_connector_register:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@i915_module_load@fault-injectio=
n@intel_connector_register.html">DMESG-WARN</a>, <a href=3D"https://intel-g=
fx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@i915_module_load@fau=
lt-injection@intel_connector_register.html">DMESG-WARN</a>) (<a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15342">i915#15342</a>)=
</li>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@i915_module_load@fault-injection@=
intel_connector_register.html">ABORT</a>, <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@i915_module_load@fault-inject=
ion@intel_connector_register.html">ABORT</a>) (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/15342">i915#15342</a>) +1 other test=
 ( 2 abort )</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_module_load@fault-injection=
@intel_connector_register.html">DMESG-WARN</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@i915_module_load@fault=
-injection@intel_connector_register.html">DMESG-WARN</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15342">i915#15342</a>)</=
li>
</ul>
</li>
<li>
<p>igt@i915_module_load@fault-injection@intel_gt_init-enodev:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk4/igt@i915_module_load@fault-injection@=
intel_gt_init-enodev.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk8/igt@i915_module_load@fault-injection@i=
ntel_gt_init-enodev.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/17600">i915#17600</a>) +4 other tests ( 2 skip=
 )</li>
</ul>
</li>
<li>
<p>igt@i915_module_load@resize-bar:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@i915_module_load@resize-bar.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-mtlp-1/igt@i915_module_load@resize-bar.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6412">i915#6412</a>=
)</li>
</ul>
</li>
<li>
<p>igt@i915_pm_freq_api@freq-basic-api:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk5/igt@i915_pm_freq_api@freq-basic-api.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-glk4/igt@i915_pm_freq_api@freq-basic-api.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17526">i915#175=
26</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_pm_freq_api@freq-suspend:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@i915_pm_freq_api@freq-suspend.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-tglu-5/igt@i915_pm_freq_api@freq-suspend.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8399">i915#8399=
</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@i915_pm_freq_mult@media-freq:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@i915_pm_freq_mult@media-freq.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/17699">i915#17699</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@i915_pm_rc6_residency@media-rc6-accuracy:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@i915_pm_rc6_residency@media-rc6=
-accuracy.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-tglu-3/igt@i915_pm_rc6_residency@media-rc6-accuracy.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/16080">i915#16080</a> / <a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/16166">i915#16166</a>)</li>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@i915_pm_rc6_residency@media-rc6-a=
ccuracy.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-glk8/igt@i915_pm_rc6_residency@media-rc6-accuracy.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/17541">i915#17541</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_pm_rc6_residency@rc6-idle:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@i915_pm_rc6_residency@rc6-idle.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/17690">i915#17690</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@i915_pm_rc6_residency@rc6-idle.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17690">i915#17690</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_pm_rpm@system-suspend:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@i915_pm_rpm@system-suspend.html">I=
NCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/13356">i915#13356</a>) +1 other test incomplete</li>
</ul>
</li>
<li>
<p>igt@i915_pm_rps@basic-api:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@i915_pm_rps@basic-api.html">SKI=
P</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-dg1-15/igt@i915_pm_rps@basic-api.html">SKIP</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/11681">i915#11681</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6621">i915#6621=
</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@i915_pm_rps@basic-api.html">SKIP<=
/a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/116=
81">i915#11681</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/6621">i915#6621</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_pm_rps@thresholds:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@i915_pm_rps@thresholds.html">SK=
IP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-mtlp-1/igt@i915_pm_rps@thresholds.html">SKIP</a>) (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/11681">i915#11681</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_pm_rps@thresholds-park:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@i915_pm_rps@thresholds-park.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-dg2-11/igt@i915_pm_rps@thresholds-park.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11681">i915#11681</a=
>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@i915_pm_rps@thresholds-park.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/11681">i915#11681</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_query@hwconfig_table:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@i915_query@hwconfig_table.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-tglu-5/igt@i915_query@hwconfig_table.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6245">i915#6245</a>)</l=
i>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@i915_query@hwconfig_table.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17584">i915#17584</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_query@query-topology-coherent-slice-mask:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@i915_query@query-topology-cohere=
nt-slice-mask.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-dg2-5/igt@i915_query@query-topology-coherent-slice=
-mask.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/6188">i915#6188</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_query@query-topology-known-pci-ids:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@i915_query@query-topology-known-pc=
i-ids.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/17574">i915#17574</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_query@test-query-geometry-subslices:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@i915_query@test-query-geometry-s=
ubslices.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-rkl-2/igt@i915_query@test-query-geometry-subslices.html=
">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/5723">i915#5723</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_selftest@mock:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-9/igt@i915_selftest@mock.html">PASS</a> -&gt; (<a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@i=
915_selftest@mock.html">ABORT</a>, <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-tglu-4/igt@i915_selftest@mock.html">PASS</a>)=
 (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17076"=
>i915#17076</a>) +1 other test ( 1 abort, 1 pass )</li>
</ul>
</li>
<li>
<p>igt@i915_suspend@basic-s3-without-i915:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@i915_suspend@basic-s3-without-i=
915.html">INCOMPLETE</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-tglu-3/igt@i915_suspend@basic-s3-without-i915.html">IN=
COMPLETE</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/4817">i915#4817</a> / <a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/7443">i915#7443</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_suspend@fence-restore-tiled2untiled:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk2/igt@i915_suspend@fence-restore-tiled2untiled.html">PAS=
S</a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-glk4/igt@i915_suspend@fence-restore-tiled2untiled.html">INCOMPLETE<=
/a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-=
glk6/igt@i915_suspend@fence-restore-tiled2untiled.html">INCOMPLETE</a>) (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13356">i91=
5#13356</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/16182">i915#16182</a> / <a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/4817">i915#4817</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_suspend@fence-restore-untiled:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-4/igt@i915_suspend@fence-restore-untiled.html">PASS</a=
> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-tglu-3/igt@i915_suspend@fence-restore-untiled.html">ABORT</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@i=
915_suspend@fence-restore-untiled.html">ABORT</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/15840">i915#15840</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_suspend@sysfs-reader:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@i915_suspend@sysfs-reader.html">=
ABORT</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/17844">i915#17844</a>) +6 other tests abort</li>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@i915_suspend@sysfs-reader.html">I=
NCOMPLETE</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-glk9/igt@i915_suspend@sysfs-reader.html">INCOMPLETE</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13356">i915#133=
56</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/16182">i915#16182</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/4817">i915#4817</a>)</li>
</ul>
</li>
<li>
<p>igt@intel_hwmon@hwmon-read:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@intel_hwmon@hwmon-read.html">SKI=
P</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7=
707">i915#7707</a>)</li>
</ul>
</li>
<li>
<p>igt@intel_hwmon@hwmon-write:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@intel_hwmon@hwmon-write.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-tglu-10/igt@intel_hwmon@hwmon-write.html">SKIP</a>) (<a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/7707">i915#7707</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@intel_hwmon@hwmon-write.html">SKI=
P</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
1680">i915#11680</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_addfb_basic@basic-x-tiled-legacy:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_addfb_basic@basic-x-tiled-le=
gacy.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-dg2-11/igt@kms_addfb_basic@basic-x-tiled-legacy.html">SKIP<=
/a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/42=
12">i915#4212</a>) +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_addfb_basic@basic-x-tiled-le=
gacy.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/4212">i915#4212</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_addfb_basic@framebuffer-vs-set-tiling:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_addfb_basic@framebuffer-vs-=
set-tiling.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-dg1-17/igt@kms_addfb_basic@framebuffer-vs-set-tiling.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/4212">i915#4212</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_addfb_basic@invalid-smem-bo-on-discrete:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_addfb_basic@invalid-smem-bo=
-on-discrete.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-tglu-10/igt@kms_addfb_basic@invalid-smem-bo-on-disc=
rete.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/12454">i915#12454</a> / <a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/12712">i915#12712</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_async_flips@async-flip-suspend-resume@pipe-c-edp-1:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_async_flips@async-flip-suspe=
nd-resume@pipe-c-edp-1.html">FAIL</a> (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/17150">i915#17150</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_async_flips@async-flip-suspend-resume@pipe-d-edp-1:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_async_flips@async-flip-suspe=
nd-resume@pipe-d-edp-1.html">INCOMPLETE</a> (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/17037">i915#17037</a>) +1 other test i=
ncomplete</li>
</ul>
</li>
<li>
<p>igt@kms_atomic@plane-primary-overlay-mutable-zpos:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_atomic@plane-primary-overlay-=
mutable-zpos.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-glk1/igt@kms_atomic@plane-primary-overlay-mutable-z=
pos.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17485">i915#17485</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_atomic_transition@plane-all-modeset-transition@pipe-a-hdmi-a-1:<=
/p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_atomic_transition@plane-all=
-modeset-transition@pipe-a-hdmi-a-1.html">PASS</a>, <a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_atomic_transi=
tion@plane-all-modeset-transition@pipe-a-hdmi-a-1.html">FAIL</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15662">i915#156=
62</a>) +1 other test ( 1 fail, 1 pass )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-32bpp-rotate-0:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_big_fb@4-tiled-32bpp-rotate-=
0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/17432">i915#17432</a> / <a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/5286">i915#5286</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-64bpp-rotate-180:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_big_fb@4-tiled-64bpp-rotate-18=
0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/17478">i915#17478</a>) +8 other tests skip</li>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-1/igt@kms_big_fb@4-tiled-64bpp-rotate-180.html">PASS</=
a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-mtlp-3/igt@kms_big_fb@4-tiled-64bpp-rotate-180.html">FAIL</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@k=
ms_big_fb@4-tiled-64bpp-rotate-180.html">PASS</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/15733">i915#15733</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5138">i915#5138=
</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-64bpp-rotate-270:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_big_fb@4-tiled-64bpp-rotate=
-270.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-dg2-8/igt@kms_big_fb@4-tiled-64bpp-rotate-270.html">SKIP</a=
>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1743=
1">i915#17431</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-8bpp-rotate-90:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@kms_big_fb@4-tiled-8bpp-rotate-=
90.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-mtlp-2/igt@kms_big_fb@4-tiled-8bpp-rotate-90.html">SKIP</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17431">=
i915#17431</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-addfb-size-offset-overflow:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_big_fb@4-tiled-addfb-size-of=
fset-overflow.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/5286">i915#5286</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-addfb-size-overflow:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_big_fb@4-tiled-addfb-size-ove=
rflow.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-glk3/igt@kms_big_fb@4-tiled-addfb-size-overflow.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
7544">i915#17544</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_big_fb@4-tiled-max-hw-stride-=
32bpp-rotate-0-hflip-async-flip.html">SKIP</a> (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/4538">i915#4538</a> / <a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5286">i915#5286</a>) =
+3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-async-flip:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_big_fb@4-tiled-max-hw-strid=
e-32bpp-rotate-180-async-flip.html">SKIP</a>, <a href=3D"https://intel-gfx-=
ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_big_fb@4-tiled-max-=
hw-stride-32bpp-rotate-180-async-flip.html">SKIP</a>) (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/4538">i915#4538</a> / <a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5286">i915#528=
6</a>) +3 other tests ( 2 skip )</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_big_fb@4-tiled-max-hw-stride-=
32bpp-rotate-180-async-flip.html">SKIP</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/17478">i915#17478</a>) +8 other tests s=
kip</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_big_fb@4-tiled-max-hw-stri=
de-64bpp-rotate-0.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tr=
ee/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_big_fb@4-tiled-max-hw-stride-64=
bpp-rotate-0.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/17432">i915#17432</a> / <a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/5286">i915#5286</a>) +4 other tests (=
 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-async-flip:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_big_fb@4-tiled-max-hw-stride=
-64bpp-rotate-0-async-flip.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_big_fb@4-tiled-max-hw-s=
tride-64bpp-rotate-0-async-flip.html">SKIP</a>) (<a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/4538">i915#4538</a> / <a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5286">i915#5286</a>)=
 +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-0-hflip:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@4-tiled-max-hw-stride=
-64bpp-rotate-0-hflip.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@4-tiled-max-hw-stride=
-64bpp-rotate-0-hflip.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/4538">i915#4538</a> / <a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5286">i915#528=
6</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-async-flip:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_big_fb@4-tiled-max-hw-stride=
-64bpp-rotate-180-async-flip.html">SKIP</a> (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/4538">i915#4538</a> / <a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5286">i915#5286</a>) +3 =
other tests skip</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_big_fb@4-tiled-max-hw-stride-=
64bpp-rotate-180-async-flip.html">SKIP</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/17478">i915#17478</a>) +1 other test sk=
ip</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@linear-16bpp-rotate-270:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_big_fb@linear-16bpp-rotate-27=
0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/17500">i915#17500</a>) +5 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@linear-32bpp-rotate-270:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_big_fb@linear-32bpp-rotate-=
270.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-tglu-9/igt@kms_big_fb@linear-32bpp-rotate-270.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17431=
">i915#17431</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@linear-32bpp-rotate-90:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_big_fb@linear-32bpp-rotate-9=
0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/17431">i915#17431</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@linear-8bpp-rotate-270:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_big_fb@linear-8bpp-rotate-2=
70.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-dg1-14/igt@kms_big_fb@linear-8bpp-rotate-270.html">SKIP</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3638">i=
915#3638</a>) +4 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@linear-8bpp-rotate-90:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_big_fb@linear-8bpp-rotate-90.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/17500">i915#17500</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-0-hflip:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_big_fb@linear-max-hw-stride-6=
4bpp-rotate-0-hflip.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/=
tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_big_fb@linear-max-hw-stride-64b=
pp-rotate-0-hflip.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/17524">i915#17524</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-180-hflip:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_big_fb@linear-max-hw-stride-=
64bpp-rotate-180-hflip.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_big_fb@linear-max-hw-stride=
-64bpp-rotate-180-hflip.html">SKIP</a>) (<a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/3828">i915#3828</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_big_fb@linear-max-hw-stride=
-64bpp-rotate-180-hflip.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_big_fb@linear-max-hw-stri=
de-64bpp-rotate-180-hflip.html">SKIP</a>) (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/3828">i915#3828</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_big_fb@linear-max-hw-stride-=
64bpp-rotate-180-hflip.html">SKIP</a> (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/3828">i915#3828</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@x-tiled-32bpp-rotate-90:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_big_fb@x-tiled-32bpp-rotate=
-90.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/17431">i915#17431</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@x-tiled-64bpp-rotate-270:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_big_fb@x-tiled-64bpp-rotate-2=
70.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/17431">i915#17431</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@x-tiled-max-hw-stride-64bpp-rotate-180-hflip:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_big_fb@x-tiled-max-hw-stride-=
64bpp-rotate-180-hflip.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_big_fb@x-tiled-max-hw-stride=
-64bpp-rotate-180-hflip.html">SKIP</a>) (<a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/17500">i915#17500</a>) +9 other tests ( 2 =
skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@y-tiled-64bpp-rotate-0:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_big_fb@y-tiled-64bpp-rotate-=
0.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-dg2-4/igt@kms_big_fb@y-tiled-64bpp-rotate-0.html">SKIP</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4538">i91=
5#4538</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/5190">i915#5190</a>) +12 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@y-tiled-64bpp-rotate-270:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_big_fb@y-tiled-64bpp-rotate-27=
0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/17500">i915#17500</a>) +4 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@y-tiled-8bpp-rotate-90:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_big_fb@y-tiled-8bpp-rotate-90=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/17431">i915#17431</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/3638">i915#3638</a>) +1 other test skip</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_big_fb@y-tiled-8bpp-rotate-9=
0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/3638">i915#3638</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@y-tiled-addfb-size-overflow:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_big_fb@y-tiled-addfb-size-ov=
erflow.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-dg2-3/igt@kms_big_fb@y-tiled-addfb-size-overflow.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/5190">i915#5190</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-5/igt@kms_big_fb@y-tiled-max-hw-strid=
e-32bpp-rotate-0-hflip-async-flip.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_big_fb@y-tiled-=
max-hw-stride-32bpp-rotate-0-hflip-async-flip.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17432">i915#17432</a=
>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@y-tiled-max-hw-stride-64bpp-rotate-0-async-flip:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_big_fb@y-tiled-max-hw-stride=
-64bpp-rotate-0-async-flip.html">SKIP</a> (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/17432">i915#17432</a>) +1 other test ski=
p</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-32bpp-rotate-270:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_big_fb@yf-tiled-32bpp-rotate=
-270.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/4538">i915#4538</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-32bpp-rotate-90:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_big_fb@yf-tiled-32bpp-rotate-=
90.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/4538">i915#4538</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/5190">i915#5190</a>) +5 other tests skip</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_big_fb@yf-tiled-32bpp-rotate=
-90.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-rkl-2/igt@kms_big_fb@yf-tiled-32bpp-rotate-90.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4538"=
>i915#4538</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-64bpp-rotate-90:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@yf-tiled-64bpp-rotate=
-90.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-rkl-3/igt@kms_big_fb@yf-tiled-64bpp-rotate-90.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544=
">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/4538">i915#4538</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-8bpp-rotate-270:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_big_fb@yf-tiled-8bpp-rotate=
-270.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-tglu-3/igt@kms_big_fb@yf-tiled-8bpp-rotate-270.html">SKIP</=
a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/174=
32">i915#17432</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-addfb:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@yf-tiled-addfb.html">=
SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-rkl-2/igt@kms_big_fb@yf-tiled-addfb.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/17432">i915#17432</a>)</l=
i>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_big_fb@yf-tiled-addfb.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/17432">i915#17432</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-addfb-size-overflow:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_big_fb@yf-tiled-addfb-size-=
overflow.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-dg1-17/igt@kms_big_fb@yf-tiled-addfb-size-overflow.html=
">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17432">i915#17432</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180-async-flip:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_big_fb@yf-tiled-max-hw-stri=
de-32bpp-rotate-180-async-flip.html">SKIP</a>, <a href=3D"https://intel-gfx=
-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_big_fb@yf-tiled-ma=
x-hw-stride-32bpp-rotate-180-async-flip.html">SKIP</a>) (<a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/4538">i915#4538</a>) +5 ot=
her tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-async-flip:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_big_fb@yf-tiled-max-hw-stride=
-64bpp-rotate-0-async-flip.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_big_fb@yf-tiled-max-hw-s=
tride-64bpp-rotate-0-async-flip.html">SKIP</a>) (<a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/17478">i915#17478</a>) +6 other te=
sts ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@bad-aux-stride-4-tiled-mtl-rc-ccs-cc@pipe-a-hdmi-a-3:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_ccs@bad-aux-stride-4-tiled-mt=
l-rc-ccs-cc@pipe-a-hdmi-a-3.html">SKIP</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/10307">i915#10307</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +1=
48 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@bad-pixel-format-y-tiled-gen12-mc-ccs:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_ccs@bad-pixel-format-y-tiled=
-gen12-mc-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-dg2-5/igt@kms_ccs@bad-pixel-format-y-tiled-gen12-m=
c-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/10307">i915#10307</a> / <a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +45 other tests ( 2 ski=
p )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_ccs@bad-pixel-format-y-tile=
d-gen12-mc-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_ccs@bad-pixel-format-y-tiled-gen12=
-mc-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/6095">i915#6095</a>) +15 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_ccs@bad-rotation-90-4-tiled=
-bmg-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-tglu-8/igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs.html=
">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/12313">i915#12313</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs@pipe-c-edp-1:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_ccs@bad-rotation-90-4-tiled-=
dg2-rc-ccs@pipe-c-edp-1.html">SKIP</a> (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +4 other tests skip</l=
i>
</ul>
</li>
<li>
<p>igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_ccs@bad-rotation-90-4-tiled-m=
tl-rc-ccs@pipe-b-hdmi-a-2.html">SKIP</a> (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +97 other tests skip=
</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_ccs@ccs-on-another-bo-4-tiled=
-mtl-mc-ccs@pipe-c-hdmi-a-2.html">SKIP</a>, <a href=3D"https://intel-gfx-ci=
.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_ccs@ccs-on-another-bo-4=
-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2.html">SKIP</a>) (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/17490">i915#17490</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17491">i915#174=
91</a>) +25 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-basic-4-tiled-bmg-ccs:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_ccs@crc-primary-basic-4-tiled=
-bmg-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/12313">i915#12313</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-basic-4-tiled-mtl-rc-ccs-cc:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_ccs@crc-primary-basic-4-tiled=
-mtl-rc-ccs-cc.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/17490">i915#17490</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17491">i915#17491</a>) +37 other tes=
ts skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-basic-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-1:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_ccs@crc-primary-basic-4-tiled=
-mtl-rc-ccs@pipe-b-hdmi-a-1.html">SKIP</a>, <a href=3D"https://intel-gfx-ci=
.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_ccs@crc-primary-basic-4=
-tiled-mtl-rc-ccs@pipe-b-hdmi-a-1.html">SKIP</a>) (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/17491">i915#17491</a>) +74 other=
 tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-basic-y-tiled-gen12-rc-ccs@pipe-c-hdmi-a-1:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_ccs@crc-primary-basic-y-tiled=
-gen12-rc-ccs@pipe-c-hdmi-a-1.html">SKIP</a> (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/17491">i915#17491</a>) +24 other test=
s skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-basic-y-tiled-gen12-rc-ccs@pipe-d-edp-1:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_ccs@crc-primary-basic-y-til=
ed-gen12-rc-ccs@pipe-d-edp-1.html">SKIP</a>, <a href=3D"https://intel-gfx-c=
i.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_ccs@crc-primary-basi=
c-y-tiled-gen12-rc-ccs@pipe-d-edp-1.html">SKIP</a>) (<a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +44 other=
 tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-rotation-180-4-tiled-bmg-ccs:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_ccs@crc-primary-rotation-18=
0-4-tiled-bmg-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tr=
ee/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_ccs@crc-primary-rotation-180-4-=
tiled-bmg-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/12313">i915#12313</a>) +2 other tests ( 2 skip )</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@crc-primary-rotation-180=
-4-tiled-bmg-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_ccs@crc-primary-rotation-180-4-ti=
led-bmg-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/12313">i915#12313</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-rotation-180-4-tiled-dg2-rc-ccs-cc:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_ccs@crc-primary-rotation-18=
0-4-tiled-dg2-rc-ccs-cc.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_ccs@crc-primary-rotation=
-180-4-tiled-dg2-rc-ccs-cc.html">SKIP</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +74 other tests ( =
2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-rotation-180-4-tiled-lnl-ccs:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_ccs@crc-primary-rotation-180=
-4-tiled-lnl-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/12313">i915#12313</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2:=
</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_ccs@crc-primary-rotation-180-4=
-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2.html">SKIP</a> (<a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/17490">i915#17490</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17491">i915#174=
91</a>) +27 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs-cc@pipe-c-hdmi-a=
-1:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_ccs@crc-primary-rotation-180-=
4-tiled-mtl-rc-ccs-cc@pipe-c-hdmi-a-1.html">SKIP</a> (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/17491">i915#17491</a>) +94 ot=
her tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-rotation-180-y-tiled-gen12-mc-ccs:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_ccs@crc-primary-rotation-180=
-y-tiled-gen12-mc-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +24 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-4-tiled-bmg-ccs:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_ccs@crc-primary-suspend-4-tile=
d-bmg-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/17525">i915#17525</a>) +4 other tests skip</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_ccs@crc-primary-suspend-4-ti=
led-bmg-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/12805">i915#12805</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_ccs@crc-primary-suspend-4-til=
ed-bmg-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17525">i915#17525</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-rc-ccs:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_ccs@crc-primary-suspend-4-ti=
led-dg2-rc-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_ccs@crc-primary-suspend-4-tiled-dg2=
-rc-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/14098">i915#14098</a> / <a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +11 other tests ( 2 s=
kip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-a-hdmi-a-3:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_ccs@crc-primary-suspend-4-til=
ed-mtl-rc-ccs@pipe-a-hdmi-a-3.html">SKIP</a> (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +7 other tests s=
kip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-sprite-planes-basic-4-tiled-lnl-ccs:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_ccs@crc-sprite-planes-basic-4=
-tiled-lnl-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/17525">i915#17525</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-sprite-planes-basic-4-tiled-mtl-rc-ccs-cc@pipe-d-hdmi-a-=
1:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_ccs@crc-sprite-planes-basic-4=
-tiled-mtl-rc-ccs-cc@pipe-d-hdmi-a-1.html">SKIP</a> (<a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/10307">i915#10307</a> / <a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10434">i915#10=
434</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/6095">i915#6095</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@crc-sprite-planes-basic-=
y-tiled-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-rkl-6/igt@kms_ccs@crc-sprite-planes-basic-y-tiled-cc=
s.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/14098">i915#14098</a> / <a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +14 other t=
ests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs@pipe-a-hdmi-a-2:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_ccs@crc-sprite-planes-basic-=
y-tiled-ccs@pipe-a-hdmi-a-2.html">SKIP</a>, <a href=3D"https://intel-gfx-ci=
.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@crc-sprite-planes-=
basic-y-tiled-ccs@pipe-a-hdmi-a-2.html">SKIP</a>) (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6095">i915#6095=
</a>) +18 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@missing-ccs-buffer-yf-tiled-ccs@pipe-b-hdmi-a-1:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_ccs@missing-ccs-buffer-yf-ti=
led-ccs@pipe-b-hdmi-a-1.html">SKIP</a> (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +225 other tests skip<=
/li>
</ul>
</li>
<li>
<p>igt@kms_ccs@random-ccs-data-4-tiled-bmg-ccs:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_ccs@random-ccs-data-4-tiled-b=
mg-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-glk3/igt@kms_ccs@random-ccs-data-4-tiled-bmg-ccs.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17525">i915#17525</a>) +2 other tests ( 2 skip )</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_ccs@random-ccs-data-4-tiled-=
bmg-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-dg2-7/igt@kms_ccs@random-ccs-data-4-tiled-bmg-ccs.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/12313">i915#12313</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@random-ccs-data-4-tiled-dg2-mc-ccs@pipe-c-hdmi-a-2:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@random-ccs-data-4-tiled-d=
g2-mc-ccs@pipe-c-hdmi-a-2.html">SKIP</a> (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/14098">i915#14098</a> / <a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +51 =
other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@random-ccs-data-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@random-ccs-data-4-tiled-=
mtl-rc-ccs@pipe-b-hdmi-a-2.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_ccs@random-ccs-data-4-t=
iled-mtl-rc-ccs@pipe-b-hdmi-a-2.html">SKIP</a>) (<a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +6 other test=
s ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@random-ccs-data-y-tiled-gen12-rc-ccs@pipe-a-hdmi-a-1:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_ccs@random-ccs-data-y-tiled-ge=
n12-rc-ccs@pipe-a-hdmi-a-1.html">SKIP</a> (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/17491">i915#17491</a>) +71 other tests s=
kip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@random-ccs-data-y-tiled-gen12-rc-ccs@pipe-c-hdmi-a-2:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_ccs@random-ccs-data-y-tiled-g=
en12-rc-ccs@pipe-c-hdmi-a-2.html">SKIP</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/17490">i915#17490</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17491">i915#17491</a>) =
+9 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_cdclk@mode-rejected-max-dotclock:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cdclk@mode-rejected-max-do=
tclock.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-tglu-8/igt@kms_cdclk@mode-rejected-max-dotclock.html">SKI=
P</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17099">i915#17099</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cdclk@mode-transition:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_cdclk@mode-transition.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17550">i915#17550</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_cdclk@mode-transition.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-dg1-19/igt@kms_cdclk@mode-transition.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3742">i915#3742</a>) +1=
 other test ( 2 skip )</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_cdclk@mode-transition.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17550">i915#17550</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cdclk@mode-transition-all-outputs:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_cdclk@mode-transition-all-out=
puts.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/3742">i915#3742</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cdclk@mode-transition@pipe-d-hdmi-a-3:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_cdclk@mode-transition@pipe-d-=
hdmi-a-3.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/13781">i915#13781</a>) +9 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color@ctm-limited-range:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_chamelium_color@ctm-limited=
-range.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-mtlp-7/igt@kms_chamelium_color@ctm-limited-range.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17427">i915#17427</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_chamelium_color@ctm-limited-r=
ange.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17489">i915#17489</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color@ctm-max:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_chamelium_color@ctm-max.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-glk6/igt@kms_chamelium_color@ctm-max.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17489">i915#17489</a>) =
+3 other tests ( 2 skip )</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_chamelium_color@ctm-max.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-rkl-3/igt@kms_chamelium_color@ctm-max.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17427">i915#17427</a>=
) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color@ctm-red-to-blue:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_chamelium_color@ctm-red-to-bl=
ue.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/17427">i915#17427</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color@degamma:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_chamelium_color@degamma.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-dg2-11/igt@kms_chamelium_color@degamma.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17427">i915#17427</a=
>) +6 other tests ( 2 skip )</li>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_chamelium_color@degamma.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/17427">i915#17427</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_chamelium_color@degamma.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/17427">i915#17427</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color@gamma:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_chamelium_color@gamma.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17489">i915#17489</a>) +2 other tests skip</li>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_chamelium_color@gamma.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17427">i915#17427</a>) +1 other test skip</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_chamelium_color@gamma.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17489">i915#17489</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color_pipeline@plane-ctm3x4:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_chamelium_color_pipeline@pl=
ane-ctm3x4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-mtlp-1/igt@kms_chamelium_color_pipeline@plane-ctm3x4.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/16464">i915#16464</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/16471">i915#16471</a> / <a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/17427">i915#17427</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_chamelium_color_pipeline@pla=
ne-ctm3x4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-dg2-8/igt@kms_chamelium_color_pipeline@plane-ctm3x4.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/16471">i915#16471</a> / <a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/17427">i915#17427</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_chamelium_color_pipeline@pl=
ane-ctm3x4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-dg1-19/igt@kms_chamelium_color_pipeline@plane-ctm3x4.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/16471">i915#16471</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/17427">i915#17427</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lu=
t1d:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_chamelium_color_pipeline@pl=
ane-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html">SKIP</a>, <a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_chameliu=
m_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html">SKIP</a>)=
 (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17427"=
>i915#17427</a>) +3 other tests ( 2 skip )</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_chamelium_color_pipeline@plan=
e-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html">SKIP</a> (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/17497">i915#17497</a>) +1 ot=
her test skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lut1d:=
</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_chamelium_color_pipeline@pl=
ane-fixed-matrix-yuv-rgb-bt601-lut1d.html">SKIP</a>, <a href=3D"https://int=
el-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_chamelium_co=
lor_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lut1d.html">SKIP</a>) (<a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17427">i915#17=
427</a>) +6 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_chamelium_color_pipeline@plan=
e-lut1d-ctm3x4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-glk8/igt@kms_chamelium_color_pipeline@plane-lut1d=
-ctm3x4.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/17497">i915#17497</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4-lut1d:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_chamelium_color_pipeline@pla=
ne-lut1d-ctm3x4-lut1d.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_chamelium_color_pipeline@pla=
ne-lut1d-ctm3x4-lut1d.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/16471">i915#16471</a> / <a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/17427">i915#17427</a>) +1 ot=
her test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color_pipeline@plane-lut3d-green-only:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_chamelium_color_pipeline@plane=
-lut3d-green-only.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/17497">i915#17497</a>) +2 other tests skip</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_chamelium_color_pipeline@pla=
ne-lut3d-green-only.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/16471">i915#16471</a> / <a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/17427">i915#17427</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_chamelium_color_pipeline@plan=
e-lut3d-green-only.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/16471">i915#16471</a> / <a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/17427">i915#17427</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_chamelium_color_pipeline@plan=
e-lut3d-green-only.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/17497">i915#17497</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_edid@dp-edid-change-during-suspend:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_chamelium_edid@dp-edid-chang=
e-during-suspend.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/11151">i915#11151</a> / <a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/7828">i915#7828</a>) +3 other test=
s skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_edid@dp-edid-stress-resolution-non-4k:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_chamelium_edid@dp-edid-stress=
-resolution-non-4k.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/17483">i915#17483</a>) +8 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_edid@hdmi-edid-read:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_chamelium_edid@hdmi-edid-rea=
d.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-rkl-5/igt@kms_chamelium_edid@hdmi-edid-read.html">SKIP</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11151">i9=
15#11151</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/7828">i915#7828</a>) +2 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_chamelium_edid@hdmi-edid-rea=
d.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/11151">i915#11151</a> / <a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/7828">i915#7828</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_frames@dp-crc-fast:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_chamelium_frames@dp-crc-fast.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/11151">i915#11151</a> / <a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/7828">i915#7828</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_frames@dp-crc-single:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_chamelium_frames@dp-crc-sin=
gle.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-tglu-5/igt@kms_chamelium_frames@dp-crc-single.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11151=
">i915#11151</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/7828">i915#7828</a>) +7 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_frames@hdmi-crc-nonplanar-formats:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_chamelium_frames@hdmi-crc-non=
planar-formats.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/11151">i915#11151</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/7828">i915#7828</a>) +5 other tests =
skip</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_chamelium_frames@hdmi-crc-n=
onplanar-formats.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_chamelium_frames@hdmi-crc-nonpla=
nar-formats.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/11151">i915#11151</a> / <a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/7828">i915#7828</a>) +1 other test ( 2=
 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_frames@hdmi-frame-dump:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_chamelium_frames@hdmi-frame-=
dump.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/11151">i915#11151</a> / <a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/7828">i915#7828</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_hpd@dp-hpd-fast:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_chamelium_hpd@dp-hpd-fast.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-glk4/igt@kms_chamelium_hpd@dp-hpd-fast.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17483">i915#17483</=
a>) +9 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_hpd@dp-hpd-storm:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_chamelium_hpd@dp-hpd-storm.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-dg2-4/igt@kms_chamelium_hpd@dp-hpd-storm.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11151">i915#111=
51</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/7828">i915#7828</a>) +8 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_chamelium_hpd@hdmi-hpd-after-=
runtime-suspend-d3hot.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/17483">i915#17483</a>) +4 other tests skip</l=
i>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_chamelium_hpd@hdmi-hpd-after=
-runtime-suspend-d3hot.html">SKIP</a> (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/11151">i915#11151</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_chamelium_hpd@hdmi-hpd-after-=
runtime-suspend-d3hot.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/11151">i915#11151</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_hpd@hdmi-hpd-with-enabled-mode:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_chamelium_hpd@hdmi-hpd-with-en=
abled-mode.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17483">i915#17483</a>) +10 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_hpd@vga-hpd-fast:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_chamelium_hpd@vga-hpd-fast.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-6/igt@kms_chamelium_hpd@vga-hpd-fast.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11151">i915#111=
51</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/7828">i915#7828</a>) +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_chamelium_hpd@vga-hpd-fast.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg1-19/igt@kms_chamelium_hpd@vga-hpd-fast.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11151">i915#1=
1151</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/7828">i915#7828</a>) +10 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_color@background-color:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_color@background-color.html">=
FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17133">i915#17133</a>) +3 other tests fail</li>
</ul>
</li>
<li>
<p>igt@kms_color@background-color@pipe-a-background-color:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_color@background-color@pipe-a-=
background-color.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/17133">i915#17133</a>) +3 other tests fail</li>
</ul>
</li>
<li>
<p>igt@kms_color_pipeline@plane-ctm3x4-lut1d:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_color_pipeline@plane-ctm3x4-l=
ut1d.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17510">i915#17510</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_color_pipeline@plane-ctm3x4-lut1d@pipe-c-plane-5:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_color_pipeline@plane-ctm3x4-=
lut1d@pipe-c-plane-5.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/16990">i915#16990</a>) +15 other tests skip</l=
i>
</ul>
</li>
<li>
<p>igt@kms_color_pipeline@plane-ctm3x4@pipe-a-plane-4:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_color_pipeline@plane-ctm3x4@p=
ipe-a-plane-4.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/16990">i915#16990</a>) +5 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_color_pipeline@plane-fixed-ma=
trix-yuv-rgb-bt2020.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/17510">i915#17510</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_color_pipeline@plane-lut1d-ctm3x4:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_color_pipeline@plane-lut1d-ctm=
3x4.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/17510">i915#17510</a>) +5 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_color_pipeline@plane-lut1d-pr=
e-ctm3x4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-glk1/igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4.html=
">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17510">i915#17510</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-b-plane-4:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_color_pipeline@plane-lut1d-p=
re-ctm3x4@pipe-b-plane-4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01=
.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_color_pipeline@plane-lut1=
d-pre-ctm3x4@pipe-b-plane-4.html">SKIP</a>) (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/16990">i915#16990</a>) +7 other tests =
( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_color_pipeline@plane-lut1d-pre-ctm3x4@pipe-d-plane-4:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_color_pipeline@plane-lut1d-=
pre-ctm3x4@pipe-d-plane-4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_color_pipeline@plane-lu=
t1d-pre-ctm3x4@pipe-d-plane-4.html">SKIP</a>) (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/16990">i915#16990</a>) +15 other tes=
ts ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@atomic:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_content_protection@atomic.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-glk6/igt@kms_content_protection@atomic.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17508">i915#17508</=
a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@atomic-dpms-hdcp14@pipe-a-dp-2:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@atomic-dp=
ms-hdcp14@pipe-a-dp-2.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/15539">i915#15539</a>) +1 other test fail</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@content-type-change:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_content_protection@content-typ=
e-change.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/17508">i915#17508</a>) +2 other tests skip</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_content_protection@content-t=
ype-change.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-rkl-2/igt@kms_content_protection@content-type-change.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/15865">i915#15865</a>) +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_content_protection@content-t=
ype-change.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/15865">i915#15865</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_content_protection@content-ty=
pe-change.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/17508">i915#17508</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@dp-mst-lic-type-0-hdcp14:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_content_protection@dp-mst-lic=
-type-0-hdcp14.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/17502">i915#17502</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@dp-mst-lic-type-1:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_content_protection@dp-mst-li=
c-type-1.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@dp-mst-lic-type-1.htm=
l">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/15330">i915#15330</a> / <a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/3299">i915#3299</a>) +2 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_content_protection@dp-mst-l=
ic-type-1.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-dg1-15/igt@kms_content_protection@dp-mst-lic-type-1.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/15330">i915#15330</a> / <a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/3299">i915#3299</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@dp-mst-type-0:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_content_protection@dp-mst-typ=
e-0.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-glk6/igt@kms_content_protection@dp-mst-type-0.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17502=
">i915#17502</a>) +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_content_protection@dp-mst-ty=
pe-0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/15330">i915#15330</a> / <a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/3299">i915#3299</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@dp-mst-type-0-hdcp14:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_content_protection@dp-mst-=
type-0-hdcp14.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-tglu-8/igt@kms_content_protection@dp-mst-type-0-hd=
cp14.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/15330">i915#15330</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@dp-mst-type-0-suspend-resume:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_content_protection@dp-mst-typ=
e-0-suspend-resume.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/17502">i915#17502</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@dp-mst-type-1-suspend-resume:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_content_protection@dp-mst-type=
-1-suspend-resume.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/17502">i915#17502</a>) +1 other test skip</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_content_protection@dp-mst-t=
ype-1-suspend-resume.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_content_protection@dp-mst-typ=
e-1-suspend-resume.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/15330">i915#15330</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_content_protection@dp-mst-t=
ype-1-suspend-resume.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_content_protection@dp-mst-ty=
pe-1-suspend-resume.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/15330">i915#15330</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@legacy:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_content_protection@legacy.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/15865">i915#15865</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@lic-type-1:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_content_protection@lic-type-1=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/15865">i915#15865</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@mei-interface:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_content_protection@mei-inte=
rface.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-tglu-4/igt@kms_content_protection@mei-interface.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
5865">i915#15865</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@srm:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_content_protection@srm.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17508">i915#17508</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@type1:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_content_protection@type1.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-dg2-6/igt@kms_content_protection@type1.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15865">i915#15865</=
a>) +2 other tests ( 2 skip )</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_content_protection@type1.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-rkl-3/igt@kms_content_protection@type1.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</=
a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/158=
65">i915#15865</a>) +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_content_protection@type1.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-dg1-17/igt@kms_content_protection@type1.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15865">i915#158=
65</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@uevent:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_content_protection@uevent.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-mtlp-7/igt@kms_content_protection@uevent.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15865">i915#158=
65</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@uevent-hdcp14:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_content_protection@uevent-hd=
cp14.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/15865">i915#15865</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-offscreen-32x10:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_cursor_crc@cursor-offscreen-=
32x10.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg2-4/igt@kms_cursor_crc@cursor-offscreen-32x10.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3=
555">i915#3555</a>) +5 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-offscreen-512x170:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_cursor_crc@cursor-offscreen-5=
12x170.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-glk6/igt@kms_cursor_crc@cursor-offscreen-512x170.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17533">i915#17533</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_crc@cursor-offscreen-=
512x170.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-rkl-3/igt@kms_cursor_crc@cursor-offscreen-512x170.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/13049">i915#13049</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/14544">i915#14544</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_cursor_crc@cursor-offscreen-=
512x170.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/13049">i915#13049</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-offscreen-max-size:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_crc@cursor-offscreen-m=
ax-size.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/17504">i915#17504</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-onscreen-32x10:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_cursor_crc@cursor-onscreen-32=
x10.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-glk2/igt@kms_cursor_crc@cursor-onscreen-32x10.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17504=
">i915#17504</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-onscreen-32x32:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_cursor_crc@cursor-onscreen-=
32x32.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg1-14/igt@kms_cursor_crc@cursor-onscreen-32x32.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3=
555">i915#3555</a>) +7 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-onscreen-512x512:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_cursor_crc@cursor-onscreen-=
512x512.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-mtlp-3/igt@kms_cursor_crc@cursor-onscreen-512x512.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/13049">i915#13049</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/3359">i915#3359</a>) +1 other test ( 2 skip )</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_crc@cursor-onscreen-51=
2x512.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/17533">i915#17533</a>) +1 other test skip</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_cursor_crc@cursor-onscreen-5=
12x512.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-dg2-3/igt@kms_cursor_crc@cursor-onscreen-512x512.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/13049">i915#13049</a>) +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_cursor_crc@cursor-onscreen-=
512x512.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-dg1-15/igt@kms_cursor_crc@cursor-onscreen-512x512.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/13049">i915#13049</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-onscreen-64x21@pipe-a-hdmi-a-1:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-4/igt@kms_cursor_crc@cursor-onscreen-64x21@pipe-a-hdmi=
-a-1.html">PASS</a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_crc@cursor-onscreen-64x21@pipe=
-a-hdmi-a-1.html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-tglu-2/igt@kms_cursor_crc@cursor-onscreen-64x21@pipe=
-a-hdmi-a-1.html">FAIL</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/13566">i915#13566</a>) +1 other test ( 2 fail )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-random-128x42@pipe-c-hdmi-a-1:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_cursor_crc@cursor-random-128x=
42@pipe-c-hdmi-a-1.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/13566">i915#13566</a>) +6 other tests fail</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-random-256x85:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@kms_cursor_crc@cursor-random-256x85.html">PASS</a=
> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-rkl-3/igt@kms_cursor_crc@cursor-random-256x85.html">FAIL</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@km=
s_cursor_crc@cursor-random-256x85.html">PASS</a>) (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/13566">i915#13566</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-random-256x85@pipe-a-hdmi-a-1:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-2/igt@kms_cursor_crc@cursor-random-256x85@pipe-a-hdmi-=
a-1.html">PASS</a> -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-tglu-9/igt@kms_cursor_crc@cursor-random-256x85@pipe-a-h=
dmi-a-1.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/13566">i915#13566</a>) +2 other tests fail</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-random-64x21:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_cursor_crc@cursor-random-64x21.html">PASS</a>=
 -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-rkl-5/igt@kms_cursor_crc@cursor-random-64x21.html">FAIL</a>, <a href=3D"=
https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_cu=
rsor_crc@cursor-random-64x21.html">FAIL</a>) (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/13566">i915#13566</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_crc@cursor-random-6=
4x21.html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-tglu-2/igt@kms_cursor_crc@cursor-random-64x21.html">FAIL</a=
>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1356=
6">i915#13566</a>) +1 other test ( 2 fail )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-random-64x21@pipe-a-hdmi-a-1:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_cursor_crc@cursor-random-64x=
21@pipe-a-hdmi-a-1.html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_cursor_crc@cursor-random-64x21@=
pipe-a-hdmi-a-1.html">FAIL</a>) (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/13566">i915#13566</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-rapid-movement-512x170:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_cursor_crc@cursor-rapid-moveme=
nt-512x170.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17533">i915#17533</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-rapid-movement-64x21:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_cursor_crc@cursor-rapid-mov=
ement-64x21.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-mtlp-1/igt@kms_cursor_crc@cursor-rapid-movement-64x2=
1.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/8814">i915#8814</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-sliding-512x170:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_cursor_crc@cursor-sliding-512=
x170.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17533">i915#17533</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_cursor_crc@cursor-sliding-51=
2x170.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg2-11/igt@kms_cursor_crc@cursor-sliding-512x170.html">SKI=
P</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
13049">i915#13049</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/3359">i915#3359</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_cursor_crc@cursor-sliding-5=
12x170.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-tglu-8/igt@kms_cursor_crc@cursor-sliding-512x170.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/13049">i915#13049</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-sliding-max-size:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_cursor_crc@cursor-sliding-max-=
size.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17504">i915#17504</a>) +1 other test skip</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_cursor_crc@cursor-sliding-ma=
x-size.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/3555">i915#3555</a>) +4 other tests skip</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_cursor_crc@cursor-sliding-max=
-size.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/17504">i915#17504</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-suspend:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-6/igt@kms_cursor_crc@cursor-suspend.html">PASS</a> -&g=
t; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-m=
tlp-3/igt@kms_cursor_crc@cursor-suspend.html">ABORT</a>, <a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_cursor_c=
rc@cursor-suspend.html">PASS</a>) (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/17213">i915#17213</a>) +1 other test ( 1 abort, =
1 pass )</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_crc@cursor-suspend.htm=
l">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/12358">i915#12358</a> / <a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/14152">i915#14152</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7882">i915#7882=
</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_cursor_crc@cursor-suspend.html=
">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/12358">i915#12358</a> / <a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/14152">i915#14152</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7882">i915#7882=
</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-suspend@pipe-a-hdmi-a-1:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_crc@cursor-suspend@pip=
e-a-hdmi-a-1.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/12358">i915#12358</a> / <a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14152">i915#141=
52</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_cursor_crc@cursor-suspend@pipe=
-a-hdmi-a-1.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/12358">i915#12358</a> / <a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14152">i915#141=
52</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@2x-long-cursor-vs-flip-atomic:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_legacy@2x-long-curso=
r-vs-flip-atomic.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/17428">i915#17428</a> / <a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/17454">i915#17454</a>) +1 other te=
st skip</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_cursor_legacy@2x-long-curso=
r-vs-flip-atomic.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_cursor_legacy@2x-long-cursor-vs-=
flip-atomic.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/17428">i915#17428</a> / <a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/9809">i915#9809</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@basic-busy-flip-before-cursor-atomic:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_cursor_legacy@basic-busy-fl=
ip-before-cursor-atomic.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_cursor_legacy@basic-busy-f=
lip-before-cursor-atomic.html">SKIP</a>) (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/4103">i915#4103</a>) +1 other test ( 2 sk=
ip )</li>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_legacy@basic-busy-flip=
-before-cursor-atomic.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/4103">i915#4103</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_cursor_legacy@basic-busy-flip=
-before-cursor-atomic.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/17457">i915#17457</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_cursor_legacy@basic-busy-flip-=
before-cursor-atomic.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/17457">i915#17457</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@basic-busy-flip-before-cursor-legacy:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_cursor_legacy@basic-busy-flip=
-before-cursor-legacy.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/4103">i915#4103</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_cursor_legacy@basic-busy-flip=
-before-cursor-varying-size.html">SKIP</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/4103">i915#4103</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_cursor_legacy@basic-busy-fl=
ip-before-cursor-varying-size.html">SKIP</a>, <a href=3D"https://intel-gfx-=
ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_cursor_legacy@basic=
-busy-flip-before-cursor-varying-size.html">SKIP</a>) (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/4103">i915#4103</a>) +2 othe=
r tests ( 2 skip )</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_cursor_legacy@basic-busy-fl=
ip-before-cursor-varying-size.html">SKIP</a>, <a href=3D"https://intel-gfx-=
ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_cursor_legacy@basic=
-busy-flip-before-cursor-varying-size.html">SKIP</a>) (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/4103">i915#4103</a>) +1 othe=
r test ( 2 skip )</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_cursor_legacy@basic-busy-fl=
ip-before-cursor-varying-size.html">SKIP</a>, <a href=3D"https://intel-gfx-=
ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_cursor_legacy@basic=
-busy-flip-before-cursor-varying-size.html">SKIP</a>) (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/16119">i915#16119</a> / <a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4213">i915#4=
213</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@cursorb-vs-flipa-toggle:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_cursor_legacy@cursorb-vs-fli=
pa-toggle.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/17428">i915#17428</a> / <a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/9809">i915#9809</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions-varying-size:<=
/p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_cursor_legacy@cursorb-vs-fl=
ipb-atomic-transitions-varying-size.html">SKIP</a>, <a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_cursor_legacy=
@cursorb-vs-flipb-atomic-transitions-varying-size.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#174=
28</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17454">i915#17454</a>) +5 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@cursorb-vs-flipb-legacy:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_cursor_legacy@cursorb-vs-fl=
ipb-legacy.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-dg2-7/igt@kms_cursor_legacy@cursorb-vs-flipb-legacy.h=
tml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/13046">i915#13046</a> / <a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/17454">i915#17454</a> / <a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>) +5 other tests=
 ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@flip-vs-cursor-atomic-transitions:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_cursor_legacy@flip-vs-cursor-=
atomic-transitions.html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_cursor_legacy@flip-vs-cursor-ato=
mic-transitions.html">FAIL</a>) (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/15804">i915#15804</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@modeset-atomic-cursor-hotspot:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_cursor_legacy@modeset-atomic-c=
ursor-hotspot.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/17549">i915#17549</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions:<=
/p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_cursor_legacy@short-busy-flip=
-before-cursor-atomic-transitions.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_cursor_legacy@sho=
rt-busy-flip-before-cursor-atomic-transitions.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17457">i915#17457</a=
>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-v=
arying-size:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_cursor_legacy@short-busy-fli=
p-before-cursor-atomic-transitions-varying-size.html">SKIP</a>, <a href=3D"=
https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_cu=
rsor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size.h=
tml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/4103">i915#4103</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@short-busy-flip-before-cursor-toggle:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_legacy@short-busy-fl=
ip-before-cursor-toggle.html">SKIP</a> (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/4103">i915#4103</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dirtyfb@drrs-dirtyfb-ioctl:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-glk6/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17515">i915#175=
15</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/9833">i915#9833</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg1-15/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9723">i915#97=
23</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-mtlp-1/igt@kms_dirtyfb@drrs-dirtyfb-ioctl.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9833">i915#98=
33</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dirtyfb@psr-dirtyfb-ioctl:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_dirtyfb@psr-dirtyfb-ioctl.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-rkl-5/igt@kms_dirtyfb@psr-dirtyfb-ioctl.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9723">i915#9723=
</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_dirtyfb@psr-dirtyfb-ioctl.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17515">i915#17515</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dp_link_training@non-uhbr-mst:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_dp_link_training@non-uhbr-mst.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/17560">i915#17560</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_dp_link_training@non-uhbr-ms=
t-tbtalt-train.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_dp_link_training@non-uhbr-mst-tbtal=
t-train.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/17291">i915#17291</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_dp_link_training@non-uhbr-mst=
-tbtalt-train.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/17616">i915#17616</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_dp_link_training@non-uhbr-mst-=
tbtalt-train.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/17616">i915#17616</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dp_link_training@uhbr-mst:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_dp_link_training@uhbr-mst.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17477">i915#17477</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_dp_link_training@uhbr-mst.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-tglu-8/igt@kms_dp_link_training@uhbr-mst.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13748">i915#137=
48</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dp_link_training@uhbr-sst:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_dp_link_training@uhbr-sst.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-rkl-5/igt@kms_dp_link_training@uhbr-sst.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13748">i915#137=
48</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_dp_link_training@uhbr-sst.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/17292">i915#17292</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dp_link_training@uhbr-sst-tbtalt-train:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_dp_link_training@uhbr-sst-tbt=
alt-train.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-glk4/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/17477">i915#17477</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_dp_link_training@uhbr-sst-t=
btalt-train.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-mtlp-3/igt@kms_dp_link_training@uhbr-sst-tbtalt-trai=
n.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/17295">i915#17295</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dp_linktrain_fallback@dp-fallback:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_dp_linktrain_fallback@dp-fall=
back.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17625">i915#17625</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_dp_linktrain_fallback@dp-fal=
lback.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg2-4/igt@kms_dp_linktrain_fallback@dp-fallback.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
6867">i915#16867</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_dp_linktrain_fallback@dp-fal=
lback.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/16867">i915#16867</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fallback:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_dp_linktrain_fallback@uhbr-to=
-hbr-fallback.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-glk8/igt@kms_dp_linktrain_fallback@uhbr-to-hbr-fal=
lback.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17548">i915#17548</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_dp_linktrain_fallback@uhbr-t=
o-hbr-fallback.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/16867">i915#16867</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_dp_linktrain_fallback@uhbr-=
to-hbr-fallback.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree=
/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_dp_linktrain_fallback@uhbr-to-hbr=
-fallback.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/16867">i915#16867</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_draw_crc@draw-method-mmap-gtt:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_draw_crc@draw-method-mmap-g=
tt.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-dg1-17/igt@kms_draw_crc@draw-method-mmap-gtt.html">SKIP</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8812">i=
915#8812</a>) +1 other test ( 2 skip )</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_draw_crc@draw-method-mmap-g=
tt.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-mtlp-6/igt@kms_draw_crc@draw-method-mmap-gtt.html">SKIP</a>) =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i=
915#3555</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/8812">i915#8812</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_draw_crc@draw-method-mmap-gtt=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/8812">i915#8812</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_draw_crc@draw-method-mmap-wc:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_draw_crc@draw-method-mmap-wc=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-dg2-8/igt@kms_draw_crc@draw-method-mmap-wc.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8812">i915#=
8812</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-basic:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_dsc@dsc-basic.html">SKIP</a> =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16361">=
i915#16361</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_dsc@dsc-basic.html">SKIP</a=
>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tg=
lu-8/igt@kms_dsc@dsc-basic.html">SKIP</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/16361">i915#16361</a>) +2 other tests (=
 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-fractional-bpp:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_dsc@dsc-fractional-bpp.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-dg2-11/igt@kms_dsc@dsc-fractional-bpp.html">SKIP</a>) (<a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16361">i915#16361</a>)=
 +4 other tests ( 2 skip )</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_dsc@dsc-fractional-bpp.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-rkl-3/igt@kms_dsc@dsc-fractional-bpp.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> /=
 <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16361">=
i915#16361</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-fractional-bpp-bigjoiner:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_dsc@dsc-fractional-bpp-bigj=
oiner.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg1-18/igt@kms_dsc@dsc-fractional-bpp-bigjoiner.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
6361">i915#16361</a>) +5 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-with-bpc-formats:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_dsc@dsc-with-bpc-formats.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-glk2/igt@kms_dsc@dsc-with-bpc-formats.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17458">i915#17458</a>=
) +4 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_dsc@dsc-with-bpc-formats-ultra=
joiner.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17458">i915#17458</a>) +3 other tests skip</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_dsc@dsc-with-bpc-formats-ult=
rajoiner.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/16361">i915#16361</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-with-output-formats-bigjoiner:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_dsc@dsc-with-output-formats-b=
igjoiner.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/17458">i915#17458</a>) +4 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-with-output-formats-with-bpc:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_dsc@dsc-with-output-formats-w=
ith-bpc.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/17458">i915#17458</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-with-output-formats-with-bpc-bigjoiner:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_dsc@dsc-with-output-formats-=
with-bpc-bigjoiner.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_dsc@dsc-with-output-formats-wit=
h-bpc-bigjoiner.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/16361">i915#16361</a>) +1 other test ( 2 skip )</l=
i>
</ul>
</li>
<li>
<p>igt@kms_fbcon_fbt@fbc-suspend:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_fbcon_fbt@fbc-suspend.html"=
>ABORT</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/15840">i915#15840</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_fbcon_fbt@psr:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_fbcon_fbt@psr.html">SKIP</a>=
, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2=
-4/igt@kms_fbcon_fbt@psr.html">SKIP</a>) (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/16680">i915#16680</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_fbcon_fbt@psr.html">SKIP</a>=
, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl=
-2/igt@kms_fbcon_fbt@psr.html">SKIP</a>) (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/16680">i915#16680</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_fbcon_fbt@psr.html">SKIP</a>=
 (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16680"=
>i915#16680</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_fbcon_fbt@psr.html">SKIP</a> =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17516">=
i915#17516</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_fbcon_fbt@psr.html">SKIP</a> (=
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17516">i=
915#17516</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_fbcon_fbt@psr-suspend:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-4/igt@kms_fbcon_fbt@psr-suspend.html">PASS</a> -&gt; (=
<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-=
4/igt@kms_fbcon_fbt@psr-suspend.html">INCOMPLETE</a>, <a href=3D"https://in=
tel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_fbcon_fbt@p=
sr-suspend.html">PASS</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/17907">i915#17907</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@chamelium:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_feature_discovery@chamelium=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-tglu-2/igt@kms_feature_discovery@chamelium.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2065">i915#=
2065</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@display-2x:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_feature_discovery@display-2=
x.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-mtlp-2/igt@kms_feature_discovery@display-2x.html">SKIP</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16081">i9=
15#16081</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@display-3x:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_feature_discovery@display-3x=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-dg2-3/igt@kms_feature_discovery@display-3x.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16081">i915=
#16081</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_feature_discovery@display-3=
x.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-dg1-19/igt@kms_feature_discovery@display-3x.html">SKIP</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16081">i9=
15#16081</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_feature_discovery@display-3x.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/17679">i915#17679</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_feature_discovery@display-3x.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/17679">i915#17679</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@display-4x:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_feature_discovery@display-4=
x.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-tglu-5/igt@kms_feature_discovery@display-4x.html">SKIP</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16081">i9=
15#16081</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@dp-mst:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_feature_discovery@dp-mst.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/17570">i915#17570</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_feature_discovery@dp-mst.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/17570">i915#17570</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_feature_discovery@dp-mst.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-dg2-11/igt@kms_feature_discovery@dp-mst.html">SKIP</a>) (<a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16599">i915#16599<=
/a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_feature_discovery@dp-mst.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-dg1-15/igt@kms_feature_discovery@dp-mst.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16599">i915#165=
99</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@hdr:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_feature_discovery@hdr.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17539">i915#17539</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@psr2:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_feature_discovery@psr2.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/658">i915#658</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@vrr:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_feature_discovery@vrr.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-glk8/igt@kms_feature_discovery@vrr.html">SKIP</a>) (<a href=3D"https://=
gitlab.freedesktop.org/drm/i915/kernel/-/issues/17539">i915#17539</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_feature_discovery@vrr.html">=
SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-dg2-5/igt@kms_feature_discovery@vrr.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/16600">i915#16600</a>)</l=
i>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_feature_discovery@vrr.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/16600">i915#16600</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_feature_discovery@vrr.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-dg1-18/igt@kms_feature_discovery@vrr.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16600">i915#16600</a>)<=
/li>
</ul>
</li>
<li>
<p>igt@kms_fence_pin_leak:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_fence_pin_leak.html">SKIP</a=
>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg=
2-8/igt@kms_fence_pin_leak.html">SKIP</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/4881">i915#4881</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_fence_pin_leak.html">SKIP</=
a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-d=
g1-14/igt@kms_fence_pin_leak.html">SKIP</a>) (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/4881">i915#4881</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-dpms-vs-vblank-race:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_flip@2x-dpms-vs-vblank-race.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-rkl-4/igt@kms_flip@2x-dpms-vs-vblank-race.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9934">i915#99=
34</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-flip-vs-dpms-on-nop:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_flip@2x-flip-vs-dpms-on-nop.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-rkl-7/igt@kms_flip@2x-flip-vs-dpms-on-nop.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#1=
4544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/9934">i915#9934</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_flip@2x-flip-vs-dpms-on-nop=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-tglu-3/igt@kms_flip@2x-flip-vs-dpms-on-nop.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9934">i915#=
9934</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_flip@2x-flip-vs-dpms-on-nop=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-mtlp-1/igt@kms_flip@2x-flip-vs-dpms-on-nop.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9934">i915#=
9934</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-flip-vs-panning:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_flip@2x-flip-vs-panning.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-dg1-19/igt@kms_flip@2x-flip-vs-panning.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9934">i915#9934</a>=
) +8 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-flip-vs-suspend:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_flip@2x-flip-vs-suspend.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-mtlp-3/igt@kms_flip@2x-flip-vs-suspend.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3637">i915#3637</a>=
 / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9934"=
>i915#9934</a>) +4 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-flip-vs-suspend-interruptible:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_flip@2x-flip-vs-suspend-inter=
ruptible.html">INCOMPLETE</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-glk2/igt@kms_flip@2x-flip-vs-suspend-interruptibl=
e.html">INCOMPLETE</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/12314">i915#12314</a> / <a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/12745">i915#12745</a> / <a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17183">i91=
5#17183</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/4839">i915#4839</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-flip-vs-suspend-interruptible@ac-hdmi-a1-hdmi-a2:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_flip@2x-flip-vs-suspend-inter=
ruptible@ac-hdmi-a1-hdmi-a2.html">INCOMPLETE</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_flip@2x-flip-vs-s=
uspend-interruptible@ac-hdmi-a1-hdmi-a2.html">INCOMPLETE</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12314">i915#12314</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1274=
5">i915#12745</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/13356">i915#13356</a> / <a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/17183">i915#17183</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-flip-vs-wf_vblank-interruptible:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_flip@2x-flip-vs-wf_vblank-in=
terruptible.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/9934">i915#9934</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-modeset-vs-vblank-race:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_flip@2x-modeset-vs-vblank-r=
ace.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-tglu-10/igt@kms_flip@2x-modeset-vs-vblank-race.html">SKIP</a=
>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3637=
">i915#3637</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/9934">i915#9934</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-modeset-vs-vblank-race-interruptible:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_flip@2x-modeset-vs-vblank-ra=
ce-interruptible.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/3637">i915#3637</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/9934">i915#9934</a>) +1 other test s=
kip</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-plain-flip-fb-recreate:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_flip@2x-plain-flip-fb-recrea=
te.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/3637">i915#3637</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/9934">i915#9934</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-plain-flip-fb-recreate-interruptible:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_flip@2x-plain-flip-fb-recrea=
te-interruptible.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/9934">i915#9934</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-single-buffer-flip-vs-dpms-off-vs-modeset-interruptible:=
</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_flip@2x-single-buffer-flip-vs=
-dpms-off-vs-modeset-interruptible.html">SKIP</a> (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/9934">i915#9934</a>) +1 other te=
st skip</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-wf_vblank-ts-check:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_flip@2x-wf_vblank-ts-check.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg2-8/igt@kms_flip@2x-wf_vblank-ts-check.html">SKIP</a>) (<a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9934">i915#993=
4</a>) +10 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip@flip-vs-expired-vblank:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_flip@flip-vs-expired-vblank.=
html">PASS</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg2-8/igt@kms_flip@flip-vs-expired-vblank.html">FAIL</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13027">i915#1=
3027</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip@flip-vs-expired-vblank@a-hdmi-a3:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_flip@flip-vs-expired-vblank@a=
-hdmi-a3.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/13027">i915#13027</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip@flip-vs-fences-interruptible:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_flip@flip-vs-fences-interru=
ptible.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-mtlp-6/igt@kms_flip@flip-vs-fences-interruptible.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/8381">i915#8381</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip@flip-vs-suspend-interruptible:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_flip@flip-vs-suspend-interrupt=
ible.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/12745">i915#12745</a> / <a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17183">i915#17183</a> / =
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4839">i9=
15#4839</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_flip@flip-vs-suspend-interrup=
tible.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/12745">i915#12745</a> / <a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17183">i915#17183</a> /=
 <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4839">i=
915#4839</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip@flip-vs-suspend-interruptible@a-hdmi-a1:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_flip@flip-vs-suspend-interrupt=
ible@a-hdmi-a1.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/12745">i915#12745</a> / <a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17183">i915#17=
183</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_flip@flip-vs-suspend-interrup=
tible@a-hdmi-a1.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/12745">i915#12745</a> / <a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17183">i915#1=
7183</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-downscal=
ing:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_flip_scaled_crc@flip-32bpp-4t=
ile-to-32bpp-4tiledg2rcccs-downscaling.html">SKIP</a>, <a href=3D"https://i=
ntel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_flip_scaled_=
crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling.html">SKIP</a>) (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17484">i91=
5#17484</a>) +6 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-upscalin=
g:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_flip_scaled_crc@flip-32bpp-=
4tile-to-32bpp-4tiledg2rcccs-upscaling.html">SKIP</a>, <a href=3D"https://i=
ntel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_flip_scale=
d_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-upscaling.html">SKIP</a>) (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15643">i91=
5#15643</a>) +7 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-64bpp-4tile-upscaling:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_flip_scaled_crc@flip-32bpp-4t=
ile-to-64bpp-4tile-upscaling.html">SKIP</a> (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-32bpp-linear-to-64bpp-linear-downscaling@pi=
pe-a-valid-mode:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_flip_scaled_crc@flip-32bpp-li=
near-to-64bpp-linear-downscaling@pipe-a-valid-mode.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17522">i915#175=
22</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-upscaling:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_flip_scaled_crc@flip-32bpp-=
yftile-to-64bpp-yftile-upscaling.html">SKIP</a>, <a href=3D"https://intel-g=
fx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_flip_scaled_crc@=
flip-32bpp-yftile-to-64bpp-yftile-upscaling.html">SKIP</a>) (<a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a>)=
 +1 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_flip_scaled_crc@flip-32bpp-y=
ftile-to-64bpp-yftile-upscaling.html">SKIP</a> (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-32bpp-yftileccs-to-64bpp-yftile-upscaling:<=
/p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_flip_scaled_crc@flip-32bpp-yf=
tileccs-to-64bpp-yftile-upscaling.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_flip_scaled_crc@f=
lip-32bpp-yftileccs-to-64bpp-yftile-upscaling.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17493">i915#17493</a=
>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytileccs-downscaling:<=
/p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_flip_scaled_crc@flip-32bpp-=
ytile-to-32bpp-ytileccs-downscaling.html">SKIP</a> (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytilegen12rcccs-upscal=
ing:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_flip_scaled_crc@flip-32bpp-yt=
ile-to-32bpp-ytilegen12rcccs-upscaling.html">SKIP</a> (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/17493">i915#17493</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_flip_scaled_crc@flip-32bpp-yti=
le-to-32bpp-ytilegen12rcccs-upscaling.html">SKIP</a> (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/17493">i915#17493</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-upscaling:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_flip_scaled_crc@flip-64bpp-4=
tile-to-32bpp-4tile-upscaling.html">SKIP</a>, <a href=3D"https://intel-gfx-=
ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_flip_scaled_crc@flip=
-64bpp-4tile-to-32bpp-4tile-upscaling.html">SKIP</a>) (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a>) +2 ot=
her tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tiledg2rcccs-downscal=
ing:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_flip_scaled_crc@flip-64bpp-4t=
ile-to-32bpp-4tiledg2rcccs-downscaling.html">SKIP</a> (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/17484">i915#17484</a>) +1 ot=
her test skip</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_flip_scaled_crc@flip-64bpp-4ti=
le-to-32bpp-4tiledg2rcccs-downscaling.html">SKIP</a> (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/17484">i915#17484</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-upscaling:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_flip_scaled_crc@flip-64bpp-xt=
ile-to-32bpp-xtile-upscaling.html">SKIP</a> (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/17522">i915#17522</a>) +5 other tests =
skip</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-upscaling@pipe-a=
-valid-mode:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_flip_scaled_crc@flip-64bpp-xti=
le-to-32bpp-xtile-upscaling@pipe-a-valid-mode.html">SKIP</a> (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17522">i915#17522</a>=
) +7 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-downscaling:</=
p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_flip_scaled_crc@flip-64bpp-y=
ftile-to-16bpp-yftile-downscaling.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_flip_scaled_crc@=
flip-64bpp-yftile-to-16bpp-yftile-downscaling.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a=
>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-32bpp-yftile-upscaling:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_flip_scaled_crc@flip-64bpp-=
yftile-to-32bpp-yftile-upscaling.html">SKIP</a>, <a href=3D"https://intel-g=
fx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_flip_scaled_crc@=
flip-64bpp-yftile-to-32bpp-yftile-upscaling.html">SKIP</a>) (<a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a>)=
 +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-16bpp-ytile-upscaling:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_flip_scaled_crc@flip-64bpp-yt=
ile-to-16bpp-ytile-upscaling.html">SKIP</a> (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a> / <a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5190">i915#5190</a>)</=
li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytile-downscaling:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_flip_scaled_crc@flip-64bpp-y=
tile-to-32bpp-ytile-downscaling.html">SKIP</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_flip_scaled_crc@fl=
ip-64bpp-ytile-to-32bpp-ytile-downscaling.html">SKIP</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a> / =
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5190">i9=
15#5190</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytilegen12rcccs-upscal=
ing:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_flip_scaled_crc@flip-64bpp-y=
tile-to-32bpp-ytilegen12rcccs-upscaling.html">SKIP</a> (<a href=3D"https://=
gitlab.freedesktop.org/drm/i915/kernel/-/issues/15643">i915#15643</a>) +1 o=
ther test skip</li>
</ul>
</li>
<li>
<p>igt@kms_force_connector_basic@force-edid:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-2/igt@kms_force_connector_basic@force-edid.html">PASS<=
/a> -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-mtlp-1/igt@kms_force_connector_basic@force-edid.html">SKIP</a> (<a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15672">i915#15=
672</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_force_connector_basic@force-load-detect:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_force_connector_basic@force-l=
oad-detect.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17465">i915#17465</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_force_connector_basic@force-=
load-detect.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/17452">i915#17452</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_force_connector_basic@force=
-load-detect.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-mtlp-4/igt@kms_force_connector_basic@force-load-det=
ect.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17452">i915#17452</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-indfb-draw-mmap-wc:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_frontbuffer_tracking@fbc-1p-=
offscreen-pri-indfb-draw-mmap-wc.html">SKIP</a> (<a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/15104">i915#15104</a> / <a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15990">i915#15990<=
/a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-shrfb-draw-mmap-gtt:</=
p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_frontbuffer_tracking@fbc-1p-=
offscreen-pri-shrfb-draw-mmap-gtt.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_trac=
king@fbc-1p-offscreen-pri-shrfb-draw-mmap-gtt.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15104">i915#15104</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1599=
0">i915#15990</a>) +2 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_frontbuffer_tracking@fbc-1p=
-offscreen-pri-shrfb-draw-mmap-gtt.html">SKIP</a>, <a href=3D"https://intel=
-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_frontbuffer_tr=
acking@fbc-1p-offscreen-pri-shrfb-draw-mmap-gtt.html">SKIP</a>) (<a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15104">i915#15104<=
/a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15=
990">i915#15990</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-gtt:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@fbc-2p-=
primscrn-cur-indfb-draw-mmap-gtt.html">SKIP</a>, <a href=3D"https://intel-g=
fx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_track=
ing@fbc-2p-primscrn-cur-indfb-draw-mmap-gtt.html">SKIP</a>) (<a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> =
/ <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428"=
>i915#17428</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/1825">i915#1825</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_frontbuffer_tracking@fbc-2p=
-primscrn-cur-indfb-draw-mmap-gtt.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_frontbuffer_tra=
cking@fbc-2p-primscrn-cur-indfb-draw-mmap-gtt.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15990">i915#15990</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8708=
">i915#8708</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-2p-primscrn-cur-indfb-draw-mmap-wc:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@fbc-2p-=
primscrn-cur-indfb-draw-mmap-wc.html">SKIP</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracki=
ng@fbc-2p-primscrn-cur-indfb-draw-mmap-wc.html">SKIP</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15990">i915#15990</a> / =
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8708">i9=
15#8708</a>) +22 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-2p-primscrn-indfb-plflip-blt:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_frontbuffer_tracking@fbc-2p-=
primscrn-indfb-plflip-blt.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@fbc=
-2p-primscrn-indfb-plflip-blt.html">SKIP</a>) (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a>) +45 other tes=
ts ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-2p-primscrn-pri-indfb-draw-blt:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_frontbuffer_tracking@fbc-2p=
-primscrn-pri-indfb-draw-blt.html">SKIP</a>, <a href=3D"https://intel-gfx-c=
i.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_frontbuffer_tracking=
@fbc-2p-primscrn-pri-indfb-draw-blt.html">SKIP</a>) (<a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/15991">i915#15991</a> / <a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17=
428</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/1825">i915#1825</a>) +17 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-2p-primscrn-spr-indfb-draw-blt:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@fbc-2p-p=
rimscrn-spr-indfb-draw-blt.html">SKIP</a> (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/15991">i915#15991</a> / <a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>) +17=
 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-cur-indfb-draw-render:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_tracking@fbc-2p-=
scndscrn-cur-indfb-draw-render.html">SKIP</a> (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a>) +37 other tes=
ts skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-pri-indfb-draw-mmap-wc:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_frontbuffer_tracking@fbc-2p-=
scndscrn-pri-indfb-draw-mmap-wc.html">SKIP</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracki=
ng@fbc-2p-scndscrn-pri-indfb-draw-mmap-wc.html">SKIP</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a> / =
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1825">i9=
15#1825</a>) +6 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbc-suspend:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_frontbuffer_tracking@fbc-suspe=
nd.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/10056">i915#10056</a> / <a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/16593">i915#16593</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-indfb-draw-pwrite:</=
p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_frontbuffer_tracking@fbchdr-=
1p-primscrn-pri-indfb-draw-pwrite.html">SKIP</a> (<a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +9 other t=
ests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-shrfb-draw-render:</=
p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@fbchdr-=
1p-primscrn-pri-shrfb-draw-render.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_trac=
king@fbchdr-1p-primscrn-pri-shrfb-draw-render.html">PASS</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a=
>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-blt:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_frontbuffer_tracking@fbchdr-1p=
-primscrn-spr-indfb-draw-blt.html">SKIP</a> (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/17517">i915#17517</a>) +42 other tests=
 skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-mmap-cpu:=
</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_frontbuffer_tracking@fbchdr-=
1p-primscrn-spr-indfb-draw-mmap-cpu.html">SKIP</a>, <a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_frontbuffer_tr=
acking@fbchdr-1p-primscrn-spr-indfb-draw-mmap-cpu.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15989">i915#159=
89</a>) +8 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-fullscreen:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_frontbuffer_tracking@fbchdr-=
1p-primscrn-spr-indfb-fullscreen.html">SKIP</a> (<a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +1 other te=
st skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-1p-shrfb-fliptrack-mmap-gtt:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_frontbuffer_tracking@fbchdr-=
1p-shrfb-fliptrack-mmap-gtt.html">SKIP</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/15990">i915#15990</a>) +3 other tests s=
kip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-indfb-pgflip-blt:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_frontbuffer_tracking@fbchdr-=
2p-primscrn-indfb-pgflip-blt.html">SKIP</a> (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/15991">i915#15991</a> / <a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a>)=
 +8 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-pri-indfb-draw-blt:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_frontbuffer_tracking@fbchdr=
-2p-primscrn-pri-indfb-draw-blt.html">SKIP</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_frontbuffer_track=
ing@fbchdr-2p-primscrn-pri-indfb-draw-blt.html">SKIP</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15991">i915#15991</a> / =
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i=
915#17428</a>) +12 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-spr-indfb-move:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_frontbuffer_tracking@fbchdr-2=
p-primscrn-spr-indfb-move.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_frontbuffer_tracking@fbch=
dr-2p-primscrn-spr-indfb-move.html">SKIP</a>) (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17517">i915#17517</a>) +33 other tes=
ts ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-2p-scndscrn-pri-indfb-draw-mmap-gtt:=
</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk8/igt@kms_frontbuffer_tracking@fbchdr-2p-scndscrn-pri-in=
dfb-draw-mmap-gtt.html">PASS</a> -&gt; (<a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@fbchdr=
-2p-scndscrn-pri-indfb-draw-mmap-gtt.html">SKIP</a>, <a href=3D"https://int=
el-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_frontbuffer_tr=
acking@fbchdr-2p-scndscrn-pri-indfb-draw-mmap-gtt.html">PASS</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17517">i915#175=
17</a>) +1 other test ( 1 pass, 1 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-indfb-scaledprimary:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_frontbuffer_tracking@fbchdr=
-indfb-scaledprimary.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_frontbuffer_tracking@fbchdr-=
indfb-scaledprimary.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +16 other tests ( 2 ski=
p )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-rgb565-draw-blt:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_frontbuffer_tracking@fbchdr=
-rgb565-draw-blt.html">PASS</a>, <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_tracking@fbchdr-rgb56=
5-draw-blt.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/15989">i915#15989</a>) +2 other tests ( 1 pass, 1 skip =
)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-tiling-4:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_frontbuffer_tracking@fbchdr-=
tiling-4.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/5439">i915#5439</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-tiling-y:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@fbchdr-t=
iling-y.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/10055">i915#10055</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-1p-offscreen-pri-shrfb-draw-blt:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_frontbuffer_tracking@fbcpsr-=
1p-offscreen-pri-shrfb-draw-blt.html">SKIP</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_frontbuffer_tracki=
ng@fbcpsr-1p-offscreen-pri-shrfb-draw-blt.html">SKIP</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15102">i915#15102</a>) +=
35 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw-mmap-gtt:=
</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsr-1=
p-primscrn-cur-indfb-draw-mmap-gtt.html">SKIP</a> (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15102">i915#151=
02</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-pri-shrfb-draw-mmap-wc:<=
/p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_tracking@fbcpsr-=
1p-primscrn-pri-shrfb-draw-mmap-wc.html">SKIP</a> (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/15990">i915#15990</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8708">i915#8708=
</a>) +6 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-pri-indfb-draw-blt:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_frontbuffer_tracking@fbcpsr-2=
p-primscrn-pri-indfb-draw-blt.html">SKIP</a> (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/17482">i915#17482</a>) +100 other tes=
ts skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-cur-indfb-draw-mmap-wc:<=
/p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_frontbuffer_tracking@fbcpsr-2=
p-scndscrn-cur-indfb-draw-mmap-wc.html">SKIP</a> (<a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1825">i915#1825=
</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-cur-indfb-onoff:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_frontbuffer_tracking@fbcpsr-=
2p-scndscrn-cur-indfb-onoff.html">SKIP</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/15991">i915#15991</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a> /=
 <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1825">i=
915#1825</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-rgb565-draw-mmap-wc:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_frontbuffer_tracking@fbcpsr=
-rgb565-draw-mmap-wc.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_frontbuffer_tracking@fbcpsr-=
rgb565-draw-mmap-wc.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/15990">i915#15990</a> / <a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/8708">i915#8708</a>) +23 other=
 tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-tiling-4:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_frontbuffer_tracking@fbcpsr-t=
iling-4.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/17559">i915#17559</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_frontbuffer_tracking@fbcpsr=
-tiling-4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-tglu-5/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/5439">i915#5439</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-indfb-pgflip-blt:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_frontbuffer_tracking@fbcps=
rhdr-1p-primscrn-indfb-pgflip-blt.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_frontbuffer_tra=
cking@fbcpsrhdr-1p-primscrn-indfb-pgflip-blt.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15102">i915#15102</a>=
) +28 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-shrfb-plflip-blt:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_tracking@fbcpsrh=
dr-1p-primscrn-shrfb-plflip-blt.html">SKIP</a> (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/15102">i915#15102</a>) +10 other te=
sts skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-spr-indfb-draw-blt:</=
p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@fbcpsrh=
dr-1p-primscrn-spr-indfb-draw-blt.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_frontbuffer_trac=
king@fbcpsrhdr-1p-primscrn-spr-indfb-draw-blt.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15102">i915#15102</a=
>) +19 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-rte:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@fbcpsrh=
dr-1p-rte.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-rte.ht=
ml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/15102">i915#15102</a>) +6 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-cur-indfb-draw-mmap-g=
tt:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_tracking@fbcpsrh=
dr-2p-primscrn-cur-indfb-draw-mmap-gtt.html">SKIP</a> (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/15990">i915#15990</a>) +14 o=
ther tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-4:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_frontbuffer_tracking@fbcpsrhd=
r-tiling-4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-4.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/17559">i915#17559</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_frontbuffer_tracking@fbcpsr=
hdr-tiling-4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-dg1-14/igt@kms_frontbuffer_tracking@fbcpsrhdr-tilin=
g-4.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/5439">i915#5439</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-y:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_frontbuffer_tracking@fbcpsr=
hdr-tiling-y.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-dg1-19/igt@kms_frontbuffer_tracking@fbcpsrhdr-tilin=
g-y.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/15102">i915#15102</a>) +43 other tests ( 2 skip )</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@fbcpsrh=
dr-tiling-y.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@fbcpsrhdr-tiling-=
y.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/10055">i915#10055</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-pwrite:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-ind=
fb-draw-pwrite.html">PASS</a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_frontbuffer_tracking@hdr-1p-o=
ffscreen-pri-indfb-draw-pwrite.html">SKIP</a>, <a href=3D"https://intel-gfx=
-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_trackin=
g@hdr-1p-offscreen-pri-indfb-draw-pwrite.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +2=
 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-render:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-11/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-in=
dfb-draw-render.html">PASS</a> -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@hdr-1p-o=
ffscreen-pri-indfb-draw-render.html">SKIP</a> (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-primscrn-cur-indfb-draw-blt:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@hdr-1p-p=
rimscrn-cur-indfb-draw-blt.html">SKIP</a> (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +4 other tests sk=
ip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-blt:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_frontbuffer_tracking@hdr-1p=
-primscrn-pri-indfb-draw-blt.html">SKIP</a>, <a href=3D"https://intel-gfx-c=
i.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_frontbuffer_tracking=
@hdr-1p-primscrn-pri-indfb-draw-blt.html">SKIP</a>) (<a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +12 oth=
er tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-gtt:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk8/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb=
-draw-mmap-gtt.html">PASS</a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_frontbuffer_tracking@hdr-1p-pr=
imscrn-pri-indfb-draw-mmap-gtt.html">SKIP</a>, <a href=3D"https://intel-gfx=
-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_frontbuffer_tracking=
@hdr-1p-primscrn-pri-indfb-draw-mmap-gtt.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/17517">i915#17517</a>) +3=
 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-blt:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk8/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb=
-draw-blt.html">PASS</a> -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-glk5/igt@kms_frontbuffer_tracking@hdr-1p-primscrn=
-pri-shrfb-draw-blt.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/17517">i915#17517</a>) +2 other tests skip</li>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrf=
b-draw-blt.html">PASS</a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@hdr-1p-prims=
crn-pri-shrfb-draw-blt.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-1p=
-primscrn-pri-shrfb-draw-blt.html">PASS</a>) (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +2 other tests=
 ( 1 pass, 1 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-mmap-wc:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@hdr-1p-=
primscrn-pri-shrfb-draw-mmap-wc.html">SKIP</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_frontbuffer_tracki=
ng@hdr-1p-primscrn-pri-shrfb-draw-mmap-wc.html">SKIP</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15990">i915#15990</a>) +=
31 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-pwrite:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@hdr-1p-p=
rimscrn-pri-shrfb-draw-pwrite.html">SKIP</a> (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +2 other tests=
 skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-render:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-11/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shr=
fb-draw-render.html">PASS</a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@hdr-1p-p=
rimscrn-pri-shrfb-draw-render.html">SKIP</a>, <a href=3D"https://intel-gfx-=
ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_frontbuffer_tracking=
@hdr-1p-primscrn-pri-shrfb-draw-render.html">SKIP</a>) (<a href=3D"https://=
gitlab.freedesktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +3 o=
ther tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-primscrn-shrfb-pgflip-blt:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_frontbuffer_tracking@hdr-1p-=
primscrn-shrfb-pgflip-blt.html">SKIP</a> (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/15989">i915#15989</a>) +4 other tests ski=
p</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-2p-primscrn-cur-indfb-draw-mmap-gtt:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_frontbuffer_tracking@hdr-2p=
-primscrn-cur-indfb-draw-mmap-gtt.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_frontbuffer_tra=
cking@hdr-2p-primscrn-cur-indfb-draw-mmap-gtt.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a=
>) +80 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-cur-indfb-move:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-2p-s=
cndscrn-cur-indfb-move.html">SKIP</a> (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a>) +1 ot=
her test skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-pri-shrfb-draw-mmap-gtt:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@hdr-2p-s=
cndscrn-pri-shrfb-draw-mmap-gtt.html">SKIP</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_frontbuffer_trackin=
g@hdr-2p-scndscrn-pri-shrfb-draw-mmap-gtt.html">PASS</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17517">i915#17517</a>) +=
15 other tests ( 1 pass, 1 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-rgb101010-draw-mmap-wc:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_tracking@hdr-rgb1=
01010-draw-mmap-wc.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/15990">i915#15990</a>) +13 other tests skip</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@hdr-rgb=
101010-draw-mmap-wc.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/=
tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_frontbuffer_tracking@hdr-rgb10=
1010-draw-mmap-wc.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/15989">i915#15989</a>) +13 other tests ( 2 skip =
)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-suspend:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_frontbuffer_tracking@hdr-susp=
end.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/13356">i915#13356</a> / <a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/16056">i915#16056</a> / <a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/16593">i915#16593</a>)</l=
i>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-1p-offscreen-pri-shrfb-draw-blt:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_frontbuffer_tracking@psr-1p-=
offscreen-pri-shrfb-draw-blt.html">SKIP</a> (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/15102">i915#15102</a>) +20 other tests=
 skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-1p-primscrn-cur-indfb-move:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_frontbuffer_tracking@psr-1p-p=
rimscrn-cur-indfb-move.html">SKIP</a> (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/15102">i915#15102</a>) +14 other tests skip<=
/li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-1p-primscrn-pri-indfb-draw-mmap-cpu:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_frontbuffer_tracking@psr-1p-pr=
imscrn-pri-indfb-draw-mmap-cpu.html">SKIP</a> (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17482">i915#17482</a>) +102 other te=
sts skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-2p-primscrn-cur-indfb-onoff:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_frontbuffer_tracking@psr-2p-p=
rimscrn-cur-indfb-onoff.html">SKIP</a> (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/17482">i915#17482</a>) +42 other tests skip=
</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_frontbuffer_tracking@psr-2p-p=
rimscrn-pri-shrfb-draw-mmap-gtt.html">SKIP</a> (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/15990">i915#15990</a> / <a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8708">i915#8708</a>=
) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-render:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_frontbuffer_tracking@psr-2p-=
primscrn-pri-shrfb-draw-render.html">SKIP</a>, <a href=3D"https://intel-gfx=
-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_frontbuffer_trackin=
g@psr-2p-primscrn-pri-shrfb-draw-render.html">SKIP</a>) (<a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/15991">i915#15991</a> / <a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915=
#5354</a>) +39 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-2p-scndscrn-spr-indfb-draw-mmap-cpu:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@psr-2p-s=
cndscrn-spr-indfb-draw-mmap-cpu.html">SKIP</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_frontbuffer_trackin=
g@psr-2p-scndscrn-spr-indfb-draw-mmap-cpu.html">SKIP</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17482">i915#17482</a>) +=
110 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-1p-offscreen-pri-indfb-draw-pwrite:<=
/p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_frontbuffer_tracking@psrhdr=
-1p-offscreen-pri-indfb-draw-pwrite.html">SKIP</a>, <a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_frontbuffer_t=
racking@psrhdr-1p-offscreen-pri-indfb-draw-pwrite.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15989">i915#159=
89</a>) +8 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-cur-indfb-draw-mmap-wc:<=
/p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_frontbuffer_tracking@psrhdr=
-1p-primscrn-cur-indfb-draw-mmap-wc.html">SKIP</a>, <a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_frontbuffer_t=
racking@psrhdr-1p-primscrn-cur-indfb-draw-mmap-wc.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15990">i915#159=
90</a>) +28 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-2p-pri-indfb-multidraw:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_tracking@psrhdr-=
2p-pri-indfb-multidraw.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_frontbuffer_tracking@psrhdr=
-2p-pri-indfb-multidraw.html">SKIP</a>) (<a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/15991">i915#15991</a>) +43 other tests ( 2=
 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-cur-indfb-draw-blt:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_frontbuffer_tracking@psrhdr=
-2p-primscrn-cur-indfb-draw-blt.html">SKIP</a>, <a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_frontbuffer_track=
ing@psrhdr-2p-primscrn-cur-indfb-draw-blt.html">SKIP</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a>) +=
90 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-pri-indfb-draw-mmap-gtt:=
</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_frontbuffer_tracking@psrhdr=
-2p-primscrn-pri-indfb-draw-mmap-gtt.html">SKIP</a>, <a href=3D"https://int=
el-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_frontbuffer_=
tracking@psrhdr-2p-primscrn-pri-indfb-draw-mmap-gtt.html">SKIP</a>) (<a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15990">i915#15=
990</a>) +6 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-pri-shrfb-draw-blt:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_frontbuffer_tracking@psrhdr-=
2p-primscrn-pri-shrfb-draw-blt.html">SKIP</a> (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a>) +32 other tes=
ts skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-pri-shrfb-draw-blt:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_tracking@psrhdr-2=
p-scndscrn-pri-shrfb-draw-blt.html">SKIP</a> (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/15991">i915#15991</a>) +17 other test=
s skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-pri-shrfb-draw-render:</=
p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_frontbuffer_tracking@psrhdr-=
2p-scndscrn-pri-shrfb-draw-render.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_trac=
king@psrhdr-2p-scndscrn-pri-shrfb-draw-render.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1742=
8">i915#17428</a>) +7 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-spr-indfb-draw-render:</=
p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_frontbuffer_tracking@psrhdr-2=
p-scndscrn-spr-indfb-draw-render.html">SKIP</a> (<a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a>) +23 other t=
ests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psrhdr-slowdraw:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_frontbuffer_tracking@psrhdr-=
slowdraw.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/15102">i915#15102</a>) +18 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_hdmi_audio_bw@audio-bw-hblank160:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-7/igt@kms_hdmi_audio_bw@audio-bw-hblank160.html">PASS</=
a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-dg2-8/igt@kms_hdmi_audio_bw@audio-bw-hblank160.html">PASS</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@k=
ms_hdmi_audio_bw@audio-bw-hblank160.html">SKIP</a>) (<a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/17357">i915#17357</a>) +1 othe=
r test ( 1 pass, 1 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_hdmi_audio_bw@audio-bw-hblank80:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-2/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html">PASS</=
a> -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-tglu-10/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html">FAIL</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17104">i915#171=
04</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_hdmi_audio_bw@suspend-disk-=
audio-recovery.html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_hdmi_audio_bw@suspend-disk-audio-r=
ecovery.html">FAIL</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/17101">i915#17101</a> / <a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/17108">i915#17108</a> / <a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/17188">i915#17188</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_hdmi_audio_bw@suspend-disk-au=
dio-recovery.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/17101">i915#17101</a> / <a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/17108">i915#17108</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_hdr@bpc-switch:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_hdr@bpc-switch.html">SKIP</a>=
, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk=
2/igt@kms_hdr@bpc-switch.html">SKIP</a>) (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/17498">i915#17498</a>) +1 other test ( 2 =
skip )</li>
</ul>
</li>
<li>
<p>igt@kms_hdr@bpc-switch-dpms:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_hdr@bpc-switch-dpms.html">PASS</a> -&gt; (<a =
href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/ig=
t@kms_hdr@bpc-switch-dpms.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_hdr@bpc-switch-dpms.html=
">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/16644">i915#16644</a> / <a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/3555">i915#3555</a> / <a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/8228">i915#8228</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_hdr@invalid-metadata-sizes:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_hdr@invalid-metadata-sizes.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/16518">i915#16518</a> / <a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/3555">i915#3555</a> / <a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/8228">i915#8228</a>) +1 other test skip=
</li>
</ul>
</li>
<li>
<p>igt@kms_hdr@static-toggle:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_hdr@static-toggle.html">SK=
IP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-tglu-7/igt@kms_hdr@static-toggle.html">SKIP</a>) (<a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8228">i915#8228=
</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_hdr@static-toggle-dpms:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_hdr@static-toggle-dpms.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17498">i915#17498</a>) +1 other test skip</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_hdr@static-toggle-dpms.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17498">i915#17498</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_hdr@static-toggle-suspend:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_hdr@static-toggle-suspend.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-dg2-3/igt@kms_hdr@static-toggle-suspend.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16518">i915#165=
18</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/3555">i915#3555</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/8228">i915#8228</a>) +1 other test ( 2 skip )</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_hdr@static-toggle-suspend.ht=
ml">INCOMPLETE</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-rkl-8/igt@kms_hdr@static-toggle-suspend.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15436">i915=
#15436</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/16644">i915#16644</a> / <a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/3555">i915#3555</a> / <a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/8228">i915#8228</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_hdr@static-toggle-suspend.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-dg1-15/igt@kms_hdr@static-toggle-suspend.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555=
</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8=
228">i915#8228</a>) +4 other tests ( 2 skip )</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_hdr@static-toggle-suspend.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17498">i915#17498</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_hdr@static-toggle-suspend@pipe-a-hdmi-a-2-xrgb2101010:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_hdr@static-toggle-suspend@pip=
e-a-hdmi-a-2-xrgb2101010.html">INCOMPLETE</a> (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/15436">i915#15436</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_joiner@basic-max-non-joiner:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_joiner@basic-max-non-joiner.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/17575">i915#17575</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_joiner@basic-ultra-joiner:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_joiner@basic-ultra-joiner.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/17567">i915#17567</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_joiner@basic-ultra-joiner.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17567">i915#17567</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_joiner@invalid-modeset-big-joiner:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_joiner@invalid-modeset-big-j=
oiner.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/15460">i915#15460</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_joiner@invalid-modeset-big-jo=
iner.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/17512">i915#17512</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_joiner@invalid-modeset-ultra-joiner:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_joiner@invalid-modeset-ultr=
a-joiner.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-tglu-8/igt@kms_joiner@invalid-modeset-ultra-joiner.html=
">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/15458">i915#15458</a>) +1 other test ( 2 skip )</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_joiner@invalid-modeset-ultra=
-joiner.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-dg2-11/igt@kms_joiner@invalid-modeset-ultra-joiner.html"=
>SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/15458">i915#15458</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_joiner@invalid-modeset-ultra=
-joiner.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/15458">i915#15458</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_joiner@switch-modeset-ultra-=
joiner-big-joiner.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tr=
ee/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_joiner@switch-modeset-ultra-join=
er-big-joiner.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/15638">i915#15638</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/15722">i915#15722</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_joiner@switch-modeset-ultra=
-joiner-big-joiner.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_joiner@switch-modeset-ultra-jo=
iner-big-joiner.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/15638">i915#15638</a> / <a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/15722">i915#15722</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_joiner@switch-modeset-ultra-j=
oiner-big-joiner.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/17617">i915#17617</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_mst@mst-suspend-read-crc:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_mst@mst-suspend-read-crc.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-mtlp-5/igt@kms_mst@mst-suspend-read-crc.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16451">i915#164=
51</a>)</li>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_mst@mst-suspend-read-crc.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-glk9/igt@kms_mst@mst-suspend-read-crc.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17579">i915#17579</a>=
)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_mst@mst-suspend-read-crc.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-dg2-6/igt@kms_mst@mst-suspend-read-crc.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16451">i915#16451</=
a>)</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_mst@mst-suspend-read-crc.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-rkl-6/igt@kms_mst@mst-suspend-read-crc.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</=
a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/164=
51">i915#16451</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_mst@mst-suspend-read-crc.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-dg1-17/igt@kms_mst@mst-suspend-read-crc.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16451">i915#164=
51</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_mst@mst-suspend-read-crc.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-tglu-3/igt@kms_mst@mst-suspend-read-crc.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16451">i915#164=
51</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_multipipe_modeset@basic-max-pipe-crc-check:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_multipipe_modeset@basic-max-p=
ipe-crc-check.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/17701">i915#17701</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_multipipe_modeset@basic-max-pi=
pe-crc-check.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/17701">i915#17701</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_panel_fitting@legacy:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_panel_fitting@legacy.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/6301">i915#6301</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_pipe_b_c_ivb@enable-pipe-c-=
while-b-has-3-lanes.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/=
tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@kms_pipe_b_c_ivb@enable-pipe-c-wh=
ile-b-has-3-lanes.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/17455">i915#17455</a>) +5 other tests ( 2 skip )=
</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_pipe_b_c_ivb@enable-pipe-c-wh=
ile-b-has-3-lanes.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/17540">i915#17540</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_pipe_b_c_ivb@enable-pipe-c-whi=
le-b-has-3-lanes.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/17540">i915#17540</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pipe_b_c_ivb@pipe-b-dpms-off-modeset-pipe-c:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_pipe_b_c_ivb@pipe-b-dpms-off-=
modeset-pipe-c.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-glk5/igt@kms_pipe_b_c_ivb@pipe-b-dpms-off-modeset=
-pipe-c.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/17540">i915#17540</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pipe_stress@stress-xrgb8888-yftiled:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_pipe_stress@stress-xrgb8888=
-yftiled.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-tglu-3/igt@kms_pipe_stress@stress-xrgb8888-yftiled.html=
">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/14712">i915#14712</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pipe_stress@stress-xrgb8888-ytiled:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_pipe_stress@stress-xrgb8888=
-ytiled.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-mtlp-7/igt@kms_pipe_stress@stress-xrgb8888-ytiled.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/13705">i915#13705</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane@pixel-format-4-tiled-bm=
g-ccs-modifier.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/17479">i915#17479</a>) +6 other tests skip</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_plane@pixel-format-4-tiled-=
bmg-ccs-modifier.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_plane@pixel-format-4-tiled-bmg-c=
cs-modifier.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/15709">i915#15709</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier-source-clamping:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_plane@pixel-format-4-tiled-b=
mg-ccs-modifier-source-clamping.html">SKIP</a> (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/15709">i915#15709</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier-source-clamping:<=
/p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_plane@pixel-format-4-tiled-=
dg2-mc-ccs-modifier-source-clamping.html">SKIP</a>, <a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_plane@pixel-f=
ormat-4-tiled-dg2-mc-ccs-modifier-source-clamping.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15709">i915#157=
09</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_plane@pixel-format-4-tiled-dg=
2-rc-ccs-cc-modifier.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/17479">i915#17479</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier@pipe-a-plane-5=
:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_plane@pixel-format-4-tiled-d=
g2-rc-ccs-cc-modifier@pipe-a-plane-5.html">SKIP</a> (<a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/16386">i915#16386</a>) +1 othe=
r test skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-4-tiled-mtl-mc-ccs-modifier-source-clamping:<=
/p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_plane@pixel-format-4-tiled-m=
tl-mc-ccs-modifier-source-clamping.html">SKIP</a>, <a href=3D"https://intel=
-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane@pixel-for=
mat-4-tiled-mtl-mc-ccs-modifier-source-clamping.html">SKIP</a>) (<a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15709">i915#15709<=
/a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-4-tiled-mtl-rc-ccs-modifier:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_plane@pixel-format-4-tiled-=
mtl-rc-ccs-modifier.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/15709">i915#15709</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-4:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_plane@pixel-format-x-tiled-mo=
difier@pipe-b-plane-4.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_plane@pixel-format-x-tiled-mo=
difier@pipe-b-plane-4.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/17494">i915#17494</a>) +1 other test ( 2 ski=
p )</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-5:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane@pixel-format-x-tiled-m=
odifier@pipe-b-plane-5.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_plane@pixel-format-x-tiled=
-modifier@pipe-b-plane-5.html">SKIP</a>) (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/16386">i915#16386</a>) +1 other test ( 2 =
skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-7:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_plane@pixel-format-x-tiled-m=
odifier@pipe-b-plane-7.html">SKIP</a> (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/16386">i915#16386</a>) +1 other test skip</l=
i>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_plane@pixel-format-y-tiled-g=
en12-mc-ccs-modifier.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_plane@pixel-format-y-tiled-ge=
n12-mc-ccs-modifier.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/15709">i915#15709</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-cc-modifier-source-clamp=
ing:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_plane@pixel-format-y-tiled-gen=
12-rc-ccs-cc-modifier-source-clamping.html">SKIP</a> (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/17479">i915#17479</a>) +4 oth=
er tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-modifier-source-clamping=
:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane@pixel-format-y-tiled-ge=
n12-rc-ccs-modifier-source-clamping.html">SKIP</a>, <a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_plane@pixel-for=
mat-y-tiled-gen12-rc-ccs-modifier-source-clamping.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17479">i915#174=
79</a>) +1 other test ( 2 skip )</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_plane@pixel-format-y-tiled-g=
en12-rc-ccs-modifier-source-clamping.html">SKIP</a> (<a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/15709">i915#15709</a>) +2 othe=
r tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-yf-tiled-modifier-source-clamping:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_plane@pixel-format-yf-tiled=
-modifier-source-clamping.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_plane@pixel-format-yf-t=
iled-modifier-source-clamping.html">SKIP</a>) (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/15709">i915#15709</a>) +2 other test=
s ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane@planar-pixel-format-set=
tings@nv12-tile4-src-y.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_plane@planar-pixel-format-se=
ttings@nv12-tile4-src-y.html">SKIP</a>) (<a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/17700">i915#17700</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_plane@planar-pixel-format-se=
ttings@nv12-tile4-src-y.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_plane@planar-pixel-format-=
settings@nv12-tile4-src-y.html">SKIP</a>) (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/16112">i915#16112</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_plane@planar-pixel-format-s=
ettings@nv12-tile4-src-y.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01=
.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_plane@planar-pixel-forma=
t-settings@nv12-tile4-src-y.html">SKIP</a>) (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/16112">i915#16112</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane@plane-panning-bottom-right-suspend:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_plane@plane-panning-bottom-=
right-suspend.html">ABORT</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_plane@plane-panning-bottom-right-s=
uspend.html">ABORT</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/17844">i915#17844</a>) +4 other tests ( 2 abort )</li>
</ul>
</li>
<li>
<p>igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_plane@plane-panning-bottom-r=
ight-suspend@pipe-a.html">ABORT</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane@plane-panning-bottom-ri=
ght-suspend@pipe-a.html">ABORT</a>) (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/17844">i915#17844</a>) +6 other tests ( 2 abor=
t )</li>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-4/igt@kms_plane@plane-panning-bottom-right-suspend@pipe=
-a.html">PASS</a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-rkl-6/igt@kms_plane@plane-panning-bottom-right-suspend@=
pipe-a.html">INCOMPLETE</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-rkl-3/igt@kms_plane@plane-panning-bottom-right-susp=
end@pipe-a.html">INCOMPLETE</a>) (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/14412">i915#14412</a>) +1 other test ( 2 incomple=
te )</li>
</ul>
</li>
<li>
<p>igt@kms_plane@plane-panning-bottom-right-suspend@pipe-b:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_plane@plane-panning-bottom-ri=
ght-suspend@pipe-b.html">INCOMPLETE</a>, <a href=3D"https://intel-gfx-ci.01=
.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_plane@plane-panning-bottom=
-right-suspend@pipe-b.html">INCOMPLETE</a>) (<a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/13026">i915#13026</a> / <a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a>)=
</li>
</ul>
</li>
<li>
<p>igt@kms_plane_alpha_blend@constant-alpha-max:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane_alpha_blend@constant-al=
pha-max.html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-glk2/igt@kms_plane_alpha_blend@constant-alpha-max.html">=
FAIL</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/10647">i915#10647</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/12169">i915#12169</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_alpha_blend@constant-alpha-max@pipe-c-hdmi-a-1:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane_alpha_blend@constant-al=
pha-max@pipe-c-hdmi-a-1.html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_plane_alpha_blend@constant-=
alpha-max@pipe-c-hdmi-a-1.html">FAIL</a>) (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/10647">i915#10647</a>) +1 other test ( 2=
 fail )</li>
</ul>
</li>
<li>
<p>igt@kms_plane_lowres@tiling-4:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_plane_lowres@tiling-4.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17509">i915#17509</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane_lowres@tiling-4.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17509">i915#17509</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_lowres@tiling-y:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_plane_lowres@tiling-y.html">=
SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-dg2-4/igt@kms_plane_lowres@tiling-y.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/8821">i915#8821</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_lowres@tiling-yf:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane_lowres@tiling-yf.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-dg2-5/igt@kms_plane_lowres@tiling-yf.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a> / <=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8821">i91=
5#8821</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_plane_lowres@tiling-yf.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-rkl-7/igt@kms_plane_lowres@tiling-yf.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> /=
 <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i=
915#3555</a>) +1 other test ( 2 skip )</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-5/igt@kms_plane_lowres@tiling-yf.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-tglu-3/igt@kms_plane_lowres@tiling-yf.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a>) =
+2 other tests ( 2 skip )</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_plane_lowres@tiling-yf.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-mtlp-1/igt@kms_plane_lowres@tiling-yf.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a> /=
 <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8821">i=
915#8821</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_multiple@2x-tiling-x:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_plane_multiple@2x-tiling-x.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/13958">i915#13958</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_plane_multiple@2x-tiling-x.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-7/igt@kms_plane_multiple@2x-tiling-x.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13958">i915#139=
58</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_plane_multiple@2x-tiling-x.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg1-15/igt@kms_plane_multiple@2x-tiling-x.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13958">i915#1=
3958</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_multiple@2x-tiling-yf:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_plane_multiple@2x-tiling-yf.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/13958">i915#13958</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane_multiple@2x-tiling-yf.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg2-11/igt@kms_plane_multiple@2x-tiling-yf.html">SKIP</a>) (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13958">i915#=
13958</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_multiple@tiling-4:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane_multiple@tiling-4.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/17542">i915#17542</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_plane_multiple@tiling-4.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17542">i915#17542</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_multiple@tiling-yf:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_plane_multiple@tiling-yf.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-dg1-18/igt@kms_plane_multiple@tiling-yf.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14259">i915#142=
59</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_plane_multiple@tiling-yf.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-tglu-7/igt@kms_plane_multiple@tiling-yf.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14259">i915#142=
59</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_plane_multiple@tiling-yf.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-dg2-4/igt@kms_plane_multiple@tiling-yf.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14259">i915#14259</=
a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-downscale-max-crc-rotation-180-x-tiled@pipe-=
c-hdmi-a-1-xyuv8888:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_plane_scaling@plane-downscale=
-max-crc-rotation-180-x-tiled@pipe-c-hdmi-a-1-xyuv8888.html">SKIP</a> (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17833">i915#=
17833</a>) +17 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-=
b-hdmi-a-1-yuyv:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_plane_scaling@plane-downscale=
-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-yuyv.html">SKIP</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms=
_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1=
-yuyv.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17833">i915#17833</a>) +35 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-=
b-hdmi-a-2-y210:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_plane_scaling@plane-downscale=
-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-2-y210.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17843">i915#178=
43</a>) +26 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-a=
-hdmi-a-1-xv36:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_plane_scaling@plane-downsca=
le-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-1-xv36.html">SKIP</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@k=
ms_plane_scaling@plane-downscale-max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-=
1-xv36.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/17843">i915#17843</a>) +11 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_plane_scaling@plane-downscal=
e-max-crc-y-tiled.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tr=
ee/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_plane_scaling@plane-downscale-ma=
x-crc-y-tiled.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/17832">i915#17832</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-a-hdmi-a-1-xy=
uv8888:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane_scaling@plane-downscale=
-max-crc-y-tiled@pipe-a-hdmi-a-1-xyuv8888.html">SKIP</a> (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/17833">i915#17833</a>) +8=
 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-b-hdmi-a-1-yu=
yv:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_plane_scaling@plane-downscale-=
max-crc-y-tiled@pipe-b-hdmi-a-1-yuyv.html">SKIP</a> (<a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/17833">i915#17833</a>) +8 othe=
r tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-downscale-max-crc-yf-tiled:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_plane_scaling@plane-downscal=
e-max-crc-yf-tiled.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/17832">i915#17832</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-pixel-formats@=
pipe-b:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-8/igt@kms_plane_scaling@plane-scaler-w=
ith-clipping-clamping-pixel-formats@pipe-b.html">SKIP</a> (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15329">i915#15329</a>) +=
1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-=
b:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_plane_scaling@plane-scaler-wit=
h-clipping-clamping-rotation@pipe-b.html">SKIP</a> (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/17529">i915#17529</a>) +1 other=
 test skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-upscale-max-crc-4-tiled:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_plane_scaling@plane-upscale-ma=
x-crc-4-tiled.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/17528">i915#17528</a>) +2 other tests skip</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_plane_scaling@plane-upscale-=
max-crc-4-tiled.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/17832">i915#17832</a>)</li>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_plane_scaling@plane-upscale-m=
ax-crc-4-tiled.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/17528">i915#17528</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_plane_scaling@plane-upscale-m=
ax-crc-rotation-180-4-tiled.html">SKIP</a>, <a href=3D"https://intel-gfx-ci=
.01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_plane_scaling@plane-ups=
cale-max-crc-rotation-180-4-tiled.html">SKIP</a>) (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/17528">i915#17528</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_plane_scaling@plane-upscale=
-max-crc-rotation-180-4-tiled.html">SKIP</a>, <a href=3D"https://intel-gfx-=
ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_plane_scaling@plane=
-upscale-max-crc-rotation-180-4-tiled.html">SKIP</a>) (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/17832">i915#17832</a>) +1 ot=
her test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled@pipe-a-=
hdmi-a-1-xrgb16161616f:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_plane_scaling@plane-upscale-=
max-crc-rotation-270-y-tiled@pipe-a-hdmi-a-1-xrgb16161616f.html">SKIP</a> (=
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17843">i=
915#17843</a>) +11 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-upscale-max-crc-rotation-270-y-tiled@pipe-b-=
hdmi-a-1-rgb565:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_plane_scaling@plane-upscale-m=
ax-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-rgb565.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17843">i915#178=
43</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_plane_scaling@plane-upscale-=
max-crc-rotation-90-y-tiled.html">SKIP</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/17832">i915#17832</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-a-h=
dmi-a-1-xv36:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_plane_scaling@plane-upscale-=
max-crc-rotation-90-y-tiled@pipe-a-hdmi-a-1-xv36.html">SKIP</a> (<a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17843">i915#17843<=
/a>) +35 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-b-h=
dmi-a-1-rgb565:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_plane_scaling@plane-upscale-m=
ax-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-rgb565.html">SKIP</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms=
_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-rg=
b565.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/17843">i915#17843</a>) +5 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-upscale-max-crc-yf-tiled:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_plane_scaling@plane-upscale-m=
ax-crc-yf-tiled.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/17832">i915#17832</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_backlight@bad-brightness:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_pm_backlight@bad-brightness.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/17462">i915#17462</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_pm_backlight@fade:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_pm_backlight@fade.html">SKI=
P</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-tglu-5/igt@kms_pm_backlight@fade.html">SKIP</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915#12343</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9812">i915#9812=
</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_pm_backlight@fade-with-dpms:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_pm_backlight@fade-with-dpms=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-dg1-19/igt@kms_pm_backlight@fade-with-dpms.html">SKIP</a>) (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915=
#12343</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/5354">i915#5354</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_pm_backlight@fade-with-dpms.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg2-11/igt@kms_pm_backlight@fade-with-dpms.html">SKIP</a>) (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915#=
12343</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/5354">i915#5354</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_dc@dc5-dpms-suspend-resume:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_pm_dc@dc5-dpms-suspend-resume=
.html">INCOMPLETE</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-glk4/igt@kms_pm_dc@dc5-dpms-suspend-resume.html">INCOMPLE=
TE</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/13356">i915#13356</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/16938">i915#16938</a>)</li>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-1/igt@kms_pm_dc@dc5-dpms-suspend-resume.html">PASS</a>=
 -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-mtlp-6/igt@kms_pm_dc@dc5-dpms-suspend-resume.html">ABORT</a>, <a href=3D=
"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_=
pm_dc@dc5-dpms-suspend-resume.html">PASS</a>) (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17224">i915#17224</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_dc@dc5-pageflip-negative:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_pm_dc@dc5-pageflip-negative.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-glk6/igt@kms_pm_dc@dc5-pageflip-negative.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17495">i915#174=
95</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_pm_dc@dc5-psr:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_pm_dc@dc5-psr.html">SKIP</a>,=
 <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk3=
/igt@kms_pm_dc@dc5-psr.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/17564">i915#17564</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_dc@dc5-psr-suspend-resume:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_pm_dc@dc5-psr-suspend-resume=
.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-dg2-11/igt@kms_pm_dc@dc5-psr-suspend-resume.html">SKIP</a>) (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16914">i91=
5#16914</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_pm_dc@dc5-psr-suspend-resume=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/16914">i915#16914</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_dc@dc5-retention-flops:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_pm_dc@dc5-retention-flops.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-glk2/igt@kms_pm_dc@dc5-retention-flops.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17553">i915#17553</=
a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_dc@dc6-dpms:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_pm_dc@dc6-dpms.html">FAIL</a=
>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rk=
l-5/igt@kms_pm_dc@dc6-dpms.html">FAIL</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/16479">i915#16479</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_pm_dc@dc6-dpms.html">SKIP</a>=
 (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17703"=
>i915#17703</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_dc@dc9-dpms:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_pm_dc@dc9-dpms.html">SKIP</a>=
, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk=
2/igt@kms_pm_dc@dc9-dpms.html">SKIP</a>) (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/17703">i915#17703</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_lpsp@screens-disabled:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_pm_lpsp@screens-disabled.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/8430">i915#8430</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@dpms-lpsp:</p>
<ul>
<li>shard-dg1:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg1-14/igt@kms_pm_rpm@dpms-lpsp.html">PASS</a> -&gt; (<a hr=
ef=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt=
@kms_pm_rpm@dpms-lpsp.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_pm_rpm@dpms-lpsp.html">PASS=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
5073">i915#15073</a>)</li>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_pm_rpm@dpms-lpsp.html">SKIP</=
a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-g=
lk3/igt@kms_pm_rpm@dpms-lpsp.html">SKIP</a>) (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/15073">i915#15073</a>) +1 other test =
( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@dpms-mode-unset-lpsp:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_pm_rpm@dpms-mode-unset-lpsp.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/15073">i915#15073</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@modeset-lpsp-stress:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-11/igt@kms_pm_rpm@modeset-lpsp-stress.html">PASS</a> -&=
gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-=
dg2-8/igt@kms_pm_rpm@modeset-lpsp-stress.html">SKIP</a>, <a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_pm_rpm@m=
odeset-lpsp-stress.html">PASS</a>) (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/15073">i915#15073</a>) +1 other test ( 1 pass, =
1 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@modeset-non-lpsp:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_pm_rpm@modeset-non-lpsp.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-dg1-17/igt@kms_pm_rpm@modeset-non-lpsp.html">PASS</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15073">i915#15073</=
a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@modeset-non-lpsp-stress:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_pm_rpm@modeset-non-lpsp-stress.html">PASS</a>=
 -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-rkl-2/igt@kms_pm_rpm@modeset-non-lpsp-stress.html">SKIP</a>, <a href=3D"=
https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_pm=
_rpm@modeset-non-lpsp-stress.html">PASS</a>) (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/15073">i915#15073</a>) +1 other test =
( 1 pass, 1 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@modeset-pc8-residency-stress:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_pm_rpm@modeset-pc8-residency-s=
tress.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/17709">i915#17709</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_pm_rpm@modeset-pc8-residency-=
stress.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17709">i915#17709</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@package-g7:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_pm_rpm@package-g7.html">SKIP=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15=
403">i915#15403</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_pm_rpm@package-g7.html">SKI=
P</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-mtlp-6/igt@kms_pm_rpm@package-g7.html">SKIP</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/15403">i915#15403</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_pm_rpm@package-g7.html">SKIP<=
/a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/154=
03">i915#15403</a>)</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_pm_rpm@package-g7.html">SKIP=
</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard=
-rkl-7/igt@kms_pm_rpm@package-g7.html">SKIP</a>) (<a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/15403">i915#15403</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_pm_rpm@package-g7.html">SKI=
P</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-dg1-17/igt@kms_pm_rpm@package-g7.html">SKIP</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/15403">i915#15403</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@pc8-residency:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_pm_rpm@pc8-residency.html">SK=
IP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-glk2/igt@kms_pm_rpm@pc8-residency.html">SKIP</a>) (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/17710">i915#17710</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_pm_rpm@pc8-residency.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17434">i915#17434</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/17450">i915#17450</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_pm_rpm@pc8-residency.html">=
SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-dg1-14/igt@kms_pm_rpm@pc8-residency.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/17434">i915#17434</a> / <=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17450">i9=
15#17450</a>)</li>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_pm_rpm@pc8-residency.html">=
SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-mtlp-2/igt@kms_pm_rpm@pc8-residency.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/17450">i915#17450</a>)</l=
i>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@pm-caching:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_pm_rpm@pm-caching.html">SKIP=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/40=
77">i915#4077</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@system-suspend-idle:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_pm_rpm@system-suspend-idle.html">PASS</a> -&g=
t; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-r=
kl-8/igt@kms_pm_rpm@system-suspend-idle.html">PASS</a>, <a href=3D"https://=
intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_pm_rpm@sys=
tem-suspend-idle.html">INCOMPLETE</a>) (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/14419">i915#14419</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_prime@basic-crc-hybrid:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_prime@basic-crc-hybrid.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-dg2-11/igt@kms_prime@basic-crc-hybrid.html">SKIP</a>) (<a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6524">i915#6524</a> / =
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6805">i9=
15#6805</a>) +2 other tests ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@kms_prime@basic-crc-hybrid.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/6524">i915#6524</a>) +1 other test skip</li>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_prime@basic-crc-hybrid.html">=
SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-glk4/igt@kms_prime@basic-crc-hybrid.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/17569">i915#17569</a>)</l=
i>
</ul>
</li>
<li>
<p>igt@kms_prime@basic-modeset-hybrid:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_prime@basic-modeset-hybrid.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-3/igt@kms_prime@basic-modeset-hybrid.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6524">i915#6524=
</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_prime@basic-modeset-hybrid.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg1-14/igt@kms_prime@basic-modeset-hybrid.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6524">i915#65=
24</a>)</li>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_prime@basic-modeset-hybrid.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-tglu-7/igt@kms_prime@basic-modeset-hybrid.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6524">i915#65=
24</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_properties@colorop-properties-atomic:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_properties@colorop-properties=
-atomic.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-glk5/igt@kms_properties@colorop-properties-atomic.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/17481">i915#17481</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-pr-cursor-plane-move-continuous-exceed-fully-sf:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_psr2_sf@fbc-pr-cursor-plane-=
move-continuous-exceed-fully-sf.html">SKIP</a> (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/11520">i915#11520</a>) +2 other tes=
ts skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-pr-cursor-plane-move-continuous-exceed-sf:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr2_sf@fbc-pr-cursor-plane-m=
ove-continuous-exceed-sf.html">SKIP</a> (<a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/11520">i915#11520</a>) +8 other tests skip=
</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_psr2_sf@fbc-pr-cursor-plane-=
move-continuous-exceed-sf.html">SKIP</a> (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/11520">i915#11520</a>) +2 other tests ski=
p</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-pr-cursor-plane-update-sf:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_psr2_sf@fbc-pr-cursor-plane-=
update-sf.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/12316">i915#12316</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-pr-overlay-plane-move-continuous-exceed-sf:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_psr2_sf@fbc-pr-overlay-plane-m=
ove-continuous-exceed-sf.html">SKIP</a> (<a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/11520">i915#11520</a>) +9 other tests skip=
</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-exceed-sf:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_psr2_sf@fbc-psr2-cursor-plan=
e-move-continuous-exceed-sf.html">SKIP</a>, <a href=3D"https://intel-gfx-ci=
.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@kms_psr2_sf@fbc-psr2-curso=
r-plane-move-continuous-exceed-sf.html">SKIP</a>) (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/11520">i915#11520</a>) +11 other=
 tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-psr2-cursor-plane-move-continuous-sf:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_psr2_sf@fbc-psr2-cursor-plan=
e-move-continuous-sf.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_psr2_sf@fbc-psr2-cursor-plane=
-move-continuous-sf.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/11520">i915#11520</a>) +5 other tests ( 2 skip=
 )</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf@p=
ipe-a-edp-1:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_psr2_sf@fbc-psr2-overlay-pl=
ane-move-continuous-exceed-fully-sf@pipe-a-edp-1.html">SKIP</a>, <a href=3D=
"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_=
psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf@pipe-a-edp-1=
.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/9808">i915#9808</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-psr2-overlay-primary-update-sf-dmg-area:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_psr2_sf@fbc-psr2-overlay-prim=
ary-update-sf-dmg-area.html">SKIP</a> (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/11520">i915#11520</a>) +1 other test skip</l=
i>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_psr2_sf@fbc-psr2-plane-move-s=
f-dmg-area.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/11520">i915#11520</a>) +4 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@pr-overlay-plane-update-continuous-sf:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_psr2_sf@pr-overlay-plane-up=
date-continuous-sf.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_psr2_sf@pr-overlay-plane-upda=
te-continuous-sf.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/11520">i915#11520</a>) +5 other tests ( 2 skip )<=
/li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@pr-overlay-plane-update-sf-dmg-area:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_psr2_sf@pr-overlay-plane-up=
date-sf-dmg-area.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_psr2_sf@pr-overlay-plane-update-=
sf-dmg-area.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/12316">i915#12316</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@psr2-overlay-plane-update-sf-dmg-area:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_psr2_sf@psr2-overlay-plane-u=
pdate-sf-dmg-area.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/11520">i915#11520</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@psr2-overlay-primary-update-sf-dmg-area:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_psr2_sf@psr2-overlay-primary-=
update-sf-dmg-area.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-glk4/igt@kms_psr2_sf@psr2-overlay-primary-upd=
ate-sf-dmg-area.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/11520">i915#11520</a>) +11 other tests ( 2 skip )<=
/li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr2_sf@psr2-overlay-primary=
-update-sf-dmg-area.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/=
tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_psr2_sf@psr2-overlay-primary-u=
pdate-sf-dmg-area.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/11520">i915#11520</a> / <a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@psr2-primary-plane-update-sf-dmg-area-big-fb:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_psr2_sf@psr2-primary-plane-=
update-sf-dmg-area-big-fb.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_psr2_sf@psr2-primary-pl=
ane-update-sf-dmg-area-big-fb.html">SKIP</a>) (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/11520">i915#11520</a>) +12 other tes=
ts ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_su@frontbuffer-xrgb8888:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_psr2_su@frontbuffer-xrgb8888.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/17546">i915#17546</a>) +2 other tests skip</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_psr2_su@frontbuffer-xrgb8888.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/9683">i915#9683</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_psr2_su@frontbuffer-xrgb8888=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/9683">i915#9683</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_su@page_flip-nv12:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_psr2_su@page_flip-nv12.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17546">i915#17546</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_su@page_flip-p010:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr2_su@page_flip-p010.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17546">i915#17546</a>) +1 other test skip</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_psr2_su@page_flip-p010.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-dg2-4/igt@kms_psr2_su@page_flip-p010.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9683">i915#9683</a>)</l=
i>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-15/igt@kms_psr2_su@page_flip-p010.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-dg1-19/igt@kms_psr2_su@page_flip-p010.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9683">i915#9683</a>)<=
/li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-pr-primary-blt:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@kms_psr@fbc-pr-primary-blt.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-mtlp-2/igt@kms_psr@fbc-pr-primary-blt.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9688">i915#9688</a>) =
+12 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-pr-sprite-render:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-17/igt@kms_psr@fbc-pr-sprite-render.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-dg1-13/igt@kms_psr@fbc-pr-sprite-render.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072">i915#1072=
</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9=
732">i915#9732</a>) +22 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-pr-suspend:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@kms_psr@fbc-pr-suspend.html">SKI=
P</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-dg2-7/igt@kms_psr@fbc-pr-suspend.html">SKIP</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/1072">i915#1072</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9732">i915#9732=
</a>) +27 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-psr-no-drrs:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_psr@fbc-psr-no-drrs.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-tglu-10/igt@kms_psr@fbc-psr-no-drrs.html">SKIP</a>) (<a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/9732">i915#9732</a>) +20 o=
ther tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-psr-primary-mmap-cpu:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_psr@fbc-psr-primary-mmap-cpu.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/17480">i915#17480</a>) +6 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-psr2-cursor-mmap-cpu:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_psr@fbc-psr2-cursor-mmap-cpu.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/17480">i915#17480</a>) +19 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-psr2-sprite-blt:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr@fbc-psr2-sprite-blt.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/17480">i915#17480</a>) +20 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-psr2-sprite-plane-move:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_psr@fbc-psr2-sprite-plane-mov=
e.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-glk2/igt@kms_psr@fbc-psr2-sprite-plane-move.html">SKIP</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17480">i9=
15#17480</a>) +17 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-psr2-sprite-render:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_psr@fbc-psr2-sprite-render.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/1072">i915#1072</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/9732">i915#9732</a>) +7 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr@pr-sprite-plane-onoff:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_psr@pr-sprite-plane-onoff.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/1072">i915#1072</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/9732">i915#9732</a>) +10 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr@pr-suspend:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr@pr-suspend.html">SKIP</a=
>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rk=
l-7/igt@kms_psr@pr-suspend.html">SKIP</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/1072">i915#1072</a> / <a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9732">i91=
5#9732</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr@psr-cursor-plane-move:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_psr@psr-cursor-plane-move.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/17480">i915#17480</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/9732">i915#9732</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr@psr-primary-mmap-gtt:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr@psr-primary-mmap-gtt.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/17480">i915#17480</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/9732">i915#9732</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr@psr-suspend:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@kms_psr@psr-suspend.html">SKIP</a=
> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072"=
>i915#1072</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/9732">i915#9732</a>) +8 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr@psr2-cursor-mmap-gtt:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_psr@psr2-cursor-mmap-gtt.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-rkl-3/igt@kms_psr@psr2-cursor-mmap-gtt.html">SKIP</a>) (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072">i915#1072</a>=
 / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9732"=
>i915#9732</a>) +11 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr@psr2-sprite-mmap-gtt:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_psr@psr2-sprite-mmap-gtt.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/9732">i915#9732</a>) +6 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr_stress_test@flip-primary-invalidate-overlay:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_psr_stress_test@flip-prima=
ry-invalidate-overlay.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-2/igt@kms_psr_stress_test@flip-primar=
y-invalidate-overlay.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/15949">i915#15949</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr_stress_test@invalidate-primary-flip-overlay:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_psr_stress_test@invalidate-pr=
imary-flip-overlay.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/17554">i915#17554</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@multiplane-rotation-cropping-bottom:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_rotation_crc@multiplane-rotati=
on-cropping-bottom.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/15500">i915#15500</a> / <a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/16184">i915#16184</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@primary-4-tiled-reflect-x-180:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@kms_rotation_crc@primary-4-tiled=
-reflect-x-180.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/5289">i915#5289</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@primary-rotation-270:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_rotation_crc@primary-rotatio=
n-270.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg2-11/igt@kms_rotation_crc@primary-rotation-270.html">SKI=
P</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
12755">i915#12755</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/15867">i915#15867</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@primary-x-tiled-reflect-x-180:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@kms_rotation_crc@primary-x-tiled-=
reflect-x-180.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-glk4/igt@kms_rotation_crc@primary-x-tiled-reflect-=
x-180.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17488">i915#17488</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@primary-y-tiled-reflect-x-0:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_rotation_crc@primary-y-tiled-=
reflect-x-0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/17488">i915#17488</a>) +2 other tests skip</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_rotation_crc@primary-y-tiled-r=
eflect-x-0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17488">i915#17488</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@primary-yf-tiled-reflect-x-0:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_rotation_crc@primary-yf-til=
ed-reflect-x-0.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/17432">i915#17432</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/5289">i915#5289</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-6/igt@kms_rotation_crc@primary-yf-til=
ed-reflect-x-270.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_rotation_crc@primary-yf-tiled-re=
flect-x-270.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/15867">i915#15867</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@primary-yf-tiled-reflect-x-90:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_rotation_crc@primary-yf-tiled=
-reflect-x-90.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/17432">i915#17432</a> / <a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/5289">i915#5289</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_scaling_modes@scaling-mode-center:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_scaling_modes@scaling-mode-ce=
nter.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-glk4/igt@kms_scaling_modes@scaling-mode-center.html">SKIP</=
a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/175=
01">i915#17501</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_scaling_modes@scaling-mode-full:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-7/igt@kms_scaling_modes@scaling-mode-f=
ull.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/3555">i915#3555</a>) +2 other tests skip</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_scaling_modes@scaling-mode-fu=
ll.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/17501">i915#17501</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_scaling_modes@scaling-mode-none:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_scaling_modes@scaling-mode-n=
one.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/3555">i915#3555</a> / <a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/5030">i915#5030</a> / <a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/9041">i915#9041</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_scaling_modes@scaling-mode-none@pipe-a-edp-1:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_scaling_modes@scaling-mode-n=
one@pipe-a-edp-1.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/5030">i915#5030</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_scaling_modes@scaling-mode-none@pipe-d-edp-1:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_scaling_modes@scaling-mode-n=
one@pipe-d-edp-1.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/5030">i915#5030</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/9041">i915#9041</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_selftest@drm_framebuffer:</p>
<ul>
<li>shard-rkl:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_selftest@drm_framebuffer.html=
">ABORT</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/13179">i915#13179</a>) +1 other test abort</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_selftest@drm_framebuffer.html=
">ABORT</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/13179">i915#13179</a>) +1 other test abort</li>
</ul>
</li>
<li>
<p>igt@kms_setmode@invalid-clone-exclusive-crtc:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_setmode@invalid-clone-exclusi=
ve-crtc.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/17463">i915#17463</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_setmode@invalid-clone-exclusiv=
e-crtc.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17463">i915#17463</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_setmode@invalid-clone-single-crtc:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_setmode@invalid-clone-single=
-crtc.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/3555">i915#3555</a>) +3 other tests skip</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_setmode@invalid-clone-single=
-crtc.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-rkl-2/igt@kms_setmode@invalid-clone-single-crtc.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3=
555">i915#3555</a>) +4 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_tiled_display@basic-test-pattern:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_tiled_display@basic-test-patt=
ern.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/10959">i915#10959</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_tiled_display@basic-test-patte=
rn.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/10959">i915#10959</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_tiled_display@basic-test-pat=
tern.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/8623">i915#8623</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_tiled_display@basic-test-pattern-with-chamelium:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_tiled_display@basic-test-pa=
ttern-with-chamelium.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_tiled_display@basic-test-pat=
tern-with-chamelium.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/8623">i915#8623</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_tv_load_detect@load-detect:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_tv_load_detect@load-detect.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/17558">i915#17558</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk3/igt@kms_tv_load_detect@load-detect.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17558">i915#17558</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_tv_load_detect@load-detect.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/17445">i915#17445</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@kms_tv_load_detect@load-detect.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/17445">i915#17445</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_vblank@ts-continuation-dpms-suspend:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_vblank@ts-continuation-dpms-s=
uspend.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/12276">i915#12276</a> / <a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a>) +1 other test i=
ncomplete</li>
</ul>
</li>
<li>
<p>igt@kms_vblank@ts-continuation-dpms-suspend@pipe-a-hdmi-a-1:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-4/igt@kms_vblank@ts-continuation-dpms-s=
uspend@pipe-a-hdmi-a-1.html">ABORT</a> (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/17844">i915#17844</a>) +5 other tests abort=
</li>
</ul>
</li>
<li>
<p>igt@kms_vblank@ts-continuation-dpms-suspend@pipe-c-hdmi-a-1:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@kms_vblank@ts-continuation-dpms-su=
spend@pipe-c-hdmi-a-1.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/12276">i915#12276</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a>) =
+1 other test incomplete</li>
</ul>
</li>
<li>
<p>igt@kms_vrr@flip-basic:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_vrr@flip-basic.html">SKIP</=
a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-m=
tlp-3/igt@kms_vrr@flip-basic.html">SKIP</a>) (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8808">i915#8808</a>)</l=
i>
</ul>
</li>
<li>
<p>igt@kms_vrr@flip-dpms:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_vrr@flip-dpms.html">SKIP</a=
>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg=
2-7/igt@kms_vrr@flip-dpms.html">SKIP</a>) (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/15243">i915#15243</a> / <a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a>) +1 =
other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_vrr@flip-suspend:</p>
<ul>
<li>shard-glk11:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk11/igt@kms_vrr@flip-suspend.html">SKIP</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1752=
0">i915#17520</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_vrr@flipline:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@kms_vrr@flipline.html">SKIP</a> (=
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17520">i=
915#17520</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_vrr@negative-basic:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_vrr@negative-basic.html">SKIP<=
/a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/175=
20">i915#17520</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_vrr@seamless-rr-switch-virtual:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_vrr@seamless-rr-switch-virtua=
l.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-glk8/igt@kms_vrr@seamless-rr-switch-virtual.html">SKIP</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17520">i9=
15#17520</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_vrr@seamless-rr-switch-vrr:</p>
<ul>
<li>shard-tglu:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_vrr@seamless-rr-switch-vrr.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-tglu-5/igt@kms_vrr@seamless-rr-switch-vrr.html">SKIP</a>) (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9906">i915#99=
06</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@perf@gen12-unprivileged-single-ctx-counters:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk6/igt@perf@gen12-unprivileged-single-ct=
x-counters.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-glk4/igt@perf@gen12-unprivileged-single-ctx-counters.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/17536">i915#17536</a>)</li>
</ul>
</li>
<li>
<p>igt@perf@gen8-unprivileged-single-ctx-counters:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@perf@gen8-unprivileged-single-c=
tx-counters.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-mtlp-7/igt@perf@gen8-unprivileged-single-ctx-counter=
s.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/17455">i915#17455</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@perf@gen8-unprivileged-single-ct=
x-counters.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-dg2-4/igt@perf@gen8-unprivileged-single-ctx-counters.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/2436">i915#2436</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@perf@gen8-unprivileged-single-ct=
x-counters.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17455">i915#17455</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@perf@unprivileged-single-ctx-counters:</p>
<ul>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-13/igt@perf@unprivileged-single-ctx-cou=
nters.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/17455">i915#17455</a> / <a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/2433">i915#2433</a>)</li>
</ul>
</li>
<li>
<p>igt@perf_pmu@busy-double-start@vcs1:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-6/igt@perf_pmu@busy-double-start@vcs1.html">PASS</a> -=
&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-=
mtlp-3/igt@perf_pmu@busy-double-start@vcs1.html">FAIL</a> (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4349">i915#4349</a>)</li>
</ul>
</li>
<li>
<p>igt@perf_pmu@event-wait:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk1/igt@perf_pmu@event-wait.html">SKIP</a>=
 (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17698"=
>i915#17698</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@perf_pmu@event-wait@rcs0:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@perf_pmu@event-wait@rcs0.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17698">i915#17698</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@perf_pmu@module-unload:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@perf_pmu@module-unload.html">FAIL=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17=
119">i915#17119</a>)</li>
<li>shard-dg1:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg1-16/igt@perf_pmu@module-unload.html">FAI=
L</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
7119">i915#17119</a>)</li>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@perf_pmu@module-unload.html">FAIL=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17=
119">i915#17119</a>)</li>
</ul>
</li>
<li>
<p>igt@perf_pmu@rc6-suspend:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@perf_pmu@rc6-suspend.html">PASS</a> -&gt; (<a hre=
f=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@p=
erf_pmu@rc6-suspend.html">INCOMPLETE</a>, <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@perf_pmu@rc6-suspend.html">P=
ASS</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/13520">i915#13520</a>)</li>
</ul>
</li>
<li>
<p>igt@perf_pmu@rc6@other-idle-gt0:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@perf_pmu@rc6@other-idle-gt0.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/17583">i915#17583</a>)</li>
</ul>
</li>
<li>
<p>igt@prime_udl@share-import:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk3/igt@prime_udl@share-import.html">SKIP=
</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard=
-glk1/igt@prime_udl@share-import.html">SKIP</a>) (<a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/16420">i915#16420</a>)</li>
</ul>
</li>
<li>
<p>igt@prime_udl@share-import-addfb:</p>
<ul>
<li>shard-glk10:        NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk10/igt@prime_udl@share-import-addfb.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/16420">i915#16420</a>)</li>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@prime_udl@share-import-addfb.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/16420">i915#16420</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@prime_udl@share-import-addfb.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-dg2-11/igt@prime_udl@share-import-addfb.html">SKIP</a>) (<a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16420">i915#16420<=
/a>)</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@prime_udl@share-import-addfb.ht=
ml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-dg1-15/igt@prime_udl@share-import-addfb.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16420">i915#164=
20</a>)</li>
</ul>
</li>
<li>
<p>igt@prime_vgem@basic-gtt:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@prime_vgem@basic-gtt.html">SKIP<=
/a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-=
dg2-8/igt@prime_vgem@basic-gtt.html">SKIP</a>) (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/3708">i915#3708</a> / <a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4077">i915#4077</a>)<=
/li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-18/igt@prime_vgem@basic-gtt.html">SKIP=
</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard=
-dg1-14/igt@prime_vgem@basic-gtt.html">SKIP</a>) (<a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/3708">i915#3708</a> / <a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4077">i915#4077</a>=
)</li>
</ul>
</li>
<li>
<p>igt@prime_vgem@basic-read:</p>
<ul>
<li>shard-dg2:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-dg2-3/igt@prime_vgem@basic-read.html">SKIP<=
/a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/329=
1">i915#3291</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/3708">i915#3708</a>)</li>
</ul>
</li>
<li>
<p>igt@prime_vgem@coherency-gtt:</p>
<ul>
<li>shard-mtlp:         NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@prime_vgem@coherency-gtt.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/3708">i915#3708</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/4077">i915#4077</a>)</li>
</ul>
</li>
<li>
<p>igt@prime_vgem@fence-flip-hang:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-glk5/igt@prime_vgem@fence-flip-hang.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17467">i915#17467</a>)</li>
<li>shard-dg2:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg2-5/igt@prime_vgem@fence-flip-hang.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-dg2-8/igt@prime_vgem@fence-flip-hang.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3708">i915#3708</a>) +1=
 other test ( 2 skip )</li>
<li>shard-dg1:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-dg1-19/igt@prime_vgem@fence-flip-hang.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-dg1-13/igt@prime_vgem@fence-flip-hang.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3708">i915#3708</a>) =
+2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@prime_vgem@fence-write-hang:</p>
<ul>
<li>shard-glk:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-glk2/igt@prime_vgem@fence-write-hang.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-glk8/igt@prime_vgem@fence-write-hang.html">SKIP</a>) (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17467">i915#17467</a>) =
+1 other test ( 2 skip )</li>
<li>shard-rkl:          NOTRUN -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@prime_vgem@fence-write-hang.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-rkl-8/igt@prime_vgem@fence-write-hang.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17448">i915#17448</a>=
 / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3708"=
>i915#3708</a>)</li>
</ul>
</li>
</ul>
<h4>Possible fixes</h4>
<ul>
<li>
<p>igt@gem_ctx_isolation@preservation-s3:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_ctx_isolation@preservation-s3.html">INCOMPLET=
E</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
3356">i915#13356</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-rkl-8/igt@gem_ctx_isolation@preservation-s3.html">PA=
SS</a> +1 other test pass</li>
</ul>
</li>
<li>
<p>igt@gem_workarounds@suspend-resume:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk8/igt@gem_workarounds@suspend-resume.html">INCOMPLETE</a=
> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13356=
">i915#13356</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/14586">i915#14586</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01=
.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@gem_workarounds@suspend-resume=
.html">PASS</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-glk1/igt@gem_workarounds@suspend-resume.html">PASS</a>)</li>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_workarounds@suspend-resume.html">INCOMPLETE</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1335=
6">i915#13356</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/17880">i915#17880</a>) -&gt; (<a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@gem_workarounds@suspend-resu=
me.html">PASS</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-rkl-2/igt@gem_workarounds@suspend-resume.html">PASS</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_workarounds@suspend-resume-context:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@gem_workarounds@suspend-resume-context.html">INCO=
MPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/13356">i915#13356</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/17880">i915#17880</a>) -&gt; <a href=3D"https://intel-g=
fx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_workarounds@suspe=
nd-resume-context.html">PASS</a></li>
</ul>
</li>
<li>
<p>igt@gem_workarounds@suspend-resume-fd:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk5/igt@gem_workarounds@suspend-resume-fd.html">INCOMPLETE=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13=
356">i915#13356</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/14586">i915#14586</a>) -&gt; <a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-glk3/igt@gem_workarounds@suspend-resu=
me-fd.html">PASS</a></li>
</ul>
</li>
<li>
<p>igt@i915_pm_rpm@system-suspend-execbuf:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@i915_pm_rpm@system-suspend-execbuf.html">INCOMPLE=
TE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
13356">i915#13356</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-rkl-5/igt@i915_pm_rpm@system-suspend-execbuf.html"=
>PASS</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-rkl-7/igt@i915_pm_rpm@system-suspend-execbuf.html">PASS</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_suspend@basic-s3-without-i915:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk8/igt@i915_suspend@basic-s3-without-i915.html">INCOMPLET=
E</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
3356">i915#13356</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/16182">i915#16182</a> / <a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/4817">i915#4817</a>) -&gt; <a href=3D"https:=
//intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@i915_suspend@=
basic-s3-without-i915.html">PASS</a></li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-180-hflip:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-1/igt@kms_big_fb@4-tiled-max-hw-stride-64bpp-rotate-18=
0-hflip.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/15733">i915#15733</a> / <a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/5138">i915#5138</a>) -&gt; (<a href=3D"http=
s://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_big_f=
b@4-tiled-max-hw-stride-64bpp-rotate-180-hflip.html">PASS</a>, <a href=3D"h=
ttps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_bi=
g_fb@4-tiled-max-hw-stride-64bpp-rotate-180-hflip.html">PASS</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-8/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-c=
c.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/17158">i915#17158</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_ccs@crc-primary-suspend-4=
-tiled-mtl-rc-ccs-cc.html">PASS</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_ccs@crc-primary-suspend-4-ti=
led-mtl-rc-ccs-cc.html">PASS</a>) +1 other test ( 2 pass )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-c-edp-1:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-4/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs@p=
ipe-c-edp-1.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/15582">i915#15582</a>) -&gt; (<a href=3D"https://=
intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-3/igt@kms_ccs@crc-p=
rimary-suspend-4-tiled-mtl-rc-ccs@pipe-c-edp-1.html">PASS</a>, <a href=3D"h=
ttps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_cc=
s@crc-primary-suspend-4-tiled-mtl-rc-ccs@pipe-c-edp-1.html">PASS</a>) +1 ot=
her test ( 2 pass )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-10/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-cc=
s.html">ABORT</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/15840">i915#15840</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01=
.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_ccs@crc-primary-suspend-=
y-tiled-gen12-rc-ccs.html">PASS</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-tglu-10/igt@kms_ccs@crc-primary-suspend-y-t=
iled-gen12-rc-ccs.html">PASS</a>) +1 other test ( 2 pass )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-=
cc.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/14694">i915#14694</a> / <a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/15582">i915#15582</a>) -&gt; (<a href=3D"h=
ttps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_ccs=
@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc.html">PASS</a>, <a href=3D"htt=
ps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_ccs@c=
rc-primary-suspend-y-tiled-gen12-rc-ccs-cc.html">PASS</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc@pipe-a-hdmi-a-2:=
</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-=
cc@pipe-a-hdmi-a-2.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/14694">i915#14694</a> / <a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/15582">i915#15582</a>) -&g=
t; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rk=
l-7/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs-cc@pipe-a-hdmi-a-2=
.html">PASS</a></li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs@pipe-b-hdmi-a-1:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-10/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-cc=
s@pipe-b-hdmi-a-1.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/15582">i915#15582</a>) -&gt; (<a href=3D"ht=
tps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-8/igt@kms_ccs=
@crc-primary-suspend-y-tiled-gen12-rc-ccs@pipe-b-hdmi-a-1.html">PASS</a>, <=
a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-1=
0/igt@kms_ccs@crc-primary-suspend-y-tiled-gen12-rc-ccs@pipe-b-hdmi-a-1.html=
">PASS</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-onscreen-128x42:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@kms_cursor_crc@cursor-onscreen-128x42.html">FAIL<=
/a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/135=
66">i915#13566</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_crc@cursor-onscreen-128x42.html"=
>PASS</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-rkl-2/igt@kms_cursor_crc@cursor-onscreen-128x42.html">PASS</a>) +1 ot=
her test ( 2 pass )</li>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-7/igt@kms_cursor_crc@cursor-onscreen-128x42.html">FAIL=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13=
566">i915#13566</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-tglu-10/igt@kms_cursor_crc@cursor-onscreen-128x42.htm=
l">PASS</a> +2 other tests pass</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-onscreen-128x42@pipe-a-hdmi-a-1:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@kms_cursor_crc@cursor-onscreen-128x42@pipe-a-hdmi=
-a-1.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/13566">i915#13566</a>) -&gt; <a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_cursor_crc@cursor-onscre=
en-128x42@pipe-a-hdmi-a-1.html">PASS</a> +1 other test pass</li>
</ul>
</li>
<li>
<p>igt@kms_flip@flip-vs-expired-vblank-interruptible@a-hdmi-a2:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk3/igt@kms_flip@flip-vs-expired-vblank-interruptible@a-hd=
mi-a2.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/13027">i915#13027</a>) -&gt; <a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_flip@flip-vs-expired-vbl=
ank-interruptible@a-hdmi-a2.html">PASS</a> +1 other test pass</li>
</ul>
</li>
<li>
<p>igt@kms_flip@flip-vs-suspend:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-4/igt@kms_flip@flip-vs-suspend.html">INCOMPLETE</a> (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16472">i9=
15#16472</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/6113">i915#6113</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-mtlp-7/igt@kms_flip@flip-vs-suspend.html">PAS=
S</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-mtlp-1/igt@kms_flip@flip-vs-suspend.html">PASS</a>) +1 other test ( 2 pas=
s )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-suspend:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-5/igt@kms_frontbuffer_tracking@fbcpsr-suspend.html">FA=
IL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17276">i915#17276</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-mtlp-2/igt@kms_frontbuffer_tracking@fbcpsr-suspend=
.html">PASS</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-mtlp-5/igt@kms_frontbuffer_tracking@fbcpsr-suspend.html">PASS</=
a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shrfb-draw-blt:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shr=
fb-draw-blt.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/15989">i915#15989</a>) -&gt; <a href=3D"https://intel-g=
fx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_track=
ing@hdr-1p-offscreen-pri-shrfb-draw-blt.html">PASS</a></li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shrfb-draw-render:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-5/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-shr=
fb-draw-render.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/15989">i915#15989</a>) -&gt; <a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_frontbuffer_t=
racking@hdr-1p-offscreen-pri-shrfb-draw-render.html">PASS</a> +4 other test=
s pass</li>
</ul>
</li>
<li>
<p>igt@kms_hdmi_audio_bw@audio-bw-hblank80:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-11/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html">SKIP</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1735=
7">i915#17357</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-dg2-3/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html">PA=
SS</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-dg2-7/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html">PASS</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane@plane-panning-bottom-right-suspend@pipe-a:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk2/igt@kms_plane@plane-panning-bottom-right-suspend@pipe-=
a.html">INCOMPLETE</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/13026">i915#13026</a> / <a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/13356">i915#13356</a>) -&gt; (<a href=3D"ht=
tps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk5/igt@kms_plane=
@plane-panning-bottom-right-suspend@pipe-a.html">PASS</a>, <a href=3D"https=
://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-glk9/igt@kms_plane@pl=
ane-panning-bottom-right-suspend@pipe-a.html">PASS</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@dpms-mode-unset-lpsp:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-5/igt@kms_pm_rpm@dpms-mode-unset-lpsp.html">SKIP</a> (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15073">i9=
15#15073</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-dg2-11/igt@kms_pm_rpm@dpms-mode-unset-lpsp.html">PASS</a></l=
i>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@dpms-mode-unset-non-lpsp:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@kms_pm_rpm@dpms-mode-unset-non-lpsp.html">SKIP</a=
> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15073=
">i915#15073</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-rkl-7/igt@kms_pm_rpm@dpms-mode-unset-non-lpsp.html">PAS=
S</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-rkl-6/igt@kms_pm_rpm@dpms-mode-unset-non-lpsp.html">PASS</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@modeset-lpsp:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_pm_rpm@modeset-lpsp.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#145=
44</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/15073">i915#15073</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-rkl-8/igt@kms_pm_rpm@modeset-lpsp.html">PASS</a></=
li>
</ul>
</li>
<li>
<p>igt@kms_vblank@ts-continuation-suspend:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-4/igt@kms_vblank@ts-continuation-suspend.html">ABORT</=
a> -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-mtlp-3/igt@kms_vblank@ts-continuation-suspend.html">PASS</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-4/igt@k=
ms_vblank@ts-continuation-suspend.html">PASS</a>) +1 other test ( 2 pass )<=
/li>
</ul>
</li>
<li>
<p>igt@perf_pmu@busy-double-start@rcs0:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-6/igt@perf_pmu@busy-double-start@rcs0.html">FAIL</a> (=
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4349">i9=
15#4349</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-mtlp-3/igt@perf_pmu@busy-double-start@rcs0.html">PASS</a> +1 =
other test pass</li>
</ul>
</li>
<li>
<p>igt@perf_pmu@multi-client@vcs1:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-7/igt@perf_pmu@multi-client@vcs1.html">FAIL</a> (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4349">i915#43=
49</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-tglu-3/igt@perf_pmu@multi-client@vcs1.html">PASS</a>, <a href=3D"=
https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-tglu-9/igt@perf_=
pmu@multi-client@vcs1.html">PASS</a>) +2 other tests ( 2 pass )</li>
</ul>
</li>
</ul>
<h4>Warnings</h4>
<ul>
<li>
<p>igt@device_reset@cold-reset-bound:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@device_reset@cold-reset-bound.html">SKIP</a> (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11078">i915=
#11078</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/14544">i915#14544</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-rkl-2/igt@device_reset@cold-reset-bound.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-rkl-3/igt@device_reset@cold-reset-bound.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11078">i915#11078</a=
>)</li>
</ul>
</li>
<li>
<p>igt@gem_basic@multigpu-create-close:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_basic@multigpu-create-close.html">SKIP</a> (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i9=
15#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/7697">i915#7697</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_basic@multigpu-create-close.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-rkl-8/igt@gem_basic@multigpu-create-close.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7697">i915#7697=
</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ccs@block-multicopy-inplace:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@gem_ccs@block-multicopy-inplace.html">SKIP</a> (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i91=
5#3555</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/9323">i915#9323</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree=
/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_ccs@block-multicopy-inplace.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/3555">i915#3555</a> / <a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/9323">i915#9323</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_ccs@ctrl-surf-copy-new-ctx:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@gem_ccs@ctrl-surf-copy-new-ctx.html">SKIP</a> (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9323">i915=
#9323</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-rkl-6/igt@gem_ccs@ctrl-surf-copy-new-ctx.html">SKIP</a>, <a hr=
ef=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@=
gem_ccs@ctrl-surf-copy-new-ctx.html">SKIP</a>) (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9323">i915#9323</a>=
)</li>
</ul>
</li>
<li>
<p>igt@gem_ccs@suspend-resume:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-8/igt@gem_ccs@suspend-resume.html">ABORT</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17844">i915#178=
44</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-dg2-3/igt@gem_ccs@suspend-resume.html">INCOMPLETE</a>, <a href=3D=
"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@gem_c=
cs@suspend-resume.html">ABORT</a>) (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/16348">i915#16348</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17844">i915#178=
44</a>) +1 other test ( 1 abort, 1 incomplete )</li>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_ccs@suspend-resume.html">SKIP</a> (<a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544<=
/a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/93=
23">i915#9323</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-rkl-3/igt@gem_ccs@suspend-resume.html">SKIP</a>, <a hr=
ef=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@=
gem_ccs@suspend-resume.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/9323">i915#9323</a>) +1 other test ( 2 skip=
 )</li>
</ul>
</li>
<li>
<p>igt@gem_ctx_isolation@preservation-s3:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-5/igt@gem_ctx_isolation@preservation-s3.html">FAIL</a>=
 (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17176"=
>i915#17176</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-mtlp-1/igt@gem_ctx_isolation@preservation-s3.html">FAIL<=
/a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-=
mtlp-3/igt@gem_ctx_isolation@preservation-s3.html">ABORT</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17146">i915#17146</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1717=
6">i915#17176</a>) +1 other test ( 1 abort, 1 fail )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@parallel-bb-first:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-4/igt@gem_exec_balancer@parallel-bb-first.html">SKIP</a=
> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4525"=
>i915#4525</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-rkl-3/igt@gem_exec_balancer@parallel-bb-first.html">SKIP<=
/a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-=
rkl-6/igt@gem_exec_balancer@parallel-bb-first.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4525=
">i915#4525</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_balancer@parallel-keep-in-fence:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_exec_balancer@parallel-keep-in-fence.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/4525">i915#4525</a>) -&gt; <a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_balancer@parallel-=
keep-in-fence.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/4525">i915#4525</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_params@secure-non-root:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_exec_params@secure-non-root.html">SKIP</a> (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i9=
15#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/17416">i915#17416</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_exec_params@secure-non-root.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-4/igt@gem_exec_params@secure-non-root.html">SKIP</a>) (<a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17416">i915#17=
416</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-cpu-gtt:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_exec_reloc@basic-cpu-gtt.html">SKIP</a> (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#=
14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/3281">i915#3281</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree=
/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_exec_reloc@basic-cpu-gtt.html">SKI=
P</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-rkl-3/igt@gem_exec_reloc@basic-cpu-gtt.html">SKIP</a>) (<a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/3281">i915#3281</a>) +3 o=
ther tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-gtt-cpu:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_exec_reloc@basic-gtt-cpu.html">SKIP</a> (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#=
14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/3281">i915#3281</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-rkl-8/igt@gem_exec_reloc@basic-gtt-cpu.html">SKIP=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/32=
81">i915#3281</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@gem_exec_reloc@basic-wc:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@gem_exec_reloc@basic-wc.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3281">i915#3281=
</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-rkl-6/igt@gem_exec_reloc@basic-wc.html">SKIP</a>, <a href=3D"https:=
//intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@gem_exec_rel=
oc@basic-wc.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/3281">i915#3281</a>) +2 other tests ( =
2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_exec_suspend@basic-s0:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-3/igt@gem_exec_suspend@basic-s0.html">ABORT</a> (<a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17844">i915#17=
844</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-dg2-11/igt@gem_exec_suspend@basic-s0.html">ABORT</a>, <a href=3D=
"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-6/igt@gem_e=
xec_suspend@basic-s0.html">INCOMPLETE</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/13356">i915#13356</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17844">i915#17844</a>) =
+1 other test ( 1 abort, 1 incomplete )</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@parallel-random-verify:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_lmem_swapping@parallel-random-verify.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/4613">i915#4613</a>) -&gt; (<a href=3D"https://intel-gfx-ci=
.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_lmem_swapping@parallel=
-random-verify.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-rkl-2/igt@gem_lmem_swapping@parallel-random-verif=
y.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/4613">i915#4613</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_lmem_swapping@verify-random-ccs:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@gem_lmem_swapping@verify-random-ccs.html">SKIP</a=
> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4613"=
>i915#4613</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/=
IGTPW_16238/shard-rkl-6/igt@gem_lmem_swapping@verify-random-ccs.html">SKIP<=
/a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-=
rkl-3/igt@gem_lmem_swapping@verify-random-ccs.html">SKIP</a>) (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4613=
">i915#4613</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_partial_pwrite_pread@writes-after-reads-snoop:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@gem_partial_pwrite_pread@writes-after-reads-snoop=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/3282">i915#3282</a>) -&gt; (<a href=3D"https://int=
el-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@gem_partial_pwrit=
e_pread@writes-after-reads-snoop.html">SKIP</a>, <a href=3D"https://intel-g=
fx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@gem_partial_pwrite_pr=
ead@writes-after-reads-snoop.html">SKIP</a>) (<a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/3282">i915#3282</a>)</li>
</ul>
</li>
<li>
<p>igt@gem_partial_pwrite_pread@writes-after-reads-uncached:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@gem_partial_pwrite_pread@writes-after-reads-uncac=
hed.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/3282">i915#3282</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@gem_partial_pwrite_pread@write=
s-after-reads-uncached.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@gem_partial_pwrite_pread@writes=
-after-reads-uncached.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/3282">i915#3282</a>) +6 othe=
r tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@gem_userptr_blits@readonly-pwrite-unsync:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@gem_userptr_blits@readonly-pwrite-unsync.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
3297">i915#3297</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-rkl-6/igt@gem_userptr_blits@readonly-pwrite-unsync.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-3/igt@gem_userptr_blits@readonly-pwrite-unsync.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544=
">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/3297">i915#3297</a>)</li>
</ul>
</li>
<li>
<p>igt@gen9_exec_parse@batch-without-end:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@gen9_exec_parse@batch-without-end.html">SKIP</a> =
(<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2527">i=
915#2527</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-rkl-3/igt@gen9_exec_parse@batch-without-end.html">SKIP</a>,=
 <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-=
6/igt@gen9_exec_parse@batch-without-end.html">SKIP</a>) (<a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2527">i915=
#2527</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@i915_module_load@fault-injection@__uc_init:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@i915_module_load@fault-injection@__uc_init.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/15479">i915#15479</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree=
/drm-tip/IGTPW_16238/shard-rkl-6/igt@i915_module_load@fault-injection@__uc_=
init.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-rkl-3/igt@i915_module_load@fault-injection@__uc_init.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/15479">i915#15479</a>) +4 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@i915_pm_freq_api@freq-reset:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-4/igt@i915_pm_freq_api@freq-reset.html">SKIP</a> (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8399">i915#83=
99</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-6/igt@i915_pm_freq_api@freq-reset.html">SKIP</a>, <a href=3D"=
https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@i915_p=
m_freq_api@freq-reset.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/8399">i915#8399</a>)</li>
</ul>
</li>
<li>
<p>igt@i915_pm_freq_mult@media-freq@gt0:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@i915_pm_freq_mult@media-freq@gt0.html">SKIP</a> (=
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6590">i9=
15#6590</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-rkl-6/igt@i915_pm_freq_mult@media-freq@gt0.html">SKIP</a>, <=
a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/=
igt@i915_pm_freq_mult@media-freq@gt0.html">SKIP</a>) (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6590">i915#65=
90</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@i915_pm_rc6_residency@media-rc6-accuracy:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@i915_pm_rc6_residency@media-rc6-accuracy.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/16080">i915#16080</a> / <a href=3D"https://gitlab.freedeskt=
op.org/drm/i915/kernel/-/issues/16166">i915#16166</a>) -&gt; <a href=3D"htt=
ps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@i915_pm_r=
c6_residency@media-rc6-accuracy.html">SKIP</a> (<a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/16080">i915#16080</a> / <a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16166">i915#16166</=
a>)</li>
</ul>
</li>
<li>
<p>igt@i915_query@hwconfig_table:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@i915_query@hwconfig_table.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6245">i915#6245=
</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-rkl-3/igt@i915_query@hwconfig_table.html">SKIP</a>, <a href=3D"http=
s://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@i915_query=
@hwconfig_table.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/6245">i915#6245</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_async_flips@alternate-sync-async-flip-atomic:</p>
<ul>
<li>shard-dg1:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg1-14/igt@kms_async_flips@alternate-sync-async-flip-atomic=
.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/14888">i915#14888</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_async_flips@alternate-sync=
-async-flip-atomic.html">FAIL</a>, <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-dg1-18/igt@kms_async_flips@alternate-sync-asy=
nc-flip-atomic.html">PASS</a>) (<a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/14888">i915#14888</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-addfb-size-overflow:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_big_fb@4-tiled-addfb-size-overflow.html">SKIP=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14=
544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/5286">i915#5286</a>) -&gt; (<a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@4-tiled-addfb-siz=
e-overflow.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-rkl-2/igt@kms_big_fb@4-tiled-addfb-size-overflow.html=
">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/5286">i915#5286</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180=
-hflip.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/4538">i915#4538</a> / <a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/5286">i915#5286</a>) -&gt; (<a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@4-=
tiled-max-hw-stride-32bpp-rotate-180-hflip.html">SKIP</a>, <a href=3D"https=
://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_big_fb@=
4-tiled-max-hw-stride-32bpp-rotate-180-hflip.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a>=
 / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4538"=
>i915#4538</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/5286">i915#5286</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@y-tiled-64bpp-rotate-270:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_big_fb@y-tiled-64bpp-rotate-270.html">SKIP</a=
> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17431=
">i915#17431</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/3638">i915#3638</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_big_fb@y-tiled-64bpp-rotate=
-270.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-rkl-6/igt@kms_big_fb@y-tiled-64bpp-rotate-270.html">SKIP</a=
>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1454=
4">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/17431">i915#17431</a> / <a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/3638">i915#3638</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-addfb-size-overflow:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_big_fb@yf-tiled-addfb-size-overflow.html">SKI=
P</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
7432">i915#17432</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@yf-tiled-addfb-size-overflow.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/17432">i915#17432</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip:</=
p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-=
hflip-async-flip.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/4538">i915#4538</a>) -&gt; (<a href=3D"https://int=
el-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_big_fb@yf-til=
ed-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html">SKIP</a>, <a href=3D=
"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_b=
ig_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544=
">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/4538">i915#4538</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-hflip:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0-=
hflip.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/4538">i915#4538</a>) -&gt; (<a href=3D"https:=
//intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_big_fb@y=
f-tiled-max-hw-stride-64bpp-rotate-0-hflip.html">SKIP</a>, <a href=3D"https=
://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_big_fb@=
yf-tiled-max-hw-stride-64bpp-rotate-0-hflip.html">SKIP</a>) (<a href=3D"htt=
ps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4538">i915#4538</a>)</=
li>
</ul>
</li>
<li>
<p>igt@kms_ccs@bad-pixel-format-4-tiled-mtl-mc-ccs:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_ccs@bad-pixel-format-4-tiled-mtl-mc-ccs.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/14098">i915#14098</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/6095">i915#6095</a>) -&gt; (<a href=3D"https://intel-gfx=
-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_ccs@bad-pixel-forma=
t-4-tiled-mtl-mc-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@bad-pixel-format-4-tiled-=
mtl-mc-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/14098">i915#14098</a> / <a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) +8=
 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_ccs@bad-rotation-90-4-tiled-bmg-ccs.html">SKI=
P</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
2313">i915#12313</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/14544">i915#14544</a>) -&gt; <a href=3D"https://intel-gfx-ci=
.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_ccs@bad-rotation-90-4-=
tiled-bmg-ccs.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/12313">i915#12313</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/14098">i915#14098</a> / <a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) -&gt; (<a href=3D=
"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_c=
cs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc.html">SKIP</a>, <a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_ccs@bad-r=
otation-90-4-tiled-mtl-rc-ccs-cc.html">SKIP</a>) (<a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/14098">i915#14098</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6095">i915#6095=
</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc@pipe-a-hdmi-a-2:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs-cc@pip=
e-a-hdmi-a-2.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) -&gt; <a href=3D"=
https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cc=
s@bad-rotation-90-4-tiled-mtl-rc-ccs-cc@pipe-a-hdmi-a-2.html">SKIP</a> (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6095">i915#=
6095</a>) +3 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:=
</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-c=
cs@pipe-b-hdmi-a-2.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/6095">i915#6095</a>) -&gt; (<a href=3D"https://i=
ntel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@crc-pri=
mary-rotation-180-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html">SKIP</a>, <a hre=
f=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@k=
ms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/6095">i915#6095</a>) +3 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-4-tiled-lnl-ccs:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_ccs@crc-primary-suspend-4-tiled-lnl-ccs.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/12805">i915#12805</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/14544">i915#14544</a>) -&gt; (<a href=3D"https://intel-g=
fx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_ccs@crc-primary-s=
uspend-4-tiled-lnl-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@crc-primary-suspend-4-t=
iled-lnl-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/12805">i915#12805</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-d-edp-1:</p>
<ul>
<li>shard-mtlp:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-mtlp-4/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@p=
ipe-d-edp-1.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/17158">i915#17158</a>) -&gt; <a href=3D"https://intel-g=
fx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-mtlp-1/igt@kms_ccs@crc-primary-=
suspend-4-tiled-mtl-mc-ccs@pipe-d-edp-1.html">INCOMPLETE</a> (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15582">i915#15582</a>=
) +1 other test incomplete</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@crc-sprite-planes-basic-4-tiled-lnl-ccs:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-lnl-ccs.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/12313">i915#12313</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_ccs@crc-sprite-planes-basic-4=
-tiled-lnl-ccs.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_ccs@crc-sprite-planes-basic-4-tiled=
-lnl-ccs.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/12313">i915#12313</a> / <a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a>) +1 other test ( 2 =
skip )</li>
</ul>
</li>
<li>
<p>igt@kms_ccs@random-ccs-data-y-tiled-ccs@pipe-c-hdmi-a-2:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_ccs@random-ccs-data-y-tiled-ccs@pipe-c-hdmi-a=
-2.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/14098">i915#14098</a> / <a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/6095">i915#6095</a>) -&gt; <a hr=
ef=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@=
kms_ccs@random-ccs-data-y-tiled-ccs@pipe-c-hdmi-a-2.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14098">i915#140=
98</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/6095">i915#6095</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_cdclk@mode-transition:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_cdclk@mode-transition.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3742">i915#3742=
</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-rkl-6/igt@kms_cdclk@mode-transition.html">SKIP</a>, <a href=3D"http=
s://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_cdclk@=
mode-transition.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/3742">i915#3742</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020-lim:<=
/p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-y=
uv-rgb-bt2020-lim.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/17427">i915#17427</a>) -&gt; <a h=
ref=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt=
@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020-lim.html">S=
KIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/17427">i915#17427</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lu=
t1d:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-y=
uv-rgb-bt601-lim-lut1d.html">SKIP</a> (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/17427">i915#17427</a>) -&gt; (<a href=3D"htt=
ps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_chame=
lium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-lut1d.html">SKIP</=
a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-r=
kl-6/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim-=
lut1d.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/17427">i915#17427</a>) +1 other test ( 2 ski=
p )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_color_pipeline@plane-lut1d-lut1d:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_chamelium_color_pipeline@plane-lut1d-lut1d.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/16471">i915#16471</a> / <a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/17427">i915#17427</a>) -&gt; (<a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_chamelium_colo=
r_pipeline@plane-lut1d-lut1d.html">SKIP</a>, <a href=3D"https://intel-gfx-c=
i.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_chamelium_color_pipel=
ine@plane-lut1d-lut1d.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/16471">i915#16471</a> / <a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17427">i915#=
17427</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_frames@dp-frame-dump:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_chamelium_frames@dp-frame-dump.html">SKIP</a>=
 (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11151"=
>i915#11151</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/7828">i915#7828</a>) -&gt; (<a href=3D"https://in=
tel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_chamelium_fr=
ames@dp-frame-dump.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_chamelium_frames@dp-frame-dump.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/11151">i915#11151</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/7828">i915#7828</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_hpd@dp-hpd-for-each-pipe:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_chamelium_hpd@dp-hpd-for-each-pipe.html">SKIP=
</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11=
151">i915#11151</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/7828">i915#7828</a>) -&gt; <a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_chamelium=
_hpd@dp-hpd-for-each-pipe.html">SKIP</a> (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/11151">i915#11151</a> / <a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/7828">i915#7828</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_chamelium_hpd@hdmi-hpd-with-enabled-mode:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_chamelium_hpd@hdmi-hpd-with-enabled-mode.html=
">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/11151">i915#11151</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/7828">i915#7828</a>) -&gt; (<a href=3D"https://intel-gf=
x-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_chamelium_hpd@hdmi=
-hpd-with-enabled-mode.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_chamelium_hpd@hdmi-hpd-with=
-enabled-mode.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/11151">i915#11151</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7828">i915#7828</a>)=
 +5 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@atomic-hdcp14:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_content_protection@atomic-hdcp14.html">SKIP</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1586=
5">i915#15865</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-rkl-3/igt@kms_content_protection@atomic-hdcp14.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-rkl-6/igt@kms_content_protection@atomic-hdcp14.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#145=
44</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/15865">i915#15865</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@dp-mst-lic-type-1:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@kms_content_protection@dp-mst-lic-type-1.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
15330">i915#15330</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/3116">i915#3116</a>) -&gt; (<a href=3D"https://intel-gfx-ci=
.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_content_protection@dp-=
mst-lic-type-1.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/=
drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_content_protection@dp-mst-lic-type-=
1.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/15330">i915#15330</a> / <a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/3116">i915#3116</a>) +1 other te=
st ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_content_protection@dp-mst-type-1-suspend-resume:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_content_protection@dp-mst-type-1-suspend-resu=
me.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/15330">i915#15330</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01=
.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_content_protection@dp-mst=
-type-1-suspend-resume.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_content_protection@dp-mst-t=
ype-1-suspend-resume.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/15330">i915#15330</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-onscreen-max-size:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_cursor_crc@cursor-onscreen-max-size.html">SKI=
P</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
4544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/3555">i915#3555</a>) -&gt; (<a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_crc@cursor-onscr=
een-max-size.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-rkl-5/igt@kms_cursor_crc@cursor-onscreen-max-size.h=
tml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/3555">i915#3555</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-random-512x170:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_cursor_crc@cursor-random-512x170.html">SKIP</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1304=
9">i915#13049</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_crc@cursor-random-512x170.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-rkl-7/igt@kms_cursor_crc@cursor-random-512x170.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13049">i915#130=
49</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/14544">i915#14544</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-rapid-movement-32x32:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_cursor_crc@cursor-rapid-movement-32x32.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/3555">i915#3555</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-rkl-6/igt@kms_cursor_crc@cursor-rapid-movement-32x=
32.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-rkl-3/igt@kms_cursor_crc@cursor-rapid-movement-32x32.html">SK=
IP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/3555">i915#3555</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_crc@cursor-sliding-128x42@pipe-d-hdmi-a-1:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-7/igt@kms_cursor_crc@cursor-sliding-128x42@pipe-d-hdmi=
-a-1.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/13566">i915#13566</a>) -&gt; (<a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-tglu-4/igt@kms_cursor_crc@cursor-slid=
ing-128x42@pipe-d-hdmi-a-1.html">PASS</a>, <a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-tglu-3/igt@kms_cursor_crc@cursor-slid=
ing-128x42@pipe-d-hdmi-a-1.html">FAIL</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/13566">i915#13566</a>) +5 other tests (=
 1 fail, 1 pass )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17428">i915#17428</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree=
/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_legacy@2x-flip-vs-cursor-le=
gacy.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-rkl-6/igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17428">i915#17428</a>) +59 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions:<=
/p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_cursor_legacy@short-busy-flip-before-cursor-a=
tomic-transitions.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/4103">i915#4103</a>) -&gt; (<a href=3D"https://in=
tel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_cursor_legac=
y@short-busy-flip-before-cursor-atomic-transitions.html">SKIP</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@km=
s_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions.html">SKIP=
</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1=
4544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/4103">i915#4103</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_display_modes@extended-mode-basic:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-4/igt@kms_display_modes@extended-mode-basic.html">SKIP<=
/a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/136=
91">i915#13691</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-=
tip/IGTPW_16238/shard-rkl-6/igt@kms_display_modes@extended-mode-basic.html"=
>SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/=
shard-rkl-3/igt@kms_display_modes@extended-mode-basic.html">SKIP</a>) (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13691">i915#=
13691</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/14544">i915#14544</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dither@fb-8bpc-vs-panel-6bpc:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-4/igt@kms_dither@fb-8bpc-vs-panel-6bpc.html">SKIP</a> (=
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i9=
15#3555</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-dg2-8/igt@kms_dither@fb-8bpc-vs-panel-6bpc.html">SKIP</a>, <=
a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11=
/igt@kms_dither@fb-8bpc-vs-panel-6bpc.html">PASS</a>) (<a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dp_link_training@uhbr-mst:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@kms_dp_link_training@uhbr-mst.html">SKIP</a> (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13748">i915=
#13748</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-rkl-6/igt@kms_dp_link_training@uhbr-mst.html">SKIP</a>, <a hr=
ef=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@=
kms_dp_link_training@uhbr-mst.html">SKIP</a>) (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/13748">i915#13748</a> / <a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a=
>)</li>
</ul>
</li>
<li>
<p>igt@kms_dp_link_training@uhbr-sst-tbtalt-train:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/17285">i915#17285</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree=
/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_dp_link_training@uhbr-sst-tbtalt-t=
rain.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-rkl-6/igt@kms_dp_link_training@uhbr-sst-tbtalt-train.html">=
SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17285">i915#17285</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-with-formats-ultrajoiner:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_dsc@dsc-with-formats-ultrajoiner.html">SKIP</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1636=
1">i915#16361</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-rkl-6/igt@kms_dsc@dsc-with-formats-ultrajoiner.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/16361">i915#16361</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-with-output-formats:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_dsc@dsc-with-output-formats.html">SKIP</a> (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i9=
15#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/16361">i915#16361</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_dsc@dsc-with-output-formats.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-3/igt@kms_dsc@dsc-with-output-formats.html">SKIP</a>) (<a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16361">i915#16=
361</a>) +1 other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_dsc@dsc-with-output-formats-with-bpc-ultrajoiner:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@kms_dsc@dsc-with-output-formats-with-bpc-ultrajoi=
ner.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/16361">i915#16361</a>) -&gt; (<a href=3D"https://intel-gfx-ci.0=
1.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_dsc@dsc-with-output-form=
ats-with-bpc-ultrajoiner.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01=
.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_dsc@dsc-with-output-forma=
ts-with-bpc-ultrajoiner.html">SKIP</a>) (<a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/16361">i915#16361</a>) +1 =
other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@chamelium:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_feature_discovery@chamelium.html">SKIP</a> (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i9=
15#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/16084">i915#16084</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_feature_discovery@chamelium.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-7/igt@kms_feature_discovery@chamelium.html">SKIP</a>) (<a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16084">i915#16=
084</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_feature_discovery@dp-mst:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@kms_feature_discovery@dp-mst.html">SKIP</a> (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16599">i915#=
16599</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-rkl-6/igt@kms_feature_discovery@dp-mst.html">SKIP</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@km=
s_feature_discovery@dp-mst.html">SKIP</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16599">i915#16599</a>)<=
/li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-flip-vs-panning:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_flip@2x-flip-vs-panning.html">SKIP</a> (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9934">i915#99=
34</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-7/igt@kms_flip@2x-flip-vs-panning.html">SKIP</a>, <a href=3D"=
https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_fl=
ip@2x-flip-vs-panning.html">SKIP</a>) (<a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://g=
itlab.freedesktop.org/drm/i915/kernel/-/issues/9934">i915#9934</a>) +5 othe=
r tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_flip@2x-flip-vs-panning-vs-hang:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_flip@2x-flip-vs-panning-vs-hang.html">SKIP</a=
> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544=
">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/9934">i915#9934</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_flip@2x-flip-vs-panning-vs-h=
ang.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/9934">i915#9934</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-downscaling:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@kms_flip_scaled_crc@flip-64bpp-4tile-to-32bpp-4ti=
le-downscaling.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/15643">i915#15643</a>) -&gt; (<a href=3D"https://int=
el-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_flip_scaled_c=
rc@flip-64bpp-4tile-to-32bpp-4tile-downscaling.html">SKIP</a>, <a href=3D"h=
ttps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_fli=
p_scaled_crc@flip-64bpp-4tile-to-32bpp-4tile-downscaling.html">SKIP</a>) (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i9=
15#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/15643">i915#15643</a>) +2 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbchdr-rgb101010-draw-mmap-gtt:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk2/igt@kms_frontbuffer_tracking@fbchdr-rgb101010-draw-mma=
p-gtt.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/17517">i915#17517</a>) -&gt; (<a href=3D"https://intel-gfx-ci=
.01.org/tree/drm-tip/IGTPW_16238/shard-glk8/igt@kms_frontbuffer_tracking@fb=
chdr-rgb101010-draw-mmap-gtt.html">PASS</a>, <a href=3D"https://intel-gfx-c=
i.01.org/tree/drm-tip/IGTPW_16238/shard-glk2/igt@kms_frontbuffer_tracking@f=
bchdr-rgb101010-draw-mmap-gtt.html">SKIP</a>) (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17517">i915#17517</a>) +5 other test=
s ( 1 pass, 1 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw-mmap-cpu:=
</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-i=
ndfb-draw-mmap-cpu.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/15102">i915#15102</a>) -&gt; (<a=
 href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/i=
gt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw-mmap-cpu.html=
">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238=
/shard-rkl-3/igt@kms_frontbuffer_tracking@fbcpsr-1p-primscrn-cur-indfb-draw=
-mmap-cpu.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/15102">i915#15102</a>) +9 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsr-tiling-4:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
5439">i915#5439</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.h=
tml">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-rkl-3/igt@kms_frontbuffer_tracking@fbcpsr-tiling-4.html">SKIP</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544=
">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/5439">i915#5439</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-cur-indfb-draw-render=
:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-cu=
r-indfb-draw-render.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/15102">i915#15102</a>) -&gt; <a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuff=
er_tracking@fbcpsrhdr-1p-primscrn-cur-indfb-draw-render.html">SKIP</a> (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915=
#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/15102">i915#15102</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-cur-indfb-draw-pwrite=
:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-primscrn-cu=
r-indfb-draw-pwrite.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/17428">i915#17428</a>) -&gt; <a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuff=
er_tracking@fbcpsrhdr-2p-primscrn-cur-indfb-draw-pwrite.html">SKIP</a> (<a =
href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915=
#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/17428">i915#17428</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-pri-indfb-draw-mmap-c=
pu:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-pr=
i-indfb-draw-mmap-cpu.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a>) -&gt; =
<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8=
/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-pri-indfb-draw-mmap-cpu=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/17428">i915#17428</a>) +5 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-cpu:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-6/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-indf=
b-draw-mmap-cpu.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/15989">i915#15989</a>) -&gt; (<a href=3D"https://in=
tel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-7/igt@kms_frontbuffer_=
tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-cpu.html">SKIP</a>, <a href=3D=
"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_=
frontbuffer_tracking@hdr-1p-primscrn-pri-indfb-draw-mmap-cpu.html">PASS</a>=
) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15989=
">i915#15989</a>) +2 other tests ( 1 pass, 1 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-shrfb-pgflip-blt:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-shrfb-pg=
flip-blt.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/17428">i915#17428</a>) -&gt; (<a href=3D"h=
ttps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_fro=
ntbuffer_tracking@hdr-2p-scndscrn-shrfb-pgflip-blt.html">SKIP</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@km=
s_frontbuffer_tracking@hdr-2p-scndscrn-shrfb-pgflip-blt.html">SKIP</a>) (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428">i91=
5#17428</a>) +10 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@hdr-farfromfence-mmap-gtt:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_frontbuffer_tracking@hdr-farfromfence-mmap-gt=
t.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/15989">i915#15989</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@hdr-f=
arfromfence-mmap-gtt.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-farf=
romfence-mmap-gtt.html">PASS</a>) (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/15989">i915#15989</a>) +11 other tests ( 1 pass,=
 1 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-1p-primscrn-shrfb-msflip-blt:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-1p-primscrn-shrfb-ms=
flip-blt.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/15102">i915#15102</a>) -&gt; <a href=3D"ht=
tps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_fron=
tbuffer_tracking@psr-1p-primscrn-shrfb-msflip-blt.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15102">i915#151=
02</a>) +5 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-2p-primscrn-cur-indfb-draw-mmap-wc:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-2p-primscrn-cur-indf=
b-draw-mmap-wc.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a> / <a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1825">i915#1825</a>)=
 -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-rkl-5/igt@kms_frontbuffer_tracking@psr-2p-primscrn-cur-indfb-draw-mmap-wc=
.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/17428">i915#17428</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/1825">i915#1825</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-4/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrf=
b-draw-mmap-gtt.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/17428">i915#17428</a> / <a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/1825">i915#1825</a>) -&gt; (<a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@km=
s_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt.html">SKIP</=
a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-r=
kl-6/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt.h=
tml">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/17428">i915#17428</a> / <a href=3D"https://gitlab.f=
reedesktop.org/drm/i915/kernel/-/issues/1825">i915#1825</a>) +6 other tests=
 ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-2p-scndscrn-cur-indfb-draw-mmap-wc:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-cur-indf=
b-draw-mmap-wc.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/17428">i915#17428</a> / <a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1825">i915#1825</a>)=
 -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-rkl-2/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-cur-indfb-draw-mmap-w=
c.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-rkl-4/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-cur-indfb-d=
raw-mmap-wc.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/17428">i915#17428</a> / <a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/1825">i915#1825</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_frontbuffer_tracking@psr-indfb-scaledprimary:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_frontbuffer_tracking@psr-indfb-scaledprimary.=
html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-=
/issues/15102">i915#15102</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.or=
g/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_frontbuffer_tracking@psr-ind=
fb-scaledprimary.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-indfb-sc=
aledprimary.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.free=
desktop.org/drm/i915/kernel/-/issues/15102">i915#15102</a>) +32 other tests=
 ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-8/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.htm=
l">ABORT</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/17844">i915#17844</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/=
tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@kms_hdmi_audio_bw@suspend-disk-au=
dio-recovery.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-dg2-6/igt@kms_hdmi_audio_bw@suspend-disk-audio-reco=
very.html">ABORT</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/k=
ernel/-/issues/17357">i915#17357</a> / <a href=3D"https://gitlab.freedeskto=
p.org/drm/i915/kernel/-/issues/17844">i915#17844</a>)</li>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-4/igt@kms_hdmi_audio_bw@suspend-disk-audio-recovery.htm=
l">ABORT</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/15132">i915#15132</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_hdmi_audio_bw@suspend-disk-audi=
o-recovery.html">FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i9=
15/kernel/-/issues/17122">i915#17122</a> / <a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/17137">i915#17137</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_hdr@static-toggle:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_hdr@static-toggle.html">SKIP</a> (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16644">i915#16644</=
a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/355=
5">i915#3555</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/8228">i915#8228</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_hdr@static-toggle.html">PAS=
S</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-rkl-3/igt@kms_hdr@static-toggle.html">SKIP</a>) (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/16644">i915#16644</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555=
</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8=
228">i915#8228</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_joiner@basic-force-ultra-joiner:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@kms_joiner@basic-force-ultra-joiner.html">SKIP</a=
> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15458=
">i915#15458</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-rkl-6/igt@kms_joiner@basic-force-ultra-joiner.html">SKI=
P</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-rkl-3/igt@kms_joiner@basic-force-ultra-joiner.html">SKIP</a>) (<a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544<=
/a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15=
458">i915#15458</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pipe_b_c_ivb@disable-pipe-b-enable-pipe-c:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_pipe_b_c_ivb@disable-pipe-b-enable-pipe-c.htm=
l">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/is=
sues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/=
i915/kernel/-/issues/17455">i915#17455</a>) -&gt; <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_pipe_b_c_ivb@dis=
able-pipe-b-enable-pipe-c.html">SKIP</a> (<a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/17455">i915#17455</a>) +1 other test skip=
</li>
</ul>
</li>
<li>
<p>igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lanes:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_pipe_b_c_ivb@enable-pipe-c-while-b-has-3-lane=
s.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/17455">i915#17455</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.=
org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_pipe_b_c_ivb@enable-pipe-c=
-while-b-has-3-lanes.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org=
/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_pipe_b_c_ivb@enable-pipe-c-wh=
ile-b-has-3-lanes.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/17455">i915#17455</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pipe_stress@stress-xrgb8888-ytiled:</p>
<ul>
<li>shard-glk:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-glk1/igt@kms_pipe_stress@stress-xrgb8888-ytiled.html">DMESG=
-WARN</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/118">i915#118</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm=
-tip/IGTPW_16238/shard-glk5/igt@kms_pipe_stress@stress-xrgb8888-ytiled.html=
">DMESG-FAIL</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/118">i915#118</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier-source-clampin=
g:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modi=
fier-source-clamping.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/15709">i915#15709</a>) -&gt; (<a href=3D"https=
://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane@p=
ixel-format-4-tiled-dg2-rc-ccs-cc-modifier-source-clamping.html">SKIP</a>, =
<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6=
/igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-cc-modifier-source-clamping.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/15709">i915#15709</a>) +4 other tests ( 2 skip )</=
li>
</ul>
</li>
<li>
<p>igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modifier:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_plane@pixel-format-y-tiled-gen12-mc-ccs-modif=
ier.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/15709">i915#15709</a>) -&gt; (<a href=3D"https:=
//intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_plane@pi=
xel-format-y-tiled-gen12-mc-ccs-modifier.html">SKIP</a>, <a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_plane@pix=
el-format-y-tiled-gen12-mc-ccs-modifier.html">SKIP</a>) (<a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/15709">i915#15709</a>) +1 =
other test ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_plane_multiple@2x-tiling-y:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@kms_plane_multiple@2x-tiling-y.html">SKIP</a> (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13958">i91=
5#13958</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGT=
PW_16238/shard-rkl-3/igt@kms_plane_multiple@2x-tiling-y.html">SKIP</a>, <a =
href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/ig=
t@kms_plane_multiple@2x-tiling-y.html">SKIP</a>) (<a href=3D"https://gitlab=
.freedesktop.org/drm/i915/kernel/-/issues/13958">i915#13958</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#145=
44</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_plane_scaling@plane-scaler-with-clipping-clam=
ping-rotation.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/15329">i915#15329</a> / <a href=3D"https://gitlab.fre=
edesktop.org/drm/i915/kernel/-/issues/17832">i915#17832</a> / <a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a>) =
-&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-rkl-6/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-rkl-7/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-=
rotation.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i91=
5/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedes=
ktop.org/drm/i915/kernel/-/issues/15329">i915#15329</a> / <a href=3D"https:=
//gitlab.freedesktop.org/drm/i915/kernel/-/issues/17832">i915#17832</a> / <=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i91=
5#3555</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-=
b:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_plane_scaling@plane-scaler-with-clipping-clam=
ping-rotation@pipe-b.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/15329">i915#15329</a>) -&gt; (<a href=3D"https=
://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-7/igt@kms_plane_s=
caling@plane-scaler-with-clipping-clamping-rotation@pipe-b.html">SKIP</a>, =
<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6=
/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-b.=
html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/15329">i915#15329</a>) +1 other test ( 2 skip )</l=
i>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-=
c:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_plane_scaling@plane-scaler-with-clipping-clam=
ping-rotation@pipe-c.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.=
org/drm/i915/kernel/-/issues/15329">i915#15329</a> / <a href=3D"https://git=
lab.freedesktop.org/drm/i915/kernel/-/issues/17832">i915#17832</a>) -&gt; (=
<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6=
/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-c.=
html">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1=
6238/shard-rkl-7/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-=
rotation@pipe-c.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/=
drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.=
freedesktop.org/drm/i915/kernel/-/issues/15329">i915#15329</a> / <a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17832">i915#17832<=
/a>)</li>
</ul>
</li>
<li>
<p>igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-=
180-4-tiled.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/17832">i915#17832</a>) -&gt; (<a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@km=
s_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled.html">SKIP</a>, =
<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3=
/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-180-4-tiled.html">SKI=
P</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
17832">i915#17832</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_backlight@fade-with-dpms:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-8/igt@kms_pm_backlight@fade-with-dpms.html">SKIP</a> (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i9=
15#12343</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/5354">i915#5354</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/t=
ree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_pm_backlight@fade-with-dpms.htm=
l">SKIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_1623=
8/shard-rkl-6/igt@kms_pm_backlight@fade-with-dpms.html">SKIP</a>) (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915#123=
43</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/5354">i915#5354</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_dc@dc5-pageflip-negative:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_pm_dc@dc5-pageflip-negative.html">SKIP</a> (<=
a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9685">i91=
5#9685</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTP=
W_16238/shard-rkl-3/igt@kms_pm_dc@dc5-pageflip-negative.html">SKIP</a>, <a =
href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/ig=
t@kms_pm_dc@dc5-pageflip-negative.html">SKIP</a>) (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9685">i915#9685=
</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_lpsp@kms-lpsp:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-4/igt@kms_pm_lpsp@kms-lpsp.html">SKIP</a> (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9340">i915#9340</a>)=
 -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sha=
rd-rkl-4/igt@kms_pm_lpsp@kms-lpsp.html">SKIP</a>, <a href=3D"https://intel-=
gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_pm_lpsp@kms-lpsp=
.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/3828">i915#3828</a> / <a href=3D"https://gitlab.freedesktop.org/d=
rm/i915/kernel/-/issues/9340">i915#9340</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@dpms-lpsp:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-6/igt@kms_pm_rpm@dpms-lpsp.html">SKIP</a> (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15073">i915#15073</a=
>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/s=
hard-dg2-4/igt@kms_pm_rpm@dpms-lpsp.html">PASS</a>, <a href=3D"https://inte=
l-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-8/igt@kms_pm_rpm@dpms-lp=
sp.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kern=
el/-/issues/15073">i915#15073</a>)</li>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_pm_rpm@dpms-lpsp.html">SKIP</a> (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1507=
3">i915#15073</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-t=
ip/IGTPW_16238/shard-rkl-3/igt@kms_pm_rpm@dpms-lpsp.html">SKIP</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@km=
s_pm_rpm@dpms-lpsp.html">PASS</a>) (<a href=3D"https://gitlab.freedesktop.o=
rg/drm/i915/kernel/-/issues/15073">i915#15073</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@dpms-non-lpsp:</p>
<ul>
<li>shard-dg1:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg1-14/igt@kms_pm_rpm@dpms-non-lpsp.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15073">i915#150=
73</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16=
238/shard-dg1-18/igt@kms_pm_rpm@dpms-non-lpsp.html">PASS</a>, <a href=3D"ht=
tps://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg1-14/igt@kms_pm_=
rpm@dpms-non-lpsp.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/15073">i915#15073</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@modeset-non-lpsp:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_pm_rpm@modeset-non-lpsp.html">SKIP</a> (<a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15073">i915#1=
5073</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-rkl-7/igt@kms_pm_rpm@modeset-non-lpsp.html">PASS</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@km=
s_pm_rpm@modeset-non-lpsp.html">SKIP</a>) (<a href=3D"https://gitlab.freede=
sktop.org/drm/i915/kernel/-/issues/15073">i915#15073</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@modeset-non-lpsp-stress:</p>
<ul>
<li>shard-tglu:         <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-tglu-10/igt@kms_pm_rpm@modeset-non-lpsp-stress.html">SKIP</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1776=
4">i915#17764</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-ti=
p/IGTPW_16238/shard-tglu-10/igt@kms_pm_rpm@modeset-non-lpsp-stress.html">SK=
IP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/=
15073">i915#15073</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_pm_rpm@system-suspend-idle:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-11/igt@kms_pm_rpm@system-suspend-idle.html">ABORT</a> (=
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17844">i=
915#17844</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/I=
GTPW_16238/shard-dg2-3/igt@kms_pm_rpm@system-suspend-idle.html">ABORT</a>, =
<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-5=
/igt@kms_pm_rpm@system-suspend-idle.html">INCOMPLETE</a>) (<a href=3D"https=
://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14419">i915#14419</a> / =
<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17844">i=
915#17844</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area.html"=
>SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issu=
es/11520">i915#11520</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree=
/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg=
-area.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ke=
rnel/-/issues/11520">i915#11520</a> / <a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/14544">i915#14544</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-5/igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-=
area.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/ker=
nel/-/issues/11520">i915#11520</a>) -&gt; (<a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_psr2_sf@fbc-psr2-primar=
y-plane-update-sf-dmg-area.html">SKIP</a>, <a href=3D"https://intel-gfx-ci.=
01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr2_sf@fbc-psr2-primar=
y-plane-update-sf-dmg-area.html">SKIP</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/11520">i915#11520</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a>) =
+7 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr2_sf@pr-cursor-plane-move-continuous-sf:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_psr2_sf@pr-cursor-plane-move-continuous-sf.ht=
ml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/11520">i915#11520</a> / <a href=3D"https://gitlab.freedesktop.org/drm=
/i915/kernel/-/issues/14544">i915#14544</a>) -&gt; <a href=3D"https://intel=
-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-4/igt@kms_psr2_sf@pr-curs=
or-plane-move-continuous-sf.html">SKIP</a> (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/11520">i915#11520</a>) +1 other test sk=
ip</li>
</ul>
</li>
<li>
<p>igt@kms_psr@fbc-psr2-dpms:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_psr@fbc-psr2-dpms.html">SKIP</a> (<a href=3D"=
https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072">i915#1072</a>=
 / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544=
">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/9732">i915#9732</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.o=
rg/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_psr@fbc-psr2-dpms.html">SKI=
P</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shar=
d-rkl-7/igt@kms_psr@fbc-psr2-dpms.html">SKIP</a>) (<a href=3D"https://gitla=
b.freedesktop.org/drm/i915/kernel/-/issues/1072">i915#1072</a> / <a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9732">i915#9732</a=
>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr@pr-sprite-plane-move:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@kms_psr@pr-sprite-plane-move.html">SKIP</a> (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072">i915#1=
072</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/9732">i915#9732</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/dr=
m-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr@pr-sprite-plane-move.html">SKIP</=
a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072=
">i915#1072</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel=
/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org=
/drm/i915/kernel/-/issues/9732">i915#9732</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_psr@psr-sprite-plane-onoff:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a> (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072">i915=
#1072</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/9732">i915#9732</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree=
/drm-tip/IGTPW_16238/shard-rkl-6/igt@kms_psr@psr-sprite-plane-onoff.html">S=
KIP</a>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/sh=
ard-rkl-3/igt@kms_psr@psr-sprite-plane-onoff.html">SKIP</a>) (<a href=3D"ht=
tps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072">i915#1072</a> /=
 <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">=
i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/=
-/issues/9732">i915#9732</a>) +13 other tests ( 2 skip )</li>
</ul>
</li>
<li>
<p>igt@kms_psr@psr2-cursor-plane-move:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_psr@psr2-cursor-plane-move.html">SKIP</a> (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072">i915=
#1072</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/iss=
ues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i=
915/kernel/-/issues/9732">i915#9732</a>) -&gt; <a href=3D"https://intel-gfx=
-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-8/igt@kms_psr@psr2-cursor-pla=
ne-move.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/=
kernel/-/issues/1072">i915#1072</a> / <a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/9732">i915#9732</a>) +1 other test skip</li>
</ul>
</li>
<li>
<p>igt@kms_psr_stress_test@flip-primary-invalidate-overlay:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_psr_stress_test@flip-primary-invalidate-overl=
ay.html">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kerne=
l/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesktop.or=
g/drm/i915/kernel/-/issues/15949">i915#15949</a>) -&gt; (<a href=3D"https:/=
/intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-2/igt@kms_psr_stres=
s_test@flip-primary-invalidate-overlay.html">SKIP</a>, <a href=3D"https://i=
ntel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_psr_stress_=
test@flip-primary-invalidate-overlay.html">SKIP</a>) (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/15949">i915#15949</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@bad-tiling:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-11/igt@kms_rotation_crc@bad-tiling.html">SKIP</a> (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15867">i915#=
15867</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_=
16238/shard-dg2-7/igt@kms_rotation_crc@bad-tiling.html">SKIP</a> (<a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12755">i915#127=
55</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/15867">i915#15867</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270:</p>
<ul>
<li>shard-dg2:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-dg2-4/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-270.h=
tml">SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/=
issues/12755">i915#12755</a> / <a href=3D"https://gitlab.freedesktop.org/dr=
m/i915/kernel/-/issues/15867">i915#15867</a> / <a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/5190">i915#5190</a>) -&gt; <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-dg2-11/igt@k=
ms_rotation_crc@primary-yf-tiled-reflect-x-270.html">SKIP</a> (<a href=3D"h=
ttps://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15867">i915#15867</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5190=
">i915#5190</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_vrr@flip-dpms:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-7/igt@kms_vrr@flip-dpms.html">SKIP</a> (<a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15243">i915#15243</a> /=
 <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i=
915#3555</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IG=
TPW_16238/shard-rkl-6/igt@kms_vrr@flip-dpms.html">SKIP</a>, <a href=3D"http=
s://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@kms_vrr@fl=
ip-dpms.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop.org/drm/i915=
/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gitlab.freedesk=
top.org/drm/i915/kernel/-/issues/15243">i915#15243</a> / <a href=3D"https:/=
/gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_vrr@negative-basic:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-3/igt@kms_vrr@negative-basic.html">SKIP</a> (<a href=3D=
"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a=
> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9906=
">i915#9906</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGTPW_16238/shard-rkl-7/igt@kms_vrr@negative-basic.html">SKIP</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-6/igt@km=
s_vrr@negative-basic.html">SKIP</a>) (<a href=3D"https://gitlab.freedesktop=
.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/3555">i915#3555</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9906">i915#9906=
</a>)</li>
</ul>
</li>
<li>
<p>igt@kms_vrr@seamless-rr-switch-vrr:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@kms_vrr@seamless-rr-switch-vrr.html">SKIP</a> (<a=
 href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i91=
5#14544</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/i=
ssues/9906">i915#9906</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tre=
e/drm-tip/IGTPW_16238/shard-rkl-5/igt@kms_vrr@seamless-rr-switch-vrr.html">=
SKIP</a> (<a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/9906">i915#9906</a>)</li>
</ul>
</li>
<li>
<p>igt@perf@mi-rpc:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-6/igt@perf@mi-rpc.html">SKIP</a> (<a href=3D"https://gi=
tlab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a hr=
ef=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2434">i915#24=
34</a>) -&gt; <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_162=
38/shard-rkl-4/igt@perf@mi-rpc.html">SKIP</a> (<a href=3D"https://gitlab.fr=
eedesktop.org/drm/i915/kernel/-/issues/2434">i915#2434</a>)</li>
</ul>
</li>
<li>
<p>igt@prime_udl@share-import-addfb:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-4/igt@prime_udl@share-import-addfb.html">SKIP</a> (<a h=
ref=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16420">i915#=
16420</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW=
_16238/shard-rkl-6/igt@prime_udl@share-import-addfb.html">SKIP</a>, <a href=
=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rkl-3/igt@pr=
ime_udl@share-import-addfb.html">SKIP</a>) (<a href=3D"https://gitlab.freed=
esktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=3D"http=
s://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16420">i915#16420</a>)<=
/li>
</ul>
</li>
<li>
<p>igt@prime_vgem@fence-flip-hang:</p>
<ul>
<li>shard-rkl:          <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip=
/IGT_9211/shard-rkl-2/igt@prime_vgem@fence-flip-hang.html">SKIP</a> (<a hre=
f=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17448">i915#17=
448</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issue=
s/3708">i915#3708</a>) -&gt; (<a href=3D"https://intel-gfx-ci.01.org/tree/d=
rm-tip/IGTPW_16238/shard-rkl-7/igt@prime_vgem@fence-flip-hang.html">SKIP</a=
>, <a href=3D"https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16238/shard-rk=
l-6/igt@prime_vgem@fence-flip-hang.html">SKIP</a>) (<a href=3D"https://gitl=
ab.freedesktop.org/drm/i915/kernel/-/issues/14544">i915#14544</a> / <a href=
=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17448">i915#174=
48</a> / <a href=3D"https://gitlab.freedesktop.org/drm/i915/kernel/-/issues=
/3708">i915#3708</a>)</li>
</ul>
</li>
</ul>
<p>{name}: This element is suppressed. This means it is ignored when comput=
ing<br />
          the status of the difference (SUCCESS, WARNING, or FAILURE).</p>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9211 -&gt; IGTPW_16238</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19627: e6fdf86e5b6ee6e33eaa2872df4b64d3ee991138 @ git://anongit.fr=
eedesktop.org/gfx-ci/linux<br />
  IGTPW_16238: 16238<br />
  IGT_9211: 9211</p>

</body>
</html>

--===============2086904181041015822==--
