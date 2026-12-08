Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472A5606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYf1fmXt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF31A10E7CB;
	Tue,  8 Dec 2026 20:59:27 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C88E510EB3F
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:53:34 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94960131b4eso55195085a.3
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796763214; x=1797368014;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tulGBNePChAdBVVRPOyeKhKqsKcV2sNdteqHrKjn+ME=;
 b=HYf1fmXtemMwF4Hmqv3Hi9cBf1Caf51EnaeQLgCdSn1DxJz1a22bps+BiJ4+oM3zy9
 mikAADmWVbbmMlCg8ZdW/8WpJgJcnlLKjdxiIlvSkWp1yrUsSOnDfoGgE63jUaG/PPUf
 1MO+gUHk1qFQ16/WdBvCmL3C/51mIMw3egopf6VxUNZ50VCt/l4v/9ngoVHvF42z6fYX
 llCyg5OtN7Z7aSRGUhOXx2YAr3RwpR3T4cXzJAl8GJZowGil0B1wTet12ffHlWkRn900
 pZMwCK+lUC0SmL95XXoUaRcoUiZtZVv4o18gxdCMHO3ZG/LkLWI7YjZwWcYQHBRO7WK1
 jwaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763214; x=1797368014;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tulGBNePChAdBVVRPOyeKhKqsKcV2sNdteqHrKjn+ME=;
 b=vlNfRYs9Fg77LA+lGjqjGAzz578Pm7TPBvPzc1VD3Py+Qwia2DQBXOAcB3Qt+YrivM
 sTCHkBM00DoumbC6R5jlnl7tDkzDl5a14wnf/tEUnmmEYFST+Sjj/L7SHhTjVnGm19ni
 bsiUjHZmXoK12Z4NhTBsuaCi6F6QslQpqOO2s2BaCxeQSH1dqxwOkC6eAaybMBYB7iWS
 /iJxw6IDz9OzhMGT9J2joqTmuIZUochCpLOtS19r555gJDa4VerBBKvOVWvV7Iyi0X+d
 zMnisxbpSfkIp7uDEWVo1S0BasmOjBEmzK85l+anEbHQ6+WZR+SkstR3GTgxBRefx9YS
 BQvA==
X-Gm-Message-State: APuU4Z9URVcvuRt31KC0usxvMa19MGTFwfsrG+s7z+cOR3upZUm5p2t3
 8/4cX2gqL1qOeJk/uyCSqzI93VaWQuojLWzvRjfvxfZ6OYbZo99MqMWXQ9eE8mdy1II7VnROq6p
 2YvYmJKsHOU6KseV+XI/pCy+nlU/EZeQW28nEReJumKw8PHhXWurCjwYOFj6ith2sf7CgzTrRNl
 8Y+msyMb9GR1tVPqS8MWaE5GNn0Pdzsg/YbGb02jBlVHumtPVlxXwnIdFztkWN26d2ERQ=
X-Received: from qknwh20-n2.prod.google.com
 ([2002:a05:620a:5394:20b0:94a:70bf:229f])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1998:b0:949:569a:a3fa with SMTP id
 af79cd13be357-94ac2d2866emr140880085a.25.1796763213584; 
 Tue, 08 Dec 2026 12:53:33 -0800 (PST)
Date: Tue,  8 Dec 2026 15:53:30 -0500
In-Reply-To: <20261208205332.1619583-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208202830.1358079-1-markyacoub@google.com>
 <20261208205332.1619583-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208205332.1619583-2-markyacoub@google.com>
Subject: [PATCH i-g-t v2 1/3] tests/kms_plane_multiple: Query cursor size via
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

