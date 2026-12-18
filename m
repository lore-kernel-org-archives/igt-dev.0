Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6B9606A333
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jKVtVA3Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 541D510E626;
	Fri, 18 Dec 2026 21:05:23 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3513410E7E5
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 21:02:12 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94960131b4eso504521685a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 13:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797627731; x=1798232531;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cqxsskUAdReGgU2JzpOU/SaF1oWZzJ30+4fuoHFAIac=;
 b=jKVtVA3ZGBfFhPSFoN+/TBbAAfrz98DwEJJBIzDTcfZlm6U875Gz1m+QmCiJyt+6oL
 hLQACP5/al9AKdqq805MtSMHhls8YCfSddHaeX4kpHG3tF1jSq8fCYRdyV09ZKAjjYP/
 RBLScrSQp62JN/re0TGKDKZgEGz8o4W7hVhbrlxUFbyoVgkZSsdU83ZFpy1I0+aVBXz7
 ZIpkrmlpTQZSOwZDlJNel6UmJKKkgReFiiiR3lSHkaMplr8Voo39eUrSiNeV4hlCdiQH
 6ttxykkZ6gPRUVLK61gVIOUhiIAiOEVZQOgLhgn7xNkUkwac7lmYH3bp9w+pzjAbD5Hs
 pZMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797627731; x=1798232531;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cqxsskUAdReGgU2JzpOU/SaF1oWZzJ30+4fuoHFAIac=;
 b=MO3Z0DM4RblbX0RNr4prEu4Q4Xe2ohACcugvnxI2JU2PfrZp6xSxR7vMqpD6maVSbl
 hvSI6Nl3MrNpG4Tc9J5pW5QV0rQJlMO7oka3T42895ib0xs3ZfAORom3un/HV1I9d4i2
 wTDKoSWNmk5612G7vWmi4WbNbweB513CZFPwFZA8PAQ0fP7/j0yTkORZngoXm7T9AlZA
 3u9/W10MJxegZpGjeUaPr2fXTj5ZuNErYRF+Hax2rH+Mg3X8ZELEk2mhjYRA/Qfz0kXY
 Kb6mGRNE4xdNkCGgcJ6FYrh2/PZ518vhNJwiU5EIho6eyFQGjtAgJt0GxXObLiaThYOs
 5HaQ==
X-Gm-Message-State: AB4q+uHpp0J6aygBFBf4Xa9mH1+2fSHLcudRRg75WHUtIgyBJVfXRUH0
 GD60qC1HOd22gjaR3w7hgoLOFCb9EOqTGuYPA6MwMjdvla7r4bDzcu3hpMVWt3vSnZK28k1/hXS
 DSM3n5w0N4MjHUdkB6eTB83NN3qw8RydAmX5GLwPeIURBSvplZodtdmGwf15nZR46VJJPaZWH9U
 7e2X1OJXOoSijEI5fFqvJ3CkIV8ccmaSR10y9+PWZlOEHQpky//OUcGXl2jO7JEhM7JAM=
X-Received: from qkh52.prod.google.com ([2002:a05:620a:9574:b0:93f:18ba:bf7a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:a495:b0:949:7acd:3c37 with SMTP id
 af79cd13be357-94f13462773mr984637485a.66.1797627730798; 
 Fri, 18 Dec 2026 13:02:10 -0800 (PST)
Date: Fri, 18 Dec 2026 16:01:47 -0500
In-Reply-To: <20261218210207.1287859-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218210207.1287859-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218210207.1287859-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/4] tests/intel/kms_pipe_stress: Fix worker lifecycle
 and thread safety
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Jani Nikula <jani.nikula@intel.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Sowmiya S <sowmiya.s@intel.com>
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

Use atomic_bool stop flags initialized before pthread_create() to close
the CPU worker stop race, block SIGALRM around pthread_create() so IGT
CRC timeouts always target the main thread, scale CPU stress buffers
against total RAM and 32-bit VA limits, and free all allocated buffers
on partial startup failures.

Run Intel GPGPU stress workers via igt_fork() (started before CPU
pthreads) with per-process drm_reopen_driver(), per-worker PRNG seeds,
and an exit handler to reap workers on fatal signals instead of pthreads
sharing intel_allocator and gpu_fill_lock, so mid-subtest assertions
cleanly reap GPU workers before exit_subtest() reinitializes allocator
state. Remove unused gpu_thread_pause_ack and make finish_test()
idempotent from the exit fixture.

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Sowmiya S <sowmiya.s@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_pipe_stress.c | 300 ++++++++++++++++------------------
 1 file changed, 143 insertions(+), 157 deletions(-)

diff --git a/tests/intel/kms_pipe_stress.c b/tests/intel/kms_pipe_stress.c
index fbf9761a4..57961f7f9 100644
--- a/tests/intel/kms_pipe_stress.c
+++ b/tests/intel/kms_pipe_stress.c
@@ -10,13 +10,14 @@
 #include "sw_sync.h"
 #include <errno.h>
 #include <pthread.h>
+#include <signal.h>
+#include <stdatomic.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <string.h>
+#include <sys/mman.h>
 #include <time.h>
 #include <poll.h>
-#include <pthread.h>
-#include <semaphore.h>
 #include "i915/gem.h"
 #include "xe/xe_query.h"
 /**
@@ -116,31 +117,6 @@ struct thread_context {
 	void *buf2;
 };
 
-struct rect {
-	int x;
-	int y;
-	int w;
-	int h;
-};
-
-struct gpu_context {
-	struct data *data;
-	int pipe;
-	int color;
-	int num_rectangles;
-	struct intel_buf *buf;
-	struct igt_fb *fb_ptr;
-	struct rect blt_rect;
-	struct intel_batchbuffer *batch;
-};
-
-enum {
-	RUNNING,
-	STOPPED,
-	PAUSED,
-	LAST_STATE = PAUSED
-} thread_state;
-
 struct data {
 	int drm_fd;
 	igt_display_t display;
@@ -148,27 +124,24 @@ struct data {
 	uint32_t format;
 	uint64_t modifier;
 	uint32_t devid;
-	struct buf_ops *bops;
 	bool has_mode[IGT_MAX_PIPES];
 	bool mode_applied[IGT_MAX_PIPES];
 	struct igt_fb fb[IGT_MAX_PIPES * MAX_PLANES];
 	struct igt_fb cursor_fb[IGT_MAX_PIPES];
 	pthread_t cpu_thread[MAX_CORES];
-	pthread_t gpu_thread[IGT_MAX_PIPES];
-	bool cpu_thread_stop[MAX_CORES];
-	int gpu_thread_state[IGT_MAX_PIPES];
-	sem_t gpu_thread_pause_ack[IGT_MAX_PIPES];
+	atomic_bool cpu_thread_stop[MAX_CORES];
+	int cpu_threads_running;
+	size_t cpu_buf_size;
+	atomic_bool *gpu_stop;
+	bool gpu_workers_started;
 	struct thread_context cpu_context[MAX_CORES];
-	struct gpu_context gpu_context[IGT_MAX_PIPES];
-	pthread_mutex_t gpu_fill_lock;
 	drmModeModeInfo highest_mode[IGT_MAX_PIPES];
 	igt_output_t *assigned_output[IGT_MAX_PIPES];
 	int number_of_cores;
 	igt_pipe_crc_t *pipe_crc[IGT_MAX_PIPES];
 };
 
-static void stop_gpu_threads(struct data *data);
-static void start_gpu_threads(struct data *data);
+static void finish_test(struct data *data);
 
 struct base_crc {
 	bool set;
@@ -186,14 +159,12 @@ static void *cpu_load(void *d)
 	buf1 = context->buf1;
 	buf2 = context->buf2;
 
-	data->cpu_thread_stop[context->id] = false;
-
 	igt_info("CPU thread cpu id %d start\n", context->id);
 
 	/* Just to make CPU busy... */
-	while (!data->cpu_thread_stop[context->id]) {
-		memcpy(buf1, buf2, BUF_SIZE);
-		memcpy(buf2, buf1, BUF_SIZE);
+	while (!atomic_load(&data->cpu_thread_stop[context->id])) {
+		memcpy(buf1, buf2, data->cpu_buf_size);
+		memcpy(buf2, buf1, data->cpu_buf_size);
 	}
 
 	igt_info("CPU thread cpu id %d stop\n", context->id);
@@ -202,7 +173,7 @@ static void *cpu_load(void *d)
 }
 
 static struct intel_buf *
-create_buf(struct data *data, int width, int height, uint32_t region)
+create_buf(struct buf_ops *bops, int width, int height, uint32_t region)
 {
 	struct intel_buf *buf;
 
@@ -213,105 +184,75 @@ create_buf(struct data *data, int width, int height, uint32_t region)
 	 * Legacy code uses 32 bpp after buffer creation.
 	 * Let's do the same due to keep shader intact.
 	 */
-	intel_buf_init_in_region(data->bops, buf,
-				 width/4, height, 32, 0,
+	intel_buf_init_in_region(bops, buf,
+				 width / 4, height, 32, 0,
 				 I915_TILING_NONE, 0, region);
 
 	return buf;
 }
 
-static void fill_gpu(struct gpu_context *context,
-		     unsigned int x, unsigned int y,
-		     unsigned int width, unsigned int height,
-		     uint8_t color)
+static uint32_t rand_max(uint32_t *state, uint32_t max)
 {
-	struct data *data = context->data;
-	igt_fillfunc_t fill_fn = NULL;
-
-	pthread_mutex_lock(&data->gpu_fill_lock);
-
-	fill_fn = igt_get_gpgpu_fillfunc(data->devid);
-
-	igt_assert(fill_fn);
-	igt_assert(context->buf);
-
-	fill_fn(data->drm_fd, context->buf, x, y, width, height, color);
-
-	pthread_mutex_unlock(&data->gpu_fill_lock);
+	return max ? hars_petruska_f54_1_random(state) % max : 0;
 }
 
-static void *gpu_load(void *ptr)
+static void run_gpu_worker(struct data *data, int pipe)
 {
-	struct gpu_context *context = (struct gpu_context *)ptr;
-	struct data *data = context->data;
-	int pipe = context->pipe;
-	int rect_divisor;
-	int rect_width;
-	int rect_height;
-	int frame_width;
-	int frame_height;
-	drmModeModeInfo *mode;
-	int frame = 0;
-	int rect = 0, total_rects = 0;
-	int pixels = 0;
+	int drm_fd;
+	struct buf_ops *bops;
+	struct intel_buf *buf;
+	igt_fillfunc_t fill_fn;
+	drmModeModeInfo *mode = &data->highest_mode[pipe];
+	int frame_width = mode->hdisplay;
+	int frame_height = mode->vdisplay;
+	uint32_t seed = pipe + 1;
+	uint8_t color = 0;
+	int frame = 0, total_rects = 0;
+	uint64_t pixels = 0;
 	uint32_t region;
 
-	if (!data->has_mode[pipe])
-		return NULL;
-	mode = &data->highest_mode[pipe];
-
-	frame_width = mode->hdisplay;
-	frame_height = mode->vdisplay;
+	intel_allocator_init();
+	drm_fd = drm_reopen_driver(data->drm_fd);
+	bops = buf_ops_create(drm_fd);
+	fill_fn = igt_get_gpgpu_fillfunc(data->devid);
+	igt_assert(fill_fn);
 
-	igt_info("GPU thread pipe %d start\n", pipe);
+	igt_info("GPU worker pipe %d start\n", pipe);
 
-	if (is_i915_device(data->drm_fd))
+	if (is_i915_device(drm_fd))
 		region = INTEL_MEMORY_REGION_ID(I915_SYSTEM_MEMORY, 0);
 	else
-		region = vram_if_possible(data->drm_fd, 0);
+		region = vram_if_possible(drm_fd, 0);
 
-	context->buf = create_buf(data, mode->hdisplay, mode->vdisplay, region);
+	buf = create_buf(bops, frame_width, frame_height, region);
 
-	while (data->gpu_thread_state[pipe] != STOPPED) {
+	while (!atomic_load(data->gpu_stop)) {
+		int rect;
 
-		rect = 0;
-		while (rect < context->num_rectangles) {
-			/* divide at least by 2 and up to 8 */
-			int x_rand, y_rand;
-
-			rect_divisor = 1 << (hars_petruska_f54_1_random_unsafe_max(3) + 1);
-
-			rect_width = frame_width / rect_divisor;
-			rect_height = frame_height / rect_divisor;
-
-			x_rand = hars_petruska_f54_1_random_unsafe_max(frame_width - rect_width);
-			y_rand = hars_petruska_f54_1_random_unsafe_max(frame_height/2 - rect_height);
-
-			context->blt_rect.x = x_rand;
-			context->blt_rect.y = y_rand;
+		for (rect = 0; rect < N_BLITS_PER_FRAME; rect++) {
+			int rect_divisor = 1 << (rand_max(&seed, 3) + 1);
+			int rect_width = frame_width / rect_divisor;
+			int rect_height = frame_height / rect_divisor;
+			int x_rand = rand_max(&seed, frame_width - rect_width);
+			int y_rand = rand_max(&seed, frame_height / 2 - rect_height);
 
 			/* Fill randomly sized and positioned rectangles */
-			fill_gpu(context, context->blt_rect.x, context->blt_rect.y,
-				 context->blt_rect.x + rect_width,
-				 context->blt_rect.y + rect_height,
-				 context->color);
-
-			context->color += 4;
-
-			++rect;
-
-			pixels += rect_width * rect_height;
+			fill_fn(drm_fd, buf, x_rand, y_rand,
+				x_rand + rect_width, y_rand + rect_height, color);
+			color += 4;
+			pixels += (uint64_t)rect_width * rect_height;
 		}
 		++frame;
 		total_rects += rect;
 	}
 
-	intel_buf_close(data->bops, context->buf);
+	intel_buf_close(bops, buf);
+	free(buf);
+	buf_ops_destroy(bops);
+	drm_close_driver(drm_fd);
 
-	igt_info("GPU thread pipe %d stop. Frames rendered: %d Rectangles: %d Pixels filled: %d\n",
+	igt_info("GPU worker pipe %d stop. Frames: %d Rects: %d Pixels: %" PRIu64 "\n",
 		 pipe, frame, total_rects, pixels);
-
-	return NULL;
 }
 
 static void cursor_plane_set_fb(igt_plane_t *plane, struct igt_fb *fb,
@@ -578,65 +519,103 @@ static void stress(struct data *data)
 	} while ((need_continue || iterations < MIN_ITERATIONS));
 }
 
+static void gpu_workers_exit_handler(int sig)
+{
+	igt_kill_children(SIGKILL);
+}
+
 static void start_gpu_threads(struct data *data)
 {
+	void *map;
 	int i;
 
-	data->bops = buf_ops_create(data->drm_fd);
-
-	pthread_mutex_init(&data->gpu_fill_lock, NULL);
+	map = mmap(NULL, sizeof(*data->gpu_stop),
+		   PROT_READ | PROT_WRITE,
+		   MAP_SHARED | MAP_ANONYMOUS, -1, 0);
+	igt_assert(map != MAP_FAILED);
+	data->gpu_stop = map;
+	atomic_store(data->gpu_stop, false);
 
 	for (i = 0; i < IGT_MAX_PIPES; i++) {
 		if (!data->has_mode[i])
 			continue;
-		data->gpu_context[i].data = data;
-		data->gpu_context[i].pipe = i;
-		data->gpu_context[i].fb_ptr = NULL;
-		data->gpu_context[i].blt_rect.x = 0;
-		data->gpu_context[i].blt_rect.y = 0;
-		data->gpu_context[i].blt_rect.w = 0;
-		data->gpu_context[i].blt_rect.h = 0;
-		data->gpu_context[i].num_rectangles = N_BLITS_PER_FRAME;
-		data->gpu_thread_state[i] = RUNNING;
-		data->gpu_context[i].buf = NULL;
-		igt_info("Starting GPU thread %d\n", i);
-
-		pthread_create(&data->gpu_thread[i], NULL, gpu_load,
-			       (void *)&data->gpu_context[i]);
-
-		igt_info("GPU thread %d started\n", i);
+
+		igt_info("Starting GPU worker %d\n", i);
+		data->gpu_workers_started = true;
+		igt_fork(child, 1)
+			run_gpu_worker(data, i);
+		igt_install_exit_handler(gpu_workers_exit_handler);
 	}
 }
 
 static void stop_gpu_threads(struct data *data)
 {
-	int i;
+	if (data->gpu_stop)
+		atomic_store(data->gpu_stop, true);
 
-	for (i = 0; i < IGT_MAX_PIPES; i++) {
-		if (!data->has_mode[i])
-			continue;
-		igt_info("Stopping GPU thread %d\n", i);
-		data->gpu_thread_state[i] = STOPPED;
-		pthread_join(data->gpu_thread[i], NULL);
-		igt_info("Stopped GPU thread %d\n", i);
-		data->gpu_context[i].fb_ptr = NULL;\
-		data->gpu_context[i].buf = NULL;
+	if (data->gpu_workers_started) {
+		igt_waitchildren();
+		data->gpu_workers_started = false;
 	}
 
-	buf_ops_destroy(data->bops);
+	if (data->gpu_stop) {
+		munmap(data->gpu_stop, sizeof(*data->gpu_stop));
+		data->gpu_stop = NULL;
+	}
+}
+
+static size_t compute_cpu_buf_size(int n_cores)
+{
+	const uint64_t min_buf = 1024ULL * 1024ULL;
+	uint64_t total_limit = igt_get_total_ram_mb() * 512ULL * 1024ULL;
+	uint64_t per_buf;
+
+	if (n_cores <= 0)
+		return BUF_SIZE;
+
+	if (!total_limit)
+		return (size_t)min_buf;
+
+	if (sizeof(void *) == 4) {
+		uint64_t va_limit = 512ULL * 1024ULL * 1024ULL;
+
+		if (total_limit > va_limit)
+			total_limit = va_limit;
+	}
+
+	per_buf = total_limit / (2ULL * n_cores);
+	if (per_buf > BUF_SIZE)
+		per_buf = BUF_SIZE;
+	if (per_buf < min_buf)
+		per_buf = min_buf;
+
+	return (size_t)per_buf;
 }
 
 static void start_cpu_threads(struct data *data)
 {
+	sigset_t set, oldset;
 	int i;
 
+	sigemptyset(&set);
+	sigaddset(&set, SIGALRM);
+
 	for (i = 0; i < data->number_of_cores; i++) {
-		data->cpu_context[i].buf1 = malloc(BUF_SIZE);
-		data->cpu_context[i].buf2 = malloc(BUF_SIZE);
+		int ret;
+
+		data->cpu_context[i].buf1 = malloc(data->cpu_buf_size);
+		data->cpu_context[i].buf2 = malloc(data->cpu_buf_size);
+		igt_assert(data->cpu_context[i].buf1 && data->cpu_context[i].buf2);
 		data->cpu_context[i].id = i;
 		data->cpu_context[i].data = data;
-		pthread_create(&data->cpu_thread[i], NULL, cpu_load,
-			       (void *)&data->cpu_context[i]);
+		atomic_store(&data->cpu_thread_stop[i], false);
+
+		pthread_sigmask(SIG_BLOCK, &set, &oldset);
+		ret = pthread_create(&data->cpu_thread[i], NULL, cpu_load,
+				     (void *)&data->cpu_context[i]);
+		pthread_sigmask(SIG_SETMASK, &oldset, NULL);
+		igt_assert_eq(ret, 0);
+		data->cpu_threads_running = i + 1;
 	}
 }
 
@@ -644,11 +623,17 @@ static void stop_cpu_threads(struct data *data)
 {
 	int i;
 
-	for (i = 0; i < data->number_of_cores; i++) {
-		data->cpu_thread_stop[i] = true;
+	for (i = 0; i < data->cpu_threads_running; i++) {
+		atomic_store(&data->cpu_thread_stop[i], true);
 		pthread_join(data->cpu_thread[i], NULL);
+	}
+	data->cpu_threads_running = 0;
+
+	for (i = 0; i < MAX_CORES; i++) {
 		free(data->cpu_context[i].buf1);
 		free(data->cpu_context[i].buf2);
+		data->cpu_context[i].buf1 = NULL;
+		data->cpu_context[i].buf2 = NULL;
 	}
 }
 
@@ -745,6 +730,7 @@ static void prepare_test(struct data *data)
 	int i, j, n_pairs;
 	int num_cpus = (int) sysconf(_SC_NPROCESSORS_ONLN);
 
+	finish_test(data);
 	data->number_of_cores = min(num_cpus, MAX_CORES);
 
 	for (i = 0; i < IGT_MAX_PIPES; i++) {
@@ -756,7 +742,6 @@ static void prepare_test(struct data *data)
 		data->mode_applied[i] = false;
 		data->assigned_output[i] = NULL;
 		data->pipe_crc[i] = NULL;
-		sem_init(&data->gpu_thread_pause_ack[i], 0, 0);
 	}
 
 	n_pairs = igt_assign_crtcs_for_outputs(display, outputs, crtcs,
@@ -795,18 +780,21 @@ static void prepare_test(struct data *data)
 	}
 
 	create_framebuffers(data);
-	start_cpu_threads(data);
+	data->cpu_buf_size = compute_cpu_buf_size(data->number_of_cores);
 
+	/* Fork GPU workers before spawning CPU pthreads. */
 	if (intel_gen(intel_get_drm_devid(data->drm_fd)) > 9)
 		start_gpu_threads(data);
+
+	start_cpu_threads(data);
 }
 
 static void finish_test(struct data *data)
 {
 	int i;
 
-	if (intel_gen(intel_get_drm_devid(data->drm_fd)) > 9)
-		stop_gpu_threads(data);
+	stop_cpu_threads(data);
+	stop_gpu_threads(data);
 
 	/*
 	 * As we change tiling/format we need a new FB
@@ -823,15 +811,12 @@ static void finish_test(struct data *data)
 			data->pipe_crc[i] = NULL;
 		}
 	}
-
-	stop_cpu_threads(data);
 }
 
 struct data data = {
 	.format = DRM_FORMAT_XRGB8888,
 	.modifier = DRM_FORMAT_MOD_LINEAR,
 	.devid = 0,
-	.bops = NULL
 };
 
 
@@ -875,6 +860,7 @@ int igt_main() {
 	}
 
 	igt_fixture() {
+		finish_test(&data);
 		igt_display_fini(&data.display);
 		drm_close_driver(data.drm_fd);
 	}
-- 
2.98.0.rc1.299.g237ac43ce3-goog

