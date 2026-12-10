Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C950606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 20:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CVF19iX7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EED010E143;
	Thu, 10 Dec 2026 20:23:23 +0000 (UTC)
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9A7B112E7E
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 20:18:31 +0000 (UTC)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b3b7d66416so2352087b3.3
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796933911; x=1797538711;
 darn=lists.freedesktop.org; 
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=L/of5qwjmjAiIUIvzQp6JvypFEeOwjZ/espSkTV6+Hc=;
 b=CVF19iX7fIw72AnJbz42gHn3dlun1w7yrAKoAz9FGtvS/LbOwhnKLQz9DJfauRzPQN
 CxRPcETtFGyylJQSEmrziCHsWqAOXF/bkTtuMzv7mkSVUPr+y6iL6F/SwTYSKgBvxW7h
 jAQy1omGASuHrrm2TrGPzSwcmuVjWas6lBRFwfp7cnq5eTHkpaqILCJP/CQaILL7hB5i
 fPrlegGvqqg6FTdihipjhklFWqgr46zFD4bo8YiQrQd+7i9C4fyGVUdThbdHl8gLJd0D
 iG9KDKkMpJLxPEoT/+XDf6iMI33x240FlwitldVV/cB+6r3yZ5JSWBNeugOTtZqP1bL6
 KKGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933911; x=1797538711;
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L/of5qwjmjAiIUIvzQp6JvypFEeOwjZ/espSkTV6+Hc=;
 b=18pRH8Iwio+F1ETtEhazozlskiTOphun1A7CLqgimNQJlP1/J7YE6T2QBirqcu4mDa
 7tT6DRnQBerCDMWMEGkbPp1wJuIIQ2MkZMbWEoctyo0RYP/5N+CxEUmZ+0FQ8L++u0yD
 On0V9Abovg9H/PMzsO4YhQAexXQhnVGvtZRtEq68qaSfrKm3hI83ok7VtosKF0SWVPht
 /Eh6KEN+PVpudsDCaxPOqR8XrPVzpHdUUBPen6BqgsKGVhvMw7BLxieT0/5AOJ/e8EY+
 30zKsDLjno4Zrt87ayzfO8lrhBMK8NiPIhsaxZmiOMiTZzcx3Zd8Psa3knEcnjHMgHXs
 AC+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGmQD2U9yuJZnVC79p/C9c8ZzaqHEdA7iIbHk9oJJcsbTR8xkVBCTMHKdNX78zeuhwW1Vl3B8zJ@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ompLneqiQmlDEOR9xdmwWyKigoQR4qo/BIL64+FhLdl5XLcKp
 DmvGRef/7HhUCkhRGCu2XOpHgQ+SIE3rHximxclXB7asU9LQRHERKCpUAIu6h6H+0kDdjxRqPIK
 rcnkeQgn1Lz4Y+A==
X-Received: from yxsk8.prod.google.com ([2002:a53:cbc8:0:b0:676:8cb1:1273])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:1446:b0:67b:d69b:24a6 with SMTP id
 956f58d0204a3-6804fe95da4mr292831d50.15.1796933910621; 
 Thu, 10 Dec 2026 12:18:30 -0800 (PST)
Date: Thu, 10 Dec 2026 15:18:29 -0500
In-Reply-To: <20261210154922.1710566-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210154922.1710566-1-markyacoub@google.com>
 <20261210154922.1710566-3-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210201829.1064187-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 2/2] tests/kms_rotation_crc: Remove unused format
 loop in test_plane_rotation
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

Two follow-up items to consider (here or in a v2 / 3/3):
- With the format loop gone, each rect is visited once per pipe, so
  crc_rect[].valid is always false on entry and data->last_on_screen is
  always a copy of an already-removed FB (making its igt_remove_fb() a
  no-op). Cleaning up that dead cache machinery would make the test much
  clearer.
- Please Cc Ville Syrjala and Juha-Pekka Heikkila (who authored
  test_format() and the CRC cache around this loop), plus Swati Sharma
  and Kamil Konieczny, so they can weigh in on dropping vs. wiring up
  the format parameter.

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
