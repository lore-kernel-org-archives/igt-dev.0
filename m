Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A853606A33C
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C9386l5M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABE1110EA60;
	Wed, 16 Dec 2026 20:35:47 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34D4D10EA60
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 20:34:39 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9243262d34fso7846746d6.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 12:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797453278; x=1798058078;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RNJn5b8Zal7v3OPJzYhF+qe+pbrzKo8LEZsEoBCDEl0=;
 b=C9386l5MOpFJLXuI+fL2nqrkd12u/a1R1EjIHQlyxmsij02Z5ffQKPcsyGcLgRQpWV
 vbKljgYhVB8r3gujAl1cVTSftYTi1Rnch9E2MK76J0PL6u8C9tTchUK6U4Ti30Rv+rBS
 lf3d6CaYyCX5t68PFNmc3JwgdZ/ClI04hLdOiBdhDONNw2XkWbq3Hryr8gQVXew7HmNs
 ix5E7ZnnFqS9DXt0mPgU7+KstKA1v6J2aXp23xb3axr0o07xPzwkfKoDO+3366iPA98X
 GQyTpxD5Y22d+v4Z6sFb6K08nsJDNwfYDsj3kLSlJsF5G4uz1YuDBxCwLZWCYRwk5CG8
 gDIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453278; x=1798058078;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RNJn5b8Zal7v3OPJzYhF+qe+pbrzKo8LEZsEoBCDEl0=;
 b=k8aKRaW2zznote1mLTZudFHAKvpxMnYaLTd97pd0BD4SOJB94cehqoFy5p3t8Hmdc3
 t7ic5gfBirVGJ3I4ezvnqQ+SnLfQ71cDSqPm7Dwp+K2FpWXWKOZKBeG95ZLVGvuzB/az
 aG0hcZbt+o6C2rzxY6aHg0FFqIjx+mgmMkyX8nnGBBFs3MAwJMJoVhpzqpUxbKlsaUCR
 b/3FKwuerabT4VO6nRC8Nrb0tIPUYsCHLdDCtCDuTJLBl2nTQvQxhGZbTXY6wRVSc7+J
 ogQytTUn7Gl0XcMbgOhU6x1mFouDVmVgMvkjwVBM3KIEryJ+mVdSW1z1568POExUe1Hn
 AWJA==
X-Gm-Message-State: AB4q+uHlzxgJI52T/1MR7VbfKtQcqr+LEA+9RNy6ycqD+C0vLa0sd7W+
 OJuAJBGj23KO+VMyKzsfPhaEEuiKKg9rivCjXfMeUsVKTkrey9uhiMigXbV+EEgfwG8Sz2bm8pQ
 vM2j54h3Cg9WcJXxRSgG8OakhwpfoLfgWcUC/mImbseQoiENpB80wrs1h2tQpALDc7fZbemrMA3
 FLWVH6r44b+gplcrrz4mXwMzdOyEAedfIGxrXA3VR94R8ddyZp4GnX0P3WMmYA5AZxaN4=
X-Received: from qvbjf12.prod.google.com
 ([2002:a05:6214:2a4c:b0:920:f726:dc37])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:440c:b0:923:e2fe:80f8 with SMTP id
 6a1803df08f44-92447441316mr23020736d6.35.1797453277902; 
 Wed, 16 Dec 2026 12:34:37 -0800 (PST)
Date: Wed, 16 Dec 2026 15:34:33 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216203436.1998960-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/3] tests/kms_color_pipeline: Enable for all DRM drivers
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

Commit 79d3771d186a ("tests/intel/kms_color_pipeline: move
driver-specific test to intel's folder") moved kms_color_pipeline under
tests/intel/ and restricted it to DRIVER_INTEL | DRIVER_XE, noting that
it should be generalized and moved back if another driver needs
CRC-based colorop coverage.

Non-Intel KMS drivers that support pipe CRC without a writeback
connector (such as mediatek-drm) skip all plane subtests in kms_colorop
and need kms_color_pipeline to test DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE.
This series fixes the non-Intel portability assumptions in
kms_colorop_helper and kms_color_pipeline, then moves kms_color_pipeline
back to tests/ with DRIVER_ANY.

Mark Yacoub (3):
  tests/kms_colorop_helper: Check LUT limits and FIXED_MATRIX read-only
  tests/intel/kms_color_pipeline: Fix non-Intel portability assumptions
  tests/kms_color_pipeline: Move to common tests and open DRIVER_ANY

 tests/{intel => }/kms_color_pipeline.c | 362 ++++++++++++++++---------
 tests/kms_colorop_helper.c             |  31 ++-
 tests/meson.build                      |   2 +-
 3 files changed, 252 insertions(+), 143 deletions(-)
 rename tests/{intel => }/kms_color_pipeline.c (66%)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

