Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B353606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LPfuFNUh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2538113891;
	Fri, 18 Dec 2026 16:37:43 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EDF8113880
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:30:20 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923e8c7d8ebso25979116d6.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611419; x=1798216219;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MCnwMO9+p1FafvWpUkEwsF+CkEAm8+tfLYCxDw/7qwA=;
 b=LPfuFNUh6PsSwqYcWji9CgvM8nd5OWg53Q8ml8DynIMlA8CyUH9sSGEs+jV2jLe7JS
 PqfzMKkpdVaVh++RV0Du6px0QiPu6pakzFz0HXZdlYfYNIMVZoU1debPlmMs90nViHQN
 bV1WfylUoiJRgrLBZHlAFBjqvSCWPaUTk/lf6AaVG0a93/DPrp1mHapcBthWh4+0pHil
 49Avyka236P0TSYfx9UhANMwtbn8EZU4FZsGCRE4Frte2xIxSSh6t2qOY6pNuw/NzQM6
 CWHAtF3g+JhMeNSNJ8P1+NvAS7YW7ELCkRhiOuNtpK8Kf7Fck57/i3+eOYi8wyZ7kFPG
 xOAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611419; x=1798216219;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MCnwMO9+p1FafvWpUkEwsF+CkEAm8+tfLYCxDw/7qwA=;
 b=Adq9C/R6dYceNoLgfq96uHMdNA99mjNvzMjaKZGQ9UuK7M3QcMJgi3oS/Zm4QL4q5O
 u6UR2jMNz9dxG3zXd+UHgQ0ynYEby7+jFH32Qyk0fWj38VngDmSTsrq1Yf9KYWZadOMw
 R49rOiZ+GC+1UWq5f4oe/ikl+VZtXIsgM2S+OsOLrNDxFP0YjUBvArgWUjiXelHjqRuC
 MSGn0iLHl3PRJ7soOTqrqtGx5E+9W2pWzPGjzaLjF4+t8n8IzhqALndmNIrumn+1HATW
 Kr+sFGAGN53hzHRWbNGgnNTAQ2oymaAtZ7PMwPeY6/wr4Mk2mcmVz+4r9pc0guSUdonS
 Q6pA==
X-Gm-Message-State: AB4q+uEYL9M1TFrQjMU+23ayVXEOhA12Y4fZWfOfk+xzftzsj0Wctb2M
 DmMogLqd65r9kAe416cpoS2LvAMWaf2roFGyCPrmsW5cx6CHOTdrHT/hui5vZdWV19k2SfIclMm
 tA6Vm+vDlig0FcYzFjsgAPdjxh3u63qiI3o05zNFfGWFuV+XQ4adxBIFmrw4ZcmhIzvPbCRuBiO
 LwLuFpBJEHLjzlhi6fcBahCbzXQMQNKX1ksLFQu3LEceQQ5y2W1vsVY3dkfHfR/2lQxHk=
X-Received: from qtob10.prod.google.com ([2002:ac8:44ca:0:b0:560:2a71:9812])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:4704:0:b0:536:24e4:d8ab with SMTP id
 d75a77b69052e-56050aefd2cmr79228221cf.55.1797611418751; 
 Fri, 18 Dec 2026 08:30:18 -0800 (PST)
Date: Fri, 18 Dec 2026 11:30:16 -0500
In-Reply-To: <20261216203436.1998960-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216203436.1998960-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218163016.1054669-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 0/3] tests/kms_color_pipeline: Enable for all DRM
 drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review, Brett. Both BAT and Full CI finished with zero
regressions for kms_color_pipeline, so I merged all three patches to
master:

- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/0a6b09ac800bf36c52e91b5343452c65c1dc3d79
- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/cf1eeac9d207bbaadc9f7b1e5a04746fe6e79bcc
- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/ffe42fd5f048e707816382661455e003f31a3f3d
