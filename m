Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C2B606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mo4VVhEx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5F5D112AB4;
	Thu, 10 Dec 2026 13:31:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 412AA112AB4;
 Thu, 10 Dec 2026 13:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796909431; x=1828445431;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=i5UN8YNii4hZkMXS90RI1z42D95nipRnX3f3/ityKRw=;
 b=Mo4VVhExCp3wEZIFhv5Y5Df+vjDNPojxD5iEHjJ/b8ZWojYhodz6fhMI
 BEE86BAXu7sXDMjQkveWUmytLc2D8PsyDED4BylXCQ29KXS3l7R3Fc96g
 1LieruDs8pQIWwydAYF8M439V+bvFz0GKIijhuaXqv9cT88XxnmncesrR
 bM8SHAcvOo9EIACk7yLy30sFkipvOyloVfO7UxfB0UNB3ZSXCTqwnQ1/S
 1+ggot1bz5JNTB0wvMO6B04dYbOwipndDm9OEOgtMr5iU856Twh1B0OGC
 FJ7kZCG14FPou7pS/MukjP9vXHfI52yE6/XV4rppZhtH2WingPZbpQz8Y w==;
X-CSE-ConnectionGUID: CZHbpeTmR8aepOFbGNJXbA==
X-CSE-MsgGUID: CEL3RF7ETXuShcJH+/ehLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6015604"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="6015604"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:30:30 -0800
X-CSE-ConnectionGUID: TeF6SUcgRa+acntd8xMneQ==
X-CSE-MsgGUID: mPD9ASK8S+SAl3LfrnoTtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15475664"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:24:44 -0800
Date: Thu, 10 Dec 2026 14:24:41 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>, I915-ci-infra@lists.freedesktop.org
Subject: Re: =?utf-8?Q?=E2=9C=97_Xe=2ECI=2EFULL=3A_failure_for_tests=2Fkms?=
 =?utf-8?Q?=5Fproperties=3A?= Pass tests[i].atomic instead of tests->atomic
Message-ID: <2ga73t2ywoqez2bmg65n36447rrbxz7jy6ks7jvpgstuimpj4m@x5ii7mvc6gsm>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org, Mark Yacoub <markyacoub@google.com>, 
 I915-ci-infra@lists.freedesktop.org
References: <20261208195503.975381-1-markyacoub@google.com>
 <179689532618.7246.4969680907558073492@a7b790ad6564>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179689532618.7246.4969680907558073492@a7b790ad6564>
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
On 2026-12-10 at 09:35:26 -0000, Patchwork wrote:
> == Series Details ==
> 
> Series: tests/kms_properties: Pass tests[i].atomic instead of tests->atomic
> URL   : https://patchwork.freedesktop.org/series/180909/
> State : failure
> 
> == Summary ==
> 
> CI Bug Log - changes from XEIGT_9232_FULL -> XEIGTPW_16287_FULL
> ====================================================
> 
> Summary
> -------
> 
>   **FAILURE**
> 
>   Serious unknown changes coming with XEIGTPW_16287_FULL absolutely need to be
>   verified manually.
>   
>   If you think the reported changes have nothing to do with the changes
>   introduced in XEIGTPW_16287_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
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
>   Here are the unknown changes that may have been introduced in XEIGTPW_16287_FULL:
> 
> ### IGT changes ###
> 
> #### Possible regressions ####
> 
>   * igt@xe_fault_injection@inject-fault-probe-function-xe_device_probe_early:
>     - shard-bmg:          [PASS][1] -> [ABORT][2] +7 other tests abort
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9232/shard-bmg-8/igt@xe_fault_injection@inject-fault-probe-function-xe_device_probe_early.html
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16287/shard-bmg-2/igt@xe_fault_injection@inject-fault-probe-function-xe_device_probe_early.html
> 
>   * igt@xe_sriov_auto_provisioning@resources-released-on-vfs-disabling@numvfs-random:
>     - shard-bmg:          NOTRUN -> [ABORT][3] +10 other tests abort
>    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16287/shard-bmg-7/igt@xe_sriov_auto_provisioning@resources-released-on-vfs-disabling@numvfs-random.html
> 
>   
> #### Warnings ####
> 
>   * igt@xe_pm@s3-d3cold-basic-exec:
>     - shard-bmg:          [SKIP][4] ([Intel XE#2284] / [Intel XE#7370]) -> [ABORT][5]
>    [4]: https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9232/shard-bmg-7/igt@xe_pm@s3-d3cold-basic-exec.html
>    [5]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16287/shard-bmg-8/igt@xe_pm@s3-d3cold-basic-exec.html
> 

Unrelated, 

Regards,
Kamil

>   
> Known issues
> ------------
> 
>   Here are the changes found in XEIGTPW_16287_FULL that come from known issues:
> 
> ### IGT changes ###
> 
> #### Issues hit ####
> 
>   * igt@intel_hwmon@hwmon-write:
>     - shard-bmg:          NOTRUN -> [FAIL][6] ([Intel XE#9904])
>    [6]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16287/shard-bmg-6/igt@intel_hwmon@hwmon-write.html
> 
...cut...
