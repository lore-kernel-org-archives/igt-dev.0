Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F9D606A325
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yq4LnbVx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4179A10EED4;
	Fri, 11 Dec 2026 19:30:34 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EEA810EE94
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:19:24 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a37bdbae0so187881185a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016763; x=1797621563;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xqKCHar2vVF4z3tV8xjtJO3tbRdxMZTpIbj7FAwrIwo=;
 b=Yq4LnbVxgtN6FSmwE9OevpcAJlIHVtm6kzRRHFGGPyS58kl58OlwWzQ4jDLJeF9TZC
 gzpBVf6XKJuNVMPLKtKAlWlOGZk04J7rm2xlrzkl/Tqtxem35qGnkcm6YhRPt1gZ88cz
 irtChMyiMXMRQnYSAJGLmfQI2GykhrQu0PPk87WAiI6IW2Av4jn2AuxVTrNoF3NNaeNO
 KhcTs2rsN+c+oYXa+3iPqoRMeHExfW80uELjf1+RCMBckky0lGl3eO0ggDGvn/c8V/ZG
 WU6fPDW7ZvJsdFKiKR0/sdLtIwXbNjrLntvyY+fhhs9ljf95Y3JKyjZU/49PoQArGyqF
 dAUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016763; x=1797621563;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xqKCHar2vVF4z3tV8xjtJO3tbRdxMZTpIbj7FAwrIwo=;
 b=oaBFc/dE3wplFfiVaZC3PgZUNF2cZbFStlXkCaJV1CmTnSXPKYmBroyABEaMozp/KV
 Byh80pRofqvjHA58FQIAPw6lQMBY3x2ileoU8xUKRCnRz1OuSKjcJ7LjSeZI2nYNYMFB
 AaISU5x0IkFI2Gv15n/IxdTTLKcxnLNRxN35CdEJd3/TrU4g1xjm5vUJzhg2aD/MuCYx
 wBDs9PWoh2UpFBibmAU16v6rz3221yZJPpwYoqWfK4vknAER43ZGNUubo4wu1L9mweev
 rA0nt0dUFDpPGdsamBJwaJBn925Zvlic5Fz+XQ3NMzAd6IPxdDHUUP09/aNgelC33qsY
 cP8g==
X-Gm-Message-State: APuU4Z+EiDX1cpnFiM8tVnObiM6jh+EBGGY1lcHvHIfkODq01PyJFr83
 gaBYhisZLaObkmkdb8GeHvl73PJKycYkJ8CbhUMj+PAmmvE+d6Muc60N5XCAWbYgK49Gs7505n0
 W+kGxtNTAYfef0iYR7euYXGLAJLO3QiLT/QWtymMz9/IfroT2/W0gJplj/G+AeM5QjxNA+jq8eE
 Fea6lsjX57FkMzbq5vGsjBGmC7CF68W9ZKeV9yHvdpYCkKsTRb2tOqu0KAXErcGvDg44w=
X-Received: from qvbk4-n2.prod.google.com
 ([2002:a05:6214:61c4:20b0:921:d7e9:de10])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:3722:b0:93e:c12c:43ff with SMTP id
 af79cd13be357-94ae6e536abmr542073885a.76.1797016762957; 
 Fri, 11 Dec 2026 11:19:22 -0800 (PST)
Date: Fri, 11 Dec 2026 14:19:17 -0500
In-Reply-To: <20261211191918.2569150-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191918.2569150-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191918.2569150-3-markyacoub@google.com>
Subject: [PATCH i-g-t v5 2/3] tests/kms_plane_multiple: Fix FB leaks, seed,
 and latent 2-display bugs
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com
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

Fix framebuffer leaks and cleanup/seeding issues in kms_plane_multiple:

- get_reference_crc() stored its temporary FB in data->fb1[primary]
  and never removed it, leaking it on every call and clobbering fb1
  when called for the second display. Store it in data->ref_fb, remove
  it after collecting the reference CRC (including on commit skip), and
  detach/remove it in test_fini() if CRC collection or teardown aborts
  early.
- Unify test_fini() and test_fini_2_display() and run test_fini() after
  igt_dynamic_f() in both run_test() and run_2_display_test().
  Previously test_fini_2_display() freed fb1/fb2 without detaching
  planes or calling igt_remove_fb(), leaking all 2x-* framebuffers, and
  single-display skips or failures bypassed test_fini(), leaking
  framebuffers and leaving pipe_crc1 open. Drop the redundant
  igt_pipe_crc_stop() calls before igt_pipe_crc_free() (which handles
  NULL and closes crc_fd), and use igt_display_try_commit2() with
  igt_warn_on_f() when active framebuffers remain so a failed cleanup
  commit does not trigger igt_fail() outside a dynamic subtest.
- test_plane_position_2_display() never seeded srand() or logged the
  seed, ignoring --seed on 2x-* subtests.
- Pass the plane array explicitly into create_fb_for_mode_position()
  instead of reading data->plane1[i]->type, pass fb instead of
  &fb[primary->index], and paint the background from
  rect_x[primary->index]/rect_y[primary->index] (all latent bugs that
  only worked because IGT keeps the primary plane at index 0).

v5:
- Move ref_fb from a stack local in get_reference_crc() into data_t and
  clean it up in test_fini() so a siglongjmp failure during CRC
  collection or teardown commit does not leak or leave ref_fb active.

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
Reviewed-by: Gil Dekel <gildekel@google.com>
Tested-by: Gil Dekel <gildekel@google.com>
---
 tests/kms_plane_multiple.c | 111 ++++++++++++++++++++++---------------
 1 file changed, 67 insertions(+), 44 deletions(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index bfe6001e9..ac88b5546 100644
--- a/tests/kms_plane_multiple.c
+++ b/tests/kms_plane_multiple.c
@@ -89,6 +89,8 @@ typedef struct {
 	igt_pipe_crc_t *pipe_crc1, *pipe_crc2;
 	igt_plane_t **plane1, **plane2;
 	struct igt_fb *fb1, *fb2;
+	struct igt_fb ref_fb;
+	int n_planes;
 	int cursor_size;
 } data_t;
 
@@ -116,29 +118,58 @@ static void test_init(data_t *data, igt_crtc_t *crtc, int n_planes)
 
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
+	bool need_commit = data->ref_fb.fb_id != 0;
 
 	igt_pipe_crc_free(data->pipe_crc1);
+	igt_pipe_crc_free(data->pipe_crc2);
 	data->pipe_crc1 = NULL;
+	data->pipe_crc2 = NULL;
 
-	free(data->plane1);
-	data->plane1 = NULL;
+	for (int i = 0; !need_commit && i < data->n_planes; i++) {
+		if ((data->fb1 && data->fb1[i].fb_id) ||
+		    (data->fb2 && data->fb2[i].fb_id))
+			need_commit = true;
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
+	igt_remove_fb(data->drm_fd, &data->ref_fb);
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
@@ -149,29 +180,37 @@ get_reference_crc(data_t *data, igt_output_t *output, igt_crtc_t *crtc,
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
+			    &data->ref_fb);
 
-	igt_plane_set_fb(plane[primary->index], &data->fb1[primary->index]);
+	igt_plane_set_fb(primary, &data->ref_fb);
 
 	ret = igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
-	igt_skip_on(ret != 0);
+	if (ret != 0) {
+		igt_plane_set_fb(primary, NULL);
+		igt_output_set_crtc(output, NULL);
+		igt_remove_fb(data->drm_fd, &data->ref_fb);
+		igt_skip("Atomic commit failed with %d\n", ret);
+	}
 
 	igt_pipe_crc_collect_crc(pipe_crc, ref_crc);
+
+	igt_plane_set_fb(primary, NULL);
+	igt_output_set_crtc(output, NULL);
+	igt_display_commit2(&data->display, COMMIT_ATOMIC);
+	igt_remove_fb(data->drm_fd, &data->ref_fb);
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
@@ -187,12 +226,12 @@ create_fb_for_mode_position(data_t *data, igt_output_t *output, drmModeModeInfo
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
@@ -305,7 +344,7 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_t *color,
 	/* primary plane */
 	plane[primary->index] = primary;
 	create_fb_for_mode_position(data, output, mode, color, x, y,
-				    size, size, modifier, max_planes, &fb[primary->index]);
+				    size, size, modifier, max_planes, plane, fb);
 	igt_plane_set_fb(plane[primary->index], &fb[primary->index]);
 	free((void*)x);
 	free((void*)y);
@@ -355,7 +394,7 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
 	get_reference_crc(data, output,
 			  crtc,
 			  data->pipe_crc1, &blue,
-			  data->plane1, modifier, &data->ref_crc1);
+			  modifier, &data->ref_crc1);
 
 	/* Find out how many planes are allowed simultaneously */
 	do {
@@ -408,8 +447,6 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
 
 		i++;
 	}
-
-	test_fini(data, output, n_planes);
 }
 
 static void
@@ -449,29 +486,8 @@ static void test_init_2_display(data_t *data, igt_crtc_t *crtc1,
 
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
@@ -483,6 +499,12 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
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
@@ -499,11 +521,11 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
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
@@ -557,7 +579,7 @@ static void run_2_display_test(data_t *data, uint64_t modifier, const char *name
 							      crtc1, crtc2,
 							      output1, output2,
 							      modifier);
-			test_fini_2_display(data);
+			test_fini(data);
 		}
 	}
 }
@@ -584,6 +606,7 @@ static void run_test(data_t *data, uint64_t modifier, const char *name)
 					    crtc,
 					    output,
 					    modifier);
+		test_fini(data);
 	}
 }
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

