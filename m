Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B51606A336
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NtfmpDmk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47C5210FE36;
	Tue,  8 Dec 2026 20:54:40 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37B5F10E122
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:53:34 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f5844e383so52887885a.1
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796763213; x=1797368013;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GcYXc0JsejwTBE8AQKb3pmpbQDr0nIc5ErFUDw+BOMM=;
 b=NtfmpDmkYu4/YGGF+uAUI/i6+anyeKV9kh3QL1vLvE2bb8urVDucoZXeRGVIT1Rnv9
 +cLSk6rUGx6cVWQXvXjevZoVon01DgJIl6vMJ/vc5XSd/BeAdxxTIpocByDJ2x7mILvv
 dlG7vR7a/sU3Z58ONqyNCZsvLo3spqncai+GkYWsgAbUNuQac7hMAHJ/Z9Ox9kniSNTR
 TieoDZP9kcE4spvijA1cn36OY6/f3EekBHduZyVYJ6ESgCzBZK+yFiigOSnjyGaWrfZE
 BbM37gFK1nqIH6vPbSV6YHsfzzS9uho/kg4GrC4yd0EGPoIVLMAX3MYvifiXadHnOcen
 cEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763213; x=1797368013;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GcYXc0JsejwTBE8AQKb3pmpbQDr0nIc5ErFUDw+BOMM=;
 b=S4XgZtRmjXmzHqbpY3UtFTOG/xF+4r2NmBgfrOkhAg9L8nT/cjkQeyKUBG30Xn0nng
 hJnMM3Jfl5sec0qRZKI+UmSegWQMWOEwaAWhUks/q13P4twQJmgxTNZFl6Brk9v/WFDK
 tgM5BD0Jj2/0n++OHDm9CvZkD1gUjqJ7lpgLdgufAGulzHUJZrKKRa0LBEysvUhpapkj
 jYo4anZ8hDWd+aPMFFKnHXq7lOF7kWN7ZiWT5pnS2nb/KwAYsRp1ezMD94kKyg0oMimJ
 IabcJ8AvrDHRaINDy3CmrYKgi50hyKjuJQAIN7/wdLf3CbrKAsT0SYPxSkHmj288Ueqr
 XRcQ==
X-Gm-Message-State: APuU4Z/ar8p5NyEtXInLL1/03IP8E+WF/3K7LZetpE/muneX+HfLaI8t
 W5YPe/cGgxu/U44+WDjd48tCLAmktxVXJNYX8rS6YQWLM/bHwnnQaSK7XTT/0/NJkhMZzYS4ocP
 zbhCDMw8YVOksqWddcc5sLjolHa7ETxZeWFwzEmfyNYL9koVofgneodsttVAkZ4BW8PShROqWc4
 w1kzukhMVqV66+4qW7zBMHMgCYwTeGK5ZlNNKfBKBp25lq8BYR8r2Ja/bWjjjD/W6R+zs=
X-Received: from qkoz16.prod.google.com ([2002:a05:620a:2610:b0:93f:2600:8e17])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:29c2:b0:945:f28f:ce92 with SMTP id
 af79cd13be357-94ac2f69f78mr123726485a.40.1796763212901; 
 Tue, 08 Dec 2026 12:53:32 -0800 (PST)
Date: Tue,  8 Dec 2026 15:53:29 -0500
In-Reply-To: <20261208202830.1358079-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208202830.1358079-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208205332.1619583-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2 0/3] tests/kms_plane_multiple: Cursor caps, FB
 cleanup, and n_planes clamp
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes cursor sizing, framebuffer cleanup, and plane-count
bounds bugs in kms_plane_multiple.

Patch 1 queries DRM_CAP_CURSOR_WIDTH and DRM_CAP_CURSOR_HEIGHT instead
of assuming a 128x128 cursor, which fails on hardware capped at smaller
cursor sizes like 64x64.

Patch 2 stops leaking reference, single-display skip/failure, and
2-display framebuffers, seeds srand() for 2-display subtests, and fixes
two latent bugs that relied on data->plane1 and primary->index == 0.

Patch 3 clamps n_planes to crtc->n_planes in test_plane_position() to
fix a heap out-of-bounds access on 2-plane CRTCs, and requires at least
2 planes on both single-display and 2-display paths.

v2:
- Patch 2: Unify test_fini() and test_fini_2_display(), and run cleanup
  after igt_dynamic_f() in run_test() so single-display skips and
  failures also clean up framebuffers and pipe CRC fds.
- Patch 3 (new): Clamp n_planes to crtc->n_planes and require at least
  2 planes.

Mark Yacoub (3):
  tests/kms_plane_multiple: Query cursor size via DRM caps
  tests/kms_plane_multiple: Fix FB leaks, seed, and latent 2-display
    bugs
  tests/kms_plane_multiple: Clamp n_planes to crtc->n_planes

 tests/kms_plane_multiple.c | 127 +++++++++++++++++++++++--------------
 1 file changed, 81 insertions(+), 46 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

