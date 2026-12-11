Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F36606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BIshwyok
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 676C010EEDA;
	Fri, 11 Dec 2026 19:31:33 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AB6710EE95
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:19:25 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-949b0d3232fso177041585a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016764; x=1797621564;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=X9brWY6gKXWi5xpl+2VKlii1rkxKkRymz6/JnUTZ+Cg=;
 b=BIshwyokoqHhbweZ8uRNFqsk+sRhFNJ+aC455Fg/KqeF8bVNQiknLw1st54IJFMg4i
 HdRVlr+mVBQlTWOf0sErbVit5FtvRGUtk+OqWGhVVghfJBorAu7LAEiX3mBhx3M9D4Bc
 Zv9/pFXR72FkFE7dDvOpmd/jZkqL2lVTe6gMDo37ntRzwC9xlcdXYfsHCxURTAtUHmsK
 uPc2Rr7ASS4iXHEc5YxZBEFl8eDhpzkM+X6Y7Ge8e9lMqzsJPaSSEwkgp+oi1xybkKdq
 7hXokeYGrffvA7dkj+C8in+C9enDVjWW/L+7u3Slpq2Fy53GJtGRbRx/z4OXPp0wcVML
 4+TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016764; x=1797621564;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X9brWY6gKXWi5xpl+2VKlii1rkxKkRymz6/JnUTZ+Cg=;
 b=iFdopKKGetpV2V2icoES2XnNMcIgtPxNolO7QF0669KGWpUhRcucSkoKtQD2iPRCwH
 Nk9wWD7KIlKlH3o5krf2uWI8JwnwbK2hYUmsT+XdLrFsXclQJmVhPjKDUZdYdM3zFebv
 ojGncefcZS5H5X3mYOzk7oOmK7Pa4L1vrUnizixuZaaKpq6sqLqsV0B9IZIvdSxyKHXc
 bxzX0f+/4GZ/NA3/vcYMwxKST/Gst6a4atWbBf3CqtTzsrcLlGuExSe2rATGTEGgBHZh
 796M8aaosTDidHRzPCISMdPyaIa5snYeo9/aMlkMpCzUgz9sPYJe3YCHajVXnkkAcbe6
 8odg==
X-Gm-Message-State: APuU4Z8f7RLtW54U8nSWjCrn/KgTqyBF7kLQzleWUem7RFR357oZSa1k
 F+H51HrJqoeCbUx6WSDvFWbzm1VckFjRdisG0/odCcyQoz15y3hRjK0i26AkYGJuBWREcvH7r+B
 98Kn/FoBjQg3/z+PRN7LO5yY2IKblpjCA2r+WDOOu0x9YYWrgsRti459u5I+u4/1/P55W3VruaZ
 aVxQXVdKGQRvzkE/hcxzf6XGYLiiOEusXPpM/a2meYJ8u7Zb7/JpC1s+D/XSSf6AUM0eg=
X-Received: from qkbay34.prod.google.com
 ([2002:a05:620a:17a2:b0:94a:521e:4a38])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2993:b0:940:7e5c:7424 with SMTP id
 af79cd13be357-94ae6defa13mr556353185a.66.1797016763893; 
 Fri, 11 Dec 2026 11:19:23 -0800 (PST)
Date: Fri, 11 Dec 2026 14:19:18 -0500
In-Reply-To: <20261211191918.2569150-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191918.2569150-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191918.2569150-4-markyacoub@google.com>
Subject: [PATCH i-g-t v5 3/3] tests/kms_plane_multiple: Clamp n_planes to
 crtc->n_planes
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com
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
Reviewed-by: Gil Dekel <gildekel@google.com>
Tested-by: Gil Dekel <gildekel@google.com>
---
 tests/kms_plane_multiple.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index ac88b5546..15497d03e 100644
--- a/tests/kms_plane_multiple.c
+++ b/tests/kms_plane_multiple.c
@@ -453,8 +453,11 @@ static void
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
@@ -506,6 +509,7 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
 	igt_info("Testing with seed %u\n", opt.seed);
 
 	n_planes = min(crtc1->n_planes, crtc2->n_planes);
+	igt_require(n_planes >= 2);
 	if (!opt.all_planes)
 		n_planes = min(n_planes, DEFAULT_N_PLANES);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

