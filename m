Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CE7606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ctKDKOpd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 190D510EAD6;
	Sat, 12 Dec 2026 00:26:49 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6084210EF99
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:20:46 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921dafa1ce6so27209316d6.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034845; x=1797639645;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=R8JgF2zNaJ4NHitew0bVZR8Mxu3JFObru5Gdlid6/9c=;
 b=ctKDKOpdCkdEfYF1IHxDDQPsvwqEW4lf12lqD4zmpCKf7UlVzCdO41h37uSVGVeIkn
 nwd/i5+tbIh9N5DpDdiAVDxdD39nKgoGDrW3DTjJ24Yg1WhdAOyk7pzy2MTAbCnCEHwI
 0lQUGFyyRyBPy5jwEN8buNJns9LWMCElSh8cSRteQIn263cvEpANI1NXECj6PmQ3c0Dx
 U4EZqXjP4TAg3AaTzVMPst2ddsxb+GMoLp8J0oR3lVppZy6XsbHdjcRfnS8kMX28OFHK
 q7Af1Ob2ezH7tra5hjrNkyGucuezCUNICts0SOIrmZjlaYTfy/n0H93AmlOgOtexNr1b
 L+YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034845; x=1797639645;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R8JgF2zNaJ4NHitew0bVZR8Mxu3JFObru5Gdlid6/9c=;
 b=WoExmhIKSDQHWLnnNsz8J8yU8x1ZrD73l2c5LgJwbwh45t33na5WbzpE/dSu84RVgZ
 80zHG84w+03YAdqVoryprgDKHQCg/BYNPhvtOBFp5lVgb9suWOXRct2KVJyqW8iSf12L
 PLo46L9JHjP5Byo+0vhzRQx2pSkqEFwX56wn2RIVw5bOepDtvdRqiamuwDjqHC+UkYft
 m84ao6HqCIx+WRp7+gIU76RQ7QWMabD7s+DDHzzNsbvPWf92g+GHGiyB+1OMVV5RUQP4
 oQWEv8TsbpFpIynup4CoYr8HEzD4M+5+kO/nnCc3KV1rQyzXabHboqeaTQUFJjqxAyac
 Q61Q==
X-Gm-Message-State: AB4q+uGmrHWxflbW+uRKin/pxTSrZFm4t0QIYtpjhj64hJ4yNWQ2UACT
 3kO2k8V4xiHERapIRjT4Vh3F5csGumhMNqjgFD8O3U03zyOgdr7A0q/U5x2fsV1ylUCir/20Pre
 oJ1EV2C5mX+PLe8W/0jxdAZEd3DjW+9Tmxi0llEFQnnlfvCd/2s5NF7lsQDaIPEW04AX/TpyBIL
 bFXjpuxs/GITCuQLUj69VC5RztAmjGEoQF16pBmR8CS4cIAn0W76oUwpIzbYjxzDegAoM=
X-Received: from qvbke30.prod.google.com
 ([2002:a05:6214:301e:b0:921:7cb0:b072])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:449f:b0:921:e1a3:6b73 with SMTP id
 6a1803df08f44-923f5e43e42mr6346936d6.24.1797034845070; 
 Fri, 11 Dec 2026 16:20:45 -0800 (PST)
Date: Fri, 11 Dec 2026 19:20:42 -0500
In-Reply-To: <20261212002043.4118429-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212002043.4118429-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212002043.4118429-2-markyacoub@google.com>
Subject: [PATCH i-g-t v4 1/2] tests/kms_rotation_crc: Scope Intel-only
 requirements to Intel subtests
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

Three places in kms_rotation_crc leak Intel-only assumptions onto
non-Intel drivers:

1. prepare_fbs() forces I915_FORMAT_MOD_Y_TILED whenever testing 90 or
   270 degree rotation without an explicit override_modifier. Non-Intel
   drivers do not support Intel Y-tiling, so 90/270 rotation subtests
   skip on igt_display_has_format_mod() even when the plane advertises
   90/270 rotation support. Only apply the Y-tiling fallback on Intel
   devices so non-Intel drivers keep the default linear modifier. Note
   that drivers advertising 90/270 rotation only for specific formats
   or modifiers (such as msm DPU inline rotation on UBWC NV12) will now
   move from skip to fail on XRGB8888/linear.
2. The reflect_x_subtests loop places igt_require_intel() in a top-level
   igt_fixture() outside an igt_subtest_group, which executes for every
   subtest in the binary and skips later driver-agnostic subtests such
   as rotation-with-cursor-movement on non-Intel drivers. Move
   igt_require_intel() inside the reflect-x igt_subtest_f() body, and
   hoist the cursor capability skip in test_rotation_with_cursor_movement()
   before CRTC/FB setup so skipping does not leak ref_fb, hw_fb, or
   pipe_crc.
3. bad-pixel-format and bad-tiling test Intel gen9+/gen11+ format and
   tiling restrictions under 90 degree rotation. Add igt_require_intel()
   to both so non-Intel drivers that accept RGB565 do not fail them.

v2:
- Note the skip-to-fail behavior on non-Intel drivers that restrict
  90/270 rotation to specific modifiers/formats (Gil Dekel).
- Hoist the cursor size capability check in
  test_rotation_with_cursor_movement() above prepare_crtc() and FB
  creation so skipping does not leak FBs (Gil Dekel).

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Gil Dekel <gildekel@google.com>
---
 tests/kms_rotation_crc.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/tests/kms_rotation_crc.c b/tests/kms_rotation_crc.c
index a01aac78f..f8d77c7c8 100644
--- a/tests/kms_rotation_crc.c
+++ b/tests/kms_rotation_crc.c
@@ -463,7 +463,8 @@ static void prepare_fbs(data_t *data, igt_output_t *output,
 	 * frame can fit in
 	 */
 	if (igt_rotation_90_or_270(data->rotation)) {
-		modifier = data->override_modifier ?: I915_FORMAT_MOD_Y_TILED;
+		if (is_intel_device(data->gfx_fd))
+			modifier = data->override_modifier ?: I915_FORMAT_MOD_Y_TILED;
 
 		igt_swap(w, h);
 	}
@@ -1277,6 +1278,10 @@ static int test_rotation_with_cursor_movement(data_t *data, igt_crtc_t *crtc)
 		tested++;
 		igt_dynamic_f("pipe-%s-%s", igt_crtc_name(crtc),
 			      igt_output_name(output)) {
+			do_or_die(drmGetCap(display->drm_fd, DRM_CAP_CURSOR_WIDTH, &cur_w));
+			do_or_die(drmGetCap(display->drm_fd, DRM_CAP_CURSOR_HEIGHT, &cur_h));
+			igt_skip_on(cur_w <= 64 && cur_h <= 64);
+
 			prepare_crtc(data, output, crtc, primary, true);
 
 			igt_create_fb(data->gfx_fd, mode->hdisplay, mode->vdisplay,
@@ -1287,10 +1292,6 @@ static int test_rotation_with_cursor_movement(data_t *data, igt_crtc_t *crtc)
 				      DRM_FORMAT_XRGB8888, DRM_FORMAT_MOD_LINEAR, &hw_fb);
 			paint_triangle(data, IGT_ROTATION_0, &hw_fb);
 
-			do_or_die(drmGetCap(display->drm_fd, DRM_CAP_CURSOR_WIDTH, &cur_w));
-			do_or_die(drmGetCap(display->drm_fd, DRM_CAP_CURSOR_HEIGHT, &cur_h));
-
-			igt_skip_on(cur_w <= 64 && cur_h <= 64);
 			igt_create_color_fb(data->gfx_fd, cur_w, cur_h,
 					    DRM_FORMAT_ARGB8888, DRM_FORMAT_MOD_LINEAR,
 					    1.0, 1.0, 1.0, &cursor_fb);
@@ -1470,6 +1471,7 @@ int igt_main_args("", long_opts, help_str, opt_handler, &data)
 
 	igt_describe("Checking unsupported pixel format for gen9+ with 90 degree of rotation");
 	igt_subtest_f("bad-pixel-format") {
+		igt_require_intel(data.gfx_fd);
 		 /* gen11 enables RGB565 rotation for 90/270 degrees.
 		  * so apart from this, any other gen11+ pixel format
 		  * can be used which doesn't support 90/270 degree
@@ -1482,6 +1484,7 @@ int igt_main_args("", long_opts, help_str, opt_handler, &data)
 
 	igt_describe("Checking unsupported tiling for gen9+ with 90 degree of rotation");
 	igt_subtest_f("bad-tiling") {
+		igt_require_intel(data.gfx_fd);
 		data.rotation = IGT_ROTATION_90;
 		data.override_modifier = I915_FORMAT_MOD_X_TILED;
 		test_plane_rotation(&data, DRM_PLANE_TYPE_PRIMARY, true);
@@ -1490,12 +1493,10 @@ int igt_main_args("", long_opts, help_str, opt_handler, &data)
 
 	igt_describe("Tiling and Rotation test for gen 10+ for primary plane");
 	for (reflect_x = reflect_x_subtests; reflect_x->modifier; reflect_x++) {
-		igt_fixture()
-			igt_require_intel(data.gfx_fd);
-
 		igt_subtest_f("primary-%s-tiled-reflect-x-%s",
 			      igt_fb_modifier_name(reflect_x->modifier),
 			      igt_plane_rotation_name(reflect_x->rot)) {
+			igt_require_intel(data.gfx_fd);
 			data.rotation = (IGT_REFLECT_X | reflect_x->rot);
 			data.override_modifier = reflect_x->modifier;
 			test_plane_rotation(&data, DRM_PLANE_TYPE_PRIMARY, false);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

