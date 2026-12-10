Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1889B606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LQS05MsA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C576910E043;
	Thu, 10 Dec 2026 23:19:41 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F09F112FD8
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:17:36 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a7d3639e1so48795685a.2
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796944655; x=1797549455;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xjcENtKn0MJihYl15Lzh4YM0nd1IisWy69sMv5/sqKw=;
 b=LQS05MsA0gH/LQGz8Ha9VYjmDpAZVx9aldNBEkeYOtTmDQ/wlNE0FxFQCVAc9IeAx2
 nF5VV4IQT8bhP47MW+isfImpSVhr97fmuBAH/WwQK5niSCLuP+P6kAOXx2KDLAB+wyIj
 3byjwlo3RP4L+1MyZICO0V58Rjuab+CuviG0X0iMYGLkYtK2VtzUIxJHKNAVWXS+91uw
 tF05K/Sf3oGPYQ3UoJoHTQ2wPt+rmW146O9zyq00U10dRBDDm5pXOJ6zLoQxsYg27+rQ
 8npCe8dtwfa1aSs/nRttzi9nA5xhgpdgnVPquqDTOj5GegzPCIMr3IianVyu4t5mQGWm
 wVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944655; x=1797549455;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xjcENtKn0MJihYl15Lzh4YM0nd1IisWy69sMv5/sqKw=;
 b=DRXmLfqWnIZHmhwMFmc5M5DcOy3NAUe1NoxibgxYA1zogIB9pC4yCf8eGWMjW1a3Hw
 pa3K+EDt6V7iCorZVAEO2iM7Q2Q/wscQ7QH9XOI6JX949Ad8/dZVSvUd9r7puEFkAA5c
 WF4CFeoOEYMRC8eWBntXn2Jl9L5S+HBZmELHoxfPEde8tU7Halg07PhiyBR3sXxM8PMb
 6Fx5z7Rk38XM/lp/rSg0kzv1muBi+oc7NQVJNqA9GiW+VB/E5VYXVSmFc6gvyIG7qlR2
 9+J8daQN6/P9mRWB2fCG3uYuVWa4H/PfSRF72k3WNOb03KMAhi4Ync9qh1KcZmOJeV0F
 zjUg==
X-Gm-Message-State: APuU4Z/tTvAC68FiOZQ3sRMAbuHy2clZ44HAfDXwgJQpogqjbgPwZj6J
 2VbeqpYCl4H+f8ClLdahKamT64qyeQ0wXzpoxV4kSzSgwMzN++0Iyx/gaYOuV9DWOFvmlImmmoo
 YhU5Ri7El/cj4Izi5ggS/5DTxszs4p3gM5bkIMJOehUQRjxSFM00zkUyH1oqyEMaVz2rPxOUT93
 iZPq/SmdlyLysC+rGa/8F/GPRxYI13tVt8z9jJMtthRkuF9BeA6I42KvQ4nZsaOyFzlpA=
X-Received: from qkau28-n1.prod.google.com
 ([2002:a05:620a:a1dc:10b0:94a:521e:4a3a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:3910:b0:949:a254:706a with SMTP id
 af79cd13be357-94ae6d934f4mr112249385a.14.1796944654926; 
 Thu, 10 Dec 2026 15:17:34 -0800 (PST)
Date: Thu, 10 Dec 2026 18:17:31 -0500
In-Reply-To: <20261210231733.1754386-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210231733.1754386-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/3] tests/kms_multipipe_modeset: Clean up CRCs, planes, 
 outputs, and DRM fd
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

