Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB18606A336
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=FOXqsGe9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC3671124C3;
	Wed,  9 Dec 2026 17:10:42 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A66CD1124C3
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 17:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=sHu6sDi4/Wgy/nsq1+i8hwrSJl3IqsucIcEsGxy/Ek8=;
 t=1796836175; x=2112196175; b=FOXqsGe9sod1NXRA4PCQ9Dk0ooE6NGUJArLlWrIOn+1XGXt
 eKjeGxHzQnJ5tFWQ2RNTI0pUxNKalDwvTI+VZ2v56wNgIfLvyFShpVTPKIzzTb9m8hqp9gXWOdzzk
 H6hVD9WXONvTd8+KablX9HLpi1lVsVJpWc7HY9wyCuJ/8bQog0MyyDSBYTZ+uDQtxAo/3s77Ixqj/
 T8L6FKms0p2lp8pvJ4M0FREe5ge98qX3xrwOHlnC6fmaux3O4vCrrUoXiuvdd1ZYtc/MPp8uRkLyN
 mB+gm0xNbnnHW1sp7O2RtABSnHyhbTFdrBsfarHQffdtf6a3sypT+HypkQIOalig==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xbLAc-000000041g3-0MAm; Wed, 09 Dec 2026 18:09:34 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: igt-dev@lists.freedesktop.org
Cc: David Francis <David.Francis@amd.com>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH i-g-t v3 1/9] tests/amd/gem_list_handles: Test the userptr flag
Date: Wed,  9 Dec 2026 17:09:23 +0000
Message-ID: <20261209170931.57861-2-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209170931.57861-1-tvrtko.ursulin@igalia.com>
References: <20261209170931.57861-1-tvrtko.ursulin@igalia.com>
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

Add a test case which creates a mix of normal and userptr buffer objects
so we can exercise the new AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR flag.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: David Francis <David.Francis@amd.com>
Reviewed-by: David Francis <David.Francis@amd.com>
---
 tests/amdgpu/amd_list_handles.c | 59 ++++++++++++++++++++++++++-------
 1 file changed, 47 insertions(+), 12 deletions(-)

diff --git a/tests/amdgpu/amd_list_handles.c b/tests/amdgpu/amd_list_handles.c
index 8c552923900a..6693b01555c3 100644
--- a/tests/amdgpu/amd_list_handles.c
+++ b/tests/amdgpu/amd_list_handles.c
@@ -16,10 +16,13 @@
 #define TEST_FAULT   (1 << 1)
 #define TEST_TWOPASS (1 << 2)
 #define TEST_PROBE   (1 << 3)
+#define TEST_USERPTR (1 << 4)
 
 #define BUFFER_SIZE    4096
 #define MAX_BOS        1024
 
+#define __AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR	(1 << 1)
+
 static void
 basic(amdgpu_device_handle dev, unsigned int num_bos, unsigned int flags)
 {
@@ -30,18 +33,33 @@ basic(amdgpu_device_handle dev, unsigned int num_bos, unsigned int flags)
 	};
 	int fd = amdgpu_device_get_fd(dev);
 	amdgpu_bo_handle bo[MAX_BOS];
+	void *userptr[num_bos];
+	long page_size;
 	int i, ret;
 
 	igt_assert(num_bos <= MAX_BOS);
 	igt_assert_fd(fd);
 
+	page_size = sysconf(_SC_PAGESIZE);
+	igt_assert(page_size > 0);
+
 	for (i = 0; i < num_bos; i++) {
-		struct amdgpu_bo_alloc_request alloc = {
-			.alloc_size = BUFFER_SIZE,
-			.preferred_heap = AMDGPU_GEM_DOMAIN_GTT,
-		};
+		if ((flags & TEST_USERPTR) && (i & 1)) {
+			ret = posix_memalign(&userptr[i], page_size,
+					     BUFFER_SIZE);
+			igt_assert_eq(ret, 0);
+			ret = amdgpu_create_bo_from_user_mem(dev,
+							     userptr[i],
+							     BUFFER_SIZE,
+							     &bo[i]);
+		} else {
+			struct amdgpu_bo_alloc_request alloc = {
+				.alloc_size = BUFFER_SIZE,
+				.preferred_heap = AMDGPU_GEM_DOMAIN_GTT,
+			};
 
-		ret = amdgpu_bo_alloc(dev, &alloc, &bo[i]);
+			ret = amdgpu_bo_alloc(dev, &alloc, &bo[i]);
+		}
 		igt_assert_eq(ret, 0);
 	}
 
@@ -79,6 +97,7 @@ basic(amdgpu_device_handle dev, unsigned int num_bos, unsigned int flags)
 
 	for (i = 0; i < num_bos; i++) {
 		struct drm_amdgpu_gem_list_handles_entry *e = &entry[i];
+		bool is_userptr = (flags & TEST_USERPTR) && (i & 1);
 		uint32_t handle;
 
 		ret = amdgpu_bo_export(bo[i],
@@ -87,18 +106,30 @@ basic(amdgpu_device_handle dev, unsigned int num_bos, unsigned int flags)
 		igt_assert_eq(ret, 0);
 		igt_assert_eq(e->gem_handle, handle);
 
-		igt_assert_eq(e->flags, 0);
+		if (is_userptr) {
+			igt_assert_eq(e->flags, __AMDGPU_GEM_LIST_HANDLES_FLAG_IS_USERPTR);
+			igt_assert_eq(e->alloc_flags,
+				      AMDGPU_GEM_USERPTR_ANONONLY |
+				      AMDGPU_GEM_USERPTR_VALIDATE |
+				      AMDGPU_GEM_USERPTR_REGISTER);
+			igt_assert_eq(e->alignment, (uint64_t)userptr[i]);
+		} else {
+			igt_assert_eq(e->flags, 0);
+			igt_assert_eq(e->preferred_domains, AMDGPU_GEM_DOMAIN_GTT);
+			igt_assert_eq(e->alloc_flags,
+				      AMDGPU_GEM_CREATE_VRAM_CLEARED |
+				      AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE);
+			igt_assert_eq(e->alignment, 0);
+		}
 		igt_assert_eq(e->size, BUFFER_SIZE);
-		igt_assert_eq(e->preferred_domains, AMDGPU_GEM_DOMAIN_GTT);
-		igt_assert_eq(e->alloc_flags,
-			      AMDGPU_GEM_CREATE_VRAM_CLEARED |
-			      AMDGPU_GEM_CREATE_VRAM_WIPE_ON_RELEASE);
-		igt_assert_eq(e->alignment, 0);
 	}
 
 out:
-	for (i = 0; i < num_bos; i++)
+	for (i = 0; i < num_bos; i++) {
 		amdgpu_bo_free(bo[i]);
+		if ((flags & TEST_USERPTR) && (i & 1))
+			free(userptr[i]);
+	}
 }
 
 int igt_main()
@@ -136,6 +167,10 @@ int igt_main()
 	igt_subtest("many-bo")
 		basic(dev, 1024, 0);
 
+	igt_describe("Create and list 512 buffer and 512 userptr objects");
+	igt_subtest("many-mixed-bo")
+		basic(dev, 1024, TEST_USERPTR);
+
 	igt_describe("Create and list many buffer objects in two-pass mode");
 	igt_subtest("many-bo-two-pass")
 		basic(dev, 16, TEST_TWOPASS);
-- 
2.56.0

