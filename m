Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384A3606A32D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fPBwvEcg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7A7810F0DF;
	Thu, 17 Dec 2026 21:59:55 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF18410F0AD
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797544665;
 bh=Rd/jxwRjFEju9cbtt3N31z5pVRQkeaXnn8jP9j8Ugd8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=fPBwvEcglNAEozdBLF5ZyhV+6eA75GyyGtI4ckcX+9IQFEGibqrCTfPvQCOjmw2yk
 lEXQ73EM4TS+hPQH8L3wq41Q7DGrSrJ01KmAhOno8sPYb/FXLl2CfrI5vq33zEdCDz
 uSbBnLoUastMJAOmCNDN1RpWKF7+sIsDjXZs03WTiNHF/ytkIF05bCHpjDD7dYqQdj
 pNzam7vXTqDN76u5NkG9CMWllx3mdj+BD72SERJ2zMXPjaDe0FAz292yj6LEkKvZkZ
 she+CpyL+T5CgkRzHxJ1IUgftbaBAWaaEPPX8kt3nhBx5d6By9uZa0kH7AfyFzooe1
 wAQ24CsIi69wA==
Received: from vileplume (unknown [100.64.0.123])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: simonz)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 1DC0517E0939;
 Thu, 17 Dec 2026 22:57:45 +0100 (CET)
From: simon.zeni@collabora.com
To: igt-dev@lists.freedesktop.org
Cc: Simon Zeni <simon.zeni@collabora.com>
Subject: [PATCH i-g-t 2/7] tests/kms_writeback: use cairo in
 writeback_sequence colour handling
Date: Thu, 17 Dec 2026 16:54:30 -0500
Message-ID: <20261217215722.171879-3-simon.zeni@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217215722.171879-1-simon.zeni@collabora.com>
References: <20261217215722.171879-1-simon.zeni@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Zeni <simon.zeni@collabora.com>

The `writeback-check-output` test was using hardcoded colours only meant for the XRGB8888 and
XRGB2101010 formats. This change leverages the cairo context already set up in the framebuffer
object to clear it with a colour defined with individual components.

Signed-off-by: Simon Zeni <simon.zeni@collabora.com>
---
 tests/kms_writeback.c | 60 +++++++++++++++++++++----------------------
 1 file changed, 29 insertions(+), 31 deletions(-)

diff --git a/tests/kms_writeback.c b/tests/kms_writeback.c
index 0717caf48..3c686a82f 100644
--- a/tests/kms_writeback.c
+++ b/tests/kms_writeback.c
@@ -292,23 +292,6 @@ static void writeback_fb_id(igt_output_t *output, igt_fb_t *valid_fb, igt_fb_t *
 	igt_assert_eq(ret, 0);
 }
 
-static void fill_fb(igt_fb_t *fb, uint32_t pixel)
-{
-	uint32_t *ptr;
-	int64_t pixel_count, i;
-
-	igt_assert(fb->drm_format == DRM_FORMAT_XRGB8888 || fb->drm_format == DRM_FORMAT_XRGB2101010);
-
-	ptr = igt_fb_map_buffer(fb->fd, fb);
-	igt_assert(ptr);
-
-	pixel_count = fb->strides[0] * fb->height / sizeof(uint32_t);
-	for (i = 0; i < pixel_count; i++)
-		ptr[i] = cpu_to_le32(pixel);
-
-	igt_fb_unmap_buffer(fb, ptr);
-}
-
 static void get_and_wait_out_fence(igt_output_t *output)
 {
 	int ret;
@@ -326,27 +309,34 @@ static void writeback_sequence(igt_output_t *output, igt_plane_t *plane,
 			       int n_commits, uint32_t fourcc_color)
 {
 	int i = 0;
-	uint32_t *in_fb_colors;
-	uint32_t in_fb_colors_8bits[2] = { 0x42ff0000, 0x4200ff00 };
-	uint32_t in_fb_colors_10bits[2] = { 0x3ff00000, 0x000ffc00 };
-	uint32_t clear_color = 0xffffffff;
-	igt_crc_t cleared_crc, out_expected;
 
-	if (fourcc_color == DRM_FORMAT_XRGB2101010)
-		in_fb_colors = in_fb_colors_10bits;
-	else
-		in_fb_colors = in_fb_colors_8bits;
+	const float red[] = { 1.0f, 0.0f, 0.0f };
+	const float green[] = { 0.0f, 1.0f, 0.0f };
+	const float clear[] = { 1.f, 1.f, 1.f };
+
+	igt_crc_t cleared_crc, out_expected;
 
 	for (i = 0; i < n_commits; i++) {
+		cairo_t *in_cr, *out_cr;
+
 		/* Change the input color each time */
-		fill_fb(in_fb, in_fb_colors[i % 2]);
+		const float *color = (i % 2 ? red : green);
+
+		in_cr = igt_get_cairo_ctx(output->display->drm_fd, in_fb);
+		igt_paint_color(in_cr, 0, 0, in_fb->width, in_fb->height,
+				color[0], color[1], color[2]);
+		igt_put_cairo_ctx(in_cr);
 
 		if (out_fbs[i]) {
 			igt_crc_t out_before;
 
 			/* Get the expected CRC */
 			igt_fb_get_fnv1a_crc(in_fb, &out_expected);
-			fill_fb(out_fbs[i], clear_color);
+
+			out_cr = igt_get_cairo_ctx(output->display->drm_fd, out_fbs[i]);
+			igt_paint_color(out_cr, 0, 0, out_fbs[i]->width, out_fbs[i]->height,
+					clear[0], clear[1], clear[2]);
+			igt_put_cairo_ctx(out_cr);
 
 			if (i == 0)
 				igt_fb_get_fnv1a_crc(out_fbs[i], &cleared_crc);
@@ -378,8 +368,13 @@ static void writeback_sequence(igt_output_t *output, igt_plane_t *plane,
 			igt_assert_crc_equal(&out_expected, &out_after);
 
 			/* And clear it, for the next time */
-			fill_fb(out_fbs[i], clear_color);
+			out_cr = igt_get_cairo_ctx(output->display->drm_fd, out_fbs[i]);
+			igt_paint_color(out_cr, 0, 0, out_fbs[i]->width, out_fbs[i]->height,
+					clear[0], clear[1], clear[2]);
+
+			igt_put_cairo_ctx(out_cr);
 		}
+
 	}
 }
 
@@ -418,9 +413,10 @@ static void writeback_check_output(igt_output_t *output, igt_plane_t *plane,
 static void do_single_commit(igt_output_t *output, igt_plane_t *plane, igt_fb_t *in_fb,
 			      igt_fb_t *out_fb)
 {
-	uint32_t in_fb_color = 0xffff0000;
+	const float in_fb_color[] = {1.f, 0.f, 0.f};
+	cairo_t *in_cr = igt_get_cairo_ctx(output->display->drm_fd, in_fb);
 
-	fill_fb(in_fb, in_fb_color);
+	igt_paint_color(in_cr, 0, 0, in_fb->width, in_fb->height, in_fb_color[0], in_fb_color[1], in_fb_color[2]);
 
 	igt_plane_set_fb(plane, in_fb);
 	igt_output_set_writeback_fb(output, out_fb);
@@ -428,6 +424,8 @@ static void do_single_commit(igt_output_t *output, igt_plane_t *plane, igt_fb_t
 	igt_display_commit_atomic(output->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
 	if (out_fb)
 		get_and_wait_out_fence(output);
+
+	igt_put_cairo_ctx(in_cr);
 }
 
 static void commit_and_dump_fb(igt_display_t *display, igt_output_t *output, igt_plane_t *plane,
-- 
2.53.0

