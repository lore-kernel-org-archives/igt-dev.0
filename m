Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846D2606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SlgMeEHW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BA1610E6F0;
	Fri, 11 Dec 2026 19:21:34 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D0CA10E1A0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:11:12 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921161ab1a2so15883766d6.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016271; x=1797621071;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iOsdkiLlFLGkrzbOvJhoN0SbLqjyERBSLU4eij3fSL8=;
 b=SlgMeEHW9D7gFuFRlLg2ULshJTS9cvBt+hfdx07ZpQSI5VSYIckQfMbA2JvT5U58Aw
 qR30M9KhfIMEIgkHS7YAwuxQYBCmiFRXAr+LnDv9AEQYrqdhJniLdSjR/Tl5MY5oe5aL
 WB7TZGvhbEF4IOnUsXolCGxZ2ot0YNUyy8RvwJ77TAV1wBseZoS0JxcZ1q8neojJX4qJ
 rRiYU1RvKv8Meh0qIpPkaXShcFIN6238ZM0yXf9qiTgwY9gxS7fNbGLinsZI+EE3ysrk
 Dsbxb+zMu+9iGTZIi66pnBeICfWsfbGsdSLs0UF+lDPSRVjUk+gi7TShzSvOyxnLhRF7
 Iegw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016271; x=1797621071;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iOsdkiLlFLGkrzbOvJhoN0SbLqjyERBSLU4eij3fSL8=;
 b=KFYoDwgXuCLXm8iOElqMWspmw+3laLILxsmUEX+3g/ZZvf5rOorPYvZZPfmEvh0QDm
 CZ48JlBjBmfjNWwwFcL6HRK75vXJwLuCverInoip9vtj5GfxIgQh/jiAhb9NJtxNBK0h
 gHzuF+WHDoU1zUO8Twil4CuXhhcFPrcsRfoIUUtE6KEgoXq/vjhVotWIakVPRlndXiLO
 x6c3KxIO983P2DyoT+++FHwUJRCbrYB8IBQmWEbV3DlSkYomrLRmG/1LV/QRfeSEeDv4
 smP623gh/TOrKwX25lr5AWHhZoIy/wwbnGAZ465EjqZ8TyYPcJfJgS3XmfL5hMt30fGt
 3oKg==
X-Gm-Message-State: AB4q+uEetOQiA4yXaynEdxXPEL4ONxxxCFb3xS4gDI6XHtu598WeUX+A
 sB/Esdx+wuKGv6EkqBl9jpAo4N5xa5TjcHnZlm0VI+FHN0SBxa9T64Aii/L1Tj+2qE347AnPUo+
 OxQdKYDCkVQMVDUwpRktR7Q==
X-Received: from qvbcv15.prod.google.com ([2002:ad4:4d8f:0:b0:921:23e0:4e7e])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:5344:b0:923:f09c:8230 with SMTP id
 6a1803df08f44-923f40e9459mr4269186d6.6.1797016271003; 
 Fri, 11 Dec 2026 11:11:11 -0800 (PST)
Date: Fri, 11 Dec 2026 14:11:10 -0500
In-Reply-To: <20261211184112.3694178-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211184112.3694178-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191110.2483728-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 0/3] tests/kms_multipipe_modeset: Support partial
 outputs, valid CRTC routing, BW fallback, and cleanup
From: Mark Yacoub <markyacoub@google.com>
To: gildekel@google.com
Cc: igt-dev@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

Thanks for the review. Addressed in v2:

- Fixed the cover letter item count to match the 4-patch v2 series.
- Added Karthik B S, Ville Syrj=C3=A4l=C3=A4, Jani Nikula, and Juha-Pekka
  Heikkila to Cc on v2.
- Kept basic-max-pipe-crc-check strict max-pipe and moved partial-pipe
  coverage to a separate connected-outputs-crc-check dynamic subtest.
- Carried your Reviewed-by on patch 1.

Thanks,
Mark
