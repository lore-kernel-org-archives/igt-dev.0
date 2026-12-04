Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB169606A335
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 11:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d4KqRbz5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92505112F29;
	Fri,  4 Dec 2026 11:50:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A927F10E745
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 11:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796384955; x=1827920955;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=Lt/dH08eBJnoPOCibGDqf8li97aGJTYF1GV8pRRy1bg=;
 b=d4KqRbz5DWTu/emafTm6/6rDkGaTtRkAYUNaCwyxWDYUbk1lbFDLI2D7
 CsH++pnLf1eMKVfr0rUBEtpmpshoUxikrDUILtKpSQs5i2luGovCeET8w
 S6FTb8K94jwKFGq46Qr94GaO6einRetHmtQqq5uONW+cs6MtLprWzovuT
 xpZWqvjM7FqvE/Ffkkwt78tPIKTUwW+/DyJriQyv7KCe55Kn4QbLDxB2O
 BI1bp1v4IJoAXzSJBLlFoaLFXTjC49h67owwpVh9BkbUMFyVOAUCCClJY
 lPBeA95UvA37nRDU7EXVkF3rhSA43vnChGc+qDjBy7IGESjeh3nopYW+C g==;
X-CSE-ConnectionGUID: OkgudaAITw2I/2Z/ly3xjw==
X-CSE-MsgGUID: WpBb++/eSbeASGQPLXGHkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5469987"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5469987"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:49:14 -0800
X-CSE-ConnectionGUID: rXPQOJJhRDe3PWX/2+SfcQ==
X-CSE-MsgGUID: dILaV8EuTru9kOvNffFEaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14351067"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:49:13 -0800
Date: Fri, 4 Dec 2026 12:49:09 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Roy <rongh7426@gmail.com>
Cc: igt-dev@lists.freedesktop.org, Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t] tests/kms_lease: Drain late lease uevents before
 lease-uevent
Message-ID: <36xvoki6o4hdzp575cwvnq7bsz3wjrv2xodhygayewkbibl63p@znywvud2jn4t>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Roy <rongh7426@gmail.com>, igt-dev@lists.freedesktop.org, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>
References: <20261126030425.641533-1-rongh7426@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126030425.641533-1-rongh7426@gmail.com>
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roy,
On 2026-11-26 at 11:04:24 +0800, Roy wrote:
> lease-uevent flushes the uevent monitor and then asserts that creating
> a lease does not send a lease uevent. The monitor from
> igt_watch_uevents() listens for events after udevd has processed them,
> so a lease uevent from the previous subtest can still be on its way
> through udevd when the flush runs, and it then shows up as a lease
> change for the new lease.
> 
> This happens every time on a Raspberry Pi 5 (vc4) when
> implicit-plane-lease runs right before lease-uevent, as it does in a
> full kms_lease run. The kernel uevents from implicit-plane-lease closing
> its leases come 0.15 ms before lease-uevent starts, and udevd passes
> them on 1-3 ms later:
> 
>   Starting subtest: lease-uevent
>   (kms_lease) CRITICAL: Failed assertion: !igt_lease_change_detected(uevent_monitor, 1)
>   Subtest lease-uevent: FAIL
> 
> lease-uevent passes when it runs on its own, or with a 200 ms sleep
> before the flush.
> 
> Instead of flushing, consume events until no lease uevent arrives for a
> second. The subtest takes one second longer.
> 
> Tested on a Raspberry Pi 5 (Raspberry Pi OS kernel 6.18.39):
> - implicit-plane-lease followed by lease-uevent: 3/3 FAIL before,
>   5/5 pass after
> - full kms_lease run: 1 failure before, all 21 subtests pass after
> 
> This change and its description were written with the help of an AI
> coding assistant (Claude); the test runs above were done on real
> hardware.

Please move 'This change...' after '---' line.

> 
> Signed-off-by: Roy <rongh7426@gmail.com>

Please place here your full name and resend.
+cc Karthik and Swati



Regards,
Kamil

> ---
>  tests/kms_lease.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/kms_lease.c b/tests/kms_lease.c
> index 4e9a69d..8e2b821 100644
> --- a/tests/kms_lease.c
> +++ b/tests/kms_lease.c
> @@ -1215,7 +1215,13 @@ static void lease_uevent(data_t *data)
>  
>  	uevent_monitor = igt_watch_uevents();
>  
> -	igt_flush_uevents(uevent_monitor);
> +	/*
> +	 * The monitor sees events after udevd has processed them, so lease
> +	 * events from an earlier subtest can still arrive after a flush.
> +	 * Wait until no lease event comes in for a second.
> +	 */
> +	while (igt_lease_change_detected(uevent_monitor, 1))
> +		;
>  
>  	lease_fd = create_simple_lease(data->master.fd, data);
>  
> -- 
> 2.51.1.windows.1
> 
