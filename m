Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFF8606A33E
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 17:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q2QnCKAL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E28A10E7C0;
	Thu,  3 Dec 2026 17:10:33 +0000 (UTC)
X-Greylist: delayed 428 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 17:08:46 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89E3610E0FD
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 17:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796317727; x=1827853727;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=EGualpM5X22+TSvAKD23yyIKqPgFI3kI4Am/rC4QQE0=;
 b=Q2QnCKAL0+xn4/XgbCA4Vs2AWq5oRne0JaQMhY2pIB8LaMxAtoY2lC6I
 IqHasqPKKNFVJQT3/AXTS1ldhIFOvGSpx8/LJsTmvUKS0jbfRSb+dPQ82
 ZOqu5d65ARsOpE2qp3j/j4xhfYe6rXYQzRbJMFZxaZQn1S+G6qbIk0h/r
 SGqDF8v71DDtpBh0ZkzWXzxAg9D64J5ZjUnh1GQvG+ZNrkbxhrajB4PwJ
 9NmPfWrTVLwXu/9EJoKLEVqvua++7KByrIJVRSwEIFms03q5E57d9VTuq
 zMLgFXwXmrLLm/arfNa6SQuOZ62jmcK4d5AZMpeafS5kko4uOof5wG9OV g==;
X-CSE-ConnectionGUID: 63aJC0ICT7OEYXbCAhBsTw==
X-CSE-MsgGUID: apoiCgjMTjCsKuivM0eQFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="24521"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="24521"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:01:37 -0800
X-CSE-ConnectionGUID: SGtYBApuRQGZOtXcQeMYsw==
X-CSE-MsgGUID: Gq4VJ77rQiirNkPPj++gTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13775737"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:01:36 -0800
Date: Thu, 3 Dec 2026 18:01:32 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Zongyao Bai <zongyao.bai@intel.com>
Cc: igt-dev@lists.freedesktop.org, jia.yao@intel.com, shuicheng.lin@intel.com
Subject: Re: [PATCH 0/3] tests/intel/xe_pm_residency: Wait for a stable C6
 before measuring residency
Message-ID: <juhjkqg5h6gjodmacikjyc5hktzjbdwe6zhzh2hmiy4wgjlkfw@nsypz5xvplxk>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Zongyao Bai <zongyao.bai@intel.com>, igt-dev@lists.freedesktop.org,
 jia.yao@intel.com, shuicheng.lin@intel.com
References: <20261119005009.364632-1-zongyao.bai@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261119005009.364632-1-zongyao.bai@intel.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zongyao,
On 2026-11-18 at 16:50:06 -0800, Zongyao Bai wrote:
> Several CI runs of xe_pm_residency@idle-residency@gt0 fail with only
> ~82% residency (allowed: 90%).
> 
> The test waits only once for xe_gt_is_in_c6() and then starts the 3s
> measurement. That single sample can succeed on a transient visit to C6
> while the GT is still being woken up by deferred work of the previous
> test. Some asynchronous teardown (GuC deregistration, LRC/BO free, 
> GGTT node removal and the resulting TLB invalidations on both GTs) 
> may make GT out of C6 for ~0.8-1.4s after the test exits.
> 
> This series makes the C6 residency tests wait until the GT is really
> idle before measuring, as a robustness fix independent of the order in
> which tests are scheduled:
> 
>   1. add xe_gt_wait_c6_stable(): poll idle_status/idle_residency_ms every
>      10ms and require the GT to stay in gt-c6 for a minimum window
>      (with the residency counter advancing >= 95% of the window), with
>      a timeout;
>   2. use it in xe_pm_residency (idle-residency, gt-c6-freeze, and once
>      before the C6 power sample in toggle-gt-c6);
>   3. use it in xe_pmu@gt-c6-idle. 
> 
> The waits use 500ms / 5s. idle-residency-on-exec is intentionally not
> changed because a workload is running while it measures. A GT that never
> reaches stable C6 (e.g. forcewake held) still fails the test, after the
> timeout.
> 
> Testing on a BMG-G21 DUT, running xe_pat@pat-index-auto followed
> immediately by xe_pm_residency@idle-residency@gt0, 3 runs each:
> 
>   upstream master IGT:       3/3 fail, residency 67.8-78.5%
>   this series:               3/3 pass, residency ~100%, the stable wait
>                              took 1.37-1.68s
>   this series + intel_bb fix: 3/3 pass, wait ~0.5s (minimum window)

Applied, thanks!

Regards,
Kamil

> 
> Zongyao Bai (3):
>   lib/xe/xe_gt: Add xe_gt_wait_c6_stable()
>   tests/intel/xe_pm_residency: Wait for stable C6 before measuring
>   tests/intel/xe_pmu: Wait for stable C6 in gt-c6-idle
> 
>  lib/xe/xe_gt.c                | 90 +++++++++++++++++++++++++++++++++++
>  lib/xe/xe_gt.h                |  2 +
>  tests/intel/xe_pm_residency.c | 21 ++++++--
>  tests/intel/xe_pmu.c          |  4 +-
>  4 files changed, 112 insertions(+), 5 deletions(-)
> 
> -- 
> 2.43.0
> 
