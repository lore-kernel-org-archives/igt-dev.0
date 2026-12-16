Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B4F606A68E
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hTVZnI6A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A764510E0A9;
	Wed, 16 Dec 2026 15:48:41 +0000 (UTC)
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com
 [209.85.160.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72E5110EE16
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 15:45:28 +0000 (UTC)
Received: by mail-qt1-f179.google.com with SMTP id
 d75a77b69052e-55df91cf1e0so2321cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 07:45:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435927; cv=none;
 d=google.com; s=arc-20260327;
 b=PmH/pup/wscH6Vbd3nd9dQ3LgqTrZXctmHJ/LegkbkgiFFnJdxFLbSp94CedzJE7vx
 QiWhhJYVxrnXhnQWGWJAxHYv1DN01MffJN0+UOeC0rDrFzBCQGiFeEk/ToKVYL+wUhS3
 W9tL+6PuxbFF506eiW1EpYrPFA1P1ga2mwBYxqfumsUkc2zGNa/i9t0V23owaSw20oQZ
 sWagHVmhBBccjSq2rpCLxXohQJperL3+qsRCb2UHdPHYHZxTDinUmDvdruH/uCKagq9P
 6w4ZroVGs6NPpnQx2crZgTMJN39p1fK0D+keBiEwizMDRT40GPmawgDKwYKPjSyVGzsI
 umAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=8w6rFiK/f/wxrYmGtzURmWvr5FKbDVfy5splHe6aoMs=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=Ci634wtSSyGsxPJoHpRj0HYL9ybObAOqgIoKmrw5yS6q6S+WTFsRGDnupMq/oNv5pz
 GPaCzcxBZeClm+LY3XHe2KwroBu1xRPg7f97MIPUmq2wA0e+HwBq/NBYRDoeLS6MrCYt
 97zwhxBYl21WiEFC4F4PD5ez+vdD+8BZBSpS8uNche3Qdl1HmJFXJf+U6Ic15laUesHT
 f6PD09rpOZGV8DIeVcwgmNVaTZKNUNQG74NfidJWdzGpTWMFfiKxl0Ov4Iu8DXB/vVer
 wJV34lGLDYTCMPv+Be6FdtfHOuzfchPnZWxojrFgKdDlKyYT4/d34T0b2cIiUln0SpV3
 f10g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797435927; x=1798040727;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8w6rFiK/f/wxrYmGtzURmWvr5FKbDVfy5splHe6aoMs=;
 b=hTVZnI6A/rpFwhD5vpd+eWHtO0wH+8PgNEDmakCy7Upw0rrkC+dKLADifVqsTlqyNN
 DSrRJrpUnl7jbz6zErh3t58HSW8dK+l6QkxXysBlpAkTPfD9Ba+v3nYiQfLeKOkFEpVn
 IgpXLi3KBBT58X1YI/EFFbJ+Uwfuh4aFEAGJpTJxZC2f4aChMqz7hoHVwSOVj6OP0i5s
 YH686aYMpa+meufdJBQM3ThvLLg4aE0nLdIXtkNvGP/+J0o7u08n2RKI7leHvlVjh6qa
 SUR1j/JyT0M2IdtS/T8NdGVURCqqJPNxlF/YUABBgGB3xRzeXmQJThP6+M2qE11M3+vk
 IJ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435927; x=1798040727;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8w6rFiK/f/wxrYmGtzURmWvr5FKbDVfy5splHe6aoMs=;
 b=OA0R7iFM3Hz4D0aQaV07vRyM/R4cR6T47modO7EcaR4gINkAceyX/III1pas4U0CJf
 D6XbyBeWyjEqBSZ52GALU8WNTAyKMTWzDnYdUI3QHMdqSM5Hbl/SMXTpa1gMH7X3iK7J
 KhVJX7HwKXpG3yyArLuLpR4J2kqEAD94hyaX7dwqI5VrW0dTCYk3sQbLid8e3zZ04VTp
 m44kxGNlcmTEgyJTZi3BlV5IrYlg36SbY0H7OCx/vN4XcGg2kuwXLs9VkB9Hx9cqLk7X
 ROwI+9vS/yVFJNVUTO34M2sq7CFS//nuHtRh5jx+p5ozGmKcBA9LPq9/cDzHlPxb7chb
 /veA==
X-Gm-Message-State: AB4q+uHbTfY6giKyI0G1xmx7/S9qde5So/hJG0ukqkwwAnMnOwAeFoM8
 Bwd5Na3C3hyCuxqDplXAnE4m88s5xe4VG8YwLHZcvjPOSzGMj8vee7534//fLeowuvi0EvJeiiN
 SxyfGQkvkZUD0S+jVnVZRv0DrLnyKeiAdV7bdKBZj
X-Gm-Gg: AZFdTZe7qXnouS0tdey5Cdk/C71zhWbQIwHvhpYwh8znneQYbP7hi1AkiyNMY8j6iTc
 XpFFvBRJRS8/76Ju0KE2O3vcrE+Gyex5hOJ4fmSDByXdfAF0/8G+tx5zKfKssk/+29y+bHcU+FP
 Uxlwgsn3g65+dhHpXIZBcrUMShmqI3QBMwZ6zpM+ITn9FxJ78v7lIbO2jzWeyfxNzHwEYi1CzHq
 nDqNPKyI78tVpkJ1KPUBWBt6T/MlM7rbw5WqiAQ5+kGjasGhMCgSWVfZlKrUUzRHKi0Y+liCs3b
 955VMa0Tq8w+OK7Q5rZKP4qrBP2hhv910M7jMxZrGgC8mtyeXBluTKQ+WaeeIOrtRka4vIvdpZx
 dDz52cdwYqSBbyQv8Q93dmZcm5R5EjxD3ogiCf17cSJyV11M4wiJZ/9+qasmYOADR6xo921p8GQ
 bp9I/f3dVVOLWwTMLmyteFd273PIA8KkzB0K5nO6Mz4xBcI4lZOHlzxAWgVSbXCJg=
X-Received: by 2002:a05:622a:a0a:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-5603e39256amr11967331cf.14.1797435926709; Wed, 16 Dec 2026
 07:45:26 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:45:25 +0000
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 06:54:32 -0800
In-Reply-To: <20261216142758.3713717-3-markyacoub@google.com>
References: <20261216142758.3713717-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Wed, 16 Dec 2026 15:45:25 +0000
X-Gm-Features: Aa3M54qhyvjPbs9AHXsJ6aca_aHR8Kmg0sRe5Nw0e-D--LCoEcM9dyrs5Dzjyhc
Message-ID: <CAF60PtxVb3-Pr6qxz0avekFinDTA-tmZecnnQgWOe-iuKhHz7w@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/3] tests/kms_hdr: Call igt_require_pipe_crc() in
 fixture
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
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:27:57AM -0500, Mark Yacoub wrote:
> diff --git a/tests/kms_hdr.c b/tests/kms_hdr.c
> index e273c6932..8cbd12de3 100644
> --- a/tests/kms_hdr.c
> +++ b/tests/kms_hdr.c
> @@ -731,6 +731,7 @@ int igt_main()
>  		data.fd = drm_open_driver_master(DRIVER_ANY);
>
>  		kmstest_set_vt_graphics_mode();
> +		igt_require_pipe_crc(data.fd);
>
>  		igt_display_require(&data.display, data.fd);
>  		igt_require(data.display.is_atomic);

Looks good to me. Fixture teardown is safe if this skips before
igt_display_require() since data is zero-initialized and data.fd is
already open.

Optional note for a possible follow-up: invalid-metadata-sizes and
invalid-hdr do not actually collect CRCs and only hit pipe_crc_new()
because prepare_test() allocates data->pipe_crc unconditionally, so
gating CRC allocation per-subtest would let invalid-metadata-sizes run
on CRC-less drivers too. Not a blocker for this fix.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
