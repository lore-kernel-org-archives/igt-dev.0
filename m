Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172AA606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 19:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WZ83NADc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4413112DEB;
	Thu, 10 Dec 2026 19:24:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC706112DF2
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 19:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796930632; x=1828466632;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=lTjrVMUuy0i38J92BIGc/oN2tw2MwckntIgreRTNgu0=;
 b=WZ83NADcnwG+3TR42wgun6+gNZvuv9FCF7WUSkA4du6yL7i0vEMYWQfg
 f5iUcUAT8n2aVe4+FOpDVFfdwKSuq1EzkSWUInrZjy0hHR3A+p3hZ2DrW
 /aaV31Ez7iF1mFTubF4NXejZyyZp+VUOqaKN0bl61G7oJAhbZicr+7C4K
 nqDOBJl7o95DPCR+gvQTqVAQSUDSwCjMA5ii1pdwQ9AqdDV6LafPQEVfC
 HNvHzzIxhW/+hsSXFLph3SEsRt+6mSGU33LdG4lSY64yK6uVVwb0nPcOe
 jUJO+sEnt3c+MspOhPkGBg7RBI6ZtvBoifbZcwHV92O19fYP7lZzc4+U+ g==;
X-CSE-ConnectionGUID: kj20I1WqRTmfoVzFZf8AWA==
X-CSE-MsgGUID: aaevBN/+RKuANTbLTRvnIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5791461"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5791461"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:22:39 -0800
X-CSE-ConnectionGUID: /ya2bHsEQvW11HW/jpRlqQ==
X-CSE-MsgGUID: zHULy9LuSL6m92OfXR2TsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15680130"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:22:37 -0800
Date: Thu, 10 Dec 2026 20:22:35 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: "Anirban, Sk" <sk.anirban@intel.com>, 
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 anshuman.gupta@intel.com
Subject: Re: [PATCH] tests/intel/xe_err_injection: Ignore correctable error
 threshold crossed warning
Message-ID: <75r52ovt2kv36en6h5yvs2achu44kl34uctdx4efcdipdwy5we@as2gc2gllsgf>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org, "Anirban, Sk" <sk.anirban@intel.com>, 
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 anshuman.gupta@intel.com
References: <20261210121636.2514467-1-ravi.kishore.koppuravuri@intel.com>
 <76d0e513-fab4-4eac-b7a5-3a81f9b48419@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <76d0e513-fab4-4eac-b7a5-3a81f9b48419@intel.com>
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

Hi all,
On 2026-12-10 at 22:49:30 +0530, Anirban, Sk wrote:
> Hi Ravi,
> 
> On 10-12-2026 17:46, Ravi Kishore Koppuravuri wrote:
> > Injecting correctable errors can cross the error counter threshold, and
> > the driver then logs:
> > 
> >    [drm] [RAS]: counter threshold crossed, 1 new errors
> > 
> > This warning is expected, so add it to the dmesg ignore regex used for
> > the correctable error subtests.
> > 
> > Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> > ---
> >   tests/intel/xe_err_injection.c | 4 +++-
> >   1 file changed, 3 insertions(+), 1 deletion(-)
> > 
> > diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> > index 78974ee3c..eaf5db7aa 100644
> > --- a/tests/intel/xe_err_injection.c
> > +++ b/tests/intel/xe_err_injection.c
> > @@ -289,7 +289,9 @@ static void ignore_aer_in_dmesg(void)
> >   /* Dmesg regex to inform igt_runner not to treat the expected correctable error messages as failures */
> >   static void ignore_corr_err_in_dmesg(void)
> >   {
> > -	igt_emit_ignore_dmesg_regex("SIGID=203 CORRECTED");
> > +	const char *corr_msg = "SIGID=203 CORRECTED"
> > +			       "|counter threshold crossed";
> Almost similar xe_err is available in case of sysctrl
> 'xe_err(xe, "sysctrl: unexpected counter threshold crossed %u\n",
> ncounters);'
> better to use "[RAS]" in the string.

If it should have RAS, let it be without special '[' nor ']',
imho something like:

RAS.: counter threshold crossed

could be enough. Dot will match ']'.

Regards,
Kamil

> 
> with this change
> Reviewed-by: Sk Anirban <sk.anirban@intel.com>
> 
> > +	igt_emit_ignore_dmesg_regex(corr_msg);
> >   }
> >   static bool uncorr_error_recovered;
