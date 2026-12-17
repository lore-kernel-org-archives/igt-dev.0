Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E26F606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TQVFys30
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7A0B10E03F;
	Thu, 17 Dec 2026 17:06:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A25410E03F
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797527105; x=1829063105;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=O8y+KQgWL4rboYIAEod2bsDwGobjob3DD8tWEvGnmJo=;
 b=TQVFys30N4YUPBSoG67h4LPk6CSU3a09+BfOBHN3NOaouQjF6V6EqINX
 c1BBrS3ny3VA/Z+IWkpPXCw5x84+AEFyd/cNJHbN6lAdiK3+LjvL2N2tF
 qfvj+HVG4HPeGTyIV46vBkYWedHfP1ymrBk0va7GTpf7DglQJKRZv4xVx
 /Krni7RX7D4nDlKwdc6bn7veMu4KpZ5NDcu5mHWmbUQ+6IjzVxjdS1CpO
 3mLbqXvNqRmniz1Cb7sbuQwLqspIfXplFWuzHwLQaMObGiDXO6wMn21DI
 219dQIjJ9qffiCrFppSaoYlgVML7PsGHWqFsd2/mdtjMjpStdK3RlI3zc w==;
X-CSE-ConnectionGUID: MhcZum2oScCer1GtKzKY+A==
X-CSE-MsgGUID: gUY+5VoHTgyhS8KX7AWwKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6664352"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6664352"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:05:04 -0800
X-CSE-ConnectionGUID: A92Pkkj1SjW89EqasMBVQg==
X-CSE-MsgGUID: KxwlEyq0RyikQcbYGePEyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19378248"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:05:03 -0800
Date: Thu, 17 Dec 2026 18:04:45 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, bbrotherton@google.com
Subject: Re: [PATCH i-g-t 0/3] lib/igt_aux: Use pm_test=devices for suspend
 tests on Android
Message-ID: <aldigffpa64xstxf36tbs7hdzsfu4en6jrratucuvnfxu7cxxo@s3kevxvt7vyo>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org,
 bbrotherton@google.com
References: <20261216161402.425614-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216161402.425614-1-markyacoub@google.com>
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,
On 2026-12-16 at 11:13:59 -0500, Mark Yacoub wrote:
> On Android, toybox rtcwake does not support the -n dry-run option used
> by suspend_via_rtcwake(), so every subtest calling
> igt_system_suspend_autoresume() with SUSPEND_TEST_NONE skips. Full
> system suspend over ADB-over-USB/TCP can also drop or wedge the test
> transport.
> 
> This series fixes Android suspend subtests cleanly without changing
> non-Android Linux behavior:
> - Patch 1 ensures /sys/power/pm_test is always restored on sysfs
>   suspend failure or abnormal exit so a failed or killed test does not
>   leave the device stuck in pm_test=devices.
> - Patch 2 falls back from SUSPEND_TEST_NONE to SUSPEND_TEST_DEVICES on
>   Android when /sys/power/pm_test is readable and writable.
> - Patch 3 skips the hardware-sleep duration check in
>   tests/amdgpu/amd_hotplug on Android since pm_test=devices stops at
>   the devices stage.
> 
> Mark Yacoub (3):
>   lib/igt_aux: Restore pm_test on suspend failure or exit
>   lib/igt_aux: Fall back to pm_test=devices on Android
>   tests/amdgpu/amd_hotplug: Skip last_hw_sleep check on Android
> 
>  lib/igt_aux.c              | 56 ++++++++++++++++++++++++++++++--------
>  tests/amdgpu/amd_hotplug.c |  7 +++++
>  2 files changed, 52 insertions(+), 11 deletions(-)

I see you send other solution, so can this series be dropped? 


Regards,
Kamil

> 
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
