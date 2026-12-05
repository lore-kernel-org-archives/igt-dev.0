Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA5F606A333
	for <igt-dev@archiver.kernel.org>; Sat,  5 Dec 2026 04:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fQPz+29G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2C4510E206;
	Sat,  5 Dec 2026 04:05:09 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC3AE10E245
 for <igt-dev@lists.freedesktop.org>; Sat,  5 Dec 2026 04:03:15 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5364f562140so37224051cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 04 Dec 2026 20:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796443394; x=1797048194;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ILDpRDRPmDVT3j6YOKshQNEx7Lwy3j7QtEyfhek4KP4=;
 b=fQPz+29Ghsz7O0xc24/R03dAyCodV99CJttMCNCxtQ8pq4NDOH3Alc/f4eKTGk2Pw5
 3u76gET/7mGNLDji4xt4hbHPWgD1lq+ySExQZNTL+egdJ1y6CpnzY9GIqQ7r/evU5zIN
 N9hZNpJPur+njAIiV0vYd1CwXRlwftOjrYeGweUOsD9wX6/v6vI3Ttn2ogu1v2W4mh9T
 vuxj50MH9idxgd4Cy5z9f7mEuhAcw6zAeNSjD88XFAebPeDrC5FRMbLltJULeZWJBYjv
 ulqxXXUQZFjocCz6lDlef8AcxeD724yOdmZwDAiuI6/uJ+riTjE2HPhiRTpwRLQYa+go
 l6cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796443394; x=1797048194;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ILDpRDRPmDVT3j6YOKshQNEx7Lwy3j7QtEyfhek4KP4=;
 b=Eqhk9RKCHyjrGFy6F3StnRndvwyXnxnwgwJ5Otem884r3lCDCgwALekx6QYFFyQdam
 sSibzzRfqbUBVmRNfuc1vRprf33SbeExt3OfUf70zUVJDles21JlD5KKMWf6WKjCfvXx
 GwqXKe7ncAJ5vnM0dB423CrlbLUcIjufysvEFS7BsTHf3C6TllLY4gY8HY3FAxH13V54
 1EpXyhfNmcuE4VVnfA2Hd61BfvKPOpRU0vjiVy9PJ0EnWpxsN5elv2qeFXgfOwJ9EM7T
 2UWX2t/q8n+d1JvwNH+wJsvoR5oCLA8jaZ8U7kZlkEjZd/sQMXeeV9kDs+J/TeBHPu8L
 fgiA==
X-Gm-Message-State: APuU4Z+GC/K/h1YZRmzxrF0pF78djSlGQVP615u1Yyld/I8MXx7jXACR
 3kxFvBIG+Rm2xhogls+gaOjBziu7AJHTmu5rdUGNcwZ1VYjeXWGeF6g4Sntj6RjcwUWrCF+aA7C
 WALhJh+eP2j8RQkToumM+w9STdMHZQZtjODzh0c17b1RLQr34ZNchttKXhlOA1peyl75FnN4J5E
 W8zmlkmk5mLhz0u8Vl5GOfRlsvSYOTWNU3WwY1qWYGjERPnfVONP4BVLU6
X-Received: from qvbqd24.prod.google.com ([2002:ad4:4818:0:b0:921:da56:d7f9])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5981:0:b0:537:548b:77ed with SMTP id
 d75a77b69052e-55e2833d24fmr117156981cf.30.1796443394086; 
 Fri, 04 Dec 2026 20:03:14 -0800 (PST)
Date: Fri,  4 Dec 2026 23:03:10 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205040312.350521-1-gildekel@google.com>
Subject: [PATCH i-g-t v4 0/2] lib/igt_kms: Skip non-scanout connectors
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Gil Dekel <gildekel@google.com>, Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>, 
 Melissa Wen <mwen@igalia.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Alex Hung <alex.hung@amd.com>,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>, 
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

igt_output_is_connected() treats any DRM_MODE_CONNECTED connector with
modes as a display output. That assumption breaks whenever a driver
exposes a non-scanout connector such as a writeback connector or a
non-scanout DRM_MODE_CONNECTOR_VIRTUAL endpoint alongside physical
displays: generic KMS tests select that connector and fail their first
modeset with -EINVAL. For example, Qualcomm's downstream msm SDE driver
exposes its writeback output as an always-connected VIRTUAL connector
next to physical eDP and DP connectors.

Earlier commit 321448df7fc9 ("lib/igt_kms: Do not treat writeback and
virtual connectors as connected") [1] skipped all VIRTUAL connectors,
which broke VKMS and had to be reverted [2].

This series classifies non-scanout connectors from standard KMS uAPI
without affecting virtual-only drivers (VKMS, virtio-gpu, vmwgfx) or
adding any ioctl overhead on physical-only drivers (i915, xe, amdgpu,
nouveau, upstream msm):
- Patch 1/2 marks WRITEBACK connectors, connectors exposing
  WRITEBACK_FB_ID, and connected VIRTUAL connectors that coexist with
  physical connectors and reject a primary-plane
  DRM_MODE_ATOMIC_TEST_ONLY modeset across all compatible CRTCs as
  non_scanout_sink in igt_display_reset_outputs().
- Patch 2/2 teaches kms_setmode, which enumerates raw drmModeRes
  connectors on a legacy fd, to skip connectors flagged as
  non_scanout_sink.

No code changes since v3 [3] (which passed Xe.CI.BAT, i915.CI.BAT, and
Xe.CI.FULL); resending rebased on master with an expanded Cc list to
reach active KMS, kms_setmode, and VKMS maintainers. Review or feedback
on whether this probe approach looks acceptable for upstream would be
much appreciated.

[1] https://lore.kernel.org/igt-dev/20260819190740.1392859-1-markyacoub@google.com/
[2] https://lore.kernel.org/igt-dev/20260828-vkms_virtual_output_fix-v1-1-789718f4cb00@igalia.com/
[3] https://lore.kernel.org/igt-dev/20261124194441.314626-1-gildekel@google.com/

v4:
- No code changes; rebased on master.
- Reframed cover letter and commit 1/2 around the general non-scanout
  connector contract, with downstream msm SDE as the concrete example.
- Expanded Cc to active KMS, kms_setmode, and VKMS maintainers.
v3:
- Split kms_setmode into patch 2/2 and use for_each_output() in
  igt_display_reset_outputs(), per Jani Nikula's feedback.
- Clarify driver motivation and zero-ioctl CI path in patch 1/2.
v2:
- Replace custom libdrm dumb-buffer probing with an igt_display_t/igt_fb
  TEST_ONLY probe in igt_display_reset_outputs().

Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Melissa Wen <mwen@igalia.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: Mark Yacoub <markyacoub@google.com>

Gil Dekel (2):
  lib/igt_kms: Skip non-scanout connectors
  tests/kms_setmode: Skip non-scanout sinks

 lib/igt_kms.c       | 86 +++++++++++++++++++++++++++++++++++++++++++--
 lib/igt_kms.h       |  8 +++--
 tests/kms_setmode.c | 37 +++++++++++++++++++
 3 files changed, 125 insertions(+), 6 deletions(-)

-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

