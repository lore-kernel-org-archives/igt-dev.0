Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7BB606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 14:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hgRuzvgt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E07521129AD;
	Wed, 16 Dec 2026 14:31:17 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E0F51129AF
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 14:28:03 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9308eafb465so74700585a.2
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 06:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797431282; x=1798036082;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8PUTz9yXsLbkyLXaz2Nux84ByrPGw9/HtI5lEVwldcc=;
 b=hgRuzvgtqnt1WaY1GccBQyjlwTHgyXtnGzCpgdGK+p58T1g1YF7TKit6I5NzadBgUs
 AOy1l5jUdZYWdpYEHCRM1spNbaH2UhNO8E9c9IwXC99/p9T8VQv1XYT/3X0wimfB3dbu
 eumjRjr6YRPFpM1lli/ZzJiVNu20PtrYnHtTKjCk2DxNl8T5Gew/dx6EDq6yL0RXUZ3/
 NMlmynEGIZ0KaqP70+E8ZshKR2fIUtUB9xpOZ+rQRz4Cbybxi0DlR6SzvA0eeGGhNd1u
 T9sp0s0K+EKYZvaVNvvB05kXNK+0RKt2Bx2nW9N+i3tMFo18ChIehGviu942gX9qXqDx
 VBAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431282; x=1798036082;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8PUTz9yXsLbkyLXaz2Nux84ByrPGw9/HtI5lEVwldcc=;
 b=fkDkGol/HZvF4Gf8X6BqC2eZIpyOVa6oW5kagVdOr8STyRdFZ9vhFShyJKFEu4JdMK
 xi50WsdoJSwJdlH8ttCNSblSuLeETg2Pv7Lvj3YHQ2tSOclrXAjsCSSign7/BMJqJlz/
 G8C34WFdKFX0/t6jUUwtSDKFzcEr6HXGX879TArldemnSms0tfxbfFFe01C3SAnoltJf
 ueu4ZNOYw8XUyLvMBVdl+0vnRNYHBKR3va9qS8PWQow82U010N8x+XfTprBK9S0+wVrM
 ptd+bHcKxWCWgtEg3I2iX46+E+oYpHDjDv7Q8h+7SsjObHY0NHoZgZTAebivlaLUCPof
 N99A==
X-Gm-Message-State: AB4q+uE8D0UslEeXTxxv+cNtKjvOg+FEd++wt5niSsvlxnN3DCdrxIja
 moJ1pgAt01/JngRZeeZAp+i2iCRIindSnKUscvHLq33Dy6nXBt43LydPUh5VtlHIYnmWJQcO5DK
 7v7ZKdslHKhtRhMxVkC33Lvs/jyysoIisLWf+zBBQHYZBEmr2NU5PVaTfpSvRBld48pZnTCuo8W
 PERC1jgQa+Jh3tdi2Iaykx2I41XwWmCDMV/nEPRJSBLL3gVE43yZ+XowpSpvWm0w8mBFk=
X-Received: from qvbmd4.prod.google.com ([2002:a05:6214:5884:b0:921:dad1:8136])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:400c:b0:93e:f931:a886 with SMTP id
 af79cd13be357-94d8081b6ffmr401360385a.57.1797431281555; 
 Wed, 16 Dec 2026 06:28:01 -0800 (PST)
Date: Wed, 16 Dec 2026 09:27:57 -0500
In-Reply-To: <20261216142758.3713717-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216142758.3713717-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216142758.3713717-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/3] tests/kms_hdr: Call igt_require_pipe_crc() in
 fixture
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

prepare_test() calls igt_crtc_crc_new() unconditionally for every
subtest without checking whether the driver supports pipe CRCs. On
drivers that do not expose crtc-0/crc/control in debugfs,
pipe_crc_new() hits igt_assert(pipe_crc->ctl_fd != -1) and fails the
test instead of skipping.

Call igt_require_pipe_crc(data.fd) in the setup fixture before
igt_display_require(), matching other CRC-dependent KMS tests, so
drivers without pipe CRC support skip cleanly.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_hdr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tests/kms_hdr.c b/tests/kms_hdr.c
index e273c6932..8cbd12de3 100644
--- a/tests/kms_hdr.c
+++ b/tests/kms_hdr.c
@@ -731,6 +731,7 @@ int igt_main()
 		data.fd = drm_open_driver_master(DRIVER_ANY);
 
 		kmstest_set_vt_graphics_mode();
+		igt_require_pipe_crc(data.fd);
 
 		igt_display_require(&data.display, data.fd);
 		igt_require(data.display.is_atomic);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

