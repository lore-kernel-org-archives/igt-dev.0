Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9DC606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=etA5sKTs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02D5410E185;
	Tue, 15 Dec 2026 19:49:09 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB1C110ED99
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:43:53 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92109408212so19399476d6.1
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797363833; x=1797968633;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/NQO6lHHu7M5xTOnr+/xdeh1BThZtJeGpMTuOI6FCp4=;
 b=etA5sKTs8+LEzhvTvNSPvSSlhOYAR6WPU5PkPxRkfKjHRAU+7FsEilQEIiXn4IY9GC
 XqJIJn9UHPIGwctRjv8WoEvyOdmMoEdGQlFpNJYEz+8/EZ2/EnJWgGhKarG6vFdSHtlu
 H50i78D8CYsoUXQfblNauJDLNYVXVQqp58x7mBI+XeVAtofQUsQto4stpywdQfbhjBZm
 jrCkEj+pJLYKtCGXmjv6MAfKrtT8I0YXi1D3o2jED037W6G+cEaER4xURooLAY2R+FWg
 ojTDTaCQ6iPOPZENko/6QVec2JaYeA5SG47ANhhkf7o3OmKRoeSf2kNpZKGY+/qNwKlB
 TKwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363833; x=1797968633;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/NQO6lHHu7M5xTOnr+/xdeh1BThZtJeGpMTuOI6FCp4=;
 b=ufBDnr+1CfgMKR8qe/MrK+BpnJlay1TH5Rj8ZasOOEKpTJ1LWTlN41QHCpcLxErszU
 jwJgQ7jb/hNvPr7SN21FT67puD+YOI3bKCpV7WFiqQTFIdYOpcscgYsCPYQK+zvj2tZx
 IdLL3AlEu+d0K+1E80gGsSG7qjxgcFiusquSbkoT3YOSnb/dh1aBvFBtqbboGcPkMWTK
 urtkjS/yISaWq8KN1Y85gpsr7zLa8yA0ZFyZZDpqOx7HWk0zlSPAoe/F7mJifI4y/CaC
 h3SYrvh+Bok1Cg9nFwCfDTXtuodSFrn8Y3znKYbESozqEEoH8JKjJnyIuye+wakGrQYQ
 eQ2Q==
X-Gm-Message-State: AB4q+uH7cPfM68ox8s2Ny1cgGmKcAtXFxHLtPNxUgpVYXH6hG0gF7RQ0
 3fS448+Gc9rfjnoVEwsx5gxyp5GRzJWmrO/b5f0jge2ZmE+wWmeeoXc5KRc6w0PMZVHQnGbOYBt
 5wusyUWSRxwG1uHXvF8m8VfbeyWx3IUnvIiUNjdLhRRhzWDXaUtBhmqcTI6sG5WLfIF6YSNs/YE
 9AkGGFAOLf53PNDW/HWozQKbdS2QOkZHfawxiYNZFgRU7hMZRY5in2rZUNUgrda/5OvUs=
X-Received: from qvar16-n1.prod.google.com
 ([2002:a0c:f150:0:10b0:921:d257:5da9])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:8622:b0:923:c6d9:1b23 with SMTP id
 6a1803df08f44-9243584f376mr5458976d6.10.1797363832546; 
 Tue, 15 Dec 2026 11:43:52 -0800 (PST)
Date: Tue, 15 Dec 2026 14:43:49 -0500
In-Reply-To: <20261215194349.1047045-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215194349.1047045-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215194349.1047045-4-markyacoub@google.com>
Subject: [PATCH i-g-t v5 3/3] tests/kms_multipipe_modeset: Fit simultaneous
 modes within bandwidth
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, gildekel@google.com, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com, Mark Yacoub <markyacoub@google.com>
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

When multiple high-resolution displays are driven simultaneously,
their preferred modes can exceed link or display bandwidth and cause
the atomic commit to fail.

Size the shared framebuffer across all connector modes of the selected
outputs, attach it to each selected primary plane, and run
igt_fit_modes_in_bw() before collecting reference CRCs so both
per-output reference CRCs and the simultaneous commit use the same
bandwidth-fitted modes. Attaching the primary plane at full framebuffer
size (without pinning plane dimensions to the default mode) keeps
drivers that require a primary plane on an enabled CRTC working,
includes full plane data rate in bandwidth and DDB checks when higher
modes are probed, and lets DRM clip 1:1 to each candidate mode. Check
intel_pipe_output_combo_valid() on the fitted modes before asserting on
igt_fit_modes_in_bw() so conflicting bigjoiner pipe assignments skip
cleanly while real bandwidth failures still assert. Clear mode
overrides on teardown.

v5:
- Drop igt_fb_set_size() and igt_plane_set_size() before
  igt_fit_modes_in_bw() so TEST_ONLY probes cover candidate modes
  larger than the default mode.
- Capture igt_fit_modes_in_bw() result and check
  igt_require(intel_pipe_output_combo_valid(display)) before
  igt_assert_f(fitted, ...) so joiner conflicts skip cleanly.

v2:
- Create and attach data->fb (sized across all connector modes) before
  calling igt_fit_modes_in_bw(), then detach planes and outputs before
  the reference CRC loop.
- Use igt_assert_f() instead of igt_require_f() on igt_fit_modes_in_bw().
- Validate intel_pipe_output_combo_valid() after fitting modes.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_multipipe_modeset.c | 36 ++++++++++++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 5 deletions(-)

diff --git a/tests/kms_multipipe_modeset.c b/tests/kms_multipipe_modeset.c
index f407616a8..b67d3dd76 100644
--- a/tests/kms_multipipe_modeset.c
+++ b/tests/kms_multipipe_modeset.c
@@ -83,21 +83,46 @@ static void run_test(data_t *data, igt_output_t **outputs,
 	uint16_t width = 0, height = 0;
 	igt_plane_t *plane;
 	drmModeModeInfo *mode;
+	bool fitted;
 	int i;
 
 	reset_test_state(data);
 
 	for (i = 0; i < n_pairs; i++) {
-		mode = igt_output_get_mode(outputs[i]);
-		igt_assert(mode);
-
-		width = max(width, mode->hdisplay);
-		height = max(height, mode->vdisplay);
+		for_each_connector_mode(outputs[i], mode) {
+			width = max(width, mode->hdisplay);
+			height = max(height, mode->vdisplay);
+		}
 	}
+	igt_assert(width && height);
 
 	igt_create_pattern_fb(data->drm_fd, width, height, DRM_FORMAT_XRGB8888,
 			      DRM_FORMAT_MOD_LINEAR, &data->fb);
 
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
+		igt_plane_set_fb(plane, &data->fb);
+	}
+
+	fitted = igt_fit_modes_in_bw(display);
+	igt_require(intel_pipe_output_combo_valid(display));
+	igt_assert_f(fitted, "Unable to fit modes in bw\n");
+
+	for (i = 0; i < n_pairs; i++) {
+		plane = igt_crtc_get_plane_type(crtcs[i],
+						DRM_PLANE_TYPE_PRIMARY);
+		igt_plane_set_fb(plane, NULL);
+		igt_output_set_crtc(outputs[i], NULL);
+	}
+
 	/* Collect reference CRC by committing individually on each output */
 	for (i = 0; i < n_pairs; i++) {
 		plane = igt_crtc_get_plane_type(crtcs[i],
@@ -151,6 +176,7 @@ static void run_test(data_t *data, igt_output_t **outputs,
 						DRM_PLANE_TYPE_PRIMARY);
 		igt_plane_set_fb(plane, NULL);
 		igt_output_set_crtc(outputs[i], NULL);
+		igt_output_override_mode(outputs[i], NULL);
 	}
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

