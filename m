Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C57606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g8xJ0v+K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E09BF10FE92;
	Tue,  8 Dec 2026 21:48:43 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B647210FE87
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:47:37 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9212d968d19so5436626d6.3
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796766457; x=1797371257;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dhfvy+yJ03Z6J8i1XKrh3SyM3Pvyz0LuAlK7Pwi0YtI=;
 b=g8xJ0v+KfCbbOSOPJjlWo6asB17UEGH+hXbrJCc132PnCYtLmjeZe2sIkL0w0tzO4K
 FWgtBmY7CospbMyB493+e9g8ciUJ1bZsC6R9liciLJGwp7pah0gyncCaweDSCOOtbrDW
 bQHiVpIoDYXaGO1rXxYzNWHOP21FKzWh7q7ZR4XIHIWXcezQ/hHb1f8/wcD4XJ3nGY5m
 rgcxeRkPIQe86RjbYCxA3CXaKmcO9JQVGIOCScG6sZdAK8uy1kslnMjvDsteTcnJnWPk
 SzIdX9LV1rRShmFWnIAMPNqE0J4YXpc1bHxfxW+9rj4JuZYeijYjkJBaE72ApZLMle68
 LniQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796766457; x=1797371257;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dhfvy+yJ03Z6J8i1XKrh3SyM3Pvyz0LuAlK7Pwi0YtI=;
 b=m7/ZxAVa7g/JJK9B9H8sUGPRnMx8GPA4A1kcsVozPatFsSozICfHEHt54CtH0DZSt/
 7pSAmus+i5FKpbdFVCaX3Q29LzQPtkjfK6tLhyNd6HYgr8Bvd3wdEMDvLjrWFIET5MNI
 AbVHF5bDS9Mrv0v1RC9tEqIlaOoff8aR1Qz+u2Y4D2PjNqcamr8KxMu1vJ1U6ahssCVR
 hm4rO15yoj/GSMeW5eQJMLZbhwAzNuoKzSBFoXnUhY/vTcIQsDn0NqjUs1HY4EA/kNdH
 Ua82vIgNyGIkGzbBWAouhXIqvRwnMByOs9DlIYImYTGRpoGddIhCA+1f2Oeakg+RW2rk
 cfZw==
X-Gm-Message-State: AB4q+uHv+ehDhrXOj9sljReD8VmdWsKhxj8f2M3aL5osHVcyOEqbdDvt
 EoD0v5m5z8Bvoy6JUsjfnmDig/VSNd2s9BvQHIt4UHRkdwGskz/oolJ9R14IJ5/VrOKisMae9q/
 Rjut2CQuVKa3XVUZewWk91+bYQqb74ffRCVK2S3alvJioUV5Tvzaw9kL3JgDz43IxyYxGgnICab
 DsyMm/1V1LEMetrOez64VFTJTrqqOnelS3KEhi2b9l0na4YxGr/yl7aedNKT2/6wPyCBQ=
X-Received: from qvbnz5.prod.google.com ([2002:a05:6214:3a85:b0:921:dd48:7d71])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:d86:b0:921:e441:e7ed with SMTP id
 6a1803df08f44-923c35efb5bmr8914746d6.4.1796766456540; 
 Tue, 08 Dec 2026 13:47:36 -0800 (PST)
Date: Tue,  8 Dec 2026 16:47:32 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208214736.2122879-1-markyacoub@google.com>
Subject: [PATCH i-g-t v4 0/3] tests/kms_plane_multiple: Cursor caps, FB
 cleanup, and n_planes clamp
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com, Mark Yacoub <markyacoub@google.com>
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
latent bugs that relied on data->plane1 and primary->index == 0.

Patch 3 clamps n_planes to crtc->n_planes in test_plane_position() to
fix a heap out-of-bounds access on 2-plane CRTCs, and requires at least
2 planes on both single-display and 2-display paths.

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

 tests/kms_plane_multiple.c | 129 +++++++++++++++++++++++--------------
 1 file changed, 82 insertions(+), 47 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

