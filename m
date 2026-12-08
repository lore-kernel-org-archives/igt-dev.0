Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571DF606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TtwNdAWs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F09E10E63D;
	Tue,  8 Dec 2026 11:46:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A27AD10E57D
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 11:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796730310; x=1828266310;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=LRJWvhUUpkmn3b3jE1/uV72rWNSNXDG6+4zk+Ka/Epo=;
 b=TtwNdAWsJ4OYiiagR7jy7Bbwlu34kGb+CcOdXzuClCQDF4PPP5pDn58f
 sKghgB9Jp1+GO7OueZC9rHJQnwH8DxHq5bIHNAq6djcEqlnTopqLeiTuz
 UmezhUbGfzJlyGfz4SOTZrjhEt3CstjmyytT34ODQPBBaFh/0noanoQBq
 HEWFa+M/KJ8nXGksczNdwt1zeRGCGXidWyfG0riXSSDvRX4I4gyQtAuMb
 xGev7gDUDxx1PCTmd3zQchST0PPdEF4tnOvtxNxRZTCfEPGH+N0naNVlQ
 xn4MDfzoWl3Lts12KNM9PlpgWv5SzL4OG4NWUAOS80z3h58dggC6sXxnN w==;
X-CSE-ConnectionGUID: UwFgenpKRLyxsaDjBoxLMA==
X-CSE-MsgGUID: bPOo1BlHSbWCJnex706GSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5569204"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5569204"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:45:09 -0800
X-CSE-ConnectionGUID: qeZDzphpQWqJTTFNz2w5CA==
X-CSE-MsgGUID: W/l+GPuhSbG/c2ukP+ZoIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14994964"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:45:05 -0800
Date: Tue, 8 Dec 2026 12:44:45 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: "Sharma, Swati2" <swati2.sharma@intel.com>
Cc: Gil Dekel <gildekel@google.com>, igt-dev@lists.freedesktop.org, 
 Melissa Wen <mwen@igalia.com>,
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>, 
 Mark Yacoub <markyacoub@google.com>
Subject: Re: [PATCH i-g-t v4 1/2] lib/igt_kms: Reset leftover COLOR_PIPELINE
Message-ID: <bmgulmqkxsbr26q6zpsjwhogbaaz7hau7zyl2hcgihbqs2cn7r@ivax4bdq267y>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 "Sharma, Swati2" <swati2.sharma@intel.com>, Gil Dekel <gildekel@google.com>,
 igt-dev@lists.freedesktop.org, 
 Melissa Wen <mwen@igalia.com>,
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>, 
 Mark Yacoub <markyacoub@google.com>
References: <20261204233624.2091892-1-gildekel@google.com>
 <20261204233624.2091892-2-gildekel@google.com>
 <ed0aa690-7556-4bea-810d-9a770bfbdc5b@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ed0aa690-7556-4bea-810d-9a770bfbdc5b@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sharma,,
On 2026-12-08 at 16:17:57 +0530, Sharma, Swati2 wrote:
> Hi
> 
> Series LGTM
> 
> Reviewed-by: Swati Sharma <swati2.sharma@intel.com>
> 
> On 05-12-2026 05:06 am, Gil Dekel wrote:
> > The plane COLOR_PIPELINE property is only visible to clients that set
> > DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE. Most tests don't, so a pipeline
> > left active by the previous KMS client stays applied to every plane
> > they scan out, and IGT has no way to see it. igt_plane_reset() already
> > resets COLOR_PIPELINE, but only when the test enabled the cap before
> > igt_display_require().
> > 
> > The kernel keeps plane state when a client closes its fd, so a color
> > pipeline a compositor selected stays active after it exits unless it
> > puts the planes back to Bypass first. Anything a test then scans out
> > on those planes goes through that color transform. On an xe laptop,
> > two planes were still on non-Bypass pipelines after the compositor was
> > stopped.
> > 
> > In igt_display_require(), before the planes are initialized, turn the
> > cap on for a moment and commit COLOR_PIPELINE = 0 plane by plane for
> > every plane where it isn't 0, stopping at the first -EACCES if the
> > caller is not DRM master. Warn on other commit failures without
> > aborting so one bad plane can't block resetting the rest. Then turn
> > the cap off again unless a plane already exposed COLOR_PIPELINE, which
> > means the caller had enabled it: with the cap on the kernel hides
> > COLOR_ENCODING and COLOR_RANGE from property enumeration, which tests
> > that don't use color pipelines still rely on.
> > 
> > Cc: Melissa Wen <mwen@igalia.com>
> > Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> > Cc: Swati Sharma <swati2.sharma@intel.com>
> > Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> > Cc: Mark Yacoub <markyacoub@google.com>
> > Assisted-by: Claude:claude-opus-5.5
> > Signed-off-by: Gil Dekel <gildekel@google.com>
> > Reviewed-by: Melissa Wen <mwen@igalia.com>

Applied both, thank you all! 

Regards,
Kamil

> > ---
> > 
> > Notes:
> >      v4: No code changes; rebased on master and added Melissa's R-b.
> >      v3 (Melissa):
> >      - Reset leaked planes plane-by-plane directly and stop on -EACCES.
> >      - Log leaked resets with igt_info(), non-EACCES failures with
> >        igt_warn(), and -EACCES with igt_debug().
> >      - Correct commit message and comment: cap hides (not rejects) legacy
> >        COLOR_ENCODING and COLOR_RANGE from property enumeration.
> >      v2:
> >      - Reuse plane_resources from igt_display_require() without helper
> >        functions or temporary id arrays.
> > 
> >   lib/igt_kms.c | 72 +++++++++++++++++++++++++++++++++++++++++++++++++++
> >   1 file changed, 72 insertions(+)
> > 
> > diff --git a/lib/igt_kms.c b/lib/igt_kms.c
> > index 9c4c9b8ff..b88c33d99 100644
> > --- a/lib/igt_kms.c
> > +++ b/lib/igt_kms.c
> > @@ -3126,6 +3126,74 @@ static int crtc_pipe_compare(const void *_a, const void *_b)
> >   	return a->hardware_pipe - b->hardware_pipe;
> >   }
> > +/*
> > + * Put every plane COLOR_PIPELINE back to Bypass (0).
> > + *
> > + * COLOR_PIPELINE is only visible with DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE,
> > + * so a pipeline left active by a previous client (e.g. a compositor that
> > + * was killed) is invisible to IGT and alters every plane it scans out.
> > + * Enable the cap just for this reset, then drop it again unless the
> > + * caller had already enabled it: with the cap set the kernel hides
> > + * COLOR_ENCODING and COLOR_RANGE from property enumeration, which legacy
> > + * tests rely on.
> > + */
> > +static void igt_reset_plane_color_pipelines(int drm_fd,
> > +					    const drmModePlaneRes *plane_res)
> > +{
> > +	bool cap_was_set = false;
> > +
> > +	for (int i = 0; i < plane_res->count_planes; i++) {
> > +		if (kmstest_get_property(drm_fd, plane_res->planes[i],
> > +					 DRM_MODE_OBJECT_PLANE,
> > +					 "COLOR_PIPELINE", NULL, NULL, NULL)) {
> > +			cap_was_set = true;
> > +			break;
> > +		}
> > +	}
> > +
> > +	if (!cap_was_set &&
> > +	    drmSetClientCap(drm_fd, DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE, 1))
> > +		return;
> > +
> > +	for (int i = 0; i < plane_res->count_planes; i++) {
> > +		drmModeAtomicReq *req;
> > +		uint32_t prop_id;
> > +		uint64_t value;
> > +		int ret;
> > +
> > +		if (!kmstest_get_property(drm_fd, plane_res->planes[i],
> > +					  DRM_MODE_OBJECT_PLANE,
> > +					  "COLOR_PIPELINE",
> > +					  &prop_id, &value, NULL) || !value)
> > +			continue;
> > +
> > +		req = drmModeAtomicAlloc();
> > +		igt_assert(req);
> > +		igt_assert_lte(0, drmModeAtomicAddProperty(req,
> > +							   plane_res->planes[i],
> > +							   prop_id, 0));
> > +		ret = drmModeAtomicCommit(drm_fd, req,
> > +					  DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
> > +		drmModeAtomicFree(req);
> > +		if (ret == -EACCES) {
> > +			igt_debug("Skipping COLOR_PIPELINE reset: %s\n",
> > +				  strerror(-ret));
> > +			break;
> > +		}
> > +		if (ret)
> > +			igt_warn("Plane %u: failed to reset COLOR_PIPELINE %" PRIu64
> > +				 " to Bypass: %s\n",
> > +				 plane_res->planes[i], value, strerror(-ret));
> > +		else
> > +			igt_info("Plane %u: reset leaked COLOR_PIPELINE %" PRIu64
> > +				 " to Bypass\n",
> > +				 plane_res->planes[i], value);
> > +	}
> > +
> > +	if (!cap_was_set)
> > +		drmSetClientCap(drm_fd, DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE, 0);
> > +}
> > +
> >   /**
> >    * igt_display_require:
> >    * @display: a pointer to an #igt_display_t structure
> > @@ -3214,6 +3282,10 @@ void igt_display_require(igt_display_t *display, int drm_fd)
> >   	plane_resources = drmModeGetPlaneResources(display->drm_fd);
> >   	igt_assert(plane_resources);
> > +	/* Before igt_crtc_init(), so plane props are read with the caller's caps. */
> > +	if (display->is_atomic)
> > +		igt_reset_plane_color_pipelines(drm_fd, plane_resources);
> > +
> >   	display->n_planes = plane_resources->count_planes;
> >   	display->planes = calloc(display->n_planes, sizeof(igt_plane_t));
> >   	igt_assert_f(display->planes, "Failed to allocate memory for %d planes\n", display->n_planes);
