Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A80A606A691
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 15:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=CFyF4Qc8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D568A10E751;
	Tue,  8 Dec 2026 15:22:23 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE94810FB73
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 15:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=kILB2C+wlDIF8agltGcnEwpBLRAUWrKH4J8hQbKT0qc=;
 t=1796743109; x=2112103109; b=CFyF4Qc8KnX4brzpWhgX7IDnd2AgXqFsbocS1nySB30K+Qi
 V5Jcvkbue9qCqiD9Um4jNI7sJ5ValIK1C/iEHsrH+ajzq34h9xw/hpdpGeFhDJQ/363EfidJLS+UD
 jTX7exgLdqnEapB3Ht7QlpQwQhRBDmQQ17LyqzIwVKTChq41VTgOVzF820K4xPRT7liGaeWcceZW/
 CW3fHvM6r/Te4Bu4QSVlSx5TFxqU5q8l6TDfvK5lhJMMg6qASyszD020GB9iqPTfugXjcz0LXRzRq
 iKhD8SfqStSNNmhaOWF1QMCGPW76aUcMfH/M5qnPICdhkggwq9tYDY6KnkkEz4fw==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xawxY-00000003Wus-0uXu; Tue, 08 Dec 2026 16:18:28 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: igt-dev@lists.freedesktop.org
Cc: David Francis <David.Francis@amd.com>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH i-g-t v2 5/9] tests/amd/criu: Test with more than one buffer
Date: Tue,  8 Dec 2026 15:18:14 +0000
Message-ID: <20261208151818.40598-6-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208151818.40598-1-tvrtko.ursulin@igalia.com>
References: <20261208151818.40598-1-tvrtko.ursulin@igalia.com>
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a subtest which creates and maps multiple buffer objects.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-by: David Francis <David.Francis@amd.com>
---
 tests/amdgpu/amd_criu.c | 65 +++++++++++++++++++++++++++--------------
 1 file changed, 43 insertions(+), 22 deletions(-)

diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
index 8d3cc6c5ee55..e83034e9502c 100644
--- a/tests/amdgpu/amd_criu.c
+++ b/tests/amdgpu/amd_criu.c
@@ -21,37 +21,48 @@ static void wait_checkpoint(void)
 #define MAP_BO		(1 << 1)
 #define MMAP_BO		(1 << 2)
 #define DO_FORK		(1 << 3)
+#define MULTI_BO	(1 << 4)
 
 static void basic(amdgpu_device_handle dev, unsigned int flags)
 {
-	amdgpu_bo_handle bo;
-	amdgpu_va_handle va;
-	uint64_t gva;
+	const int num_bos = (flags & MULTI_BO) ? 10 : 1;
+	amdgpu_bo_handle bo[10];
+	amdgpu_va_handle va[10];
+	uint64_t gva[10];
 	void *addr;
-	int ret;
+	int i, ret;
 
 	if (flags & CREATE_BO) {
 		struct amdgpu_bo_alloc_request alloc = {
 			.alloc_size = BUFFER_SIZE,
 			.preferred_heap = AMDGPU_GEM_DOMAIN_GTT,
 		};
-		ret = amdgpu_bo_alloc(dev, &alloc, &bo);
-		igt_assert_eq(ret, 0);
+
+		for (i = 0; i < num_bos; i++) {
+			ret = amdgpu_bo_alloc(dev, &alloc, &bo[i]);
+			igt_assert_eq(ret, 0);
+		}
 	}
 
 	if (flags & MAP_BO) {
-		ret = amdgpu_va_range_alloc(dev, amdgpu_gpu_va_range_general,
-					    BUFFER_SIZE, 0, 0, &gva, &va, 0);
-		igt_assert_eq(ret, 0);
+		for (i = 0; i < num_bos; i++) {
+			ret = amdgpu_va_range_alloc(dev,
+						    amdgpu_gpu_va_range_general,
+						    BUFFER_SIZE, 0, 0, &gva[i],
+						    &va[i], 0);
+			igt_assert_eq(ret, 0);
 
-		ret = amdgpu_bo_va_op(bo, 0, BUFFER_SIZE, gva, 0,
-				      AMDGPU_VA_OP_MAP);
-		igt_assert_eq(ret, 0);
+			ret = amdgpu_bo_va_op(bo[i], 0, BUFFER_SIZE, gva[i], 0,
+					      AMDGPU_VA_OP_MAP);
+			igt_assert_eq(ret, 0);
+		}
 	}
 
 	if (flags & MMAP_BO) {
-		ret = amdgpu_bo_cpu_map(bo, &addr);
-		igt_assert_eq(ret, 0);
+		for (i = 0; i < num_bos; i++) {
+			ret = amdgpu_bo_cpu_map(bo[i], &addr);
+			igt_assert_eq(ret, 0);
+		}
 	}
 
 	if (flags & DO_FORK) {
@@ -66,19 +77,25 @@ static void basic(amdgpu_device_handle dev, unsigned int flags)
 	}
 
 	if (flags & MMAP_BO) {
-		ret = amdgpu_bo_cpu_unmap(bo);
-		igt_assert_eq(ret, 0);
+		for (i = 0; i < num_bos; i++) {
+			amdgpu_bo_cpu_unmap(bo[i]);
+			igt_assert_eq(ret, 0);
+		}
 	}
 
 	if (flags & MAP_BO) {
-		ret = amdgpu_bo_va_op(bo, 0, BUFFER_SIZE, gva, 0,
-				      AMDGPU_VA_OP_UNMAP);
-		igt_assert_eq(ret, 0);
-		amdgpu_va_range_free(va);
+		for (i = 0; i < num_bos; i++) {
+			ret = amdgpu_bo_va_op(bo[i], 0, BUFFER_SIZE, gva[i], 0,
+					      AMDGPU_VA_OP_UNMAP);
+			igt_assert_eq(ret, 0);
+			amdgpu_va_range_free(va[i]);
+		}
 	}
 
-	if (flags & CREATE_BO)
-		amdgpu_bo_free(bo);
+	if (flags & CREATE_BO) {
+		for (i = 0; i < num_bos; i++)
+			amdgpu_bo_free(bo[i]);
+	}
 }
 
 int igt_main()
@@ -116,6 +133,10 @@ int igt_main()
 	igt_subtest("map-and-mmap-one")
 		basic(dev, CREATE_BO | MAP_BO | MMAP_BO);
 
+	igt_describe("Map and mmap multiple buffer objects");
+	igt_subtest("map-and-mmap-multiple")
+		basic(dev, CREATE_BO | MAP_BO | MMAP_BO | MULTI_BO);
+
 	igt_describe("Map and mmap one buffer object, then fork");
 	igt_subtest("map-mmap-fork")
 		basic(dev, CREATE_BO | MAP_BO | MMAP_BO | DO_FORK);
-- 
2.56.0

