Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F242606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 20:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LveOJlCn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D06010FCFB;
	Tue,  1 Dec 2026 20:28:17 +0000 (UTC)
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5826210FCA2
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:22 +0000 (UTC)
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-1b592998331so43c88.0
 for <igt-dev@lists.freedesktop.org>; Tue, 01 Dec 2026 12:26:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156782; cv=none;
 d=google.com; s=arc-20260327;
 b=T8e3B230Kjn2iq8cegOvLN8l+MyzkW8RV/sDhWP4w65t7+7LYx2d7+1X39415mppkZ
 /5HBhGN9tx6qmMqBbGyaCFY4OFh3QeQL9lGqiIvRqD6LlAuYIYTK6TLNv4F03YzLZ4fM
 rVgyqfq6E3HkGT6yjtYdaoN7eFmtRIc4rWubwVrrghA7nbs+tBgxeEq8E27X9rT0wngy
 WP+EBGvO3EyWf2y3MjtD8mHlB6t705wrpjOV/XneAHGUrx181RMLqEDhlKv3Y+4yEaFv
 r+xyKT7Earjpylj9lsq9ARJjAo7Yt9t8EjZOdS0wJzGrQXNsDTgDSJsEFrsUj/kBnsPq
 FjxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=ZEjPBQ7/TpCKAjYH674DeoGeTOmrki/nEuxX0Ircu6w=;
 fh=HeaC7BWbmsJZFqDq6Nr/BbDuFsOaITuk47/xtmvvoK8=;
 b=EBcjm5ypBGmycB+zoJslSN7w49EQquadAqHcOCGJj+R9B92k5YyH1IxRa3XBfLSCvQ
 9VKpavYHx+r3/9aUZPPIqKLXo4PnvEOEFauibRWcc1KpCiPqoT8t8jW4hYA60LhWDY2w
 17c09aqbrRHAqMKvh1pZNqgzUlHkytdDlA/+1K44Iv/QsCSGPGC+uCdOSd/6vsLd2Y3Z
 cfqkdhTMiAqmkVFWC9k9vYosGNpEYLWfIllKKMNGSiB9YTzgnhO03o8CltbGzwxmhVuW
 /kUCsKeQ5EgmYh+n8lAfhTxnyquET3nWQIB8gnikHUNk7ZIAxxiWRQGdJAWTeM4oiCNy
 wK8w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796156782; x=1796761582;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZEjPBQ7/TpCKAjYH674DeoGeTOmrki/nEuxX0Ircu6w=;
 b=LveOJlCnnre1EEpzzHT2hfs0p0AgR6MKu/JHyvHAmUbnns3hxd52Fgt4cRURUhHprX
 /cTAXL+bCHAV8fTniYZq87kJO/nqEvHt4W/cuT1We9ScKdm0UlFPQhaU3skfqsR3L/dP
 DwimeraFislISBSgYmkeyqYn9UaNEFo/edffjmNXFfZP1I+PhpM3/Q6RaumvhUrYEqTK
 KPrXlCVLZjneNR2yWE+QsrnPx9bkpYoEnq9szVHgcLVLUyFQZ37XFMM0qolkoj0Kz100
 rCTh83jh/a1EbJ/OzIf3BqbOXnTmNXxeSd+EM7VJZzlXfs4FYZ0w2r/FRncEncOANPup
 0nsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156782; x=1796761582;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZEjPBQ7/TpCKAjYH674DeoGeTOmrki/nEuxX0Ircu6w=;
 b=ESzEjFW/CtMXhB7KfmMvH++uMCuDSFgZ9ZJDu8vsHn1mpYbPkWCItkbREOpZ4Fjr/M
 yQJitZb/mov1xaVmtUrIDqK7n5KkYD0LFVqEyZw5EyR0g0c02JvFmYgx4BbmX4ruDkAq
 zn29lwSbq0ouePVH0eCCcPetjYKaXJ02bpinRwEhh7bwsWyaGXsZFpL0JvnQtKnRQK3e
 TY/eD7Ty6vTW6MkPzTTON/z6JizhbXtmW3IeRH/JK7ayibIjk4JCHDQhGOzG6VxNtDIg
 zsoMnM3Xsdm8G6Xrb/NyXGFPg4o5ycZu+AFh5lTrCTDrnyZPZX1Gn8E4XbNkHjmLn/Jy
 rXKQ==
X-Gm-Message-State: APuU4Z9fQ2mW/ICgEGADp98Jcyh3HcJQTVrEjEDdsOo3gWJH79GpywCQ
 5Exg/3T5SP+p4e5efcL+fS5Mr22QcA20ayLWHsMEnG3T+YFV1q328e/k5iRPHPU60f4ZN7CYywl
 C5VY0fosgG3NKw7WCgNqQCVTonHZ3ooDCn5l5SY+6
X-Gm-Gg: AZFdTZeamEv67+xcif+3+Qk/CdKuQNI7ifUSJ9ePadSP4aOzYVpfBHE7Lym79KTJlkP
 oJRDcfuhGLw4Q/BD9z7goeehzev4dBxbIcjH6aEy3qpP2fZqM0Nq09m1cLkfPYW2WIr8U6Alo5k
 RgFBkyktIyqiVNIudGTe+FTDuTTA3IwsCRUNNkUJ3nK0jUZM8EvMYd8UE+tQzM/5bMSypDCOEdv
 wUu+RIuM9VqV/gb0KJp7RdCYcaQqD3ipgoWlUTveY+YdeUQvEXJxPyPnbD2h52Gdzpyy3NPRoZL
 DLZTpejx8foBQmf3DXAdFLGmEi8iM6UcxDuicM3mM1EVy/GmNcEXTirY7ywnEzJAmabFzmZ45DI
 ZIVMw4skVxTTobtlqoJV3+ppms6yyduzWopipyuOylQmQrbgSrcYaK8YN5YFGAj3Hnx0=
X-Received: by 2002:a05:701a:cca2:20b0:1b3:c4ba:8e0b with SMTP id
 a92af1059eb24-1b56338d12dmr8655462c88.2.1796156780692; Tue, 01 Dec 2026
 12:26:20 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 20:26:19 +0000
In-Reply-To: <d078fa77c7f0415b9b5127555fa86167@igalia.com>
References: <20261114222902.1404033-1-gildekel@google.com>
 <20261114222902.1404033-2-gildekel@google.com>
 <d078fa77c7f0415b9b5127555fa86167@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gil Dekel <gildekel@google.com>
Date: Tue, 1 Dec 2026 20:26:19 +0000
X-Gm-Features: Aa3M54rA-Mnzo4b4eQg3_F9i3PlS-gL3I5W6_0d9nL7V5-hkDq26ZYczzvZoQck
Message-ID: <CA++eeRNuj0_v+Bge0BMBmHNGCmRD7nr69ey7JNrf3LJyv8F4FQ@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/2] lib/igt_kms: Reset leftover COLOR_PIPELINE
To: Melissa Wen <mwen@igalia.com>
Cc: igt-dev@lists.freedesktop.org, 
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, 
 Mark Yacoub <markyacoub@google.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Melissa,

Thanks for the review and the detailed kernel context.

Note that I had sent a v2 [1] shortly after v1 that already dropped the
extra helpers, temporary arrays, and local drmModeGetPlaneResources()
call by reusing plane_resources from igt_display_require(). Patchwork
appears to have split v2 1/2 out of the series, so I'll send v3 as a
fresh thread with your feedback folded in (along with patch 2/2 for
connector Colorspace).

A few replies inline below.

[1] https://lore.kernel.org/igt-dev/20261115001855.2931860-2-gildekel@google.com/

On Tue, Dec 01, 2026 at 11:02:34AM -0100, Melissa Wen wrote:
> I have been thinking on the problems this patch aims to address and I've
> identified two, both on the kernel:
> 1. the cap hides legacy plane color properties, but as fair as I could
> track it doesn't reject attempts to set it.
> 2. missing property cleanup when changing between plane color props and
> colorop objs. I caught this issue when working on the KMS CRTC colorop
> support [1]
>
> That said, the real solution must be addressed on the kernel side.
> However, I still see the value of overcoming them on IGT, for example,
> for kernels without this fix. See my comments below.

Good catch on (1) -- I checked drm_mode_object.c and drm_atomic_uapi.c
and you're right, the cap only hides COLOR_ENCODING and COLOR_RANGE from
property enumeration rather than rejecting writes. I'll correct the
commit message and comment in v3.

> > +	if (!plane_res->count_planes) {
> > +		drmModeFreePlaneResources(plane_res);
> > +		return;
>
> As this cleanup always needs to be done, it'd be better to consolidate
> it in a single place at the end of this function. This way you won't
> need the `return` as well.

Already gone in v2, since igt_reset_plane_color_pipelines() takes
plane_resources directly from igt_display_require().

> > +		igt_debug("Plane %u: resetting leaked COLOR_PIPELINE %" PRIu64
> > +			  " to Bypass\n", plane_res->planes[i], value);
>
> Considering that the fix should go to kernel, I'd prefer if it was an
> igt_info() instead of an igt_debug... but maybe I'm overlooking some
> detail in test environment settings that might cause igt_info() to
> generate noise, lemme know if that's the case for you.

Agreed, I'll switch this to igt_info() in v3. It only prints when a
plane actually has a non-Bypass pipeline left over, so it shouldn't add
noise on clean runs.

> > +		/* Retry plane by plane so one bad plane can't block the rest. */
>
> Why not start plane-by-plane from the very beginning?
> I see a lot of benefits: you can reduce the code; you can do this and
> the previous check in a single loop; you won't need the first
> !count_planes check; you won't need the loop in
> commit_plane_color_pipeline_bypass() anymore; and just stop at the first
> -EACCESS from drmModeAtomicCommit().

Sounds good -- I'll switch v3 to reset plane-by-plane directly and stop
at the first -EACCES. (We still need the short initial scan to record
cap_was_set before enabling DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE, since
once enabled we can't tell whether the caller had already set it.)

> > +			if (plane_ret)
> > +				igt_info("Plane %u: failed to reset COLOR_PIPELINE to Bypass: %s\n",
> > +					 plane_ids[i], strerror(-plane_ret));
>
> It should igt_warn().

Sounds good for real commit failures while holding DRM master. For
-EACCES specifically, I'll log at igt_debug() and break rather than
igt_warn(), since some tests open with non-master drm_open_driver()
before igt_display_require() and stderr output in the fixture turns the
first subtest from PASS into WARN under igt_runner.

> Lemme know if you will work on the kernel fixes.

I wasn't planning to take on the DRM core fixes right now -- our focus
has been getting the compositor teardown and IGT paths solid on existing
kernels. Since you've already run into the colorop/legacy property
cleanup in your CRTC colorop series, if you end up addressing the plane
side in DRM core as well, please feel free to Cc me and I'd be happy to
help review or test it.

Thanks,
Gil
