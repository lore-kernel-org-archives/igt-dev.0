Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F5C606A32C
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 12:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=DeLYAZw3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E782610E98A;
	Tue,  1 Dec 2026 12:03:42 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40D3F10F837
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 12:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
 :From:Date:MIME-Version:From:Reply-To;
 bh=OgCVNMqf5C1bNLjm5MYFrtNpi5GJWFZLLmI/duGfnmk=; t=1796126557; x=2111486557; 
 b=DeLYAZw3h1aR8oJRbdg3xUNaM8h+RRzHcmoFYao9UYeFcsGAyfOMaTULFvQ72WU/G3vE9nLk6qq
 AXq+LDdkJVCVvxMapf7GSv8eVx3lU8CSuiE/s6w8vZ5u8EaHoOBWyECSbutGH/jaB/jr+IIMLVN+Z
 Z0RBS3adC2kaYYAiIsYrtihpobTQqBmLXN/jFoVzbBNmtEQKfoAqUXbJ1ZwshJ2Eaf+VB54yuUEZ7
 +H0TQtcHEzwwFsQYj/8x/CUC6w0j3JXJUbu4FRhV9DOPt9zTXyedrfRUA615cyW2UNiiTKC+qSK+4
 W99BjOKO/c9kM6NZ+gOSC8sPc3Kkt82lxq1Q==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
 by fanzine2.igalia.com with esmtps 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 id 1xYMZ9-00000000dJF-2kdM; Tue, 01 Dec 2026 13:02:35 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
 by mail.igalia.com with esmtp (Exim) id 1xYMZ8-00000002Yse-3855;
 Tue, 01 Dec 2026 13:02:35 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
 by webmail.service.igalia.com with esmtp (Exim 4.98.2)
 (envelope-from <mwen@igalia.com>) id 1xYMZ8-00000000LB5-14y5;
 Tue, 01 Dec 2026 13:02:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 11:02:34 -0100
From: Melissa Wen <mwen@igalia.com>
To: Gil Dekel <gildekel@google.com>
Cc: igt-dev@lists.freedesktop.org, Chaitanya Kumar Borah
 <chaitanya.kumar.borah@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Mark Yacoub <markyacoub@google.com>
Subject: Re: [PATCH i-g-t 1/2] lib/igt_kms: Reset leftover COLOR_PIPELINE
In-Reply-To: <20261114222902.1404033-2-gildekel@google.com>
References: <20261114222902.1404033-1-gildekel@google.com>
 <20261114222902.1404033-2-gildekel@google.com>
Message-ID: <d078fa77c7f0415b9b5127555fa86167@igalia.com>
X-Sender: mwen@igalia.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Score: -48
X-Spam-Bar: ----
X-Rspamd-Score: -2.6
X-Rspamd-Action: no action
X-Rspamd-Bar: --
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14-11-2026 21:29, Gil Dekel wrote:
> The plane COLOR_PIPELINE property is only visible to clients that set
> DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE. Most tests don't, so a pipeline
> left active by the previous KMS client stays applied to every plane
> they scan out, and IGT has no way to see it. igt_plane_reset() already
> resets COLOR_PIPELINE, but only when the test enabled the cap before
> igt_display_require().
> 
> The kernel keeps plane state when a client closes its fd, so a color
> pipeline a compositor selected stays active after it exits unless it
> puts the planes back to Bypass first. Anything a test then scans out
> on those planes goes through that color transform. On an xe laptop,
> two planes were still on non-Bypass pipelines after the compositor was
> stopped.
> 
> In igt_display_require(), before the planes are initialized, turn the
> cap on for a moment and commit COLOR_PIPELINE = 0 on every plane
> where it isn't 0. If that commit fails, retry plane by plane and only
> log failures, so a driver that rejects the reset can't break unrelated
> tests. Then turn the cap off again, unless a plane already exposed
> COLOR_PIPELINE, which means the caller had enabled it. With the cap on
> the kernel hides and rejects COLOR_ENCODING and COLOR_RANGE, which
> tests that don't use color pipelines still set.

Hi Gil,

Thanks for working on this issue.
I have been thinking on the problems this patch aims to address and I've
identified two, both on the kernel:
1. the cap hides legacy plane color properties, but as fair as I could
track it doesn't reject attempts to set it.
2. missing property cleanup when changing between plane color props and
colorop objs. I caught this issue when working on the KMS CRTC colorop
support [1]

That said, the real solution must be addressed on the kernel side.
However, I still see the value of overcoming them on IGT, for example,
for kernels without this fix. See my comments below.

[1]
https://lore.kernel.org/dri-devel/20261124181652.1333986-15-mwen@igalia.com/

> 
> Cc: Melissa Wen <mwen@igalia.com>
> Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Mark Yacoub <markyacoub@google.com>
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Gil Dekel <gildekel@google.com>
> ---
>  lib/igt_kms.c | 120 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 120 insertions(+)
> 
> diff --git a/lib/igt_kms.c b/lib/igt_kms.c
> index 915c6a8a2..541dd8c35 100644
> --- a/lib/igt_kms.c
> +++ b/lib/igt_kms.c
> @@ -3110,6 +3110,122 @@ static int crtc_pipe_compare(const void *_a, const void *_b)
>  	return a->hardware_pipe - b->hardware_pipe;
>  }
>  
> +static bool planes_expose_color_pipeline(int drm_fd,
> +					 const drmModePlaneRes *plane_res)
> +{
> +	for (int i = 0; i < plane_res->count_planes; i++)
> +		if (kmstest_get_property(drm_fd, plane_res->planes[i],
> +					 DRM_MODE_OBJECT_PLANE, "COLOR_PIPELINE",
> +					 NULL, NULL, NULL))
> +			return true;
> +
> +	return false;
> +}
> +
> +static int commit_plane_color_pipeline_bypass(int drm_fd,
> +					      const uint32_t *plane_ids,
> +					      const uint32_t *prop_ids,
> +					      int count)
> +{
> +	drmModeAtomicReq *req = drmModeAtomicAlloc();
> +	int ret;
> +
> +	igt_assert(req);
> +
> +	for (int i = 0; i < count; i++)
> +		igt_assert_lte(0, drmModeAtomicAddProperty(req, plane_ids[i],
> +							   prop_ids[i], 0));
> +
> +	ret = drmModeAtomicCommit(drm_fd, req, DRM_MODE_ATOMIC_ALLOW_MODESET,
> +				  NULL);
> +	drmModeAtomicFree(req);
> +
> +	return ret;
> +}
> +
> +/*
> + * Put every plane COLOR_PIPELINE back to Bypass (0).
> + *
> + * COLOR_PIPELINE is only visible with DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE,
> + * so a pipeline left active by a previous client (e.g. a compositor that
> + * was killed) is invisible to IGT and alters every plane it scans out.
> + * Enable the cap just for this reset, then drop it again unless the
> + * caller had already enabled it: with the cap set the kernel rejects
> + * COLOR_ENCODING and COLOR_RANGE, which legacy tests rely on.
> + */
> +static void igt_reset_plane_color_pipelines(int drm_fd)
> +{
> +	drmModePlaneRes *plane_res;
> +	uint32_t *plane_ids, *prop_ids;
> +	bool cap_was_set;
> +	int count = 0, ret;
> +
> +	plane_res = drmModeGetPlaneResources(drm_fd);
> +	if (!plane_res)
> +		return;
> +
> +	if (!plane_res->count_planes) {
> +		drmModeFreePlaneResources(plane_res);
> +		return;

As this cleanup always needs to be done, it'd be better to consolidate
it in a single place at the end of this function. This way you won't
need the `return` as well.

> +	}
> +
> +	cap_was_set = planes_expose_color_pipeline(drm_fd, plane_res);
> +	if (!cap_was_set &&
> +	    drmSetClientCap(drm_fd, DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE, 1)) {
> +		drmModeFreePlaneResources(plane_res);
> +		return;
> +	}
> +
> +	plane_ids = calloc(plane_res->count_planes, sizeof(*plane_ids));
> +	prop_ids = calloc(plane_res->count_planes, sizeof(*prop_ids));
> +	igt_assert(plane_ids && prop_ids);
> +
> +	for (int i = 0; i < plane_res->count_planes; i++) {
> +		uint32_t prop_id;
> +		uint64_t value;
> +
> +		if (!kmstest_get_property(drm_fd, plane_res->planes[i],
> +					  DRM_MODE_OBJECT_PLANE, "COLOR_PIPELINE",
> +					  &prop_id, &value, NULL) || !value)
> +			continue;
> +
> +		igt_debug("Plane %u: resetting leaked COLOR_PIPELINE %" PRIu64
> +			  " to Bypass\n", plane_res->planes[i], value);

Considering that the fix should go to kernel, I'd prefer if it was an
igt_info() instead of an igt_debug... but maybe I'm overlooking some
detail in test environment settings that might cause igt_info() to
generate noise, lemme know if that's the case for you.

> +		plane_ids[count] = plane_res->planes[i];
> +		prop_ids[count] = prop_id;
> +		count++;
> +	}
> +
> +	if (count) {
> +		ret = commit_plane_color_pipeline_bypass(drm_fd, plane_ids,
> +							 prop_ids, count);
> +		if (ret)
> +			igt_debug("Resetting %d COLOR_PIPELINE(s) at once failed: %s\n",
> +				  count, strerror(-ret));
> +
> +		/* Retry plane by plane so one bad plane can't block the rest. */

Why not start plane-by-plane from the very beginning?
I see a lot of benefits: you can reduce the code; you can do this and
the previous check in a single loop; you won't need the first
!count_planes check; you won't need the loop in
commit_plane_color_pipeline_bypass() anymore; and just stop at the first
-EACCESS from drmModeAtomicCommit().

> +		for (int i = 0; ret && i < count; i++) {
> +			int plane_ret;
> +
> +			plane_ret = commit_plane_color_pipeline_bypass(drm_fd,
> +								       &plane_ids[i],
> +								       &prop_ids[i],
> +								       1);
> +			if (plane_ret)
> +				igt_info("Plane %u: failed to reset COLOR_PIPELINE to Bypass: %s\n",
> +					 plane_ids[i], strerror(-plane_ret));

It should igt_warn().

Lemme know if you will work on the kernel fixes.

Melissa

> +		}
> +	}
> +
> +	free(plane_ids);
> +	free(prop_ids);
> +
> +	if (!cap_was_set)
> +		drmSetClientCap(drm_fd, DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE, 0);
> +
> +	drmModeFreePlaneResources(plane_res);
> +}
> +
>  /**
>   * igt_display_require:
>   * @display: a pointer to an #igt_display_t structure
> @@ -3195,6 +3311,10 @@ void igt_display_require(igt_display_t *display, int drm_fd)
>  	if (drmSetClientCap(drm_fd, LOCAL_DRM_CLIENT_CAP_CURSOR_PLANE_HOTSPOT, 1) == 0)
>  		display->has_virt_cursor_plane = 1;
>  
> +	/* Before igt_crtc_init(), so plane props are read with the caller's caps. */
> +	if (display->is_atomic)
> +		igt_reset_plane_color_pipelines(drm_fd);
> +
>  	plane_resources = drmModeGetPlaneResources(display->drm_fd);
>  	igt_assert(plane_resources);
