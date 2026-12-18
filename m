Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570E5606A331
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K7NMPQla
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0EB2D10E4C9;
	Fri, 18 Dec 2026 17:17:55 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F4921138FE
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 17:16:41 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-947a607ec40so229028185a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 09:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797614200; x=1798219000;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GfJ0vAEyhCXLj7OMg/+Fz9gDOk7TLuXMwEek28ktkX0=;
 b=K7NMPQlawqpQfWC9QQ4Ias5PUxMGTAKxdJl4lwVIUnlm/RrWz2VeicXw2KzmUQ+AyR
 nclUDcWn1yJiiePWFi7NYTGcCkIo1Glr4CAHicFi+cWOdJXPBibbil4aqV4c1H9A1lpI
 FVTnabgq/tUJQbt+CBd7WWV7oy/PapFxtzBbQFIawZOyLjeX1ahbA/d2ND801+i2XW8J
 SWf9Vc3unb04n6kGV5Xhpw7fh00Lr+yqIsePCFxTHrl25Sv2bAtSRbGVbUtTG4rCM5mz
 CM0p7Dy/JpJiAFYhU1dKDbxVujfeFxYQPQZMaJv1UcP0qM5ChiZDEQk+9Dvk0GFNI0c+
 IhPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797614200; x=1798219000;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GfJ0vAEyhCXLj7OMg/+Fz9gDOk7TLuXMwEek28ktkX0=;
 b=kZEatLIgckOe6w3/XfA6Jy5ST6dA07vRTsWtSTTo0dSWhOQwKSZaaKG/tVUUxoDOmj
 CKW1hYBukICGnGms6USdnarzhFF/5mVdU2KeH4tlhcJOjEvEe6e2r0eAtY9Kr9rMMflS
 jFJdPmlDZbf6mrTtlmH6F4Tj8AXOo/AQhern7EGP3qWKVycbNWNtB3gJXancaun/XpyN
 owQJc0lW8AZppnSXe3Bee4GecukiDn0v1y38GETllcrIudR4d3vU16JRj2Wqf2eF/Qkt
 UQNxVflgo983CkQxdT7/Qx/PjmEavkdppwclw3reTvQwvkARORXRIc6XjLQWkICZ6EPj
 CoNg==
X-Gm-Message-State: AB4q+uFtUqotRQJRvZGxIjXVJvobqjqT/2fFUJbXt9kJj8/Sm+ehXwi1
 jpsIBatJCt3BhiUj6Jl0byrC6aizTyfII55ZMbCFzqrPFg/P+BKZnCU0cjDjE8hl0d5fTIjP1wz
 it6FXrw6Yp6jvULQGFMGwBDyuIAKPmE/5VTjCy4jvSJov/MR5jBDPSpFEyULKitjxaM/Oq2VP6z
 Jt6jdyqw4kQIZlGXq1n53+qSXSfOTx9t/nE5xRGWRRnnH+/EXkj76C+sIyMiRAy882weE=
X-Received: from qkiu16.prod.google.com ([2002:a05:620a:c50:b0:93f:1d10:d404])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2ad8:b0:94d:b3e2:e312 with SMTP id
 af79cd13be357-94f123e2c8amr942164085a.60.1797614199602; 
 Fri, 18 Dec 2026 09:16:39 -0800 (PST)
Date: Fri, 18 Dec 2026 12:16:38 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218171638.2208460-1-markyacoub@google.com>
Subject: [PATCH i-g-t] lib/unigraf: Initialize unigraf_stream_count in
 unigraf_open_device()
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, louis.chauvet@bootlin.com, 
 kory.maincent@bootlin.com, luca.ceresoli@bootlin.com, 
 Mark Yacoub <markyacoub@google.com>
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

unigraf_open_device() only assigns unigraf_stream_count when an .igtrc
file is loaded, then checks it unconditionally to choose between
unigraf_set_sst() and unigraf_set_mst_stream_count(). On hosts without
an .igtrc file, this reads uninitialized stack memory and can pass
garbage to unigraf_set_mst_stream_count() instead of defaulting to SST.

Initialize unigraf_stream_count to 0 so hosts without .igtrc default to
SST, matching the missing-key fallback.

Fixes: 59c6c3d3d78a ("lib/igt_pipe_crc: Add unigraf crc calculation")
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Brett Brotherton <bbrotherton@google.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/vendor/unigraf/unigraf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/vendor/unigraf/unigraf.c b/lib/vendor/unigraf/unigraf.c
index 30ee3c72b..cd88ee2d0 100644
--- a/lib/vendor/unigraf/unigraf.c
+++ b/lib/vendor/unigraf/unigraf.c
@@ -373,7 +373,7 @@ bool unigraf_open_device(int drm_fd)
 	int chosen_device = 0;
 	int chosen_role;
 	int chosen_input;
-	int unigraf_stream_count;
+	int unigraf_stream_count = 0;
 
 	assert(igt_can_fail());
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

