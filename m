Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B0B606A33E
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TCdivpEa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C55710EA0E;
	Wed, 16 Dec 2026 20:38:48 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D49110EEDC
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 20:34:42 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9241fd763feso47561956d6.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 12:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797453281; x=1798058081;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iqHAkDTZnF297WSVRXGm6sKqOpGqQdCM5QCMnEcRn4g=;
 b=TCdivpEaisUPvzj/U8/k85tECtIMCtxUJFyn3Yg3vFXu/SAhbUSNTsavFHwK4+uA6v
 iMzqcs1ZiRdOX6Ybvf90Y43LXumynWCZVdsmL7+IFuXr9ioeG1aWcg1xo93aDKK42sHY
 wpKZS2gNu3W9b/5aGHOpGBAqeP2NUgdsdG3JQfT5VJ0t1XFYAJ4A6ElcvzpFa44OkRKT
 262Hm1BoRxrMySbLNhkFwNOGcxvTDyS+Of0yw7ikAd25BvCB+SibmYqoaUMIyB5dTya2
 cFfOrJnvERivDrpbg+i1Q6QRjXMbuCP7PCwh7OU36i3rTe+X2wr+cdCuzFkVQ0iWPQfm
 /+oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453281; x=1798058081;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iqHAkDTZnF297WSVRXGm6sKqOpGqQdCM5QCMnEcRn4g=;
 b=Uep9KpRUmpi3BMn6Nkw/mkK8x/YgrhU2zHff6/Vx0IhriI8UhIvggq+Bey+cd1Mv3G
 pP+hGgckd39VM8YLywtwZollmPRfvQZTowitmL4fxoQcTBeEgxDZ8qfRabMi2JxObWhA
 5LcYWy6/1RdMEdwPo+OgBZobjMdd5PTAooaI7eYD5GPJgpAHPfUO4SW5T3eC/fUbA7g3
 cIwWTRJ11p64As6Q0KDBPTrXHXoP638rzLGHjrP+tDwOpAJ8U9OLPsJkqWfOpltbx0JL
 9EcMfqaONKjqIOKW7VZGaE7ecfDPKh1fsyHBPu8N0xbKW711ISP/E0AUHoJLT6W1VQDj
 Z3Iw==
X-Gm-Message-State: AB4q+uG0fNlgvPODEOUdVPglYzPazObFK1comT2qHcM1AQmwkiUpFaJA
 FFyDpM9BmNJQKtauZGlaLRVrp5RhFwToF5E3Vrpa8OrEwI31pMEWgfVlVhoERkRAnJ1MQvUZlhL
 i1ae/+VXk6cGRj5mold6JN8EmXejczPT87/82yZk2a8ZAgZfFvoP8gWSbEjfncz+5t11zP53Xi7
 u8YLd5JThD8FCQk+ATnnqeL/gsQT/A7A7Jl5473rCaGyte6uPmcJ3PaRrjR0d28ERF5ig=
X-Received: from qvc22.prod.google.com ([2002:a05:6214:8116:b0:91f:1004:2b9c])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:ca4:b0:921:2840:9ff5 with SMTP id
 6a1803df08f44-9243589f481mr68089996d6.9.1797453280625; 
 Wed, 16 Dec 2026 12:34:40 -0800 (PST)
Date: Wed, 16 Dec 2026 15:34:35 -0500
In-Reply-To: <20261216203436.1998960-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216203436.1998960-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216203436.1998960-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/3] tests/intel/kms_color_pipeline: Fix non-Intel
 portability assumptions
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare kms_color_pipeline to run on any DRM driver (DRIVER_ANY) by
fixing assumptions that only held on Intel hardware:

- Use data->primary (populated via igt_crtc_get_plane_type()) instead of
  igt_output_get_plane(output, DRM_PLANE_TYPE_PRIMARY), which passed
  DRM_PLANE_TYPE_PRIMARY (1) as a 0-based plane index and broke 1-plane
  and 2-plane CRTCs.
- Keep a backing primary framebuffer attached while the CRTC is active
  so drivers that reject an enabled CRTC without an active primary plane
  (such as amdgpu) do not fail atomic commits, and stack non-primary
  planes above primary via range-aware zpos (or skip underlays).
- Remove the unused YUV software-converted reference CRC capture (the
  YUV path skips CRC comparison) so drivers without YUYV support do not
  fail ADDFB2 before per-plane format checks.
- Skip CRTCs and planes that lack COLOR_PIPELINE or cannot scan out the
  subtest's input format and linear modifier, matching kms_colorop and
  avoiding unnecessary modesets and reference CRC captures.
- Keep commit assertions inside igt_dynamic_f() (returning status from
  capture_ref_crc()), hoist per-plane cleanup into cleanup_plane_test()
  with failed-commit colorop rollback, use try-commit in test_cleanup(),
  validate primary/mode before binding the output in test_setup(), and
  replace igt_assert_fd() on unsigned FB IDs with igt_assert().

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_color_pipeline.c | 359 ++++++++++++++++++++-----------
 1 file changed, 233 insertions(+), 126 deletions(-)

diff --git a/tests/intel/kms_color_pipeline.c b/tests/intel/kms_color_pipeline.c
index 41a0e244a..4042df087 100644
--- a/tests/intel/kms_color_pipeline.c
+++ b/tests/intel/kms_color_pipeline.c
@@ -35,32 +35,53 @@
 
 IGT_TEST_DESCRIPTION("Test DRM colorops at plane level");
 
-static void test_cleanup(data_t *data)
+static void test_cleanup(data_t *data, struct igt_fb *primary_fb)
 {
+	igt_plane_t *plane;
+
 	if (data->pipe_crc) {
 		igt_pipe_crc_free(data->pipe_crc);
 		data->pipe_crc = NULL;
 	}
 
+	/* Backstop for planes cleanup_plane_test() could not commit off */
+	for_each_plane_on_crtc(data->primary->crtc, plane) {
+		if (igt_plane_has_prop(plane, IGT_PLANE_COLOR_PIPELINE))
+			igt_plane_set_color_pipeline(plane, NULL);
+		igt_plane_set_fb(plane, NULL);
+	}
 	igt_output_set_crtc(data->output, NULL);
-	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
+	/* No assert here: this is the dynamic container, not a subtest */
+	igt_warn_on(igt_display_try_commit_atomic(&data->display,
+						  DRM_MODE_ATOMIC_ALLOW_MODESET,
+						  NULL));
+	igt_remove_fb(data->drm_fd, primary_fb);
 }
 
-static void test_setup(data_t *data, igt_crtc_t *crtc)
+static void test_setup(data_t *data, igt_crtc_t *crtc, struct igt_fb *primary_fb)
 {
 	igt_require_pipe_crc(data->drm_fd);
 	igt_require(crtc);
 	igt_require(crtc->n_planes > 0);
 
-	igt_output_set_crtc(data->output, crtc);
-
 	data->primary = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
 	data->mode = igt_output_get_mode(data->output);
 	igt_require(data->mode);
 
+	igt_output_set_crtc(data->output, crtc);
+
 	data->pipe_crc = igt_crtc_crc_new(crtc,
 					  IGT_PIPE_CRC_SOURCE_AUTO);
 
+	/* Keep a backing primary FB active for drivers that require primary on. */
+	igt_assert(igt_create_color_fb(data->drm_fd,
+				       data->mode->hdisplay,
+				       data->mode->vdisplay,
+				       DRM_FORMAT_XRGB8888,
+				       DRM_FORMAT_MOD_LINEAR,
+				       0.0, 0.0, 0.0, primary_fb));
+	igt_plane_set_fb(data->primary, primary_fb);
+
 	/* Disable Pipe color props. */
 	disable_ctm(crtc);
 	disable_degamma(crtc);
@@ -69,6 +90,25 @@ static void test_setup(data_t *data, igt_crtc_t *crtc)
 	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
 }
 
+static bool plane_can_run_test(igt_plane_t *plane, uint32_t format)
+{
+	return igt_plane_has_prop(plane, IGT_PLANE_COLOR_PIPELINE) &&
+	       igt_plane_has_format_mod(plane, format, DRM_FORMAT_MOD_LINEAR);
+}
+
+/* Lets a CRTC with no usable plane skip before any modeset or CRC capture */
+static bool crtc_has_test_plane(igt_crtc_t *crtc, uint32_t format)
+{
+	igt_plane_t *plane;
+
+	for_each_plane_on_crtc(crtc, plane) {
+		if (plane_can_run_test(plane, format))
+			return true;
+	}
+
+	return false;
+}
+
 static bool ctm_colorop_only(kms_colorop_t *colorops[])
 {
 	int i;
@@ -84,65 +124,151 @@ static bool ctm_colorop_only(kms_colorop_t *colorops[])
 	return true;
 }
 
-static void
+/* Per-plane state the cleanup outside igt_dynamic_f() needs to undo. */
+struct plane_test_state {
+	struct igt_fb fb;
+	igt_colorop_t *color_pipeline;	/* set once colorops are staged */
+	bool committed;
+	bool primary_zpos_set, plane_zpos_set;
+	uint64_t primary_zpos, plane_zpos;
+};
+
+struct zpos_info {
+	bool is_mutable;
+	uint64_t val, min, max;
+};
+
+/* A plane without a zpos property reads as an immutable 0. */
+static struct zpos_info get_zpos(igt_plane_t *plane)
+{
+	struct zpos_info zi = {};
+	drmModePropertyPtr prop;
+
+	if (!kmstest_get_property(plane->crtc->display->drm_fd,
+				  plane->drm_plane->plane_id,
+				  DRM_MODE_OBJECT_PLANE, "zpos", NULL, NULL,
+				  &prop))
+		return zi;
+
+	/* The staged value is what the next commit sends */
+	zi.val = igt_plane_get_prop(plane, IGT_PLANE_ZPOS);
+	zi.min = zi.val;
+	zi.max = zi.val;
+	zi.is_mutable = !(prop->flags & DRM_MODE_PROP_IMMUTABLE);
+	if (zi.is_mutable && prop->count_values >= 2) {
+		zi.min = prop->values[0];
+		zi.max = prop->values[1];
+	}
+	drmModeFreeProperty(prop);
+
+	return zi;
+}
+
+/*
+ * Keep the opaque primary_fb from covering a non-primary plane under test:
+ * move mutable zpos values so the plane is on top, or skip when it can't be.
+ * DRM breaks zpos ties by plane id (see kms_plane).
+ */
+static void stack_plane_above_primary(igt_plane_t *primary, igt_plane_t *plane,
+				      struct plane_test_state *st)
+{
+	struct zpos_info p = get_zpos(primary), o = get_zpos(plane);
+	uint32_t p_id = primary->drm_plane->plane_id;
+	uint32_t o_id = plane->drm_plane->plane_id;
+	uint64_t new_pz, new_z;
+
+	if (p.val < o.val || (p.val == o.val && p_id < o_id))
+		return;
+
+	new_pz = p.min;
+	new_z = o.max;
+	igt_skip_on_f(new_pz > new_z || (new_pz == new_z && p_id > o_id),
+		      "Primary plane can't be stacked below plane %d\n",
+		      plane->index);
+
+	if (new_pz != p.val) {
+		st->primary_zpos = p.val;
+		st->primary_zpos_set = true;
+		igt_plane_set_prop_value(primary, IGT_PLANE_ZPOS, new_pz);
+	}
+	if (new_z != o.val) {
+		st->plane_zpos = o.val;
+		st->plane_zpos_set = true;
+		igt_plane_set_prop_value(plane, IGT_PLANE_ZPOS, new_z);
+	}
+}
+
+/* Returns 0 on success, or the failed commit's error. */
+static int
 capture_ref_crc(data_t *data, igt_output_t *output,
-		const color_t *fb_color, igt_crc_t *crc /* out */)
+		const color_t *fb_color, igt_crc_t *crc /* out */,
+		struct igt_fb *primary_fb)
 {
 	struct igt_fb fb;
 	drmModeModeInfo *mode;
-	igt_plane_t *primary;
+	igt_plane_t *primary = data->primary;
 	char *crc_str;
-	int ret;
+	int ret, restore_ret;
 
 	/*
 	 * Since CRC is collected at Pipe level,
 	 * collecting crc for primary plane
 	 * is enough for reference.
 	 */
-	primary = igt_output_get_plane(output, DRM_PLANE_TYPE_PRIMARY);
-
 	mode = igt_output_get_mode(output);
-	igt_assert_fd(igt_create_fb(data->drm_fd,
-				    mode->hdisplay, mode->vdisplay,
-				    DRM_FORMAT_XRGB8888,
-				    DRM_FORMAT_MOD_LINEAR,
-				    &fb));
+	igt_assert(igt_create_fb(data->drm_fd,
+				 mode->hdisplay, mode->vdisplay,
+				 DRM_FORMAT_XRGB8888,
+				 DRM_FORMAT_MOD_LINEAR,
+				 &fb));
 
 	paint_rectangles(data, mode, fb_color, &fb);
 	igt_plane_set_fb(primary, &fb);
 	ret = igt_display_try_commit_atomic(&data->display, 0, NULL);
-	igt_assert(!ret);
-
-	igt_wait_for_vblank(primary->crtc);
-	igt_pipe_crc_collect_crc(data->pipe_crc, crc);
+	if (!ret) {
+		igt_wait_for_vblank(primary->crtc);
+		igt_pipe_crc_collect_crc(data->pipe_crc, crc);
+	}
 
-	igt_plane_set_fb(primary, NULL);
-	igt_display_commit_atomic(&data->display, 0, NULL);
+	igt_plane_set_fb(primary, primary_fb);
+	restore_ret = igt_display_try_commit_atomic(&data->display, 0, NULL);
 
 	igt_remove_fb(data->drm_fd, &fb);
 
+	/* Commit failures are asserted inside igt_dynamic_f() by the caller */
+	if (ret || restore_ret)
+		return ret ? ret : restore_ret;
+
 	crc_str = igt_crc_to_string(crc);
 	igt_debug("CRC for reference fb: %s\n", crc_str);
 	free(crc_str);
+
+	return 0;
 }
 
 static void _test_plane_colorops(data_t *data,
 				 igt_plane_t *plane,
 				 const color_t *fb_colors,
 				 igt_crc_t *crc_ref,
+				 int ref_ret,
 				 kms_colorop_t *colorops[],
-				 uint32_t input_format)
+				 uint32_t input_format,
+				 struct plane_test_state *st)
 {
 	igt_display_t *display = &data->display;
 	drmModeModeInfo *mode = data->mode;
 	igt_colorop_t *color_pipeline;
 	igt_crc_t crc_pipe;
-	struct igt_fb fb;
 	bool is_yuv = igt_format_is_yuv(input_format);
 
+	igt_assert_eq(ref_ret, 0);
+
 	color_pipeline = get_color_pipeline(display, plane, colorops);
 	igt_skip_on(!color_pipeline);
 
+	if (plane != data->primary)
+		stack_plane_above_primary(data->primary, plane, st);
+
 	if (is_yuv) {
 		enum igt_color_encoding encoding;
 		enum igt_color_range range;
@@ -158,35 +284,31 @@ static void _test_plane_colorops(data_t *data,
 						      input_format,
 						      DRM_FORMAT_MOD_LINEAR,
 						      encoding, range,
-						      &fb, 0, 0));
+						      &st->fb, 0, 0));
 	} else {
 		igt_assert(igt_create_fb(data->drm_fd,
 					 mode->hdisplay,
 					 mode->vdisplay,
 					 input_format,
 					 DRM_FORMAT_MOD_LINEAR,
-					 &fb));
+					 &st->fb));
 	}
 
+	st->color_pipeline = color_pipeline;
 	set_color_pipeline(display, plane, colorops, color_pipeline);
 
 	if (ctm_colorop_only(colorops) || is_yuv)
-		paint_rectangles(data, mode, fb_colors, &fb);
+		paint_rectangles(data, mode, fb_colors, &st->fb);
 	else
-		paint_gradient_rectangles(data, mode, fb_colors, &fb);
+		paint_gradient_rectangles(data, mode, fb_colors, &st->fb);
+
+	igt_plane_set_fb(plane, &st->fb);
+	igt_assert_eq(igt_display_try_commit_atomic(&data->display, 0, NULL), 0);
+	st->committed = true;
 
-	igt_plane_set_fb(plane, &fb);
-	igt_display_commit_atomic(&data->display, 0, NULL);
 	igt_wait_for_vblank(plane->crtc);
 	igt_pipe_crc_collect_crc(data->pipe_crc, &crc_pipe);
 
-	/* Cleanup before assert so failed plane doesn't affect next plane */
-	igt_plane_set_color_pipeline(plane, NULL);
-	reset_colorops(colorops);
-	igt_plane_set_fb(plane, NULL);
-	igt_display_commit_atomic(&data->display, 0, NULL);
-	igt_remove_fb(data->drm_fd, &fb);
-
 	/*
 	 * YUV conversion can produce CRC mismatches due to rounding errors.
 	 * Driver state validates this flow; kms_chamelium_color_pipeline covers
@@ -197,20 +319,58 @@ static void _test_plane_colorops(data_t *data,
 		igt_assert_crc_equal(crc_ref, &crc_pipe);
 }
 
+/* Runs outside igt_dynamic_f() so it also runs after a failed subtest. */
+static void cleanup_plane_test(data_t *data, igt_plane_t *plane,
+			       kms_colorop_t *colorops[],
+			       struct igt_fb *primary_fb,
+			       struct plane_test_state *st)
+{
+	if (!st->color_pipeline && !st->primary_zpos_set &&
+	    !st->plane_zpos_set && !st->fb.fb_id)
+		return;
+
+	if (st->color_pipeline) {
+		igt_plane_set_color_pipeline(plane, NULL);
+		reset_colorops(colorops);
+		if (!st->committed) {
+			igt_colorop_t *colorop;
+
+			/* The kernel never got this pipeline: don't resend its colorops */
+			for_each_colorop_in_pipeline(st->color_pipeline, colorop)
+				colorop->changed = 0;
+			plane->assigned_color_pipeline = NULL;
+		}
+	}
+
+	if (st->primary_zpos_set)
+		igt_plane_set_prop_value(data->primary, IGT_PLANE_ZPOS,
+					 st->primary_zpos);
+	if (st->plane_zpos_set)
+		igt_plane_set_prop_value(plane, IGT_PLANE_ZPOS, st->plane_zpos);
+
+	igt_plane_set_fb(plane, NULL);
+	igt_plane_set_fb(data->primary, primary_fb);
+	/* No assert here: this is the dynamic container, not a subtest */
+	igt_warn_on(igt_display_try_commit_atomic(&data->display, 0, NULL));
+	igt_remove_fb(data->drm_fd, &st->fb);
+}
+
 static void test_colorops_on_planes(data_t *data, igt_crtc_t *crtc,
 				    const color_t *fb_colors, igt_crc_t *ref_crc,
-				    kms_colorop_t *colorops[], uint32_t input_format)
+				    int ref_ret, kms_colorop_t *colorops[],
+				    uint32_t input_format, struct igt_fb *primary_fb)
 {
 	int n_planes = crtc->n_planes;
 	int first_plane = -1, last_plane = -1;
 	bool in_simulation = igt_run_in_simulation();
 	igt_output_t *output = data->output;
+	struct plane_test_state st;
 	igt_plane_t *plane;
 
 	for (int plane_id = 0; plane_id < n_planes; plane_id++) {
 		plane = igt_output_get_plane(output, plane_id);
 
-		if (!igt_plane_has_prop(plane, IGT_PLANE_COLOR_PIPELINE))
+		if (!plane_can_run_test(plane, input_format))
 			continue;
 
 		if (first_plane < 0)
@@ -222,29 +382,35 @@ static void test_colorops_on_planes(data_t *data, igt_crtc_t *crtc,
 	for (int plane_id = 0; plane_id < n_planes; plane_id++) {
 		plane = igt_output_get_plane(output, plane_id);
 
-		if (!igt_plane_has_prop(plane, IGT_PLANE_COLOR_PIPELINE))
+		if (!plane_can_run_test(plane, input_format))
 			continue;
 
 		if (in_simulation &&
 		    plane_id != first_plane && plane_id != last_plane)
 			continue;
 
+		st = (struct plane_test_state){};
 		igt_dynamic_f("pipe-%s-plane-%u", igt_crtc_name(crtc), plane_id)
-			_test_plane_colorops(data, plane, fb_colors,
-					     ref_crc, colorops, input_format);
+			_test_plane_colorops(data, plane, fb_colors, ref_crc,
+					     ref_ret, colorops, input_format,
+					     &st);
+		cleanup_plane_test(data, plane, colorops, primary_fb, &st);
 	}
 }
 
 static void test_plane_colorops(data_t *data, igt_crtc_t *crtc,
 				const color_t *fb_colors,
 				const color_t *exp_colors,
-				kms_colorop_t *colorops[])
+				kms_colorop_t *colorops[],
+				struct igt_fb *primary_fb)
 {
 	igt_crc_t ref_crc;
+	int ref_ret;
 
-	capture_ref_crc(data, data->output, exp_colors, &ref_crc);
-	test_colorops_on_planes(data, crtc, fb_colors, &ref_crc, colorops,
-				DRM_FORMAT_XRGB8888);
+	ref_ret = capture_ref_crc(data, data->output, exp_colors, &ref_crc,
+				  primary_fb);
+	test_colorops_on_planes(data, crtc, fb_colors, &ref_crc, ref_ret,
+				colorops, DRM_FORMAT_XRGB8888, primary_fb);
 }
 
 static void
@@ -373,93 +539,27 @@ run_tests_for_plane(data_t *data)
 		igt_subtest_with_dynamic_f("plane-%s", plane_colorops_tests[i].name) {
 			for_each_crtc_with_single_output(&data->display, crtc,
 							 output) {
+				struct igt_fb primary_fb = {};
+
 				data->output = output;
 
-				if (!crtc_output_combo_valid(data, crtc))
+				if (!crtc_has_test_plane(crtc, DRM_FORMAT_XRGB8888) ||
+				    !crtc_output_combo_valid(data, crtc))
 					continue;
 
-				test_setup(data,
-					   crtc);
+				test_setup(data, crtc, &primary_fb);
 
 				test_plane_colorops(data, crtc,
 						    plane_colorops_tests[i].fb_colors,
 						    plane_colorops_tests[i].exp_colors,
-						    plane_colorops_tests[i].colorops);
-				test_cleanup(data);
+						    plane_colorops_tests[i].colorops,
+						    &primary_fb);
+				test_cleanup(data, &primary_fb);
 			}
 		}
 	}
 }
 
-/*
- * Capture reference CRC by converting a YUV framebuffer to RGB in software
- * using igt_fb_convert(), then displaying the resulting XRGB8888 framebuffer.
- */
-static void
-capture_sw_converted_ref_crc(data_t *data, igt_output_t *output,
-			     struct igt_fb *yuv_fb, igt_crc_t *crc /* out */)
-{
-	struct igt_fb rgb_ref_fb;
-	igt_plane_t *primary;
-	char *crc_str;
-	int ret;
-
-	primary = igt_output_get_plane(output, DRM_PLANE_TYPE_PRIMARY);
-
-	/* Convert YUV fb to XRGB8888 in software (uses igt_ycbcr_to_rgb_matrix) */
-	igt_fb_convert(&rgb_ref_fb, yuv_fb, DRM_FORMAT_XRGB8888,
-		       DRM_FORMAT_MOD_LINEAR);
-
-	igt_plane_set_fb(primary, &rgb_ref_fb);
-	ret = igt_display_try_commit_atomic(&data->display, 0, NULL);
-	igt_assert(!ret);
-
-	igt_wait_for_vblank(primary->crtc);
-	igt_pipe_crc_collect_crc(data->pipe_crc, crc);
-
-	igt_plane_set_fb(primary, NULL);
-	igt_display_commit_atomic(&data->display, 0, NULL);
-
-	igt_remove_fb(data->drm_fd, &rgb_ref_fb);
-
-	crc_str = igt_crc_to_string(crc);
-	igt_debug("CRC for SW-converted reference fb: %s\n", crc_str);
-	free(crc_str);
-}
-
-static void test_plane_fixed_matrix_colorops(data_t *data, igt_crtc_t *crtc,
-					     const color_t *fb_colors,
-					     kms_colorop_t *colorops[])
-{
-	igt_output_t *output = data->output;
-	drmModeModeInfo *mode = data->mode;
-	igt_crc_t ref_crc;
-	struct igt_fb yuv_fb;
-	enum igt_color_encoding encoding;
-	enum igt_color_range range;
-
-	igt_assert(colorops[0]);
-	igt_assert_eq(colorops[0]->type, KMS_COLOROP_FIXED_MATRIX);
-
-	encoding = colorops[0]->fixed_matrix_info.encoding;
-	range = colorops[0]->fixed_matrix_info.range;
-
-	igt_assert(igt_create_fb_with_bo_size(data->drm_fd,
-					      mode->hdisplay,
-					      mode->vdisplay,
-					      DRM_FORMAT_YUYV,
-					      DRM_FORMAT_MOD_LINEAR,
-					      encoding, range,
-					      &yuv_fb, 0, 0));
-	paint_rectangles(data, mode, fb_colors, &yuv_fb);
-
-	capture_sw_converted_ref_crc(data, output, &yuv_fb, &ref_crc);
-	igt_remove_fb(data->drm_fd, &yuv_fb);
-
-	test_colorops_on_planes(data, crtc, fb_colors, &ref_crc, colorops,
-				DRM_FORMAT_YUYV);
-}
-
 /**
  * SUBTEST: plane-fixed-matrix-%s
  * Description: Test FIXED_MATRIX colorop for color space conversion: %arg[1].
@@ -616,17 +716,24 @@ run_tests_for_fixed_matrix(data_t *data)
 					   fixed_matrix_tests[i].name) {
 			for_each_crtc_with_single_output(&data->display, crtc,
 							 output) {
+				struct igt_fb primary_fb = {};
+
 				data->output = output;
 
-				if (!crtc_output_combo_valid(data, crtc))
+				if (!crtc_has_test_plane(crtc, DRM_FORMAT_YUYV) ||
+				    !crtc_output_combo_valid(data, crtc))
 					continue;
 
-				test_setup(data, crtc);
+				test_setup(data, crtc, &primary_fb);
 
-				test_plane_fixed_matrix_colorops(data, crtc,
-								 fixed_matrix_tests[i].fb_colors,
-								 fixed_matrix_tests[i].colorops);
-				test_cleanup(data);
+				/* No reference CRC: YUV results are not CRC-compared. */
+				test_colorops_on_planes(data, crtc,
+							fixed_matrix_tests[i].fb_colors,
+							NULL, 0,
+							fixed_matrix_tests[i].colorops,
+							DRM_FORMAT_YUYV,
+							&primary_fb);
+				test_cleanup(data, &primary_fb);
 			}
 		}
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

