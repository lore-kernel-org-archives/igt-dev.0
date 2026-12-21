Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A15A606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NG+eMsVA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B6C910E9E9;
	Mon, 21 Dec 2026 19:37:16 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1387E10F9D4
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 19:32:46 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93909014c85so990784885a.0
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 11:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797881565; x=1798486365;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+vbVeM4EPK8+Xb+cANI0OjfngiKphT40QLD9NCjqBCw=;
 b=NG+eMsVA//U4mcIbncBjzBF7HB5zsPKteJtkDK2NPqaULHEphWHlVWJyaF9FjJIhJi
 Imglu+G69SEJ7cZhy9y/i9M4rCzM/fbIYN2sbMBKq8TySd52K4Mvo3pirMkXf9H5aN77
 ivMlifPXNwKtmORI9gHTnB2Zd7M8F2UqbtlgzKG+I8t5mrqY0m+8UMPLh1eRTQoXRXUc
 d3lleuwC/+DzdgYck2LIePkeGe/Zg+zy83s5d5BJs45WtdyiVAdfuW2cC/SeXp4O1mJH
 UMcTwZVfqRsf3DRzE2ucNi1XPc4cdgCYwEW2DrClV/pzuRWkdK+m1ipZaQA1EzSWmInH
 9cpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881565; x=1798486365;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+vbVeM4EPK8+Xb+cANI0OjfngiKphT40QLD9NCjqBCw=;
 b=AiWMRcuPuuO5gfPV4/Q+VOyeoeSy+MsrITHICPdWpeAJCwbmeuJ0w5vjPJExjA0qI2
 eiG0AlxTLqaHFFUT4txJdJJ0dwrcHvzop3VQRzrpANVL6RGb8d3rWGM0dpXQrnCNsbJU
 oAcRYuW4lRYYcRqPIfePsQG7DByC4CENuS+nXZsCBNdGpRDpDLrRPj7N/bYt21jvJfc0
 m36SwcbFjwq3fUA+P9nMNuJQHGniNjs1Zcx2nr9h1K7927E9Vjd3kJ3UQVGdDyqx5XCO
 C3cUQFJndEGlHwrfqzrbXataYDoGcQHSLDm5lsPDNbSafkK7KKR1Ap1YdcDm6aXSppGk
 rFrQ==
X-Gm-Message-State: AB4q+uHecUiIAbThbJFRrVkNZq2AxWARyRkfFBSkAl69f0ulpi8bwIvk
 eXalTc+SpUhx3lL72Ht3PYH+5qeo3kc2AeSxnkfNxwxlw4ah0j68jyQt3qNuOrjBCn6zyf9ZtZY
 UO3trqY3gzP6CZgK4codcnKzpcEHqbuUjZ6aaOKznFQnNfpAFDs9h+gwy9DmyGg1HfbhyYRMzEJ
 tvS1APDM/dP239UGEdv9N2r+bGbDLOTjxSRJ2HgQh3jdX5tc5gIvLKIhCWKAnM8lMKWWQ=
X-Received: from qkbt18.prod.google.com ([2002:a05:620a:1292:b0:952:9f05:bab5])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:290e:b0:949:3ec9:9d6 with SMTP id
 af79cd13be357-951dd3c7111mr1641244985a.43.1797881564755; 
 Mon, 21 Dec 2026 11:32:44 -0800 (PST)
Date: Mon, 21 Dec 2026 14:32:40 -0500
In-Reply-To: <20261221193242.518241-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221193242.518241-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221193242.518241-4-markyacoub@google.com>
Subject: [PATCH i-g-t v2 3/4] tests/intel/kms_mst: Attach primary FBs during
 mode fitting
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, jani.nikula@intel.com, kunal1.joshi@intel.com, 
 suraj.kandpal@intel.com, swati2.sharma@intel.com, 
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some atomic DRM drivers reject an active CRTC that has no primary
plane attached, even during DRM_MODE_ATOMIC_TEST_ONLY commits.
Calling igt_fit_modes_in_bw() before primary FBs are attached causes
every TEST_ONLY commit to fail on those drivers, so
igt_fit_modes_in_bw() returns false.

Attach a temporary primary FB sized to the maximum mode across the
active outputs while running igt_fit_modes_in_bw(), then detach and
remove it before creating the per-output color FBs for the fitted
modes.

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Kunal Joshi <kunal1.joshi@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_mst.c | 44 ++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/tests/intel/kms_mst.c b/tests/intel/kms_mst.c
index 791f5b469..203fe4f09 100644
--- a/tests/intel/kms_mst.c
+++ b/tests/intel/kms_mst.c
@@ -172,6 +172,48 @@ static void select_non_joiner_modes(igt_display_t *display)
 	}
 }
 
+static bool fit_modes_with_primary_fb(igt_display_t *display)
+{
+	igt_plane_t *primaries[MAX_MST_OUTPUT];
+	uint16_t width = 0, height = 0;
+	drmModeModeInfo *mode;
+	igt_output_t *output;
+	int n_primaries = 0;
+	struct igt_fb fb;
+	bool fitted;
+	int i;
+
+	for_each_connected_output(display, output) {
+		if (!igt_output_get_driving_crtc(output))
+			continue;
+
+		igt_assert_lt(n_primaries, MAX_MST_OUTPUT);
+		primaries[n_primaries++] =
+			igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
+		for_each_connector_mode(output, mode) {
+			width = max(width, mode->hdisplay);
+			height = max(height, mode->vdisplay);
+		}
+	}
+
+	if (!n_primaries || !width || !height)
+		return false;
+
+	/* Some drivers reject an active CRTC without a primary plane, even in TEST_ONLY */
+	igt_create_fb(display->drm_fd, width, height, DRM_FORMAT_XRGB8888,
+		      DRM_FORMAT_MOD_LINEAR, &fb);
+	for (i = 0; i < n_primaries; i++)
+		igt_plane_set_fb(primaries[i], &fb);
+
+	fitted = igt_fit_modes_in_bw(display);
+
+	for (i = 0; i < n_primaries; i++)
+		igt_plane_set_fb(primaries[i], NULL);
+	igt_remove_fb(display->drm_fd, &fb);
+
+	return fitted;
+}
+
 static void create_fbs_for_outputs(igt_display_t *display, struct igt_fb *fbs)
 {
 	igt_output_t *output;
@@ -242,7 +284,7 @@ static bool run_mst_subset_and_verify(igt_display_t *display,
 	igt_require_f(intel_pipe_output_combo_valid(display),
 		      "Invalid CRTC/output combination for MST subset\n");
 
-	igt_require_f(igt_fit_modes_in_bw(display),
+	igt_require_f(fit_modes_with_primary_fb(display),
 		      "Unable to fit modes in bw for MST subset\n");
 
 	create_fbs_for_outputs(display, fbs);
-- 
2.98.0.rc2.307.g244b56dba8-goog

