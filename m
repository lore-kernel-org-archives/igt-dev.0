Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1F4606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HhpDfTan
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D586510E7E1;
	Tue,  8 Dec 2026 21:04:25 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E10D10FE2C
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:01:29 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9495c71055bso62507985a.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796763688; x=1797368488;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nma9ZSBzAZtGh++VMgraDLC3rw+YuqBulZxonpxIWRI=;
 b=HhpDfTanDxTeCfE8hOxeFAaJDnYLsoXJZGXLNpWcZXqcSIm5ELCsF/vHea0NTwHYXT
 SQjq/ll6HaJUMSNbh3HI6K+n7S9eUl4wYzxqqvH3jwkrzigN1WzhDqz5rvlHBV9lyNoB
 HNl6ZdJ445Y+d+t6BfS98QO3dcHB93B56moFFym9h0FlEl2VdksVehwiHTwAkmJx4XD0
 jFvFMAc0/nbskPHdZAXSEbLtDyoX5X8m3h7qljK/wQ0f4w6GmdV98o2aSxrTzwJEKLAx
 JZiduREA6Ps7Oa38TzISGACIZQbHG6m8tvgzgvHZYjmrrtEQRrhrfjl2XivEQX2FBxoy
 4A+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763688; x=1797368488;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nma9ZSBzAZtGh++VMgraDLC3rw+YuqBulZxonpxIWRI=;
 b=sNKf8ZvdvLSaoKnn+GUnng/EX8UEIf6AvUeR6M/VgChPzkFgd6xi8PY9jmI9nAPuyu
 myeN3rGoiLNd0q8Yje10prW5LhTXgAqvN2OuGqHotIgAsYTMmMUXVTQ+HReOlGVqekqx
 syJFXsV4JIbrIYFeX0lVSjxyxv/6tAneld1KZNPjQfs8AKJxzdgIZmLbph+piHAwplsY
 yRt1S8DKbQwemiwBTeVTTOssu7cVfulS9bDTa0Y4umYn6R8yWTwm/7FDdyQMvYcmDGIZ
 0WKhbZXffLqi3JOiD9kmWnSgEHAKatx6KvUkpBx6ltauy3Nv72zwVcV6SJdfD+YRG4nT
 8k7Q==
X-Gm-Message-State: APuU4Z90eeF/XaQhUmy0nsiHPB++IrWnQp+nuS8j2LxR1IN3tfuiA4oN
 0M6RblvjVMQ1pgHxtb0+lhzLBDcvfCBYMvFkUj7nKSSy+6W9elODu1hWmfvhPsRoCHkr0P6MVld
 MnqLXsl19Qrv+USrToDdL34xdlc1VP+EiTdhd7wIvpZIucq7jFRuPCEW6JvtJwpu/D9CgQ2YrGb
 nBvrtnxZdmvYjNNScdNFZixVJ1snEAS00vn41TvlyEgW5rj/7NgE17OXpvwLNqXQM8vB0=
X-Received: from qknop25.prod.google.com
 ([2002:a05:620a:5359:b0:94a:5432:8e48])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4049:b0:949:71fa:5b10 with SMTP id
 af79cd13be357-94ac2d3e979mr149627685a.45.1796763688076; 
 Tue, 08 Dec 2026 13:01:28 -0800 (PST)
Date: Tue,  8 Dec 2026 16:01:24 -0500
In-Reply-To: <20261208210124.1709674-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208210124.1709674-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208210124.1709674-4-markyacoub@google.com>
Subject: [PATCH i-g-t v3 3/3] tests/kms_plane_multiple: Clamp n_planes to
 crtc->n_planes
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

In test_plane_position(), n_planes defaults to DEFAULT_N_PLANES (3)
without clamping to crtc->n_planes. On a 2-plane CRTC (such as primary
plus cursor), the plane-count probe reaches 3, causing prepare_planes()
to read and write index 2 out of bounds on the heap arrays sized to
crtc->n_planes.

Also require at least 2 planes in both test_plane_position() and
test_plane_position_2_display(). With fewer than 2 planes,
prepare_planes() divides by zero in rand() % (crtc->n_planes - 1), and
test_plane_position_2_display() passes 2 to prepare_planes().

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_plane_multiple.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index 021e10ed6..494a3fb38 100644
--- a/tests/kms_plane_multiple.c
+++ b/tests/kms_plane_multiple.c
@@ -454,8 +454,11 @@ static void
 test_plane_position(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 		    uint64_t modifier)
 {
-	int n_planes = opt.all_planes ?
-			crtc->n_planes : DEFAULT_N_PLANES;
+	int n_planes = crtc->n_planes;
+
+	igt_require(n_planes >= 2);
+	if (!opt.all_planes)
+		n_planes = min(n_planes, DEFAULT_N_PLANES);
 
 	if (!opt.user_seed)
 		opt.seed = time(NULL);
@@ -507,6 +510,7 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
 	igt_info("Testing with seed %u\n", opt.seed);
 
 	n_planes = min(crtc1->n_planes, crtc2->n_planes);
+	igt_require(n_planes >= 2);
 	if (!opt.all_planes)
 		n_planes = min(n_planes, DEFAULT_N_PLANES);
 
-- 
2.56.1.987.g2ec0ab4260-goog

