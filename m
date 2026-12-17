Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD12606A32D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KTRjwCR2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F1E51132AB;
	Thu, 17 Dec 2026 17:42:31 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 30F81113297
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:41:23 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-560369c1dbbso48551cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 09:41:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529282; cv=none;
 d=google.com; s=arc-20260327;
 b=DPqapw2IthGB/i5mfL3QjCIpoRjUWn8HJy+LUgGooaCubrurCxH/7idte351bs8+v0
 T/14n5u4XzU3E3b79R+VIBOevE+ecQ7z8agvEMULE2Z2UVTFjnpOLqrfNhR3EREX/YEZ
 XN9q3+0Dru/3h4dxY9MmZEuUlIQmQqg9gMoY7n32aVtzAAu1jwtHD1eZDllRHYZhk9lT
 4NqPFl93FZc++kGrQ75G+N7btWBDfxT0fQZhl0Zt1c8ccdENKjMvzq+/GSQyO7RYKN0U
 9kMDbbQEL32weFnp5JPGWGLn4ftvm5TBzm/M2cmfDlHGpb01nKRRW0/uyc9PI1d2Df8s
 9UKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=wLssYvjoZr8OqEtBCZLF67D2ohr6TFOyqU6NCJCUGIQ=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=aZSQ90TpxGrWEgGtzd8YsRlalyTRY4EuEGps33+Kg7/cNggmgcN2ULawGlzbC2w4Ab
 wnGnFPiDRyfhptvUoZYKGNECzMuIS63sEGkI1M+r6TeYDs3xdNQWzX2ySmKhfsL++ZVQ
 KmLj8O4ZCWiPBH2Un4eOc97fmZGN9rYiXb03hT8iUi4ixhO9hp3R1ntqWfHQHVk4QWOU
 4rUTBl0UlKpl3Q+tEv/AJy066wkfSwwnHlCrEcs51/zl1VXvqPrfqT/34MTrEoLjeJNr
 CsCKgAqDQAMf5HSvSOXVXDpzpxNmV5sU86bX0qv9AfNRZqu8HiLuVqim+aumkKFRd/7U
 Mfgw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797529282; x=1798134082;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wLssYvjoZr8OqEtBCZLF67D2ohr6TFOyqU6NCJCUGIQ=;
 b=KTRjwCR2kdJ5bgpu4zT6y1XGRNQp0W7SIAZ4ORzn9tO/vBlXvCaBhGwODx/eujq8YK
 Ln9EJnI1VPzQoV9IyPeFXKjnmsy5RsVEjZx9xJ3zTnHDsMSYmfE2YwOPWUn/eePY442B
 2P5v0jbjDusv3VeFhk4wGy+ZzPp4jHvXOFMOdfhwy/3jpq0qJ8zzerLydHf1S9LuLZsW
 Nnx/MXud1WDePbjy9ObWvtImNer7qIw6Hboej6YK96Wd6TKXWVloEH8NCpYa9N+BvsVm
 N0vi2GOscZMLMafMujuF2MWLAWHRQYdqGbM3muSCgi9DF4To0YBkwONFinhmjOiCjLO5
 G6CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797529282; x=1798134082;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wLssYvjoZr8OqEtBCZLF67D2ohr6TFOyqU6NCJCUGIQ=;
 b=tnw58XrMIZcLKuzejEHkUuL+wS50M9BRu28dudfk2z3FgX4xOc8OBjQFtTprwfmskI
 yv2zmGGbE3yAC2a9BMurvh/QMkVy9u34BOJzK91BvEVGlZn21TPlm6e1shqZIKpXbJAd
 91OeXq9FKpMlMRtcc66gt0UPvCA3OmtZ+APyLdwa940MpW17hdDuynGwo3LK/P3dsnXA
 o3Xx81sfLnti+w6VsaycSzE+Lo6QE7pdobIzHBIY1TxI3ptnKDuJZqkrFZbAD5SeVjZc
 IJ1NPLhyh75Fc87+U4qOZiawDJ+6YHmnF3e6cHNQYVH7NSe8vBxn2Wj4GkLwF3tXhhHG
 9k1A==
X-Gm-Message-State: AB4q+uHqxI8H9OT83tB5/xpCRFutTIPx1eN9TSezWxNMXGpcwiV2LXeT
 aj6rM61qmUg2xufXNH5+TRKVvecQM+YlZML0m3Hp42TUmC74ozTmdZKaU02uR+JBjoKoljMDUg4
 OpIqxtPYV6jEbsmUpnFTujseNjr7jVRCKm3NaU3uZ
X-Gm-Gg: AZFdTZcBJHZ+87O7vhghTT/IWP3kpiFfhaqLWDhWV4GOBECQ0OiBh5fIsh4ikB31a6D
 x+P6glg7DGYDPKNgltiEvV75MhPzim29c5QwDm1BW0OHGoCQgQd+zuLz475wAkEzywWSqVd5SBl
 l05a7V1x69E+9bbFZy638LGJNhVtp5i49X9JgD4paZALZ+DKRcHQtIO8QLnOPXluvrfKjrlYW1+
 QCY6y+++gR2wyO0CBSAOeb0jN3EZhlkLRoKSfvg+aV+ePaGEsOTWYWn0mHWHhCVO0fA52V0oz1c
 o910gXFoFyfCNwa8K4mvfNmx3ehS/mYsWY41SRoxkCCDSvNpUPxHFemtJ6g6L5r3rsMtZHGr+cl
 Dfu+xqdaN5iW89LaFYUgHuBjk+mgR10/yJWoOuoHvMizg3zrgb5u93Wl5E88wbmccmSGA65hi3K
 3xpNkZKSoBiWiq/XR2EdSIwY+/+hs4ubKl4iMyQlHImQ==
X-Received: by 2002:a05:622a:6d06:10b0:532:9220:a9ae with SMTP id
 d75a77b69052e-5605ab8dc9cmr1171951cf.6.1797529281732; Thu, 17 Dec 2026
 09:41:21 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:41:21 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:30:53 -0800
In-Reply-To: <20261217165618.1354888-2-markyacoub@google.com>
References: <20261217165618.1354888-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 09:41:21 -0800
X-Gm-Features: Aa3M54pPbYcBnw0QwQOSnhEcC60Y2NG2ZoP3X04RVI0sAX-dNIbEQI6dx8lYd40
Message-ID: <CAF60Pty2jr_c==g6E+wG_eDkd=Ff769e6V=yafd6S+idwkxNxg@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/3] tests/intel/kms_flip_scaled_crc: Guard
 GAMMA_LUT and cleanup paths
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
>  	drm_crtc = drmModeGetCrtc(data->drm_fd, crtc->crtc_id);
> +	igt_assert(drm_crtc);
>  	lut_size = drm_crtc->gamma_size;
>  	drmModeFreeCrtc(drm_crtc);
>
> -	lut = malloc(sizeof(lut[0]) * lut_size);
> +	if (lut_size <= 1)
> +		return;

nit: Reading `IGT_CRTC_GAMMA_LUT_SIZE` when present (like
`tests/kms_color.c` does) and falling back to `drm_crtc->gamma_size`
would match drivers whose atomic `GAMMA_LUT_SIZE` differs from the
legacy `gamma_size`, though `drm_crtc->gamma_size` is pre-existing and
guarding `lut_size <= 1` avoids the divide-by-zero cleanly.

All the `GAMMA_LUT` blob cleanup, 64-bit ramp math, `free_pipe_crc()`
ordering, and exit-fixture display reset look solid.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
