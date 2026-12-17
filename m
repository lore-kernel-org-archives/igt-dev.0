Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FA36073602
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AEGa2MZJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45C2610EEAC;
	Thu, 17 Dec 2026 17:00:35 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 464EA113264
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:56:23 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921db6a9009so15486446d6.3
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797526582; x=1798131382;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cXfrQ0HNiVUp7fZoPHkrkY6Z4AG7piSt0RgItqm7syg=;
 b=AEGa2MZJU4DM58jz3JllkA4l1Wr8c/Qfp25q+12okJoBFNBxPvXrzrpSVIOGGNfCBL
 gTSjuebNeRChfGAdk77bthyWGrc4fLQvatZsZsrKFiJGeeLiSdZ+BrfCyc7ENL2jcRtb
 s5Tx4RW/p1QtBGPS/sUysh2FYYrzLoapg6xf8Byof3Dehr35SnAghUXFhgFBFAryA25v
 3Vhb9mEduVqIPJMV9Qj1nkQkOeAdmxJbi7EX7NFlpStXCaXuqWx02norweVp1kupjJn6
 6TYVNwASdIZtw5zsdHjZ/RRHM+pW22pQFMvnzrxUBtdumtjULnCn1RQ6qullD8W4VPkL
 SlZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797526582; x=1798131382;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cXfrQ0HNiVUp7fZoPHkrkY6Z4AG7piSt0RgItqm7syg=;
 b=WBZHP/6gQJnNcr8hWapUZDtSmpf6y9DHvkvFsauSoDpqwcp4Xs2wcf5Q6MJzSt8jUa
 5djy+6MOHx9GaWOcwTj9ZexbHvWlvVo/CU3HTonOFqy2pPFZ4JTNd3eXKTI7GUYV2+VZ
 G2ucFevB4ZqQcH4MTa7xurG2hiNDcgWYh7jm5PaeEg6QFojcXINKprbPE7Gjc/lZz+QG
 6Iqxz/94Q6W1dB1UjUmmnpBYRw0iqw4W7epUtRjJiB81mK271BALewGV4QhMhC7q858W
 r3z43C7X1kWTAczjpc+cg0dA15V9HjABtz/lOihJL2VF9l8FFKdsEeYEP3EEpj68g7nJ
 rfHA==
X-Gm-Message-State: AB4q+uHMMBgHu9UA0+fAsuf8vacvttdmVChS0C35tH2Q4FFPWxVc0z1Q
 AvDG21tjNgW0mn/lA/9Glck5nO7PBrkGF2f/Dtnb7XhKhHcq5c1YWioav3N5KcT6nThYuW+kCOz
 g7GWdrlkOHESEbTZ818eiDGELiZJBuhyITuqTVgl1rJiFFbx50PfOR/qwNOkox4mvt4u6J7voT3
 3fQ4tz620vCIfiSX3GVvZr85njCllesMLEwcmXhiC40zWZ7xIat77aNCjrTfPXTkPiXIM=
X-Received: from qvbkr1.prod.google.com ([2002:a05:6214:2b81:b0:91e:9e07:831])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:2401:b0:921:c284:e180 with SMTP id
 6a1803df08f44-924535ec356mr43626786d6.36.1797526581686; 
 Thu, 17 Dec 2026 08:56:21 -0800 (PST)
Date: Thu, 17 Dec 2026 11:56:16 -0500
In-Reply-To: <20261217165618.1354888-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217165618.1354888-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217165618.1354888-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/3] tests/intel/kms_flip_scaled_crc: Guard GAMMA_LUT
 and cleanup paths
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

set_lut() unconditionally reads drm_crtc->gamma_size and both set_lut()
and clear_lut() unconditionally program IGT_CRTC_GAMMA_LUT. On CRTCs
without GAMMA_LUT or with gamma_size <= 1, this triggers an assertion
failure, an invalid allocation, or a divide-by-zero when gamma_size is
1, while gamma_size > 32769 overflows signed 32-bit int in i * 0xffff.
In addition, set_lut() passes uninitialized reserved bytes from
malloc(), clear_lut() zeroes IGT_CRTC_GAMMA_LUT without destroying the
blob, early skips leave GAMMA_LUT active on exit, and free_fbs() or
display reset can disable the CRTC before igt_pipe_crc_stop() runs.

Check IGT_CRTC_GAMMA_LUT before programming or clearing the LUT, assert
drmModeGetCrtc() and calloc() succeed, skip LUT setup when
gamma_size <= 1, use 64-bit arithmetic in the ramp loop, destroy the
blob in clear_lut(), reset and commit the display in the exit fixture,
and stop and free data->pipe_crc before freeing FBs or resetting the
display.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_flip_scaled_crc.c | 47 +++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 15 deletions(-)

diff --git a/tests/intel/kms_flip_scaled_crc.c b/tests/intel/kms_flip_scaled_crc.c
index a25781fb2..63eed5c1d 100644
--- a/tests/intel/kms_flip_scaled_crc.c
+++ b/tests/intel/kms_flip_scaled_crc.c
@@ -692,17 +692,36 @@ static void free_fbs(data_t *data)
 	igt_remove_fb(data->drm_fd, &data->big_fb);
 }
 
+/* Stop CRC capture while the CRTC is still on, so the driver can tear it down. */
+static void free_pipe_crc(data_t *data)
+{
+	if (!data->pipe_crc)
+		return;
+
+	igt_pipe_crc_stop(data->pipe_crc);
+	igt_pipe_crc_free(data->pipe_crc);
+	data->pipe_crc = NULL;
+}
+
 static void set_lut(data_t *data, igt_crtc_t *crtc)
 {
 	struct drm_color_lut *lut;
 	drmModeCrtc *drm_crtc;
 	int i, lut_size;
 
+	if (!igt_crtc_has_prop(crtc, IGT_CRTC_GAMMA_LUT))
+		return;
+
 	drm_crtc = drmModeGetCrtc(data->drm_fd, crtc->crtc_id);
+	igt_assert(drm_crtc);
 	lut_size = drm_crtc->gamma_size;
 	drmModeFreeCrtc(drm_crtc);
 
-	lut = malloc(sizeof(lut[0]) * lut_size);
+	if (lut_size <= 1)
+		return;
+
+	lut = calloc(lut_size, sizeof(lut[0]));
+	igt_assert(lut);
 
 	/*
 	 * The scaler may have lower internal precision than
@@ -710,7 +729,7 @@ static void set_lut(data_t *data, igt_crtc_t *crtc)
 	 * the legacy LUT.
 	 */
 	for (i = 0; i < lut_size; i++) {
-		uint16_t v  = (i * 0xffff / (lut_size - 1)) & 0xff00;
+		uint16_t v  = ((uint64_t)i * 0xffff / (lut_size - 1)) & 0xff00;
 
 		lut[i].red = v;
 		lut[i].green = v;
@@ -725,7 +744,10 @@ static void set_lut(data_t *data, igt_crtc_t *crtc)
 
 static void clear_lut(data_t *data, igt_crtc_t *crtc)
 {
-	igt_crtc_set_prop_value(crtc, IGT_CRTC_GAMMA_LUT, 0);
+	if (!igt_crtc_has_prop(crtc, IGT_CRTC_GAMMA_LUT))
+		return;
+
+	igt_crtc_replace_prop_blob(crtc, IGT_CRTC_GAMMA_LUT, NULL, 0);
 }
 
 static void test_flip_to_scaled(data_t *data, uint32_t index,
@@ -737,6 +759,7 @@ static void test_flip_to_scaled(data_t *data, uint32_t index,
 	struct drm_event_vblank ev;
 	int ret;
 
+	free_pipe_crc(data);
 	igt_display_reset(&data->display);
 	igt_display_commit2(&data->display, COMMIT_ATOMIC);
 
@@ -786,10 +809,6 @@ static void test_flip_to_scaled(data_t *data, uint32_t index,
 	set_lut(data, crtc);
 	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
 
-	if (data->pipe_crc) {
-		igt_pipe_crc_stop(data->pipe_crc);
-		igt_pipe_crc_free(data->pipe_crc);
-	}
 	data->pipe_crc = igt_crtc_crc_new(crtc,
 					  IGT_PIPE_CRC_SOURCE_AUTO);
 
@@ -834,9 +853,7 @@ static void test_flip_to_scaled(data_t *data, uint32_t index,
 	igt_pipe_crc_get_current(data->drm_fd, data->pipe_crc, &big_crc);
 	igt_assert_crc_equal(&small_crc, &big_crc);
 
-	igt_pipe_crc_stop(data->pipe_crc);
-	igt_pipe_crc_free(data->pipe_crc);
-	data->pipe_crc = NULL;
+	free_pipe_crc(data);
 
 	clear_lut(data, crtc);
 
@@ -923,6 +940,7 @@ int igt_main()
 				igt_require_f(data.gen >= 35,
 					      "Linear fb with REFLECT_X unsupported\n");
 
+			free_pipe_crc(&data);
 			free_fbs(&data);
 			for_each_crtc(&data.display, crtc) {
 				bool found = false;
@@ -975,12 +993,11 @@ int igt_main()
 	}
 
 	igt_fixture() {
+		free_pipe_crc(&data);
 		free_fbs(&data);
-		if (data.pipe_crc) {
-			igt_pipe_crc_stop(data.pipe_crc);
-			igt_pipe_crc_free(data.pipe_crc);
-			data.pipe_crc = NULL;
-		}
+		/* A skipped subtest may leave the 8bpc GAMMA_LUT committed. */
+		igt_display_reset(&data.display);
+		igt_display_commit2(&data.display, COMMIT_ATOMIC);
 		kmstest_set_vt_text_mode();
 		igt_display_fini(&data.display);
 		drm_close_driver(data.drm_fd);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

