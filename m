Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245B2606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S59DXbFo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB6291132AB;
	Thu, 17 Dec 2026 17:55:41 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62C7D1132CB
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:51:15 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94b075c37beso232454885a.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 09:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797529874; x=1798134674;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pECv1tXeDTXhTgQ1Mz/lP0KojiiyG7ehCpPDTTGsW+Q=;
 b=S59DXbFo/t9HxtVzxdCSIzUaKeQuotYWFa3iR098iaC4RfDZAwGA4k6kEcngUUpOR3
 Z0WoR1I1LwKtOrpUCjs7x3kWZg5rp46XPMlrggdEukYye8GBj2f8IwgiM8FUofabhMCx
 m+bbZUmte+O/z3Io+FcAjaBe0nf0Moay2kaxSKvntM/+U4XMDSdPyP9N3HFllPQjYe3P
 9INAgUuN54Wc1jWEtuvLE1Td8d7fZHd0pABBm8py++S/NR0catz6PyG7XO321hzLt/n4
 tjYA3RAGFy9maZlLRhsYRA8X70Ub6qdBfIxe5uacQYeyJmu+WuLwNUIOnfYsZqgz1DMC
 QEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797529874; x=1798134674;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pECv1tXeDTXhTgQ1Mz/lP0KojiiyG7ehCpPDTTGsW+Q=;
 b=jarmNCbFUq8rcQiy7mhRUEJFV7iF88UwmLMD83R0JQQex5DhEli2FKr7ef0qxO2EEy
 CCK5W9eOhc3sQ8u02Zll4qD5YFiIjztgpgx8XzWRp+HYqTrqKnMLlaaD0lL8FJAMHSJE
 2xj07HtkYDTBku4JrGh5CjVcPI+vu7LJ68IP5cvFAOySabJkwQ7OhIPwYW0oJyqlSmz3
 3VL/vrMxBguLn86LrFzrh1B+XlhALoCM7heGpqpFLByTMV3d6Phathk+CLgWRpmUPmOF
 Zm3Y8FsH7qgaaATNfvzo07j2Z7dOt27OpavIY5sqb4U0ZipTX/oEWAzJu7LkVJ5XkI9y
 XfYQ==
X-Gm-Message-State: AB4q+uE/42MOasYB9KzRy3lGe4tUIuF8YCbRuVfk6o39xaTi1bPw/cvu
 BtX93EcZBUlqmiA1Hg2kSjF3I1u2k6nPyasLNRKSDfdOJU6QfeKAHG5OWXdMM47KbKW0aOs7xvE
 Dztb0YIzcYAOXkREe4twYhVkMi1CYo6mqjuFinfP8C5lMLEWZ0+Jib7y75+Oc5pvMgM7tNIaUjN
 QW0qVZgayzcN+y4l4GI7m6KEV9HzDNXX+6S/NX9SkT4pMVYU/81qTI1XZAAH38Z+YpmuE=
X-Received: from qknwk4.prod.google.com ([2002:a05:620a:5784:b0:94a:2270:10c4])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1a07:b0:94c:b52b:d24d with SMTP id
 af79cd13be357-94f123df9d1mr489537585a.37.1797529873922; 
 Thu, 17 Dec 2026 09:51:13 -0800 (PST)
Date: Thu, 17 Dec 2026 12:50:50 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217175110.2726334-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/4] Enable kms_flip_tiling on non-Intel drivers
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

kms_flip_tiling checks page flips between plane modifiers using generic
KMS UAPI and pipe CRC, but currently restricts itself to Intel drivers
with an unused data.gen field and assumes lib/igt_fb can allocate and
draw every modifier advertised in IN_FORMATS. On ARM and Qualcomm
drivers that advertise AFBC or UBWC modifiers, iterating all plane
modifiers hits igt_assert(false) in igt_get_fb_tile_size().

This series:
1. Adds igt_fb_supported_modifier() (and igt_amd_can_tile()) with unit
   tests so callers can check whether IGT can create and draw a
   framebuffer for a given modifier on a DRM fd.
2. Adds ARM AFBC and Qualcomm modifier names to igt_fb_modifier_name()
   with unit test coverage.
3. Fixes pre-existing old_fb lifetime leaks on skipped/failed iterations
   and a blocking drmHandleEvent() hang after a select() timeout in
   kms_flip_tiling.
4. Moves kms_flip_tiling from tests/intel/ to tests/, opens DRIVER_ANY,
   drops unused data.gen, filters plane modifiers through
   igt_fb_supported_modifier(), and formats unnamed modifiers in hex so
   dynamic subtest names stay unique.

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
2.98.0.rc1.278.g4ba0cf19fe-goog

