Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ACD606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m6VVvs45
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFA1310E1A0;
	Fri, 11 Dec 2026 19:15:36 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24FF510EEA0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:08:47 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9308eafb465so322946385a.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016126; x=1797620926;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XGInhs5tUScKd5XO5XWtBHe6fM/NWdKXZMLLwCoZP1o=;
 b=m6VVvs45nh/bESGOL+JOB8e/Q34KZLJFRZdLvm12dr8cxqOj+AihTdxOhBou91foD3
 cKhIZJ1CjHZ8Ju8xVRmZF6NXtBQCHNuIipUOz0oObIMfB+KdFpbeQ736HPtDFD/ufZVA
 vIyauPfU14dzklbf4nzfpXuYC2X1P6IaV+qIpEE6JOch7csfB9F0+eWsoIUpOvHQP43G
 tdoO7PLFN09uEkVmRGU+5D/eQUeGt5yG96xewMtYQt7V3/iILZaBgTHyzbtE0gpPO2VU
 afGCl3ZKvDplaDhUnDvDolukhwffj0tCW2IjkdQ6eElmtZLy/UdwPyoJFpp767P7h4qS
 Iwww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016126; x=1797620926;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XGInhs5tUScKd5XO5XWtBHe6fM/NWdKXZMLLwCoZP1o=;
 b=BZFTjpz+F3pDcob+aAs3dJYneVWwEx9UxW2vcByXMEJJd3tkHizfHLHNHhoosH/5WL
 p4/Fl/Qpa+TmLVVphsBS89tX6tJukkDIFBPsoaFoj3zFF+o0OMwlOCaPpnhJnm2Mnusi
 lzwzmgpYgafo1ravDKCz8Y+z1BsQnsqflXL+jh9k8J/bOAo9KXnJ2oYZtpohudbttUvC
 Ye7k8yC/s7DZrsts6Ww6s9IO6ALHyWXyn51Y/UfdeRn9wSeo8iiZYDd+Btual2MiqClR
 OL22rFGYMJqFAKBpNA2glywNBFvA4wk098QSvAR1KON7nImSYWpa/05VkSXffB3oo9C1
 WetA==
X-Gm-Message-State: APuU4Z9G5j6jE6t/1ut2d4LD1pxNJGrATJ8v4xmCoOMSRgGzRHqD8mWi
 hLaPD+17XoP2/gJJqkrJ76lInWFXleE5aKKvojG3+bNE+9x9KQOppOSeacM+zkOWdeHSAJDwSzN
 YmUNZblZH/EWUcABlbp5+W+aNngdrm9sdZpzA3R3dT6itB0sEIb/uuch8J6W3msBS3cr0Oq+v+9
 XNJo0DfuvHvnpNkBRwi85QdZWkrtyTDn/QBjayffnrfsbCCVSa29K96DmfgmJz6nXoAQ0=
X-Received: from qvww11-n2.prod.google.com
 ([2002:a05:6214:80cb:20b0:923:e7c7:27cf])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4005:b0:943:faab:a149 with SMTP id
 af79cd13be357-94ae6f30e93mr579889785a.63.1797016125839; 
 Fri, 11 Dec 2026 11:08:45 -0800 (PST)
Date: Fri, 11 Dec 2026 14:08:43 -0500
In-Reply-To: <20261211190843.2451540-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210154922.1710566-1-markyacoub@google.com>
 <20261211190843.2451540-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190843.2451540-3-markyacoub@google.com>
Subject: [PATCH i-g-t v2 2/2] tests/kms_rotation_crc: Remove unused format
 loop in test_plane_rotation
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, 
 juhapekka.heikkila@gmail.com, swati2.sharma@intel.com, 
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 3f62e3da85b7 ("tests/kms_rotation_crc: Test all pixel
formats on all planes."), test_plane_rotation() iterates over all
plane formats and passes each format to test_single_case() and
prepare_fbs(). However, prepare_fbs() ignores its format parameter and
always uses data->override_fmt or DRM_FORMAT_XRGB8888 (DRM_FORMAT_ARGB8888
for cursors).

Because ref_crc and flip_crc were cached per rectangle shape across the
loop, every iteration after the first just repeated the exact same
XRGB8888 test once per plane format (or per reduced format class on
Intel). Making prepare_fbs() actually use the iterated format would
break the per-shape CRC cache and require per-format modifier and
rotation checks; multi-format rotation coverage already lives in
test_multi_plane_rotation() on Intel gen9+.

Drop the unused format loop, test_format(), the unused format parameter,
and the now-unused igt_vec.h include. With each rectangle shape running
once per pipe, the crc_rect[] cache and last_on_screen tracking become
dead code as well; drop them, store the reference CRCs directly in
data->ref_crc and data->flip_crc, and clean up data->fb_flip in
remove_fbs().

v2:
- Also remove the now-dead crc_rect[] / output_crc_in_use /
  max_crc_in_use / last_on_screen cache machinery, use data->ref_crc and
  data->flip_crc directly, and remove data->fb_flip in remove_fbs()
  (Gil Dekel).

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Gil Dekel <gildekel@google.com>
---
 tests/kms_rotation_crc.c | 197 ++++++++++-----------------------------
 1 file changed, 47 insertions(+), 150 deletions(-)

diff --git a/tests/kms_rotation_crc.c b/tests/kms_rotation_crc.c
index f8d77c7c8..731507cf1 100644
--- a/tests/kms_rotation_crc.c
+++ b/tests/kms_rotation_crc.c
@@ -31,7 +31,6 @@
  */
 
 #include "igt.h"
-#include "igt_vec.h"
 #include <math.h>
 
 /**
@@ -122,7 +121,6 @@
 #define MAXMULTIPLANESAMOUNT 2
 #define TEST_MAX_WIDTH 640
 #define TEST_MAX_HEIGHT 480
-#define MAX_TESTED_MODES 8
 #define MULTIPLANE_REFERENCE 0
 #define MULTIPLANE_ROTATED 1
 #define CURSOR_EDGE_SET 16
@@ -191,16 +189,6 @@ typedef struct {
 
 	bool use_native_resolution;
 	bool extended;
-
-	int output_crc_in_use, max_crc_in_use;
-	struct crc_rect_tag {
-		int mode;
-		bool valid;
-		igt_crc_t ref_crc;
-		igt_crc_t flip_crc;
-	} crc_rect[MAX_TESTED_MODES][num_rectangle_types];
-
-	igt_fb_t last_on_screen;
 } data_t;
 
 typedef struct {
@@ -360,6 +348,7 @@ static void remove_fbs(data_t *data)
 {
 	igt_remove_fb(data->gfx_fd, &data->fb);
 	igt_remove_fb(data->gfx_fd, &data->fb_reference);
+	igt_remove_fb(data->gfx_fd, &data->fb_flip);
 }
 
 static void cleanup_crtc(data_t *data)
@@ -407,7 +396,7 @@ static void prepare_crtc(data_t *data, igt_output_t *output, igt_crtc_t *crtc,
 	 min_t((km)->vdisplay, (km)->vdisplay, TEST_MAX_HEIGHT)
 
 static void prepare_fbs(data_t *data, igt_output_t *output,
-			igt_plane_t *plane, enum rectangle_type rect, uint32_t format)
+			igt_plane_t *plane, enum rectangle_type rect)
 {
 	drmModeModeInfo *mode;
 	igt_display_t *display = &data->display;
@@ -475,59 +464,49 @@ static void prepare_fbs(data_t *data, igt_output_t *output,
 	 */
 	igt_require(igt_display_has_format_mod(display, pixel_format, modifier));
 
-	if (!data->crc_rect[data->output_crc_in_use][rect].valid) {
-		/*
-		* Create a reference software rotated flip framebuffer.
-		*/
-		igt_create_fb(data->gfx_fd, ref_w, ref_h,
-			      pixel_format, modifier, &data->fb_flip);
-		paint_squares(data, data->rotation, &data->fb_flip,
-			flip_opacity);
-		igt_plane_set_fb(plane, &data->fb_flip);
-		if (plane->type != DRM_PLANE_TYPE_CURSOR)
-			igt_plane_set_position(plane, data->pos_x, data->pos_y);
-		igt_display_commit2(display, COMMIT_ATOMIC);
+	/*
+	 * Create a reference software rotated flip framebuffer.
+	 */
+	igt_create_fb(data->gfx_fd, ref_w, ref_h,
+		      pixel_format, modifier, &data->fb_flip);
+	paint_squares(data, data->rotation, &data->fb_flip, flip_opacity);
+	igt_plane_set_fb(plane, &data->fb_flip);
+	if (plane->type != DRM_PLANE_TYPE_CURSOR)
+		igt_plane_set_position(plane, data->pos_x, data->pos_y);
+	igt_display_commit2(display, COMMIT_ATOMIC);
 
-		if (is_amdgpu_device(data->gfx_fd)) {
-			igt_pipe_crc_collect_crc(
-				data->pipe_crc,
-				&data->crc_rect[data->output_crc_in_use][rect].flip_crc);
-		} else {
-			igt_pipe_crc_get_current(
-				display->drm_fd, data->pipe_crc,
-				&data->crc_rect[data->output_crc_in_use][rect].flip_crc);
-			igt_remove_fb(data->gfx_fd, &data->fb_flip);
-		}
+	if (is_amdgpu_device(data->gfx_fd)) {
+		igt_pipe_crc_collect_crc(data->pipe_crc, &data->flip_crc);
+	} else {
+		igt_pipe_crc_get_current(display->drm_fd, data->pipe_crc,
+					 &data->flip_crc);
+		igt_remove_fb(data->gfx_fd, &data->fb_flip);
+	}
 
-		/*
-		* Create a reference CRC for a software-rotated fb.
-		*/
-		igt_create_fb(data->gfx_fd, ref_w, ref_h, pixel_format,
-			data->override_modifier ?: DRM_FORMAT_MOD_LINEAR, &data->fb_reference);
-		paint_squares(data, data->rotation, &data->fb_reference, 1.0);
-
-		igt_plane_set_fb(plane, &data->fb_reference);
-		if (plane->type != DRM_PLANE_TYPE_CURSOR)
-			igt_plane_set_position(plane, data->pos_x, data->pos_y);
-		igt_display_commit2(display, COMMIT_ATOMIC);
+	/*
+	 * Create a reference CRC for a software-rotated fb.
+	 */
+	igt_create_fb(data->gfx_fd, ref_w, ref_h, pixel_format,
+		      data->override_modifier ?: DRM_FORMAT_MOD_LINEAR,
+		      &data->fb_reference);
+	paint_squares(data, data->rotation, &data->fb_reference, 1.0);
 
-		if (is_amdgpu_device(data->gfx_fd)) {
-			igt_pipe_crc_collect_crc(
-				data->pipe_crc,
-				&data->crc_rect[data->output_crc_in_use][rect].ref_crc);
-			igt_remove_fb(data->gfx_fd, &data->fb_flip);
-		} else {
-			igt_pipe_crc_get_current(
-				display->drm_fd, data->pipe_crc,
-				&data->crc_rect[data->output_crc_in_use][rect].ref_crc);
-		}
-		data->crc_rect[data->output_crc_in_use][rect].valid = true;
+	igt_plane_set_fb(plane, &data->fb_reference);
+	if (plane->type != DRM_PLANE_TYPE_CURSOR)
+		igt_plane_set_position(plane, data->pos_x, data->pos_y);
+	igt_display_commit2(display, COMMIT_ATOMIC);
+
+	if (is_amdgpu_device(data->gfx_fd)) {
+		igt_pipe_crc_collect_crc(data->pipe_crc, &data->ref_crc);
+		igt_remove_fb(data->gfx_fd, &data->fb_flip);
+	} else {
+		igt_pipe_crc_get_current(display->drm_fd, data->pipe_crc,
+					 &data->ref_crc);
 	}
 
-	data->last_on_screen = data->fb_flip;
 	/*
-	  * Prepare the non-rotated flip fb.
-	  */
+	 * Prepare the non-rotated flip fb.
+	 */
 	igt_create_fb(data->gfx_fd, w, h, pixel_format, modifier,
 		      &data->fb_flip);
 	paint_squares(data, IGT_ROTATION_0, &data->fb_flip,
@@ -546,16 +525,14 @@ static void prepare_fbs(data_t *data, igt_output_t *output,
 
 static void test_single_case(data_t *data, igt_crtc_t *crtc,
 			     igt_output_t *output, igt_plane_t *plane,
-			     enum rectangle_type rect,
-			     uint32_t format, bool test_bad_format)
+			     enum rectangle_type rect, bool test_bad_format)
 {
 	igt_display_t *display = &data->display;
 	igt_crc_t crc_output;
 	int ret;
 
-	igt_debug("Testing case %i on pipe %s, format %s\n", rect,
-		  igt_crtc_name(crtc), igt_format_str(format));
-	prepare_fbs(data, output, plane, rect, format);
+	igt_debug("Testing case %i on pipe %s\n", rect, igt_crtc_name(crtc));
+	prepare_fbs(data, output, plane, rect);
 
 	igt_plane_set_rotation(plane, data->rotation);
 	if (igt_rotation_90_or_270(data->rotation))
@@ -563,12 +540,6 @@ static void test_single_case(data_t *data, igt_crtc_t *crtc,
 
 	ret = igt_display_try_commit2(display, COMMIT_ATOMIC);
 
-	/*
-	 * Remove this last fb after it was taken out from screen
-	 * to avoid unnecessary delays.
-	 */
-	igt_remove_fb(data->gfx_fd, &data->last_on_screen);
-
 	if (test_bad_format) {
 		igt_pipe_crc_drain(data->pipe_crc);
 		igt_assert_eq(ret, -EINVAL);
@@ -585,9 +556,7 @@ static void test_single_case(data_t *data, igt_crtc_t *crtc,
 		igt_pipe_crc_get_current(display->drm_fd, data->pipe_crc,
 								 &crc_output);
 	}
-	igt_assert_crc_equal(
-		&data->crc_rect[data->output_crc_in_use][rect].ref_crc,
-		&crc_output);
+	igt_assert_crc_equal(&data->ref_crc, &crc_output);
 
 	/*
 	 * If flips are requested flip to a different fb and
@@ -616,33 +585,10 @@ static void test_single_case(data_t *data, igt_crtc_t *crtc,
 			igt_pipe_crc_get_current(display->drm_fd, data->pipe_crc,
 									 &crc_output);
 		}
-		igt_assert_crc_equal(&data->crc_rect[data->output_crc_in_use][rect].flip_crc,
-				     &crc_output);
+		igt_assert_crc_equal(&data->flip_crc, &crc_output);
 	}
 }
 
-static bool test_format(data_t *data,
-			struct igt_vec *tested_formats,
-			uint32_t format)
-{
-	if (!igt_fb_supported_format(format))
-		return false;
-
-	if (!is_intel_device(data->gfx_fd) ||
-	    data->extended)
-		return true;
-
-	format = igt_reduce_format(format);
-
-	/* only test each format "class" once */
-	if (igt_vec_index(tested_formats, &format) >= 0)
-		return false;
-
-	igt_vec_push(tested_formats, &format);
-
-	return true;
-}
-
 static bool plane_rotation_requirements(data_t *data, igt_plane_t *plane)
 {
 	if (!igt_plane_has_prop(plane, IGT_PLANE_ROTATION))
@@ -669,7 +615,6 @@ static bool plane_rotation_requirements(data_t *data, igt_plane_t *plane)
 static void test_plane_rotation(data_t *data, int plane_type, bool test_bad_format)
 {
 	igt_display_t *display = &data->display;
-	drmModeModeInfo *mode;
 	igt_output_t *output;
 	igt_crtc_t *crtc;
 	int pipe_count = 0, connected_outputs = 0;
@@ -689,7 +634,7 @@ static void test_plane_rotation(data_t *data, int plane_type, bool test_bad_form
 
 	for_each_crtc_with_valid_output(display, crtc, output) {
 		igt_plane_t *plane;
-		int i, c;
+		int i;
 
 		igt_display_reset(display);
 
@@ -698,33 +643,6 @@ static void test_plane_rotation(data_t *data, int plane_type, bool test_bad_form
 			continue;
 
 		found = true;
-		mode = igt_output_get_mode(output);
-
-		/*
-		 * Find mode which is in use in connector. If this is mode
-		 * which was not run on earlier we'll end up on zeroed
-		 * struct crc_rect and recalculate reference crcs.
-		 */
-		for (data->output_crc_in_use = 0;
-		     data->output_crc_in_use < data->max_crc_in_use &&
-		     data->crc_rect[data->output_crc_in_use][0].mode != mode->vdisplay;
-		     data->output_crc_in_use++)
-			;
-
-		/*
-		 * This is if there was different mode on different connector
-		 * and this mode was not run on before.
-		 */
-		if (data->crc_rect[data->output_crc_in_use][0].mode != mode->vdisplay) {
-			data->crc_rect[data->output_crc_in_use][0].mode = mode->vdisplay;
-			data->max_crc_in_use++;
-
-			if (data->max_crc_in_use >= MAX_TESTED_MODES)
-				data->max_crc_in_use = MAX_TESTED_MODES - 1;
-		}
-
-		for (c = 0; c < num_rectangle_types; c++)
-			data->crc_rect[data->output_crc_in_use][c].valid = false;
 
 		/* restricting the execution to 2 pipes to reduce execution time*/
 		if (pipe_count == 2 * connected_outputs && !data->extended)
@@ -759,29 +677,8 @@ static void test_plane_rotation(data_t *data, int plane_type, bool test_bad_form
 				data->use_native_resolution = false;
 			}
 
-			if (!data->override_fmt) {
-				struct igt_vec tested_formats;
-				uint32_t format;
-
-				igt_vec_init(&tested_formats, sizeof(uint32_t));
-
-				for_each_plane_format(plane, format) {
-					if (!test_format(data, &tested_formats, format))
-						continue;
-
-					test_single_case(data,
-							 crtc,
-							 output, plane, i,
-							 format, test_bad_format);
-				}
-
-				igt_vec_fini(&tested_formats);
-			} else {
-				test_single_case(data,
-						 crtc,
-						 output, plane, i,
-						 data->override_fmt, test_bad_format);
-			}
+			test_single_case(data, crtc, output, plane, i,
+					 test_bad_format);
 		}
 		if (is_intel_device(data->gfx_fd)) {
 			igt_pipe_crc_stop(data->pipe_crc);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

