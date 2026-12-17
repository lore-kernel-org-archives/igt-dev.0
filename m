Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358B9606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 21:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hJxLrC0X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D41FA10F09C;
	Thu, 17 Dec 2026 21:23:51 +0000 (UTC)
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com
 [209.85.160.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C166A10F09C
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:22:41 +0000 (UTC)
Received: by mail-qt1-f175.google.com with SMTP id
 d75a77b69052e-5605ae666fcso66641cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 13:22:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797542561; cv=none;
 d=google.com; s=arc-20260327;
 b=pDJjqmwfGkfX5N2KpEmQ6vgssvBooQM7hDA9kM/HXMmgSBOEdDtN1lTGRUENNuJvrk
 82lQxGXLXET4FGYsh7AswBKvCYUu4PfhhtrzUr5oS2KBS5PQjC4sP01r/+BGmFALNd/M
 OC0PSheogL06SYGyfkbNpqSVLEmCFeQTWkqNhl8ivgB2FI9Ajmc7W0DYU/UwSMAqzM5+
 vwXdhNbQjuYWP+MZ06zXgRr9M83hP7oKG43drK6In4bpL2Bt3suIBGM8SpkAOHgzfbZ8
 uXc2L5ivB8CTS2lm1MEoDWVINWnzDaP8CqGnbsUz/52/g7XEfWpo5OSiGxLWgcqj6/lr
 NrXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=r+bZp2fw5FY0VyuqLclZA1lE9H0eD/jxO93LYSUJIoE=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=pEhf4Fb23+81GFOuqu27uxx7mk0eAsPWAm0WPOyjKS2taU9zbexbSF2ldTJB1a3DYf
 7L23o13Kxov1Sf8JzOcBZrVMq8JKiHFPjULxaQD0zIE0USJrzb5LY+8P07acWuNGVZw1
 CFDztUDRgiCpxdoQ1i3IjV/r6hh1m7oOd6NnqWRq8JznEtfzFxryHdna5ytL5g75borN
 E2+UnTNPdUH5CKazdcEoOhFsoYm3B9/AQRoq150MrCBjJY5vZBOp/c96WHi0O6fOJhT3
 VCx6BraC8MJCuja56n8WNwiHmEyl4WFHrDngb/9X1RzmXJzsYgK+XXvKCVkbBl3M1ux0
 br2Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797542561; x=1798147361;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=r+bZp2fw5FY0VyuqLclZA1lE9H0eD/jxO93LYSUJIoE=;
 b=hJxLrC0XnMSyxpRtakKx9lWAnWH/8Ozuk2EarWSR4IdhSGA8vq7nJ4vXeS+Ekeh9i2
 NGmKLs3Yu9gIFyQHVjKY60nY6rp9PDtHXcNVDtjp+kyI2Y5dOxYxyTzuhBfwG+SwLwRb
 8M3+Yr1e/r4P+vx1JItAOASbPCEGZdzJisfZ8TlCBetNgHCXJqTTUtw3zG3+5V0n/Mu1
 odufkJvOR47pgu4JPFbUZ7clHo4ys6G6k97lxKM14D3TqciJUH7SezYAaDrIkHJM2Xmo
 qQiUTyojAJxpOeMIEiPBVV76tkJ5MtB4asQPWqkch4SVPhZLelKOnwArbrWyedT7XHhu
 Wx7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797542561; x=1798147361;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=r+bZp2fw5FY0VyuqLclZA1lE9H0eD/jxO93LYSUJIoE=;
 b=Hdwavxl9rNexXDY2qpK4QyomVwOuklE3o+uwTBBjv9s117VgPh34H0dDujSsgyH8UE
 VLsp6jTVBkiGYkDR1S5Vk/ubvmZJqMtRjOf+piGy+QVeuBwoYAGKeeOLLd9ffkPEpepy
 FRr0hS2TdalTHj6LoGKyJu7d2Y1rCh+hwF/ii54hwTkWQlSFnT6Qhn5K9JsSXXAhRgNl
 4Ms85FiDuw/jPGQ2Pwd5vwNtJUgP751yLgpGcSbg15mUTSpYwXF7zONquvkKnHPWMP5M
 ak3jEUwhzE4HW60+3mu968hYerW0kMyZ0P51hJoqW8NB719MT70Je34yONnq0qJYw52x
 u52g==
X-Gm-Message-State: AB4q+uG/IYgHtKlz3fhXHe/XXdm4FS0KqR6rU/0+oppB7MNZz7i6wJxh
 POIU8CivUKuo+WbrAcLnltkD8gdJAxkuaK9fs/1jRYssGIpm1QNKIinKPJ0lGpZUSxmZWV4DdQM
 ib7OnSkJOYsRZ9eDzz8ePkduF0+XaHc9MaKZ+mdF+
X-Gm-Gg: AZFdTZdROSZNwFsONZZtk6L7ev1RmSxxAyLs5qGHCexAoR7c7neB4zDSJtWdy6R8TpB
 k9QXonK2SZkDOEJGdzY3UrwTLFKheZQJmvY4T35PwKxwLWqhqtAXd5aEldiAbNQthhHbWRI8L98
 F8uUXmTaA7U4mEdyEo5zugNuSj1CU/jY2Yiagd2p/swY2XMMLbqBm7PJxuKrXtp6pdejqCC2Al5
 Xs8T4cZF7nachAOQw1L0FOYwiwyfH50xdwMIHm9WTBtiDSKMQabdi95IshhLpI1/CnYD9YhlQUX
 zZIfWrM3+61d7NJV7adI1YQUKLG+Xg/rPmfeQH8VrjylwNsxb00mZCiioqRYwsrDe3FQVWrVK/I
 fCX4valmT/jwYKGySFaGgPORluCrqRryn99NWI40vNUu7sTKDpwF469DCJwnH2yQtgMi2ccDj7n
 jQ72L/gXZ7cEfNkGFG2VixQtmsdMSnN6JZnx3nVjaqcQ==
X-Received: by 2002:a05:622a:1f08:b0:560:3cdd:d10c with SMTP id
 d75a77b69052e-5605c334616mr2220661cf.13.1797542560358; Thu, 17 Dec 2026
 13:22:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 13:22:39 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 12:13:14 -0800
In-Reply-To: <20261217175110.2726334-2-markyacoub@google.com>
References: <20261217175110.2726334-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 13:22:39 -0800
X-Gm-Features: Aa3M54rE6Gop403hfOCYtFY3KGYsk9CAOkzyRxZuAdaGgyI-bEivhXf_S5HnYu4
Message-ID: <CAF60Ptz-W-fBhJkS3popVrMggbeZWm93A=Wr23vax2a_gtOnLg@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/4] lib/igt_fb: Add igt_fb_supported_modifier()
 helper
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

On Thu, Dec 17, 2026 at 9:50 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> +bool igt_fb_supported_modifier(int fd, uint64_t modifier)
> +{
> +	switch (fourcc_mod_get_vendor(modifier)) {
> +	case DRM_FORMAT_MOD_VENDOR_NONE:
> +		return modifier == DRM_FORMAT_MOD_LINEAR;
> +	case DRM_FORMAT_MOD_VENDOR_INTEL:
> +		return is_intel_device(fd);
> +	case DRM_FORMAT_MOD_VENDOR_AMD:
> +		return is_amdgpu_device(fd) && igt_amd_can_tile(modifier);
> +	case DRM_FORMAT_MOD_VENDOR_NVIDIA:
> +		return is_nouveau_device(fd) && igt_nouveau_is_tiled(modifier);
> +	default:
> +		/* Broadcom too: vc4 tiled drawing in setup_linear_mapping() is broken */
> +		return false;
> +	}
> +}

Checked this against igt_get_fb_tile_size(), create_bo_for_fb(), and
setup_linear_mapping() (including the &linear->map bug in vc4 and the
short-circuit when libdrm_nouveau is disabled). Returning true for all
Intel vendor modifiers on Intel so unknown future modifiers still fail
loudly in igt_create_fb() makes sense.

> +	igt_assert(!igt_amd_can_tile(AMD_64K_S & ~AMD_FMT_MOD_SET(TILE_VERSION, 0xff)));

nit: drm_fourcc.h already defines AMD_FMT_MOD_CLEAR(TILE_VERSION) if
you want to use it here.

Also worth noting for future callers (not an issue for kms_flip_tiling
with XRGB8888): create_cairo_surface__convert() in lib/igt_fb.c still
does not check igt_amd_is_tiled(), and igt_amd_fb_to_tiled() only
copies 16/32 bpp formats.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
