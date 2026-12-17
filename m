Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08EF7606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U7FvmFJq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADB1211323F;
	Thu, 17 Dec 2026 16:51:12 +0000 (UTC)
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com
 [209.85.160.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F5BE113229
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:46:00 +0000 (UTC)
Received: by mail-qt1-f176.google.com with SMTP id
 d75a77b69052e-5605ae666fcso10621cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:46:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525959; cv=none;
 d=google.com; s=arc-20260327;
 b=AoVsM7UIcXeRBH+sbFkSfwtXggq6Iwb4ji5Sg3dl6Epy6hyPXg8w6cI5AFG2tMCpKz
 wO5F6jymU7CpEGgcQr7AY/dmpPWc8z3P0rZovQhYnUZc3y4fNSnOsZAWelF+UjoNUhiR
 C1K/BdgqlakwFt1wRwFOjnpVeXthAQzpOXuU/E2E7exF9zQ88r2oFE/RMeInI5F6lLFZ
 TkcPJJhhbFiiQ+/mYYZHnh3gK1frzFusJowKhV4Q1dHY0ve6Yt1Hs2IY2R+WMSvyegNQ
 vb6PJ6Ilqv/xrAsG2ysh2LVEA7hIDtaCSa+pdWIrOEevbsZKRa1tzvOsFCX7lkZGI5op
 4FVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=YcshUXDIOTJRdqNDbbfiRkuj28JaVK5gkF068Lyoskw=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=B/8ngD5dFsgQmWqv6FNxZOSCiZRfDmv3ozHd3hDx8z7X2Xga9WvtRRzKKSr2IexYRf
 jaaES3utvngA/SOr12JPL6WX6dAeaWUlCcqHE42l6j5sbKaudLU1XSPl+fw+3Go7nlg9
 01dINr/E7X3wawDfQEfbbTCDiZqb5M0UiXz/z955OhO0y06ss3dy7H0bvqiGbP+wtkrz
 M2PuqzXx03O5MAm2Kim2LhYua2YN4WCzXdBWU4RVSdiFU6+bZE9UNjoY5rGvdVT1xFxh
 wcilUoQ7Q5LoSuN0xHqFXogN1DqdRa60briBZTXlu5plRNRoyxEDqOPTKId3Pfd+Hbcx
 G9OQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797525959; x=1798130759;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YcshUXDIOTJRdqNDbbfiRkuj28JaVK5gkF068Lyoskw=;
 b=U7FvmFJq7lVoMvvuoyAkUoe/M+ASe8vcUQCRe3HUGIZw7KMU15DNy9Fc60J7Rre/iZ
 +RslNvq0PNBZhoDYrVXWgz32RPlCFQbiB7uh50d6v/4ZYDGb/54JhDwdw0VAVBdlLnzS
 iO+Y4mdIBNLVhAyKJKP1uV4tAmJNs9hfMERxe6vwYjpShpoHmJqpYNMUoJno1/d3cYqZ
 BDxh81Rj5Xw3nnx9NapU4zxuEUCdRxop7igIwL/00uvcpM5MKD+ykmvr7AaXewbSuGLH
 Qj9DIIJ4sNOmwrl6k/qQD7Ehe8em1LVB838j1q9FlL8jLlWy4IgJKsy1AE4bbA1NC+Bc
 Bw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525959; x=1798130759;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YcshUXDIOTJRdqNDbbfiRkuj28JaVK5gkF068Lyoskw=;
 b=b+xx4ocvNeAggIO8JVmK06/5+8qmP3cibEekoQNWQGYXt90Hc3ZlyH/ynrHHOFiw72
 0wVCR6QizoI4OKNf42VVJJLLo/fUbnJMSQdapurUP4295qcFWLT3ckql08Ii0ePgMBWm
 c0N7rtrTrdNdwsxljFFTJXdaKhfw8+RdcRI55s29T86m5qYVAEWKDsf861culI06XVkA
 sMk+pJXDQVcT0QcnhoMz1Y4u3HHl/6zXPks8Uny5RGjk053U6XtKm+sN3Hl5aGoN2YG9
 pkfpqIASilocCMijP/v6AlAFTlA4INgwKer6tlZ5D7xOVqB1+EWm6Z30WDo5mC+Y0Qd1
 hFXw==
X-Gm-Message-State: AB4q+uHUWsKS6oq+WwsQzFpD2HfvZLsQBdEqod3FVKt0m4hLd4tzPm0o
 eITBYSPYti9nyG4zEhhVdpHv9uMd8EH+rrLlB5a9kX1YNqbWHTzaqzQq68Ueg8MuUCmATYNvh27
 GPHMagpK36AloSpNXvZaInPW8pYEpz1jNOQT7R+Ru
X-Gm-Gg: AZFdTZe2lqt+dJPLWMJcgYBRJr5F+wWxfDy+8w+uXKdWudkgEL2oneKRzrSbKPOuNvb
 3lR7/qt4reMnaPHNa99WJMhdq0iFF4Eq41iVUCqpYIeFJCJmdkYygw+VXW6Zn/Tr8OjejI0xKkV
 VY6T0MX0iW/0f+8dgNhjbaSmD6B6exVQof9HySNJ+TItRxh9ks8nuEs9kSZqMtjTp03jWbyrCm7
 x1tq7j6F9pmgQVbnsNOo/jhnfyGPt12CP7/6hj0IJy88BypGCo0agqzhS/nKbxeOXYnSf8VCwLr
 +frIDE/X8AwwvU5gJW7iuanT+8949VYmLWwl4X3Tunju32sMI2fJ+QmDd6+oiUjtPqtTga7iIFb
 iChtkwPyhSjUnUTR5t8NHelGKd0YbypjfLGtyG3JyB5a3WoaJAtoIyj7SCy/uEqcl2heAM1NSQP
 pT8X65lTvZMTIu/kjNUjlVS+kFsRqrXXkZwNQpIAOzRdo5pBGS11ViRg7LjxTWBuY=
X-Received: by 2002:a05:622a:4cc3:b0:55f:9c90:f80f with SMTP id
 d75a77b69052e-5605ab6d7a6mr552521cf.18.1797525958588; Thu, 17 Dec 2026
 08:45:58 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:45:58 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:40:52 -0800
In-Reply-To: <20261216203436.1998960-3-markyacoub@google.com>
References: <20261216203436.1998960-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 08:45:58 -0800
X-Gm-Features: Aa3M54oksSCbObI-9_BEtrxSXqW-QSSmKCXLM92NJ7qluMpovnlm3Eh-jQ1dC-A
Message-ID: <CAF60PtzK5YM3J4hc1F1E22ZouBdj8ZUeiPHK00=t=EvRFP6wxA@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/3] tests/intel/kms_color_pipeline: Fix non-Intel
 portability assumptions
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 16, 2026 at 12:34 PM Mark Yacoub <markyacoub@google.com> wrote:
>
> +	/* Keep a backing primary FB active for drivers that require primary on. */
> +	igt_assert(igt_create_color_fb(data->drm_fd,
> +				       data->mode->hdisplay,
> +				       data->mode->vdisplay,
> +				       DRM_FORMAT_XRGB8888,
> +				       DRM_FORMAT_MOD_LINEAR,
> +				       0.0, 0.0, 0.0, primary_fb));
> +	igt_plane_set_fb(data->primary, primary_fb);
> ...
>  	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);

nit: `test_setup()` runs inside `igt_subtest_with_dynamic_f()` outside
`igt_dynamic_f()`, so `igt_assert(igt_create_color_fb(...))` and the
pre-existing `igt_display_commit_atomic()` (plus
`igt_assert(igt_create_fb(...))` in `capture_ref_crc()`) would still
abort the binary via `assert(_igt_dynamic_tests_executed < 0 ||
dynamic_failed_one)` if basic `XRGB8888` FB creation or primary
modeset fails. Acceptable as-is since those only trip on broken setup,
just noting for completeness given the other dynamic-container cleanup
in this patch.

> +	if (!kmstest_get_property(plane->crtc->display->drm_fd,
> +				  plane->drm_plane->plane_id,
> +				  DRM_MODE_OBJECT_PLANE, "zpos", NULL, NULL,
> +				  &prop))
> +		return zi;
> +
> +	/* The staged value is what the next commit sends */
> +	zi.val = igt_plane_get_prop(plane, IGT_PLANE_ZPOS);

nit: The comment mentions the staged value, but `igt_plane_get_prop()`
calls `drmModeObjectGetProperties()` and reads the current kernel
property value rather than `plane->values[IGT_PLANE_ZPOS]`. You can
also pass `&zi.val` into `kmstest_get_property()` above to avoid the
second `drmModeObjectGetProperties()` ioctl.

All the portability and failure-path cleanup changes look solid
(primary FB backing, `cleanup_plane_test()` rollback on failed
commits, and keeping commit assertions inside `igt_dynamic_f()`).

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
