Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC7A606A335
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gySlRFCZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 201E1112AB5;
	Thu, 10 Dec 2026 13:35:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1172A10FC66;
 Thu, 10 Dec 2026 13:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796909690; x=1828445690;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=XWvjElgVEAlYEjeWXn8MtMbM36EG7MVKUKBdeLYveJs=;
 b=gySlRFCZkAkSJjrmlG1t9L6ZLiNaWFpVGZ7ldB9Q5hNoWsutivKZLW5T
 7pj8FeMiTwtaSeRlyvP6BuSk8qbIRPin+emQtpZRk0Pa90hJRmFOduI1V
 QDS3k/ppuvIym3F1kgwuFmRw8BddpwDdf9VqFO6R3DHAt0lYUY5s1cntO
 vHBFlv0ErWzag3sz2ORcEKGI0y2H+Y6ZgYZCeZah8OW1TYz3Ls5bFcU3o
 mKx7pZ596DqVbppgeQn7HGFX2FWXn65mRYWATmYgXwjAIKIWkb2Qux4/h
 wMvLtu4ZxBD4I6n22aD91eatAddYdQl2CxjowyRrt/0f2TyjZXakVzq06 A==;
X-CSE-ConnectionGUID: 6hRGQ0SUSKaGNN6GO7W+TQ==
X-CSE-MsgGUID: YmS83+PLRDC9hnQIkCghzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5911614"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5911614"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:34:49 -0800
X-CSE-ConnectionGUID: +Jwjn126RcGtLqE7mFuoVA==
X-CSE-MsgGUID: X7GlbmaXT9GgRFH0HJMwmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16112074"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:34:48 -0800
Date: Thu, 10 Dec 2026 14:34:46 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>, I915-ci-infra@lists.freedesktop.org
Subject: Re: =?utf-8?Q?=E2=9C=97_Xe=2ECI=2EFULL=3A_failure_for_tests=2Fkms?=
 =?utf-8?Q?=5Fexplicit=5Ffence=3A?= Call igt_require_pipe_crc() in fixture
Message-ID: <wucha5not2xrjfeawarrrsm6rz3bg6rcj4pmghy7rv4hesxuol@rskoaywlu54o>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org, Mark Yacoub <markyacoub@google.com>, 
 I915-ci-infra@lists.freedesktop.org
References: <20261208195346.960055-1-markyacoub@google.com>
 <179688482814.6071.1975051974960105711@a7b790ad6564>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179688482814.6071.1975051974960105711@a7b790ad6564>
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi igt-dev,
On 2026-12-10 at 06:40:28 -0000, Patchwork wrote:
> == Series Details ==
> 
> Series: tests/kms_explicit_fence: Call igt_require_pipe_crc() in fixture
> URL   : https://patchwork.freedesktop.org/series/180907/
> State : failure
> 
> == Summary ==
> 
> CI Bug Log - changes from XEIGT_9232_FULL -> XEIGTPW_16286_FULL
> ====================================================
> 
> Summary
> -------
> 
>   **FAILURE**
> 
>   Serious unknown changes coming with XEIGTPW_16286_FULL absolutely need to be
>   verified manually.
>   
>   If you think the reported changes have nothing to do with the changes
>   introduced in XEIGTPW_16286_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in CI.
> 
>   
> 
> Participating hosts (3 -> 3)
> ------------------------------
> 
>   No changes in participating hosts
> 
> Possible new issues
> -------------------
> 
>   Here are the unknown changes that may have been introduced in XEIGTPW_16286_FULL:
> 
> ### IGT changes ###
> 
> #### Possible regressions ####
> 
>   * igt@xe_exec_reset@gt-stress-reset-memory-pressure:
>     - shard-bmg:          [PASS][1] -> [ABORT][2] +3 other tests abort
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9232/shard-bmg-9/igt@xe_exec_reset@gt-stress-reset-memory-pressure.html
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16286/shard-bmg-10/igt@xe_exec_reset@gt-stress-reset-memory-pressure.html
> 
>   * igt@xe_oa@syncs-ufence-wait@oag-0:
>     - shard-bmg:          NOTRUN -> [ABORT][3] +12 other tests abort
>    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16286/shard-bmg-9/igt@xe_oa@syncs-ufence-wait@oag-0.html
> 
>   
> #### Warnings ####
> 
>   * igt@kms_bw@linear-tiling-4-displays-target-2560x1440p:
>     - shard-bmg:          [SKIP][4] ([Intel XE#367]) -> [ABORT][5]
>    [4]: https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9232/shard-bmg-7/igt@kms_bw@linear-tiling-4-displays-target-2560x1440p.html
>    [5]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16286/shard-bmg-9/igt@kms_bw@linear-tiling-4-displays-target-2560x1440p.html
> 
>   * igt@xe_sriov_scheduling@equal-throughput-low-priority:
>     - shard-bmg:          [ABORT][6] ([Intel XE#9927]) -> [ABORT][7] +2 other tests abort
>    [6]: https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9232/shard-bmg-3/igt@xe_sriov_scheduling@equal-throughput-low-priority.html
>    [7]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16286/shard-bmg-9/igt@xe_sriov_scheduling@equal-throughput-low-priority.html
> 

Unrelated.

Regards,
Kamil

>   
> Known issues
> ------------
> 
>   Here are the changes found in XEIGTPW_16286_FULL that come from known issues:
> 
> ### IGT changes ###
> 
> #### Issues hit ####
> 
>   * igt@kms_big_fb@4-tiled-64bpp-rotate-90:
>     - shard-bmg:          NOTRUN -> [SKIP][8] ([Intel XE#2327]) +8 other tests skip
>    [8]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16286/shard-bmg-9/igt@kms_big_fb@4-tiled-64bpp-rotate-90.html
> 
>   * igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip:
>     - shard-lnl:          NOTRUN -> [SKIP][9] ([Intel XE#1407])
>    [9]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16286/shard-lnl-4/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip.html
> 
...cut...
