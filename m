Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EC2606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 20:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oy8EYbnq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AA1010EEBF;
	Mon, 21 Dec 2026 20:37:40 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58A8510EECF
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 20:36:32 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-953c4593a2dso10747985a.0
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 12:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797885391; x=1798490191;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=lJ9Zu9gM8lDj5Hiwsqb2oPn1pWeNHA17vpsuYJAkb80=;
 b=Oy8EYbnq0YM1UOb0R3Aw9izLh7xvyepF/OTx5DrV5MGjdkvDe7nobxh0l+vwZqrpuz
 dmT+ytZgoU9vVBctadG35V+Bmqu9DE6SyAqpYOHSdk/Xq5TXxoLAe5JDXpAbAp9LYJYJ
 8t0rw3ceqYZUdNv979+KXUl/EhkHZOjqZNUZWqfBGnlOeIGwlm0HAFfciMyc/plFWCt8
 y46YM9Mm/B2DVru36qv/v+xlrVqE7NLo20LM17Ia9tp2VtzwrlM5xT5ewBwpXAzJNcwk
 D44BDe5rr2To4A3JU9n9mtjA6VS7SUxXnNXP75y62dT/lR2Vel9JmeP31TE8oQ9UieQ5
 wjsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797885391; x=1798490191;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lJ9Zu9gM8lDj5Hiwsqb2oPn1pWeNHA17vpsuYJAkb80=;
 b=D6SvvL6/3sCSklz82PvR3ZEN84STjXflca2xJ7uW4cN1pw2fJWr5oQcVeD2Dxdp0ye
 3o+VOU3zCUiDzTNONB/gSyf+9ahcgF7My4mVuxIZMWUR28V+IupiiYy0IQKtBp6nezk4
 667IrGJw11WsgRWLyuK5K68unXSHAXfjmN8SPgUKBPFUWmPa1TRrrza7xIXoxc4elAup
 crF0AaIfQviwvi+N8Ov9B9eMqnWLNFKRZ/4rQcgC8OrDgcU+MJgRCf250WBNUCgyVWZg
 GtaDvVbej0O99uFaUorz775PMjLBJXv9qvLP1r40K77gVh4az6a7VWPM71256PgUzCJg
 gzOw==
X-Gm-Message-State: AB4q+uHp3GGMZf6Ftmi80vUlkHN7dUIz6BK0zrAwZU+vNl5zT+FCRQXV
 oDUjOZdKOCToDNoefuVUBDqpc7G5NS/kx1MKpLMPngZ+T1JYe9P9r+GTPxMtBSFUkSzHbkUyi7R
 9U/u/Sla4LrHEc5hREYGzbelChLnbM+ExGjwYnKKbcmlcvWGatgUjB9IiZSF0PWvxWfF7PqEq5/
 8if2yvahVhAmeexNt32m2QWNBtlAbzDSfsel7uLtZ3AEO/nl4fhX6ijbvHpuVgryLZiug=
X-Received: from qkmu21.prod.google.com ([2002:a05:620a:235:b0:94b:1075:eb1f])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:410e:b0:94c:e7d6:dce6 with SMTP id
 af79cd13be357-9520b516b22mr1488412185a.40.1797885390653; 
 Mon, 21 Dec 2026 12:36:30 -0800 (PST)
Date: Mon, 21 Dec 2026 15:36:29 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221203629.1586565-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2] benchmarks/kms_throughput: Add KMS atomic flip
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a KMS benchmark that measures how fast a driver takes atomic plane
flips at the most demanding mode of the first valid CRTC/output pair.
It enables as many non-cursor planes as a TEST_ONLY commit accepts
together, flips them 1000 times between two linear ARGB8888 (or
XRGB8888) framebuffer sets and prints a per-commit latency histogram in
ms. NUM_FBS, FB_WIDTH and FB_HEIGHT override the plane count and the
framebuffer size.

Based on an Android benchmark by Sean Callanan <spyffe@google.com> and
Alfredo Salido <salidoa@google.com>.

v2: Rebase onto latest master, Cc upstream maintainers, warn if teardown
also fails on flip error, and include the output name in the no-modes
skip message.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
---
 benchmarks/kms_throughput.c | 365 ++++++++++++++++++++++++++++++++++++
 benchmarks/meson.build      |   1 +
 2 files changed, 366 insertions(+)
 create mode 100644 benchmarks/kms_throughput.c

diff --git a/benchmarks/kms_throughput.c b/benchmarks/kms_throughput.c
new file mode 100644
index 000000000..4c8ae8811
--- /dev/null
+++ b/benchmarks/kms_throughput.c
@@ -0,0 +1,365 @@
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
+ * atomic TEST_ONLY commit accepts together, flips them 1000 times between
+ * two framebuffer sets and prints a per-commit latency histogram in ms.
+ *
+ * Optional environment variables (positive integers, else the run skips):
+ * - NUM_FBS: number of planes to use, at most 32. Skips if fewer can be
+ *   enabled.
+ * - FB_WIDTH, FB_HEIGHT: framebuffer size, mode size by default. Skips if
+ *   outside the device's framebuffer size limits. A plane that rejects th=
is
+ *   size falls back to the mode size.
+ */
+
+#include <errno.h>
+#include <limits.h>
+
+#include "igt.h"
+
+#define MAX_NUM_FBS 32
+#define NUM_FB_SETS 2
+#define NUM_ITERATIONS 1000
+#define HISTOGRAM_BUCKETS 100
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
+struct histogram {
+	struct timespec last_commit;
+	size_t buckets[HISTOGRAM_BUCKETS];
+};
+
+/* Returns 0 if @name is unset, else its value. Skips on a bad value. */
+static int get_env_int(const char *name)
+{
+	const char *val =3D getenv(name);
+	char *end;
+	long ret;
+
+	if (!val)
+		return 0;
+
+	errno =3D 0;
+	ret =3D strtol(val, &end, 10);
+	igt_require_f(end !=3D val && !*end && !errno && ret > 0 && ret <=3D INT_=
MAX,
+		      "%s=3D%s is not a positive integer\n", name, val);
+	return ret;
+}
+
+static void make_display(igt_display_t *display)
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
+	size_t bucket;
+
+	igt_assert_eq(igt_gettime(&this_commit), 0);
+	bucket =3D igt_time_elapsed(&h->last_commit, &this_commit) * 1000.0;
+	/* The last bucket is a catch-all. */
+	if (bucket >=3D HISTOGRAM_BUCKETS)
+		bucket =3D HISTOGRAM_BUCKETS - 1;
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
+	for (int iter =3D 0; iter < NUM_ITERATIONS; ++iter) {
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
+	int num_fbs =3D get_env_int("NUM_FBS");
+	int width =3D get_env_int("FB_WIDTH");
+	int height =3D get_env_int("FB_HEIGHT");
+	drmModeModeInfo *mode =3D get_peak_mode(output);
+	uint64_t next_zpos =3D 0;
+	igt_plane_t *plane;
+	drmModeRes *res;
+
+	igt_require_f(num_fbs <=3D MAX_NUM_FBS, "NUM_FBS=3D%d is over %d\n",
+		      num_fbs, MAX_NUM_FBS);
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
+			      "Only %d of NUM_FBS=3D%d planes usable\n",
+			      b->count, num_fbs);
+	igt_info("Using %d planes\n", b->count);
+
+	/* Do the modeset here so that the timed loop only flips. */
+	igt_display_commit2(display, COMMIT_ATOMIC);
+}
+
+int igt_simple_main()
+{
+	igt_display_t display =3D {};
+	igt_crtc_t *crtc =3D NULL;
+	igt_output_t *output =3D NULL;
+	struct bench b =3D {};
+	int drm_fd;
+
+	make_display(&display);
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
+
+	/* Some downstream runners match this exact, case-sensitive line. */
+	igt_info("Success\n");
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

