Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727E1606A329
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=imJdAoJt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 215F51132BC;
	Thu, 17 Dec 2026 17:45:32 +0000 (UTC)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com
 [209.85.160.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CF111132AE
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:41:23 +0000 (UTC)
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-560369c1dbbso48581cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 09:41:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529283; cv=none;
 d=google.com; s=arc-20260327;
 b=nWj11qiZ6YspDdW3kh78OYEIMkone9VuRZJWrf7SUdYNTrM7ppnv+kcDTL2RShlLXm
 +dyI92R/KJ3jvnGH+24Aor81Rs+qlVLWJayINDSZzAD+i/celrbiViN6Dl1zmDcdNgeq
 svItPVBKolm8fb2/T7HikmIrI+uGcJ9sUT3opvOP6oH4xHzal4Q3QsUpk2UPV4gE4fBr
 q8coy2Z4EgbLMOT50GCiV4A+ZM7UkLxZVncRq0GJSNPmUxtPFvG+dSrKpLfG/rsVwz+s
 1dn+dxIHt0g/+D6GFDwc7VOiOdvmqdeIjBBo/sxDMNgGVETAQo34UoWZs3UPef79YA2m
 ml0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=4TNATFGoRhCzsviE9JbMKRuPq3hhWqu88s/M7k56znU=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=hGohN8pMFxKO0qsnc62uHjKQ29w5Qd7R1j0vImux0Rm70gKpglLgJrpmVhP1y0rLh6
 lro2p9D1oD7nHkIddg4vDQtRTjBvfGun99LINWFwf8O330A7aGjLIRPPEzInAx3gywKi
 KcZnk8jDcb953CVkZ96PCXTRjIliKSLr+5pKwpzjYoqB85+gUxbYoKkYxOgyoBg3F0Fb
 D3y2zS9tibyWIGTi6pX5UmLOTYy29isEenB8zwc+NBAi+kX72BQcmYKKF6SkUgB+lQTl
 6KKG/ui5N/MpatU2TOuxB+hMktRbM0c03ECsGCcUvZD0b+40kDCJLxXkbMFNtWSwKt8b
 I29A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797529283; x=1798134083;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4TNATFGoRhCzsviE9JbMKRuPq3hhWqu88s/M7k56znU=;
 b=imJdAoJtfce7VMhhkQlSJZsnO5ANfcxUGo3UdLKx3fXZcuSfrYAS8bp8V0YXJc+h2U
 kixZrQGZFQ0LPMAeQdLttEBaPpUOmcl1adzbMiC9kym7cyR7rO9L/7cekq4SXGSxArkQ
 xFP1+xrzz4PF3ATr+juJSfJCEvlVNOc22Z3B9DbDpaEOxpy6SLZnKINCb4bkBlCpEQ8B
 3Yfw1acOPlH1GfKZH57YmmCUA0USN2MFofSe5uW6up1a7NX2ktw3bvbH0c3mVBUZt/4L
 9SlXZ5g0arccMp1z9z4gl/6St7am14ayzOG+G2L7V3i24TLuJb6UGvCIFhqFuoyh/qNd
 wx6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797529283; x=1798134083;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4TNATFGoRhCzsviE9JbMKRuPq3hhWqu88s/M7k56znU=;
 b=bPx31cn+wMBKmQBNl2Cgv3AuijQuuo8DJWMmVIlgv6l49Ab9aTbsGQhoLzL/eyjuUw
 TMUSDy7Sy4ts8pQFCSMbvaZ7OfrJbkisXSVBsgUfUzpI59oNV1GNdr92llRyPvHBZZFR
 SftvedduYEGPvrTvFMA/2VCaz91KVeODXgj8xsFDMOugCJT5x2e7c+cN21ypidiwvzoA
 SHT7yuATXwKYlSat8dEzjNto3r514A/pvxVZvxGbxr7Pm50vFan0MTCWwbAp9ipJFqk8
 XYbmgqpWwEJm1hoHUFuX2KFPxwdYztIHRMiq8ReiJDuTKcsBNVVQ0vTXNt3JvRSfxp8n
 Zkbw==
X-Gm-Message-State: AB4q+uGRoDD1R0G0nVXjzwbE2ol+3GGX5V3VAmP73pl21+hQpQCK+TaO
 XwrUbbiifBdRM+7KIbH2ZBAQXJwxs8qi1i/CA4Sbt+P5NI/3nqMNZyDBRGDhG1+y1kidZrENeLM
 MO9vkLGqYqkxlSI0yIat7zcMXMGc4jloGsKEdLWBB
X-Gm-Gg: AZFdTZd6QbGRZCxPLbJENOcIQh1WY9bOA6dXX8zhecwo7JsGsZb8W8AxF+AsVkEBVqs
 XBJqfSxHOwtnHVcSCsMN/BFeMpNobX9n89p/MwQ4YNVHB/OEwmrNTENuWcwen6mWrOpvXZC0nd6
 caO1TdemE7GrVFFGwnBOHF02eEqzPpAdSDLdhFhU1GVtG0fwmcaKjKbaHBZJCXIHJd4iAxCaJ+2
 TjhewDQ/VnLpoymrt7E3zyv/o6EXTWit2sDSHRhm1Dp/o0Ulla5dpcl+NjBzEoYGx+hDrKJ6Niw
 66KYszjHlN0m1G75CtyjIXzSt4BN1yLwyjiRbi70aSY3MmB/+bmcHTKHa8AorGvZ8rXRHYIj9Gz
 yN2e10KlDyG+UT2v+go54Pc9OVys5/d/T3SZh6VpVC/tBH+9A7GbRn80mOYnatZduOeP0DOLDwe
 s84RyEXz2it1xrdR9CU6LC5f6bm8E4E95r66dhBYKUtA==
X-Received: by 2002:a05:622a:2516:b0:55e:acdd:e93e with SMTP id
 d75a77b69052e-5605aba8c28mr1129381cf.8.1797529282294; Thu, 17 Dec 2026
 09:41:22 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:41:21 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:30:53 -0800
In-Reply-To: <20261217165618.1354888-3-markyacoub@google.com>
References: <20261217165618.1354888-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 09:41:21 -0800
X-Gm-Features: Aa3M54o-aM6urphkxTGd26L5M2tOBRi2zPuLdnpEbeHF1doXPdkYjXQ3jeKCLvQ
Message-ID: <CAF60PtxuFg8WxLSP6yg3fzqr4saa1Fjt0DyW8t4FLBJyMn6d1g@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/3] tests/intel/kms_flip_scaled_crc: Enable linear
 subtests on non-Intel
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

On Thu, Dec 17, 2026 at 8:56 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> +	/* Committed with the primary fb below: some drivers reject a CRTC without one. */
>  	set_lut(data, crtc);
> -	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
> ...
> +	igt_skip_on_f(!igt_plane_has_rotation(primary,
> +					      flip_scenario_test[index].firstrotation) ||
> +		      !igt_plane_has_rotation(primary,
> +					      flip_scenario_test[index].secondrotation),
> +		      "Unsupported rotation\n");

Verified `plane->rotations` defaults to `IGT_ROTATION_0` in
`lib/igt_kms.c` when a plane omits the `rotation` property, and
`igt_crtc_crc_new()` does not require the CRTC to be committed before
`igt_pipe_crc_start()`. The CRTC/default-mode loop fixes (`found` +
`break`) also close real non-Intel bugs when CRTC 0 is unconnected or
multiple outputs share a CRTC.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
