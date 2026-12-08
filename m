Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5815606A32D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fa65XN+k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C78C10E128;
	Tue,  8 Dec 2026 20:30:35 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B88AE10FE11
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:28:34 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921dd642509so1268036d6.0
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796761714; x=1797366514;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qvxi7KH7hF2P2q2wCBKWW6jDbiJ71rQUCI7W0qNYnW8=;
 b=Fa65XN+kBZcpw4E6b4rNXam6W0Y6FjT6IMAmJh+2qz8mtwJNMMjKGeI6v/xTCNmk7R
 B+1ApX3nrXDRoGqfd8NZ2mehTUt4RRBQZN0ObGHRDZmHxeS3+h2xCAPncW8DoP5V8tBY
 2Ej0zSxZ+V9RyEUm28wlaytZ+3a/WAhLGnzqv3sS+GBgjRcEFhfeglU0OjDxJGlsv9AY
 pMKVMPFlc87Wj+0ZCg+jUFicBU1ttC4+7vfAJ5NZGi5a0lXwOk0EYHtrvKN82VE29O6y
 vw+nMlDHVgqVzBfd91UrYAqaQPOXE4O5Fk5+oO4Z93ez4Nedortmtdb363fr7F/sORi+
 /s4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761714; x=1797366514;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qvxi7KH7hF2P2q2wCBKWW6jDbiJ71rQUCI7W0qNYnW8=;
 b=Nj8ZC2bsG2upXCZyM3elsQXTS+ed42KMM0Iw+8bPqEUHd6oxmpZs0tb3yiN/wMvOpK
 /0+yFX5RjRaFLqQT4ivYpt09kvVqqHRRFC7KYeeMewve3IdEgf7ImTeFbvfr3gn59eVu
 BSatYrdkYBMVrdZY5KYKcUbRLjLc/ETQxrdS9Plw++lSRTet7AaxnkZAlYDwGh2t8SGl
 jPakRtxckB5raoZFLAECmPlMrFfs0UVHmnExCi5WLnW8gcMe9b7IiXgh/E+mDRestzGE
 6a87wByMOHylggp4OkcsiU61UGNBWC+p4Vm8upG7GkkkPupV5hAEhpRgQ1kUPXeW0M43
 Qv7g==
X-Gm-Message-State: AB4q+uFaRG8PpTqwYacuuzwIgP7o+QTcHXjRXg5x8tWCjBURLcsZiTDD
 czF79hCd0Fd/dZra5XwIRTpF5l+jxWJdY7ODQkJjLasT30wulKyKCNvB8X5zCkvy5F7pFc7CKpw
 sS4eouD5oSAGsbK+7zHd/4acnDDni00e1PhWokhgXJzxnpVXNiE1/Z7PL4lviYb26h5U5G9rqCu
 50FdBGP7nuiBEXKobLheWbvkN7lhysnL1SROCjIJtC/pijaXojfveTH+6jUWFnzgOuI7E=
X-Received: from qvrt2.prod.google.com ([2002:a0c:ef02:0:b0:921:7e88:f30])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:1d2c:b0:921:7f62:ae41 with SMTP id
 6a1803df08f44-923c36e8ef5mr4521076d6.27.1796761713339; 
 Tue, 08 Dec 2026 12:28:33 -0800 (PST)
Date: Tue,  8 Dec 2026 15:28:30 -0500
In-Reply-To: <20261208202830.1358079-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208202830.1358079-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208202830.1358079-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/2] tests/kms_plane_multiple: Fix FB leaks, seed, and
 latent 2-display bugs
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

Fix framebuffer leaks and 2-display cleanup/seeding issues in
kms_plane_multiple:

- get_reference_crc() stored its temporary FB in data->fb1[primary]
  and never removed it, leaking it on every call and clobbering fb1
  when called for the second display. Use a local struct igt_fb and
  remove it after collecting the reference CRC (including on commit
  skip).
- test_fini_2_display() freed fb1 and fb2 without detaching planes or
  calling igt_remove_fb(), leaking all framebuffers created by 2x-*
  subtests. Also guard igt_pipe_crc_stop() against NULL when a dynamic
  subtest is skipped or filtered out.
- test_plane_position_2_display() never seeded srand() or logged the
  seed, ignoring --seed on 2x-* subtests.
- Pass the plane array explicitly into create_fb_for_mode_position()
  instead of reading data->plane1[i]->type, and pass fb instead of
  &fb[primary->index] (both latent bugs that only worked because IGT
  keeps the primary plane at index 0).

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_plane_multiple.c | 77 +++++++++++++++++++++++++++-----------
 1 file changed, 56 insertions(+), 21 deletions(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index bfe6001e9..3b459dc98 100644
--- a/tests/kms_plane_multiple.c
+++ b/tests/kms_plane_multiple.c
@@ -89,6 +89,7 @@ typedef struct {
 	igt_pipe_crc_t *pipe_crc1, *pipe_crc2;
 	igt_plane_t **plane1, **plane2;
 	struct igt_fb *fb1, *fb2;
+	int n_planes;
 	int cursor_size;
 } data_t;
 
@@ -116,6 +117,8 @@ static void test_init(data_t *data, igt_crtc_t *crtc, int n_planes)
 
 	data->fb1 = calloc(n_planes, sizeof(struct igt_fb));
 	igt_assert_f(data->fb1 != NULL, "Failed to allocate memory for FBs\n");
+
+	data->n_planes = n_planes;
 }
 
 static void test_fini(data_t *data, igt_output_t *output, int n_planes)
@@ -131,6 +134,7 @@ static void test_fini(data_t *data, igt_output_t *output, int n_planes)
 
 	free(data->fb1);
 	data->fb1 = NULL;
+	data->n_planes = 0;
 
 	igt_display_reset(&data->display);
 }
@@ -138,40 +142,49 @@ static void test_fini(data_t *data, igt_output_t *output, int n_planes)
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
@@ -192,7 +205,7 @@ create_fb_for_mode_position(data_t *data, igt_output_t *output, drmModeModeInfo
 			color->red, color->green, color->blue);
 
 	for (int i = 0; i < max_planes; i++) {
-		if (data->plane1[i]->type == DRM_PLANE_TYPE_PRIMARY)
+		if (plane[i]->type == DRM_PLANE_TYPE_PRIMARY)
 			continue;
 		igt_paint_color(cr, rect_x[i], rect_y[i],
 				rect_w[i], rect_h[i], 0.0, 0.0, 0.0);
@@ -305,7 +318,7 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_t *color,
 	/* primary plane */
 	plane[primary->index] = primary;
 	create_fb_for_mode_position(data, output, mode, color, x, y,
-				    size, size, modifier, max_planes, &fb[primary->index]);
+				    size, size, modifier, max_planes, plane, fb);
 	igt_plane_set_fb(plane[primary->index], &fb[primary->index]);
 	free((void*)x);
 	free((void*)y);
@@ -355,7 +368,7 @@ test_plane_position_with_output(data_t *data, igt_crtc_t *crtc,
 	get_reference_crc(data, output,
 			  crtc,
 			  data->pipe_crc1, &blue,
-			  data->plane1, modifier, &data->ref_crc1);
+			  modifier, &data->ref_crc1);
 
 	/* Find out how many planes are allowed simultaneously */
 	do {
@@ -449,29 +462,45 @@ static void test_init_2_display(data_t *data, igt_crtc_t *crtc1,
 
 	data->fb2 = calloc(n_planes, sizeof(struct igt_fb));
 	igt_assert_f(data->fb2 != NULL, "Failed to allocate memory for FBs\n");
+
+	data->n_planes = n_planes;
 }
 
 static void test_fini_2_display(data_t *data)
 {
-	igt_pipe_crc_stop(data->pipe_crc1);
-	igt_pipe_crc_stop(data->pipe_crc2);
+	if (data->pipe_crc1)
+		igt_pipe_crc_stop(data->pipe_crc1);
+	if (data->pipe_crc2)
+		igt_pipe_crc_stop(data->pipe_crc2);
 
 	igt_pipe_crc_free(data->pipe_crc1);
 	igt_pipe_crc_free(data->pipe_crc2);
 	data->pipe_crc1 = NULL;
 	data->pipe_crc2 = NULL;
 
+	igt_display_reset(&data->display);
+	if (data->fb1 || data->fb2)
+		igt_display_commit2(&data->display, COMMIT_ATOMIC);
+
+	if (data->fb1) {
+		for (int i = 0; i < data->n_planes; i++)
+			igt_remove_fb(data->drm_fd, &data->fb1[i]);
+		free(data->fb1);
+		data->fb1 = NULL;
+	}
+
+	if (data->fb2) {
+		for (int i = 0; i < data->n_planes; i++)
+			igt_remove_fb(data->drm_fd, &data->fb2[i]);
+		free(data->fb2);
+		data->fb2 = NULL;
+	}
+
 	free(data->plane1);
 	free(data->plane2);
 	data->plane1 = NULL;
 	data->plane2 = NULL;
-
-	free(data->fb1);
-	free(data->fb2);
-	data->fb1 = NULL;
-	data->fb2 = NULL;
-
-	igt_display_reset(&data->display);
+	data->n_planes = 0;
 }
 
 static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
@@ -483,6 +512,12 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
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
@@ -499,11 +534,11 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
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
-- 
2.56.1.987.g2ec0ab4260-goog

