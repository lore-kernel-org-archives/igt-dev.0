Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB87606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZhipO5Pq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54AB610E7CB;
	Tue,  8 Dec 2026 21:03:29 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F151810E7CB
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:01:27 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923c0d7e5edso5304446d6.0
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796763687; x=1797368487;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tulGBNePChAdBVVRPOyeKhKqsKcV2sNdteqHrKjn+ME=;
 b=ZhipO5PqgLSqqNbYP+rW+IHBpbQrxseutMyrYaaCAtkCJm0DnXHgNbC5L9kEnKKAvC
 eEbmM+/Zvcomfy3jfAGfgqMm+t+H5bl0+H9dsVjvdEypyZbMh/QZ2zugzp2N3DA9YXRD
 uqnMMULGKBFggIRCO9SWA0S6Kk+hjxKW5EyBD/zTbNdWWmJ01nLDG/3SPDO9VLA1P9bw
 8mL4pmbtJPb9Ii5nZadmstAbCsyfaDeAWZZiy6zN6a7jC9un94+fV7vAUhXmbfevSPAj
 q/Ug9EhTtrnIX35z5cpvUTPTmXvzDtKvVQ0u/hGWjKwZzkwIXSaccr8oRfDQ1ZL8TRl4
 c4vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763687; x=1797368487;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tulGBNePChAdBVVRPOyeKhKqsKcV2sNdteqHrKjn+ME=;
 b=i2qXKWFih8/YOUewOWam8434LS/BGGN7xZOyYxofGM7GiY3L43jjY6zHmNCHgqwF9M
 ALcIkU4qyAWvPtpZrXfHEviBPZudK2dzeCPT4+O7WbI6Iole2o3Bb5/20PtTDY9p8ebj
 KG7yvozkt/GbK9AHT8pszoTPgjNSKO7NEU4VUAirg2iXTrrmg+8evAfPJ/i7rNc9/Td8
 ZkSYgV0xO9Ne8PngxSLz/odPObuQ0Cmt9htzivQwG6plZZcqAQe7hIUcNgQZ9iv1R+ei
 AF3VG+Y+ajEIRkEZSQU7Z0B8sbHxyRRnpQomtFdWzPK8c2a5hkNLGxfK4whr2zMKm9Xz
 Pm2Q==
X-Gm-Message-State: APuU4Z9GM+bXKVEKXoT/ctfCrX7qqniai+cxuUYezBBw+mR2OzunK7XV
 ZvnZLnsBAb2/xU0dyHXfWaIc6n7wzo89Qwr8s7eYRqUbDQ8DdReVn8iUAH3Is7KJ59GiC6ZPgbC
 8Bx0KMhZFBOQ54vAOXiiiFxuJ9ZXWwtKBuVWvuVOEGcWeX1ogA9F5Ey+Yt6o9IVPtuLluPeOYmv
 uzhn1LQnTmv6KMkG5LJnIvFo9kQxS/OJtjiSBbgz4HZdE6ege/+SEZu0IH1Ls514CT9lA=
X-Received: from qkci4-n2.prod.google.com
 ([2002:a05:620a:a984:20b0:945:c41b:315e])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1b87:b0:93e:90e0:d2e3 with SMTP id
 af79cd13be357-94ac2e84136mr130385185a.39.1796763686502; 
 Tue, 08 Dec 2026 13:01:26 -0800 (PST)
Date: Tue,  8 Dec 2026 16:01:22 -0500
In-Reply-To: <20261208210124.1709674-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208210124.1709674-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208210124.1709674-2-markyacoub@google.com>
Subject: [PATCH i-g-t v3 1/3] tests/kms_plane_multiple: Query cursor size via
 DRM caps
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

The test currently hardcodes SIZE_CURSOR to 128, which fails on
hardware whose maximum cursor size is smaller (such as 64x64).

Query DRM_CAP_CURSOR_WIDTH and DRM_CAP_CURSOR_HEIGHT in the fixture
and clamp the cursor plane size to SIZE_CURSOR.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_plane_multiple.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index 0d338eeb5..bfe6001e9 100644
--- a/tests/kms_plane_multiple.c
+++ b/tests/kms_plane_multiple.c
@@ -89,6 +89,7 @@ typedef struct {
 	igt_pipe_crc_t *pipe_crc1, *pipe_crc2;
 	igt_plane_t **plane1, **plane2;
 	struct igt_fb *fb1, *fb2;
+	int cursor_size;
 } data_t;
 
 /* Command line parameters. */
@@ -275,7 +276,7 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_t *color,
 		if (plane[i]->type == DRM_PLANE_TYPE_PRIMARY)
 			continue;
 		else if (plane[i]->type == DRM_PLANE_TYPE_CURSOR)
-			size[i] = SIZE_CURSOR;
+			size[i] = data->cursor_size;
 		else
 			size[i] = SIZE_PLANE;
 
@@ -650,12 +651,18 @@ struct option long_options[] = {
 int igt_main_args("", long_options, help_str, opt_handler, NULL)
 {
 	igt_fixture() {
+		uint64_t cursor_w, cursor_h;
+
 		data.drm_fd = drm_open_driver_master(DRIVER_ANY);
 		kmstest_set_vt_graphics_mode();
 		igt_require_pipe_crc(data.drm_fd);
 		igt_display_require(&data.display, data.drm_fd);
 		igt_require(data.display.is_atomic);
 		igt_display_require_output(&data.display);
+
+		do_or_die(drmGetCap(data.drm_fd, DRM_CAP_CURSOR_WIDTH, &cursor_w));
+		do_or_die(drmGetCap(data.drm_fd, DRM_CAP_CURSOR_HEIGHT, &cursor_h));
+		data.cursor_size = min_t(uint64_t, min(cursor_w, cursor_h), SIZE_CURSOR);
 	}
 
 	for (int i = 0; i < ARRAY_SIZE(subtests); i++) {
-- 
2.56.1.987.g2ec0ab4260-goog

