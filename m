Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A70606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 14:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b8KRJjNl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4451C10F008;
	Thu, 17 Dec 2026 14:36:38 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 437551130FD
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 14:35:25 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5602bc25cd4so11355861cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 06:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797518124; x=1798122924;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ynd3uKoPr9bHfqCMxOUOCoPRi0GE/QcVwcy646DpinM=;
 b=b8KRJjNltT0SVID1AWFLSmrXeNUyXcx9NpUnybyZd7mxle6d3vOSYheCyP5PjYi+J+
 kDX+K387yhe4rfeiF1kWcf5UxeWhmuuXN86AUFO9IJO6tDIFAyhrMYcJWATLmEUQ8Qgu
 WlOLSVMzB1gQU2qqiVB+8sJocmI4gdBIQXokht1DlGeG9Uvzw0uf+yqS4iKp1D02nOCv
 ci921XmaoB40rwDWlynWAfGLkgtuJ7ydvSE49gCcRUsq6ZQeCDqB9/nb9gwPlqzreaaP
 eneYww3Ir64lDHk1cAGGxS5BAysXqeyM85xSrmM6VGz6Fb+EVVpilYxgHF1cIANHhUsE
 gYRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518124; x=1798122924;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ynd3uKoPr9bHfqCMxOUOCoPRi0GE/QcVwcy646DpinM=;
 b=zbN8AxdEDEdruxPb1uTbKL1GH2e2Y5bDW3tcx8WlgC0mtSpntamfaUPQ/vh2S7/gKH
 skXohMzfg9qj9WB1G8zMcQA8f2yZQEvNQX/ftGI4sHqYeyUMlLN4vndBuLXqb7kp4I3Q
 yKVJaQkD5IwGoMGspuTXO7VKAPuaG8t39WJRj+r2rLJ9TLlt7PZXj/XA4zbroJ5+My91
 ClQKCltPsiMVfThwX+gxqOfNZB7riPKpYKQ1InovUA1DQnOa0j5SAyG/SSB6v/b4TOyX
 ShYatgF4KWxirYuumkeKpMb5FXWkL/qq33GJu2o8zoe1k31fy1sVoGlA19BvLJq/Fc+k
 pbag==
X-Gm-Message-State: AB4q+uHwr/LYJc3KbkXq9OhSWdrlF2bSnNVnxdjmoqQvm8gcpbsXT8cI
 gAqCNECV6U3awtlDQaQkLE4pd8V2J0FqinHeNhfBYqzQeBt4rdmkFDn2Lmc18yUKfNfe0fQgSi/
 LASCqoc4Dfv9l+kv/5fSxmTNx6ikZcuND0R9E2k15SWn5uIzj8IY5ZG+LJ/5MmsoK1732WKL72c
 YjC4BhTHS28uy0lD45upYl82dpuIRo2Wj1y5HbrFaT7zNeqm3jEdEffc/6Da/s3RvIT0o=
X-Received: from qtjd10.prod.google.com ([2002:ac8:118a:0:b0:55e:ae64:863d])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:4f87:b0:560:1f7b:71cd with SMTP id
 d75a77b69052e-56050addc73mr25725921cf.72.1797518123821; 
 Thu, 17 Dec 2026 06:35:23 -0800 (PST)
Date: Thu, 17 Dec 2026 09:35:19 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217143523.2607764-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/3] tests/kms_vrr: Fix devid check and enable
 seamless/fastset subtests on all drivers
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

This series fixes two bugs in tests/kms_vrr.c and enables the generic
seamless VRR and fastset subtests on non-Intel drivers:

1. Pass the PCI device ID (guarded by is_intel_device()) instead of
   data->drm_fd to intel_display_ver() in config_constraint().
2. Stop requesting unread DRM_MODE_PAGE_FLIP_EVENT events on setup
   commits in test_seamless_rr_basic() and
   test_seamless_virtual_rr_basic().
3. Move seamless-rr-switch-vrr, flip-basic-fastset,
   seamless-rr-switch-virtual-top-down, and
   seamless-rr-switch-virtual-bottom-up out of the igt_require_intel()
   group, with safe non-Intel fastset probing and 64-bit/16-bit timing
   bounds checks.

Mark Yacoub (3):
  tests/kms_vrr: Pass PCI device ID to intel_display_ver()
  tests/kms_vrr: Don't request a flip event on setup commits
  tests/kms_vrr: Allow seamless VRR and fastset subtests on all drivers

 tests/kms_vrr.c | 124 ++++++++++++++++++++++++++++++++++++++------------------
 1 file changed, 84 insertions(+), 40 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

