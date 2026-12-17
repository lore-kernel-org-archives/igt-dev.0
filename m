Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE45E606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oa1bmFKX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C33E113244;
	Thu, 17 Dec 2026 16:53:17 +0000 (UTC)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com
 [209.85.160.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C835E10ECCA
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:46:04 +0000 (UTC)
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-54492d8a988so33091cf.0
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:46:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525964; cv=none;
 d=google.com; s=arc-20260327;
 b=XRceDyKXZCKvtbRpf9bjQI9sOhBye3dxswatKRUZNQEG7oao8nydwwwF3CPJFGCI7Q
 0+KFmYBX7l+A7flRuMrXN8xEIElHSdsyyKaaZz3dAQ8xnXguxdBzpyVAcgttVoytFVow
 KeAUh2Xaa2wTAdKSR3FsiKfwe3mzPQYsyJ4SciJshLNqwgcJmGYLrzl6bYU6HrNGtAx6
 tWwenlAYdCTmxAU7JeB78Fn6PU1vRAJZiavc/2BTrHQ/1nNgQ9gIaRvjiMIyIJi83g9f
 02rxlfus+be5R9cJ1UwgQbYGSzViFYtJY7A/WBeV/CjLyVcEzxL6Ted8nGCjtY29fYTo
 xrzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=0h0qMWdUyqfWynCJVyrwUGuJdXUSx+7GwUtZhpSHCiw=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=gkbSrL8PtW/MXmpcX1IyJKLZGhpPmSH/z6/5N6skeGEu5S1cX2rFUgPdofZQhJ6FOR
 S9YXvvZX3NvmiyX1WAQTCuS/NX3Cm4QqR3/HtTLSmnUJTwPL2klkPsKRAeeOAN0nPwvz
 PKqkhVqJn0Zhj2WUuwfPqy7OWntzhSgQK0btULOwmNhZg4BkoJleBU0coQ7Nwr7zQYn5
 NFMokBvhEP1YPOa0o1sxagW/2x+cMCUgi2Wn2cc8Doh/2wOZuGBL+T4kDV+VS8xejXOh
 E6B401/GwcqUDuVcc33qhouVtgjpHLohKli4JPUb3qD9TYnD9MqC0Rbe27kMSzw5sDKz
 HlZg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797525964; x=1798130764;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0h0qMWdUyqfWynCJVyrwUGuJdXUSx+7GwUtZhpSHCiw=;
 b=Oa1bmFKXjQKXcqI5pHMgpzdCR9kug/OM+0ry97bEOp6eL7MvS322dMq2EzIvEv51g5
 ENzheT5avVvIJlOp9pg+0Jt044sTEDMRAL/S7NTU+LolP1X53rm5VU+vCP6qzv1AjkJ1
 wKRZ9YtyZkvC5fwxxXazw7rT4Rw/E8I2VnUZPN2NmYiajS4rAgEgQ6OVQJskdpOEsxZj
 YbLzrw8XvfCCkGaC2ZT9Q61MAg2DUp/Gxkc83ZJTAKUNGDqaqLObTGYJEZtYQing6tCX
 iAqaaBSYEtz2JWhLTpEOBHwe0pVumaFsNJeRhsFCDpNkHjhoCRjWcMuX96algkkAIxmW
 Em6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525964; x=1798130764;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0h0qMWdUyqfWynCJVyrwUGuJdXUSx+7GwUtZhpSHCiw=;
 b=o7aDLdPIgwOdQQzxXpIcCXF+8f9C7rGpwonvkdew1dS9TldK7VSmiGKYinvUH+T3WG
 vtXi07J+0x1qoFfh1mLL1tzyM3A/0FqxtQXgZeqdn0JPQK9gkGUH6EAY1WVxWKzoOfhg
 Mx3KWgQOUuPiXPH4/AM8bH0Saf3D6y89rpu+PUQm7X7B6Ny1JObfbosmhpXvnJH595Ev
 i9QuXklnuxk8SMTmI4S0K/2rTtzqsDa1vqIqXp8aLGqQEKBLfluf2Cf5DO/h1S7ATHK6
 /pDhL5vjhoSOlQp6jHObs01HanbzcKxOZDcQOrqgRv1V36me/cx4mL1jNbKRkyTWQZiJ
 LasA==
X-Gm-Message-State: AB4q+uGpX+MaXhsuD2hhMeAQOgm6O24/vVmcLKzBCeT8faoy6IJro1ap
 Pyr6iMvZ+pO+4Sp8p9sW/Yfu/1mm8qc8mTNsRm6LI1YOlRw2VR4E2brbhaMhQe5FdR+RofNjQUp
 QhBdyvwzXmFkBFunQHZHwbc6hbBlSl13+MggrVUkyOeySsLtHFo1oezku
X-Gm-Gg: AZFdTZfATQAFIzr+qAsfUcaRzhraTWyFG7ZeQpNDY5M++JKhxqqlmj8mB3nXMLcdwEw
 sKg9IKvJngj2llO9nbjoN+DeRrUysx1FXtvl/nQQa6be4nJO3FcIl99bQpYA8b2b/UrOY62xQZy
 0+bCeOEoN3PJzJjJlCH3Xx3K1b9/F10uNtBSyguJWzA+FBwxFQVrU3cI39jh4G7hRKSE8GIDeJP
 /qiD2QUbQd+5ULZMO6Inqr4Q5z8/B7WQZ+VdwhIXjo0UEFk/2PX81jJFSgOpOz9GV0iF36tKKjn
 g3JWEpBFP3WCt2JpfsMc7KXLyy9FXG2b+hRZHpKpcqtuma1YFPtkrAcvYpaPpXGvXGYj/gVQ739
 1Sy4QJDJvZ8AJ8j1OCPLsByvteFaGEOQL5rqjRy9OuqmvynszQ+F4aahStsqcwaZDh2b4HDn9XA
 +iEmQ7Z7mMBNjVcywrn5gDdyvLpsjhJWJjdqn+DV0ICA==
X-Received: by 2002:a05:622a:4d90:b0:55e:ddf1:a6c0 with SMTP id
 d75a77b69052e-5604af6c2admr12291281cf.30.1797525963203; Thu, 17 Dec 2026
 08:46:03 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:46:00 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:20:01 -0800
In-Reply-To: <20261217143523.2607764-4-markyacoub@google.com>
References: <20261217143523.2607764-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 08:46:00 -0800
X-Gm-Features: Aa3M54onh6KuVCJ0X9QEnaip9RHgSN06j5otgTEJPbR5dpBCBeMS5KHjrCOoi8s
Message-ID: <CAF60Ptxf1tdBn-if0THFdjCNkRBwd4yxVmy_0fruyC60H+XiJg@mail.gmail.com>
Subject: Re: [PATCH i-g-t 3/3] tests/kms_vrr: Allow seamless VRR and fastset
 subtests on all drivers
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

On Thu, Dec 17, 2026 at 6:35 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> +		/* Same vtotal as the start mode means no switch happened. */
> +		if (virtual_mode.vtotal != data->switch_modes[HIGH_RR_MODE].vtotal)
> +			tested = true;
>  	}
> +
> +	igt_skip_on_f(!tested, "%s: No valid virtual mode in the VRR range.\n",
> +		      igt_output_name(output));

nit: On panels where `HIGH_RR_MODE.vrefresh` is rounded relative to
the exact pixel clock (for example 59.94 Hz advertised as 60 Hz), the
first `vrefresh = start` step can differ from `HIGH_RR_MODE.vtotal` by
a line or two and set `tested = true` even if all other rates are
skipped. Comparing `vrefresh !=
data->switch_modes[HIGH_RR_MODE].vrefresh` (or counting tested rates)
would avoid that edge case.

> +	igt_describe("Switch to every virtual mode in the VRR range, from the highest to the lowest "
> +		     "refresh rate, without modeset.");
> +	igt_subtest_with_dynamic("seamless-rr-switch-virtual-top-down")
> ...
> +	igt_describe("Switch to every virtual mode in the VRR range, from the lowest to the highest "
> +		     "refresh rate, without modeset.");
> +	igt_subtest_with_dynamic("seamless-rr-switch-virtual-bottom-up")

nit: Both moved `igt_describe(...)` lines are 101 columns wide.

`commit_without_modeset()`, 64-bit `virtual_rr_vrr_range_mode()`
bounds checks, and keeping `lobf`/`drrs`/`cmrr` Intel-gated all look
solid.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
