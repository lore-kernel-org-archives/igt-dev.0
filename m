Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4176A606A327
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 15:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EPJR8c5S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA47D10E0A9;
	Wed, 16 Dec 2026 15:47:37 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CB5410EC49
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 15:46:03 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-54492d8a988so2021cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 07:46:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435962; cv=none;
 d=google.com; s=arc-20260327;
 b=Gdvmk2tASbaTy2s6zKhgYhpZiemGXlI6EDy26Lrg3fCBp+JqlQ3/TScEOwfbYApsqd
 KPk2xlynf2OKDr3ZEaXhus6mTjlL+K/FprucvVwT+tRyPhbt/6WD/SV8xf6uUgR6aWQE
 sSonREpLpMDuNJH6bjDDA5ExPW9F+g+su5urTPIcYFerXqLskTUEg3cB4/BaHywrz2P8
 8mYo/Jn6rzZWKdc0OrYoC+c3Np15LAovuoL73EFZnio2BjPRsDiarSjDO/EG1apbGXpm
 ajD9SI63SMaABjWFqOhIGD4YEVvYmyy1duFSsWTdG8jqP3hsNTiBKXWA59KCwunt65Ig
 F2vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=2sEj/YsHv0CNILNc9zRRkxIh54fb4wOoRCvRwETAI14=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=JJY3B5Og125IMGnBFiYN17JsVfxZAo5WPLpeszJdnT9w7yKyjqtTAm3z8sONphezmx
 A2uQZz01UEcvIUaGRz5ltqRt/ybOhmienxwMbm0r7MS4JZgwunCD5OL+Iyes4o4fu3ov
 kgAz8G7mmNksmHk3DxGXAz+SK7K8G19VnZBzovzTEVajE3jy/M7VhtYKtCKmGvk+gDKp
 gXsry9hQuzn8RNP3IVh45oFMmv63g3bFng4xpmWGClAN9CWWiZ63tn2dA9gTZO849h+x
 BTuGxMw3rogu1fa4E/evDDLPisA7rDZYYfBSAi6nCrustIwnwtBZntfVSFUALCPAO1eI
 MCjw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797435962; x=1798040762;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2sEj/YsHv0CNILNc9zRRkxIh54fb4wOoRCvRwETAI14=;
 b=EPJR8c5SWOShsrv4/uEzDmGI7ruBRwBxgX95Gy6FnVKzn8aW4JjIJ/LrLCDiLzlLnT
 w902mtf40btGQA/37BGcPjN+dSB0Gjz6RIhMNOYt1MfEFXgu9ZDdyoRmOzvDClQY9fq1
 bvTvtDV4u50sps+6fdwPsGZBl/Ts6GRs9iWIEcVYAyGoyZbMC5XH+vnuhYWYUunjrSnR
 D+IdVnZKb0BvD2IUp0GdYyLu7BMhbZcJa7o15zojB6DXK23E3I6vUm+DGtbcUTktfrit
 bpky2lf8rN43xDjUtGyAJx14q3bwjH/aHx3y5snzoJpI8rUkm01LHTBep3V90PB2c+me
 pt+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435962; x=1798040762;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2sEj/YsHv0CNILNc9zRRkxIh54fb4wOoRCvRwETAI14=;
 b=xZk0Ipz0/WtR82KThbwOLgHZ7KL6+E7TYTne9FMzC91qPoCHEcZ5dL7+kTSAKAbGS2
 hSLDCLAwG/ZvRUcXIXZ0u8YDAOpB0UYyzhnVzt6dVVeHtUswIRaUWw12BVS6TcQTfJ/H
 icuc1yWMkpRGuCsKgSrqN0Bxq0yblebqI4OqGOTqRMyertbqWauJ9C2MecWL9F5X3fXk
 Efzv/8ScsZ0o+gI+ylmWcslXboAn0WVvCC6HidayCMEpl9mqamtK7nZCY6mHJb6NgBvB
 lVMSxEmsFzkd52uZveqeVaApVbHUVxN4vTrhifa/GyTuKt93a/vFGwFNFjmMk1xZKIUO
 p5pg==
X-Gm-Message-State: AB4q+uGzVBry+QGzdoYhDDs3kwX5F/tscHQ9dPsAvbm0pMYO1H2xjLF1
 6UMcdeVhjJFJK4JQr/MsaYHSa7+rtC7hDiH6M8S10P0T+jEZuwGeDqLjuk/pjTettWRuEfi5EnI
 pCfRZAe+4E7owl0UI0E2yVPUocCmqkhAuH0TL52MB
X-Gm-Gg: AZFdTZe1Ci7dfovNGY7GHZqfIYrce7bcHQLVkWx3KBcPYuH7iBGklmtGF+K37xv5W+F
 9BHvbf90HjMUpM8Cs8t9oe3uRdYpA7sO9a1e900JhLlItrpGyC6hIXGhhEIRaXonoZIvUhWHkim
 CRXAGNbFpJ/kzl+n4f2NKQCsIW3Yki66OEtSnZOQsscJ29ndhMOHCUizhVLDrulGNKJ5kkPyy1S
 WWDEUmHrVhTuqZym+hN+R4LFXDUqcB+SYGbnEs4zYq3F4B+/wXQXtndmBEa6O31Mdq0iKehSi7Z
 JjOa4R9Mw/+IL8c6JjTsd3+gTXWu0fKxFu1/771eWreSSUU0doMcJFKkpbNrmc8HA3+DZ1drPfk
 2Nw0yZdf/vS2L5NI/ONvMI5vPsGtAugxXP8YmsWx2xu1aKgXKMkhnYhEngzEriifsgPbE688JuA
 xSY4yp+IBZTpR4jgD0+WXeyTnql5czfaQwbZvBME6bw1TyKtPCk8Kbf1xy85zEd9E=
X-Received: by 2002:a05:622a:a0c:b0:560:2880:858f with SMTP id
 d75a77b69052e-5603e3ea241mr11497761cf.29.1797435962036; Wed, 16 Dec 2026
 07:46:02 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 09:46:00 -0600
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 08:54:51 -0600
In-Reply-To: <20261216142758.3713717-4-markyacoub@google.com>
References: <20261216142758.3713717-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Wed, 16 Dec 2026 09:46:00 -0600
X-Gm-Features: Aa3M54r8s7s0A2qPjhNaRQhr9aB1HWAxfZHjRQaurtDxEJQTm20_f6PeFyeC2SU
Message-ID: <CAF60PtxYqUE7xO9ehdFbq3ySLQ8u7bLijM_xeDRoH7638r0HpA@mail.gmail.com>
Subject: Re: [PATCH i-g-t 3/3] tests/kms_hdr: Skip unsupported formats in
 test_hdr()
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

On Wed, Dec 16, 2026 at 09:27:58AM -0500, Mark Yacoub wrote:
> +				if (!igt_plane_has_format_mod(data->primary,
> +							      hdr_test_formats[i],
> +							      DRM_FORMAT_MOD_LINEAR)) {
> +					igt_info("%s: Primary plane doesn't support format %s.\n",
> +						 igt_output_name(output),
> +						 igt_format_str(hdr_test_formats[i]));
> +					test_fini(data);
> +					continue;
> +				}

Matches the format and modifier passed to the probe igt_create_fb() and the
downstream test_static_toggle() / test_static_swap() calls, and test_fini()
cleans up pipe_crc and display state safely before continuing.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
