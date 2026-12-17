Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A4F606A332
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PYTqiMAI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BA7B10EC2D;
	Thu, 17 Dec 2026 16:58:32 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE74A113250
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:56:23 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9243262d34fso23396826d6.0
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797526583; x=1798131383;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Eso5J42CyLw4/m3qT/WstWESluarn9H1YbAt+g3MGPU=;
 b=PYTqiMAILEJSCk4PgGpoflZXAXAKslg6GxzaA8+hp2I+OWv0ELZw4V+fq64YbG0VqN
 +pWZIZIEif472fuf2uFmf45JvAscmDUea9jAyonO2NkZUZOd+LgCzR1OPmCHzoIAK8uH
 O64a4Diu4tEwQGj1BrjKVsvPEJDyp1dL1zVeOllqC24aHi9zLD0rekLGjo+mYqtuuF/t
 zRb7Jf/V/fns7JFz03rusadOJtsPJ/4uFO2WXGxz36eEiCGQZKFXoCYR51kzWlLvHhN1
 WxbrrNHoIiQA+iinDH4G9VwFx+hWV0wMMaa2zNWE8NqcHsLnGBStjmUqDp/iC3ia5O9J
 Ru+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797526583; x=1798131383;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Eso5J42CyLw4/m3qT/WstWESluarn9H1YbAt+g3MGPU=;
 b=vyypd5sKz/hN7HLVjEeysA87mMKyDbkHs6q0pTpk/4HdbFRn0c/qUoxmBmH9DT4ZRc
 I2fXwi6+7dcr9cSw18iAiyTRvFxvLls/Wp15Tk6t6OSXDBtIT0rOwpicLZuuKNMb9xC7
 A7bQJSefwZ9A6NchzwKcOvXeIbDLOyUBMNPDT4LHjlwFotvELbUn3VLZ0E6kLCUVUqtw
 S18s4TZWw8c2KXr/dczjvkKOON+n3r5nm+eYo3pFcLe/VbPXfTHiZl6AATPpJ9070NYC
 PKcYRGaIGE3DkaxKUXd9EJNaxDZK8TOoyED9LdrJwjiXRSWIQKdNxwDZZgFltaWqrBky
 l7oA==
X-Gm-Message-State: AB4q+uF61CE0UEvCu6IRYnOSETLeXP4jakztLcL2J/fxt1CQNSSpQenI
 vdE7clxec8sUJlXuisYwf+oPouWHf4ISu0mynffPLpZRRZEjdzps4xQWSeuJ0nMT4swoLOFyJ/F
 IW1LMbghYX1QXNWY/t4hH+b9CI07QFH7eLASvLOPtOWHq57IXqKzO6yFrbdagOAG81A7uenpfOp
 lSC+HosjmVbSZQ1CQ2Q2ZDjBSONF2/bsDGuunXvy7TEfZ8MyZnHUMyw9HkTSAxuFHC0Q4=
X-Received: from qkgt13.prod.google.com ([2002:a05:620a:b0d:b0:94e:49e3:9dbb])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:19a2:b0:947:af55:40d8 with SMTP id
 af79cd13be357-94f11b007d1mr424477885a.9.1797526582512; 
 Thu, 17 Dec 2026 08:56:22 -0800 (PST)
Date: Thu, 17 Dec 2026 11:56:17 -0500
In-Reply-To: <20261217165618.1354888-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217165618.1354888-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217165618.1354888-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/3] tests/intel/kms_flip_scaled_crc: Enable linear
 subtests on non-Intel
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ten linear subtests in kms_flip_scaled_crc use standard KMS atomic
properties and pipe CRC, while the Intel tiled and CCS subtests already
skip on non-Intel drivers via igt_display_has_format_mod().

Open the DRM driver with DRIVER_ANY and guard Intel-specific display
version checks (gen >= 9, gen < 11 mode size, gen >= 35 linear
REFLECT_X) behind is_intel_device(). Drop the plane-less modeset commit
so set_lut() commits together with small_fb on drivers that reject an
active CRTC without a primary plane (such as amdgpu and mxsfb). Gate
IGT_PLANE_SCALING_FILTER and IGT_PLANE_ROTATION usage on plane property
and enum support, skip before FB setup when the primary plane lacks the
requested rotation, skip non-Intel -EINVAL only on commits that scale,
advance past unconnected CRTCs until a valid CRTC/output combo runs,
and break after the first default-mode output to avoid duplicate
dynamic subtest names.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_flip_scaled_crc.c | 63 ++++++++++++++++++++++---------
 1 file changed, 45 insertions(+), 18 deletions(-)

diff --git a/tests/intel/kms_flip_scaled_crc.c b/tests/intel/kms_flip_scaled_crc.c
index 63eed5c1d..18a2548ce 100644
--- a/tests/intel/kms_flip_scaled_crc.c
+++ b/tests/intel/kms_flip_scaled_crc.c
@@ -792,22 +792,23 @@ static void test_flip_to_scaled(data_t *data, uint32_t index,
 
 	primary = igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
 
-	if (data->gen >= 11) {
+	if (is_intel_device(data->drm_fd) && data->gen >= 11)
 		igt_assert_f(igt_plane_has_prop(primary, IGT_PLANE_SCALING_FILTER),
 			     "Plane scaling filter prop not supported!\n");
+
+	if (igt_plane_has_prop(primary, IGT_PLANE_SCALING_FILTER))
 		igt_plane_set_prop_enum(primary, IGT_PLANE_SCALING_FILTER,
 					kmstest_scaling_filter_str(flags));
-	} else {
-		igt_debug("Plane scaling filter prop not supported on gen < 11, running with default\n");
-	}
+	else
+		igt_debug("Plane scaling filter prop not supported, running with default\n");
 
 	igt_skip_on_f(!igt_plane_has_format_mod(primary, data->small_fb.drm_format, data->small_fb.modifier) ||
 		      !igt_plane_has_format_mod(primary, data->big_fb.drm_format,
 		      data->big_fb.modifier), "No requested format/modifier on pipe %s\n",
 		      igt_crtc_name(crtc));
 
+	/* Committed with the primary fb below: some drivers reject a CRTC without one. */
 	set_lut(data, crtc);
-	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
 
 	data->pipe_crc = igt_crtc_crc_new(crtc,
 					  IGT_PIPE_CRC_SOURCE_AUTO);
@@ -816,8 +817,9 @@ static void test_flip_to_scaled(data_t *data, uint32_t index,
 	igt_plane_set_fb(primary, &data->small_fb);
 	igt_plane_set_size(primary, data->attemptmodewidth,
 			   data->attemptmodeheight);
-	igt_plane_set_rotation(primary,
-			       flip_scenario_test[index].firstrotation);
+	if (igt_plane_has_prop(primary, IGT_PLANE_ROTATION))
+		igt_plane_set_rotation(primary,
+				       flip_scenario_test[index].firstrotation);
 	ret = igt_display_try_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
 
 	igt_skip_on_f(ret == -ERANGE, "Platform scaling limits exceeded, skipping.\n");
@@ -826,6 +828,9 @@ static void test_flip_to_scaled(data_t *data, uint32_t index,
 	igt_skip_on_f((ret == -EINVAL) &&
 		      (flip_scenario_test[index].firstrotation != IGT_ROTATION_0),
 		      "Unsupported rotation\n");
+	igt_skip_on_f(ret == -EINVAL && !is_intel_device(data->drm_fd) &&
+		      flip_scenario_test[index].firstmultiplier != 1.0,
+		      "Unsupported scaling factor, skipping.\n");
 	igt_assert_eq(ret, 0);
 
 	igt_pipe_crc_start(data->pipe_crc);
@@ -834,8 +839,9 @@ static void test_flip_to_scaled(data_t *data, uint32_t index,
 	igt_plane_set_fb(primary, &data->big_fb);
 	igt_plane_set_size(primary, data->attemptmodewidth,
 			   data->attemptmodeheight);
-	igt_plane_set_rotation(primary,
-			       flip_scenario_test[index].secondrotation);
+	if (igt_plane_has_prop(primary, IGT_PLANE_ROTATION))
+		igt_plane_set_rotation(primary,
+				       flip_scenario_test[index].secondrotation);
 	ret = igt_display_try_commit_atomic(&data->display,
 					    DRM_MODE_ATOMIC_ALLOW_MODESET  |
 					    DRM_MODE_PAGE_FLIP_EVENT, NULL);
@@ -846,6 +852,9 @@ static void test_flip_to_scaled(data_t *data, uint32_t index,
 	igt_skip_on_f((ret == -EINVAL) &&
 		      (flip_scenario_test[index].secondrotation != IGT_ROTATION_0),
 		      "Unsupported rotation\n");
+	igt_skip_on_f(ret == -EINVAL && !is_intel_device(data->drm_fd) &&
+		      flip_scenario_test[index].secondmultiplier != 1.0,
+		      "Unsupported scaling factor, skipping.\n");
 	igt_assert_eq(ret, 0);
 
 	igt_assert(read(data->drm_fd, &ev, sizeof(ev)) == sizeof(ev));
@@ -883,17 +892,28 @@ static drmModeModeInfoPtr find_mode(data_t *data, igt_output_t *output)
 }
 
 static void run_tests(data_t *data, uint32_t index, igt_crtc_t *crtc,
-		      igt_output_t * output, drmModeModeInfoPtr modetoset)
+		      igt_output_t *output, drmModeModeInfoPtr modetoset)
 {
+	igt_plane_t *primary = igt_crtc_get_plane_type(crtc,
+						       DRM_PLANE_TYPE_PRIMARY);
+
+	igt_skip_on_f(!igt_plane_has_rotation(primary,
+					      flip_scenario_test[index].firstrotation) ||
+		      !igt_plane_has_rotation(primary,
+					      flip_scenario_test[index].secondrotation),
+		      "Unsupported rotation\n");
+
 	test_flip_to_scaled(data, index, crtc,
 			    output, modetoset, 0);
 
 	/*
 	 * test Nearest Neighbor filter. For scaler indexes see
 	 * scaling_filter_names structure in igt_kms.c
-	 * Platform scaling filter property is supported only gen >= 11.
 	 */
-	if (data->gen >= 11)
+	if (igt_plane_has_prop(primary, IGT_PLANE_SCALING_FILTER) &&
+	    (is_intel_device(data->drm_fd) ||
+	     igt_plane_try_prop_enum(primary, IGT_PLANE_SCALING_FILTER,
+				     kmstest_scaling_filter_str(1))))
 		test_flip_to_scaled(data, index,
 				    crtc, output,
 				    modetoset, 1);
@@ -907,15 +927,17 @@ int igt_main()
 	drmModeModeInfoPtr modetoset = NULL;
 
 	igt_fixture() {
-		data.drm_fd = drm_open_driver_master(DRIVER_INTEL | DRIVER_XE);
-		data.gen = intel_display_ver(intel_get_drm_devid(data.drm_fd));
-		igt_require(data.gen >= 9);
+		data.drm_fd = drm_open_driver_master(DRIVER_ANY);
+		if (is_intel_device(data.drm_fd)) {
+			data.gen = intel_display_ver(intel_get_drm_devid(data.drm_fd));
+			igt_require(data.gen >= 9);
+		}
 		igt_display_require(&data.display, data.drm_fd);
 		igt_require(data.display.is_atomic);
 		igt_require_pipe_crc(data.drm_fd);
 		kmstest_set_vt_graphics_mode();
 
-		if (data.gen < 11) {
+		if (is_intel_device(data.drm_fd) && data.gen < 11) {
 			data.attemptmodewidth = 640;
 			data.attemptmodeheight = 480;
 		} else {
@@ -935,7 +957,8 @@ int igt_main()
 							       flip_scenario_test[index].secondformat,
 							       flip_scenario_test[index].secondmodifier));
 
-			if (flip_scenario_test[index].secondmodifier == DRM_FORMAT_MOD_LINEAR &&
+			if (is_intel_device(data.drm_fd) &&
+			    flip_scenario_test[index].secondmodifier == DRM_FORMAT_MOD_LINEAR &&
 			    flip_scenario_test[index].secondrotation & IGT_REFLECT_X)
 				igt_require_f(data.gen >= 35,
 					      "Linear fb with REFLECT_X unsupported\n");
@@ -978,6 +1001,7 @@ int igt_main()
 							continue;
 
 						modetoset = NULL;
+						found = true;
 						igt_dynamic_f("pipe-%s-default-mode",
 							      igt_crtc_name(crtc))
 							run_tests(&data,
@@ -985,9 +1009,12 @@ int igt_main()
 								  crtc,
 								  output,
 								  modetoset);
+						break;
 					}
 				}
-				break;
+				/* Test only the first CRTC that has a valid output. */
+				if (found)
+					break;
 			}
 		}
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

