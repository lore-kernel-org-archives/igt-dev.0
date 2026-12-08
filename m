Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA51D606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PZ01j2Sw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6751010EB2E;
	Tue,  8 Dec 2026 21:05:24 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC94610EB4D
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:01:28 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-949b0d3232fso44736685a.1
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796763688; x=1797368488;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mCd9VdpmX8mPvls5sPrEN/Q8fRe3KK3YiWydQbbTMpo=;
 b=PZ01j2Sw6oyLlmcPNIkIuBF/LtwimRhNgXBv6/A/jJfS46g3S8+Tk3ienYZSMKZwkc
 y/M2DSSb+zenvSjHVWZgI9Mo14cm3AWwjaI+1YMVr2IQMPj4qt5qQTla4b/kvw2vbDAL
 TgDJqr31WTHOoV0bzIYTYLih8dpYrZhz+bnDELxwTa/PMwnoFYrE5x6AxWioDcDWyQ64
 sVwUllh4Ea8sHqv0Dp/JEQirpKhf/zCGj27aSO2xbnSsHRABwzf+9AedbkG/RgbTT1Vo
 mOuquvIBEzQ+Z3WAGEs6V87QH6VVyZnXFgl/HR7gMml8p2Szbg5sULp7iZVBmq5gN9+V
 KZog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763688; x=1797368488;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mCd9VdpmX8mPvls5sPrEN/Q8fRe3KK3YiWydQbbTMpo=;
 b=M+yozQ9C8rs+1XI0OZ92qY+b8kLbQbjvJ7PilW4zJZi3/8hO1jb9XYwRt4bSJ062TQ
 r+ZNg1VAohrdxaxhcpbUIZK0ckKM2J+L7LBrzz6yaC0x81QYL5u1f1Mb+EoC+QiOdxTi
 UUA4Xp6OrMkBv/uJ1/lcydULLYa+RWdmuk44Y7yeBtuCbyqbPR7X92F3ZBS9sYCb/3J3
 DjEythp6UVltcWiOXrw3kDPPX8TpzS/l9LRWKFhdSOMZW5dJ1ISTGZnGrMk4VRp0HbTs
 refD3QcTHb/WeOYj9R6SvjpGuYnKJFQoIQxhbs2Fw91Mv2MUUqI0E7FYRA2oAmGRvRLp
 ghnQ==
X-Gm-Message-State: APuU4Z8dQRtcXBza/XhuToo1fgVbpzOOQIYP2hY09+nl9AmeM/BxfwJZ
 4dpix90CRLFU+KN2w8+84UEd5su0zWpVbhKisBt8g9NDZvcYCfIojBK7pHETo8bQ0bndmBHiIed
 G9JNOK75y5+GeS/jcIFrv3p8zaxBCbaeG2bP9xvBLxFpv+pcyzTWv/gWWfFhIQTJGnbJ0Yew1Tz
 AlGKVSkC5XrdPMrj7m0MLqW+5UL/5ZUiPQC6IffoKB4+Ch9yBXj0rePtyV24I/Ay3oVt4=
X-Received: from qknuk2.prod.google.com ([2002:a05:620a:6cc2:b0:945:f1d2:bb31])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1713:b0:93c:2c0e:7ac with SMTP id
 af79cd13be357-94ac2e9bde9mr134871385a.53.1796763687263; 
 Tue, 08 Dec 2026 13:01:27 -0800 (PST)
Date: Tue,  8 Dec 2026 16:01:23 -0500
In-Reply-To: <20261208210124.1709674-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208210124.1709674-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208210124.1709674-3-markyacoub@google.com>
Subject: [PATCH i-g-t v3 2/3] tests/kms_plane_multiple: Fix FB leaks, seed,
 and latent 2-display bugs
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Mark Yacoub <markyacoub@google.com>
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
  framebuffers and leaving pipe_crc1 started. Guard igt_pipe_crc_stop()
  against NULL when a dynamic subtest is skipped or filtered out, and
  only commit when active framebuffers remain.
- test_plane_position_2_display() never seeded srand() or logged the
  seed, ignoring --seed on 2x-* subtests.
- Pass the plane array explicitly into create_fb_for_mode_position()
  instead of reading data->plane1[i]->type, and pass fb instead of
  &fb[primary->index] (both latent bugs that only worked because IGT
  keeps the primary plane at index 0).

v2:
- Unify test_fini() and test_fini_2_display() and run cleanup after
  igt_dynamic_f() in run_test() so single-display skips/failures do not
  leak framebuffers or open pipe CRC fds either.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_plane_multiple.c | 110 ++++++++++++++++++++++---------------
 1 file changed, 67 insertions(+), 43 deletions(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index bfe6001e9..021e10ed6 100644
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
+
+	if (data->pipe_crc1)
+		igt_pipe_crc_stop(data->pipe_crc1);
+	if (data->pipe_crc2)
+		igt_pipe_crc_stop(data->pipe_crc2);
 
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
+	if (need_commit)
+		igt_display_commit2(&data->display, COMMIT_ATOMIC);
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
@@ -192,7 +232,7 @@ create_fb_for_mode_position(data_t *data, igt_output_t *output, drmModeModeInfo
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
-
-	free(data->plane1);
-	free(data->plane2);
-	data->plane1 = NULL;
-	data->plane2 = NULL;
-
-	free(data->fb1);
-	free(data->fb2);
-	data->fb1 = NULL;
-	data->fb2 = NULL;
 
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

