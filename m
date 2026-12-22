Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B99606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 15:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJT+sTQ1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EBF410E073;
	Tue, 22 Dec 2026 15:32:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94D3610E843
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 15:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797953451; x=1829489451;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=IERR4CScHTPQl6DxoUiBSe4NQTQ6qyQ6442ISW0izOs=;
 b=OJT+sTQ1kWM8AN5N05XJILvUwuyI6sBKf+kZy/LSnTLHvq38K8S3jGYC
 InhxqYSOFHFuFOucR/LRxqPGyYCdq9+LAx/MU+MtF4ASc643B8ZNuHvjm
 NxR3WdghcIsgPBvyXqlfL3iTdRM5cn58NhCXgb9DL0a2/TuswczvKa3AW
 FWGjbr+hL8t7xZ+r0C2/bSkYr1l2q1RJNAlP0QCEOR3zVWzJtuIG9yQWw
 juejb0V27skQ+fznlb5u9yfleZMLaDRF9lZ2/o6MjTKPDi4Pr8qqHRFtG
 I71+Ra8u2TinYiZgBxQxX1WmcZR9fkFyPRl/xcLaomp9K28IZgtRDDMvE Q==;
X-CSE-ConnectionGUID: AabrM/j2TrOMnf/l44P6IA==
X-CSE-MsgGUID: TE8kYTcXR9K6bCvvNGAhIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6962447"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6962447"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:30:50 -0800
X-CSE-ConnectionGUID: kAFY40B1Sly1Vz2cve3y0w==
X-CSE-MsgGUID: BKjkLQOfQ3mWoW6OckAn9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="21020231"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:30:49 -0800
Date: Tue, 22 Dec 2026 16:30:32 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: Jani Nikula <jani.nikula@intel.com>, igt-dev@lists.freedesktop.org, 
 bbrotherton@google.com, Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Bhanuprakash Modem <bhanuprakash.modem@gmail.com>,
 Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t 0/5] tests/kms_mst: Enable mst-suspend-read-crc on
 non-Intel drivers
Message-ID: <r2km7ehnzeulxr7owujpjzeemxwgfe5h3xu5eynvd2cmscyl43@ztqp6rycxq2a>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>, Jani Nikula <jani.nikula@intel.com>, 
 igt-dev@lists.freedesktop.org, bbrotherton@google.com, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>,
 Bhanuprakash Modem <bhanuprakash.modem@gmail.com>, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>
References: <20261218164323.1371258-1-markyacoub@google.com>
 <20261220074417.3056022-1-markyacoub@google.com>
 <6d8fc0c8918191957b10d4baf726602e11b2b3bc@intel.com>
 <CAC0gqY7-NhOSLSGJSs0Z--TgxhNGY-Go58W5ODSO=RJUKbzDWA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAC0gqY7-NhOSLSGJSs0Z--TgxhNGY-Go58W5ODSO=RJUKbzDWA@mail.gmail.com>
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,
On 2026-12-21 at 13:14:17 -0500, Mark Yacoub wrote:
> My apologies.
> This was part of a series that has been stretching for around 2 weeks,
> leaking into this Christmas week.
> I'll address your reviews and wait for explicit approval.
> I'll pause the improvement effort for this Christmas week and resume next year.

Hmm, one more point which I forgot, when moving KMS tests from
tests/intel/ to tests/ you could also add on Cc few AMG GPU devs,
as then they could check test on AMD platform.

Regards,
Kamil


> 
> On Mon, Dec 21, 2026 at 4:47 AM Jani Nikula <jani.nikula@intel.com> wrote:
> >
> > On Sun, 20 Dec 2026, Mark Yacoub <markyacoub@google.com> wrote:
> > > Thanks for the review, Brett!
> > >
> > > Both Xe.CI and i915.CI BAT + Full completed with no regressions from
> > > this series (kms_mst@mst-suspend-read-crc remains SKIP on non-MST CI
> > > hosts under its new path tests/kms_mst.c). Pushed all 5 patches to
> > > master:
> >
> > What?! WHAT?!?!?!
> >
> > Patches posted on a Friday before holiday season, after European/Indian
> > working hours, reviewed by someone who so far has authored 0 commits in
> > upstream IGT, and pushed on following Sunday.
> >
> > Did it not occur to you that maybe you should wait for Intel developers
> > to review code touching Intel specific tests before pushing? Or even
> > give them a sliver of regular working hours chance of review?
> >
> > The patches have a lot of people Cc'd, giving the false impression that
> > their input was solicited and considered.
> >
> > I had a brief glance, and I didn't think the patches were ready. They
> > make maintaining at least the tests/intel/ code harder. They add
> > technical debt.
> >
> > I think they should be reverted and returned to the drawing board.
> >
> > Cc a bunch of maintainers.
> >
> >
> > BR,
> > Jani.
> >
> >
> > >
> > >   934bf53dfd29 lib/igt_kms: Keep fitting modes on -E2BIG and -ENAVAIL
> > >   04137ee121e2 tests/intel/kms_joiner_helper: Support non-Intel pipe assignment
> > >   530da566c733 tests/intel/kms_mst: Fit modes with primary planes attached
> > >   3de2bbeeda9e tests/intel/kms_mst: Skip MST subsets that cannot be set up
> > >   5f58939ec89e tests/kms_mst: Run the MST suspend test on non-Intel drivers
> > >
> > > Thanks,
> > > Mark
> >
> > --
> > Jani Nikula, Intel
