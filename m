Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAC5606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CxRLqtW0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19A5710EB8C;
	Tue,  8 Dec 2026 21:52:32 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8749A10FE96
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:47:39 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92111028a03so6475666d6.0
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796766458; x=1797371258;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RS3d6zZXPTI/tOEEB38kjIOhnJJpiy6Mhq6QaG14KtQ=;
 b=CxRLqtW05kiC21BPk3ao+1AcBvbLd6cyX813MPGotTWvH47DEPKj0oAYLuDgq3PgOa
 UlXj48tFnh2LNmv+qeDNgJYVht2yHVtbL1hXf3gI9TrM+vZkd7JCmaidJGC9Tq4MzXjW
 fSeRPCYqq4TI0pGxOMQpWwXc4vMxiLcQ0xBmZz0yNAGtfdfUyuu4B+WHzWas/Yu0+Ehj
 gigHHN2NEr1gP+wD6ppMNvpLllvmal22d6wD5CluPmRJNgwxddU5Npni5+3KkUDrKuuV
 nw279itashjb2aPhiML1TBbT4fOlxBzM1+9ifKBvny7xmrvF5lCyz0LmkbRop8rAvxnm
 u/Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796766458; x=1797371258;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RS3d6zZXPTI/tOEEB38kjIOhnJJpiy6Mhq6QaG14KtQ=;
 b=BuoYQ2b1H1ojhc37jYfwzDpoyiDws5bmy+GCoiVtN7BRUsmaNHEPT1uOY9cqSZMNJs
 omcEGstOZ2dIx2EnqKp6sAEE8SbJuBxy8p0658L2VxtsQvZSqhk0HjNBF2i6ZlNoJD6X
 3pOAooP13wsewzFkWi0Kk9PpkX42kvu98APzOs6szqolj3JzP5QMvkKCXYR7jZiejh2N
 b9KmjgggOW5CJHcRfE//4YLl5dM3r5+czZiyZDcHfGLktraCOf/swH5SyIPqDtiR4HbF
 Ero49waN2qHBnvq/+xNFLFDF9thLoTR2YLYn0ygi4Ql5xVPrfmuvzfV8VZswEA9Wcyec
 xLlA==
X-Gm-Message-State: AB4q+uHANYVuvFlEnmsEmYWq5nLkVf6tXRzuhQ+FE1eZJK3PO20WPPO8
 66b+9cBWaU4YJ/GVFu1TuXCOuyjxE2q0m5luFcivLXQuCOnlGP0r4O5gUmu9jMJgJa1uMbWDoM6
 gnqCSVnRRe3u2JtKQuCmpk2rzQ7wDHDoFhenMUQfxGQbvSju2nQnfhA6YmuVcGl25/eJovos+MQ
 wu4l/sDjyQM58sIIcXAYxaA91OAg1g24kf830ftorNl/WGWmMX7KQH4FSyqqC9cdsfDhE=
X-Received: from qvbjv12.prod.google.com ([2002:a05:6214:29ec:b0:921:29d:dab3])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:6346:20b0:923:c549:788c with SMTP id
 6a1803df08f44-923c5497a26mr1172446d6.37.1796766458299; 
 Tue, 08 Dec 2026 13:47:38 -0800 (PST)
Date: Tue,  8 Dec 2026 16:47:34 -0500
In-Reply-To: <20261208214736.2122879-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208214736.2122879-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208214736.2122879-3-markyacoub@google.com>
Subject: [PATCH i-g-t v4 2/3] tests/kms_plane_multiple: Fix FB leaks, seed,
 and latent 2-display bugs
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com, Mark Yacoub <markyacoub@google.com>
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

Fix framebuffer leaks and cleanup/seeding issues in kms_plane_multiple:

- get_reference_crc() stored its temporary FB in data->fb1[primary]
  and never removed it, leaking it on every call and clobbering fb1
  when called for the second display. Use a local struct igt_fb and
  remove it after collecting the reference CRC (including on commit
  skip).
- Unify test_fini() and test_fini_2_display() and run test_fini() after
  igt_dynamic_f() in both run_test() and run_2_display_test().
  Previously test_fini_2_display() freed fb1/fb2 without detaching
  planes or calling igt_remove_fb(), leaking all 2x-* framebuffers, and
  single-display skips or failures bypassed test_fini(), leaking
  framebuffers and leaving pipe_crc1 open. Drop the redundant
  igt_pipe_crc_stop() calls before igt_pipe_crc_free() (which handles
  NULL and closes crc_fd), and use igt_display_try_commit2() with
  igt_warn_on_f() when active framebuffers remain so cleanup never
  triggers igt_fail() outside a dynamic subtest.
- test_plane_position_2_display() never seeded srand() or logged the
  seed, ignoring --seed on 2x-* subtests.
- Pass the plane array explicitly into create_fb_for_mode_position()
  instead of reading data->plane1[i]->type, pass fb instead of
  &fb[primary->index], and paint the background from
  rect_x[primary->index]/rect_y[primary->index] (all latent bugs that
  only worked because IGT keeps the primary plane at index 0).

v4:
- Drop redundant igt_pipe_crc_stop() calls before igt_pipe_crc_free()
  (Gil Dekel).
- Use igt_display_try_commit2() + igt_warn_on_f() in test_fini() so a
  cleanup commit failure does not assert outside igt_dynamic_f()
  (Gil Dekel).
- Paint background from rect_x[primary->index], rect_y[primary->index]
  in create_fb_for_mode_position() (Gil Dekel).

v2:
- Unify test_fini() and test_fini_2_display() and run cleanup after
  igt_dynamic_f() in run_test() so single-display skips/failures do not
  leak framebuffers or open pipe CRC fds either.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_plane_multiple.c | 112 ++++++++++++++++++++++---------------
 1 file changed, 68 insertions(+), 44 deletions(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index bfe6001e9..921bcf49f 100644
--- a/tests/kms_plane_multiple.c
+++ b/tests/kms_plane_multiple.c
@@ -89,6 +89,7 @@ typedef struct {
 	igt_pipe_crc_t *pipe_crc1, *pipe_crc2;
 	igt_plane_t **plane1, **plane2;
 	struct igt_fb *fb1, *fb2;
+	int n_planes;
 	int cursor_size;
 } data_t;
 
@@ -116,62 +117,101 @@ static void test_init(data_t *data, igt_crtc_t *crtc, int n_planes)
 
 	data->fb1 = calloc(n_planes, sizeof(struct igt_fb));
 	igt_assert_f(data->fb1 != NULL, "Failed to allocate memory for FBs\n");
+
+	data->n_planes = n_planes;
 }
 
-static void test_fini(data_t *data, igt_output_t *output, int n_planes)
+static void test_fini(data_t *data)
 {
-	/* reset the constraint on the pipe */
-	igt_output_set_crtc(output, NULL);
+	bool need_commit = false;
 
 	igt_pipe_crc_free(data->pipe_crc1);
+	igt_pipe_crc_free(data->pipe_crc2);
 	data->pipe_crc1 = NULL;
+	data->pipe_crc2 = NULL;
 
-	free(data->plane1);
-	data->plane1 = NULL;
+	for (int i = 0; i < data->n_planes; i++) {
+		if ((data->fb1 && data->fb1[i].fb_id) ||
+		    (data->fb2 && data->fb2[i].fb_id)) {
+			need_commit = true;
+			break;
+		}
+	}
+
+	igt_display_reset(&data->display);
+	if (need_commit) {
+		int ret = igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
+
+		igt_warn_on_f(ret != 0,
+			      "Failed to reset display during cleanup: %d\n",
+			      ret);
+	}
+
+	for (int i = 0; i < data->n_planes; i++) {
+		if (data->fb1)
+			igt_remove_fb(data->drm_fd, &data->fb1[i]);
+		if (data->fb2)
+			igt_remove_fb(data->drm_fd, &data->fb2[i]);
+	}
 
 	free(data->fb1);
+	free(data->fb2);
 	data->fb1 = NULL;
+	data->fb2 = NULL;
 
-	igt_display_reset(&data->display);
+	free(data->plane1);
+	free(data->plane2);
+	data->plane1 = NULL;
+	data->plane2 = NULL;
+	data->n_planes = 0;
 }
 
 static void
 get_reference_crc(data_t *data, igt_output_t *output, igt_crtc_t *crtc,
 		  igt_pipe_crc_t *pipe_crc,
-		  color_t *color, igt_plane_t **plane, uint64_t modifier,
+		  color_t *color, uint64_t modifier,
 		  igt_crc_t *ref_crc)
 {
 	drmModeModeInfo *mode;
 	igt_plane_t *primary;
+	struct igt_fb ref_fb;
 	int ret;
 
 	igt_display_reset(&data->display);
 	igt_output_set_crtc(output, crtc);
 
 	primary = igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
-	plane[primary->index] = primary;
-
 	mode = igt_output_get_mode(output);
 
 	igt_create_color_fb(data->drm_fd, mode->hdisplay, mode->vdisplay,
 			    DRM_FORMAT_XRGB8888,
 			    modifier,
 			    color->red, color->green, color->blue,
-			    &data->fb1[primary->index]);
+			    &ref_fb);
 
-	igt_plane_set_fb(plane[primary->index], &data->fb1[primary->index]);
+	igt_plane_set_fb(primary, &ref_fb);
 
 	ret = igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
-	igt_skip_on(ret != 0);
+	if (ret != 0) {
+		igt_plane_set_fb(primary, NULL);
+		igt_output_set_crtc(output, NULL);
+		igt_remove_fb(data->drm_fd, &ref_fb);
+		igt_skip("Atomic commit failed with %d\n", ret);
+	}
 
 	igt_pipe_crc_collect_crc(pipe_crc, ref_crc);
+
+	igt_plane_set_fb(primary, NULL);
+	igt_output_set_crtc(output, NULL);
+	igt_display_commit2(&data->display, COMMIT_ATOMIC);
+	igt_remove_fb(data->drm_fd, &ref_fb);
 }
 
 static void
 create_fb_for_mode_position(data_t *data, igt_output_t *output, drmModeModeInfo *mode,
 			    color_t *color, int *rect_x, int *rect_y,
 			    int *rect_w, int *rect_h, uint64_t modifier,
-			    int max_planes, igt_fb_t *fb)
+			    int max_planes, igt_plane_t **plane, igt_fb_t *fb)
 {
 	unsigned int fb_id;
 	cairo_t *cr;
@@ -187,12 +227,12 @@ create_fb_for_mode_position(data_t *data, igt_output_t *output, drmModeModeInfo
 	igt_assert(fb_id);
 
 	cr = igt_get_cairo_ctx(data->drm_fd, &fb[primary->index]);
-	igt_paint_color(cr, rect_x[0], rect_y[0],
+	igt_paint_color(cr, rect_x[primary->index], rect_y[primary->index],
 			mode->hdisplay, mode->vdisplay,
 			color->red, color->green, color->blue);
 
 	for (int i = 0; i < max_planes; i++) {
-		if (data->plane1[i]->type == DRM_PLANE_TYPE_PRIMARY)
+		if (plane[i]->type == DRM_PLANE_TYPE_PRIMARY)
 			continue;
 		igt_paint_color(cr, rect_x[i], rect_y[i],
 				rect_w[i], rect_h[i], 0.0, 0.0, 0.0);
@@ -305,7 +345,7 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_t *color,
 	/* primary plane */
 	plane[primary->index] = primary;
 	create_fb_for_mode_position(data, output, mode, color, x, y,
-				    size, size, modifier, max_planes, &fb[primary->index]);
+				    size, size, modifier, max_planes, plane, fb);
 	igt_plane_set_fb(plane[primary->index], &fb[primary->index]);
 	free((void*)x);
 	free((void*)y);
@@ -355,7 +395,7 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
 	get_reference_crc(data, output,
 			  crtc,
 			  data->pipe_crc1, &blue,
-			  data->plane1, modifier, &data->ref_crc1);
+			  modifier, &data->ref_crc1);
 
 	/* Find out how many planes are allowed simultaneously */
 	do {
@@ -408,8 +448,6 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
 
 		i++;
 	}
-
-	test_fini(data, output, n_planes);
 }
 
 static void
@@ -449,29 +487,8 @@ static void test_init_2_display(data_t *data, igt_crtc_t *crtc1,
 
 	data->fb2 = calloc(n_planes, sizeof(struct igt_fb));
 	igt_assert_f(data->fb2 != NULL, "Failed to allocate memory for FBs\n");
-}
-
-static void test_fini_2_display(data_t *data)
-{
-	igt_pipe_crc_stop(data->pipe_crc1);
-	igt_pipe_crc_stop(data->pipe_crc2);
-
-	igt_pipe_crc_free(data->pipe_crc1);
-	igt_pipe_crc_free(data->pipe_crc2);
-	data->pipe_crc1 = NULL;
-	data->pipe_crc2 = NULL;
 
-	free(data->plane1);
-	free(data->plane2);
-	data->plane1 = NULL;
-	data->plane2 = NULL;
-
-	free(data->fb1);
-	free(data->fb2);
-	data->fb1 = NULL;
-	data->fb2 = NULL;
-
-	igt_display_reset(&data->display);
+	data->n_planes = n_planes;
 }
 
 static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
@@ -483,6 +500,12 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
 	igt_crc_t crc1, crc2;
 	int n_planes;
 
+	if (!opt.user_seed)
+		opt.seed = time(NULL);
+
+	srand(opt.seed);
+	igt_info("Testing with seed %u\n", opt.seed);
+
 	n_planes = min(crtc1->n_planes, crtc2->n_planes);
 	if (!opt.all_planes)
 		n_planes = min(n_planes, DEFAULT_N_PLANES);
@@ -499,11 +522,11 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
 	get_reference_crc(data, output1,
 			  crtc1,
 			  data->pipe_crc1, &blue,
-			  data->plane1, DRM_FORMAT_MOD_LINEAR, &data->ref_crc1);
+			  DRM_FORMAT_MOD_LINEAR, &data->ref_crc1);
 	get_reference_crc(data, output2,
 			  crtc2,
 			  data->pipe_crc2, &blue,
-			  data->plane2, DRM_FORMAT_MOD_LINEAR, &data->ref_crc2);
+			  DRM_FORMAT_MOD_LINEAR, &data->ref_crc2);
 
 	prepare_planes(data, crtc1, &blue,
 		       data->plane1,
@@ -557,7 +580,7 @@ static void run_2_display_test(data_t *data, uint64_t modifier, const char *name
 							      crtc1, crtc2,
 							      output1, output2,
 							      modifier);
-			test_fini_2_display(data);
+			test_fini(data);
 		}
 	}
 }
@@ -584,6 +607,7 @@ static void run_test(data_t *data, uint64_t modifier, const char *name)
 					    crtc,
 					    output,
 					    modifier);
+		test_fini(data);
 	}
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

