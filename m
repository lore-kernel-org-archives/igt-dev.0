Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35A9606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RFUqYdo3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79A28113557;
	Fri, 11 Dec 2026 19:56:12 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15A66112A08
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:54:07 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-537548d4bc0so32227631cf.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797018846; x=1797623646;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=R8JgF2zNaJ4NHitew0bVZR8Mxu3JFObru5Gdlid6/9c=;
 b=RFUqYdo3IUDn9w7DMOBfqHXIa8vKUxiPtGn8i3aYPOTWCyyeCzHl0FOKuVrSdJdJjE
 KvR5psFANY04qMBcgXW4YvH0r65x+2iGPTWfhAk04nif+CKGM16rPF0cUZG3cI4u1a+w
 JJQKsa0i0KOGwgAHyVh8gBAuw5DJaS16G9QpomUXVxVsSIs+NwyArE15qoZMQS5GsoD/
 24nASZ0W8on9tlEVZsPYUkYgKEOR/U5uwkFcVODJInzGr1HvCGwdfpQw6DeVEqDzoO8r
 flCATQiPkQI7OokaRpCxX0uFEaVHmC0+A8J9klkRVkCVKgf+GOm7aowccprddS84eoNx
 Q5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797018846; x=1797623646;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R8JgF2zNaJ4NHitew0bVZR8Mxu3JFObru5Gdlid6/9c=;
 b=go8zwiRPtTvAUezjG9ky82gA5vdSqB98G860BPugFwZJZYroJ8vgKPf4e4tXujfeo7
 kwe9FUrG+ZPKpIi/scitalFRvSkibLGIZS/rvO2Ubw+bj18A92DCEwBslneFENA+sUED
 E0wGYlTpNiLLr/U4GMF7zWIJENkYZPlOTpxK4KObD8V1ifAkSnPJSrc4JtHwdYgeoa7+
 vSncbz78KKMsPUMzim2aQL1uMmaMYqpLivoYrF+LTfUOGSeNILwOf668rOWN/iPFETMq
 W8K1qt0N1iDEqugPIhsIooJlBxmZ67DtdNndKoJH02mxsMK8z46Cerefu8dryV1QMCUc
 F76A==
X-Gm-Message-State: APuU4Z/ZaEXst6qkGzXzK47EA02q5bSgbIsVpffiDl+9vDF6t8FKdN5j
 x/wUI6zT5viEQD/MyTDUP/m5qvkcwt+K/feaUx0/MxUKmdyK322v2rI3iZXe8MNf/mZpUbeJMgG
 XACYY3NNuBMh/kllHpIMsNz4zdXFyANHt+p1GBZMogRbK2E6ut0LtLcT4RpJs1BX+YUjO9X11BV
 QStigU8eL4r7vYZTtXqbqq/TFq+ZflR2neXq8MrqqZJUTjJxJwxSE0SO7mnJ7z00q8J+w=
X-Received: from qtbnq15.prod.google.com ([2002:a05:622a:7a0f:b0:549:37c7:1c4])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5a47:0:b0:535:2314:6280 with SMTP id
 d75a77b69052e-55e990e16dcmr62262941cf.17.1797018845711; 
 Fri, 11 Dec 2026 11:54:05 -0800 (PST)
Date: Fri, 11 Dec 2026 14:54:03 -0500
In-Reply-To: <20261211195404.2774667-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211195404.2774667-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211195404.2774667-2-markyacoub@google.com>
Subject: [PATCH i-g-t v3 1/2] tests/kms_rotation_crc: Scope Intel-only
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

