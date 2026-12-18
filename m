Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84339606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VjWPSXXK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32FB510E626;
	Fri, 18 Dec 2026 21:03:21 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAB4610E17A
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 21:02:09 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-934963b2bc0so542519085a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 13:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797627729; x=1798232529;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1lvx1y+vtO1qWtUmX2ZEwH0X1P6qvKoHxwlJK+KvtC8=;
 b=VjWPSXXKhYwxJivanTkOBasP8TEN8J7QwnaQ0v67jp+r+3Pe3idtSaaDGxLkptLl2I
 heu6jyGu26/hMZRZC6mfQnUplCyXybli8gumJnQnLJr9LdB2izCR28MJSyvKoKo0t6qM
 eR9mYYPT7wbQu7H0eB72Etoh2kY87f7FwGiuOOMdJS3NUnWhmw4BD6YUnWDLksk+cux5
 QSSDECh/1Vo+LARCPEUb2G4c/XB7o2T3Btqukhv30pUzXWrv47ZcuXyvMuHnBlRoKOnC
 W4NsNJjsI80B9XHVSQw+RSy/MHtQs2QSapcJJIh1Tahw5CO/N8u8mKiS0MPxRTackLLO
 b19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797627729; x=1798232529;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1lvx1y+vtO1qWtUmX2ZEwH0X1P6qvKoHxwlJK+KvtC8=;
 b=OwnRcxiCTB0DJcB9lMjxlLgkTWayc1jJMN+BGOPLhWogWdtQv0myXdbqzbUZC3Agds
 euIcUmYiBGJwuL2ZKjHKSiNMO1NDMD2VMC0SwIGJSf587zrg+UyVNZJRLtyukAZIlGiX
 cS3q/OCcqp+t7KulMgRHu6wTUF3Z52eKQyJeHgBSQRT99tlgvIqeGQW4tosRJaYK1xch
 ND1qEPxTk2LSdCnshTRowLaOAKCE1gq08smwrhZwS/ii8ZKLZKkfMZ4Rq5A6q1AXQFWx
 +eJbM8p7R9M0iuENSuBAjIY4tBIeJ7u7Pw+30/cEwg99rap9cNxhFW6MXT+bXKy7oZFF
 3IbQ==
X-Gm-Message-State: AB4q+uEM5ts5kU0azWa9kq3i15gbmUXo9cdj8dFNK/G6PD9OHjaJJAQc
 FTFCLDjHneqTfdYpd0uVLjrKKUZ2LRB+YM9I3yLgBXZBqwYVdLrZvyhLjjbfYLPqHzONNcuVgd+
 cuBheti930+cGuyNSsJ53G5t1LBBsJsftg242UVZgHHClQ6gJJqGXqBC6uHflwOKYPDqybjgp07
 6GiPeD5+jwJha/Ut/tQvDNGMlihyAVTxLrusSQ+o3I3jeagbprch2vLeRFtFDpEcJVl1Y=
X-Received: from qkkb13.prod.google.com ([2002:a05:620a:118d:b0:94a:d19b:91dc])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:148:b0:94a:8bf:19b7 with SMTP id
 af79cd13be357-94f11c0ddc1mr880643985a.18.1797627728049; 
 Fri, 18 Dec 2026 13:02:08 -0800 (PST)
Date: Fri, 18 Dec 2026 16:01:45 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218210207.1287859-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/4] tests/kms_pipe_stress: Fix portability, lifecycle, 
 and move to tests/
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Jani Nikula <jani.nikula@intel.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Sowmiya S <sowmiya.s@intel.com>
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

This series prepares kms_pipe_stress to run on any atomic KMS driver
with pipe CRC support and moves it from tests/intel/ to tests/.

1. Fix CRTC/output pairing via igt_assign_crtcs_for_outputs(), store
   each CRTC's highest mode by value (avoiding a UAF when
   igt_output_set_crtc() refreshes connector config), validate mode and
   planes together, clamp plane counts, gate ARGB8888 cursor FBs, reset
   display state before removing FBs, and assert at least one pipe is
   stressed so modeset failures do not silently pass.
2. Fix worker lifecycle and thread safety: use atomic stop flags, mask
   SIGALRM around pthread_create(), scale CPU stress buffers against
   total RAM and 32-bit VA limits, and run Intel GPGPU workers via
   igt_fork() with per-process drm_reopen_driver(),
   intel_allocator_init(), and an exit handler so mid-subtest assertions
   and fatal signals reap workers cleanly.
3. Open DRIVER_ANY, require pipe CRC support before display setup so
   non-CRC drivers skip cleanly, skip shared planes already active on
   another CRTC, and guard Intel-specific devid, rotation, GEM, and
   GPGPU paths behind is_intel_device().
4. Move kms_pipe_stress.c from tests/intel/ to tests/ and move it from
   intel_kms_progs to test_progs in tests/meson.build.

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Sowmiya S <sowmiya.s@intel.com>

Mark Yacoub (4):
  tests/intel/kms_pipe_stress: Fix CRTC pairing, modeset, and cleanup
  tests/intel/kms_pipe_stress: Fix worker lifecycle and thread safety
  tests/intel/kms_pipe_stress: Allow running on non-Intel drivers
  tests/kms_pipe_stress: Move from tests/intel/ to tests/

 tests/{intel => }/kms_pipe_stress.c | 655 +++++++++++++---------------
 tests/meson.build                   |   2 +-
 2 files changed, 304 insertions(+), 353 deletions(-)
 rename tests/{intel => }/kms_pipe_stress.c (56%)

-- 
2.98.0.rc1.299.g237ac43ce3-goog

