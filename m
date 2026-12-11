Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C54A606A33E
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gdXR0flG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2245910EEB2;
	Fri, 11 Dec 2026 19:28:35 +0000 (UTC)
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D267410EE8F
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:19:22 +0000 (UTC)
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4beee84c431so745646f8f.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016761; x=1797621561;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1zk3c0y63jeDV4mkyfRrANq1VlgExRhc2wuNjEnRm7g=;
 b=gdXR0flG5QV0GQLS04C3wMFRsgBxCyUBiztgbi0YvOP+hQX+a/6QXDb4AU2xopVXr4
 xJg/9VLRIcCNEoKFI/nDQZ3ptyNJTykWln4ACSERg5AC3SqC+vaWy4wkilmzkmQKOXjc
 WDvLAT2J539MSaLswfFd2LEaHPHyKU3aF3r/sIfyxAxaO6EayzxdG60dB6wEdRfOqPk3
 htp/azHLnoIV5yzMNE7A22VTkIj9giUkooLQn1Hko103KrPU7SIj5zjVxw0HOFtZK+SB
 aWHdsf3jQcyyLoZ6oJ6Z1DDglfJFk5X4Y/Pr433PekWwh/cr54sAvH8nPjHLX451iCQL
 SYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016761; x=1797621561;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1zk3c0y63jeDV4mkyfRrANq1VlgExRhc2wuNjEnRm7g=;
 b=tmKU3cOsimJEq1SVyo2X/jt14wN7DjlLungQVlce4cqNE+/EF/nZXH+rs+w/Zvy8Ux
 AQU8lD6uXJWfwnw8bg+6FSs5QQ6H3LCF+2sMG6vmIoxP4cKjtmNsG48/PftqAtOj2S2K
 rEqCQQgehdSP2ejtt0UCeXwreftm4qab9xvalFzBwvnMm8Q7pfS+IEtFDn48fxq8qSu8
 q+GxYY2tInn4LvpW3jWWct9QgVhwFuUvD/pVhMma1k0EfUTphiMtsQ95fnUAhNySppSC
 ozp4N04DtGV7PlcfJTEPWjbW/dzNOSoaammT9uqNUp9Yc/9xXemhrW+Du/scbLrkQlSE
 HxQA==
X-Gm-Message-State: AB4q+uHBIGjW9u02Ip2L1dRX+PC8M8AWawLuJHTN+XxpTy8AH/GGLotA
 ESekAQejpid18xKkgrixaBsEV6jPeiVW9NAOIFSI3T85kzFbi7kb6iKKOjMKo/aMOrcDkZJllWB
 vLXdbyR/LhU8s4tbCApnBbWWrai85iY4Il1lp1pJXoMzmyWEjDB/UwbR5KPT8cT2lK6uZOCque9
 gdKnPGfJEMbj06yAUMVPe50VLA1Zs5yVCDjYJwT3YHmKackAdBQhFVaKdFiLNaqMBpCBM=
X-Received: from wrog4.prod.google.com ([2002:adf:f404:0:b0:4a3:1354:d137])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2387:b0:4ba:a47a:f21c with SMTP id
 ffacd0b85a97d-4e4b4c7d059mr74895f8f.5.1797016760191; 
 Fri, 11 Dec 2026 11:19:20 -0800 (PST)
Date: Fri, 11 Dec 2026 14:19:15 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191918.2569150-1-markyacoub@google.com>
Subject: [PATCH i-g-t v5 0/3] tests/kms_plane_multiple: Cursor caps, FB
 cleanup, and n_planes clamp
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com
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

This series fixes cursor sizing, framebuffer cleanup, and plane-count
bounds bugs in kms_plane_multiple.

Patch 1 queries DRM_CAP_CURSOR_WIDTH and DRM_CAP_CURSOR_HEIGHT instead
of assuming a 128x128 cursor, which fails on hardware capped at smaller
cursor sizes like 64x64.

Patch 2 stops leaking reference, single-display skip/failure, and
2-display framebuffers, seeds srand() for 2-display subtests, and fixes
latent bugs that relied on data->plane1 and primary->index == 0.

Patch 3 clamps n_planes to crtc->n_planes in test_plane_position() to
fix a heap out-of-bounds access on 2-plane CRTCs, and requires at least
2 planes on both single-display and 2-display paths.

v5:
- Patch 2: Move ref_fb from a stack local in get_reference_crc() into
  data_t and clean it up in test_fini() so a siglongjmp failure during
  CRC collection or teardown commit does not leak or leave ref_fb
  active.

v4:
- Patch 2: Drop redundant igt_pipe_crc_stop() calls before
  igt_pipe_crc_free(), switch test_fini()'s disable commit to
  igt_display_try_commit2() + igt_warn_on_f() so cleanup never asserts
  outside igt_dynamic_f(), and paint the background from
  rect_x[primary->index], rect_y[primary->index] (Gil Dekel).
- Patches 1 & 3: Carry Gil Dekel's Reviewed-by and Tested-by tags.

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

 tests/kms_plane_multiple.c | 128 +++++++++++++++++++++++--------------
 1 file changed, 81 insertions(+), 47 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

