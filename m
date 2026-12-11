Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D58B9606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QZjMJPtN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AD5B10E1A0;
	Fri, 11 Dec 2026 19:09:42 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59CB510EE93
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:04:41 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-947a607ec40so135584685a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797015880; x=1797620680;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=F0zN/hgI9X9tBFo+qPrD7BZIR/TrO6+L0K61//Xan9o=;
 b=QZjMJPtN08U3YZbmL3VfxJVItuYZXD5CaCjm5a/25VYPfPKax5GKYFcWVubO88rz7S
 EFUZRe/2ePMLKTC0RBcEdIEuH9iyYnNdHD6EuUqkhxrFS+d+XPi3Imk58lLZuhQw7SJE
 zGL1s2qtqxCwNAr5FEZ7SzFVASrAsDK/ZXICL5azKScGhAIF2gTvqPoj6pWbpPjgDqP4
 nV0XAMqdwTdu1pisaE6PI9Toy300CP9D93m4kjIp7sqKieSD0wQy38FI/DXQmBUzYFkY
 cI5I11yQjBShPDCWDTUnNI7XkBIa0rS1pmgv4gZHQrQ0V0dGtnugFV/K/r76Y/9KBHF0
 0T7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015880; x=1797620680;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F0zN/hgI9X9tBFo+qPrD7BZIR/TrO6+L0K61//Xan9o=;
 b=IqwqroDQKemF7flZvmcNc8mumkYgafDzyIu36GZHcpc3cVSlAkNAPpLyLiToyaV44q
 9S3LsxMDrpCtJmX6PfIJRAafxPC0pdUchqSRysHXTBPIXTYz8RmG6WsrydqZbfUcXV3s
 bMy7J3hl5qPniaH34U6OW7ETy1QjPdy9kILgLtjKr108Tj6ZA05/jADxW8JWCOcv8oLu
 NcIMN7QDmLZNNJ+wLWJCxC2HMSv4XW7xUpJrL30hYgLFu6wHEf2PKsUoO5FvbbyL3GOF
 FCXKd6dZU8rLdRnATte38ArcT1IIRiSJMjTn1kBAiONxMTzQ6d6qdPbpUazw9a1cBoC6
 C3Iw==
X-Gm-Message-State: APuU4Z8kBlwISDNCOEiZIhz9SLEt8XyAlvL+Yi7f1qfWzRN/pZ86fnU0
 SpoGoHfU2fN3Vkr8SAvmeHGihufcPoWnobIOPTwWJ3F2L9F0DWuk0v9KoAuvV3KZxoiyfs0mNvP
 mANcY7utIJAMQG7kq6FLjrjFOrnDB54+by9Ugr5syDsQ8Oq0MvHSjGnTz5MTlirqAX6BBCtYUeB
 qIAsfBeSHMAtt8ESaMIchDlIZGcYcSWajYqgwoU0ydamE4G7CdDCtSsU+ZCjanSWEk82o=
X-Received: from qkau16.prod.google.com ([2002:a05:620a:a1d0:b0:93f:37c1:8e79])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:1725:b0:93f:232f:658c with SMTP id
 af79cd13be357-94ae6f5ea03mr582499285a.71.1797015879754; 
 Fri, 11 Dec 2026 11:04:39 -0800 (PST)
Date: Fri, 11 Dec 2026 14:04:34 -0500
In-Reply-To: <20261211190434.2422225-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
 <20261211190434.2422225-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190434.2422225-5-markyacoub@google.com>
Subject: [PATCH i-g-t v2 4/4] tests/kms_multipipe_modeset: Fit simultaneous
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

