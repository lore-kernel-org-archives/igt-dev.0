Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E367A606A325
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aPFs5lp2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9588310ECDF;
	Thu, 10 Dec 2026 15:21:18 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E29610ED0B
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:19:12 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f32050e72so616821285a.1
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 07:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796915951; x=1797520751;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yxTXZyOHyToRmltOENV9VkugmKeLskdVvvSSFDZtCXg=;
 b=aPFs5lp2BXsRhaJvUn7BEu1hVRY4GMRkoI4GMu06QqBZvSqJa8R+CkszoMiGK1OYdb
 LcsJimDlZyWIOJSM4cIxFt8g0ZfhwSnEaE8XPXnuF0xtSIhVWs++oA7ALa6CkUG3NWOS
 lsRlwjUGdqooCHUaeAVV6gw9Hl6DavJDpmtruS3bKzt/4BzPScNpVOs8tfk/Nbp7JaAG
 SQJOUTnk9ihTqs6Ecl9OrbciJBKxhUkiRKtyWY2cm4ul7GTJsYsYHhRiB6TuNXpzmewF
 M3kgAhpWgiViv3lZDg7PqlSni85VVyv+uSpjVtij0nC+kQOhk5jXXxIfJj2eWLyf1M//
 WsMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915951; x=1797520751;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yxTXZyOHyToRmltOENV9VkugmKeLskdVvvSSFDZtCXg=;
 b=XsDr7SDRZ9H7TS9v7L6fSk+GdBUkIwMUG1uXNMShlYdyiKY4grxROr+oL1qD3UX8DK
 lF03n36WvXAj/afaoMtj9R1rzWtLuIzfuVlHDI6OAw8fgGM60yI72cnhB3Y8Dc4+UtAE
 wm+jVMrJQUggeOxVlh4G82+7k7iyO7yKpHft3t78xufxMhGMN8DcT2+j9taChFIx3Kwk
 ZkX+S3s8X6Jcn/jC2XGvrtVoNGQWtFI4ewIjxxQPTt61MEzN4HynffyCt89u6vZ4tgeh
 GizRhnKH013iuEzgb5Ch6puI+EjQWmJjkF0e+educOSEN4ZvYU+Y7676qVffErgMrNek
 pb2g==
X-Gm-Message-State: APuU4Z8E5M7bolStJk7YDogJvKc2+BiJZhFn0kKfwd/xllbBTjZNDjWQ
 U6YumVm+wc+4/ThzRYbJzc9+7pru13bJzkjVl0Qk1OFEADU9g/fHvlOi7hpct9DCkwbzznWuCZF
 G218lvSjzaWzh/zkg2tbkSLL1kX7Kq8dSJLpIymHOi5ZKT5ObTrjfigcxkxhpl07cKhzXCT12Zb
 fPvNJHJkQ1oMuk+7kkjrBw9CEygbxtY5CXiurres6IbTE7NEgtGH55CpWupcMYywcruto=
X-Received: from qkau26-n2.prod.google.com
 ([2002:a05:620a:a1da:20b0:949:a156:1b57])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:628b:b0:947:8018:978e with SMTP id
 af79cd13be357-94ac2ccc7c3mr1080673085a.6.1796915950653; 
 Thu, 10 Dec 2026 07:19:10 -0800 (PST)
Date: Thu, 10 Dec 2026 10:19:08 -0500
In-Reply-To: <20261210151908.1206970-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210151908.1206970-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210151908.1206970-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/2] tests/kms_plane_lowres: Fix framebuffer leak when
 skipping a plane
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_planes_on_pipe_with_output() creates five framebuffers and binds
fb_primary to the main plane before calling setup_plane(). When
setup_plane() returns false (for primary, cursor, first SDR plane, or
unsupported format/modifier), the function returned 0 immediately
without clearing the main plane or removing the five framebuffers.

Jump to the cleanup path instead so the main plane is cleared and all
five framebuffers are removed on every iteration.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_plane_lowres.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/kms_plane_lowres.c b/tests/kms_plane_lowres.c
index 5aae5ffcb..068969740 100644
--- a/tests/kms_plane_lowres.c
+++ b/tests/kms_plane_lowres.c
@@ -234,7 +234,7 @@ test_planes_on_pipe_with_output(data_t *data, igt_plane_t *plane, uint64_t modif
 
 	/* yellow sprite plane in lower left corner */
 	if (!setup_plane(data, plane))
-		return 0;
+		goto cleanup;
 
 	igt_display_commit2(&data->display, COMMIT_ATOMIC);
 
@@ -259,6 +259,7 @@ test_planes_on_pipe_with_output(data_t *data, igt_plane_t *plane, uint64_t modif
 	igt_plane_set_fb(plane, NULL);
 	tested++;
 
+cleanup:
 	igt_plane_set_fb(primary, NULL);
 
 	igt_remove_fb(data->drm_fd, &data->fb_plane[1]);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

