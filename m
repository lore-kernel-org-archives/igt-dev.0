Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E4B606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oNv2iMp8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 005DE1124B4;
	Wed, 16 Dec 2026 08:02:48 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F77310E2E2
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 18:19:26 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-55df91cf1e0so2541cf.0
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:19:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358765; cv=none;
 d=google.com; s=arc-20260327;
 b=m9CU4vp1uPibq2/c7pa9Q/f8626CgDkhY6Qh+nCLz8gvaKCYlEL9GIk0R6goD3qjRs
 vfuFa4Tmejkdc9BBRCLcIeHCDxwzuWYTs8Th7dHgr7URzRbXssaA+wbZfbIcllxaBBjl
 RfNi1tWM3Dn8WlIiWKEAvd5osH9POm32mo9zHVtbIHIboAXtjSZMXKxK4hNE7+s8fE39
 sUz/QAoIqPEfe1uFFNkSfMRDz4BH0SiSwb1HmDpinipiz8LJx1fF0Kjh+7hbRBUmQaPc
 oCfnUlXveFBSmABqVLIO4YGBrsFQpJvZxPsfyKmh3l9l77Xw9q7oqoFQHmvbgRyO7uVW
 mFfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=vtZxWMRYMnCd+8QjNXIwPUFXNmYHy6klLlrJI3hFw8g=;
 fh=heEEXeXjkYkikmMddn+AeRGwT19MrsIfRfo0lL+2dC8=;
 b=iij0Kl23KzOS5l67tXY6PiWwGi6sUaItlF+yId/SmKaNOJAvtgjH9qQTfBl1kMZqSA
 t9v5nR3FCvN8/o50h+Pu+DgmfEKNsT8gSFjf3NoVzpkbN/GQVlnMS2CFztBBYnUnjlzr
 cNVMlJAB9tIqtMKBV/gr14pmBVy6Mu0LLrAuVE05sFwjZr6Ghu1TgFhEu0D34vz5jyFe
 j1cOo1cjOsGSkGICsF2ydlaZ8x43LoWuwaAeRVyeZo4U05d/wTsl3Wb5DZnDbL8ZQPvS
 fsm1iW80PqpBJg4pqY3T+gC1xEJEVNZVSXNPd7J8cgSx5OxMfhxC5XfcE3ibySTObk3J
 0MOA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797358765; x=1797963565;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vtZxWMRYMnCd+8QjNXIwPUFXNmYHy6klLlrJI3hFw8g=;
 b=oNv2iMp8tmaNzpjYmglOStNnk1TqrF5XIOzdg08iuFLapsja4fqEct8LG0Wky9ZKdC
 W54XDbqtgk2mLIatSahBZFvt840+HZsT5PhOZ0UkKKKea0nQL50OFl/AcLgq2YFovfPB
 ih5XJMpJIYYEgts0v/kth6QMSZxsnZJTb5dYJ5y6tc+/1ueZ4tV30SJQEWWYjA36Zam/
 nHQYmSogsvGrjPBH8r5/M45WsLMzsO43XDKrQslqJFmJLBh8E3oeEvGXfUY9QWZMOxK1
 O/r0lGa2syonT2OlOXfmy2ZpX8uP+tfAWpWcc8Qi5Nb4DAGLwDQxyKw5Q30ALdUD5E2b
 oCew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358765; x=1797963565;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vtZxWMRYMnCd+8QjNXIwPUFXNmYHy6klLlrJI3hFw8g=;
 b=j9oStDbTPO+VRn6lCHru6m5UzNRiYBeeWJWv2mcgcr2rR7IByD+nZFnPg083RR1OtX
 zR2jRuW7CSTnAkWX6+owvvcSPX7bIKrgAaGYjWq27m3zH0tNIOReSSKHZ0EyPz916Xkm
 RZhdL6K0Su799xfcyG1AvPqO4oTC1OmHYgKUJCJNJMYjfmB2pvDiVBrSuT9XWLX3dHmX
 RRES9ykO98qwQnnqmB4GLnzscdVkXUCHb2SicvV+BJzNqvxGQBkZ0r21jokaMWBP906H
 XCjfh1UFRtkCK9gKiEfS6OFtWtMUlgZeAutYDtzSSpHr1innu0MBsdiMUsDLMnKDJk0M
 6dIg==
X-Gm-Message-State: AB4q+uFOdfw1HhnP2TrUczweR2tf36/cDxN+uE9/EM5yQ+FDm+RX42FT
 vUOP/pjOqNqrTRg7QRHKOiR7UODRGI2Y38MLa4UApoSWwBPx59jssDk2XXv/ejI1NxfFtLkGBCS
 lcfsTq8USGbwg3AELbe5AIcx+K8qzDmqfQL3scaus
X-Gm-Gg: AZFdTZeEjH6V+C9oTpC5rWhdnI32EoiaGSm29+QATY59XyJTcG37nUMqRzbDesiEAYq
 eByblZO1z8UhMIgOEi/jFcnF669aaGxW7QZf4jFj3xIN5qbKpemyETyErS2cX25wXiz57y8RoIg
 t5hzMmWbTPnbVtGckgfyc5wJamsZplJTCI8qcVU+hYmydpEf51+AiMReAcoP1yFZLoU3il/mHLS
 YBt3VucsgldA0ZxI2Oguk6rq5qsZRVeAX/iYJeeiQ4nXXeGzCwQyZ4MgVbmTk0TBvRxFlaes2dw
 +BJjEB4207vMdMKriCB3L4QcSK/YqmtnpeR3TvIkeW0EcELA+ZiPF00cw/BQtcKhs0KND1oDqfh
 9FgEyAf56r5aRJ2gliKWZkRW7+iwrMUSg/V5X/w9SCiClp+HaJgym2ugpSIjjp14gQwIy/9FU1a
 hYtxIZKOZELFNVjAcCQquAg6hPGtecSjhS9+9lv98+MJs+
X-Received: by 2002:a05:622a:4010:b0:55e:dd6d:9d02 with SMTP id
 d75a77b69052e-5603d79acc0mr1620081cf.6.1797358764929; Tue, 15 Dec 2026
 10:19:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Tue, 15 Dec 2026 11:18:57 -0700
X-Gm-Features: Aa3M54r2o4Np4l9wAIj9vn1Hr07zjD1N4_3sIuzE2Ks358If1UpHMGc1B6wTJFo
Message-ID: <CAF60PtxwSWc3M+H9ChbWF8-USt=aks_rDfQNBOkUaefvRGPNJw@mail.gmail.com>
Subject: Re: [PATCH i-g-t v4 2/4] lib/igt_kms: Add
 igt_assign_crtcs_for_outputs() helper
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Gil Dekel <gildekel@google.com>, 
 karthik.b.s@intel.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:00:43 +0000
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

> +     for_each_crtc(display, crtc) {
> +             uint32_t bit = 1u << crtc->crtc_index;

nit: Might be worth adding a _Static_assert(IGT_MAX_PIPES <= 32, ...) so
visited_mask doesn't silently overflow if IGT_MAX_PIPES ever grows.

> +     if (!display->n_outputs || max_pairs <= 0)
> +             return 0;

nit: Could check !display->n_crtcs here too so the early return is
explicit.

Otherwise LGTM.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
