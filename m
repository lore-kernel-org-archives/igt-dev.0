Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4543606A32F
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FQvSOjrZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6050A113881;
	Fri, 18 Dec 2026 16:30:22 +0000 (UTC)
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4585411387C
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:27:07 +0000 (UTC)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55effa881b1so34308931cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611226; x=1798216026;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2tdKpTkXx6oqpeDoeCUZaMktEqt4VIC8iwLEF7OM4jA=;
 b=FQvSOjrZcFAjs0se3IGtGtFzfFWVJWsUPK4MH2XZEwCw7B5p11L10wvkKy/EQgf81D
 4E6PfFmhtpyWVqbxA6465hTVtdTRVQOK6kDMDeFAKORtL2pDnV0uknrJ95c0IlyGOpWu
 kZF7Meb+pLtRYYlLBsd307J5Mv19ogk8dpAkuQbBst6YPMmpwd3K3/m5egnC3TTIsEgh
 Dvk8LnWpx4sk3hFIK/d3X0CNy69uIUhDvc6ey5muCi15WSLJMwZiqit+Q0rdmASuhz8Q
 qo03A/EkJJ800XgD1KjHBewYbTRFdRrFCwWg2bKnnZuVS/2d/xhODe9+i/IYFdsV0E1l
 guyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611226; x=1798216026;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2tdKpTkXx6oqpeDoeCUZaMktEqt4VIC8iwLEF7OM4jA=;
 b=OFIeDZ2XF00t7rN8AZO9ln7IR/c5nbdlKw5ojTKjcTp3TJWT5HXGx6SYsdgn7SybDD
 Y4s+UgyFE5Kc9ov+RHKKyD23mkHYKOsZfg1oL8+Bu3djPaMyDMiqXzUNEuS+edDPVFsI
 TkatHMNj/LG8NoULjKfXW4PtgwwFyL+i5NkgnQkxg3BLk6ZzZqO3h3ZNZX9FM3PYl08i
 yh+NeVbddLQoyqOlWb/xn5bHlJWmOjffPqbaOS3El8P+tbvsEqYHYo/xWI7IBqsExIoT
 w9kvyX+CMRramzYokcUYJeUduJKMdZmEaxv9nkYbgP9N03tdvF8iVtnuXSlZbjicxPFo
 D/NA==
X-Gm-Message-State: AB4q+uG9LmeGqJXNR3gjGSFER7ngZZPsz1AyIkOcRdK/BY5ifhTtg2Fl
 nynHWHZxQp57aXaYAnRr8lHHurmzFX8Jwd5ItxEpM/B0wrGo2Dz2sXvOwQMV0jx/HkJFz8wBQEa
 p33VZv6CciR72BUmpHkus+hHfKrtcH1czfYfl4ea0uXlViEUll94GvwHRcFWEAGExCjM+aMUSPG
 d/b6e3ztLt3MLV47Ey/2axDxQLbNNIl15nodLTrF7L9dcPjG0iT/e4yPnZBXhL3cgeofc=
X-Received: from qtbw8-n2.prod.google.com
 ([2002:a05:622a:e608:20b0:560:4529:2c99])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5708:0:b0:533:2feb:9fe0 with SMTP id
 d75a77b69052e-5605d021fcamr40943081cf.31.1797611225827; 
 Fri, 18 Dec 2026 08:27:05 -0800 (PST)
Date: Fri, 18 Dec 2026 11:27:01 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218162705.981179-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2 0/4] Enable kms_flip_tiling on non-Intel drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, kamil.konieczny@linux.intel.com, 
 Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kms_flip_tiling only uses generic KMS UAPI and pipe CRC, so it can run
on non-Intel drivers once unsupported plane modifiers are skipped
instead of asserting inside lib/igt_fb.

This series:
1. Adds igt_fb_supported_modifier() (with a pure igt_amd_can_tile()
   helper) and unit tests so tests can check whether lib/igt_fb can
   allocate and draw a framebuffer for a modifier.
2. Adds human-readable names for ARM AFBC and Qualcomm modifiers to
   igt_fb_modifier_name().
3. Fixes old_fb lifetime handling and a lost-event hang in
   kms_flip_tiling.
4. Moves kms_flip_tiling from tests/intel/ to tests/, opens DRIVER_ANY,
   removes the unused data.gen field, filters unsupported modifiers, and
   uses hex fallback names for unnamed modifiers.

v2:
- Add scoped AMD and Intel maintainer Cc: trailers per Kamil's review.
- Carry over Brett's Reviewed-by on all four patches (no code changes).

Mark Yacoub (4):
  lib/igt_fb: Add igt_fb_supported_modifier() helper
  lib/igt_fb: Add ARM AFBC and Qualcomm modifier names
  tests/intel/kms_flip_tiling: Fix old_fb lifetime and lost-event hang
  tests/kms_flip_tiling: Move to tests/ and allow non-Intel drivers

 lib/igt_amd.c                       | 11 +++++
 lib/igt_amd.h                       |  1 +
 lib/igt_fb.c                        | 42 +++++++++++++++++
 lib/igt_fb.h                        |  1 +
 lib/tests/igt_fb_modifiers.c        | 72 +++++++++++++++++++++++++++++
 lib/tests/meson.build               |  1 +
 tests/{intel => }/kms_flip_tiling.c | 54 +++++++++++++++++-----
 tests/meson.build                   |  2 +-
 8 files changed, 171 insertions(+), 13 deletions(-)
 create mode 100644 lib/tests/igt_fb_modifiers.c
 rename tests/{intel => }/kms_flip_tiling.c (86%)

-- 
2.98.0.rc1.299.g237ac43ce3-goog

