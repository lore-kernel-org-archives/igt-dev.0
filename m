Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3007C606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 16:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SY+qCXzv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7FC21129CB;
	Thu,  3 Dec 2026 16:21:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C21D10E781
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 16:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796314804; x=1827850804;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=drxZIxsAUTAM2/NSgFmfe+fRx0AkYfo4j0VwyDLx5rY=;
 b=SY+qCXzvBS85Ea7oYoz031IMZ2SLARtV8zlb2MT33B+5rlXybJR38vte
 CR9v8yE23OGIvecMLr21eroBy8SWg5KF46gCiW8eKtHAtBlnw4Lgm9xxy
 8bNBYBHIa5c2P4O6IUrVEVBd2uvoQguinBgBmwjikWYZezyBSnoS9824f
 1uFQ+/H4e1pUvgcHQRZb4W1foB2Q1PLfrUv1ZklP/8iZ7VcMId4BqvvCA
 s4gAQDMWLnb2RTXZ6PGsTyjC23NzbE0A6usKI6RrwM9r91SRMWxWIghkj
 eaQ+7z/jY+IQ4MxUKyNm+B+RYVGbRGMhk9TIzH/+YkVe1hnaYq8wWFyec Q==;
X-CSE-ConnectionGUID: 3obo/acDS12OGVUgh7sW2g==
X-CSE-MsgGUID: nUdHgVbYSnStdOFd12XGDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5179131"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5179131"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 08:20:04 -0800
X-CSE-ConnectionGUID: wdQapmGBQNyq/G3yiRWcFA==
X-CSE-MsgGUID: kObesxPmSWSiaCbqGLP6Mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13771656"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 08:20:02 -0800
Date: Thu, 3 Dec 2026 17:19:59 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Cc: igt-dev@lists.freedesktop.org, anshuman.gupta@intel.com, 
 sk.anirban@intel.com
Subject: Re: [PATCH] tests/intel/xe_err_injection: Ignore correctable error
 messages in dmesg
Message-ID: <pncbq7n5opgll7pdieux7r6puhg5rzoy6anu2dmhtfciwjnyub@sdbc4waxgjzf>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 igt-dev@lists.freedesktop.org, anshuman.gupta@intel.com, 
 sk.anirban@intel.com
References: <20261203134024.2439400-1-ravi.kishore.koppuravuri@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203134024.2439400-1-ravi.kishore.koppuravuri@intel.com>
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

Hi Ravi,
On 2026-12-03 at 19:10:24 +0530, Ravi Kishore Koppuravuri wrote:
> The correctable error injection subtests deliberately trigger errors
> that the driver logs at error level with SIGID=203, e.g.:
> 
>   [drm] *ERROR* SIGID=203 CORRECTED (010200180000000100000000)
>   [Hardware Error]: CORE_COMPUTE: error detected
> 
> Emit an ignore-dmesg regex matching these messages so igt_runner does
> not treat the expected logs as failures. Use a dedicated helper rather
> than the AER one, as no AER recovery is involved here.
> 
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  tests/intel/xe_err_injection.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index 74ae9b243..78974ee3c 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -286,6 +286,12 @@ static void ignore_aer_in_dmesg(void)
>  	igt_emit_ignore_dmesg_regex(aer_msg);
>  }
>  
> +/* Dmesg regex to inform igt_runner not to treat the expected correctable error messages as failures */
> +static void ignore_corr_err_in_dmesg(void)
> +{
> +	igt_emit_ignore_dmesg_regex("SIGID=203 CORRECTED");
> +}
> +
>  static bool uncorr_error_recovered;
>  
>  /**
> @@ -470,6 +476,8 @@ static void test_inject_core_compute_corr_error(struct xe_mmio *mmio, int fd,
>  		}
>  	}
>  
> +	ignore_corr_err_in_dmesg();
> +
>  	for (uint32_t i = 0; i < ntimes; i++) {
>  		igt_debug("****** Injection iteration: %u ***********\n", i + 1);
>  		inject_core_compute_corr_error(mmio, fd);
> -- 
> 2.34.1
> 
