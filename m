Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE071606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l4Fjd8WB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E30F10EA1C;
	Thu, 17 Dec 2026 16:47:06 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 800421131FD
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:45:59 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-5605ae666fcso10601cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:45:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525958; cv=none;
 d=google.com; s=arc-20260327;
 b=T4I3vJaqv6ve4OT1TMnRaeHoC4mCt/4akvT+53Xaohpt8V06z4hMeViLVv/Ho63wDr
 KcrGwTERdaT53RbAhNS679HRczpqInqiJm+SN3SvCwMnbKxnrlWGMTvm4fAMXhKWY2WO
 iP62A9aecDSv7D5TDYJ0qHTjcEUNt//t65BJANuVpG5D5aGO+vv3JYTOYyI2QN1+dg2W
 KMLJBj0ZERiT6hD8bsn9yuobWzrWeJ58KSuu4PVAqhkz5tAUARTDLHUPWqAWcKdee7Am
 g0WXnfkPP0k/hWV4a0VBKtqn2WbKgvZwVGMxaJphbbFZ2oJrMPoiimwVZTAWlzv1sKNQ
 hxtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=/ulBMgmfbwk3sSfrVzbzzaTUCAX2FFLDTcbvyTi2APU=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=s8BffMKmiXvqwhvaJ6ofrCZupdUgYR+88ZhMqLLiA24zRFKK2IdEsEXkxl1Fv+RQo6
 2zG3r/RhO0/HN4qxCql+IhMDHy0CpdaMOCHf2vvl24M6dZAoE2H5JfZbg+vT646RrNYJ
 3qWuq9chFVc5yM3fsGIb2/nwpxIbm42Rz+YJDl0wl9DDD8XK4Z8zEpnRh7rjBDJj/xgF
 RSNG+zTOQW+vlCB9pZd1L7IQyj3Yk7CPWsoP+FNW/7uuYRFQo3ivvjyPpDty6z9j3IUx
 xTLiCj4w5KaJq942OcGVlwPtpGSH5UlAi6rXtNruZV6H9cz0RpzZITxlNwZWuUOd3hq/
 gESQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797525958; x=1798130758;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/ulBMgmfbwk3sSfrVzbzzaTUCAX2FFLDTcbvyTi2APU=;
 b=l4Fjd8WBqdGymUJ+XA2aZBeTzng0vfqL1oF2cCeRUA0WC/hA58vFdyDEd43exrChHX
 G88MeromWTXdhwGhdvdJXaDgNQOY919SjC2xNBprQbDzloh1AVgPxp0yud9Aa5K9Qx5s
 w3u6rE6rVzw0xyXbP0DAtkXkS2gH7jE2xDNu5FsQncomZC8S02gGYDu/H7fXvMAQXGZo
 RNEY469RetqvhzHH12vFVMr5mbYkvOCwDV24mAlTVSH3a/cP2dqv8iO1YiBdDVAZKmmZ
 c63QAOI0dRSS7lEVioaJcjVPnsX0nAjMAQw2/Fu1/LPytWhsj5zyPsfjImP7jn351Ihd
 Gn4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525958; x=1798130758;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/ulBMgmfbwk3sSfrVzbzzaTUCAX2FFLDTcbvyTi2APU=;
 b=qQmWE+an1cCL/gQ6Cdl3oh7emVuUrDT+1li6N0z51nPTuUQnFRaOqF2hhHzaNi4Wmv
 t6Rh97+jPQBMH5UXnmGi2sZBwbtJnxIJYBKczCvqr4IsiL2I1qZlrerfJcaxkIb/M8Cw
 HzDr51K15pQvpyhLZYvrTFZeeNE9rPzheecU/S2FOiqpLSlSnv/sddvunljEYq+6YYBe
 /yL4n9I0qpN5em/zhfQTirpqwzIH0K9pWKCK7oECyhQiwS6xBxMTJKC4GdnD2f3tW8v2
 OPFSQUY7nvMxlZlORKlK/WF9P6pyLltxPDNKpxkSde/usDhFWc745oGVUlGWBTDgdGvg
 ildg==
X-Gm-Message-State: AB4q+uHdXFyzyzL/l1kRRa1NDkkqGWTd+t45NYCosUda5lamxajQikwz
 JVv1xAb9dbIXXKxpwnhKJWCf/kstkZom0j3ANqofdmbnEtHPKz0lkEqUK/kEahhxg+tDq0klsj0
 9rWjBDexA4fNgMkYIAGIUsPme8bCCEb5G/AyrwXAL
X-Gm-Gg: AZFdTZdn4GkyfEv05zYS0d6JAjBzp27U/X5TtyHsfZvKWBSfIkZkU3jYhn9lt8OaDCp
 GMl7S3jnFuAmhtilIX4ap5s3OPRqvQJ7qv/1PpyHwmoozrGVNS/HNSc6OOMcjy8JgtfpdiYcGux
 TVBaj9O0ABSiYaZsM29rZUW3fPOHzUiz07LjUdHmTZ2vnKNy4pHC6LXuMYcJyqJm+FEqboJ/LLS
 HL74opa6DFz6EFoP6w//FczfEDob2PFL3gVtyp9TCedhQ7+cP1yL9u6AdREcMM9sm2W/uxYND7K
 kdc83pchYyuoDDooDcJl71NmzOAgEITRur6mlL5mBLrOMb3Qck1cvCKnvx1PBdLpHx29DSSSDuT
 URxSfNA3htyhEIXF7/ApVmeimYI7iBhsREIfiyWZUG5fdYScrsktiT5KobWQL49QWC1ruOBbZmW
 /Y9f7rE3gMXXjWCkcqaP6AaznM7XtLHgw4Np/E68Zgit2vucVp0RxOQKHkUnMN5uY=
X-Received: by 2002:a05:622a:244a:b0:55e:ac38:d3c with SMTP id
 d75a77b69052e-5604af06fb6mr12793551cf.29.1797525957924; Thu, 17 Dec 2026
 08:45:57 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:45:57 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 05:36:47 -0800
In-Reply-To: <20261216203436.1998960-2-markyacoub@google.com>
References: <20261216203436.1998960-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 08:45:57 -0800
X-Gm-Features: Aa3M54p_e0aAt64dLnARSjBei1gJV8yIbo9mTt7dW0gfd34B3oQGC_UL0NjhKnQ
Message-ID: <CAF60PtyGXc5qrL5jvFJfp0e5qGsDHEAguVgkHHQ3AuMx20wLXg@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/3] tests/kms_colorop_helper: Check LUT limits and
 FIXED_MATRIX read-only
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
> +		/* fill_custom_1dlut() writes SIZE entries into a fixed-size table */
> +		return igt_colorop_get_prop(display, colorop, IGT_COLOROP_TYPE) ==
> +		       DRM_COLOROP_1D_LUT &&
> +		       igt_colorop_get_prop(display, colorop, IGT_COLOROP_SIZE) <=
> +		       MAX_COLOR_LUT_ENTRIES;

nit: `lut_size > 0 && lut_size <= MAX_COLOR_LUT_ENTRIES` would also
guard against a degenerate `SIZE == 0` colorop, though DRM core
rejects 0-entry 1D LUTs anyway.

> +	case KMS_COLOROP_FIXED_MATRIX:
> +		if (igt_colorop_get_prop(display, colorop, IGT_COLOROP_TYPE) == DRM_COLOROP_FIXED_MATRIX &&
> +		    igt_colorop_has_prop_enum_value(colorop, IGT_COLOROP_FIXED_MATRIX_TYPE,
> +						    kms_colorop_fixed_matrix_names[desired->fixed_matrix_info.fixed_matrix_type]))

nit: This `kms_colorop_fixed_matrix_names[...]` line runs to 130
columns; a local variable for the matrix name would keep it under 100.

>  static void set_colorop(igt_display_t *display, kms_colorop_t *colorop)
>  {
> -	enum drm_colorop_lut3d_interpolation_type interpolation;
>  	uint64_t lut_size = 0;

nit: `lut_size` is now only used in `case KMS_COLOROP_CUSTOM_LUT1D:`
and could be scoped inside that block.

Looks good overall, moving 3D LUT matching to `can_use_colorop()` and
using read-only enum probing fixes real pipeline-setup side effects.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
