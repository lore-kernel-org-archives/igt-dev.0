Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7BB606A32D
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 05:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZuC1Fl0q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DE4410E2C2;
	Sat, 19 Dec 2026 05:13:17 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88F0910E2C2
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 05:12:02 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94b075c37beso674172585a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 21:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797657121; x=1798261921;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FjzZDmMDg9dHNs0X1mrahvAI5kVXr04JIl4nUVGoazg=;
 b=ZuC1Fl0qoyzq9shh0YFs7wyfvpBwkcRe7CFHlJBCvAaEIoz0R7Z6XhsULkzplFFvWw
 v9dRDoktqAjNyhlMh1LEPYpeFdA16WqWdP54voYa4cMNI0J0SS2P4NoGep6mJ4wFXCJJ
 XHKPo9M37K9b//UgV6eJdbACndGCJ0ltYnDTd3FJrLucaE3Dl/QRgZSzGmRN8Ij6qTIy
 PsjEW7kafO9DHB3AOMWXToQ6Q+UKZ1WlFnQ7N2wCVYhSFIJlCNG05POQuFDXC96WtiaK
 9Y8Kz0YG6ooRTW/hCrnqXXcUN0WBY8UR2a6GBcpOqx0iQDGzKhc9QiognJQBVCGoKvaQ
 1RpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797657121; x=1798261921;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FjzZDmMDg9dHNs0X1mrahvAI5kVXr04JIl4nUVGoazg=;
 b=1hQ/e6kMm9XZIlF2uDuDdEM3f+WqYTRC45DYWoz6H2rrlgIsp/qNXh6w4GLQPNSKIB
 Z6TFeAAL1A2zzC3aVPVpMHBHMFnKeirF9xd/q3zWJcjMfcn9b6ZQGEx0sEGILZ58vLfQ
 gl49N6DWSpeNvmB4SMrsVLVHQT181E/fCWMOjbBAg48J0o2DkB1FUXj1U7xerw8abbx9
 K6OiyntwBfD4WNzTLs+w3iQhvxMu+Us8R4IVb2357a9sRkMBnsoLlmp5tuewxn0Jj99i
 K02t3olQDa8OV93TtGRJHfIke1uRphNGzwsgxtLIBGSI/zFO6ePNSf27nHxq308+dUzt
 ZG2A==
X-Gm-Message-State: AB4q+uGX+IVZmBZM1r1gJyZGWuAziDTaGnqH/mVH5oJCLaqzshoaf7jn
 YEYVHQgH+xzQzZUh6h5LxXz7g9W6T+qVBUF6nUw3ua7yyQhSxh/OQErX+6BVoGe8NfuoUiP+LJT
 MWOk2OaDmc0utwINEWOQr0y57yTkB77nK2bcROzNZLAr7lJydZxiedEBBeVAfYtt4LHf6dMgVJg
 YgXvmrvJvC/Rd7+mcTJqni+A1EERfinsirr27mr0SWzyLj6R6nd1WhTrcu7eURPxNtHJU=
X-Received: from qkjs17.prod.google.com ([2002:a05:620a:1211:b0:94f:6cc:96c5])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:a8da:20b0:93f:5717:e7b9 with SMTP id
 af79cd13be357-951dcdf0ce6mr93057985a.30.1797657120315; 
 Fri, 18 Dec 2026 21:12:00 -0800 (PST)
Date: Sat, 19 Dec 2026 00:11:57 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219051159.3731424-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2 0/2] tests/kms_vrr: Fix devid check and enable
 seamless/fastset subtests on all drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Naladala Ramanaidu <ramanaidu.naladala@intel.com>,
 Jeevan B <jeevan.b@intel.com>, 
 "=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?=" <ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

This series fixes the intel_display_ver(data->drm_fd) bug in
tests/kms_vrr.c and enables the generic seamless VRR and fastset
subtests on non-Intel drivers:

1. Pass the PCI device ID (guarded by is_intel_device()) instead of
   data->drm_fd to intel_display_ver() in config_constraint(). This
   re-enables seamless-rr-switch-vrr and seamless-rr-switch-drrs on
   pre-LNL Intel platforms where they previously always skipped, while
   keeping LNL+ (display_ver >=3D 20) skipped.
2. Move seamless-rr-switch-vrr, flip-basic-fastset,
   seamless-rr-switch-virtual-top-down, and
   seamless-rr-switch-virtual-bottom-up out of the igt_require_intel()
   group, with safe non-Intel fastset probing and 64-bit/16-bit timing
   bounds checks.

v2:
- Drop the v1 patch that removed DRM_MODE_PAGE_FLIP_EVENT from setup
  commits: Xe.CI.FULL showed it broke the pipelined flip timing in
  flip_and_measure() on fixed-RR HIGH_RR_MODE, locking
  seamless-rr-switch-virtual-top-down to 60 Hz on shard-ptl and
  shard-lnl.
- Address Brett's nits on patch 2 (check vrefresh !=3D HIGH_RR_MODE.vrefres=
h
  before setting tested =3D true, and wrap the two moved igt_describe()
  lines under 100 columns).
- Keep Brett's Reviewed-by on both remaining patches and add scoped
  tests/kms_vrr.c maintainer Cc trailers.

Cc: Naladala Ramanaidu <ramanaidu.naladala@intel.com>
Cc: Jeevan B <jeevan.b@intel.com>
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

Mark Yacoub (2):
  tests/kms_vrr: Pass PCI device ID to intel_display_ver()
  tests/kms_vrr: Allow seamless VRR and fastset subtests on all drivers

 tests/kms_vrr.c | 118 ++++++++++++++++++++++++++++++++++--------------
 1 file changed, 83 insertions(+), 35 deletions(-)

--=20
2.98.0.rc2.307.g244b56dba8-goog

