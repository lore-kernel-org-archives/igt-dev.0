Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4277606A325
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P5tRRfoq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E5E010EE94;
	Fri, 11 Dec 2026 19:27:35 +0000 (UTC)
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCE1B10E1A0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:12:32 +0000 (UTC)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55c950b47ffso18301491cf.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016352; x=1797621152;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=F0zN/hgI9X9tBFo+qPrD7BZIR/TrO6+L0K61//Xan9o=;
 b=P5tRRfoqBvpOhER/Bd/k2/Kzxyc4hPvI56qEEpCqafX9yO2PV6EACb9pk7d0a1ik8W
 B2EPPq/mEXms+Q9OLZQW+ErpHjbEbiEOmJ+zmvs2F9WoxYzPhtU4cs3zBjfnmu6BjkiV
 lfsIH4HOmwApqzYPsLPvvRd9M3PCcWOROtGkq36bgpc4MmzT6Lp/+gAmMo2AF9Roas4W
 Y+EEggF/+RTLrh9AOlzqnsZPpmSksUUQ+mr19Ufj6Y9kKy2p2R2UoXP96VPv/xnYMXod
 q2ro/CmiQg18n0GPaBwdix2g7SgapLLwL4X1MkUFLxPVni5CmFAUPjbsY2SYqUUW6dUZ
 GKeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016352; x=1797621152;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F0zN/hgI9X9tBFo+qPrD7BZIR/TrO6+L0K61//Xan9o=;
 b=i4l5Fd6S+YUJHBhm0XAJW/bo3QkzO1xBCIf1bS3GbDLejlgQ6H+pH27+bH+3IebQd5
 SSb6okbChquBCYaRG/uMyqOvdKigkwjdRNKuI7kCT7o+lbtaQJXQdWo4fXW2UJeAfdIk
 wEFcfPU+r+EaQPlovyiYyrcGfVrFDLdXoG1ENGrLaF4B8habwEMklETHpOJmAQfxpwkg
 8tuLl78gdL7Rw27S3DNVgl/UmfvwKAolyWd/vphTWRBwB+EQiUQOmHFAYpEzQ1PXMCCc
 5R7/BhIPG1Jqw0eJCDNctq3Oe9tXkW615W37A3/yVbXl+lW/Vo/fwwdgnYXTkQUbWpre
 988A==
X-Gm-Message-State: APuU4Z9s1Lc4PmGp3m9OkRsEQPAjTIFwAc0VJOywk6+9N+G0QJqNfhl1
 vD/ICITM8PeGHMc4QROYhk9MZAD4iI/Tz+p7jVMPdJPPOTnN4S/hfkMcEbds+iCMwlVnWiXTC8s
 oJfUuLyYMLBgzePtKBdGUcQI7fOUxt9vjlOvSJUFSnrdtnjYw6uZbnewMQF4+0hoUeKbY6dcqj7
 JEPsmGXj0G17IIN0x2s8IuFjNv/419WvKDneik8rVE/HJJFNHygwxmJWLR+E+HqPjEo0Q=
X-Received: from qtbq28-n2.prod.google.com
 ([2002:a05:622b:11c:20b0:551:d2f9:90f9])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:1a86:b0:536:458d:525e with SMTP id
 d75a77b69052e-55e991b9c80mr62828591cf.37.1797016351428; 
 Fri, 11 Dec 2026 11:12:31 -0800 (PST)
Date: Fri, 11 Dec 2026 14:12:27 -0500
In-Reply-To: <20261211191227.2494278-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191227.2494278-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191227.2494278-5-markyacoub@google.com>
Subject: [PATCH i-g-t v3 4/4] tests/kms_multipipe_modeset: Fit simultaneous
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
index 2d46b4384..6d23df974 100644
--- a/tests/kms_multipipe_modeset.c
+++ b/tests/kms_multipipe_modeset.c
@@ -78,15 +78,45 @@ static void run_test(data_t *data, igt_output_t **outputs,
 		igt_output_set_crtc(output, NULL);
 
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
@@ -141,6 +171,7 @@ static void run_test(data_t *data, igt_output_t **outputs,
 						DRM_PLANE_TYPE_PRIMARY);
 		igt_plane_set_fb(plane, NULL);
 		igt_output_set_crtc(outputs[i], NULL);
+		igt_output_override_mode(outputs[i], NULL);
 	}
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

