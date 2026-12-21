Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEA0606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 09:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aDqk4xTW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D0B710E8C5;
	Mon, 21 Dec 2026 09:48:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAFA410E8C5
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 09:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846420; x=1829382420;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=5EgJZYWgu8HTzYoT8ONL7NEMfYXE6kQsObg4kEi0HpY=;
 b=aDqk4xTWxMMU+A4nl7mvHoM1OLSXrVGepsqLGlhuLdsChFRHvqChBnzT
 fSx1L1X8SuZ828POlHuDZJHv0+3rWWWZde1H/q9bAVyunrdNLpkJcTd/m
 y62PesBJz/jOZKs8TWcWuqC720PqTJxh4u2T+GsGLZM+9MSxzwdYmd04C
 04Lif1F74QTMelTHNBbHJ1o5C/r2HXrASzrIoVcEJdouHNUVjK3bMgl7Q
 iLlNwLd/zIt6ZrboqM7D1lLWVO46EygHGY6MUrReIDSBSAbfmmjoOxxqT
 8dDvCyS6r49c5fk9w5+Q/nReOzcqDnj/LpchOhpsHEkE91a462NIIcUTH g==;
X-CSE-ConnectionGUID: c/rN4c8LRJCn39rdhPa2Ww==
X-CSE-MsgGUID: foDHBsTqRrOaxziE338Gxg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6892419"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6892419"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:47:00 -0800
X-CSE-ConnectionGUID: 7mkSjUssRFGpgN8DRRT1hQ==
X-CSE-MsgGUID: LHyR7mEGT2STf7uQnlauuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18942039"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.119])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:46:57 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, Kamil
 Konieczny <kamil.konieczny@linux.intel.com>, Juha-Pekka Heikkila
 <juhapekka.heikkila@gmail.com>, Bhanuprakash Modem
 <bhanuprakash.modem@gmail.com>, Karthik B S <karthik.b.s@intel.com>, Swati
 Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t 0/5] tests/kms_mst: Enable mst-suspend-read-crc on
 non-Intel drivers
In-Reply-To: <20261220074417.3056022-1-markyacoub@google.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261218164323.1371258-1-markyacoub@google.com>
 <20261220074417.3056022-1-markyacoub@google.com>
Date: Mon, 21 Dec 2026 11:46:54 +0200
Message-ID: <6d8fc0c8918191957b10d4baf726602e11b2b3bc@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026, Mark Yacoub <markyacoub@google.com> wrote:
> Thanks for the review, Brett!
>
> Both Xe.CI and i915.CI BAT + Full completed with no regressions from
> this series (kms_mst@mst-suspend-read-crc remains SKIP on non-MST CI
> hosts under its new path tests/kms_mst.c). Pushed all 5 patches to
> master:

What?! WHAT?!?!?!

Patches posted on a Friday before holiday season, after European/Indian
working hours, reviewed by someone who so far has authored 0 commits in
upstream IGT, and pushed on following Sunday.

Did it not occur to you that maybe you should wait for Intel developers
to review code touching Intel specific tests before pushing? Or even
give them a sliver of regular working hours chance of review?

The patches have a lot of people Cc'd, giving the false impression that
their input was solicited and considered.

I had a brief glance, and I didn't think the patches were ready. They
make maintaining at least the tests/intel/ code harder. They add
technical debt.

I think they should be reverted and returned to the drawing board.

Cc a bunch of maintainers.


BR,
Jani.


>
>   934bf53dfd29 lib/igt_kms: Keep fitting modes on -E2BIG and -ENAVAIL
>   04137ee121e2 tests/intel/kms_joiner_helper: Support non-Intel pipe assignment
>   530da566c733 tests/intel/kms_mst: Fit modes with primary planes attached
>   3de2bbeeda9e tests/intel/kms_mst: Skip MST subsets that cannot be set up
>   5f58939ec89e tests/kms_mst: Run the MST suspend test on non-Intel drivers
>
> Thanks,
> Mark

-- 
Jani Nikula, Intel
