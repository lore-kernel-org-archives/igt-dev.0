Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7F7606A33A
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jwGkCMVt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE95210FDE3;
	Tue,  8 Dec 2026 20:20:27 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BB1A10FDE3
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:16:36 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921d248bf3eso571936d6.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796760995; x=1797365795;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=acKMGISwuTptssRsT8HV98UsbZjBZIMNpvCxyEdjytg=;
 b=jwGkCMVtao87E/+xExAViE/+JqX1L0IPewA0YEARROHzKzHeqZUT3muLja+ud5NRmT
 0ZUPt+ea6vMr3blBp5sWyQbkyXWOwFBHK3+raZLtKBOyaKbMgbYbMnwrwQunjBiBB91S
 B3MxsfnQF5XvlOsR3clxAB3IqHBxSpzjnoxNVIUi558YfLg0gf6xkqCyJLOwjoxY5FUz
 3P8m6h+0BKOUKtXgXx/VYoRJlP5/IhOob6kUvVBqurtvnEN7B0DiXn/74MLaPEAdSuE4
 JMUGTDcYHYrTgooqte99mTXJRnSHivkIgcjr2Y7Lezdu037VBjrYurjfKJB4ZY34Gu8G
 Z35w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796760995; x=1797365795;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=acKMGISwuTptssRsT8HV98UsbZjBZIMNpvCxyEdjytg=;
 b=oqGGafDUs4mJorV1F2J1xK8mjprlM6hnDeqYifwnYbDYGpho6b22Mf35+cYy/z5pAW
 Xu3JSRGcWzCSSphLGDvHawi096YYqA2uF67LVOIW+3mEm2tZ9J8brR1kxqEAgs+Odqv0
 RGGuFn84mPkSMFB4/Uzt4y+leH4n6f3uKxvjFiYZktYfa08hA/V8tRGX6nLKX0qkio9P
 w+KhF/NQ7KxLRrZ6vCcFsOMfByg6ELenAItLpvlEOF2gpLkfXnpdUHRFWRy2zZ9Uy/aQ
 0Wb+uN+ACfx1Jj5bzieAyVR3u1TKNvnCeKWwqUJuRTaQtZiJozaIqMQvLqlXX3brdMKb
 u0Vg==
X-Gm-Message-State: AB4q+uEYjOn16tDeq2dtPIprCmgBidxN9+FARvT8J78gda+zJoFHGVCt
 c0yoaKhlKBtHHW9FmdzsHAmwcHT7h4e1BG64QjFcZb/DwZs3X0cMOJS1r/GJICMB5RwxZxfhCiP
 aBWoNBa3Mqo7ZBg==
X-Received: from qvhq4.prod.google.com ([2002:ad4:5ca4:0:b0:923:b2f0:b37b])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:2503:b0:91f:22c1:65f6 with SMTP id
 6a1803df08f44-923c37087c3mr3954786d6.38.1796760995064; 
 Tue, 08 Dec 2026 12:16:35 -0800 (PST)
Date: Tue,  8 Dec 2026 15:16:34 -0500
In-Reply-To: <CAC0gqY5+h4=+=V32SsKnBiUVAi30dpKaUXrT9Z_ihe1uRPRcHg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205040312.350521-1-gildekel@google.com>
 <20261205040312.350521-3-gildekel@google.com>
 <CAC0gqY5+h4=+=V32SsKnBiUVAi30dpKaUXrT9Z_ihe1uRPRcHg@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208201634.11830-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v4 2/2] tests/kms_setmode: Skip non-scanout sinks
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>, 
 Melissa Wen <mwen@igalia.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Alex Hung <alex.hung@amd.com>,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

On Tue, Dec 8, 2026 at 12:45 PM Mark Yacoub <markyacoub@google.com> wrote:
>
> > +     igt_display_require(&display, drm_fd);
>
> One small behavior change: igt_display_require() also does
> igt_require(DRM_CAP_VBLANK_HIGH_CRTC) and forces VGA connectors on, so
> kms_setmode now picks those up too. Neither is a problem in practice,
> but it might be worth a word in the commit message.
>
> Reviewed-by: Mark Yacoub <markyacoub@google.com>

Good point; documented both side effects in the commit message and
collected your Reviewed-by for v5. Sending v5 shortly.

Thanks,
Gil
