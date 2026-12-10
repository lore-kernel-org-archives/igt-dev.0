Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EA4606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=affD9vX2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D5E910E043;
	Thu, 10 Dec 2026 23:20:41 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE770112FDF
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:17:36 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94960131b4eso63536785a.3
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796944656; x=1797549456;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vChI2RhFNhBm46xHQk1DhWfEmgve3hiKKCzrCtSAmx4=;
 b=affD9vX2er5y4kPzehlNIds44Agl7p2mZZnx8jETCbhrQfZOj0R1xaSJxkfgcRV/ty
 1/b+0CGWR3GcM+Zd0PCIVN24zqrWVEGRmWKs3hJWs1ofIRu3NxYCwc1Rp5BTqAQ8tlJv
 1/6l+6KcAdtTqQPdlQJJPGSBjAlp+YyylAZz2+msjiZp7JdhuY/BeD0re/lbZBiXUxqc
 FQ8d8lYe38LJilTRbB8keSOkdG4aY2Ad2AzA3NRSU2t23ZRV/ktA2Zb2qtil9AllFv8w
 X9ZN+P1D4YrdLvaaN0UiT1xn4paTg1N2QwUs9gV6VFh7V+knmKF6elgMO6Gf7RbTz7T8
 gIgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944656; x=1797549456;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vChI2RhFNhBm46xHQk1DhWfEmgve3hiKKCzrCtSAmx4=;
 b=tJq0Uq64CTRfaQuu89ojhOpZlRSdb8j8m0zQdJ0WA8CSMSwSBQZo/BQj1ZcSRAvLeV
 EPdVqvAh3kL3tf4BJYXpHKZRLbDZbLHwjMWKlLcTtcbw+EiF42tnRp7mnUHxNTOQd8te
 G3ezP2HWI/VddQNJJlqxSQroplKte808kCZi8Wbs4+0zhXiLDMW0roT5SSfdx6Fde6Gs
 +uqSLp7gsFSwre0t8EhhlT7Wb0Ut0oMCJPTaVd44UVhvOxOdU8qVO5lRMFje/nBfZY4F
 IwlA/StT1OkNkrM/OsOrKh1W7+q0j4m8zciK6w8oEJUbA5Q8nK2eOGtjBXr62Sjqatah
 OOyg==
X-Gm-Message-State: APuU4Z9eitj+v4YDXBJbUxIQBB2w6p9fUaJ08ZBrXUyZZykYjeaB7iy8
 V/fptDuzLSpLP7lNcTaL1EiyeZY90afYVgmeILgA2e1uzSwJagi0dp4jSb96+eDSHiV3bOI5oLA
 ghtKsab1Rj5LTXmTNOuUyvRDcftivS3XuVJUJPU2dCDoqSB3HXzlFpWj3l5ZtbDtZyF88an6f94
 Rfx+nBAzZed0eH6kQOapT+tV0VIZpK3Ctk67FqyOm79QhGFCWmOFh6QrNKkezRBg0wY/A=
X-Received: from qknuc9.prod.google.com ([2002:a05:620a:6a09:b0:93e:943c:1b4b])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4592:b0:94a:10ce:64b4 with SMTP id
 af79cd13be357-94ae6aa7fd7mr111123985a.7.1796944655650; 
 Thu, 10 Dec 2026 15:17:35 -0800 (PST)
Date: Thu, 10 Dec 2026 18:17:32 -0500
In-Reply-To: <20261210231733.1754386-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210231733.1754386-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/3] tests/kms_multipipe_modeset: Support partial
 outputs and valid CRTC routing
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently basic-max-pipe-crc-check skips unless connected outputs
exactly match count_crtcs, and assigns CRTCs sequentially via
igt_next_crtc() without checking connector routing compatibility. On
multi-pipe devices with 2 or 3 connected displays (fewer than the
hardware CRTC count) or asymmetric possible_crtcs masks, the test
either skips or assigns an invalid CRTC-output pair.

Find a valid 1-to-1 CRTC assignment for up to min(connected, num_crtcs)
outputs using igt_crtc_connector_valid() and
intel_pipe_output_combo_valid(), require at least 2 valid pairs, and
limit modeset and CRC checks to the assigned pairs.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_multipipe_modeset.c | 184 ++++++++++++++++++++++++----------
 1 file changed, 131 insertions(+), 53 deletions(-)

diff --git a/tests/kms_multipipe_modeset.c b/tests/kms_multipipe_modeset.c
index 85f32370c..a29b0dac4 100644
--- a/tests/kms_multipipe_modeset.c
+++ b/tests/kms_multipipe_modeset.c
@@ -27,7 +27,7 @@
 /**
  * TEST: kms multipipe modeset
  * Category: Display
- * Description: Test simultaneous modeset on all the supported pipes
+ * Description: Test simultaneous modeset on multiple connected pipes
  * Driver requirement: i915, xe
  * Mega feature: General Display Features
  */
@@ -36,11 +36,11 @@
 
 /**
  * SUBTEST: basic-max-pipe-crc-check
- * Description: Verify if simultaneous modesets on all the supported pipes is
- *              successful. Validate using CRC verification
+ * Description: Verify if simultaneous modesets on up to all supported pipes
+ *              is successful. Validate using CRC verification
  */
 
-IGT_TEST_DESCRIPTION("Test simultaneous modeset on all the supported pipes");
+IGT_TEST_DESCRIPTION("Test simultaneous modeset on multiple connected pipes");
 
 typedef struct {
 	int drm_fd;
@@ -59,22 +59,105 @@ static void free_pipe_crcs(data_t *data)
 	}
 }
 
-static void run_test(data_t *data)
+struct crtc_assign_ctx {
+	igt_display_t *display;
+	igt_output_t **connected;
+	int n_connected;
+	int target;
+	igt_output_t *cur_outputs[IGT_MAX_PIPES];
+	igt_crtc_t *cur_crtcs[IGT_MAX_PIPES];
+	igt_output_t **best_outputs;
+	igt_crtc_t **best_crtcs;
+	int best_count;
+};
+
+static bool assign_crtcs_rec(struct crtc_assign_ctx *ctx, int idx,
+			     int n_assigned, uint32_t used_crtc_mask)
 {
+	igt_crtc_t *crtc;
+
+	if (n_assigned > ctx->best_count) {
+		ctx->best_count = n_assigned;
+		memcpy(ctx->best_outputs, ctx->cur_outputs,
+		       n_assigned * sizeof(*ctx->best_outputs));
+		memcpy(ctx->best_crtcs, ctx->cur_crtcs,
+		       n_assigned * sizeof(*ctx->best_crtcs));
+		if (n_assigned == ctx->target)
+			return true;
+	}
+
+	if (idx == ctx->n_connected ||
+	    n_assigned + (ctx->n_connected - idx) <= ctx->best_count)
+		return false;
+
+	for_each_crtc(ctx->display, crtc) {
+		uint32_t bit = 1u << crtc->crtc_index;
+
+		if (used_crtc_mask & bit)
+			continue;
+		if (!igt_crtc_connector_valid(crtc, ctx->connected[idx]))
+			continue;
+
+		igt_output_set_crtc(ctx->connected[idx], crtc);
+		if (intel_pipe_output_combo_valid(ctx->display)) {
+			ctx->cur_outputs[n_assigned] = ctx->connected[idx];
+			ctx->cur_crtcs[n_assigned] = crtc;
+			if (assign_crtcs_rec(ctx, idx + 1, n_assigned + 1,
+					     used_crtc_mask | bit))
+				return true;
+		}
+		igt_output_set_crtc(ctx->connected[idx], NULL);
+	}
+
+	return assign_crtcs_rec(ctx, idx + 1, n_assigned, used_crtc_mask);
+}
+
+static int assign_crtcs(igt_display_t *display, int num_crtcs,
+			igt_output_t **outputs, igt_crtc_t **crtcs)
+{
+	struct crtc_assign_ctx ctx = {
+		.display = display,
+		.best_outputs = outputs,
+		.best_crtcs = crtcs,
+	};
 	igt_output_t *output;
+
+	if (!display->n_outputs)
+		return 0;
+
+	ctx.connected = calloc(display->n_outputs, sizeof(*ctx.connected));
+	igt_assert(ctx.connected);
+
+	for_each_connected_output(display, output) {
+		igt_output_set_crtc(output, NULL);
+		ctx.connected[ctx.n_connected++] = output;
+	}
+
+	ctx.target = min(ctx.n_connected, num_crtcs);
+	ctx.target = min_t(int, ctx.target, IGT_MAX_PIPES);
+	assign_crtcs_rec(&ctx, 0, 0, 0);
+
+	for_each_connected_output(display, output)
+		igt_output_set_crtc(output, NULL);
+
+	free(ctx.connected);
+	return ctx.best_count;
+}
+
+static void run_test(data_t *data, igt_output_t **outputs,
+		     igt_crtc_t **crtcs, int n_pairs)
+{
 	igt_crc_t ref_crcs[IGT_MAX_PIPES], new_crcs[IGT_MAX_PIPES];
 	igt_display_t *display = &data->display;
 	uint16_t width = 0, height = 0;
-	igt_crtc_t *crtc = NULL;
 	igt_plane_t *plane;
 	drmModeModeInfo *mode;
+	int i;
 
-	for_each_connected_output(display, output) {
-		mode = igt_output_get_mode(output);
+	for (i = 0; i < n_pairs; i++) {
+		mode = igt_output_get_mode(outputs[i]);
 		igt_assert(mode);
 
-		igt_output_set_crtc(output, NULL);
-
 		width = max(width, mode->hdisplay);
 		height = max(height, mode->vdisplay);
 	}
@@ -82,67 +165,60 @@ static void run_test(data_t *data)
 	igt_create_pattern_fb(data->drm_fd, width, height, DRM_FORMAT_XRGB8888,
 			      DRM_FORMAT_MOD_LINEAR, &data->fb);
 
-	/* Collect reference CRC by Committing individually on all outputs*/
-	for_each_connected_output(display, output) {
-		crtc = igt_next_crtc(display, crtc);
-		plane = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
-
-		mode = NULL;
+	/* Collect reference CRC by committing individually on each output */
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
 
-		data->pipe_crcs[crtc->crtc_index] =
-			igt_crtc_crc_new(crtc, IGT_PIPE_CRC_SOURCE_AUTO);
+		data->pipe_crcs[i] =
+			igt_crtc_crc_new(crtcs[i], IGT_PIPE_CRC_SOURCE_AUTO);
 
-		igt_output_set_crtc(output,
-				    crtc);
-		mode = igt_output_get_mode(output);
+		igt_output_set_crtc(outputs[i], crtcs[i]);
+		mode = igt_output_get_mode(outputs[i]);
 		igt_assert(mode);
 
 		igt_plane_set_fb(plane, &data->fb);
-		igt_fb_set_size(&data->fb, plane, mode->hdisplay, mode->vdisplay);
+		igt_fb_set_size(&data->fb, plane,
+				mode->hdisplay, mode->vdisplay);
 		igt_plane_set_size(plane, mode->hdisplay, mode->vdisplay);
 
 		igt_display_commit2(display, COMMIT_ATOMIC);
-		igt_pipe_crc_collect_crc(data->pipe_crcs[crtc->crtc_index],
-					 &ref_crcs[crtc->crtc_index]);
+		igt_pipe_crc_collect_crc(data->pipe_crcs[i], &ref_crcs[i]);
 		igt_plane_set_fb(plane, NULL);
-		igt_output_set_crtc(output, NULL);
+		igt_output_set_crtc(outputs[i], NULL);
 	}
 
-	/* Simultaneously commit on all outputs */
-	crtc = NULL;
-	for_each_connected_output(display, output) {
-		crtc = igt_next_crtc(display, crtc);
-		plane = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
-
-		mode = NULL;
+	/* Simultaneously commit on all selected outputs */
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
 
-		igt_output_set_crtc(output,
-				    crtc);
-		mode = igt_output_get_mode(output);
+		igt_output_set_crtc(outputs[i], crtcs[i]);
+		mode = igt_output_get_mode(outputs[i]);
 		igt_assert(mode);
 
 		igt_plane_set_fb(plane, &data->fb);
-		igt_fb_set_size(&data->fb, plane, mode->hdisplay, mode->vdisplay);
+		igt_fb_set_size(&data->fb, plane,
+				mode->hdisplay, mode->vdisplay);
 		igt_plane_set_size(plane, mode->hdisplay, mode->vdisplay);
 	}
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
 
 	/* CRC Verification */
-	for_each_crtc(display, crtc) {
-		igt_pipe_crc_collect_crc(data->pipe_crcs[crtc->crtc_index],
-					 &new_crcs[crtc->crtc_index]);
-		igt_assert_crc_equal(&ref_crcs[crtc->crtc_index], &new_crcs[crtc->crtc_index]);
+	for (i = 0; i < n_pairs; i++) {
+		igt_pipe_crc_collect_crc(data->pipe_crcs[i], &new_crcs[i]);
+		igt_assert_crc_equal(&ref_crcs[i], &new_crcs[i]);
 	}
 
 	free_pipe_crcs(data);
 
-	for_each_crtc(display, crtc) {
-		plane = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
 		igt_plane_set_fb(plane, NULL);
+		igt_output_set_crtc(outputs[i], NULL);
 	}
-	for_each_connected_output(display, output)
-		igt_output_set_crtc(output, NULL);
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
 	igt_remove_fb(data->drm_fd, &data->fb);
@@ -150,17 +226,19 @@ static void run_test(data_t *data)
 
 static void test_multipipe(data_t *data, int num_crtcs)
 {
-	igt_output_t *output;
-	int valid_outputs = 0;
+	igt_output_t *outputs[IGT_MAX_PIPES];
+	igt_crtc_t *crtcs[IGT_MAX_PIPES];
+	int n_pairs;
 
-	for_each_connected_output(&data->display, output)
-		valid_outputs++;
+	igt_require_f(num_crtcs >= 2,
+		      "At least 2 CRTCs are required (found %d)\n", num_crtcs);
 
-	igt_require_f(valid_outputs == num_crtcs,
-		      "Number of connected outputs(%d) not equal to the "
-		      "number of CRTCs supported(%d)\n", valid_outputs, num_crtcs);
+	n_pairs = assign_crtcs(&data->display, num_crtcs, outputs, crtcs);
+	igt_require_f(n_pairs >= 2,
+		      "At least 2 valid connected outputs are required (found %d)\n",
+		      n_pairs);
 
-	run_test(data);
+	run_test(data, outputs, crtcs, n_pairs);
 }
 
 int igt_main()
@@ -180,7 +258,7 @@ int igt_main()
 		igt_assert(res);
 	}
 
-	igt_describe("Verify if simultaneous modesets on all the supported "
+	igt_describe("Verify if simultaneous modesets on up to all supported "
 		     "pipes is successful. Validate using CRC verification");
 	igt_subtest("basic-max-pipe-crc-check")
 		test_multipipe(&data, res->count_crtcs);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

