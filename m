Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C54606A681
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d3XGVasv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DC2A10FDF0;
	Tue,  8 Dec 2026 20:18:32 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6129C10FDD8
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:16:42 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-91b937ecbb4so3929656d6.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796761001; x=1797365801;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L5e5pNza5HxFr7ifdF+JBhJ5XfnqHpUfM5yBbgglB44=;
 b=d3XGVasvqOVc/eHVuRI6eSa09XGE7PT78X1JqlHgqWL451bXwZbYQODym5CmoLl34u
 66Lht2JYac9yRH/OUN4bixqlP/SLKWIr8O58ZnJE+LHM/4cSAG17T1UB3LWjETjJda9h
 xM3W216wcOw+ixoE7ePhjaBCGuwRVnYjNmKEvtZdFMqnO2W6lsj3jGqw3UMCkxnG1mSG
 QJa8INoKIjKoOgG9gt3GT/ZO2JewXINJRLn0wp+HKNy56iCuo3P14IK+E4hYkpx8127p
 TggmajGy2DVhxdiFLOITwAv7tiP6B+uU5dBSVc8C40ViT+ZGcu5OzA0LmclqO0xSiYXb
 zz7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761001; x=1797365801;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=L5e5pNza5HxFr7ifdF+JBhJ5XfnqHpUfM5yBbgglB44=;
 b=a5GNNmDN0ZSOfp3Vp2un8n5gqUT0dJ5Jqp1Ugmof2UsxJL2AyZxLmGKHNdpyVHuSsL
 xwRZJF/1r5c78o32SAOtDyPRKj7BGdKDAoGvzKv6WKFdIpBFxLeN6gyrdzPGvXWchlJU
 2NbUnwaVujnYcSpITw76hc9OUVaLHg8Le2zfEcBsJMcrQ0B4UMu8NgMAY26rOs85o2wv
 YWCoEblm0usoHJVTDKKEujkvU/XK4y+qKdu+Jz4Jp+2UwgSPNOSItLS0a235dX+SATqb
 Fm53APov+3sTKR2x+UiUS4EeTA8Dh/IyusLkz6Qz2HvvGMBMmZN93A3E1rIWzUr6zthv
 6RMQ==
X-Gm-Message-State: AB4q+uGK/qmAm2/oqO3FRhsYy952kOON96zpvUyksRYmBGHaEWGnAWrH
 NNMCg5gvgQU07+FOJwOqelzq7u73bReLhUupRdRv6aOnK0rpVcqRpBXFdV70sdPzpBCvxvkJad2
 Dkk87Z5PhttFgf5kTCJQX+6A6yMOAP2JDl9K8Prfxa1V6eE3cFA+fKc+GsnlP8tIa5HETh/QG6j
 69F1BAg/2cRzZzJCtmT2W6yQjJMDwPZ+3UJ7AII8e+xH3NBwUZGFK9DHUV
X-Received: from qvbdd1.prod.google.com ([2002:ad4:5801:0:b0:921:db1d:f066])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:4347:b0:921:de2e:47a4 with SMTP id
 6a1803df08f44-923c36b164emr3638876d6.24.1796761000874; 
 Tue, 08 Dec 2026 12:16:40 -0800 (PST)
Date: Tue,  8 Dec 2026 15:16:37 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208201639.12380-1-gildekel@google.com>
Subject: [PATCH i-g-t v5 0/2] lib/igt_kms: Skip non-scanout connectors
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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

v5 addresses Mark Yacoub's review comments on v4 [3], collects his
Reviewed-by on both patches, and rebases onto master.

[1] https://lore.kernel.org/igt-dev/20260819190740.1392859-1-markyacoub@google.com/
[2] https://lore.kernel.org/igt-dev/20260828-vkms_virtual_output_fix-v1-1-789718f4cb00@igalia.com/
[3] https://lore.kernel.org/igt-dev/20261205040312.350521-1-gildekel@google.com/

v5:
- Drop redundant !mode check in virtual_output_can_scanout() and add an
  inline comment explaining orig_ref save/restore (Mark).
- Document for_each_disconnected_output(), raw drmModeRes follow-up
  tests, and kms_setmode's igt_display_require() side effects in commit
  messages (Mark).
- Collect Reviewed-by from Mark Yacoub on both patches; rebase on
  master.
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

 lib/igt_kms.c       | 87 +++++++++++++++++++++++++++++++++++++++++++--
 lib/igt_kms.h       |  8 +++--
 tests/kms_setmode.c | 37 +++++++++++++++++++
 3 files changed, 126 insertions(+), 6 deletions(-)

-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

