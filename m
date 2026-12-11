Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32ABF606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FKUs6HU0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE62110E6F0;
	Fri, 11 Dec 2026 19:24:33 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 327DE10EEC6
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:12:30 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923e8c7d8ebso11401946d6.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016349; x=1797621149;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UMZSaq6TYdlzeVo+y//7lWm3YLIAJsAvpeJM0V5+hPE=;
 b=FKUs6HU0WGWQ2wsP/41V28imrna5nJBJh/jfZDY0ocAMuyu9t9pfjzwjtw856tea2C
 OkV4fRPIR///6w5mRXh6iXZcLpJFltWm7z4sjnq2WO5z7cuYAlIrltrWrTqGILUzPZ4u
 KwdXawsSthwnICeIvNAkh1M/kW7ChRSDaiq/unD+WVt5/QwQYyllxFukPBDbpjVLDPcW
 BErEA2LBSBfLfcxU3wldQ+fFg2OwowRoLCwWM1Nveo8I/m/+O1f0OUHy6WCwSvaKPJC/
 tvHNjKtgUD/ZqGiFd4IB4DxeBwu4dWWYUQLuTMgvQ4Pm+rbFWw3Ht2yIaGgo6g3ICLlK
 ZFIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016349; x=1797621149;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UMZSaq6TYdlzeVo+y//7lWm3YLIAJsAvpeJM0V5+hPE=;
 b=SUl6LfRP+8mb5sVBFXUnZoXngG7U1E/6URW2T6LjGh+vwtgeBf2hWGGC9Q3Xinqjfy
 fNGv63EGAO5CIvE+0JDMOv3rGukrbrWMaqf0RswtUzomYKk79ii4QUNFpFs6WIwMPpbZ
 VXfeM6avaNGA0tStJJMSl9nzE2jt2bVsa79vwDwf2bpNJP4Aj/Hx/KnFH1Tb0+K2dcOD
 0THMQ2y2l2Ywi02pl8xy5Pc8qB6icye1US3fWpEgZPBskvx2UWg4w8MSGmwpC7JVr/3M
 YoIqK/Riet12wdn/pYKRxYtI//6dZNOo8tv2mi+YAZLTSDNXh7LcEF9gAo6C8R5GAYmw
 O3yQ==
X-Gm-Message-State: AB4q+uElCCLOCs/k6cDor97RYt2Rbb+KcgkD6eeB7B5uA1ctZTSYQHLd
 u6LKmioAHUmXcR5xKsbISyjQRrU1tQggNHRCab70YG9rq9Y1Atf6mb9kIwEqrgC31zF/HpJbjf+
 M7XpAo3+fUzRPA/HUnP9sbkPi+6b11lSOUP3hJFRMluZVIPJLT1E63cnWNQq13d3TK/P/WRZuus
 UMyoLkmPZTQI1c0WauZmpuq+fY2BcLnA7c49XoBNsQ2rZS1CpMl7TLDl05zLVH4wNaZs0=
X-Received: from qvpi2.prod.google.com ([2002:ad4:4102:0:b0:921:1c10:ffd4])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:4011:b0:921:1013:7d5a with SMTP id
 6a1803df08f44-923e588cff0mr46527246d6.45.1797016348646; 
 Fri, 11 Dec 2026 11:12:28 -0800 (PST)
Date: Fri, 11 Dec 2026 14:12:24 -0500
In-Reply-To: <20261211191227.2494278-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191227.2494278-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191227.2494278-2-markyacoub@google.com>
Subject: [PATCH i-g-t v3 1/4] tests/kms_multipipe_modeset: Clean up CRCs,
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

