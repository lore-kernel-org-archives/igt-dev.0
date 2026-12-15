Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3846D606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CWqEfBJy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1AEF10E185;
	Tue, 15 Dec 2026 19:47:06 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E11310E185
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:43:51 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9496ff065bcso144405385a.3
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797363830; x=1797968630;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Nalc+2Nkx5CZMAmHY86EUCX4QmahHKXBnGFAX9w7Zbs=;
 b=CWqEfBJyeYyriIEyn8HMyLTCf6yKKn311z3hqfrr8sEyEUt9n/tIjlbdfUsgyVgdd0
 KxZrouplCD8kRBPswtzpfdp+3TxowR7TlM2IsAqJH/8gL0xDqVMSuEOLk2X1MaPqX2KA
 gA7SY9VPVa7ciPWRYpzxg46S9cGtTTCCFVqCNDvEIAlrlLmARdomVtjlpYzYUQ7yNDfg
 1TPRQPv7Ti07pU4fvBvHF6h/m2qrJ4QDJBlwaJ6uhVweCO03pVH0I/BPJt5AJUHWw5ww
 DAjJe9OPYHU1URoLsd+X8vk2GcJdM2tbHaVNijeDSQ5/kotTYGDeT5ny9A9bVK2nIDZk
 pD+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363830; x=1797968630;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Nalc+2Nkx5CZMAmHY86EUCX4QmahHKXBnGFAX9w7Zbs=;
 b=S6ORDbveagdKw169U6YYHNH1b+CkB5QLJYt7Y06NnTheIPZlo81gc+iU+/p6DyLfz8
 M0+B532Ac0eM2jh9/8kNXkALUqk7h9oiEH0ShBPne8AA/EJHDM8gT7Dlxs9xh7Og7YuN
 rZI7jKWG+6zGm3XcO9vqSrMFG0YFqqt2kC6pNm78ODMJqLig8hf8GtKkTD5Lv+kQlFYn
 PYRvlN5caWgeai0JczE7o/1iYX5iiX+osSSUgMpiCb1owk4Yz1j8sDUlyfDifbxHO3x6
 tWzjxU48k3P0ptd6+uCUaW+vHrZLwE55RPMEiv0NskUwOH1LVEUL7UBuGG9lSItL+wQm
 0ctA==
X-Gm-Message-State: AB4q+uHmty5V9OIqLF54ZSqrjDiloKIFe8W+6p7PxeqFcpGJvqK7dPFK
 K5QvcckWJqyuQ/T2XIxhZzhzzEGuPIJxkRjw6HnG2hbsGpMNMAgAPBKRoDOPjZQ8CVvDo0xaAdW
 rk+lQAnZFZaPtYV6u20LC5LeSiRoxQVDUsjceFCaCa9TxgqDecFOgprBiyrdTsO9jd0UvQxcDL2
 +mfuFppaKoqlUWS9kwzY+DSj+sbpM8uE548TPtMWijr0IdtkcF7Cv3Eybu1OHwsuWyy90=
X-Received: from qknse6-n2.prod.google.com
 ([2002:a05:620a:8706:20b0:94a:c716:d7d8])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4898:b0:94c:a23f:31eb with SMTP id
 af79cd13be357-94d41c31b1amr50728685a.0.1797363829935; 
 Tue, 15 Dec 2026 11:43:49 -0800 (PST)
Date: Tue, 15 Dec 2026 14:43:46 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215194349.1047045-1-markyacoub@google.com>
Subject: [PATCH i-g-t v5 0/3] tests/kms_multipipe_modeset: Valid CRTC routing, 
 partial-pipe subtest, and BW fallback
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, gildekel@google.com, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com, Mark Yacoub <markyacoub@google.com>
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

This series finishes the remaining kms_multipipe_modeset improvements
after v4 patch 1/4 ("tests/kms_multipipe_modeset: Clean up CRCs, planes,
outputs, and DRM fd") was merged as commit b7f4ff841ce5:

1. lib/igt_kms: Add igt_assign_crtcs_for_outputs() helper using
   bipartite matching (Kuhn's algorithm) so multi-output tests honor
   connector possible_crtcs masks. Carries Brett's Reviewed-by.
2. tests/kms_multipipe_modeset: Use valid CRTC routing and add a
   connected-outputs-crc-check dynamic subtest for partial connected
   output counts (2 <= N < count_crtcs) while keeping
   basic-max-pipe-crc-check unchanged for full max-pipe coverage.
3. tests/kms_multipipe_modeset: Fit simultaneous modes within bandwidth
   with igt_fit_modes_in_bw() before failing.

v5 changes (addressing Brett Brotherton's v4 review):
- Dropped merged v4 patch 1/4 (commit b7f4ff841ce5).
- Patch 1/3: Added _Static_assert(IGT_MAX_PIPES <= 32, ...) in
  match_output_to_crtc() and !display->n_crtcs early return check in
  igt_assign_crtcs_for_outputs(). Carried Brett's Reviewed-by.
- Patch 2/3: Called reset_test_state(&data) in the closing igt_fixture()
  so active primary plane FBs are detached before igt_remove_fb().
- Patch 3/3: Dropped igt_fb_set_size() and igt_plane_set_size() before
  igt_fit_modes_in_bw() so igt_plane_set_fb() covers all candidate modes
  1:1; moved igt_require(intel_pipe_output_combo_valid(display)) ahead
  of igt_assert_f(fitted, ...) so bigjoiner conflicts skip cleanly.

Mark Yacoub (3):
  lib/igt_kms: Add igt_assign_crtcs_for_outputs() helper
  tests/kms_multipipe_modeset: Use valid CRTC routing and add
    partial-pipe subtest
  tests/kms_multipipe_modeset: Fit simultaneous modes within bandwidth

 lib/igt_kms.c                 |  77 ++++++++++++++
 lib/igt_kms.h                 |   3 +
 tests/kms_multipipe_modeset.c | 185 ++++++++++++++++++++++------------
 3 files changed, 201 insertions(+), 64 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

