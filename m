Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B135606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 20:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fJ2kgV24
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F219C10ED9E;
	Thu, 10 Dec 2026 20:28:28 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D35F810E15F
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 20:27:24 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a7d3639e1so29227485a.2
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796934444; x=1797539244;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=g0WqUySx6WI2o4EmumVS4UmirjaO2VycT7k6c4eHBPo=;
 b=fJ2kgV247RegRGxz5F8CVYK9krZ0vu/so1CKle42vQ9q3y1DlS+qvpu5DUVx1eMjXi
 1UM4DdnZUefGK3IMfoEYo9U9Qi6LAUGqViOCf4gGZWqViVKr9qjM55T+OBuZpjiT8Ywn
 ianKa0oO2nUQv9u/S5vdvUr5PzoBG7j7G4qnqT3QsPG6rSoe9aoECHzY2b7UPLMDN0aH
 o0CWFxKuUtBDKpaT7hwzmTowD5C9hnvY8V/j2bGqjuXvhimznjcakvXiCC07xlfhxBix
 RiversvH57PN7WlQz9qGqqOb7zlyostMyGaDhYpUALovQ5yKK5U9CSDQTo2R2+VLFUyD
 74jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796934444; x=1797539244;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g0WqUySx6WI2o4EmumVS4UmirjaO2VycT7k6c4eHBPo=;
 b=CcOYarmjRMjGX4LB2boJcXz9iYHd8KW53ITJiItn092WNKdhJVN8N/vre7tiOI58Ln
 Idzcf/C3mG/dUWpxzXJl0B0cBSlliTTP+4ak8pA4ilOxEcp5QGwaLh0QFP56u6L//s2b
 OMkkZ1JY3rz7eK+9f+RCEA6jhQGBI+tfNknlSUJSV+4JOxAR6PqwSUI1gQNTGouypv7U
 /00I/pOjBlGbCCtMVRg6Mlj/ij8ABj8h+5G9DVDb0Bax7ZJvspv753Diu+3wlSL+GPbg
 dHAyWbDH1nTD4zGa0fb0veXDt2qDbBG95l90tVJbta0+ym4Vov90DbeDpARlMYjMhPuo
 wEQQ==
X-Gm-Message-State: APuU4Z8KAxS5Z2UliZjcI1ug2wqYppvNNZjvYZ1SPBm86sqdUvJIOKMI
 SLsKV+44sNYpqUrINwBSaG2+6X3IyDh/e9sjCXHFUUyuP0X3EActLp8ETpZeW9JVAaPOeEdGraC
 nDCYqNGU6hgboagpw02myUKCkRY5EZv9ABCrScpAqdzw7W6Teg/p9zGihnN5Tk0NysIgTo/lyIF
 KiWmG+qHwybbTijVGqxTJKDFFVqkf/f21Sud1PwyPYAw6cx7cZwQHyBtfzcq4aDOneng8=
X-Received: from qks22.prod.google.com ([2002:a05:620a:4d6:b0:94a:cf62:b883])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:414f:b0:945:d22a:e82 with SMTP id
 af79cd13be357-94ae6d93481mr25357185a.27.1796934443584; 
 Thu, 10 Dec 2026 12:27:23 -0800 (PST)
Date: Thu, 10 Dec 2026 15:27:22 -0500
In-Reply-To: <20261210201826.1063530-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210201826.1063530-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210202722.179393-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2] tests/kms_colorop: Free sw_transform_fb after pixel
 comparison
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com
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

colorop_plane_test() allocates sw_transform_fb on every executed subtest
to hold the software reference image, but never removes it. Running
multiple subtests in one invocation leaks a framebuffer and its backing
dumb buffer on each subtest.

Move sw_transform_fb creation and apply_transforms() to right before
compare_with_bracket() so early skips in set_color_pipeline() (such as
3D LUT size or interpolation mismatches) and commit or out-fence
failures do not leak it or pay for unused software transforms. Capture
the compare_with_bracket() result, free sw_transform_fb with
igt_remove_fb(), and assert afterward with igt_assert_f() so the buffer
is freed on both matching and mismatching comparison results while
keeping a descriptive failure message.

v2:
- Move sw_transform_fb creation, apply_transforms(), and dump to right
  before compare_with_bracket() (Gil)
- Use igt_assert_f() for a descriptive comparison failure message and
  clarify the commit message (Gil)

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_colorop.c | 31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/tests/kms_colorop.c b/tests/kms_colorop.c
index c50350030..2ce8705a3 100644
--- a/tests/kms_colorop.c
+++ b/tests/kms_colorop.c
@@ -305,6 +305,7 @@ static void colorop_plane_test(igt_display_t *display,
 {
 	igt_colorop_t *color_pipeline = NULL;
 	igt_fb_t sw_transform_fb;
+	bool match;
 	int res;
 
 	/* Skip before the costly fb creation and sw transform if no pipeline matches */
@@ -326,19 +327,6 @@ static void colorop_plane_test(igt_display_t *display,
 				NULL);
 	igt_get_and_wait_out_fence(output);
 
-	/* create sw transform buffer with output format */
-	res = igt_create_fb(display->drm_fd,
-			    input_fb->width, input_fb->height,
-			    output_fb->drm_format,
-			    DRM_FORMAT_MOD_LINEAR,
-			    &sw_transform_fb);
-	igt_assert_lte(0, res);
-
-	apply_transforms(colorops, input_fb, &sw_transform_fb);
-
-	if (data.dump_check)
-		igt_dump_fb(display, &sw_transform_fb, ".", "sw_transform");
-
 	if (!colorops[0]) {
 		/* bypass test */
 		igt_plane_set_color_pipeline(plane, NULL);
@@ -357,8 +345,23 @@ static void colorop_plane_test(igt_display_t *display,
 	if (data.dump_check)
 		igt_dump_fb(display, output_fb, ".", "output");
 
+	/* create sw transform buffer with output format */
+	res = igt_create_fb(display->drm_fd,
+			    input_fb->width, input_fb->height,
+			    output_fb->drm_format,
+			    DRM_FORMAT_MOD_LINEAR,
+			    &sw_transform_fb);
+	igt_assert_lte(0, res);
+
+	apply_transforms(colorops, input_fb, &sw_transform_fb);
+
+	if (data.dump_check)
+		igt_dump_fb(display, &sw_transform_fb, ".", "sw_transform");
+
 	/* compare sw transformed and KMS transformed FBs */
-	igt_assert(compare_with_bracket(&sw_transform_fb, output_fb));
+	match = compare_with_bracket(&sw_transform_fb, output_fb);
+	igt_remove_fb(display->drm_fd, &sw_transform_fb);
+	igt_assert_f(match, "SW and KMS transformed FBs do not match\n");
 
 	/* Test bypass transition if requested */
 	if (verify_bypass) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

