Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2CA606A33B
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MmcZQaMZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3615810ED51;
	Thu, 10 Dec 2026 15:51:29 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D5AB10ED4D
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:49:25 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f5844e383so426940685a.1
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 07:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796917764; x=1797522564;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ADzQ8c/3SkkbWAT96miqvVVP61mKF/XPOJMNl0o0/Lk=;
 b=MmcZQaMZnKNCAG5Q4g6wPdW/R/M/lAiCbEsh6QoCZ9qMlG1rtt1dq/jam0Gu6HgGK/
 nmSLhOlCDKK+0+53/O/1vOXQRTtBfN2naFdvfZXapOBk80hRjGLQDpeeZjFU3nZUinnU
 M5Lwupxxi/z/Jar2/ZIFLdkmUqwQ8PRyPtBHNlJv7xVaa3a45JMFwd+cwBx8zlvnF9R6
 6FtUDjZIqIbX4X6oomYC/ID9lzKCnmyxRag6BhJEtMd9rJWZEy8gnihD7lZGp+46/wwL
 S2l8FGVdiLRVgrYCU1sQG1KOUNOx+71zZ1eJCd3YWUCIa6noHZA94zJezVZCf8SWLukr
 cgyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796917764; x=1797522564;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ADzQ8c/3SkkbWAT96miqvVVP61mKF/XPOJMNl0o0/Lk=;
 b=lWZ+AP+rvpT1neASVKaGk1/fCQg/Z3dpnLNMd+DUm5nABYjbY593Yh2KzxIAwqM8rX
 2UN+3qR4/4rDsPLkkCq+PgySETJrvbNZwW0QKo+ByB/Purmakck/5GuEoapKIJhfy/1c
 Yxc168m5t1JTFnAZea06RseeoTnineX9yPzlYfTiDH4DIOPKsw9dQ7Td5gXiw/D54sNh
 nf8diY/jajusMkhwt8tH7ORaIA42NOTWx0sn1kYiteJSxCxdW1Nl3DSOtbG9XXO75NfD
 5/0MyxXtiVhDW3SPVMH+bilTW75otSAqyENhVkSlrd3OC4uRUahW7Yft5v0aK179tej7
 z1SQ==
X-Gm-Message-State: APuU4Z89vFA8olcr6cmxezGtP0V1j6/nu7duC22Xwls3RpR4iWyVGpc/
 paV7QXrBVT0tyQGFWNb7EjbZ24jFud5v53w+mxsYXUhRNyJTAA+URqvA3go7Qe7XmnySfNBM1z4
 MGItqdna6moLoUd8NtYqxamoZTJrBx0lo+xgrsrjozVZDSMTFN68cm4KCSSQU2JlBbByPZOr0CD
 jYIDYQI0TX0ytB0xLSfPXuoDcjod7JaiXqAh5k32++VXkSCMCVe1c2LR/vP4fuT4zsBiY=
X-Received: from qknpe27.prod.google.com
 ([2002:a05:620a:851b:b0:94a:5422:84cb])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:6f06:b0:944:907:8f64 with SMTP id
 af79cd13be357-94ac2f95831mr971873285a.67.1796917763744; 
 Thu, 10 Dec 2026 07:49:23 -0800 (PST)
Date: Thu, 10 Dec 2026 10:49:21 -0500
In-Reply-To: <20261210154922.1710566-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210154922.1710566-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210154922.1710566-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/2] tests/kms_rotation_crc: Scope Intel-only
 requirements to Intel subtests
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

Three places in kms_rotation_crc leak Intel-only assumptions onto
non-Intel drivers:

1. prepare_fbs() forces I915_FORMAT_MOD_Y_TILED whenever testing 90 or
   270 degree rotation without an explicit override_modifier. Non-Intel
   drivers do not support Intel Y-tiling, so 90/270 rotation subtests
   skip on igt_display_has_format_mod() even when the plane advertises
   90/270 rotation support. Only apply the Y-tiling fallback on Intel
   devices so non-Intel drivers keep the default linear modifier.
2. The reflect_x_subtests loop places igt_require_intel() in a top-level
   igt_fixture() outside an igt_subtest_group, which executes for every
   subtest in the binary and skips later driver-agnostic subtests such
   as rotation-with-cursor-movement on non-Intel drivers. Move
   igt_require_intel() inside the reflect-x igt_subtest_f() body.
3. bad-pixel-format and bad-tiling test Intel gen9+/gen11+ format and
   tiling restrictions under 90 degree rotation. Add igt_require_intel()
   to both so non-Intel drivers that accept RGB565 do not fail them.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_rotation_crc.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/tests/kms_rotation_crc.c b/tests/kms_rotation_crc.c
index a01aac78f..dc25f1aef 100644
--- a/tests/kms_rotation_crc.c
+++ b/tests/kms_rotation_crc.c
@@ -463,7 +463,8 @@ static void prepare_fbs(data_t *data, igt_output_t *output,
 	 * frame can fit in
 	 */
 	if (igt_rotation_90_or_270(data->rotation)) {
-		modifier = data->override_modifier ?: I915_FORMAT_MOD_Y_TILED;
+		if (is_intel_device(data->gfx_fd))
+			modifier = data->override_modifier ?: I915_FORMAT_MOD_Y_TILED;
 
 		igt_swap(w, h);
 	}
@@ -1470,6 +1471,7 @@ int igt_main_args("", long_opts, help_str, opt_handler, &data)
 
 	igt_describe("Checking unsupported pixel format for gen9+ with 90 degree of rotation");
 	igt_subtest_f("bad-pixel-format") {
+		igt_require_intel(data.gfx_fd);
 		 /* gen11 enables RGB565 rotation for 90/270 degrees.
 		  * so apart from this, any other gen11+ pixel format
 		  * can be used which doesn't support 90/270 degree
@@ -1482,6 +1484,7 @@ int igt_main_args("", long_opts, help_str, opt_handler, &data)
 
 	igt_describe("Checking unsupported tiling for gen9+ with 90 degree of rotation");
 	igt_subtest_f("bad-tiling") {
+		igt_require_intel(data.gfx_fd);
 		data.rotation = IGT_ROTATION_90;
 		data.override_modifier = I915_FORMAT_MOD_X_TILED;
 		test_plane_rotation(&data, DRM_PLANE_TYPE_PRIMARY, true);
@@ -1490,12 +1493,10 @@ int igt_main_args("", long_opts, help_str, opt_handler, &data)
 
 	igt_describe("Tiling and Rotation test for gen 10+ for primary plane");
 	for (reflect_x = reflect_x_subtests; reflect_x->modifier; reflect_x++) {
-		igt_fixture()
-			igt_require_intel(data.gfx_fd);
-
 		igt_subtest_f("primary-%s-tiled-reflect-x-%s",
 			      igt_fb_modifier_name(reflect_x->modifier),
 			      igt_plane_rotation_name(reflect_x->rot)) {
+			igt_require_intel(data.gfx_fd);
 			data.rotation = (IGT_REFLECT_X | reflect_x->rot);
 			data.override_modifier = reflect_x->modifier;
 			test_plane_rotation(&data, DRM_PLANE_TYPE_PRIMARY, false);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

