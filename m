Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E7C606A33E
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 12:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zsy76pZt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A03F210E118;
	Tue,  8 Dec 2026 12:49:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3847810E600
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 12:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796734072; x=1828270072;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=NOGWp6wYNXfVBwNPJu6wI13VobisxlYGbzebPhwpyE4=;
 b=Zsy76pZtLCfOJcpS3h6LNVWi+btiFFOAVfC04wUsJWOVbdzMUWxx6PeU
 3RTVVcimCwJiIBBCHDjK055El366ksp6QFeQKIgHDp0lclW4No7qOK3Yv
 XGfVEG6+6KUuRzE7tLTuLAm8dGlsg8GIEliYlajanyM63/m4VtrIsZg/X
 XsEcmFRdKgy9LNPyqgIL2JuyX7d3kUdR4wzoX+y4VVSJsNgeljanZBGiQ
 4eHUMtSfDUabugBHKU+ByZPdWrQXDpCwDuDFkGY457Bm4ZMqouV6wRCHF
 c+wiLT5hjtyz8va2rUMmaW9/xLwui7HfyXENk+heh94OXTXIG5dlAR0oN A==;
X-CSE-ConnectionGUID: kBoazsOPS/+c1dbPZltKvA==
X-CSE-MsgGUID: 7qx7IKmVSP2MTyTZniLMBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="63005"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="63005"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:47:51 -0800
X-CSE-ConnectionGUID: c4OYJ2xjT8+V7qX0uy+9OQ==
X-CSE-MsgGUID: PpbEDCvjRqmVrbSXGT0sYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16698226"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:47:49 -0800
Date: Tue, 8 Dec 2026 13:47:47 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: shivtej.eknath.patil@intel.com
Cc: igt-dev@lists.freedesktop.org, kamil.konieczny@intel.com, 
 nishit.sharma@intel.com, smitha.balasubramanyam@intel.com,
 ramadevi.gandi@intel.com
Subject: Re: [PATCH v1] tests/intel-ci: block xe_vm@bind-array-enobufs
Message-ID: <4pqiyxax6ysbjx5fbxkq4l6hrnlt5zrvubigirw5wzjia5d4tx@vwrgmrsaj6bl>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 shivtej.eknath.patil@intel.com, igt-dev@lists.freedesktop.org,
 kamil.konieczny@intel.com, 
 nishit.sharma@intel.com, smitha.balasubramanyam@intel.com,
 ramadevi.gandi@intel.com
References: <20261204091141.466350-1-shivtej.eknath.patil@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204091141.466350-1-shivtej.eknath.patil@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shivtej,
On 2026-12-04 at 09:11:41 +0000, shivtej.eknath.patil@intel.com wrote:
> From: Shivtej Patil <shivtej.eknath.patil@intel.com>

small nit about subject, instead of

[PATCH v1] tests/intel-ci: block xe_vm@bind-array-enobufs

you can just use short prefix 'intel-ci:' like:

[PATCH v1] intel-ci: block xe_vm@bind-array-enobufs

> 
> The bind-array-enobufs subtest expects VM bind array submission
> to return -ENOBUFS under migration queue pressure.
> 
> Following the CPU-bind redesign and ULLS migration flow changes,
> migration jobs bypass the regular GuC submission path and the
> expected ENOBUFS behavior is no longer valid.
> 
> Add the subtest to CI blocklists for affected platforms.
> 
> Signed-off-by: Shivtej Patil <shivtej.eknath.patil@intel.com>
> ---
>  tests/intel-ci/xe.bmg.core.blocklist.txt | 6 ++++++
>  tests/intel-ci/xe.lnl.core.blocklist.txt | 6 ++++++
>  tests/intel-ci/xe.nvl.core.blocklist.txt | 6 ++++++
>  tests/intel-ci/xe.ptl.core.blocklist.txt | 6 ++++++
>  4 files changed, 24 insertions(+)
> 

Instead of blocking maybe just remove this subtest from xe_vm?
Or fix this subtest for new behaviour?

Regards,
Kamil

> diff --git a/tests/intel-ci/xe.bmg.core.blocklist.txt b/tests/intel-ci/xe.bmg.core.blocklist.txt
> index ea2b285a4..91eb57b76 100644
> --- a/tests/intel-ci/xe.bmg.core.blocklist.txt
> +++ b/tests/intel-ci/xe.bmg.core.blocklist.txt
> @@ -82,3 +82,9 @@ igt@xe_wedged@cold-reset-wedged
>  ##################################################################
>  igt@xe_err_injection@.*
>  ##################################################################
> +# Obsolete after CPU-bind and ULLS migration flow redesign
> +# Migration jobs bypass the regular GuC submission path and
> +# the expected ENOBUFS behavior is no longer valid
> +##################################################################
> +igt@xe_vm@bind-array-enobufs
> +##################################################################
> diff --git a/tests/intel-ci/xe.lnl.core.blocklist.txt b/tests/intel-ci/xe.lnl.core.blocklist.txt
> index 769cfe8d2..e46e8a2f4 100644
> --- a/tests/intel-ci/xe.lnl.core.blocklist.txt
> +++ b/tests/intel-ci/xe.lnl.core.blocklist.txt
> @@ -110,3 +110,9 @@ igt@xe_wedged@cold-reset-wedged
>  ##################################################################
>  igt@xe_err_injection@.*
>  ##################################################################
> +# Obsolete after CPU-bind and ULLS migration flow redesign
> +# Migration jobs bypass the regular GuC submission path and
> +# the expected ENOBUFS behavior is no longer valid
> +##################################################################
> +igt@xe_vm@bind-array-enobufs
> +##################################################################
> diff --git a/tests/intel-ci/xe.nvl.core.blocklist.txt b/tests/intel-ci/xe.nvl.core.blocklist.txt
> index 8ce0b09b5..68c8c7a23 100644
> --- a/tests/intel-ci/xe.nvl.core.blocklist.txt
> +++ b/tests/intel-ci/xe.nvl.core.blocklist.txt
> @@ -116,3 +116,9 @@ igt@xe_err_injection@.*
>  ##################################################################
>  igt@xe_vm@single-op-map-mirror-over-bound
>  ##################################################################
> +# Obsolete after CPU-bind and ULLS migration flow redesign
> +# Migration jobs bypass the regular GuC submission path and
> +# the expected ENOBUFS behavior is no longer valid
> +##################################################################
> +igt@xe_vm@bind-array-enobufs
> +##################################################################
> diff --git a/tests/intel-ci/xe.ptl.core.blocklist.txt b/tests/intel-ci/xe.ptl.core.blocklist.txt
> index 30978ad60..201006b00 100644
> --- a/tests/intel-ci/xe.ptl.core.blocklist.txt
> +++ b/tests/intel-ci/xe.ptl.core.blocklist.txt
> @@ -90,3 +90,9 @@ igt@xe_wedged@cold-reset-wedged
>  ##################################################################
>  igt@xe_err_injection@.*
>  ##################################################################
> +# Obsolete after CPU-bind and ULLS migration flow redesign
> +# Migration jobs bypass the regular GuC submission path and
> +# the expected ENOBUFS behavior is no longer valid
> +##################################################################
> +igt@xe_vm@bind-array-enobufs
> +##################################################################
> -- 
> 2.43.0
> 
