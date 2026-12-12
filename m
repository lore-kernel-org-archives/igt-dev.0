Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25DA5606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HKGWySDV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8B2E10E469;
	Sat, 12 Dec 2026 00:28:47 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDEC410E5B1
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:19:27 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f2373e9b4so178221885a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034767; x=1797639567;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FYPaiXz/qSwSr4ejxjik+c8HbWUsuQpS+CwUBAZ7mmc=;
 b=HKGWySDVqoliRdYhF/mB1bimDJZbq+eyh5+jLkwyt4M6SaoedA2kcDMcZNhZofBMYP
 NeFyoJ0rIWZs9q8qsm/bryPa227pAxzXTz5PtaOVCCtO5LCt84vlcjE+Z1y4+AAkhsrU
 sIjljgBX0ccZ0IBjTDYbtpGbbfRZGNUFt7OTbeqOGMxdpAPcbmHgv76UBryFTncYQ15+
 6XW79llpbkypCDtXDj6BVO8jNgdXsJ57d+JWlwQYC8Ycoux3V2BD+V7BuJ2UWMy47eEO
 97QuKbZQlrXyxVbEigdRJAOpHymumyBxCQoewh/qr4SuDlQKL7JXmrkQPWxgUFD26+XP
 Rn9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034767; x=1797639567;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FYPaiXz/qSwSr4ejxjik+c8HbWUsuQpS+CwUBAZ7mmc=;
 b=tksesEDNQGlTj6lRC90sn/st1SH3OFjK6VgpHg3KltAvtGWUZ+gEwfBdqFTSuGRST5
 14pfC0ZqcyVdTe89YyA8BXq6LmfT1v2uROfVhM11wg1DvdF+yiTAjEAPMNZevw3jag7I
 VHois7DFPuhCoZ2abiC1DAxilpcrwjXF+lJsxFc/bFvUyUc6kdvCO7Sibo497Tg8jPvD
 Bc8Y2pNjAQSh9lIKkpwuOXfKjY7bfUh6hZwiVx7sWsVEue3OkQU23PEbnHuDWDLESgFM
 XG8t2bMuC7AkTwIhGUx5vYYLr8FHN9z2f0AI5ZbC/KqdI6K+JfMEwVUuwXeV/6QHudcQ
 aC5Q==
X-Gm-Message-State: APuU4Z83hyA0CDrM9dt4Nc/KFYnCOxEkh5QgwaT84cp/TfOSSdPycWhQ
 og7FfvFe+XJstag52Isb+9IQfuDYjV5xHCTfRrpmGrMzX51V2UEqjf96flxLkng4Az/Et9MaN/f
 xAe8DDiCkze6IE/RDAqgZ4MwVmmLUgXNMoVu0wGtWVLvFubeTCh9UZ7DK4zWVihUjZwrU0cJi+A
 c6Y79hpAvvNAiDATija+gmaZhegJ5WHzapEN2M2dYYL8m6J9wNH0mxYeu0d4KXsP29Epw=
X-Received: from qkbdc26-n1.prod.google.com
 ([2002:a05:620a:541a:10b0:945:c1cc:1391])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:440c:b0:94a:ba7d:bdf6 with SMTP id
 af79cd13be357-94ae6defa77mr684920985a.16.1797034766472; 
 Fri, 11 Dec 2026 16:19:26 -0800 (PST)
Date: Fri, 11 Dec 2026 19:19:22 -0500
In-Reply-To: <20261212001922.4111813-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001922.4111813-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212001922.4111813-5-markyacoub@google.com>
Subject: [PATCH i-g-t v4 4/4] tests/kms_multipipe_modeset: Fit simultaneous
 modes within bandwidth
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

When multiple high-resolution displays are driven simultaneously,
their preferred modes can exceed link or display bandwidth and cause
the atomic commit to fail.

Size the shared framebuffer across all connector modes of the selected
outputs, attach it to each selected primary plane, and run
igt_fit_modes_in_bw() before collecting reference CRCs so both
per-output reference CRCs and the simultaneous commit use the same
bandwidth-fitted modes. Attaching the primary plane before the TEST_ONLY
check keeps drivers that require a primary plane on an enabled CRTC
working and includes plane data rate in bandwidth and DDB checks. Use
igt_assert_f() so real multi-CRTC atomic failures are not masked as
skips, validate intel_pipe_output_combo_valid() on the fitted modes,
and clear mode overrides on teardown.

v2:
- Create and attach data->fb (sized across all connector modes) before
  calling igt_fit_modes_in_bw(), then detach planes and outputs before
  the reference CRC loop.
- Use igt_assert_f() instead of igt_require_f() on igt_fit_modes_in_bw().
- Validate intel_pipe_output_combo_valid() after fitting modes.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_multipipe_modeset.c | 39 +++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/tests/kms_multipipe_modeset.c b/tests/kms_multipipe_modeset.c
index 55418d95b..60b76dff4 100644
--- a/tests/kms_multipipe_modeset.c
+++ b/tests/kms_multipipe_modeset.c
@@ -88,15 +88,45 @@ static void run_test(data_t *data, igt_output_t **outputs,
 	reset_test_state(data);
 
 	for (i = 0; i < n_pairs; i++) {
+		for_each_connector_mode(outputs[i], mode) {
+			width = max(width, mode->hdisplay);
+			height = max(height, mode->vdisplay);
+		}
+	}
+	igt_assert(width && height);
+
+	igt_create_pattern_fb(data->drm_fd, width, height, DRM_FORMAT_XRGB8888,
+			      DRM_FORMAT_MOD_LINEAR, &data->fb);
+
+	/*
+	 * Fit simultaneous modes within available bandwidth with primary
+	 * planes attached before collecting reference CRCs, so both reference
+	 * and simultaneous commits use the same fitted modes.
+	 */
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
+
+		igt_output_set_crtc(outputs[i], crtcs[i]);
 		mode = igt_output_get_mode(outputs[i]);
 		igt_assert(mode);
 
-		width = max(width, mode->hdisplay);
-		height = max(height, mode->vdisplay);
+		igt_plane_set_fb(plane, &data->fb);
+		igt_fb_set_size(&data->fb, plane,
+				mode->hdisplay, mode->vdisplay);
+		igt_plane_set_size(plane, mode->hdisplay, mode->vdisplay);
 	}
 
-	igt_create_pattern_fb(data->drm_fd, width, height, DRM_FORMAT_XRGB8888,
-			      DRM_FORMAT_MOD_LINEAR, &data->fb);
+	igt_assert_f(igt_fit_modes_in_bw(display),
+		     "Unable to fit modes in bw\n");
+	igt_require(intel_pipe_output_combo_valid(display));
+
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
+		igt_plane_set_fb(plane, NULL);
+		igt_output_set_crtc(outputs[i], NULL);
+	}
 
 	/* Collect reference CRC by committing individually on each output */
 	for (i = 0; i < n_pairs; i++) {
@@ -151,6 +181,7 @@ static void run_test(data_t *data, igt_output_t **outputs,
 						DRM_PLANE_TYPE_PRIMARY);
 		igt_plane_set_fb(plane, NULL);
 		igt_output_set_crtc(outputs[i], NULL);
+		igt_output_override_mode(outputs[i], NULL);
 	}
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

