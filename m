Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713DD606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sg9eFW0+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2453010E190;
	Fri, 11 Dec 2026 17:56:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3922910E4FC
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 17:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797011746; x=1828547746;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=Y4Z1t+EXtEP5C9nNnvLQQ5ZsRvl6R8uEOzfCUmPzMHg=;
 b=Sg9eFW0+GUOpjwm7rXjToov1Y98hdYT99jOtJFjNsz1yr8xTSGJGnaiN
 R2QkF1duCD9PyuG76KAYa1KliZm3ShfrC/hSb1A9PfBoijLXLfTTNUGZ1
 b3F5aYqgKvCY7L2/g0rGUY/YlI2Uni6O9/uF/nWZ3ZV0q3VSRG2P9b4of
 ptKSo2csffoZPZRBCL4a64lttJ6vQxsENAWy1jtCgLlKrfjquhlkeG60o
 AQZNrg7Fx+DFpX0chTQp4oiPXL9BhSgYky6Gi/Lj2opJ5fdHdhVx3AgLx
 fKYWn2Cwg3SF4AEmBau8vlhzgJLlrIavwaHtpMmMqFBNvboxkJXFMPyXd g==;
X-CSE-ConnectionGUID: f/zm6ocVQ56c4VYyOaiw6A==
X-CSE-MsgGUID: ilMRcJyhQRaxroJ0OJdJvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6064712"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6064712"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:55:46 -0800
X-CSE-ConnectionGUID: hcnzX+f7ROqLzXQ3VJvmSQ==
X-CSE-MsgGUID: RtDciuo4RNaXpaTPLa6J4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17570184"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:55:45 -0800
Date: Fri, 11 Dec 2026 18:55:42 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kolanupaka Naveena <kolanupaka.naveena@intel.com>, 
 "Chauhan, Aditya" <aditya.chauhan@intel.com>
Subject: Re: [PATCH i-g-t] intel-ci: Block xe_compute@eu-busy-10s test
Message-ID: <q2yftex7ccdgkyndng2uj5xow4my2vbd55hk62sotibe4sy6x7@fatwh5bincmq>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org,
 Kolanupaka Naveena <kolanupaka.naveena@intel.com>, 
 "Chauhan, Aditya" <aditya.chauhan@intel.com>
References: <20261211062642.3491093-1-kolanupaka.naveena@intel.com>
 <BN9PR11MB5273F22E6D9819EC7EB6743F99532@BN9PR11MB5273.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <BN9PR11MB5273F22E6D9819EC7EB6743F99532@BN9PR11MB5273.namprd11.prod.outlook.com>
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
On 2026-12-11 at 11:36:09 +0000, Chauhan, Aditya wrote:
> Reviewed-by: Aditya Chauhan <aditya.chauhan@intel.com>
> 
> > -----Original Message-----
> > From: igt-dev <igt-dev-bounces@lists.freedesktop.org> On Behalf Of
> > kolanupaka.naveena@intel.com
> > Sent: 11 December 2026 11:57
> > To: igt-dev@lists.freedesktop.org; Kolanupaka Naveena
> > <kolanupaka.naveena@intel.com>
> > Subject: [PATCH i-g-t] intel-ci: Block xe_compute@eu-busy-10s test
> > 
> > From: Kolanupaka Naveena <kolanupaka.naveena@intel.com>
> > 
> > xe_compute@eu-busy-10s test expected to be skipped on PTL as it requires
> > multiple CCS engines. Hence adding it to blocklist.
> > 
> > Signed-off-by: Kolanupaka Naveena <kolanupaka.naveena@intel.com>

Applied, thanks!

Regards,
Kamil

> > ---
> >  tests/intel-ci/xe.ptl.core.blocklist.txt | 1 +
> >  1 file changed, 1 insertion(+)
> > 
> > diff --git a/tests/intel-ci/xe.ptl.core.blocklist.txt b/tests/intel-
> > ci/xe.ptl.core.blocklist.txt
> > index 30978ad60..16af3415a 100644
> > --- a/tests/intel-ci/xe.ptl.core.blocklist.txt
> > +++ b/tests/intel-ci/xe.ptl.core.blocklist.txt
> > @@ -64,6 +64,7 @@ igt@xe_pm@d3hot-i2c
> > 
> > #################################################################
> > #
> >  igt@xe_compute@ccs-mode-basic
> >  igt@xe_compute@ccs-mode-compute-kernel
> > +igt@xe_compute@eu-busy-10s
> > 
> > #################################################################
> >  # Expected skips as the tests are not supported on PTL
> > #################################################################
> > #
> > --
> > 2.43.0
> 
