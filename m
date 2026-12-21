Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACC16073B43
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 18:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DrSJQJMc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DF2A10F803;
	Mon, 21 Dec 2026 18:44:05 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECB7010F803
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 18:42:52 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9248b381feaso22911166d6.3
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 10:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797878572; x=1798483372;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Em55H8Zlt66EAg8ZrZs+5jIFab8tvUwAojOrGj3flyQ=;
 b=DrSJQJMczydkAB0gghs10Wah0DXfwfJcBreQj5Z6Xg7+VWQIkTGxqsFCH+ov2mX9cp
 GrgqJnkfMPHG/ii4MuBibAivY5gD5MOEk0xOoKQyCb/owK09AuDhFYlFinT7tXrqLASi
 1ADtFE+P6nd4S385OH1GPOa/zoSKlV1ytPAYQelN1QjtNjZInvAy76UQ81TySKyNRjpg
 ebKKD/fUqABw2lOIAUMbS4hEaKheWjykKrmp2NKWpPbypQKRTcmOfGl8Y0El40v+iWFt
 PBXjno+/jc7wqXazTbuI9Lk0VvBclYOeij9t0eOXUm7c0BukceEex9NkfF9bFPQ0uCft
 4g5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878572; x=1798483372;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Em55H8Zlt66EAg8ZrZs+5jIFab8tvUwAojOrGj3flyQ=;
 b=MfSmpNJ5oG0Y0Vdw1yvktS9Al33r60ZF1Sb0qDKmIKDyHW8BQkfooTkZxFxjzgrskn
 geyqINA+TJkpUc5up7G6b46PxNHUwDLOULXb85frPenTMrixaOfhoZU6WYZz2QVZsGIA
 S8HppHOQFAcvVkewAjfjm9v/+l72xJcaWSbtQZomAJQ5eFjH+U2Oj3f+e5Qp0KoDj2Pr
 +kXbAu2S97ya8QRQbHkcl/jHbIQ05D6hnZmaDYSdZIEUs7mNhED2umYYYZeN9A3IxqKi
 Aqc+T0YuLSAq2mn8g5b2kL9ZOUWvuX27DeloewF2PYDdaV9udhs1+GRVmTU3wKcQbBwL
 1eTQ==
X-Gm-Message-State: AB4q+uG1q/CB/SV7y22JtTfaXFHqg/WATSs4I5ZqItyk5Y08BDsHEAdR
 I9FKMwsysdt3EFB+CzoS4I4gOla1qnNNyUbvazjLch8HOFEe0ecVrwC2GY0wyBb1YZy6MdeR5MQ
 uo3xoNo4Lqwf2JjGztlDzWN9Y+EE2PJjESl2O97eNJ9HWpw6kttdqCufBZdbTTl7zDyQiSbYtoA
 OHja+zgHcSdoL90doHzWvAsry+kpNmNC793Wtt3QusW3PVfkl5eSzYEV4FEcHMPxRAN90=
X-Received: from qvry4.prod.google.com ([2002:ad4:5304:0:b0:924:7392:8a2f])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:416:b0:921:33fd:c96c with SMTP id
 6a1803df08f44-9246eb8bbafmr158186676d6.9.1797878571460; 
 Mon, 21 Dec 2026 10:42:51 -0800 (PST)
Date: Mon, 21 Dec 2026 13:42:50 -0500
In-Reply-To: <179762278235.33253.6394247035959356552@4e37c511c3a2>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <179762278235.33253.6394247035959356552@4e37c511c3a2>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221184250.171424-1-markyacoub@google.com>
Subject: =?UTF-8?q?Re=3A=20=E2=9C=97=20i915=2ECI=2EBAT=3A=20failure=20for=20Enable=20kms=5Fflip=5Ftiling=20on=20non-Intel=20drivers=20=28rev2=29?=
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org, I915-ci-infra@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi CI team,

The i915.CI.BAT failure on bat-adlp-6
(igt@kms_pipe_crc_basic@read-crc-frame-sequence@pipe-c-dp-3, -EINVAL in
igt_primary_plane_commit_legacy after DP-3 link training failure) is
unrelated to this series, which only touches lib/igt_fb modifier helpers
and kms_flip_tiling.

Could you please re-report this result so i915.CI.Full can run?

Thanks,
Mark
