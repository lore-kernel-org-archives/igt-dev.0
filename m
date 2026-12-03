Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13856606A330
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 18:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=driNOE9p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C30E910E9F1;
	Thu,  3 Dec 2026 18:05:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3830E10EA28
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 18:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796321067; x=1827857067;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=Kl0ziAWa23BVe8nhgHHzB9oa5CGfturhlytNneKbXMo=;
 b=driNOE9p9pbZvyp/oRuWDTKesnKYr8ZRgkoQ6dkGM67SEdyNr73dCQo5
 /KpXNVyk5bP7n30akpyw5tz1c6I22G8XbGuyIneC9Vjq2tDn4HwiEi8rU
 4+jHzjV+MJlBT2xqM3b3MgC5oxPLGREZ0051sbM0rpAuIuP700IwrB1hk
 wDBk0kuVPESYPUcFQNub+doHakh2ge9b5SeUzQB+1Z6cKLqWcSfxPSSma
 TleFne/XURxc5RFqau5Fw2K20CPcMG9awbdfuVoN6VAZavBnPR4C4S16s
 xmDdKm+5ZJ6RQujaRMM1YJ8Y5xLTQUbFHE4rLXzrkHQ8wWCn5F6E7RzJY A==;
X-CSE-ConnectionGUID: x23Zo6kdQK2Zbv09XiDR0w==
X-CSE-MsgGUID: LzAj/PAzSvuY87dFmbfBGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5632"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5632"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:04:26 -0800
X-CSE-ConnectionGUID: 7Gu3niChQmONeGTpFlIdxA==
X-CSE-MsgGUID: x09yzXGqS5OoRAXOgRn+Lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15633791"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:04:23 -0800
Date: Thu, 3 Dec 2026 19:04:07 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Jakub Kolakowski <jakub1.kolakowski@intel.com>
Cc: igt-dev@lists.freedesktop.org, Ramadevi Gandi <ramadevi.gandi@intel.com>,
 Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>, 
 Adam Miszczak <adam.miszczak@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, 
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: Re: [i-g-t v3] tests/intel-ci: Update VF and VM blocklists
Message-ID: <qnnoq3ui75tqwl45dsufe27opboq2q3w2dufxzz4pa3n744met@6asg5cufkht3>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Jakub Kolakowski <jakub1.kolakowski@intel.com>, igt-dev@lists.freedesktop.org, 
 Ramadevi Gandi <ramadevi.gandi@intel.com>,
 Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>, 
 Adam Miszczak <adam.miszczak@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, 
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
References: <20261203165759.1289743-1-jakub1.kolakowski@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203165759.1289743-1-jakub1.kolakowski@intel.com>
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

Hi Jakub,
On 2026-12-03 at 16:57:59 +0000, Jakub Kolakowski wrote:
> Add tests related to survivability mode and HWMON. Also add selected
> xe_pmu tests.
> 
> v2: update patch to be able to apply it on top of new changes
> v3: add xe_pmt (Kamil)
> 
> Cc: Ramadevi Gandi <ramadevi.gandi@intel.com>
> Cc: Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Signed-off-by: Jakub Kolakowski <jakub1.kolakowski@intel.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  tests/intel-ci/xe.sriov-vf.blocklist.txt | 16 +++++++++++++++-
>  tests/intel-ci/xe.sriov-vm.blocklist.txt | 16 +++++++++++++++-
>  2 files changed, 30 insertions(+), 2 deletions(-)
> 
> diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
> index ea0f478f4..a1d4b4e7c 100644
> --- a/tests/intel-ci/xe.sriov-vf.blocklist.txt
> +++ b/tests/intel-ci/xe.sriov-vf.blocklist.txt
> @@ -10,7 +10,8 @@ igt@xe_module_load@.*
>  #
>  igt@sriov_basic.*
>  igt@xe_eudebug_sriov.*
> -igt@xe_pmu@.*fn-engine-activity.*
> +igt@xe_pmu@.*engine-activity-.*
> +igt@xe_pmu@gt-c6-idle
>  igt@xe_sriov.*
>  #
>  # display related tests
> @@ -58,6 +59,15 @@ igt@xe_pmu@gt-frequency
>  #
>  igt@xe_query@.*cs-cycles
>  #
> +# survivability mode is not supported in VF.
> +#
> +igt@xe_configfs@survivability-mode
> +igt@xe_survivability@.*
> +#
> +# HWMON is not supported inside VF.
> +#
> +igt@intel_hwmon@hwmon-(read|write)
> +#
>  # Tests that need to be executed in VM instead.
>  #
>  igt@xe_live_ktest.*
> @@ -70,3 +80,7 @@ igt@xe_wedged@wedged-mode-toggle
>  # On VF HW PAT may not be readable
>  #
>  igt@xe_pat@pat-sw-hw.*
> +#
> +# VF does not expose intel_vsec crashlog and telemetry in sysfs
> +#
> +igt@xe_pmt@.*
> diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
> index 09b3540aa..788adf5c6 100644
> --- a/tests/intel-ci/xe.sriov-vm.blocklist.txt
> +++ b/tests/intel-ci/xe.sriov-vm.blocklist.txt
> @@ -11,7 +11,8 @@ igt@xe_ccs@suspend-resume
>  #
>  igt@sriov_basic.*
>  igt@xe_eudebug_sriov.*
> -igt@xe_pmu@.*fn-engine-activity.*
> +igt@xe_pmu@.*engine-activity-.*
> +igt@xe_pmu@gt-c6-idle
>  igt@xe_sriov.*
>  #
>  # display related tests
> @@ -59,6 +60,15 @@ igt@xe_pmu@gt-frequency
>  #
>  igt@xe_query@.*cs-cycles
>  #
> +# survivability mode is not supported in VF.
> +#
> +igt@xe_configfs@survivability-mode
> +igt@xe_survivability@.*
> +#
> +# HWMON is not supported inside VF.
> +#
> +igt@intel_hwmon@hwmon-(read|write)
> +#
>  # driver rejects attempts to set wedged_mode=2 on a VF
>  #
>  igt@xe_wedged@wedged-at-any-timeout
> @@ -67,3 +77,7 @@ igt@xe_wedged@wedged-mode-toggle
>  # On VF HW PAT may not be readable
>  #
>  igt@xe_pat@pat-sw-hw.*
> +#
> +# VF does not expose intel_vsec crashlog and telemetry in sysfs
> +#
> +igt@xe_pmt@.*
> -- 
> 2.34.1
> 
