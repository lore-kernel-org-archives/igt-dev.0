Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73C2606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 17:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mX4E62gh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CCC810EE1D;
	Wed, 16 Dec 2026 17:05:35 +0000 (UTC)
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D21F10E9E1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 17:03:21 +0000 (UTC)
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-6798fd97f3aso3246343d50.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 09:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797440600; x=1798045400;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NS4w5IzmFhx4smcrZFMNQKHe0m7RWhPbhnmmkXpSSQU=;
 b=mX4E62ghPXiUX7iYtkc9oG1atlleZpPG5LLIbMSEW3s2q3er0M9U8LY79GfTNIsDY5
 kTwEGEa/UmnCJZmf/09wOMTm3yGKT27BexWAs51WOv4WNjU5UxZhg8bO/dpFwubAyHCj
 Cqq8HsRaVnNbOw4+Ji6JEGvswm6+ncz9ms8rkynQihBmA3ricM17v8icAYC8JfDCYiFM
 3oo/LCfh4Df1acJdJ5btg+Ei90CT6LpSH9eKY9J8HD+aM7jCnrJMgN/lPzwgkMRNojSF
 H3DqXtiKhhNVhTj/CqOx72lbHH32huE8+LQDhuCZM9fSu9s0Tq7x9Z2IbtNI7UF5fg+0
 DEqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440600; x=1798045400;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NS4w5IzmFhx4smcrZFMNQKHe0m7RWhPbhnmmkXpSSQU=;
 b=LkOpTnRn/b8Ww9yhntrNtk9CN7oul9iN0SF1Q5fxakcA16MzrW38m7TveAEsVx5KEe
 lwLFAoH9Qnv6FMsnioPD6NVtUhLvG/Dd6Lyh5L34+bqthv1q5Ic2TnjdRJ1emOgWe0BB
 kXz4Qr2wNYDMNfeDMIVewXK7Pmz1HhVQjBOc3pK3xzKOmiY4gjoMstzyvMUC0HlxrD66
 dJm1/iB7ULiyEK+n+qxMCP7BQRc4T5Qkeo5zLhZRSrPhu/WXVel/JY1wTqJUeOD8ggU7
 Xsv4nR3FkI3Xr+Pq0yy1FkE8OM5u95sibP/Q3pJ+UdPXii9QBX50TnY4OX/WNmfmRjPv
 MUbg==
X-Gm-Message-State: AB4q+uFagZZpp7tn9P4p+QSsomkgye4MaMjdKaRzoaaTc8Tc+8uyQxsP
 S9wiQoOj1ljxhULGMgYl6X6mv30G3Tazgo1libMHiFT51U+mGpEKUgPuNstxpNPdwfeBWRZK1eN
 SSQa0YNUPkX2qkaMvpkjxYbJpWlUKLM6rUCMjtNzPTXvypG9UQxNX78bAIgGlKxDYX6Sb2gFgsL
 hI4huhxPGNZofmaO1hzqF+zrxd1VOlL5vKWdGE7+cETTY1o6KMu1rkqCXCXJr/ZhyPiM8=
X-Received: from qkcbb17-n2.prod.google.com
 ([2002:a05:620a:6e91:20b0:93c:2c1a:736d])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:4011:b0:67d:eb6d:7429 with SMTP id
 956f58d0204a3-680a44a2ec7mr959378d50.100.1797440599534; 
 Wed, 16 Dec 2026 09:03:19 -0800 (PST)
Date: Wed, 16 Dec 2026 12:03:15 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216170317.1365325-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/2] kms_pm_backlight: Generalize backlight discovery
 and move to tests/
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

kms_pm_backlight validates /sys/class/backlight brightness control using
the generic helpers in lib/igt_kms.c, but the test itself still opens
only Intel drivers and hardcodes Intel backlight node names and
connector symlink offsets.

Patch 1 opens DRIVER_ANY and discovers /sys/class/backlight entries
dynamically, matching connector-parented backlights by card<idx>-<output>
and falling back to a single raw (or sole) non-connector backlight on
non-Intel single-panel systems (such as ARM SoCs with platform/OF or
DP AUX backlights). It also restores brightness via an exit handler and
clamps the fade step for low max_brightness panels.

Patch 2 moves kms_pm_backlight.c from tests/intel/ into tests/.

Mark Yacoub (2):
  tests/intel/kms_pm_backlight: Make sysfs backlight discovery generic
  tests/kms_pm_backlight: Move from tests/intel to tests

 tests/{intel => }/kms_pm_backlight.c | 209 ++++++++++++++++++++-------
 tests/meson.build                    |   2 +-
 2 files changed, 154 insertions(+), 57 deletions(-)
 rename tests/{intel => }/kms_pm_backlight.c (67%)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

