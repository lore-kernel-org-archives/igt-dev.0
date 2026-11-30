Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631AB606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 14:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ET+1nW80
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A1C510E106;
	Mon, 30 Nov 2026 14:54:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37AD910E106
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 14:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796050374; x=1827586374;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=Z7D3+Yd8kes5iCsf7Z3KehQo+TrHIngF+gWw+wGJXws=;
 b=ET+1nW80ALR0BDzTd0biPb63CAW1MEPa/NFuVA+cklcUNnf88UQz4A0t
 cWLReUB94eKOpoJO58cpCph3xTPiZTpE7MoaGTJd6ACDYoGFGqmLC8RpR
 AyRwxPJIlZBm64iSW9wMOzfUD2l0A1TfWYK+I+3DCyca3cjTOoSmideFb
 3R8DLNv4R0M3WCr2ggl2WeEMkyDaAdtCOz3+rQPtGz4oXppVxnrbFDHVF
 cZdJdTUnjQ54vfYwpI8/aYVUp4crWu7NmnjV7EWeW3SjG1hbzIkN6e8o3
 dgVlJwBy0Ihv+9acT+ToCsgJm2wf9KRwswb/uqwxwlzQabMhMJ0/ZPzuj w==;
X-CSE-ConnectionGUID: VIdXKPoJTUGU8yIE5jjnow==
X-CSE-MsgGUID: OfbDjQiVTwCxbz3hyb2E/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4790049"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4790049"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:52:53 -0800
X-CSE-ConnectionGUID: 06YTwDXUT5WvWfH0MBZ2jQ==
X-CSE-MsgGUID: NplnLAPPRNS7DZKcQE1nAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13197100"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:52:52 -0800
Date: Mon, 30 Nov 2026 15:52:48 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: "Koppuravuri, Ravi Kishore" <ravi.kishore.koppuravuri@intel.com>
Cc: igt-dev@lists.freedesktop.org, David Francis <David.Francis@amd.com>
Subject: Re: [PATCH i-g-t] drm-uapi/drm: sync with kernel a1b6cf8e5e7e
Message-ID: <oq6mnickfob5z4hvnnrt3mlcr3wmcg7v73eyat3hq55lxv6pat@tbgjep7xrfqr>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 "Koppuravuri, Ravi Kishore" <ravi.kishore.koppuravuri@intel.com>,
 igt-dev@lists.freedesktop.org, 
 David Francis <David.Francis@amd.com>
References: <20261127120012.79600-1-kamil.konieczny@linux.intel.com>
 <1fa90a93-e411-4493-844b-b1b04296c05c@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1fa90a93-e411-4493-844b-b1b04296c05c@intel.com>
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

Hi Koppuravuri,,
On 2026-11-30 at 18:45:45 +0530, Koppuravuri, Ravi Kishore wrote:
> Hi Kamil,
> 
> On 27-11-2026 17:30, Kamil Konieczny wrote:
> > Sync drm.h with drm-next kernel, this will bring following
> > changes:
> > 
> > a1b6cf8e5e7e ("drm: uapi: Use SPDX in DRM core uAPI headers")
> > dc2d30e7db83 ("drm/doc: document DRM_IOCTL_SYNCOBJ_EVENTFD")

I extended a little more this list, I hope I catched all changes.

> > 
> > Cc: David Francis <David.Francis@amd.com>
> > Cc: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> > Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> LGTM
> Reviewed-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> 

Applied, thanks!

Regards,
Kamil

> Regards,
> Kamil
> > ---
> >   include/drm-uapi/drm.h | 124 +++++++++++++++++++++++++++++------------
> >   1 file changed, 87 insertions(+), 37 deletions(-)
> > 
> > diff --git a/include/drm-uapi/drm.h b/include/drm-uapi/drm.h
> > index baa620e3f..b051d2da4 100644
> > --- a/include/drm-uapi/drm.h
> > +++ b/include/drm-uapi/drm.h
> > @@ -1,3 +1,4 @@
> > +/* SPDX-License-Identifier: MIT */
> >   /*
> >    * Header for the Direct Rendering Manager
> >    *
> > @@ -11,25 +12,6 @@
[cut]
