Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7412606A329
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=icrE7K78
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C47710EFD7;
	Thu, 17 Dec 2026 12:33:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED45510EFD7
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 12:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797510740; x=1829046740;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=1ETbMSJ+E4XoEcEm/1XypXZDVllb0TGpiBbWqDqVrjM=;
 b=icrE7K78grShEjtgcm/SRsvD3A16PyrrUAGqjDAKGkegsT0yVciB7umw
 YQWsWxmGsKhX06rZUZDC3qT7Pzfq16yEJYiYdaj5fI0mQ/dXtKvd5VKJ2
 d2D0Ez0mHcijXokr98KTlZvWS3wqiReaQrLOKVfqL8zXsA4DWcIfmSU5L
 HwDqTmoZlZQdDTpT9GVqgYv9td2wgu+YhHOaK7mRWGCasPtZrwGqY2m6I
 V9/x7AHe7ahXv4Wzw16iY9ymY63X01yzp2xQXH1QUI6wIGPiFTLAw6wCT
 AOt6piKTn0PyTrBlt7eX7jRr8HHy7ksy5kLLA/Haw2835IukcOdkyj5pd g==;
X-CSE-ConnectionGUID: z3QH4PPHR2W0c9TTIHVnoA==
X-CSE-MsgGUID: YlBlHzWVSR+/3ffJVkQrQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6555418"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6555418"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:32:20 -0800
X-CSE-ConnectionGUID: kegjagTwReqS+4RAG7QpOg==
X-CSE-MsgGUID: AdcOIwNVT76KuTlIfftQdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17721695"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:32:19 -0800
Date: Thu, 17 Dec 2026 13:32:02 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>
Cc: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, 
 igt-dev@lists.freedesktop.org, jakub1.kolakowski@intel.com
Subject: Re: [PATCH i-g-t] tests/intel/xe_exec_reset: Wait for async GT reset
 before exiting
Message-ID: <uqkpzucr3mwgbcwxef6dlhvgwcm5xjkx2ajmybk7abivvv3g4q@sjr32eggkuii>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 "Bernatowicz, Marcin" <marcin.bernatowicz@linux.intel.com>,
 Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, 
 igt-dev@lists.freedesktop.org, jakub1.kolakowski@intel.com
References: <20261215162003.3822637-1-marcin.bernatowicz@linux.intel.com>
 <20261216103546.w5r7vfcqrbruaruw@intel.com>
 <48d3f31e-4d20-4fc8-9085-044657425744@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48d3f31e-4d20-4fc8-9085-044657425744@linux.intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernatowicz,,
On 2026-12-16 at 12:28:42 +0100, Bernatowicz, Marcin wrote:
> 
> On 12/16/2026 11:35 AM, Piotr Piórkowski wrote:
> > Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-15 17:20:03 +0100]:
> > > The gt_reset() helper periodically queues asynchronous GT resets.
> > > After its threads are joined, the final reset may still be queued or
> > > running when the test exits, which may impact subsequent tests.
> > > 
> > > Issue a synchronous reset after joining the threads to wait for the GT
> > > reset worker to finish. This may trigger an extra reset if none is
> > > pending, but leaves none pending on test exit. Skip this for
> > > RESET_SYNC_MODE, where resets are already synchronous, and
> > > FAULT_INJECT_STRESS, which may wedge the device.
> > > 
> > > Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9975
> > > Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> > > Suggested-by: Piotr Piorkowski <piotr.piorkowski@intel.com>
> > > Cc: Jakub Kolakowski <jakub1.kolakowski@intel.com>
> > > Cc: Piotr Piorkowski <piotr.piorkowski@intel.com>
> > Nit: Suggested-by usually goes before Signed-off-by.
> Ok

Applied with this and few other moves, thanks!


Regards,
Kamil

> > 
> > > ---
> > >   tests/intel/xe_exec_reset.c | 3 +++
> > >   1 file changed, 3 insertions(+)
> > > 
> > > diff --git a/tests/intel/xe_exec_reset.c b/tests/intel/xe_exec_reset.c
> > > index 2dda4a907..923df21ca 100644
> > > --- a/tests/intel/xe_exec_reset.c
> > > +++ b/tests/intel/xe_exec_reset.c
> > > @@ -1031,6 +1031,9 @@ gt_reset(int fd, int gt, int n_threads, int n_sec, unsigned int flags)
> > >   	for (i = 0; i < n_threads; i++)
> > >   		pthread_join(threads[i].thread, NULL);
> > > +	if (!(flags & (FAULT_INJECT_STRESS | RESET_SYNC_MODE)))
> > > +		xe_force_gt_reset_sync(fd, gt);
> > > +
> > This looks good. force_reset_sync doesn't queue a new reset if one is
> > already in flight, and then waits for the reset worker, so the last
> > async reset is always done before the test exits.
> > 
> > Optional: if the test fails before this point, the pending reset can
> > still leak into the next test. Doing the sync reset from an exit handler
> > would cover that too, but it's not needed for the CI failure this fixes.
> Thanks! Kept it inline since it covers the CI failure. A handler would also
> cover the failure path,
> but it's a bit more work (statics, non-asserting reset, stopping the reset
> thread first),
> so happy to do it as a follow-up.
> > 
> > Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> > >   	igt_info("number of resets %d, submissions %d, submit fails %d vm_recreate %d\n",
> > >   		 num_reset, num_submit, num_submit_fail, num_vm_recreate);
> > > -- 
> > > 2.53.0
> > > 
