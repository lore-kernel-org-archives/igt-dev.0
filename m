Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C13606A335
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Iazn4z0E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09CE310E3A8;
	Tue,  8 Dec 2026 20:31:33 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA31210E3A8
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:28:33 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f33438950so58405885a.1
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796761713; x=1797366513;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tulGBNePChAdBVVRPOyeKhKqsKcV2sNdteqHrKjn+ME=;
 b=Iazn4z0E7tGXifYOSS1vaqWShGA4jbzCyn6PRSjP4PJSyS29RQNKnuA1+v8y6Lufvj
 kv0l0hsIlYjlyV52k47KMBvbiurUrGGiHeO8n0xbTm1E2UkCDivQn0Iffq/DL7doPudE
 Fjc48Wg5GuhQQDaiLfwASAJ4Uivp29g0NZ10Z6uD9n/k9n3ymM++j1xbOOvt9Gedg+Tv
 5gay/nJkEB+xqMZaRhuv6SmzGkYU7BFM5puTIEqlSxcwo5PJ/3VLAl64RRwevIXDT+M9
 y5JpfzsQWODXljTmK91V2OjM7QjnfFAc5tIvBU8jVDiFgj0pms5qRKc3NlOj7EKHa7Ii
 zDRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761713; x=1797366513;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tulGBNePChAdBVVRPOyeKhKqsKcV2sNdteqHrKjn+ME=;
 b=X4LmQ+cPHQG1WteK4BDWTdIzwtSPQgwsKRHvm/fb64ocprGeV38YMti9PhiYKveSxg
 9K+6yPTS6Dz/5HtYFrcUaZIIGCknGA0Eq8vz/S1Nwm0oStU1pTtSzqcJu6BwYGZnP4zn
 Lyl4oYfcjExwH6rquhs9pYfbFK2Cbc0uzm2w65dsYD0Lc+iRoxu2nkxWqJUoiqk4cmZ2
 iLbUeYmvMBwSgGbPXHaMUNkbEV57yUOwr0yHk6rtLsFo+CoBFm8EWq+X9ofaxbG1odBR
 m5B2/pBoNUKDG8/1It5lWXf5nO8pna9biKjNi9qxFD1bgH7mW2c77nAU0j5Hf6WGYSuc
 LBMA==
X-Gm-Message-State: APuU4Z83odt8psQBucaCgq/6G97SB0n6F7FFMTorps6u5yYXAapES7KN
 xbEnE5fU2lrQ0mSbXdD1uHoFg+DtDm6pIU6OSip6oHqgHIlbUncH1rB4X/m9uT/uV2mL76YQq/D
 Y7ISlk6S1R9YBVJyhfyf70qXKTRLqw62n6by6xC9KeOBZyhU9zX9vMDeyhyeotqeuGu234jD5aG
 ow9WcKDuWxOSrTERugQoVNBoS0GVt0MeKjRUoCg3lY0dRJeNOf9FuEPsBGN79hyAy/9FE=
X-Received: from qknus27.prod.google.com
 ([2002:a05:620a:6b1b:b0:940:9275:c508])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:178d:b0:949:9388:41db with SMTP id
 af79cd13be357-94ac2e9a6ffmr119992185a.58.1796761712504; 
 Tue, 08 Dec 2026 12:28:32 -0800 (PST)
Date: Tue,  8 Dec 2026 15:28:29 -0500
In-Reply-To: <20261208202830.1358079-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208202830.1358079-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208202830.1358079-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/2] tests/kms_plane_multiple: Query cursor size via DRM
 caps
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

