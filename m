Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECD0606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 15:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=MKg3CI4u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D787710FB87;
	Tue,  8 Dec 2026 15:26:21 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F1F510FB5B
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 15:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=UvxMcqH4jRVZrZKMh9ohk1LfpFXKUbrTHH5I4N4w/X0=;
 t=1796743112; x=2112103112; b=MKg3CI4up4Utw73RtRAoCzw3PuKOvBu39ctH4mrLcENRjQm
 2/Qi8E5OpgZlBYuXpFHDYriUAVCBHaMui/Kt/ADmAQYk4B9eozMF/oXCIsLfM8+FBDgqi1/XRRwQm
 HDnKhdmz5IL/sdn3MhUgryx9tcIWJQLERhBPJqh5ZwvuF7X6QfHE/PtpRSNl8xoelG+m+2jBF/sTD
 /TS5ocF4Z1Gu/0i7lLAwhZhMGL+amxj1Tt3G3r+QDBWQMIMEVIU+Jacen3rH60jMZ2OLKzJxwCIho
 GQxa/g37jdqLazQ+HZCaiyt+Pksexqn3Rv+9yWMH7s52lb3axQiuDvAtZDR/LpRQ==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xawxa-00000003WvJ-3kWi; Tue, 08 Dec 2026 16:18:30 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: igt-dev@lists.freedesktop.org
Cc: David Francis <David.Francis@amd.com>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH i-g-t v2 9/9] tests/amd/criu: Add buffer object content
 verification tests
Date: Tue,  8 Dec 2026 15:18:18 +0000
Message-ID: <20261208151818.40598-10-tvrtko.ursulin@igalia.com>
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

So far the tests only looked at whether clients with different
combinations of amdgpu uapi usage can be checkpointed and restored,
with the exception of the busy client test which also required the
indirect buffer content to be somewhat preserved.

Lets add some more detailed content verification to some paths via a
couple of new subtests.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-by: David Francis <David.Francis@amd.com>
---
v2:
 * Declare j at function top.
---
 tests/amdgpu/amd_criu.c | 47 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 44 insertions(+), 3 deletions(-)

diff --git a/tests/amdgpu/amd_criu.c b/tests/amdgpu/amd_criu.c
index 56c4b6d59a1a..e6e643f55f36 100644
--- a/tests/amdgpu/amd_criu.c
+++ b/tests/amdgpu/amd_criu.c
@@ -29,6 +29,7 @@ static void wait_checkpoint(void)
 #define POST_TOUCH	(1 << 6)
 #define POST_SUBMIT	(1 << 7)
 #define TEST_CONTEXT	(1 << 8)
+#define VERIFY_CONTENT	(1 << 9)
 
 static void basic(amdgpu_device_handle dev, unsigned int flags)
 {
@@ -40,7 +41,7 @@ static void basic(amdgpu_device_handle dev, unsigned int flags)
 	uint64_t gva[10];
 	long page_size;
 	void *addr[10];
-	int i, ret;
+	int i, j, ret;
 
 	page_size = sysconf(_SC_PAGESIZE);
 	igt_assert(page_size > 0);
@@ -88,6 +89,15 @@ static void basic(amdgpu_device_handle dev, unsigned int flags)
 		}
 	}
 
+	if (flags & VERIFY_CONTENT) {
+		for (i = 0; i < num_bos; i++) {
+			uint32_t *ptr = addr[i];
+
+			for (j = 0; j < BUFFER_SIZE / sizeof(u32); j++, ptr++)
+				*ptr = 0xdeadc0de;
+		}
+	}
+
 	if (flags & TEST_CONTEXT) {
 		ret = amdgpu_cs_ctx_create(dev, &context);
 		igt_assert_eq(ret, 0);
@@ -166,6 +176,15 @@ static void basic(amdgpu_device_handle dev, unsigned int flags)
 		igt_assert_eq(ret, 0);
 	}
 
+	if (flags & VERIFY_CONTENT) {
+		for (i = 0; i < num_bos; i++) {
+			uint32_t *ptr = addr[i];
+
+			for (j = 0; j < BUFFER_SIZE / sizeof(u32); j++, ptr++)
+				igt_assert_eq(*ptr, 0xdeadc0de);
+		}
+	}
+
 	if (flags & MMAP_BO) {
 		for (i = 0; i < num_bos; i++) {
 			amdgpu_bo_cpu_unmap(bo[i]);
@@ -225,7 +244,7 @@ static void context_rename(amdgpu_device_handle dev)
 
 #define BUSY_CLIENT_DURATION_S (10)
 
-static void busy_client(amdgpu_device_handle dev)
+static void busy_client(amdgpu_device_handle dev, unsigned int flags)
 {
 	struct amdgpu_cs_fence fence_status = {
 		.ip_type = AMDGPU_HW_IP_DMA,
@@ -250,6 +269,14 @@ static void busy_client(amdgpu_device_handle dev)
 				      &ib_mc, &va_handle);
 	igt_assert_eq(ret, 0);
 
+	if (flags & VERIFY_CONTENT) {
+		/*
+		 * IB buffer is just a buffer and it is alredy mapped so we can
+		 * use it to check if buffer object content has been correctly
+		 * preserved.
+		 */
+		memset(ib_cpu, 0xff, 4096);
+	}
 	*ib_cpu = SDMA_NOP;
 
 	ib.ib_mc_address = ib_mc;
@@ -276,6 +303,12 @@ static void busy_client(amdgpu_device_handle dev)
 	ret = amdgpu_cs_ctx_free(context);
 	igt_assert_eq(ret, 0);
 
+	if (flags & VERIFY_CONTENT) {
+		igt_assert_eq(ib_cpu[0], SDMA_NOP);
+		for (int i = 1; i < 4096 / sizeof(*ib_cpu); i++)
+			igt_assert_eq(ib_cpu[i], -1);
+	}
+
 	amdgpu_bo_unmap_and_free(ib_handle, va_handle, ib_mc, 4096);
 }
 
@@ -326,6 +359,10 @@ int igt_main()
 	igt_subtest("mmap-one")
 		basic(dev, CREATE_BO | MMAP_BO);
 
+	igt_describe("Mmap one buffer object and check content");
+	igt_subtest("mmap-one-check")
+		basic(dev, CREATE_BO | MMAP_BO | VERIFY_CONTENT);
+
 	igt_describe("Map and mmap one buffer object");
 	igt_subtest("map-and-mmap-one")
 		basic(dev, CREATE_BO | MAP_BO | MMAP_BO);
@@ -344,7 +381,11 @@ int igt_main()
 
 	igt_describe("Busy client test");
 	igt_subtest("busy-client")
-		busy_client(dev);
+		busy_client(dev, 0);
+
+	igt_describe("Busy client test with content check");
+	igt_subtest("busy-client-content")
+		busy_client(dev, VERIFY_CONTENT);
 
 	igt_fixture() {
 		amdgpu_device_deinitialize(dev);
-- 
2.56.0

