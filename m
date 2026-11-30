Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DA2606A325
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ia/vf9Hf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3627F10E2F3;
	Mon, 30 Nov 2026 16:42:12 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AB6510E5F2
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 16:41:07 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-3866a784546so15094585eec.0
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 08:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796056866; x=1796661666; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q9v+8VuCZUYMjbxTxXyZvs/ftReSjSWjTvO6TVNefnE=;
 b=ia/vf9Hf5qk48Ktdpi0uy5QKZ3U7LOfAF4HSySmuiFppD3wXreUGu68k//AUAqRGlQ
 t4ibF1/ljk6nVwYkN+fZO0HJneQRYSKQyddfq1D6/aTNp29hF8BOMKKmc0JNo2/XX+po
 Yl2MN7ifTftszVyRg9Uac6PoKwnx2IVInNNNZoV0Y5abNlLVpBJ63AGXgTihXnQ36OSu
 MKxF+B2CEU7sg98P0XDIwOCrbhOXfhvwIXSga+3GqBA540OmfUZlUHOuBdGV2uX7j4D5
 +myZxW7j5TH6u2Qf0xhICZP1yaZx5br0A/ttPihPT8AeuxoC5VidUz8UZApjVcjH+zP1
 rTMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796056866; x=1796661666;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q9v+8VuCZUYMjbxTxXyZvs/ftReSjSWjTvO6TVNefnE=;
 b=c2MaWKzouBkhHESDrwEDRWvzAvSRoJKGnYsbr245xzaI1j5Gwu17LVQiuQPK91J2HG
 DoX5T41LPHcrxAFU16CoUTl+PdNx/9Qozw8GG1lgTHbxySphTwAV38+OB9g8LvcbxJx7
 NLbMGDLxm/qSBA0bY3PqThaMEFIDAF59R/vfLVTnuaY3UoTvb6ekK1IUYJd1W76v1S8c
 aiAlKTxBKNgr+L16f9UTiEikYjUN1EqnWMkiAoKt7/TOvQC5jrtE9YmuYNryxtHMmIW1
 OsU8+5sO3WoeGRlIavjcKBLk0IZbSxh2kg/Yrg+BxZPWoMgo7699mE2BUZZHL3NzILUW
 EVSw==
X-Gm-Message-State: APuU4Z+9fsP1T8WiTWr2AF574DQwGoIFggDqCPE95yqZK+GdX08GJ4N8
 EJa4Ebv90mg1EhUD1vVB2eESY7jl0Bn8SxQLZ8Qu+jx9Np37oBNNQYDwLE8otBfY5/I=
X-Gm-Gg: AZFdTZdywJ/oIMumPgmGVnd6GHwZNFErQsV3y6Fo33Es6XiWzpXBB8TD/bT8Jk4MRR5
 sULK5wZb8WsrEclQ7P2RCklWIa2beG+SSqohfysAJVYuRiHPe0a21m5VAKdDbwzmeI4K+OKqWxg
 ykQhs00QqSOl+LZ1cWZ54RSDfr+FRHTL6i5ano0TDFHmw/tBJe5rPLj0jUo5LWoWQnk77Lk78eR
 YCbaFJKhhSZdmG5kI8R0c6ZWiHoUSHsViZg3hcsdN/9x1aYw/5xbC7DzkPo0iKH26J45CvMTqQb
 5aUhkniJxuWaAATSfgb3sRpz3bpP8/M0HBnsq+ngV33KFjdWdj09+2K8HAMUVKMdHkS7qutO25V
 wDjHoTyMgbKFerRYxCT3LS1x10Pbbyt389jCjh2nwZno5Fy2+ScC/LNXB2ugM5yTD5c4epooDWT
 Nl2wh9kwPvlAsG/PQMXdaAxctaBU+wapTE3Xkb4SpHY9lzOAXCkHy0ZNV1o23V8Zn345HpTfkJR
 brQCv1DFRfbX9Xprn+oMBBXdbyMtz8Eogc7OvUOL0sSKHkUFpKe8qFqIiytO3ilVUEszUapVCCV
 tFpbRgqP+Wn/uk5CwiNgTTcV+k5WVChMsDsV6kEH/hbOMyfUxORRHYl6Xli5h4XiR/MSjC2+yqH
 wawTiIlE8OKn5H+LLt2K6YjeksA==
X-Received: by 2002:a05:7301:d194:b0:35e:f4ac:5f8e with SMTP id
 5a478bee46e88-3856925be77mr29720412eec.0.1796056866158; 
 Mon, 30 Nov 2026 08:41:06 -0800 (PST)
Received: from localhost ([192.55.55.46]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672c6f31sm99325113eec.15.2026.11.30.08.41.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 08:41:05 -0800 (PST)
From: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Subject: [PATCH i-g-t] tests/kms_plane_scaling: fix two plane commit
Date: Mon, 30 Nov 2026 18:40:52 +0200
Message-ID: <20261130164052.1483587-1-juhapekka.heikkila@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use try-commit for testing if two plane max scale test is accepted.
In case like joiner in use ddb limits maybe different on different
combinations hence don't fail when commit is not accepted for two
plane case.

Signed-off-by: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
---
 tests/kms_plane_scaling.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tests/kms_plane_scaling.c b/tests/kms_plane_scaling.c
index df33b7403..a698f4fa8 100644
--- a/tests/kms_plane_scaling.c
+++ b/tests/kms_plane_scaling.c
@@ -797,6 +797,13 @@ check_one_scale_max_crc(data_t *d, igt_crtc_t *crtc, igt_output_t *output,
 		/* Both planes scaled at once, each into its own band. */
 		scale_plane_set(plane, a, rot, a->dst_scaled, 0, 0);
 		scale_plane_set(overlay, a, rot, a->dst_scaled, ox, oy);
+		if (!scale_try_commit(display)) {
+			/* e.g. 64bpp on joiner b+c, which share one dbuf slice pair */
+			igt_info("Primary and overlay %s don't fit together "
+				 "unscaled, skipping two plane steps\n", a->name);
+			igt_plane_set_fb(overlay, NULL);
+			continue;
+		}
 		igt_display_commit2(display, COMMIT_ATOMIC);
 		igt_pipe_crc_collect_crc(pipe_crc, &both_ref_crc);
 
-- 
2.43.0

