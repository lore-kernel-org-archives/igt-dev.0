Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7AD606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=I+q6079M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D6391124D4;
	Wed,  9 Dec 2026 17:13:37 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 067981124D1
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 17:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=scprfCrBl+GSkhm7NIy+TUiuhcFvlh9wpI9NJvOL8+c=;
 t=1796836176; x=2112196176; b=I+q6079MJcWsMcml9Br8TAklXU89YiRBuBY+/d4bfrdhPMg
 aq3iJ5Ymp5DHtWKAZT4faIPys3yUkY8LAzoDUSS0BcLVHOsagrVxwmFXRv1JEI1iWT8T02Po7ypWF
 bezEujXRCnVufj4c+6sriJ4hP+pM8CzQ9fCOcZNTeZUjM4LcohU6VXmRzr7/1tCKDIWDAfUSzPzPr
 lulkUjkSuXWS0ppznHNOZzbxXPRBOWTtFIQUFRBnFhmHIKvPhHlF2GPVUpyqQI3IVX8dflpy0Dxjy
 VO0y3hMiT2eUhCPrMoTQWaumPbOmChSBflDnS6LbQDCqk4juU/3fal1tbPk7N1ow==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xbLAd-000000041gM-1tUV; Wed, 09 Dec 2026 18:09:35 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: igt-dev@lists.freedesktop.org
Cc: David Francis <David.Francis@amd.com>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH i-g-t v3 3/9] tests/amd/amd_ctx_rename: Add test for context
 renaming
Date: Wed,  9 Dec 2026 17:09:25 +0000
Message-ID: <20261209170931.57861-4-tvrtko.ursulin@igalia.com>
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

Basic tests for the context renaming plus some stress testing inspired by
(and code lifted with minor adaptations) by gem_change_handle.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: David Francis <David.Francis@amd.com>
---
v2:
 * Added priority input field MBZ check.
 * Added test for broken kernel rename.
---
 tests/amdgpu/amd_ctx_rename.c | 455 ++++++++++++++++++++++++++++++++++
 tests/amdgpu/meson.build      |   1 +
 2 files changed, 456 insertions(+)
 create mode 100644 tests/amdgpu/amd_ctx_rename.c

diff --git a/tests/amdgpu/amd_ctx_rename.c b/tests/amdgpu/amd_ctx_rename.c
new file mode 100644
index 000000000000..955d1354c6ee
--- /dev/null
+++ b/tests/amdgpu/amd_ctx_rename.c
@@ -0,0 +1,455 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright (c) 2026 Valve Corporation
+ */
+#include <sys/ioctl.h>
+
+#include "igt.h"
+#include "drmtest.h"
+
+#include <amdgpu.h>
+#include <amdgpu_drm.h>
+
+#include "lib/amdgpu/amd_memory.h"
+
+
+#define LOCAL_AMDGPU_CTX_OP_CHANGE_HANDLE 7
+
+#define RACE_DURATION_SEC (2)
+
+static int __ctx_create(int fd, int prio, uint32_t *handle)
+{
+	union drm_amdgpu_ctx ctx = {
+		.in.op = AMDGPU_CTX_OP_ALLOC_CTX,
+		.in.priority = prio,
+	};
+	int ret;
+
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_CTX, &ctx);
+	if (ret == 0)
+		*handle = ctx.out.alloc.ctx_id;
+	else
+		ret = -errno;
+
+	return ret;
+}
+
+static uint32_t ctx_create(int fd, int prio)
+{
+	uint32_t handle = 0;
+	int ret;
+
+	ret = __ctx_create(fd, prio, &handle);
+	igt_assert_eq(ret, 0);
+
+	return handle;
+}
+
+static int __ctx_free(int fd, uint32_t handle)
+{
+	union drm_amdgpu_ctx ctx = {
+		.in.op = AMDGPU_CTX_OP_FREE_CTX,
+		.in.ctx_id = handle,
+	};
+	int ret;
+
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_CTX, &ctx);
+	if (ret)
+		ret = -errno;
+
+	return ret;
+}
+
+static void ctx_free(int fd, uint32_t handle)
+{
+	int ret = __ctx_free(fd, handle);
+
+	igt_assert_eq(ret, 0);
+}
+
+static int __ctx_rename(int fd, uint32_t src, uint32_t dest)
+{
+	union drm_amdgpu_ctx ctx = {
+		.in.op = LOCAL_AMDGPU_CTX_OP_CHANGE_HANDLE,
+		.in.ctx_id = src,
+		.in.flags = dest,
+	};
+	int ret;
+
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_CTX, &ctx);
+	if (ret)
+		ret = -errno;
+
+	return ret;
+}
+
+static void ctx_rename(int fd, uint32_t src, uint32_t dest)
+{
+	int ret = __ctx_rename(fd, src, dest);
+
+	igt_assert_eq(ret, 0);
+}
+
+static void invalid_source(int fd)
+{
+	int ret;
+
+	ret = __ctx_rename(fd, 0, 0);
+	igt_assert_eq(ret, -EINVAL);
+}
+
+static void invalid_destination(int fd)
+{
+	uint32_t ctx;
+	int ret;
+
+	ctx = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	ret = __ctx_rename(fd, ctx, 0);
+	ctx_free(fd, ctx);
+
+	igt_assert_eq(ret, -EINVAL);
+}
+
+static void no_source(int fd)
+{
+	int ret;
+
+	ret = __ctx_rename(fd, 1, 2);
+	igt_assert_eq(ret, -ENOENT);
+}
+
+static void destination_taken(int fd)
+{
+	uint32_t ctx[2];
+	int ret;
+
+	ctx[0] = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	ctx[1] = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	ret = __ctx_rename(fd, ctx[0], ctx[1]);
+	ctx_free(fd, ctx[0]);
+	ctx_free(fd, ctx[1]);
+
+	igt_assert_eq(ret, -EBUSY);
+}
+
+static void same_destination(int fd)
+{
+	uint32_t ctx[2];
+	int ret;
+
+	ctx[0] = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	ctx[1] = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	ret = __ctx_rename(fd, ctx[0], ctx[0]);
+	ctx_free(fd, ctx[0]);
+	ctx_free(fd, ctx[1]);
+
+	igt_assert_eq(ret, -EINVAL);
+}
+
+static void good_rename(int fd)
+{
+	uint32_t ctx;
+	int ret;
+
+	ctx = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	ret = __ctx_rename(fd, ctx, ctx + 1);
+	ctx_free(fd, ctx + 1);
+
+	igt_assert_eq(ret, 0);
+}
+
+static void invalid_priority(int fd)
+{
+	union drm_amdgpu_ctx rename = {
+		.in.op = LOCAL_AMDGPU_CTX_OP_CHANGE_HANDLE,
+		.in.priority = AMDGPU_CTX_PRIORITY_LOW,
+	};
+	uint32_t ctx;
+	int ret;
+
+	ctx = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	rename.in.ctx_id = ctx;
+	rename.in.flags = ctx + 1;
+	ret = ioctl(fd, DRM_IOCTL_AMDGPU_CTX, &rename);
+	if (ret == 0) {
+		ctx_free(fd, ctx + 1);
+		igt_assert_neq(ret, 0);
+	} else {
+		ret = -errno;
+		ctx_free(fd, ctx);
+		igt_assert_eq(ret, -EINVAL);
+	}
+}
+
+static void rename_not_reused(int fd)
+{
+	uint32_t a, b, c, d;
+
+	a = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	b = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	c = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	igt_assert(a < b && b < c);
+
+	/* Punch a hole in the context id space and rename a context into it. */
+	ctx_free(fd, b);
+	ctx_rename(fd, c, b);
+
+	/* Now allocate a new context and check that it got own id. */
+	d = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	igt_assert_neq(d, b);
+
+	ctx_free(fd, d);
+	ctx_free(fd, b);
+	ctx_free(fd, a);
+}
+
+struct change_handle_thread_data {
+	int fd;
+	uint32_t handles[4];
+	bool running;
+	int unexpected_errno;
+	pthread_barrier_t barrier;
+};
+
+static void set_up_context(struct change_handle_thread_data *data, int fd)
+{
+	data->handles[0] = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	igt_assert_neq(data->handles[0], 0);
+	data->handles[1] = ctx_create(fd, AMDGPU_CTX_PRIORITY_NORMAL);
+	igt_assert_neq(data->handles[1], 0);
+
+	data->fd = fd;
+	data->handles[2] = max(data->handles[0], data->handles[1]) + 0x10;
+	data->handles[3] = max(data->handles[0], data->handles[1]) + 0x20;
+	data->unexpected_errno = 0;
+	__atomic_store_n(&data->running, true, __ATOMIC_RELEASE);
+
+	pthread_barrier_init(&data->barrier, NULL, 2);
+}
+
+/* Race condition test threads */
+
+static void *change_handle_thread(void *arg)
+{
+	struct change_handle_thread_data *data = arg;
+	uint32_t *h = data->handles;
+	uint32_t old, new;
+	int ret;
+
+	pthread_barrier_wait(&data->barrier);
+
+	while (__atomic_load_n(&data->running, __ATOMIC_ACQUIRE)) {
+		old = h[rand() % 4];
+		new = h[rand() % 4];
+		ret = __ctx_rename(data->fd, old, new);
+		/*
+		 * Expected errors:
+		 * - ENOENT: old handle invalid
+		 * - EBUSY: target handle occupied
+		 * - EINVAL: old and new handle are the same
+		 */
+		if (ret != 0 && errno != ENOENT && errno != EBUSY && old != new)
+			data->unexpected_errno = errno;
+
+		sched_yield();
+	}
+
+	return NULL;
+}
+
+static void *close_recreate_thread(void *arg)
+{
+	struct change_handle_thread_data *data = arg;
+	uint32_t *h = data->handles;
+	uint32_t handle;
+	int ret, i = 0;
+
+	pthread_barrier_wait(&data->barrier);
+
+	while (__atomic_load_n(&data->running, __ATOMIC_ACQUIRE)) {
+		/* Close a handle; keep trying until success */
+		while (true) {
+			ret = __ctx_free(data->fd, h[i]);
+			if (ret == 0)
+				break;
+
+			i  = (i + 1) % 4;
+
+			if (!__atomic_load_n(&data->running, __ATOMIC_ACQUIRE))
+				return NULL;
+		}
+
+		/* Open a handle */
+		handle = ctx_create(data->fd, AMDGPU_CTX_PRIORITY_NORMAL);
+
+		/* If the opened handle isn't one of the four ones being
+		 * shuffled, change_handle it in. Keep trying until success.
+		 */
+		if (handle != h[0] && handle != h[1] && handle != h[2] && handle != h[3]) {
+			while (true) {
+				ret = __ctx_rename(data->fd, handle, h[i]);
+				if (ret == 0)
+					break;
+
+				if (ret != 0 && errno != ENOENT && errno != EBUSY)
+					data->unexpected_errno = errno;
+
+				i  = (i + 1) % 4;
+
+				if (!__atomic_load_n(&data->running, __ATOMIC_ACQUIRE))
+					return NULL;
+			}
+		}
+
+		sched_yield();
+	}
+
+	return NULL;
+}
+
+/* Race condition tests */
+
+/**
+ * test_race_change_change - Test for race conditions of change_handle against itself
+ *
+ * Start two threads, each of which constantly attempt changes between four different handles
+ * Try to catch race conditions such as changing same handle to two different handles,
+ * Changing two handles to the same handle, changing a handle to a handle itself being changed,
+ * etc.
+ */
+static void test_race_change_change(int fd)
+{
+	pthread_t thread_change_1, thread_change_2;
+	struct change_handle_thread_data data = {};
+	int num_handles, ret;
+
+	set_up_context(&data, fd);
+
+	/* Start both threads simultaneously */
+	igt_assert_eq(pthread_create(&thread_change_1, NULL, change_handle_thread, &data), 0);
+	igt_assert_eq(pthread_create(&thread_change_2, NULL, change_handle_thread, &data), 0);
+
+	/* Let them race */
+	sleep(RACE_DURATION_SEC);
+
+	__atomic_store_n(&data.running, false, __ATOMIC_RELEASE);
+	pthread_join(thread_change_1, NULL);
+	pthread_join(thread_change_2, NULL);
+
+	pthread_barrier_destroy(&data.barrier);
+
+	igt_assert_eq(data.unexpected_errno, 0);
+
+	/* Exactly two gem objects should still exist */
+	num_handles = 0;
+	for (int i = 0; i < 4; i++) {
+		ret = __ctx_free(fd, data.handles[i]);
+
+		if (ret == 0)
+			num_handles++;
+		else
+			igt_assert_eq(ret, -EINVAL);
+	}
+
+	igt_assert_eq(num_handles, 2);
+}
+
+/**
+ * test_race_change_create_close - Test for race conditions of change_handle against gem create / close
+ *
+ * Start two threads, one of which attempts to change between four handles while the other alternates
+ * closing a gem handle and creating new ones. Test for race conditions such as change a handle that's
+ * being closed or change a handle to a value that's being created.
+ */
+static void test_race_change_create_close(int fd)
+{
+	pthread_t thread_change, thread_create_close;
+	struct change_handle_thread_data data = {};
+	int num_handles, ret;
+
+	set_up_context(&data, fd);
+
+	/* Start both threads simultaneously */
+	igt_assert_eq(pthread_create(&thread_change, NULL, change_handle_thread, &data), 0);
+	igt_assert_eq(pthread_create(&thread_create_close, NULL, close_recreate_thread, &data), 0);
+
+	/* Let them race */
+	sleep(RACE_DURATION_SEC);
+
+	__atomic_store_n(&data.running, false, __ATOMIC_RELEASE);
+	pthread_join(thread_change, NULL);
+	pthread_join(thread_create_close, NULL);
+
+	pthread_barrier_destroy(&data.barrier);
+
+	igt_assert_eq(data.unexpected_errno, 0);
+
+	/* Depending on where create / close ended up, there can be 1 or 2 handles open */
+	num_handles = 0;
+	for (int i = 0; i < 4; i++) {
+		ret = __ctx_free(fd, data.handles[i]);
+
+		if (ret == 0)
+			num_handles++;
+		else
+			igt_assert_eq(ret, -EINVAL);
+	}
+
+	igt_assert(num_handles >= 1 && num_handles <= 2);
+}
+
+int igt_main()
+{
+	int fd = -1;
+
+	igt_fixture() {
+		if (geteuid() == 0)
+			fd = drm_open_driver(DRIVER_AMDGPU);
+		else
+			fd = drm_open_driver_render(DRIVER_AMDGPU);
+	}
+
+	igt_describe("Invalid priority");
+	igt_subtest("invalid-priority")
+		invalid_priority(fd);
+
+	igt_describe("Invalid source");
+	igt_subtest("invalid-source")
+		invalid_source(fd);
+
+	igt_describe("Invalid destination");
+	igt_subtest("invalid-destination")
+		invalid_destination(fd);
+
+	igt_describe("No source");
+	igt_subtest("no-source")
+		no_source(fd);
+
+	igt_describe("Destination taken");
+	igt_subtest("destination-taken")
+		destination_taken(fd);
+
+	igt_describe("Same destination");
+	igt_subtest("same-destination")
+		same_destination(fd);
+
+	igt_describe("Good rename");
+	igt_subtest("good-rename")
+		good_rename(fd);
+
+	igt_describe("Renamed id cannot be reused");
+	igt_subtest("rename-not-reused")
+		rename_not_reused(fd);
+
+	igt_describe("Race: Changing handle vs. Changing handle");
+	igt_subtest("race-change-change")
+		test_race_change_change(fd);
+
+	igt_describe("Race: Changing handle vs. Create / Close");
+	igt_subtest("race-change-create-close")
+		test_race_change_create_close(fd);
+
+	igt_fixture() {
+		drm_close_driver(fd);
+	}
+}
diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
index 4c4ad9d0bd6d..b3ef01ecd0ed 100644
--- a/tests/amdgpu/meson.build
+++ b/tests/amdgpu/meson.build
@@ -13,6 +13,7 @@ if libdrm_amdgpu.found()
 			  'amd_cross_gpu_sync',
 			  'amd_cp_dma_misc',
 			  'amd_cs_nop',
+			  'amd_ctx_rename',
 			  'amd_cursor_overlay',
 			  'amd_deadlock',
 			  'amd_dmabuf_unload',
-- 
2.56.0

