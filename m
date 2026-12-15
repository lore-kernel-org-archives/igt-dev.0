Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645F0606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YOSfjHfL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B4A610E8FE;
	Tue, 15 Dec 2026 16:44:51 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3512410ED1E
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 16:43:41 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921dd972129so18859606d6.3
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 08:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797353020; x=1797957820;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8IHhANWlee2O8kucABdYWyRLrgLpwCha4KOwGKHqF78=;
 b=YOSfjHfLFRwHUPNh2HyJ4lS8L2nFpAS8IneqNhduQQaP5asLevJzk4YorzT2I024h1
 zot4BhUfZMurqNxeMXx7xTM+DS995JImvxMBHTC3yrumY3c/JcazAW01qef6S/asb356
 77IrRP46bJwToi4SXJJffIxJ7FC0lP3o1dtYhlKSLWY+ormwv7e1IQs3GjP4jr3e+hC+
 blPBwN6jdNMbk7dVo0Wdy7xFTLJhrX5iL3BN3XiaX5hTTS4zuasVVfORG0punb+sB2DD
 3wVycQTW0JCQHJjvVac3F5hWJ13vilUMJrQdOGIwL3MRRs+J9OfTwOapbLncdxXjHkc8
 nAxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797353020; x=1797957820;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8IHhANWlee2O8kucABdYWyRLrgLpwCha4KOwGKHqF78=;
 b=dRYI2d/gh6i0zAsU4n6DlHekYMCWbdsRD34Aece/sCwaWv4obNFypHTzeR00xCBV05
 zlE2yT8C4SiGnmhJtjVn+WQeAhZ5q2GoBhCtSCzu6+7Sh6WtiRYJKzcdYB14ExsCGILk
 d13KkR4KHhsNhkUMo8+NQ5nNxBAdz3Gd0oJ9fJZsEBPiDefcuz9l815ftf2F1RVac8E9
 MZLnXMmeq6K7jfUqeTt/L9awJO0V/mCbVh5RNIE2I3iqLy96a15mbjVozzaUo+71t5RH
 VtbtgkHDnmHeWhUK1+HhsoPe8Nc46JD0YBHxLkTUsZ3HjFJLCEmvJoIpYolafqtwQWZG
 VbBw==
X-Gm-Message-State: AB4q+uENAqMS5mYiNeTVz+eUehe4dtwe4z5bpts+PHsy1tt3Yt2MqPug
 1KWeVgkUzOVaQu1uVXpYdb7ceOJA0cfQByB/JrE4g/nVKKi8D9NVfjRaoG6bm8SPUIUafS8wHzM
 i/6Ic24e1P59jbazlpI9j2Q==
X-Received: from qvty1.prod.google.com ([2002:a0c:ff41:0:b0:921:eca8:bc49])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:2f03:b0:91c:73c6:2d68 with SMTP id
 6a1803df08f44-924238ba63bmr47227666d6.5.1797353019804; 
 Tue, 15 Dec 2026 08:43:39 -0800 (PST)
Date: Tue, 15 Dec 2026 11:43:38 -0500
In-Reply-To: <20261212001922.4111813-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001922.4111813-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215164338.3729828-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v4 0/4] tests/kms_multipipe_modeset: Cleanup, valid
 CRTC routing, partial-pipe subtest, and BW fallback
From: Mark Yacoub <markyacoub@google.com>
To: bbrotherton@google.com
Cc: igt-dev@lists.freedesktop.org, gildekel@google.com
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

Hi Brian,

Adding you as a reviewer for patches 2-4 of this v4 series (patch 1
already has Gil's Reviewed-by). Intel CI (i915/Xe BAT and FULL on
Patchwork 181283 rev2) finished with no kms_multipipe_modeset
regressions.

Patch links on Lore (and Patchwork):
- Cover letter (0/4): https://lore.kernel.org/igt-dev/20261212001922.4111813-1-markyacoub@google.com/
- Patch 1/4 (already R-b): https://lore.kernel.org/igt-dev/20261212001922.4111813-2-markyacoub@google.com/
- Patch 2/4: https://lore.kernel.org/igt-dev/20261212001922.4111813-3-markyacoub@google.com/
- Patch 3/4: https://lore.kernel.org/igt-dev/20261212001922.4111813-4-markyacoub@google.com/
- Patch 4/4: https://lore.kernel.org/igt-dev/20261212001922.4111813-5-markyacoub@google.com/
- Patchwork: https://patchwork.freedesktop.org/series/181283/

Thanks,
Mark
