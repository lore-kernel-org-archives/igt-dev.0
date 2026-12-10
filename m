Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27E4606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KPM96M/i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87BDD10E0EF;
	Thu, 10 Dec 2026 13:17:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 360E0112AA9
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 13:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796908601; x=1828444601;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=g3WNaoPgR2N8umy8gcZULQ3E0kMutrVWjYJ01VVzKZk=;
 b=KPM96M/iV6SG6yek8mCBbQ+3dSU3U8uHvsebTnsIkPXsymswkdT5I2s2
 MTb+HKqrpUa5gqpxExi75o1JxzFJmCaeOBn6H2Vk60QTLviWVR0wR2kSw
 NBLvqHejix+42px8h30T/KjyRnmA5KseRpSJB+wJcjOx4Dai0X8xiNjcQ
 sOFNcOBKcN0VYHnRek7ODGi1D5EqQK4wGjNmwQVOIH7bIaesZYjf73I3P
 D76h8bOpt/kmvdBMbgzrZ4IkOCPIuTJcv84qzeShIEB5gTnyfrrsrf6bG
 K8TJhAC1rFGCbUe/sK6HRQ05SnNJtHUjf/AaTU6GFJro+L9GOvHCBHG0M g==;
X-CSE-ConnectionGUID: mO+g/0TySKWTKcngdsgbHg==
X-CSE-MsgGUID: VUOnOfC3T0iGb64e5f2yTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5823818"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5823818"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:16:40 -0800
X-CSE-ConnectionGUID: a/6ExKd6S+myToO1yjDxdw==
X-CSE-MsgGUID: IE8GmybQSYSJIN0Afmboyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17228945"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:16:39 -0800
Date: Thu, 10 Dec 2026 14:16:22 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, gildekel@google.com, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t] tests/kms_properties: Pass tests[i].atomic instead
 of tests->atomic
Message-ID: <6etf65g2erblzhju7u4mzaug7reergitjhi2wpwcq6im6myfyf@2juirdyinkyh>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org,
 gildekel@google.com, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>
References: <20261208195503.975381-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208195503.975381-1-markyacoub@google.com>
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

Hi Mark,
On 2026-12-08 at 14:55:03 -0500, Mark Yacoub wrote:
> The dynamic subtest loop in igt_main() indexes tests[i] for the subtest
> name, description, and callback, but checks and passes tests->atomic
> instead of tests[i].atomic. Because tests[0].atomic is false, every
> *-properties-atomic subtest has been running the legacy
> drmModeObjectSetProperty() path instead of atomic commits, and the
> atomic capability check never ran.
> 
> Use tests[i].atomic in both places, and guard atomic subtests with
> igt_require(display.is_atomic) so non-atomic drivers report a clear
> skip reason instead of exiting with no dynamic subtests executed.
> 
> Fixes: 732f3aaf49c9 ("tests/kms_properties: Create dynamic subtests")
> Signed-off-by: Mark Yacoub <markyacoub@google.com>

Applied, thank you all!
+cc Swati and Karthik


Regards,
Kamil

> ---
>  tests/kms_properties.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/tests/kms_properties.c b/tests/kms_properties.c
> index 1458f43eb..843fe7b29 100644
> --- a/tests/kms_properties.c
> +++ b/tests/kms_properties.c
> @@ -1023,10 +1023,10 @@ int igt_main()
>  	for (i = 0; i < ARRAY_SIZE(tests); i++) {
>  		igt_describe_f("%s\n", tests[i].desc);
>  		igt_subtest_with_dynamic_f("%s", tests[i].name) {
> -			if (tests->atomic && !display.is_atomic)
> -				continue;
> +			if (tests[i].atomic)
> +				igt_require(display.is_atomic);
>  
> -			tests[i].func(&display, tests->atomic);
> +			tests[i].func(&display, tests[i].atomic);
>  		}
>  	}
>  
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
