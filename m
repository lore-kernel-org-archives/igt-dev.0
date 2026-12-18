Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F4F606A333
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S6xgqGzH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 830FD10F234;
	Fri, 18 Dec 2026 18:12:38 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 581F910EB43
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 18:08:34 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-947a607ec40so233847585a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 10:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797617313; x=1798222113;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6FIoinKGJZX7SHg4JxV4I0Mpvft4mlQtOGnomlMwvbs=;
 b=S6xgqGzHjmYnHnt4IMkRgglj1frv/P0Z1wgr1uCO+HSiD+ySELjWq4CbvyBI78DpRu
 uRBfDv/2JeLcdBpWeof1SN+JGX1qWFYGYgJSsesMxHGr2A4EqYdGI5N5MORPwRlVWPJW
 XmAPXZiFkq0YX6sJK+EE1injNNdY+tanoPEJk32mSKI6t0PMz1BWmgZ8ou1II0ZlxZlM
 FzcF1dVtFVxe23dE4sqBchuEDxfl5UvLOjDFm2ZGLipbTn+ErlMpFwhmK4dKBIUe7gvi
 eRrfsZYM/N3z7jZygWJXnx5ysGvPtCF7Vjo9nc45waNVL0UU69kWWtvLch3axM6Yep7h
 bXJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617313; x=1798222113;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6FIoinKGJZX7SHg4JxV4I0Mpvft4mlQtOGnomlMwvbs=;
 b=Bz79bplj6PuYx50CWpv8PWrz8BrerZzkoMtj5/vqyMpF88vh5P1DrON7oP7af004Ty
 3xYvEcYatlGo5bSN7c4nLUP0tmtwTralFU5n26J0y/Gt1lqXZH4ruX5lu6jnQgY4K/c1
 EhosGzBMxFscTFIITcvbywn98G/Tr3WVrJVdctx64vD2B5fgjSnAyufewZJayqxKYrZy
 M4BtuGFdGqjJgf8WFkxAGCzXaZCUB1g/5lfW1L4wXR/PPC6tPBmnlJy3tb54xzFIxyzo
 +v4WNi/t/jZx1lpLP0rh+b2hkjl+gr5XSs+Uz1zIIdamiP1/bM6KMD2KshNkAclw/Hcl
 EJtw==
X-Gm-Message-State: AB4q+uH4qAww6yuXub8yWkSt9z6U2jTiAPRyFeqjUlEPw9aqu6JMi99E
 1AsUWlV3UYPXdihpyW45ZUKQe9n8SLrEBSe3P1yvj+UCYCFawtMfuqYz6dm7k0U5BQryMoXtL+h
 +UI9zP5YKeas5vuMXFx02v9aEKs/zs/AVB0cpFbPXujiXLn6gt96wXHcCXRP3kBKVHvMhfu9eO0
 NofqUbj3PC4ImqPcRQAi23cBg8TJsj6DxRVc29HcDA7BvaZ2TnTLchMVvYki3V27b5fSA=
X-Received: from qkca19-n1.prod.google.com
 ([2002:a05:620a:a793:10b0:949:57ec:b59])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:f02:b0:94d:91ed:eefc with SMTP id
 af79cd13be357-94f11c0b203mr1235125185a.42.1797617312900; 
 Fri, 18 Dec 2026 10:08:32 -0800 (PST)
Date: Fri, 18 Dec 2026 13:08:25 -0500
In-Reply-To: <20261218180826.3379252-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218180826.3379252-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218180826.3379252-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/2] tests/unigraf: Reject short or truncated EDIDs in
 unigraf-connect-edid
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, louis.chauvet@bootlin.com, 
 Mark Yacoub <markyacoub@google.com>, Kory Maincent <kory.maincent@bootlin.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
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

In unigraf-connect-edid, the EDID comparison uses
min(edid_blob->length, unigraf_edid_len) as the byte count for memcmp().
If either side is 0 bytes, memcmp() compares nothing and the test passes
vacuously. A truncated EDID of 1 to 8 bytes would match any display on
the shared VESA EDID header alone, and a multi-block EDID truncated to
128 bytes would skip comparing extension blocks.

Assert that unigraf_edid_len is at least EDID_BLOCK_SIZE (128 bytes)
and at least edid_get_size(unigraf_edid) (from block 0's extension
count), then require edid_blob->length >= edid_len and compare the full
EDID across both sides.

Fixes: c66d08db9177 ("tests/unigraf: Add basic unigraf tests")
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/unigraf/unigraf_connectivity.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/tests/unigraf/unigraf_connectivity.c b/tests/unigraf/unigraf_connectivity.c
index 8ae9a2593..85ec7864d 100644
--- a/tests/unigraf/unigraf_connectivity.c
+++ b/tests/unigraf/unigraf_connectivity.c
@@ -14,6 +14,7 @@
 #include "drmtest.h"
 #include "igt_aux.h"
 #include "igt_core.h"
+#include "igt_edid.h"
 #include "igt_kms.h"
 #include "unigraf/unigraf.h"
 
@@ -48,6 +49,7 @@ int igt_main()
 		igt_output_t *output;
 		uint32_t unigraf_edid_len;
 		void *unigraf_edid;
+		size_t edid_len;
 		bool found = false;
 
 		/*
@@ -64,6 +66,12 @@ int igt_main()
 		sleep(igt_default_display_detect_timeout());
 
 		unigraf_edid = unigraf_read_edid(0, &unigraf_edid_len);
+		igt_assert_f(unigraf_edid_len >= EDID_BLOCK_SIZE,
+			     "Unigraf returned a short EDID (%u bytes)\n", unigraf_edid_len);
+		edid_len = edid_get_size(unigraf_edid);
+		igt_assert_f(unigraf_edid_len >= edid_len,
+			     "Unigraf returned a truncated EDID (%u of %zu bytes)\n",
+			     unigraf_edid_len, edid_len);
 
 		for_each_connected_output(&display, output) {
 			if (output->config.connector->connector_type !=
@@ -77,8 +85,8 @@ int igt_main()
 			if (!edid_blob)
 				continue;
 
-			if (!memcmp(unigraf_edid, edid_blob->data,
-				    min(edid_blob->length, unigraf_edid_len)))
+			if (edid_blob->length >= edid_len &&
+			    !memcmp(unigraf_edid, edid_blob->data, edid_len))
 				found = true;
 
 			drmModeFreePropertyBlob(edid_blob);
-- 
2.98.0.rc2.307.g244b56dba8-goog

