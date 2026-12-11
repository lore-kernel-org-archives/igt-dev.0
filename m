Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F2E3606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SWIcBXoU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1F8F10E908;
	Fri, 11 Dec 2026 19:06:43 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D2B310EE8D
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:04:38 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9210bbc04abso20587746d6.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797015877; x=1797620677;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UMZSaq6TYdlzeVo+y//7lWm3YLIAJsAvpeJM0V5+hPE=;
 b=SWIcBXoU9smKmDRQ+RlqjVK0v24Ib0spA+nvbv8WCxHpQ7y2q4J4N60D74++w/lgO2
 Ks/iTwF1aERIHvyqTCsPaLDjQckQlpd3YJ6hv0f6BXBHJwWkTd/Xc9/Sag6dNitBce5w
 B6ObGj05bMwHWsZ7zwtRfrvO1iPtp0R2HhZYH0SAz2Wc9D59AlFMfNQrK0owol7I6VX/
 vY9MpSgR5596uMNt4dgbdB1bYJt95DkL/NDKeo3ZGOMUz9M7UJf9dqNn8lJ3Tr3C0jz1
 +OC3sxfVgvmkJOynIINY4us+6aWqa6U8rmrEduL5YD3qVqDR3/5ACU88zAxP28Xv1I2S
 ohbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015877; x=1797620677;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UMZSaq6TYdlzeVo+y//7lWm3YLIAJsAvpeJM0V5+hPE=;
 b=Nzp+M3DQ81f2ZDtnzuI3S53XbanN2HQVBHsvtDpwuBOWxZewjuvawll4aQXNEVrDt5
 glsj+6AVLZBSYs+ZOmXVr5rCZSKMvZMqVeRGf7vBrJwQtRuK1xyWnOwSmRql0ecTiv5l
 NH1rpqLQO6aVbIdE0R+3UZsZf3TZsAvzdIDlcYT8qWUBwgN3bFpx9ROI2c5imszVZfj0
 lIgLB5udgDhty3iazhqg7Uu1sA6KCRMr3f6yPBUB7Vs+2WdfSrd7p4lfWPLQN2H1LiXR
 cXdJfyHk9HL9uHWurqWigylclDMZm7wvik6eu6HHNNGpZ/i9T4b8VMPTw2T3oxyuZlXv
 09AQ==
X-Gm-Message-State: APuU4Z+xrZHsWuNJxLGxQmvfJvtFco8ryZXrMBEKTyvUGsnBcBGq14yx
 fRM+EeWsjtuR2qK2Fjqs9lXx5tl3E/wY+cGBopVKuix6830RsSJsYv0RV+SiFBebM4dL7+ASPs+
 EZZbrlB+FB1Y82YRm9zarOlUD69GWoajS8UrALjFsBWEXmADGeR798nV4uPFA8kfAEU+te6oJcq
 WaDAls3aFNGb0r3Dok/khgAflCE72pkqUVnywTIrHDzQskgyueTE4fpaBvoAdiiL7LrHw=
X-Received: from qknqz9.prod.google.com ([2002:a05:620a:8c09:b0:943:ff77:5004])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:45aa:b0:93e:84e5:3c66 with SMTP id
 af79cd13be357-94ae6d6ccf8mr566528985a.40.1797015876655; 
 Fri, 11 Dec 2026 11:04:36 -0800 (PST)
Date: Fri, 11 Dec 2026 14:04:31 -0500
In-Reply-To: <20261211190434.2422225-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
 <20261211190434.2422225-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190434.2422225-2-markyacoub@google.com>
Subject: [PATCH i-g-t v2 1/4] tests/kms_multipipe_modeset: Clean up CRCs,
 planes, outputs, and DRM fd
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, karthik.b.s@intel.com, ville.syrjala@linux.intel.com, 
 jani.nikula@intel.com, juhapekka.heikkila@gmail.com, 
 Mark Yacoub <markyacoub@google.com>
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

run_test() currently leaks all pipe CRC handles, clears the primary
plane FB only on the last CRTC before calling igt_remove_fb(), leaves
outputs attached on teardown, and detaches outputs in the reference CRC
loop without clearing their primary plane FB. The exit fixture also
omits drm_close_driver() and leaves data uninitialized.

Move pipe_crcs into data_t, free all CRC handles and the FB in both
teardown and the exit fixture, clear every active primary plane and
output with an atomic commit before removing the FB, require atomic
modesetting in the fixture, and close the DRM fd on exit.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Gil Dekel <gildekel@google.com>
---
 tests/kms_multipipe_modeset.c | 41 +++++++++++++++++++++++++++++------
 1 file changed, 34 insertions(+), 7 deletions(-)

diff --git a/tests/kms_multipipe_modeset.c b/tests/kms_multipipe_modeset.c
index 3c10bb1bd..85f32370c 100644
--- a/tests/kms_multipipe_modeset.c
+++ b/tests/kms_multipipe_modeset.c
@@ -46,12 +46,22 @@ typedef struct {
 	int drm_fd;
 	igt_display_t display;
 	struct igt_fb fb;
+	igt_pipe_crc_t *pipe_crcs[IGT_MAX_PIPES];
 } data_t;
 
+static void free_pipe_crcs(data_t *data)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(data->pipe_crcs); i++) {
+		igt_pipe_crc_free(data->pipe_crcs[i]);
+		data->pipe_crcs[i] = NULL;
+	}
+}
+
 static void run_test(data_t *data)
 {
 	igt_output_t *output;
-	igt_pipe_crc_t *pipe_crcs[IGT_MAX_PIPES] = { 0 };
 	igt_crc_t ref_crcs[IGT_MAX_PIPES], new_crcs[IGT_MAX_PIPES];
 	igt_display_t *display = &data->display;
 	uint16_t width = 0, height = 0;
@@ -79,7 +89,8 @@ static void run_test(data_t *data)
 
 		mode = NULL;
 
-		pipe_crcs[crtc->crtc_index] = igt_crtc_crc_new(crtc, IGT_PIPE_CRC_SOURCE_AUTO);
+		data->pipe_crcs[crtc->crtc_index] =
+			igt_crtc_crc_new(crtc, IGT_PIPE_CRC_SOURCE_AUTO);
 
 		igt_output_set_crtc(output,
 				    crtc);
@@ -91,7 +102,9 @@ static void run_test(data_t *data)
 		igt_plane_set_size(plane, mode->hdisplay, mode->vdisplay);
 
 		igt_display_commit2(display, COMMIT_ATOMIC);
-		igt_pipe_crc_collect_crc(pipe_crcs[crtc->crtc_index], &ref_crcs[crtc->crtc_index]);
+		igt_pipe_crc_collect_crc(data->pipe_crcs[crtc->crtc_index],
+					 &ref_crcs[crtc->crtc_index]);
+		igt_plane_set_fb(plane, NULL);
 		igt_output_set_crtc(output, NULL);
 	}
 
@@ -117,11 +130,21 @@ static void run_test(data_t *data)
 
 	/* CRC Verification */
 	for_each_crtc(display, crtc) {
-		igt_pipe_crc_collect_crc(pipe_crcs[crtc->crtc_index], &new_crcs[crtc->crtc_index]);
+		igt_pipe_crc_collect_crc(data->pipe_crcs[crtc->crtc_index],
+					 &new_crcs[crtc->crtc_index]);
 		igt_assert_crc_equal(&ref_crcs[crtc->crtc_index], &new_crcs[crtc->crtc_index]);
 	}
 
-	igt_plane_set_fb(plane, NULL);
+	free_pipe_crcs(data);
+
+	for_each_crtc(display, crtc) {
+		plane = igt_crtc_get_plane_type(crtc, DRM_PLANE_TYPE_PRIMARY);
+		igt_plane_set_fb(plane, NULL);
+	}
+	for_each_connected_output(display, output)
+		igt_output_set_crtc(output, NULL);
+
+	igt_display_commit2(display, COMMIT_ATOMIC);
 	igt_remove_fb(data->drm_fd, &data->fb);
 }
 
@@ -142,8 +165,8 @@ static void test_multipipe(data_t *data, int num_crtcs)
 
 int igt_main()
 {
-	data_t data;
-	drmModeResPtr res;
+	data_t data = {};
+	drmModeResPtr res = NULL;
 
 	igt_fixture() {
 		data.drm_fd = drm_open_driver_master(DRIVER_ANY);
@@ -151,6 +174,7 @@ int igt_main()
 
 		igt_require_pipe_crc(data.drm_fd);
 		igt_display_require(&data.display, data.drm_fd);
+		igt_require(data.display.is_atomic);
 
 		res = drmModeGetResources(data.drm_fd);
 		igt_assert(res);
@@ -162,7 +186,10 @@ int igt_main()
 		test_multipipe(&data, res->count_crtcs);
 
 	igt_fixture() {
+		free_pipe_crcs(&data);
+		igt_remove_fb(data.drm_fd, &data.fb);
 		drmModeFreeResources(res);
 		igt_display_fini(&data.display);
+		drm_close_driver(data.drm_fd);
 	}
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

