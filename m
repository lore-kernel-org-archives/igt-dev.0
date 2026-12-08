Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA52606A33F
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BZeGdgHV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBB8B10EB2E;
	Tue,  8 Dec 2026 21:02:31 +0000 (UTC)
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C8A810E343
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:01:27 +0000 (UTC)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7cc48fbca26so17104137.3
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796763686; x=1797368486;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FGxTmUXqXL2g7vSU3l+04aVTCHBnlU+n9SjCNH8gDE4=;
 b=BZeGdgHVJ2aAMdCUHF49g5QaSZgjd7+HAE0mfDXyOKbztWEv8vTy4SKpHHPQmg/Bir
 o5npg8DfgUO5lJByuHXRNbhPbQfAIXQWmJ3+Ka5Vd+TFOSGpRZ4XH8A2XwRpWmNj0vHc
 prI56pwCzmly2w4aj7NRFRrD9TBXol0yo9FtSe6Mmu401oy+G1hQ0RKWCb7hxUF8v3wD
 MLxGghc74w5ypdzvVTpzhi8P574qYvuUPq3o3nTRAqxh6Zqp6Eei5cGq/oTuoFArfLsQ
 rrQ4As0ggmaUAfEjB9u5hSg0OWCUv1w6gfKz+zAHDuvHvi42R/3j14pbegOuP/VU4S2x
 2Q2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763686; x=1797368486;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FGxTmUXqXL2g7vSU3l+04aVTCHBnlU+n9SjCNH8gDE4=;
 b=CIjOuV1kMFea+Oxi/yqBg4jqjyKCrHDgleutmX/1cZRFYLDUJZ6FqmbFDvhZJRvb7M
 z0tnyejIUpDWrARx57SESp16DZmiawWQVV2pqyWEuVUWZdgzCt8qgT2ztZRuppfQe9Vg
 HBjOtsPf+tI4Hic2WDwmLQ/rMDKp4zjSDeQOD0nWAA/d9/IYBsdwSAbXwJ8Odt8Ica/J
 Mq8ZkpE8DOo2OYOmxnQpTF4mhfrepbKQ3Gsui3i3NqgxE1R8WFZ/u0XjbJajXracUW2l
 zxKkLG9j40kXUrWkbPUcTUsTY8/pS2PSpIisAWH8jY3WK4vbPL29FkDePy1+vGQ3RenX
 8iyA==
X-Gm-Message-State: AB4q+uGzsn0Zj7f1ybxX7AOfjlxcd0vPuKlx+GX6kCTGD8h91NOcOw5L
 oKApo8dIOYLtu4uM6pgAtkneyMwP2IQhwGarvWuFCe8NH1xZBfQV38ZEa0+pKyp47CI/xe77TLu
 kAotVncrnW60nUNYfx++a1mT5v//Z2q+bOrXBBdHcnKe4M6616YhrUg+bg0sb9rwyS7BR9Y57Kg
 JeYuiW8VIVwpkX0uO/F3pIvOinmn728e2+xDAdbWuMMzbVgsy5YcGmBwuoPi+R1UVga88=
X-Received: from qvnx4.prod.google.com ([2002:a0c:e784:0:b0:921:fd45:25b2])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6102:2929:b0:7a1:f980:e934 with SMTP id
 ada2fe7eead31-7db48fb6cb4mr384421137.16.1796763685651; 
 Tue, 08 Dec 2026 13:01:25 -0800 (PST)
Date: Tue,  8 Dec 2026 16:01:21 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208210124.1709674-1-markyacoub@google.com>
Subject: [PATCH i-g-t v3 0/3] tests/kms_plane_multiple: Cursor caps, FB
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

v3:
- Resend as a standalone thread without In-Reply-To so Patchwork picks
  up all three patches cleanly (v2 was partially merged into v1 rev 1).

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

