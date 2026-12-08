Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B5D606A685
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 19:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p3WIIvd0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D033D10FDA2;
	Tue,  8 Dec 2026 19:54:53 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9B6B10FDB2
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 19:53:48 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d7544d113so3025971cf.1
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 11:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796759628; x=1797364428;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5AdqXoR07/MydO+XFyHbp0WhE3WEkBL1QBZHvIGrrLc=;
 b=p3WIIvd0WJHzH5nke2IYP+EctmGr4SILPNyV/eWk3/l6VisPNcN9UX5ieuD47cEUKm
 CSyKDAQr4OAaXlG5nJeCpdshJr3Rw4la0D/ip8cJhazfeBih4xlzrn7fEq/ak7OiW4m0
 n0BZcbX/n5m7zNAa2st2Z0FQn/OvITn6sQqaTWdbN9DsomoC+igMH5c7siQtuemnvtA+
 HF2cqkJqsg+idMEKvKTB1cAsEdSlg4jMvX1+Q/Xx7xCtBuh86soOmDTx/bgsL0PS2QVD
 ZP67wFeYrMitSBp+4oZKsb6U4oz9iN/xgnw9AlwdkrARnCeeJ5ASfbwIruHGIS1VcW06
 AcVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796759628; x=1797364428;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5AdqXoR07/MydO+XFyHbp0WhE3WEkBL1QBZHvIGrrLc=;
 b=LJudxNingZ9fu0zG+Pd19C+VBJUsffoegEGFJ6W6Hz63lSif8pG+kusDpnhRqR/n46
 hDsl0r7q33MMzXNyMO8tI3hAJQonsw9NzIqNqKZqYW7bU13RjslxgpBAFf+bRMYpT0+k
 H7NbyYtHLwp2XTR0euAe/NquGYJCL+BO+ZbqSNQJmDmcbRM4TsLXB1NuYrcrxE2Rv39S
 fsR+/oztqsYV9ZdIoeGglmiIVT+n/UnGfqQTxl6pkWuNyqssr2z0MIMtq+KLGr8wex8T
 RjgAvBdy2L30Jt5qtmj3JdPWTBY3BPZSXsb333j534SCBM82vgm5U7mxb7JukdFoLXYw
 VmCA==
X-Gm-Message-State: APuU4Z8JJNWHxtGTz3l3Hy+AfsEkOCyoZuptMIYnaYXwnMPNHNgGpRXg
 Eq0nVPOmH6uKkKJ6xnHnBnOF5yfi0bVxR3D04ZNnfRu1vdhvWa4BAgm3Ew+C1ojNve7NLpPMuUZ
 4he4lAFKuM6O7r4UoMmk6ufQn1BXHAdsId8DPSWVV1PnYtCIy6BYsUZpTPKTXsjx6XP5eU78gib
 EeDEAgMWvHroXF7SZddaZlofROPdEEehPjCb8KtR3KLJOUvpmznBrE+8ZTNPAwOEWAd2U=
X-Received: from qvbk10-n2.prod.google.com
 ([2002:a05:6214:61ca:20b0:921:912c:9c46])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:230d:b0:537:5818:185 with SMTP id
 d75a77b69052e-55e7d8cb44dmr2386901cf.8.1796759627338; 
 Tue, 08 Dec 2026 11:53:47 -0800 (PST)
Date: Tue,  8 Dec 2026 14:53:46 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208195346.960055-1-markyacoub@google.com>
Subject: [PATCH i-g-t] tests/kms_explicit_fence: Call igt_require_pipe_crc()
 in fixture
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The setup fixture calls igt_pipe_crc_new() without first checking
whether the driver supports pipe CRCs. On drivers that do not expose
crtc-0/crc/control in debugfs, pipe_crc_new() hits
igt_assert(pipe_crc->ctl_fd != -1) and fails the test instead of
skipping.

Call igt_require_pipe_crc(data.drm_fd) in the setup fixture before
igt_display_require(), matching other CRC-dependent KMS tests, so
drivers without pipe CRC support skip cleanly.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_explicit_fence.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tests/kms_explicit_fence.c b/tests/kms_explicit_fence.c
index 8410dfc7e..9f1e30633 100644
--- a/tests/kms_explicit_fence.c
+++ b/tests/kms_explicit_fence.c
@@ -381,6 +381,7 @@ int igt_main()
 	igt_fixture() {
 		data.drm_fd = drm_open_driver_master(DRIVER_ANY);
 		kmstest_set_vt_graphics_mode();
+		igt_require_pipe_crc(data.drm_fd);
 		igt_display_require(&data.display, data.drm_fd);
 		igt_display_require_output(&data.display);
 
-- 
2.56.1.987.g2ec0ab4260-goog

