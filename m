Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E66A606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gseWzrP0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 500FD10E4E1;
	Fri, 18 Dec 2026 20:35:23 +0000 (UTC)
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com
 [209.85.160.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEB2410F230
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 20:28:02 +0000 (UTC)
Received: by mail-qt1-f173.google.com with SMTP id
 d75a77b69052e-54492d8a988so90641cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 12:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625682; cv=none;
 d=google.com; s=arc-20260327;
 b=GpSsJt1L+QhGh1MBl5cb1OC0HTKy46rCVvYvIDJaFcmGIe9Y8gbujZWRyWocVSRKx6
 N5y6nIe9sslsnQvX1TQR/8p1xGLSNIt9hAwkOcV5gEx6zzedgZ29l4bTiF/kH9DRSOWW
 d/e873EVL4z4NLEpAPVL5sTVovYsywFUanuFJbSJD4cvYdU/HyjMmU1JLkbaindU0wQ3
 78trxBcKiV1NZG6KWKeSWuMX5WeRXngYghE/UP3SUWL0+ELia7KTavqoRj89iR2aUP32
 0smja42VFL3duySNetIQfkSwL3kNPxaXK+hSOeKaDyfQtLKQVdqyXfYtHewTKBIruKlG
 KoDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=Onek5KxYyC6iKFVnowlIpPkOjfXDpKWQqO5fmQfjxPg=;
 fh=GNCI3gWh3yfihkj8waiwxCveLLihDtJCDvTBKkEVqfg=;
 b=IEj9UXPpRaUkvEyTIzsrArPsO/szZnyOxgZPKWzq4VC0SoB8RPWq6iAQVEZmTnOEGb
 rvmTyIinyoTDviiuZ99GqeffFqbFxS1fNMaCt0N+UUOABsDFoucwUfFkN++yag1ak30P
 Da3LWFsm069yQYo2KMOdKAHclYgseA3Lj2OwwhXDCM3V1ebb+8HXvyXlGhPYD4uaQ2DV
 0OvgfPWZ28L5QRvlIbsjayuAtaGtHc9yINZtSZx3zfXb4YSTtxT5TYFvaJg1iwB9Yqdh
 egWfy5uA78DP5dC4bJSb2NT7zCCpSeIBv2gD762LUpWZF0y+z8tyxMTCfPSrsF5F8Vni
 3dDw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797625682; x=1798230482;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Onek5KxYyC6iKFVnowlIpPkOjfXDpKWQqO5fmQfjxPg=;
 b=gseWzrP0SviOAbu/GpCT6XBPyzjgNNW+bsOO9hRf1uZU6y+d0qx+LNJPXiBhnfj05/
 2K9j0CFcoTLh9zWRTVD9QXWfcwul+nMoFw6uNTwqZQcEzv35ctZuWzvr0N5IBZQKM61t
 bW/gvoN2rob7ran7O80ukp7BR5qxYR2KUpAdHGI0lPDktdWjYsV5SRN/N1nAikHAsM2U
 j8i4DyPxyRYj31ai3sS0KmBGA1uSJG++AETwqKAo3IjHoHp0cmkdpakRVy4C9iazXpOS
 3HiOTMX0lgZb3hs8lexanJrxXLuU7fF5d1QlHkE7v/ZxKY/B+u8X3ARUo7UpVvvpixXe
 0xjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625682; x=1798230482;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Onek5KxYyC6iKFVnowlIpPkOjfXDpKWQqO5fmQfjxPg=;
 b=IqBLhCWEy7UcOS8O/vkUgJT1/WuCWSDIS2rZ15BdqGFzH0LH14/A8iotDsLG+kGf4f
 rEdXBLhL/DkFUAWnQHUCF1vV0hhVsokWUTOt0y3g6YeF4CQEpB8S+fOg8bh+nfCq8f+k
 OP48Jtjv9dS9M8ZfNytWTxc8/ZaMEcSaIH0GetTr8gjnVE0N1REYQlJCdZOxHE/0lBH+
 FgocaU98TLeWjAnPwyPYwbt2wEO/2zL/VLc3eC7PeiPcdnlHQY/3Ux527K0gHGvnckCu
 XEogWkAG+9qsGadkBHVPRjp/I/9bHVYzNdyOH11pyDw2uqoN9VwYtN5mHX7uuirAFm6F
 yjIA==
X-Gm-Message-State: AB4q+uFkKGEkT0lOOXeVpkQnPQnxYTL2rEhOsEwEImUqmh+L1WGqydAG
 7mH6Od7/LPziHSvCLCmPzSyl0OtWNn6mR+Uo5SlzHHyP/QjMHrP8FS4/NzQJurgJXMHw1nWMClg
 D+JsiDr9FVaE2Q67+C5lIs81+3iB/ksgIA1iOiWHS
X-Gm-Gg: AZFdTZdB1XV5yIoBBmoioGCKzSfJsS8KrmEQ70MYgKNue0JJ584y3BuTPehNuCI2wBe
 Tm+A/3Ha1n5cDRPP2lncOwEr1Z8uaLq/ZfPLPcEXcRLXZjkvqaFBg0CZ13Soiq/LVfoOMCoBgGX
 RN2C55qQsFnYz0dwtndQ7qKj6lLDzpX4t6HW7BY8ER4Wk+80KJyeoGtHmVzhJAnFm7w5YhXQhvN
 anjUCBvrEqWWMtGl3P2LVX1vOVwwFFX2hQg8jH9jMXIfB5+SdcXFTvNyZlcYhutsRhCsRIZqkp0
 gNqc1jeQjURptbBh1lBxeM2ZBKITTyGtKRKYILGS4+fcWFParrbQ7IS4pBcXvCEO1mVwO/qrH6G
 BMPjZyUYrdXpKC3gFoiFK5NfBg5SU0IdlnQF2T8S963cZZeAzxXrKmNKA0oD34L8mnajxaeXucW
 Q8YNq18OhApQZxDA89fBm8CmovxsIFXoiNIaw194phxw==
X-Received: by 2002:a05:622a:1f8d:b0:560:59a8:ea73 with SMTP id
 d75a77b69052e-560670e2d24mr2975501cf.3.1797625678803; Fri, 18 Dec 2026
 12:27:58 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 22:27:57 +0200
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 19:18:28 +0200
In-Reply-To: <20261218164323.1371258-4-markyacoub@google.com>
References: <20261218164323.1371258-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Fri, 18 Dec 2026 22:27:57 +0200
X-Gm-Features: Aa3M54qxnjdbs8V0Mu25J-4isnYAQWTBh4aw7W5NeOC586jhUjLzO_PBxZ1kuB0
Message-ID: <CAF60PtzqV2xPgRvQwehzVbBGr5NszP3bF46tu1yw0hh469EjdA@mail.gmail.com>
Subject: Re: [PATCH i-g-t 3/5] tests/intel/kms_mst: Fit modes with primary
 planes attached
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Kunal Joshi <kunal1.joshi@intel.com>, 
 Suraj Kandpal <suraj.kandpal@intel.com>, Jani Nikula <jani.nikula@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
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

On Fri, Dec 18, 2026 at 8:43 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> +static bool fit_modes_with_primary_fb(igt_display_t *display,
> +				      igt_output_t **outputs, int num_outputs)
> +{
> +	igt_plane_t *primaries[MAX_MST_OUTPUT];
> +	uint16_t width = 0, height = 0;
> +	drmModeModeInfo *mode;
> +	struct igt_fb fb;
> +	bool fitted;
> +	int i;

nit: Adding igt_assert_lte(num_outputs, MAX_MST_OUTPUT) before
indexing primaries[] would guard the local array against future
callers (already bounded by mst_suspend_read_crc() today).

This matches the max-mode primary FB probe pattern in
tests/kms_multipipe_modeset.c and cleanly detaches the planes and
removes the temporary FB on both success and failure.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
