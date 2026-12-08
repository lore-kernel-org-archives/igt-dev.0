Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0979F606A695
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gNb5yRQe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2A8010FE6F;
	Tue,  8 Dec 2026 21:30:26 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3268B10E734
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:27:27 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55c950b47ffso3932561cf.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796765246; x=1797370046;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6RS3SgMshjeXzUhZhhQpgEuXquBsJdfeu4gjpdqNHS8=;
 b=gNb5yRQeJOGBkoirBVVHKcczE+IslUXNbbPzCtsMYf5L0sE5My1dCZ8jM9itOmOAMb
 xqGkfcNvu4BmhEHnQ9glqVT+t8s/FgyF39+WJq896ior7d3bfKvOTX6fZMfvoWD5L9As
 6NPPuFs0LSS/vBwb3Hm1KwHsAHFQjH7Sn0+oF1vSO0N6qW3MvvrtMGE7FevBNPBkGqHn
 YIE0xmtrJGyE0YgSsxy1sdoz+dWTMq28+u6Y3Cs1YNDYXHtDplfkvxu2YTZ6dXgYKrdh
 MSUbGGudKqpex6yJ5/6RMZFORtnFqR8uLU1Xcilxv91D2qnGUytCCKJzApCJ5CSCnv1z
 21Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796765246; x=1797370046;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6RS3SgMshjeXzUhZhhQpgEuXquBsJdfeu4gjpdqNHS8=;
 b=wRdIMyEqWE31WKrBnf/0AVx2O44GlqJTl7/4vPK5rarXEUuqQEAnIcaFs+ocZeX2YZ
 pR0eYMU3tizMYSwtzWS6P3umlZYxPNnnmxOK6ThZIoDM7kfgJNCksvpBb67E0rcfuuqG
 YteKQqLgXll1TszfdTFU9QnOSZsn06WXlKx+3ewWJzXgAxKxMRFMwrs10r7BG6AyJHXe
 tHyWUsiPANXsD4bKahI45d/Bv9czNWR0T+y9EY1Q8S4V09EQr03UStbfwqpfa1W1Q5e0
 phpFeUQm4SG+eSaai5ydu8DBe0EcSAvJUfD/TyHZjDx61y69LsUIdeEPaippd1X7jMMe
 S0Hg==
X-Gm-Message-State: APuU4Z/+Oq88g56x41XegzVY/9xNUR0bRW5SkW07Pj1oBUAPRHWDHf6T
 mVFPrUSgDQFYRMp6oNZWOm2SpbrTaWKND0bo6zMV6veputL+dgSsF79DvJU1P8+yHBVZKF9WIiS
 DZldSqBnAIYHVJA==
X-Received: from qtcpk7-n1.prod.google.com
 ([2002:a05:622a:a8c7:10b0:54d:80db:e558])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:1f10:b0:55d:3254:6253 with SMTP id
 d75a77b69052e-55e7d9f4188mr5659541cf.42.1796765245879; 
 Tue, 08 Dec 2026 13:27:25 -0800 (PST)
Date: Tue,  8 Dec 2026 16:27:24 -0500
In-Reply-To: <20261208210124.1709674-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208210124.1709674-1-markyacoub@google.com>
 <20261208210124.1709674-3-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208212724.330951-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v3 2/3] tests/kms_plane_multiple: Fix FB leaks,
 seed, and latent 2-display bugs
From: Gil Dekel <gildekel@google.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

On Tue, Dec 8, 2026 at 4:01 PM Mark Yacoub <markyacoub@google.com> wrote:
>
> +static void test_fini(data_t *data)
>  {
> -	/* reset the constraint on the pipe */
> -	igt_output_set_crtc(output, NULL);
> +	bool need_commit = false;
> +
> +	if (data->pipe_crc1)
> +		igt_pipe_crc_stop(data->pipe_crc1);
> +	if (data->pipe_crc2)
> +		igt_pipe_crc_stop(data->pipe_crc2);
>
>  	igt_pipe_crc_free(data->pipe_crc1);
> +	igt_pipe_crc_free(data->pipe_crc2);
>  	data->pipe_crc1 = NULL;
> +	data->pipe_crc2 = NULL;

nit: igt_pipe_crc_free() already handles NULL and closes crc_fd, so the
two igt_pipe_crc_stop() calls right above it are redundant.

> +	igt_display_reset(&data->display);
> +	if (need_commit)
> +		igt_display_commit2(&data->display, COMMIT_ATOMIC);

This runs outside igt_dynamic_f() inside the igt_subtest_with_dynamic
container (in both run_test() and run_2_display_test()). On 2x-*
subtests (and on single-display skips after prepare_planes() allocates
an FB), need_commit is true while dynamic_failed_one is false. If this
cleanup commit ever fails, igt_display_commit2() calls igt_fail()
outside a dynamic subtest, which hits:

    assert(_igt_dynamic_tests_executed < 0 || dynamic_failed_one);

in lib/igt_core.c and aborts the test binary (and even if a dynamic
subtest already failed, longjmping out here skips igt_remove_fb(),
free(), and all remaining dynamic subtests).

Using igt_display_try_commit2(&data->display, COMMIT_ATOMIC) here (with
an igt_warn_on_f() if non-zero) avoids asserting or aborting during
cleanup.

> -	create_fb_for_mode_position(data, output, mode, color, x, y,
> -				    size, size, modifier, max_planes, &fb[primary->index]);
> +	create_fb_for_mode_position(data, output, mode, color, x, y,
> +				    size, size, modifier, max_planes, plane, fb);

nit: create_fb_for_mode_position() still paints the background at
rect_x[0], rect_y[0] rather than 0, 0 (or rect_x[primary->index],
rect_y[primary->index]), which also assumes primary->index == 0.

Otherwise the leak fixes, local ref_fb, and 2x seed handling look good
(verified tiling-none, tiling-4, 2x-tiling-none, and 2x-tiling-4 pass
on a 3-display xe laptop).

For v4, also worth Cc'ing Ville Syrjala, Jani Nikula, Swati Sharma,
Karthik B S, and Kamil Konieczny.

Thanks,
Gil
