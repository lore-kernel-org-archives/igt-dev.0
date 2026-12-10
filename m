Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B379F606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=myn+VgwU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67E38112AC5;
	Thu, 10 Dec 2026 13:44:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 051D2112AB5
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 13:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796910203; x=1828446203;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=bOfcpGQZ4ee6lY0NWcMivZXlYS0107V3np98JWQ59ts=;
 b=myn+VgwUJ/Voq7Ff4V9FtEvDbJms3HYMXsBTZcYNttsQK7/IsATDfmGf
 c5CqxlrQy/vnaSRDnTyG1PwCzTG2ICgxIoKeOrRFH1SmToSTpiL+inRXG
 bVqLvR8cFQoBEk6gMpjCS/iPpkafFnrDx7rtAOSd+okpism6abMA6IcGf
 B1DgKZ0wTxEV5LjP3Ov2FqGeqx2Eb5XWb6WRCjY7MoSzyxnyzT00/WT3W
 7KbChZXprgJ2VgAuDv+Vv/TTOTtcK63iHKICeSmks3rmjrlBCUpMJexnR
 6Z3VZ9d7lqFJBWWVym3W/VifbyWGMsIuoUs7ZZSCKI4p0qlHf9oruHWQo A==;
X-CSE-ConnectionGUID: FOSIlUWiQyavHspajfecXg==
X-CSE-MsgGUID: A+j989j8RHq/+jh0bMbGiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="664169"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="664169"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:43:23 -0800
X-CSE-ConnectionGUID: 7uvDZoKvRG2eAd02w5YUjQ==
X-CSE-MsgGUID: 8FM0EzkyRCGQwpBNa/nQlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15605413"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:43:22 -0800
Date: Thu, 10 Dec 2026 14:43:19 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>, Gil Dekel <gildekel@google.com>
Subject: Re: [PATCH i-g-t] tests/kms_explicit_fence: Call
 igt_require_pipe_crc() in fixture
Message-ID: <npfnvdrqouinh6mfpxpmcjaquahmitylxjzvuqxrbhle5zhuml@w2flq5oqdplj>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org, Mark Yacoub <markyacoub@google.com>, 
 Gil Dekel <gildekel@google.com>
References: <20261208195346.960055-1-markyacoub@google.com>
 <20261208205422.161170-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208205422.161170-1-gildekel@google.com>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,
On 2026-12-08 at 15:54:21 -0500, Gil Dekel wrote:
> Hi Mark,
> 
> On Tue, Dec 8, 2026 at 2:53 PM Mark Yacoub <markyacoub@google.com> wrote:
> >
> > Call igt_require_pipe_crc(data.drm_fd) in the setup fixture before
> > igt_display_require(), matching other CRC-dependent KMS tests, so
> > drivers without pipe CRC support skip cleanly.
> 
> LGTM. Placement before igt_display_require() matches kms_pipe_crc_basic
> and kms_plane, and skipping in the setup fixture cleanly bypasses the
> teardown fixture. Verified multiplane-atomic-fence-wait still passes on
> xe.
> 
> Reviewed-by: Gil Dekel <gildekel@google.com>
> Tested-by: Gil Dekel <gildekel@google.com>
> 
> As a follow-up note, tests/kms_display_modes.c and tests/kms_hdr.c also
> call igt_crtc_crc_new() without igt_require_pipe_crc() if you are
> cleaning up CRC-less drivers across the suite. Also worth Cc'ing
> Karthik B S, Jani Nikula, and Kamil Konieczny when ready for merge.
> 
> Thanks,
> Gil

Applied, thanks!

Regards,
Kamil

