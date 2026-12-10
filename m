Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6443A606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ECiXSvv3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1180C10ED4B;
	Thu, 10 Dec 2026 15:50:30 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BB2210ED4B
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:49:24 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d7544d113so16395211cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 07:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796917763; x=1797522563;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ecHCgavcfqLCMesOZKKYa5wjEsjyTRFgAMODBaqAkM4=;
 b=ECiXSvv354UY6J4NTP4yYpYem8ZP/B+Vh/TekCchtQivKBeQVdAtaACPHo6Gvyv7Hl
 Bxio4tBt4anZU+8CJB+L1ZeIHwRP6Zo7WtEVCufBgA4tymQbZz/njPM+YVw4oUy9r+8R
 sP+IjRToqU3ANbte/G5Stl3kYwi6xga3q9lLYkkiODjuld8609ka8zme74CJ7mk9nkem
 0R9dIO6DyYurBUVXTTZ1QgIzMeWuX1I7vG7KGyZj6ymkekcNB1Yr+19YRytxFQSuSYVq
 2dQBVTd9LUaIzAQmpRmZh9lBdAuPPwNkFTd+o1M2QC/UZC1JN/2hgBcZ/VaELv2DZxwo
 h/aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796917763; x=1797522563;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ecHCgavcfqLCMesOZKKYa5wjEsjyTRFgAMODBaqAkM4=;
 b=Zbf7nQ8ddo6LMozJee7rrQs7TCqyxMcDTB4CyDXPPeddMQK68bWYRONatXoUk+e4ZL
 n3nlfY4/i+JXEQCaYaXIwZwsuqjptPhwxvXOONVPjeQGy1m2VW77uZ+yLqJW06b64kGL
 lesd+qQ7cMYJm85s+yVbXaxyfV7owGi+Hj/pitPGQOOIYh3dRub6UpC5YB/7TreDtHG3
 eAtGqNhUc3UOoHqi5uARNMG/YP70VjFk5BsDHReQgoOBClxqNq37PWklervPTxX9F38S
 AAxZ8b6CQV5UmbUYWE4GZMQ+QMauuIg3wg8NXOM0V7noEKjsJoAL6VpM9C0E4K69jiva
 8PqQ==
X-Gm-Message-State: APuU4Z8Eg9gfcLFy5TJaTghR0xlbUrlgxV4BHYeGbRMgHuip3vHfx2HX
 qa6NAPa/coYUUEluwt6HY7fo7OUVon6CIoPQ1CgsUMawfa89uX4psSriN3SzqAXtvosY8bvnZAm
 RQCqBvWKvJwM9SY83bKLYiczuhDklsZnqmStGQA2DB3+2EamGChQgGXSfuBCugB+NDBlF9KRuvV
 CwcYTM5msr3lUMqLHAzUu93LpSd/uDw+1SgkCnOj2PRKheiZH3snTYiqGJLR/jKVZeiZg=
X-Received: from qtbw18-n2.prod.google.com
 ([2002:a05:622a:e612:20b0:536:5635:a233])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:164e:b0:54a:e748:9dea with SMTP id
 d75a77b69052e-55e9910689bmr139691cf.69.1796917763030; 
 Thu, 10 Dec 2026 07:49:23 -0800 (PST)
Date: Thu, 10 Dec 2026 10:49:20 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210154922.1710566-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/2] tests/kms_rotation_crc: Unblock non-Intel drivers
 and drop unused format loop
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Mark Yacoub <markyacoub@google.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two issues in kms_rotation_crc:

1. Scope Intel-only requirements properly: stop forcing
   I915_FORMAT_MOD_Y_TILED for 90/270 rotation on non-Intel drivers,
   move igt_require_intel() out of the top-level igt_fixture() in the
   reflect-x loop so it stops skipping rotation-with-cursor-movement on
   non-Intel drivers, and guard bad-pixel-format and bad-tiling with
   igt_require_intel().
2. Remove the dead for_each_plane_format() loop in
   test_plane_rotation(), where prepare_fbs() ignores its format
   parameter and repeats the same XRGB8888/ARGB8888 test on every
   iteration.

Mark Yacoub (2):
  tests/kms_rotation_crc: Scope Intel-only requirements to Intel
    subtests
  tests/kms_rotation_crc: Remove unused format loop in
    test_plane_rotation

 tests/kms_rotation_crc.c | 67 +++++++---------------------------------
 1 file changed, 11 insertions(+), 56 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

