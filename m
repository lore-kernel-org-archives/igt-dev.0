Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCF1606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CN7BmqkN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FE5810E1A0;
	Fri, 11 Dec 2026 19:10:41 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEB4710EA10
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:06:25 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-92106c98714so17789786d6.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797015985; x=1797620785;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SJqPY2uHVKtaByXiYuvvvzqohsU7ca2uJn2znel78wY=;
 b=CN7BmqkNqa7nmkG9CBPya8WeSUQ5Df44TEopyxBJQU1ydyUiju4mzmkVatVMjhNLv0
 ziSya8dtloW39dZHWhmICStKOTB8K//GBjgqqzDQmy89c/UYxaRMCvtzeIAqoi1rb9IR
 T10Kf9nkKtjpcfZLBYjuT49S966Lr+9m2rlMV6Qs1C5fqk/w7TmIJSyohbGxHHu9wXzQ
 1XsG3gdIU/WaT8KY/lt9QILQuo4gGVU8bYVtytD0sM4MfdpjUIf4HXXsb/PG04pbxa5Q
 A6LW7yyuS30NyM+KZIxibkEM/kO+0zzUzSrmiipR88HpDiN/KXL+c4GLkRw9yrCuFQlD
 3Bgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015985; x=1797620785;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SJqPY2uHVKtaByXiYuvvvzqohsU7ca2uJn2znel78wY=;
 b=aHP8Hm9ZdvjTjfVyEv2M/uMllhfK+dNmM6lpwb8AG2hViT0iFSRdX/qiELt0AMMCRb
 pK60GvAs7M5l/Tv4anp8845yM2Y5EUbspWKV41pXhA0MFYdU3trgRrKa/zNquvnz5FFZ
 aRmMgbTODOXqZHgNcrBHmy7A6U5g+pMZ5+LIJmtCaK1K5fpkaW3ZqToDi9FO9Vt6hB+c
 CDR2iCLmqHP9e9Xzunua4xQ34ZEhDOiXuJpFm2x/SEcgTU9iM8pOm5/tzpxSaCauE9DH
 PX6+/lokEJ6ecP5ZJDc3WHani/cFmL7N585Cc3lwTwkaUxalubRyVD66P/foo1dewz51
 qyiQ==
X-Gm-Message-State: AB4q+uFqO45M4f8zVN/wDyAOFEcCKXIvL+puPz/qLtexudBtWYug2zGE
 mC5muqExupjg+b5qXWx4qaU1LpYOXikYzRjSujTtU0CVNubAHzelo9I/6uxdsNSOKnNNPNU2BT5
 3Iv/msJY7sLEwsZosfqPorDZTbFU147+jVpvm95xP0qYvFIKDU+ae+Gm8ZvIlCOpz8VEXNpRlZS
 b7V9yQ0dgdDkf152pfcqAB3iuZ3kc3QIkWRCMQV5fsSVVNGnowEHCXb5aeIn1t5NI2CVI=
X-Received: from qvbep5.prod.google.com ([2002:a05:6214:18e5:b0:917:fbd6:f07c])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:3d0a:b0:923:f053:9a45 with SMTP id
 6a1803df08f44-923f0539c15mr25161496d6.31.1797015984206; 
 Fri, 11 Dec 2026 11:06:24 -0800 (PST)
Date: Fri, 11 Dec 2026 14:06:21 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190623.2436529-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2 0/2] tests/kms_plane_lowres: Fix non-Intel plane
 selection and FB leak
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two bugs in tests/kms_plane_lowres:

1. Non-Intel devices pass data.devid = 0 into intel_display_ver(), which
   returns -1u and makes the test index plane SDR_PLANE_BASE (3) like
   Intel display version 10+. Guard the Intel display version checks
   behind is_intel_device() so non-Intel devices use the primary plane,
   and require at least one overlay plane on the CRTC so overlay-less
   CRTCs skip cleanly.
2. When setup_plane() returns false, test_planes_on_pipe_with_output()
   returned early without clearing the main plane or removing the five
   framebuffers it created. Jump to the cleanup path instead.

v2:
- Patch 1: Require at least one DRM_PLANE_TYPE_OVERLAY plane in
  test_planes_on_pipe() so overlay-less CRTCs skip cleanly instead of
  failing at igt_assert(tested > 0), and correct the commit message to
  note that indexing plane 3 on CRTCs with <= 3 planes skips via
  igt_require_f() (Gil Dekel).
- Patch 2: Unchanged; picked up Reviewed-by from Gil Dekel.
- Added KMS maintainers to Cc.

Mark Yacoub (2):
  tests/kms_plane_lowres: Guard intel_display_ver() behind
    is_intel_device()
  tests/kms_plane_lowres: Fix framebuffer leak when skipping a plane

 tests/kms_plane_lowres.c | 46 ++++++++++++++++++++++++----------------
 1 file changed, 28 insertions(+), 18 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

