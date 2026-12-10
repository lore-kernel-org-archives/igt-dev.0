Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB13606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 18:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QCggB/6m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E6AC10ED70;
	Thu, 10 Dec 2026 18:28:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E94C10ED70
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 18:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796927223; x=1828463223;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=k1v89KV82lAsMrJO2a9hKI2SeKMRVmY8crsGBLTzuI4=;
 b=QCggB/6mD8DK0Hu0699kp5AB6uGmAbsITSv5ThgDxnHwdwz9/kNQQ+7r
 k9a5bmt1NbwGK8XerfOnDRwkXTqMDcEEMaHRnlVaXF/kmWO3dgnZJ/e8y
 5hvHSXUDGeI/xh4IAtDRvNi+99je7hSlhhezQvtIHbHdfXZlLk0/VRZYZ
 DkXtmWUmYAErpcDWr35dmXHI1cOZu/ffCmmuz+8AzBxjThnWHQSWaQJfM
 eiH1c6H8mCyO9dYvvxj5QW/CEsqqUO85FvMf7mjAUxgoQ/wYw2Dgyrlhq
 3KV2o1nRJL6ix367f00qrkynjrFh0HsdHgzs9ZWWJqx6E6NdTt7ExdCgn Q==;
X-CSE-ConnectionGUID: DrDOYFl2QZK5HiXNlP0KfA==
X-CSE-MsgGUID: Szavf0F1Ty2zLXfYeyauwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="395129"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="395129"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:27:03 -0800
X-CSE-ConnectionGUID: d8I+HcsrTQ2HRjXl3RZafg==
X-CSE-MsgGUID: c7zL2M8PQeGvz/qbF5gMwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16194606"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:27:00 -0800
Date: Thu, 10 Dec 2026 19:26:33 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Cc: igt-dev@lists.freedesktop.org, anshuman.gupta@intel.com, 
 sk.anirban@intel.com
Subject: Re: [PATCH] tests/intel/xe_err_injection: Ignore correctable error
 threshold crossed warning
Message-ID: <xcn2oydbuwvti7kwfqfvjmvmnr35qonlfdbpmhrasylhqgvpxb@whya2dpel3h5>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 igt-dev@lists.freedesktop.org, anshuman.gupta@intel.com, 
 sk.anirban@intel.com
References: <20261210121636.2514467-1-ravi.kishore.koppuravuri@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210121636.2514467-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,
On 2026-12-10 at 17:46:36 +0530, Ravi Kishore Koppuravuri wrote:
> Injecting correctable errors can cross the error counter threshold, and
> the driver then logs:
> 
>   [drm] [RAS]: counter threshold crossed, 1 new errors
> 
> This warning is expected, so add it to the dmesg ignore regex used for
> the correctable error subtests.
> 
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

>  tests/intel/xe_err_injection.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index 78974ee3c..eaf5db7aa 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -289,7 +289,9 @@ static void ignore_aer_in_dmesg(void)
>  /* Dmesg regex to inform igt_runner not to treat the expected correctable error messages as failures */
>  static void ignore_corr_err_in_dmesg(void)
>  {
> -	igt_emit_ignore_dmesg_regex("SIGID=203 CORRECTED");
> +	const char *corr_msg = "SIGID=203 CORRECTED"
> +			       "|counter threshold crossed";
> +	igt_emit_ignore_dmesg_regex(corr_msg);
>  }
>  
>  static bool uncorr_error_recovered;
> -- 
> 2.34.1
> 
