Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A507D606A330
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z86NuQqA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 532DF10EE5E;
	Mon, 21 Dec 2026 19:34:03 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3259110EE5E
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 19:32:44 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9547fb7cacbso215821685a.0
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 11:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797881563; x=1798486363;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bMsEv6UhqvCUeRqYYi8Qhx9yifK3jqNeSL1ax4s7cYg=;
 b=Z86NuQqAE4dPtx/vUh+C0M3bUq7o3YKauzyStB8qVCd2bzBRbx+ZIE+fWFTbsCa4TE
 s1U5Q6ufZyqJ/MoaMVtRPUDEjjltpYFLc/9+MIqBB6ajlOGTaI2gHWtXTQtXEjHRv3rL
 KHMV3hNnUjJO8SliqP7YGLLFLNOnJgbxJMYE8VohcBTrzgVx5sEDvqexGO73eyFYFb0C
 zpAuInHSiPBLUx2vzq5+M+0EGZwJyidsMUpeg08Z9+Qk8xcRuM+xZ1JO7Ih1eDfrDOZQ
 mDTi+z7T+V53nyVtiWljgTmlyDHY7VX+6dbkbbUBodZcQUdOs/N4Iz9uPT9uuOCghfEs
 /dPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881563; x=1798486363;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bMsEv6UhqvCUeRqYYi8Qhx9yifK3jqNeSL1ax4s7cYg=;
 b=dXdvq+KaYG2AwfPlgBfibWQMRXJBExrj6VaiAylZv5x/iu1gy9ab4WTgpMu17jwDNn
 R/qoyMXpNXPjo54BrV4fnxMMDrto8rILBcSzyPPahD6IiLLbmQmRsS8u1wnHcKtfrJrA
 ZFpWKDX/vSauH28YCvxziac9KXURnsrQENtp0DflO5mPd0yoZYT/yHQKxjqYT7FtrY7/
 M6IQr7JUjT5eXeXtbMArdc//bfshV1PVenWRNTb3H3FPFKhQdqrhLOy46CdukhuIzcF9
 nRAUpruuZPbbjZ9N75GFU/vnCCO5YSx4DDd2ASxumKLh1hCta51/LdSyJ9svP4hYEvpS
 5haw==
X-Gm-Message-State: AB4q+uExcHS7+m79r/QjnaShtA2lKTcsdnz2+ACOTjtQ4yewW4+V7F0n
 tOnvTTWArynJR/KzzzO93NlnitILE2cvRzCAaTz0uOo2Ypy2OZSBiaQpzlBi5SUpm0jeVcUhrj/
 X0B6VdaNiRyNmnbTz9yhY1elYEYf+HSdpYTW2GgVRIq1pQwWUe+la9zabMwZh5JcE2vBgix5+p/
 AFNaQEsQX4sHl9SxduLx/r8XVtFuN6qIGgAf5goETeSQB4ODLDPNDj5DP0tsmL3pmU1zY=
X-Received: from qkbj11.prod.google.com ([2002:a05:620a:522b:b0:93e:72cb:e68c])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:459f:b0:953:de73:4569 with SMTP id
 af79cd13be357-953de73480amr903739285a.13.1797881562502; 
 Mon, 21 Dec 2026 11:32:42 -0800 (PST)
Date: Mon, 21 Dec 2026 14:32:37 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221193242.518241-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2 0/4] tests/kms_mst: Make kms_mst driver-agnostic
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, jani.nikula@intel.com, kunal1.joshi@intel.com, 
 suraj.kandpal@intel.com, swati2.sharma@intel.com, 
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The v1 series was reverted (efeb07213..fc56a80ea) after Jani Nikula's
review feedback [1]. This v2 reworks kms_mst portability from scratch
to address each point cleanly:

- Do not touch lib/igt_kms.c (dropped the -E2BIG/-ENAVAIL errno
  workaround; driver-specific errno behavior belongs in the kernel).
- Do not touch tests/intel/kms_joiner_helper.{c,h} (no !is_intel_device
  branch or raw pipe loops inside tests/intel/).
- Move the generic kms_mst_helper.{c,h} out of tests/intel/ into tests/
  and update its callers and test config.
- Replace kms_joiner_helper in kms_mst with standard IGT iterators
  (for_each_crtc(), for_each_output(), for_each_connected_output(),
  for_each_connector_mode()), intel_pipe_output_combo_valid(), and an
  is_intel_device()-guarded non-joiner mode selector.
- Attach a temporary primary FB during igt_fit_modes_in_bw() so atomic
  drivers that require a primary plane on an active CRTC do not reject
  every TEST_ONLY commit.
- Move kms_mst.c to tests/kms_mst.c, open DRIVER_ANY, and require
  atomic modesetting.

[1] https://lore.kernel.org/r/6d8fc0c8918191957b10d4baf726602e11b2b3bc@intel.com

Mark Yacoub (4):
  tests/kms_mst_helper: Move generic MST helper out of tests/intel/
  tests/intel/kms_mst: Drop kms_joiner_helper dependency
  tests/intel/kms_mst: Attach primary FBs during mode fitting
  tests/kms_mst: Move to common tests and open DRIVER_ANY

 tests/intel/kms_dp_link_training.c |   2 +-
 tests/intel/kms_mst.c              | 349 -----------------------
 tests/intel/kms_test_config.json   |   2 +-
 tests/kms_mst.c                    | 438 +++++++++++++++++++++++++++++
 tests/{intel => }/kms_mst_helper.c |   0
 tests/{intel => }/kms_mst_helper.h |   0
 tests/meson.build                  |  10 +-
 7 files changed, 444 insertions(+), 357 deletions(-)
 delete mode 100644 tests/intel/kms_mst.c
 create mode 100644 tests/kms_mst.c
 rename tests/{intel => }/kms_mst_helper.c (100%)
 rename tests/{intel => }/kms_mst_helper.h (100%)

-- 
2.98.0.rc2.307.g244b56dba8-goog

