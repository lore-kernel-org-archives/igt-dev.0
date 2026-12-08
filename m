Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BDA606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 19:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MzC7Cjq6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3E0010FDC4;
	Tue,  8 Dec 2026 19:56:09 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDA3C10FDB2
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 19:55:05 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921dd972129so3744156d6.3
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 11:55:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796759705; x=1797364505;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mYNANNb5bRUWbS3GX1TAg/vn/884n+ESW7vWUJWrvvw=;
 b=MzC7Cjq6f5+xey274N9bNYyeeVSMzK5WDAH4k+qgruu9axntDgI0r8mclLJmOk2RAI
 YE95XhIs6QKvQSpqxeP6JpRD+96fM9g09hpDCzMMQbXx+9gRPwri8QU09HImAS+rXbff
 jm4Jx+Fsg5MZUzyjTscDm+J+9KNZu568z6rI9cUJuTD61D4bhjgZrB7UexQ5GP/rYI0D
 NqPAmQ+KNypRrczuk4l01VFo849qeAlSVAwZ1ktswcyhAnKTLjYOVS9sgYoWoVezyBZM
 Dml4hyOWw6NLgR6ZIWW1eGY8RbHGBF92doJGv5dZ9rfH+XFPldBLQm7gE0zMd47A8OJa
 p/Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796759705; x=1797364505;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mYNANNb5bRUWbS3GX1TAg/vn/884n+ESW7vWUJWrvvw=;
 b=FFAuUFHGisIm7edmr5CeDygxfdXHuv0lOETlzBMy6JbCbZqBB1La1RDQo9ZM4hL7+R
 DLJMFThK4Hra7iTyUP7+RUGlCoYZntxkJLxAWFoIYlk6AYFsya8PD5lmLoPqOeZ8CWOL
 lKgww8AEvVdzDzMxq5NkTG7P34joNYEx69zEJdggNdXxqJUiMhDh+zVv0IiUiQz+GPYA
 Vm2Vw9m4bA5AVXIKqk4Xg4WtbR1kaBSJQCYWPn1/G6Ugm7bmOft4CXjw9IhfUBqZwio5
 jIgQBUVmVSHc++RZLCHZW5DjIClyvPLxLs29l/9Mrkcl3N3PUvtdRiC+/QBeOwg8di59
 lEGQ==
X-Gm-Message-State: AB4q+uEb3LwWbpM3lObARbW9R8UH/pVPzjTTK7r9DpnGt5aa2KYxH/Sy
 3dIo7/Q4W1a6UA05Tf54sWKbIa13x4Usl48fAwf1EcbWVlm1oy0z+GKN9wi9IXdAxRS9qwHb5D4
 3p7KcGLFmbEdoYK+nUTYozUF4s86LLFVPZPy5Y8qhGmVkpXzjbolVWVdipXk6a/TOUJEERyw+i0
 eqOAd1zToa3SXaYqV/OB2paib/mYD6gzfPKbZUppy2t2cXbQBXz1lvHrrDhmcqiUHHW1Q=
X-Received: from qvpk14.prod.google.com ([2002:ad4:420e:0:b0:921:d9d4:b805])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:c8d:b0:91e:854c:4b56 with SMTP id
 6a1803df08f44-923c36d8e87mr3200046d6.45.1796759704431; 
 Tue, 08 Dec 2026 11:55:04 -0800 (PST)
Date: Tue,  8 Dec 2026 14:55:03 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208195503.975381-1-markyacoub@google.com>
Subject: [PATCH i-g-t] tests/kms_properties: Pass tests[i].atomic instead of
 tests->atomic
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

The dynamic subtest loop in igt_main() indexes tests[i] for the subtest
name, description, and callback, but checks and passes tests->atomic
instead of tests[i].atomic. Because tests[0].atomic is false, every
*-properties-atomic subtest has been running the legacy
drmModeObjectSetProperty() path instead of atomic commits, and the
atomic capability check never ran.

Use tests[i].atomic in both places, and guard atomic subtests with
igt_require(display.is_atomic) so non-atomic drivers report a clear
skip reason instead of exiting with no dynamic subtests executed.

Fixes: 732f3aaf49c9 ("tests/kms_properties: Create dynamic subtests")
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_properties.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tests/kms_properties.c b/tests/kms_properties.c
index 1458f43eb..843fe7b29 100644
--- a/tests/kms_properties.c
+++ b/tests/kms_properties.c
@@ -1023,10 +1023,10 @@ int igt_main()
 	for (i = 0; i < ARRAY_SIZE(tests); i++) {
 		igt_describe_f("%s\n", tests[i].desc);
 		igt_subtest_with_dynamic_f("%s", tests[i].name) {
-			if (tests->atomic && !display.is_atomic)
-				continue;
+			if (tests[i].atomic)
+				igt_require(display.is_atomic);
 
-			tests[i].func(&display, tests->atomic);
+			tests[i].func(&display, tests[i].atomic);
 		}
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

