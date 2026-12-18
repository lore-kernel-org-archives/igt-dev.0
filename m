Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62295606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ct6M0PGB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1480B10E626;
	Fri, 18 Dec 2026 21:08:37 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D48410E80C
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 21:02:13 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f26dd2165so767977185a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 13:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797627732; x=1798232532;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gKVUmrAC0aPoWZw+tnSt92eGFts32DD8NrE7jyju5mA=;
 b=Ct6M0PGBMn8u39COe6BJl6tc7bwR7YRakmwFMgqtJZ2bYogRsUOFqJSDwI4VKmQAOk
 QMBDz8kRa87LHxjH+zTKwnJFxZHdt65OCB0OdSSeI392krL+gC8qCRIFR6aXTMOM2gAV
 oLKXNQZ2kLkXGgj8Nfsx69K2G75DtB+fIooO/fr7X1/HdbPUMjBZ7CNpXs+2R8OH+iHw
 szE/FJ53PGzWGROtEyTIVHo257YPxzpJqjmToy+wh7FcmQ96LAukzxiwNuUWJGMAhczS
 pmBqMUc2KuXkq4PxrPK6m/ykMM5f3Ii4Llg1vUXHgAmK9fl1QUUs0G7t6DNxWXURPEda
 7//A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797627732; x=1798232532;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gKVUmrAC0aPoWZw+tnSt92eGFts32DD8NrE7jyju5mA=;
 b=EayER17IQddwpFRHp8t+cHY3qLusZYggurAU8yhVq2ZA2ncLcxdZmWBkQXhLVvSDEu
 Tm3lCFARSR6iyj+N6a5zXs30l4j2zcuFqMNfwPO2rki9+Po1zEt5mDwrKtyDye1i4O1s
 B6JvDjFmTHpZMGqNWlRhzRHBG3ESV1Nj5lgxre1XiadagdFpzHb1Qkle/n997vupzQ9R
 kYdzY2nfj9qq8ipw+I/StnMhguJvQfgN6ho3KV3O+lBZbhDjCiy50aRFrCKz216X5NJa
 /QOnj64v5BRrN4CNGeYAV8JYVG4WZ/VPzSCHJE6ypxxpsJ0GmWc1s/njuRZniml6GkcC
 giSQ==
X-Gm-Message-State: AB4q+uHcs/DgspuceS+x6kCbkYTXOm+GUuR0ajU9nF4d/8QJ81vxxcxC
 rpqY2gA06hWr3pH6QJc9pBv0a6BVp7Zg3QTP3CuShQd/dqF/D0EaAyYd15tzEF57NzdVgAlR6k2
 Lz7dUUEN3YDFzUOaN/5VyCPeokj5MRHbfLyIGev5PeAapslYXugH1rGFSdIO6aHD88o5ryW8arP
 kfV0ciVGqRK9YujOGWRUmUW3BUnDINf21pBYAcX5Kke18Ta69X4600XILlW6oaOo3OJhY=
X-Received: from qkkd10.prod.google.com ([2002:a05:620a:158a:b0:94f:6bca:8453])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:a805:b0:93f:2ab9:7294 with SMTP id
 af79cd13be357-94f11ff6d5dmr951090085a.29.1797627731585; 
 Fri, 18 Dec 2026 13:02:11 -0800 (PST)
Date: Fri, 18 Dec 2026 16:01:48 -0500
In-Reply-To: <20261218210207.1287859-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218210207.1287859-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218210207.1287859-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/4] tests/intel/kms_pipe_stress: Allow running on
 non-Intel drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Jani Nikula <jani.nikula@intel.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Sowmiya S <sowmiya.s@intel.com>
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

Unlock kms_pipe_stress to open any KMS driver via DRIVER_ANY so
non-Intel drivers with pipe CRC support can run stress-xrgb8888-untiled
(CPU load, maximum planes, cursor, and pipe CRC checks).

Guard Intel-specific device ID queries, Y-tiled rotation checks, GEM
checks, and GPGPU fill workers behind is_intel_device(), skip shared
planes already active on another CRTC, and require pipe CRC support in
the fixture so drivers without pipe CRC skip cleanly.

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Sowmiya S <sowmiya.s@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_pipe_stress.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/tests/intel/kms_pipe_stress.c b/tests/intel/kms_pipe_stress.c
index 57961f7f9..9c6e466aa 100644
--- a/tests/intel/kms_pipe_stress.c
+++ b/tests/intel/kms_pipe_stress.c
@@ -272,7 +272,8 @@ static void universal_plane_set_fb(igt_plane_t *plane, struct igt_fb *fb,
 
 static bool plane_needs_rotation(int drm_fd, uint64_t modifier, igt_plane_t *plane)
 {
-	return !HAS_XELPD(drm_fd) && !IS_DG2(intel_get_drm_devid(drm_fd)) &&
+	return is_intel_device(drm_fd) &&
+		!HAS_XELPD(drm_fd) && !IS_DG2(intel_get_drm_devid(drm_fd)) &&
 		modifier == I915_FORMAT_MOD_Y_TILED &&
 		plane->type != DRM_PLANE_TYPE_CURSOR;
 }
@@ -311,6 +312,13 @@ static void cleanup_plane_fbs(struct data *data, igt_crtc_t *crtc, int start,
 	}
 }
 
+static bool plane_in_use_on_other_crtc(igt_plane_t *plane, igt_crtc_t *crtc)
+{
+	return plane->ref->crtc != crtc && plane->ref->ref &&
+	       plane->ref->ref->ref == plane->ref &&
+	       plane->ref->ref->values[IGT_PLANE_FB_ID];
+}
+
 static int crtc_stress(struct data *data, igt_output_t *output,
 		       igt_crtc_t *crtc, drmModeModeInfo *mode)
 {
@@ -339,7 +347,8 @@ static int crtc_stress(struct data *data, igt_output_t *output,
 	for_each_plane_on_crtc(crtc, plane) {
 		int plane_width, plane_height;
 
-		if (plane->type == DRM_PLANE_TYPE_CURSOR)
+		if (plane->type == DRM_PLANE_TYPE_CURSOR ||
+		    plane_in_use_on_other_crtc(plane, crtc))
 			continue;
 
 		if (plane->type == DRM_PLANE_TYPE_PRIMARY &&
@@ -418,6 +427,7 @@ static int crtc_stress(struct data *data, igt_output_t *output,
 	 */
 	for_each_plane_on_crtc(crtc, plane) {
 		if (plane->type == DRM_PLANE_TYPE_CURSOR &&
+		    !plane_in_use_on_other_crtc(plane, crtc) &&
 		    data->cursor_fb[idx].fb_id) {
 			cursor_plane_set_fb(plane,
 					    &data->cursor_fb[idx],
@@ -783,7 +793,7 @@ static void prepare_test(struct data *data)
 	data->cpu_buf_size = compute_cpu_buf_size(data->number_of_cores);
 
 	/* Fork GPU workers before spawning CPU pthreads. */
-	if (intel_gen(intel_get_drm_devid(data->drm_fd)) > 9)
+	if (is_intel_device(data->drm_fd) && intel_gen(data->devid) > 9)
 		start_gpu_threads(data);
 
 	start_cpu_threads(data);
@@ -824,16 +834,19 @@ int igt_main() {
 	uint8_t format_idx = 0, tiling_idx = 0;
 
 	igt_fixture() {
-		data.drm_fd = drm_open_driver_master(DRIVER_INTEL | DRIVER_XE);
+		data.drm_fd = drm_open_driver_master(DRIVER_ANY);
 
 		kmstest_set_vt_graphics_mode();
 
+		igt_require_pipe_crc(data.drm_fd);
 		igt_display_require(&data.display, data.drm_fd);
 		igt_require(data.display.is_atomic);
 		igt_display_require_output(&data.display);
-		data.devid = intel_get_drm_devid(data.drm_fd);
-		if (is_i915_device(data.drm_fd))
-			igt_require_gem(data.drm_fd);
+		if (is_intel_device(data.drm_fd)) {
+			data.devid = intel_get_drm_devid(data.drm_fd);
+			if (is_i915_device(data.drm_fd))
+				igt_require_gem(data.drm_fd);
+		}
 	}
 
 	for (format_idx = 0; format_idx < N_FORMATS; format_idx++) {
-- 
2.98.0.rc1.299.g237ac43ce3-goog

