Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935A9606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O/NFWVYh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C0831138BA;
	Fri, 18 Dec 2026 16:44:38 +0000 (UTC)
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85B801138D5
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:43:25 +0000 (UTC)
Received: by mail-yx1-f70.google.com with SMTP id
 956f58d0204a3-68069689023so2634298d50.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797612204; x=1798217004;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dk9O3AMVeridp8POXZ0A6ygJQQZ+Z74LEm8vf/hrCIY=;
 b=O/NFWVYhSAhWh71lNMGuj7L9XpvZEnmA09EJ/IwtL0j1H0bRjSYnzYG6E6m9yVzJEN
 m5vwK6rnT/muPE2jj3Jz14ADim5UDbBNIYMesvx9zMsuok4waxOI4Vbgm6tgWHqE7ApV
 LX99hbDFxVkTJY/HH41LFSFR3vRqAmi5SBAoCro5fU1SgG0E5a4jHjHPVgPfV889M0FY
 C+fmDf7X0nFeOJlwnrEqEb8Sm5ZUVfRIjv5LDI42QLi7J7NIO9f38VhAis+DdP9c/FZQ
 kqJoeGWxnWQnqDMvMvDd3IXohvyNifrRu5iYdNcsQ9JzL/bZn4/KYG+BmnfwDk4m/vgp
 IOjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612204; x=1798217004;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dk9O3AMVeridp8POXZ0A6ygJQQZ+Z74LEm8vf/hrCIY=;
 b=S3HpIsWTHCgonjNstS89uIO2VbaefszHjsTEh4YHinUBMJydeHkCDjV+hf+ZTa9O/d
 fQ8Mo3aFybFlKl8ibl8Xa4OkTU0nbSJgB7+4PO5bqRfLNuOg/5Zgq9VJrb9eGGK81J+Y
 GlWI1C/oizNFR3UqFhXGdxy4OCZRTeD3jPB/XDK1/zmggVh3rJG64AUQGF5EbtnmEzAg
 0vtNYZ3PwEg28n7NtWJY7nP5xHQSW6iPDMyRufllrBMzKw67WA893lZliuVa18+7NZ6F
 gP6XJOsGctRuA1mtL44HI8k2IiNuoRkGARHpGBMYFogp/rzi4vDf7daG8LxlAhKapq1N
 Sj7g==
X-Gm-Message-State: AB4q+uGQVftF0IV88LgUyMnA2j4tj1HP6VEo28svgL0X5TRWOc+ejADc
 Z53/V5ch3t0ILTJZTKFCZotgS0OeKYyDihFhw0XyPXrIzSGJPMzqq6CVTfXlnhpcUFZQkV7gby6
 ax4DnAp8FzeZabMQWiUjvpDEevvcwdLtTK6Ypd+30lVRwHYNPky6mrLmLnvR0EYZvpe1nAq10B2
 8H62ZLnoFLfedteFCy9GVV+nwjaVBWamniU/u4G4xF+EntnNV10GrUxSavfQzuykPi62g=
X-Received: from yxvi14.prod.google.com ([2002:a53:ee0e:0:b0:680:9516:56ed])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:440d:b0:680:67ee:5df8 with SMTP id
 956f58d0204a3-680bd495dddmr1456200d50.29.1797612203861; 
 Fri, 18 Dec 2026 08:43:23 -0800 (PST)
Date: Fri, 18 Dec 2026 11:43:18 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218164323.1371258-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/5] tests/kms_mst: Enable mst-suspend-read-crc on
 non-Intel drivers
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

tests/intel/kms_mst.c (mst-suspend-read-crc) already includes a MediaTek
suspend path, but several Intel-only assumptions keep it from running on
other atomic KMS drivers such as mediatek-drm, msm, and amdgpu:

1. lib/igt_kms: Continue mode fitting on -E2BIG and -ENAVAIL (guarded
   with #ifdef ENAVAIL) so msm DPU can step down to lower modes.
2. tests/intel/kms_joiner_helper: Assign single pipes via bipartite
   CRTC matching on non-Intel devices, check connector-CRTC validity,
   detect mid-binding disconnects, and unwind partial assignments on
   failure.
3. tests/intel/kms_mst: Attach primary planes during the TEST_ONLY mode
   fit so drivers requiring a primary plane on an active CRTC or
   accounting for plane fetch bandwidth can validate modes.
4. tests/intel/kms_mst: Refresh display outputs before each subset,
   skip visibly if an active MST sink drops across suspend, and skip
   individual subsets that cannot be set up while still requiring a
   multi-stream subset to run when enough CRTCs exist.
5. tests/kms_mst: Guard Intel joiner calls behind is_intel_device(),
   require atomic modesetting in the fixture, move kms_mst.c to tests/,
   and open DRIVER_ANY.

Verified with per-commit ninja builds, full ninja -C build, checkpatch,
and scripts/igt_doc.py --check-testlist.

Mark Yacoub (5):
  lib/igt_kms: Keep fitting modes on -E2BIG and -ENAVAIL
  tests/intel/kms_joiner_helper: Support non-Intel pipe assignment
  tests/intel/kms_mst: Fit modes with primary planes attached
  tests/intel/kms_mst: Skip MST subsets that cannot be set up
  tests/kms_mst: Run the MST suspend test on non-Intel drivers

 lib/igt_kms.c                   |   8 +-
 tests/intel/kms_joiner_helper.c | 101 ++++++++++++++++--
 tests/{intel => }/kms_mst.c     | 174 +++++++++++++++++++++++++-------
 tests/meson.build               |   2 +-
 4 files changed, 236 insertions(+), 49 deletions(-)
 rename tests/{intel => }/kms_mst.c (63%)

-- 
2.98.0.rc1.299.g237ac43ce3-goog

