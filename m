Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75201606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 16:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nRlJb0TB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C55F112AA6;
	Wed, 16 Dec 2026 16:15:13 +0000 (UTC)
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B87C4112ABE
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 16:14:04 +0000 (UTC)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-54af6c38092so25723291cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797437644; x=1798042444;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=do54QK9OX0eYM7y9QtksBBepjc9aLfNY8hLtPm3dYx8=;
 b=nRlJb0TBebO44YInMRjWqfRJxlaWyqgfsOvNRPd9ICFhj+x6abO61Cbh1CeuJlHFSA
 K8Hgd59bzYVKBWIWBCA+KbqVC9K7alnu7DbgDFjzqI5Hi4dbMRVsa0h6nX1tcoziW0jm
 OMAfIi7lb0NPJLYtacG1WuzV2KnlEukQTd/77rgx7+TASsVlb0wY6wNhL687IfkJKb2K
 fzr4DMAbZ9yczG+zG6/NAJ5Muz1wlF3fkvVEMhObCtKHBCxI28Y/GMcjfZ5RCyvr7/Pg
 yg/XtvrUKjdQpv2MYrVbt4LP9Xe9EUtdD8zJWW3Nc3UQvXhVDOkCbRBWFiwgTL/t7A5Y
 FAaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797437644; x=1798042444;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=do54QK9OX0eYM7y9QtksBBepjc9aLfNY8hLtPm3dYx8=;
 b=si0o6OPSoHwmkvli0HpGFCc2pnvNAd77REbV07F0qyK0D97yNL7hH/PodXuRuw5TST
 /cSiLyTrmO5zpx7wBJMHiNoPEqqqQmEhmuspEhRKVJIaRzkL+0x3jUkA943UV4Ned0/y
 f5lo0s9wwQ8HppXWfWmFcNmMCV0GCuO92bXR7YnPWYsUhWxFp7GmZ+v9cBqUDzPNP6ed
 a2GCPEC5fsYCRYjTMoXsVyKiHkjD54lIKITIG66zPoRrG0szzel7XlxQHX9m36TS9DHm
 tgMdXYZ4OTaBWV0A16RUN7+UhHrnFtgL22wyDAureLQ6mp0uiTZpAjUfMUoFT5zcZaZa
 Cdfw==
X-Gm-Message-State: AB4q+uHvPDpd69E8ryhR/ypuv/9CjU30Yl0X9ypvFoulBI1k4p9V1aH/
 6f/W09RZ8ofqmZ7PAB60m+XwUJ4RC+fVkCx4V/52j2xnWsby6EExUf+Es6J5+pZsqKkNYjjfuyT
 AGUB33zoUeQWkKMt4X8PSpWw4scChbwceJ/9/p5u5JcNN+RFAx0MI+/nr4819Ywyuej9+iz86ex
 r09STYX8yvotDMsZ/Vb0ZWKupBhlV1nusI5qWO3r80qfI19sjksKBsIRZr0LWarDjpFF4=
X-Received: from qtcqd24-n2.prod.google.com
 ([2002:a05:622a:e398:20b0:55f:4290:95bf])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:1a8f:b0:55c:9b4f:f35f with SMTP id
 d75a77b69052e-5603ff6b520mr42350461cf.49.1797437643254; 
 Wed, 16 Dec 2026 08:14:03 -0800 (PST)
Date: Wed, 16 Dec 2026 11:13:59 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216161402.425614-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/3] lib/igt_aux: Use pm_test=devices for suspend tests
 on Android
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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

On Android, toybox rtcwake does not support the -n dry-run option used
by suspend_via_rtcwake(), so every subtest calling
igt_system_suspend_autoresume() with SUSPEND_TEST_NONE skips. Full
system suspend over ADB-over-USB/TCP can also drop or wedge the test
transport.

This series fixes Android suspend subtests cleanly without changing
non-Android Linux behavior:
- Patch 1 ensures /sys/power/pm_test is always restored on sysfs
  suspend failure or abnormal exit so a failed or killed test does not
  leave the device stuck in pm_test=devices.
- Patch 2 falls back from SUSPEND_TEST_NONE to SUSPEND_TEST_DEVICES on
  Android when /sys/power/pm_test is readable and writable.
- Patch 3 skips the hardware-sleep duration check in
  tests/amdgpu/amd_hotplug on Android since pm_test=devices stops at
  the devices stage.

Mark Yacoub (3):
  lib/igt_aux: Restore pm_test on suspend failure or exit
  lib/igt_aux: Fall back to pm_test=devices on Android
  tests/amdgpu/amd_hotplug: Skip last_hw_sleep check on Android

 lib/igt_aux.c              | 56 ++++++++++++++++++++++++++++++--------
 tests/amdgpu/amd_hotplug.c |  7 +++++
 2 files changed, 52 insertions(+), 11 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

