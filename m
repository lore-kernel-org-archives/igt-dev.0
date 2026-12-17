Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A91C606A33C
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pt+ZRXir
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2228610EE24;
	Thu, 17 Dec 2026 16:57:32 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 517C611325B
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:56:22 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-560597c981eso2556691cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797526581; x=1798131381;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=w17/ZV4lLIJaNNbF3XlGEu8HQkMYACIW47SCOv42X1E=;
 b=pt+ZRXirtZSZri3nSxMExSjlOnCY873pzTbw2JQ866fPPHl1fuFZ/XsGnwFSAsQZj+
 R+9H5GusZYtC5AbxH36kzREOw3447fg/5BOF04wZNUIfZvh15uFjgxB2m+gZHMtx/q10
 qDHd+qZpC26AKFm+E1w5aVO+7VT4EJ8ezoCVKAB+Eh6tvBM7Ue6VI6aWOjw6j/GTLBN/
 isBKqXlM7EJazR4iVfnZEKIZPTxjgB4wIxBHRwXqxbC/ZZAKpE5pQEKjBOKPg+8eV+7c
 UWEGfs0T2fOLvqOzM1rlffpJ7T2xtQ50DhiOFZzkhJCx9Ve59fYSyt2sIctLDwFnVibP
 sKbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797526581; x=1798131381;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w17/ZV4lLIJaNNbF3XlGEu8HQkMYACIW47SCOv42X1E=;
 b=TQuAxCECimVS/+AXBibGfXJafR8j/2I4UCAp0EF/N+nUikC3GKNWaaeCQ6vtGt5IW0
 tCbox08FQdfh+twO/Xy0k2G0dcDsVcVAul+C0n0+mBaznDENP0FQ85Hteahhp+zwzPQF
 Rpj8a6DUwTK8ybWQh5guT7jXy/L/ymWiwZnc/x4nUjD2T8TysOgVxrRCihWls2Fm7IY3
 gmPewZ3iwmilF87mwmsVE487aWV1cDVw3GRZY2jauI3vw2UYUj22rkNaVP4afgo7HgBl
 Pj7FKSZ6/cvaSfEL8r3TfklCdrev3IP6F1RX8nTvD+ELS4iwuHCara/vrXWWJPEkpZAR
 u20w==
X-Gm-Message-State: AB4q+uG8gmPWFgiKH6JYaOCYGK9EEQoOynUbC27fDaNPyAnt4sUWdhVt
 eQ4yFRryqwqPa4GzCHv1A+5YujNog6hT9SzOTjKklxyntxDzuU6jLESTQBO01cEZO4vYnaTX+NO
 wNwD6KKOji7fmARrrn5ZHZNGHGIEMESlNfEsXBc6Xj0GcLiOn+GVrU3Mg2lL5ZnJw3go5VSk7HN
 z8iIbWP6p83LDrJT4YfbPlhwv90fnynQA8xCJ0i+YUY/jwxRPWJGQURT/7cU68IW8SUcI=
X-Received: from qtam12-n2.prod.google.com
 ([2002:a05:622a:e10c:20b0:560:25fd:3f9d])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:2606:b0:55e:da8e:db64 with SMTP id
 d75a77b69052e-56050aefa41mr37263871cf.44.1797526580915; 
 Thu, 17 Dec 2026 08:56:20 -0800 (PST)
Date: Thu, 17 Dec 2026 11:56:15 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217165618.1354888-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/3] tests/kms_flip_scaled_crc: Enable linear subtests
 on non-Intel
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

kms_flip_scaled_crc has 10 linear subtests that only rely on standard
KMS atomic properties and pipe CRC, while the 41 Intel tiled/CCS
subtests already skip on non-Intel drivers through
igt_display_has_format_mod().

This series prepares kms_flip_scaled_crc for non-Intel drivers while
keeping existing Intel behavior unchanged:
- Patch 1 guards GAMMA_LUT/gamma_size handling and cleans up pipe CRC
  and LUT teardown order.
- Patch 2 opens DRIVER_ANY, gates Intel-specific gen checks and optional
  plane properties (SCALING_FILTER, ROTATION), drops the plane-less
  modeset commit, and fixes CRTC/default-mode iteration.
- Patch 3 moves kms_flip_scaled_crc out of tests/intel/ into tests/.

Mark Yacoub (3):
  tests/intel/kms_flip_scaled_crc: Guard GAMMA_LUT and cleanup paths
  tests/intel/kms_flip_scaled_crc: Enable linear subtests on non-Intel
  tests/kms_flip_scaled_crc: Move out of tests/intel/

 tests/{intel => }/kms_flip_scaled_crc.c | 110 +++++++++++++++++-------
 tests/meson.build                       |   2 +-
 2 files changed, 78 insertions(+), 34 deletions(-)
 rename tests/{intel => }/kms_flip_scaled_crc.c (91%)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

