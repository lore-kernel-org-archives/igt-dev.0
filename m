Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B04E606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 19:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z5pJEDfY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0080D10F252;
	Tue, 29 Dec 2026 19:51:06 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBB6D10E88F
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 19:48:51 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-56077555d31so73457391cf.0
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 11:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798573731; x=1799178531;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oIxqwWb3VGyNnxLY9W7RfwCeyRCWWuEHhJVw2FVCNWQ=;
 b=Z5pJEDfYuRQTeKJUrX/CszH9lm4muNtNu9w1x8TF95G8Lf1qc0PLqyll+wJMNz5rnv
 3pXPopXKdwF++dMYKSrwi54MDoREiwAGeHTZNFv+lAEmqwEQKxvXgQVOE4hMKc5afIx7
 E0oCWlIpS6uOHfgr1R1gI9/qN3ZaJOX4NrP0hqwrauE3H3h2hC2AhQqcp9oYpSAGJ6sW
 YR5Kna7PlZ/suYcschAdH54d9/LtI/5UupjNPC/gAOiUmdQMGS+WTDIzMQzwkhgAzfxx
 WRTBCez7OHIbvVMpnpGQDZh8LBi56UKm7XLjMWHvTQluys95zcMUxHKn/hYURMFhKF07
 lzig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573731; x=1799178531;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oIxqwWb3VGyNnxLY9W7RfwCeyRCWWuEHhJVw2FVCNWQ=;
 b=Bcb0pQS4cGFB6s/KGrKOcklM/b+a1mGs9uxpAEuI+iKzmNysceIxQDYClvT5KzPJDu
 5uWJBquU8tN+xFnZ5g8RTTlUk+dXNBPe+ZlOy1P0QYmyQjXQKfl9T7md13eSLiXbZRrz
 l9nWpHuidDuL+bALuZreia8qcl2998A8KNJ0Rs2lcYpK8oe8GBDhREo8F5zvZhQ7k3cC
 YBQjdb3nHs8hA3jUMdh0tMl22Q6iGBFjjnVvPsFAMPq/5vp0dfE2DCj8EemhbCDBY9r7
 xS6hR/j/lRblYAaUIaFE4gqVeMXfosdWcbaHiUaQC89KKVOxz2AAqZ2BuGqdqz1ZxDr0
 G9gw==
X-Gm-Message-State: AB4q+uEi9fJ2XtaCwqeMESW35qvUW/MG5IMP2SACwlnJXXOyBLq6JQlD
 3AuTvHSZnWgG0wyXfKi3xTCaqc+ji53v08UJINd2l18/3utbROVWb2Hl0qNb4OS03SCYRMZGEaG
 SLGUKvI3kKsBeu6Po1gzD54FLCCcf7v0Q0vAsHAFInSyDda1AJQ6A4qFxUUSRJ3glFz16Ber5ZH
 0CEF04ztLVkvU8ZqWnSyFh9TV/KScmISU790DOlGgOR0hUxsXSDwiLWDsAJ8qQSNvIsqM=
X-Received: from qtxq8.prod.google.com ([2002:a05:622a:4c8:b0:560:45e4:adf3])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5d0e:0:b0:560:29bc:7c20 with SMTP id
 d75a77b69052e-5608f48e2a3mr417643061cf.47.1798573730375; 
 Tue, 29 Dec 2026 11:48:50 -0800 (PST)
Date: Tue, 29 Dec 2026 14:48:49 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229194849.1313095-1-markyacoub@google.com>
Subject: [PATCH i-g-t v3] benchmarks/kms_throughput: Add KMS atomic flip
 throughput benchmark
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, 
 "=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?=" <ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a KMS benchmark that measures how fast a driver takes atomic plane
flips at the most demanding mode of the first valid CRTC/output pair.
It enables as many non-cursor planes as a TEST_ONLY commit accepts
together, flips them between two linear ARGB8888 (or XRGB8888)
framebuffer sets and prints a per-commit latency histogram in ms along
with a summary line. Command-line options (-n/--num-fbs, -w/--width,
-H/--height, -i/--iterations) override the plane count, framebuffer
size and flip count.

Tested on Intel (xe, eDP 2880x1800@120, default and CLI options), and
earlier revisions on MediaTek (mediatek-drm) and Qualcomm (msm, clean
skip when atomic commit rejects linear plane setup).

Example output on Intel xe (eDP-1, 2880x1800@120, 5 planes):

  Using output eDP-1 on crtc A with 6 planes
  Chosen mode:
    2880x1800: 120 787968 2880 2928 2960 3040 1800 2146 2154 2160 0x48 0xa
  Using 5 planes
  Histogram buckets with 1 or more entries:
  4 ms: 3
  5 ms: 66
  6 ms: 84
  7 ms: 101
  8 ms: 554
  9 ms: 56
  10 ms: 62
  11 ms: 73
  12 ms: 1
  Total: 1000 flips in 8.339 s (119.92 flips/s, min 4.75 ms, avg 8.34 ms, m=
ax 12.50 ms)
  SUCCESS (9.970s)

Based on an Android benchmark by Sean Callanan <spyffe@google.com> and
Alfredo Salido <salidoa@google.com>.

v2: Rebase onto latest master, Cc upstream maintainers, warn if teardown
also fails on flip error, and include the output name in the no-modes
skip message.
v3: Switch from environment variables to igt_simple_main_args() CLI
options (with usage error on invalid values and an --iterations option),
add a histogram summary line, restore zpos from an exit handler if
interrupted, rename make_display() to setup_display(), drop the
redundant "Success" print, and add tested drivers and example output to
the commit message (Swati Sharma).

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
---
 benchmarks/kms_throughput.c | 452 ++++++++++++++++++++++++++++++++++++
 benchmarks/meson.build      |   1 +
 2 files changed, 453 insertions(+)
 create mode 100644 benchmarks/kms_throughput.c

diff --git a/benchmarks/kms_throughput.c b/benchmarks/kms_throughput.c
new file mode 100644
index 000000000..b1ecc6ab8
--- /dev/null
+++ b/benchmarks/kms_throughput.c
@@ -0,0 +1,452 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright =C2=A9 2019 Google LLC
+ */
+
+/** @file kms_throughput.c
+ *
+ * Benchmark for atomic KMS plane flip throughput at peak connector mode.
+ *
+ * Uses the first valid CRTC/output pair and its mode with the highest
+ * hdisplay * vdisplay * vrefresh. Enables as many non-cursor planes as an
+ * atomic TEST_ONLY commit accepts together, flips them between two
+ * framebuffer sets and prints a per-commit latency histogram in ms.
+ *
+ * Optional command-line options (positive integers):
+ * - -n, --num-fbs=3DN: number of planes to use, at most 32. Skips if fewe=
r
+ *   can be enabled.
+ * - -w, --width=3DW, -H, --height=3DH: framebuffer size, mode size by def=
ault.
+ *   Skips if outside the device's framebuffer size limits. A plane that
+ *   rejects this size falls back to the mode size.
+ * - -i, --iterations=3DN: number of flips to run (default 1000).
+ */
+
+#include <errno.h>
+#include <getopt.h>
+#include <limits.h>
+
+#include "igt.h"
+
+#define MAX_NUM_FBS 32
+#define NUM_FB_SETS 2
+#define DEFAULT_ITERATIONS 1000
+#define HISTOGRAM_BUCKETS 100
+
+struct opts {
+	int num_fbs;
+	int width;
+	int height;
+	int iterations;
+};
+
+static struct opts opts =3D {
+	.iterations =3D DEFAULT_ITERATIONS,
+};
+
+struct bench {
+	int count;
+	igt_plane_t *planes[MAX_NUM_FBS];
+	struct igt_fb fbs[NUM_FB_SETS][MAX_NUM_FBS];
+	/* The kernel keeps zpos after we exit, so put back what we changed. */
+	bool zpos_changed[MAX_NUM_FBS];
+	uint64_t orig_zpos[MAX_NUM_FBS];
+};
+
+/* Set while our zpos values may be in the kernel, for the exit handler. *=
/
+static struct bench *active_bench;
+
+struct histogram {
+	struct timespec last_commit;
+	size_t buckets[HISTOGRAM_BUCKETS];
+	size_t count;
+	double total_ms;
+	double min_ms;
+	double max_ms;
+};
+
+static int parse_opt(const char *name, int max, int *out)
+{
+	char *end;
+	long val;
+
+	errno =3D 0;
+	val =3D strtol(optarg, &end, 10);
+	if (end =3D=3D optarg || *end || errno || val < 1 || val > max) {
+		igt_warn("Invalid --%s=3D%s (expected 1..%d)\n",
+			 name, optarg, max);
+		return IGT_OPT_HANDLER_ERROR;
+	}
+
+	*out =3D val;
+	return IGT_OPT_HANDLER_SUCCESS;
+}
+
+static int opt_handler(int opt, int opt_index, void *data)
+{
+	struct opts *o =3D data;
+
+	switch (opt) {
+	case 'n':
+		return parse_opt("num-fbs", MAX_NUM_FBS, &o->num_fbs);
+	case 'w':
+		return parse_opt("width", INT_MAX, &o->width);
+	case 'H':
+		return parse_opt("height", INT_MAX, &o->height);
+	case 'i':
+		return parse_opt("iterations", INT_MAX, &o->iterations);
+	}
+
+	return IGT_OPT_HANDLER_ERROR;
+}
+
+static const struct option long_opts[] =3D {
+	{ "num-fbs", required_argument, NULL, 'n' },
+	{ "width", required_argument, NULL, 'w' },
+	{ "height", required_argument, NULL, 'H' },
+	{ "iterations", required_argument, NULL, 'i' },
+	{}
+};
+
+static const char *help_str =3D
+	"  -n, --num-fbs=3DN\tNumber of planes to use (1..32)\n"
+	"  -w, --width=3DW\t\tFramebuffer width (default: mode width)\n"
+	"  -H, --height=3DH\tFramebuffer height (default: mode height)\n"
+	"  -i, --iterations=3DN\tNumber of flips (default: 1000)\n";
+
+static void setup_display(igt_display_t *display)
+{
+	display->drm_fd =3D drm_open_driver_master(DRIVER_ANY);
+	kmstest_set_vt_graphics_mode();
+	igt_display_require(display, display->drm_fd);
+	igt_require(display->is_atomic);
+}
+
+static void pick_output(igt_display_t *display,
+			igt_crtc_t **crtc, igt_output_t **output)
+{
+	/* We are happy with the first valid CRTC/output pair. */
+	for_each_crtc_with_valid_output(display, *crtc, *output) {
+		igt_info("Using output %s on crtc %s with %d planes\n",
+			 igt_output_name(*output), igt_crtc_name(*crtc),
+			 (*crtc)->n_planes);
+		igt_display_reset(display);
+		igt_output_set_crtc(*output, *crtc);
+		return;
+	}
+
+	igt_skip("No valid crtc/output pair\n");
+}
+
+static void histogram_update(struct histogram *h)
+{
+	struct timespec this_commit;
+	double elapsed_ms;
+	size_t bucket;
+
+	igt_assert_eq(igt_gettime(&this_commit), 0);
+	elapsed_ms =3D igt_time_elapsed(&h->last_commit, &this_commit) * 1000.0;
+	if (elapsed_ms < 0.0)
+		elapsed_ms =3D 0.0;
+	if (!h->count || elapsed_ms < h->min_ms)
+		h->min_ms =3D elapsed_ms;
+	if (!h->count || elapsed_ms > h->max_ms)
+		h->max_ms =3D elapsed_ms;
+	h->total_ms +=3D elapsed_ms;
+	h->count++;
+
+	/* The last bucket is a catch-all. */
+	bucket =3D elapsed_ms >=3D HISTOGRAM_BUCKETS ?
+		 HISTOGRAM_BUCKETS - 1 : (size_t)elapsed_ms;
+	h->buckets[bucket]++;
+	h->last_commit =3D this_commit;
+}
+
+static void histogram_print(const struct histogram *h)
+{
+	igt_info("Histogram buckets with 1 or more entries:\n");
+
+	for (int i =3D 0; i < HISTOGRAM_BUCKETS; ++i) {
+		if (!h->buckets[i])
+			continue;
+
+		igt_info("%d%s ms: %zu\n", i,
+			 i =3D=3D HISTOGRAM_BUCKETS - 1 ? "+" : "", h->buckets[i]);
+	}
+
+	if (h->count)
+		igt_info("Total: %zu flips in %.3f s (%.2f flips/s, min %.2f ms, avg %.2=
f ms, max %.2f ms)\n",
+			 h->count, h->total_ms / 1000.0,
+			 h->total_ms > 0.0 ?
+			 h->count * 1000.0 / h->total_ms : 0.0,
+			 h->min_ms, h->total_ms / h->count, h->max_ms);
+}
+
+/* Runs in signal context too: only plain ioctls, best effort. */
+static void restore_zpos_at_exit(int sig)
+{
+	if (!active_bench)
+		return;
+
+	for (int i =3D 0; i < active_bench->count; ++i) {
+		igt_plane_t *plane =3D active_bench->planes[i];
+
+		if (active_bench->zpos_changed[i])
+			drmModeObjectSetProperty(plane->crtc->display->drm_fd,
+						 plane->drm_plane->plane_id,
+						 DRM_MODE_OBJECT_PLANE,
+						 plane->props[IGT_PLANE_ZPOS],
+						 active_bench->orig_zpos[i]);
+	}
+}
+
+static void repeat_flip(igt_display_t *display, igt_output_t *output,
+			struct bench *b)
+{
+	struct histogram h =3D {};
+	int ret =3D 0, teardown_ret;
+
+	igt_assert_eq(igt_gettime(&h.last_commit), 0);
+
+	for (int iter =3D 0; iter < opts.iterations; ++iter) {
+		/* Set 0 is already on screen from the modeset. */
+		struct igt_fb *fbs =3D b->fbs[(iter + 1) % NUM_FB_SETS];
+
+		/* Same size fbs: only FB_ID changes, keep the loop lean. */
+		for (int i =3D 0; i < b->count; ++i)
+			igt_plane_set_prop_value(b->planes[i], IGT_PLANE_FB_ID,
+						 fbs[i].fb_id);
+
+		igt_debug("Iteration %d: start commit\n", iter);
+		/* On failure still run the teardown below, then fail. */
+		ret =3D igt_display_try_commit_atomic(display, 0, NULL);
+		if (ret)
+			break;
+		igt_debug("Iteration %d: end commit\n", iter);
+		histogram_update(&h);
+	}
+
+	histogram_print(&h);
+
+	for (int i =3D 0; i < b->count; ++i) {
+		igt_plane_set_fb(b->planes[i], NULL);
+		if (b->zpos_changed[i])
+			igt_plane_set_prop_value(b->planes[i], IGT_PLANE_ZPOS,
+						 b->orig_zpos[i]);
+	}
+	igt_output_set_crtc(output, NULL);
+	teardown_ret =3D igt_display_try_commit2(display, COMMIT_ATOMIC);
+
+	if (ret && teardown_ret)
+		igt_warn("Teardown commit failed: %d\n", teardown_ret);
+	if (!teardown_ret)
+		active_bench =3D NULL;
+	igt_assert_eq(ret, 0);
+	igt_assert_eq(teardown_ret, 0);
+}
+
+static uint64_t mode_complexity(const drmModeModeInfo *mode)
+{
+	return (uint64_t)mode->hdisplay * mode->vdisplay * mode->vrefresh;
+}
+
+static drmModeModeInfo *get_peak_mode(igt_output_t *output)
+{
+	drmModeModeInfo *mode, *peak =3D NULL;
+
+	/* igt_output_set_crtc() reprobes, the connector may be gone now. */
+	if (!output->config.connector)
+		return NULL;
+
+	for_each_connector_mode(output, mode) {
+		igt_debug("Mode %ux%u@%u\n",
+			  mode->hdisplay, mode->vdisplay, mode->vrefresh);
+		if (!peak || mode_complexity(mode) > mode_complexity(peak))
+			peak =3D mode;
+	}
+
+	return peak;
+}
+
+/* Returns true if @plane has a mutable zpos, with its range in @min, @max=
. */
+static bool get_mutable_zpos_range(int drm_fd, igt_plane_t *plane,
+				   uint64_t *min, uint64_t *max)
+{
+	drmModePropertyPtr prop;
+	bool ret =3D false;
+
+	if (!igt_plane_has_prop(plane, IGT_PLANE_ZPOS))
+		return false;
+
+	prop =3D drmModeGetProperty(drm_fd, plane->props[IGT_PLANE_ZPOS]);
+	igt_assert(prop);
+
+	if (!(prop->flags & DRM_MODE_PROP_IMMUTABLE) &&
+	    (prop->flags & DRM_MODE_PROP_RANGE) && prop->count_values >=3D 2) {
+		*min =3D prop->values[0];
+		*max =3D prop->values[1];
+		ret =3D true;
+	}
+	drmModeFreeProperty(prop);
+
+	return ret;
+}
+
+/* Prefer ARGB8888; XRGB8888 has the same bandwidth. 0 if neither. */
+static uint32_t plane_format(igt_plane_t *plane)
+{
+	if (igt_plane_has_format_mod(plane, DRM_FORMAT_ARGB8888,
+				     DRM_FORMAT_MOD_LINEAR))
+		return DRM_FORMAT_ARGB8888;
+	if (igt_plane_has_format_mod(plane, DRM_FORMAT_XRGB8888,
+				     DRM_FORMAT_MOD_LINEAR))
+		return DRM_FORMAT_XRGB8888;
+	return 0;
+}
+
+/*
+ * Attaches a new @width x @height fb to @plane and TEST_ONLY commits it w=
ith
+ * the planes accepted so far. On failure detaches and removes the fb agai=
n.
+ */
+static int try_plane(igt_display_t *display, igt_plane_t *plane,
+		     uint32_t format, int width, int height, struct igt_fb *fb)
+{
+	int ret;
+
+	igt_create_fb(display->drm_fd, width, height, format,
+		      DRM_FORMAT_MOD_LINEAR, fb);
+	igt_plane_set_fb(plane, fb);
+
+	ret =3D igt_display_try_commit_atomic(display,
+					    DRM_MODE_ATOMIC_TEST_ONLY |
+					    DRM_MODE_ATOMIC_ALLOW_MODESET,
+					    NULL);
+	if (ret) {
+		igt_plane_set_fb(plane, NULL);
+		igt_remove_fb(display->drm_fd, fb);
+	}
+
+	return ret;
+}
+
+static void setup_planes(struct bench *b, igt_display_t *display,
+			 igt_crtc_t *crtc, igt_output_t *output)
+{
+	int num_fbs =3D opts.num_fbs;
+	int width =3D opts.width;
+	int height =3D opts.height;
+	drmModeModeInfo *mode =3D get_peak_mode(output);
+	uint64_t next_zpos =3D 0;
+	igt_plane_t *plane;
+	drmModeRes *res;
+
+	igt_require_f(mode, "No modes on output %s\n", igt_output_name(output));
+	igt_output_override_mode(output, mode);
+	igt_info("Chosen mode:\n");
+	kmstest_dump_mode(mode);
+
+	if (!width)
+		width =3D mode->hdisplay;
+	if (!height)
+		height =3D mode->vdisplay;
+
+	res =3D drmModeGetResources(display->drm_fd);
+	igt_assert(res);
+	igt_require_f((uint32_t)width >=3D res->min_width &&
+		      (uint32_t)width <=3D res->max_width &&
+		      (uint32_t)height >=3D res->min_height &&
+		      (uint32_t)height <=3D res->max_height,
+		      "FB size %dx%d is outside %ux%u..%ux%u\n", width, height,
+		      res->min_width, res->min_height,
+		      res->max_width, res->max_height);
+	drmModeFreeResources(res);
+
+	for_each_plane_on_crtc(crtc, plane) {
+		uint32_t format =3D plane_format(plane);
+		uint64_t zpos =3D 0, min_zpos, max_zpos, orig_zpos =3D 0;
+		bool mutable_zpos;
+		int w =3D width, h =3D height;
+
+		if (b->count =3D=3D MAX_NUM_FBS || (num_fbs && b->count =3D=3D num_fbs))
+			break;
+		if (plane->type =3D=3D DRM_PLANE_TYPE_CURSOR || !format)
+			continue;
+
+		/* Stack the planes in the order they are added. */
+		mutable_zpos =3D get_mutable_zpos_range(display->drm_fd, plane,
+						      &min_zpos, &max_zpos);
+		if (mutable_zpos) {
+			zpos =3D next_zpos > min_zpos ? next_zpos : min_zpos;
+			if (zpos > max_zpos)
+				continue;
+			orig_zpos =3D igt_plane_get_prop(plane, IGT_PLANE_ZPOS);
+			igt_plane_set_prop_value(plane, IGT_PLANE_ZPOS, zpos);
+		}
+
+		if (try_plane(display, plane, format, w, h,
+			      &b->fbs[0][b->count])) {
+			w =3D mode->hdisplay;
+			h =3D mode->vdisplay;
+			if ((w =3D=3D width && h =3D=3D height) ||
+			    try_plane(display, plane, format, w, h,
+				      &b->fbs[0][b->count])) {
+				igt_info("Plane %d rejected, not using it\n",
+					 plane->index);
+				if (mutable_zpos)
+					igt_plane_clear_prop_changed(plane,
+								     IGT_PLANE_ZPOS);
+				continue;
+			}
+			igt_info("Plane %d rejected %dx%d, using %dx%d\n",
+				 plane->index, width, height, w, h);
+		}
+
+		/* Stack the next plane above this one, fixed zpos or not. */
+		if (!mutable_zpos && igt_plane_has_prop(plane, IGT_PLANE_ZPOS))
+			zpos =3D igt_plane_get_prop(plane, IGT_PLANE_ZPOS) + 1;
+		else if (mutable_zpos)
+			zpos++;
+		if (zpos > next_zpos)
+			next_zpos =3D zpos;
+		igt_create_fb(display->drm_fd, w, h, format,
+			      DRM_FORMAT_MOD_LINEAR, &b->fbs[1][b->count]);
+		b->zpos_changed[b->count] =3D mutable_zpos;
+		b->orig_zpos[b->count] =3D orig_zpos;
+		b->planes[b->count++] =3D plane;
+	}
+
+	igt_require_f(b->count > 0, "No usable plane\n");
+	if (num_fbs)
+		igt_require_f(b->count =3D=3D num_fbs,
+			      "Only %d of --num-fbs=3D%d planes usable\n",
+			      b->count, num_fbs);
+	igt_info("Using %d planes\n", b->count);
+
+	active_bench =3D b;
+	igt_install_exit_handler(restore_zpos_at_exit);
+
+	/* Do the modeset here so that the timed loop only flips. */
+	igt_display_commit2(display, COMMIT_ATOMIC);
+}
+
+int igt_simple_main_args("n:w:H:i:", long_opts, help_str, opt_handler, &op=
ts)
+{
+	igt_display_t display =3D {};
+	igt_crtc_t *crtc =3D NULL;
+	igt_output_t *output =3D NULL;
+	struct bench b =3D {};
+	int drm_fd;
+
+	setup_display(&display);
+	drm_fd =3D display.drm_fd;
+
+	pick_output(&display, &crtc, &output);
+	setup_planes(&b, &display, crtc, output);
+	repeat_flip(&display, output, &b);
+
+	for (int s =3D 0; s < NUM_FB_SETS; ++s)
+		for (int i =3D 0; i < b.count; ++i)
+			igt_remove_fb(drm_fd, &b.fbs[s][i]);
+
+	igt_display_fini(&display);
+	drm_close_driver(drm_fd);
+}
diff --git a/benchmarks/meson.build b/benchmarks/meson.build
index 080eeab11..a92a10d81 100644
--- a/benchmarks/meson.build
+++ b/benchmarks/meson.build
@@ -18,6 +18,7 @@ benchmark_progs =3D [
 	'intel_upload_blit_large_map',
 	'intel_upload_blit_small',
 	'kms_fb_stress',
+	'kms_throughput',
 	'kms_vblank',
 	'prime_lookup',
 	'vgem_mmap',
--=20
2.98.0.rc2.307.g244b56dba8-goog

