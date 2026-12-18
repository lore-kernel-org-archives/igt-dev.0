Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18E8606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VDy6I3yp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82FE310F204;
	Fri, 18 Dec 2026 16:38:45 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED82510E034
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:33:27 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495dd0f07eso480922285a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611607; x=1798216407;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cfTxtXAnZW9HINe9FivLWe2k/L1p0n045t97PZxUMqU=;
 b=VDy6I3yp/i3kTSwwQ+YBdCRhl9Ek1eFMAD5dTQU3x78d1rBXuljQ9V0LT0ahF4Aqy8
 ClQyoOyvwYhCtyoGG38NAEZmaBKhcQVJNHmy3LQtd+f+zPx6nVZXsBGLiE3a5xgDvYBB
 XCYtB9jMmx7sK2sQaGDXvsy9M3jUac9EdtC5A9ykPOxgm0M/pbsMTw2m513zakO0g3os
 Jzs07yMlJKYMaWB9OWnKkw+1stNeHH7mrWpz1jJBXUMz0i4jFN36NAcGTM5OcoyhX4SJ
 RYlY8bJvCajKAXVAfyebRaaLlBJNDdTXhguP2LWTxiQGLF077EZv0a6EoaBwqWquIXe3
 a5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611607; x=1798216407;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cfTxtXAnZW9HINe9FivLWe2k/L1p0n045t97PZxUMqU=;
 b=xJZmiSSKeHVcqW6bsDs7qmF/IXyUdBXI3WlmFrZLZbAUaNbqfx6DjwdIiSCHsRuXQj
 01l8UqucnsK8MPKW7oQva9tA7Lnq2J4Ae6tTatVRoe75zjkokrOVSo9ApCnlR4eFOBz/
 mrz9UTulcwwIObMsijdzDIU1Q+Sa6zRwnpQXc89zRCxmDyfZ2w9R5xfvuwuvoP4bJCU0
 hFXClxhMJ6MX43J9+kz9pOA8LlsyG4s3X4QdC6yN/3Jc8UR1o7znMH/GOR3w4M6k3nb4
 ts3q4XtMbwr9V0Z803BsT9As9/VY6gw7y1OWoax1Ono3049lktM/Ev5uv8lyf2R6xg37
 sLyw==
X-Gm-Message-State: AB4q+uHdjsrqCCze3PRC5OK3Rdg7R2zj25hlFzBGjFLz3YyB0XzV63In
 2BvPdii/5nul9O0AyNDvEL/KSQAnF2YuPx2r0UVBikmvAcGHII6Ht+Kea4Ef/LyEoxdJlRzAmN9
 Mh+dOKClMkWB+ClD7lGkxIRZex0RodbpM24PrPF0Q91MbhiO4fxxG3bdOpXJNHsRdhOssx0rGE0
 P3vpTu3a0iFnOzmBt6eh2rVwX622KdYDeMM5UfY4rRO6T9Z774EKszhAFIDzETm1OaJ8M=
X-Received: from qkbec5.prod.google.com ([2002:a05:620a:4845:b0:94c:e765:20f9])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1208:b0:944:14f9:8ef5 with SMTP id
 af79cd13be357-94f13559a11mr846759185a.59.1797611606553; 
 Fri, 18 Dec 2026 08:33:26 -0800 (PST)
Date: Fri, 18 Dec 2026 11:33:25 -0500
In-Reply-To: <20261216182628.3504071-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216182628.3504071-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218163326.1122735-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v2 0/3] lib/igt_aux: Improve rtcwake probing and
 pm_test handling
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

Hi Brett,

Thanks for the reviews. All three patches are now pushed to master:

- ac24dcc96 lib/igt_aux: Restore pm_test on suspend failure or exit
- 66d8da926 lib/igt_aux: Fall back to rtcwake -m show when -n is unsupported
- 195e35b73 lib/igt_aux: Allow overriding suspend test mode via IGT_SUSPEND_TEST

Best,
Mark
