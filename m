Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DED606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 11:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nKhzpKwv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97B2010E04B;
	Thu,  3 Dec 2026 11:52:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 784DC10E04B
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 11:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796298658; x=1827834658;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=fUmtCMzTUs3GZIXBfRczaDHQ11WoMCa8iC46wOz85gc=;
 b=nKhzpKwvfRc0lYH+w6bevNPOfqTScrmsu0DyxoAG+KEc/uIZKNI4WGgY
 XGHtBNi/SjT+AWfTnzOl1LkXqAwr6qhVi+8fl/umdp0z3P82G2YuahMDj
 Z7K6QHYNqNtgljT7SydsWPJmzgdBIIrzVe5SA/V62bCAh1YC2jr/pW4BU
 vmMhf4k+T0HBibn3gXt3Ts4a8epgOZuajflt38bttpZxEz7v71Gx4SmFm
 LLWIcQmviQULeQ90H+AL/qcFOFrhjTrMkyT4PlFIzMFE31GaVQ1uHOhAs
 j9mdKlgZefV+mnZ28gkRUoetTiWSvfc6Q1TMQB3IFsTrK+lRbZrEb0ddU Q==;
X-CSE-ConnectionGUID: pwgLEo/HTd2uAydR9llQhA==
X-CSE-MsgGUID: hSBeMBsTQrec0+lXaTbOZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5116818"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5116818"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 03:50:53 -0800
X-CSE-ConnectionGUID: GvzFjSyFQJiL6QhUkhZl2g==
X-CSE-MsgGUID: vX9hHK9+SOyjWJbEjg+2Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13659493"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 03:50:52 -0800
Date: Thu, 3 Dec 2026 12:50:31 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Jakub Kolakowski <jakub1.kolakowski@intel.com>
Cc: igt-dev@lists.freedesktop.org, Ramadevi Gandi <ramadevi.gandi@intel.com>,
 Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>, 
 Adam Miszczak <adam.miszczak@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, 
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: Re: [i-g-t v2] tests/intel-ci: Update VF and VM blocklists
Message-ID: <gtlbrgpcwmrvvh5urh34ecv7nlmtdw4lfiahyib62l4syg6qia@22t75lsr3teg>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Jakub Kolakowski <jakub1.kolakowski@intel.com>, igt-dev@lists.freedesktop.org, 
 Ramadevi Gandi <ramadevi.gandi@intel.com>,
 Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>, 
 Adam Miszczak <adam.miszczak@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, 
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
References: <20261202182457.2162202-1-jakub1.kolakowski@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261202182457.2162202-1-jakub1.kolakowski@intel.com>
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
On 2026-12-02 at 18:24:57 +0000, Jakub Kolakowski wrote:
> Add tests related to survivability mode and HWMON. Also add selected
> xe_pmu tests.

imho block also recent xe_pmt test.

Regards,
Kamil

> 
> v2: update patch to be able to apply it on top of new changes
> 
> Cc: Ramadevi Gandi <ramadevi.gandi@intel.com>
> Cc: Srinivasula Reddy Pondugula <p.srinivasula.reddy@intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Signed-off-by: Jakub Kolakowski <jakub1.kolakowski@intel.com>
> ---
>  tests/intel-ci/xe.sriov-vf.blocklist.txt | 12 +++++++++++-
>  tests/intel-ci/xe.sriov-vm.blocklist.txt | 12 +++++++++++-
>  2 files changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/tests/intel-ci/xe.sriov-vf.blocklist.txt b/tests/intel-ci/xe.sriov-vf.blocklist.txt
> index ea0f478f4..38a279d2f 100644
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
> diff --git a/tests/intel-ci/xe.sriov-vm.blocklist.txt b/tests/intel-ci/xe.sriov-vm.blocklist.txt
> index 09b3540aa..4eac304f7 100644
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
> -- 
> 2.43.0
> 
