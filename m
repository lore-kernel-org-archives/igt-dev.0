Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E012D606A686
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ooM2QOwr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82BF51124F8;
	Wed, 16 Dec 2026 08:12:15 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD7FF1124C1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:05 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55eda8eedfeso21971621cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797408665; x=1798013465;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=piugvnSgXRtd6g7oYwBzAlyVp4YPBHtXnRLRwojalsk=;
 b=ooM2QOwr7guPpfirtpZ+SjzjF5G1xZ4P0BtDXO/zoTecEg0CjZbTcZyqAXYO1lFqFK
 oFjkZ0pZzvEn4+Z4Z9/vMc6kzvce2BnYjUgetFesXr4rDDVsn56dZjQbVW6uk/lZ/VHh
 w96aOdtIzus2Qej6VHvylSdsshN7c+5mfYCc74je0Y4GZ9tkeHJlmUfgFKC4hD6PevR6
 xf851RQ3NTSK16lGNjru400Dpq5WvcO7Z12ZG1my90TauHdq2BJz2QuR3vibdUIYnd5I
 qZvDQSsqBJBOrDHTBvt4UQhTutsduS37+Id6Q3t0fUN5UlbeHHvPs7sPfHHM02HH+EI5
 M8SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408665; x=1798013465;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=piugvnSgXRtd6g7oYwBzAlyVp4YPBHtXnRLRwojalsk=;
 b=1dT+Hf5UjVM2OCtzfce/acFCTpXOHEXEaQYUAkb3V8o/2FT++JzigT96LuWNaCEkTJ
 cuBlklDFflqGWV7UGRmD6cyn/qWzSKPvWk82mFwzlv553Jgu2O9AqTRqsDXndz0I2iDO
 qchPsjefMnA/cd3Fl7CCRFW58gtW5vLCAYgkpcU/Z/4A5YU3z8gRASiQqUYRQy4ImDeN
 W0/PJFxfivub41xjVRIA0Swo8jOIcXhZ+3SeFo8yBvimg8x8od7rAzlVena4f3q5+7zZ
 5hwDiYV9Z0hIMwM3S9ht9z7x2G3/rnEM9KLVblr/v+HOElQfE5dmakT5HgJvRqsJwERi
 07pw==
X-Gm-Message-State: AB4q+uEAwTTPw9H4P4NZN9hKBj/Q/R18T2I59s1y8xPQzR5PgQ2c9AB4
 7Ss6eVB9193dAu9NpIMFCgosqHcTHOvDlc81Z0Lv4nFSJwxjGg83lA70n4Xn0ruozcuLFCnRtuK
 fgx/li9ILQGZdX1lj7eabMqJR95dE5NTJOcnfY/r5x9uPXLYCPqyJwpTrq02eu/2kTsQl8zdz9z
 q5XC5ZR9fbsNybHHnEGcH+K+/FeE+TRRgNgPqCKZS/QGmquZFRcYp9nyqvriOZOnRYuSc=
X-Received: from qvaa9.prod.google.com ([2002:ad4:5c49:0:b0:923:b353:e8f5])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5a4f:0:b0:560:2999:ed66 with SMTP id
 d75a77b69052e-5603fe3d1admr22230971cf.61.1797408664500; 
 Wed, 16 Dec 2026 00:11:04 -0800 (PST)
Date: Wed, 16 Dec 2026 03:11:03 -0500
In-Reply-To: <20261215194349.1047045-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215194349.1047045-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216081103.2409836-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v5 0/3] tests/kms_multipipe_modeset: Valid CRTC
 routing, partial-pipe subtest, and BW fallback
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, gildekel@google.com, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review, Brett! Merged all 3 patches to master:

- fd8ba9f582f2 ("lib/igt_kms: Add igt_assign_crtcs_for_outputs() helper")
  https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/fd8ba9f582f27bfbadfceb5a335c5c1699344947
- d84c4b4e3a69 ("tests/kms_multipipe_modeset: Use valid CRTC routing and add partial-pipe subtest")
  https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/d84c4b4e3a69a452fdb2c14f95e57a39d529ec3d
- 909e51a16a5e ("tests/kms_multipipe_modeset: Fit simultaneous modes within bandwidth")
  https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/909e51a16a5efa267434a18bcc7dcba53071e002

Thanks,
Mark
