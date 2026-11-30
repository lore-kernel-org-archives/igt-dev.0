Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BC6606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HccgtZG4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06B7D10F21C;
	Mon, 30 Nov 2026 16:01:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD71010F236
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 16:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796054453; x=1827590453;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=WyTcFwq9UmfoNI/7S0+FTMOZH9br7mljyAxdKiV/jyM=;
 b=HccgtZG4ahm0hHLF57+zrTUV0JDWbzYdrvluFGzsgJvZ0WJYwlpgLdea
 R5krxLeW0GFF9HTvzf59fitSxVJaRAjCyRil6o4DpJUCG4PrdVjxFA0KA
 lyF/qT8n/54Tzw6Vv9ucTHNez/AuROE7tK1yveWiLbGOyc1r/fHyJRL4Y
 XSCYwb/UBtRe4CJ0IUqTLs2y6kQEA16r4IdpdqbKn+no6R0fJOnxHs92a
 pjdDdHg3mJgJIWPT/LuqVAlDJFWR1t9S2pd23B4wz7v9uXjn5wHTZzm/5
 53M6g8vbundtkgi9XiD5npwvoI8WZsWzOEs5Y04eztyH5kJNtJQL3E4GE A==;
X-CSE-ConnectionGUID: pfnUW+dySbir3QkcOWcm6Q==
X-CSE-MsgGUID: MwMobLhVTu2U+WdnRd1b7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4856674"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4856674"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:00:43 -0800
X-CSE-ConnectionGUID: LpOXG/mhTaOM6I2q1AA77g==
X-CSE-MsgGUID: yS4bbEaeT+WBc1nhnaAFtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13200709"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:00:42 -0800
Date: Mon, 30 Nov 2026 17:00:21 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: "Francis, David" <David.Francis@amd.com>
Cc: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH v6 1/2] include: Add GEM_CHANGE_HANDLE to drm.h
Message-ID: <z6xthnt6bs2h7bssxcrjbfr4sj7blurttskunpbfjqu6lm5jj5@tjqszf325pb4>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 "Francis, David" <David.Francis@amd.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
References: <20261125144110.2198338-1-David.Francis@amd.com>
 <jsd24hhfbwpyfwzdjqawqlsfyahebkasxszqt3po55z4nixbzn@grm3ytmb2tw3>
 <CHAPR12MB999247ED138C5D8A304D46AB60EF422@CHAPR12MB999247.namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CHAPR12MB999247ED138C5D8A304D46AB60EF422@CHAPR12MB999247.namprd12.prod.outlook.com>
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

Hi Francis,,
On 2026-11-26 at 19:51:55 +0000, Francis, David wrote:
> >> https://lore.kernel.org/dri-devel/20250717143556.857893-2-David.Francis@amd.com/
> >
> >imho you should resend this as now it is over a year old.
> 
> To be clear this is already merged. All this code is copied from the upstream version of drm.h
> 
> >> +#define DRM_IOCTL_GEM_CHANGE_HANDLE    DRM_IOWR(0xD2, struct drm_gem_change_handle)
> >
> >Should this be 0xD1? imho drm ioctl numbers should be consecutive.

I merged full sync with kernel. Btw the gap in testing should be
closed by those proposing new extensions to drm or their teams.

Regards,
Kamil

> 
> There is also a 0xD1 (DRM_IOCTL_SET_CLIENT_NAME), which has no igt tests.
> I could update the whole file to match current upstream drm.h but didn't want to upset any custom changes
> in this file that I didn't know about (and possibly couldn't test)
> 
> Thanks
> David Francis
> 
> ________________________________________
> From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Sent: Thursday, November 26, 2026 2:41 PM
> To: Francis, David
> Cc: igt-dev@lists.freedesktop.org
> Subject: Re: [PATCH v6 1/2] include: Add GEM_CHANGE_HANDLE to drm.h
> 
> Hi David,
> On 2026-11-25 at 09:41:09 -0500, David Francis wrote:
> > This ioctl was added in kernel patch
> > https://lore.kernel.org/dri-devel/20250717143556.857893-2-David.Francis@amd.com/
> 
> imho you should resend this as now it is over a year old.
> 
> >
> > It provides an interface to change the handle of a gem object.
> >
> > To test it, we need this interface
> >
> > Signed-off-by: David Francis <David.Francis@amd.com>
> > ---
> >  include/drm-uapi/drm.h | 23 +++++++++++++++++++++++
> >  1 file changed, 23 insertions(+)
> >
> > diff --git a/include/drm-uapi/drm.h b/include/drm-uapi/drm.h
> > index baa620e3f..cf131da24 100644
> > --- a/include/drm-uapi/drm.h
> > +++ b/include/drm-uapi/drm.h
> > @@ -619,6 +619,21 @@ struct drm_gem_open {
> >       __u64 size;
> >  };
> >
> > +/**
> > + * struct drm_gem_change_handle - Argument for &DRM_IOCTL_GEM_CHANGE_HANDLE ioctl.
> > + * @handle: The handle of a gem object.
> > + * @new_handle: An available gem handle.
> > + *
> > + * This ioctl changes the handle of a GEM object to the specified one.
> > + * The new handle must be unused. On success the old handle is closed
> > + * and all further IOCTL should refer to the new handle only.
> > + * Calls to DRM_IOCTL_PRIME_FD_TO_HANDLE will return the new handle.
> > + */
> > +struct drm_gem_change_handle {
> > +     __u32 handle;
> > +     __u32 new_handle;
> > +};
> > +
> >  /**
> >   * DRM_CAP_DUMB_BUFFER
> >   *
> > @@ -1296,6 +1311,14 @@ extern "C" {
> >   */
> >  #define DRM_IOCTL_MODE_CLOSEFB               DRM_IOWR(0xD0, struct drm_mode_closefb)
> >
> > +/**
> > + * DRM_IOCTL_GEM_CHANGE_HANDLE - Move an object to a different handle
> > + *
> > + * Some applications (notably CRIU) need objects to have specific gem handles.
> > + * This ioctl changes the object at one gem handle to use a new gem handle.
> > + */
> > +#define DRM_IOCTL_GEM_CHANGE_HANDLE    DRM_IOWR(0xD2, struct drm_gem_change_handle)
> 
> Should this be 0xD1? imho drm ioctl numbers should be consecutive.
> 
> Can you just sync drm.h with kernel drm-next commit a1b6cf8e5e7e
> ("drm: uapi: Use SPDX in DRM core uAPI headers")
> 
> While at this, please also try to write it in format similar to igt
> commit a31c48a76e8849084afd70331484a019d55d82f8 ("drm-uapi/xe: sync with kernel f99a05cc0b85")
> e.g. write out which changes are there since last sync and
> use as subject 'drm-uapi/drm: sync with kernel a1b6cf8e5e7e'.
> 
> 
> Regards,
> Kamil
> 
> 
> > +
> >  /*
> >   * Device specific ioctls should only be in their respective headers
> >   * The device specific ioctl range is from 0x40 to 0x9f.
> > --
> > 2.34.1
> >
