Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B562E606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH5R3FtA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6817510E1A0;
	Fri, 11 Dec 2026 19:14:37 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D2A010EEA7
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:08:46 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d2f5f1e1dso15156911cf.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:08:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016125; x=1797620925;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=R8JgF2zNaJ4NHitew0bVZR8Mxu3JFObru5Gdlid6/9c=;
 b=qH5R3FtAvYlzQOMnHCKBpHC+WYNLQf1PZ99vYn4q/O7/MNZtuQb7raZ7/oP1j9esKZ
 avgw7zjO1pduiyOjBI3kFuec8M5lMLMIEGznoEBj/2okrw5ZF3kIQroI6X9ctLnaxa4b
 0itL9eGG8H2oT0ZoqpWPYYaJV+qDEIe1TL0RU0EgASnSRcrRh3Fu1Nb4A1d0H/U2wQId
 Pbq7oB4s0hb9yfnil49Dc2bAQJi5h7hnyybHw3vfMrlD1h3RD/JG+pihr/c0wvZ3PzU/
 aUW7Dku2CwuVXXQbXm2mwBxNoQix9Fdi7sdiA/AeW0qWv2xpYO+rnyK8Znq0iNtlQ0Kx
 7iPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016125; x=1797620925;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R8JgF2zNaJ4NHitew0bVZR8Mxu3JFObru5Gdlid6/9c=;
 b=vpGn+pgofE4bas3xf1aLpBxz3LTN/QlAaV1nL0a12pQEbEGfuCdSsAAyKtuZRg1jx2
 XHyM+/ldge8iydlVcLWJi0iZKJ8XthfP1GnGML7aLdJrduzLn7DGQZRv/mEE0ISU8puW
 e2TKmxhGfXBsGgTMMW+2TWVtZPcb83JgwsF4Ze3xVXo+SaEC6FLmRdDqj3mAR3xQJjF5
 HB3UInwpPOMgLqhWLnaPvCGzXM4z/W4BWePS7t+/wecq4Hb373z2HifZlwkGLR8w+tJd
 4xCaKhPnL16xJr766DBgk3r9ao9rCPvrSMe4j3GChTOeUeWQEnurNEfIJUUbS/dvzYdr
 l00w==
X-Gm-Message-State: APuU4Z/oc2HOCohXuQRjW3GfzizZcub7zRTURqQkXVU1zBtjYkib8/ky
 lW/wqKl4FeLJ8Km4RPl04gdDZ4paMs4U+NXSHjKcjb+hsmz15tcsH2Bbh6FSRhw5fOZnFfIELXH
 jhhX35y0ncIX0uID6XdSF2AiZHqP/UZ+ujCbo+dW3dXgil4Fh2h8hZLk74Jqzt9GsJHb/eMf+tH
 sYzAOZv4Uqhkf8jfLGIwVojWckj0xKgjfPYwfZn6CXjE9h/nApPsLfLj6j12sOW71nsq4=
X-Received: from qtxj8.prod.google.com ([2002:a05:622a:388:b0:556:82e7:da5b])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5a46:0:b0:535:80b:9911 with SMTP id
 d75a77b69052e-55e990eeaa4mr58633901cf.24.1797016125028; 
 Fri, 11 Dec 2026 11:08:45 -0800 (PST)
Date: Fri, 11 Dec 2026 14:08:42 -0500
In-Reply-To: <20261211190843.2451540-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210154922.1710566-1-markyacoub@google.com>
 <20261211190843.2451540-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190843.2451540-2-markyacoub@google.com>
Subject: [PATCH i-g-t v2 1/2] tests/kms_rotation_crc: Scope Intel-only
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

