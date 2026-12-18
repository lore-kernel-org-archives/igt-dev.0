Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5EAD606A337
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GC0L4VlN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E83B10E24D;
	Fri, 18 Dec 2026 16:34:34 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10DAE11387C
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:27:27 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5602c9d9e1aso32070161cf.2
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611246; x=1798216046;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9wQ8BC4H4Cvebe5pp9fxvExtrVba9xij0PMEOn5WgbU=;
 b=GC0L4VlNfWsI41oY7UX9RpPINe8wNdZ9XjcYbqkD+QhntS/AdkbUJuwmxLnEudTOt2
 m8IDSHo2+lvCjSKoVFVs9kMQ/G79uiJ9vW/9osioHS5xIPJ9xDQTG8n5CjzLh7Y37OZy
 rR4IohzmcpVEAdST0G20/DjXVwb0HLEDHTT/l7bM/1f8E9NfHGOS2JjC7EdppKGqiMWL
 DauEHE/VbAP/N5XD7QwZH/VTVecESVNmKtqwZkH9H34L6eBXM2OxMqIzQ/vvjH3KOWOr
 SN2maz37voVtQ2i9Bm8ODmt/zySS8YbREqkhtlG9bfpro9BzJyv5AvFZJkpBzxK67z6E
 iwPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611246; x=1798216046;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9wQ8BC4H4Cvebe5pp9fxvExtrVba9xij0PMEOn5WgbU=;
 b=wp6/U+zO3a2e83dmQrZIA9qohPU9f4RHLUa0m6GhlvStW2iX4Cw7nBeytdivWVDXCh
 DXGtYG/s9A2pIB+o+VaXrw1tdoItOhqqFUEKL5pIndcfnaONIVtYvNo8QJPSTmnQ/VcC
 UOF2KDL7UGrz1ZFDy1x/gRtdCBy+sH37/gs8xZCavdY4WfLxyKAWX2DzTi2abgHZNywU
 lld4PXfF0zTZKsYq2XkjDLe6lVJVhtac/zZ33BugUf8lUgjmgXJe4YeEWh2Zc+8GoLrL
 Ikb6hlAVqj9N2hvNc4cXDsVw2OYsZoyPqMmo//zxB536khrCgpc1Rl//p4c+iMhZKNT8
 OamA==
X-Gm-Message-State: AB4q+uGY0xbiicyI3R4T05MrhAeHSUVe1V4Ic7wvzvjXITL66ADf7gcm
 RAgbD/2SfyN3UuouxkJF433tz1cCON9LQN1D0sTH+NLMaOkQ0Em6XCxvZvcBuwCfjM7LQdQar1K
 KjGjsxx154IAIvBVud8/H5xYcVMSCGZTnccvkE0dh38K0DmsuAQMozMU231ftXpntUX1qw9kH2l
 OAfjy02fqjb0cDn+RCFfC7Fc6Jw1oBZhWRYLxSl3BIy6OKy00aHeymc8BjPHL1v38ycsY=
X-Received: from qvog16.prod.google.com ([2002:a0c:f850:0:b0:921:da39:9ec5])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5d04:0:b0:560:307b:6e2b with SMTP id
 d75a77b69052e-56050b201bdmr91518481cf.70.1797611245639; 
 Fri, 18 Dec 2026 08:27:25 -0800 (PST)
Date: Fri, 18 Dec 2026 11:27:05 -0500
In-Reply-To: <20261218162705.981179-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218162705.981179-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218162705.981179-5-markyacoub@google.com>
Subject: [PATCH i-g-t v2 4/4] tests/kms_flip_tiling: Move to tests/ and allow
 non-Intel drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, kamil.konieczny@linux.intel.com, 
 Mark Yacoub <markyacoub@google.com>, Jeevan B <jeevan.b@intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, 
 "=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?=" <ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

kms_flip_tiling only uses generic KMS UAPI and pipe CRC, and the
data.gen field populated via intel_get_drm_devid() is never read.

Move kms_flip_tiling from tests/intel/ to tests/ (and test_progs in
tests/meson.build), open the driver with DRIVER_ANY, remove the unused
data.gen field, and skip plane modifiers that IGT cannot allocate or
render via igt_fb_supported_modifier(). Name unnamed modifiers by their
hex value in dynamic subtest names so they stay unique on drivers whose
modifiers igt_fb_modifier_name() does not know.

v2: Add scoped maintainer Cc: trailers and Brett's Reviewed-by.

Cc: Jeevan B <jeevan.b@intel.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Brett Brotherton <bbrotherton@google.com>
---
 tests/{intel =3D> }/kms_flip_tiling.c | 29 ++++++++++++++++++++++++-----
 tests/meson.build                   |  2 +-
 2 files changed, 25 insertions(+), 6 deletions(-)
 rename tests/{intel =3D> }/kms_flip_tiling.c (91%)

diff --git a/tests/intel/kms_flip_tiling.c b/tests/kms_flip_tiling.c
similarity index 91%
rename from tests/intel/kms_flip_tiling.c
rename to tests/kms_flip_tiling.c
index aac48e409..f71f9b070 100644
--- a/tests/intel/kms_flip_tiling.c
+++ b/tests/kms_flip_tiling.c
@@ -49,7 +49,6 @@ IGT_TEST_DESCRIPTION("Test page flips and tiling scenario=
s");
 typedef struct {
 	int drm_fd;
 	igt_display_t display;
-	int gen;
 	uint32_t testformat;
 	struct igt_fb fb[2];
 	struct igt_fb old_fb[2];
@@ -94,6 +93,18 @@ static bool is_basic_tiling_modifier(uint64_t mod)
 	       mod =3D=3D I915_FORMAT_MOD_X_TILED;
 }
=20
+/* Unnamed modifiers would all be "unknown" and collide in dynamic subtest=
 names. */
+static const char *modifier_str(uint64_t modifier, char *buf, size_t len)
+{
+	const char *name =3D igt_fb_modifier_name(modifier);
+
+	if (strcmp(name, "unknown"))
+		return name;
+
+	snprintf(buf, len, "0x%" PRIx64, modifier);
+	return buf;
+}
+
 static uint64_t pageflip_timeout_us(drmModeModeInfo *mode)
 {
 	uint64_t timeout_ns;
@@ -224,8 +235,7 @@ igt_output_t *output;
 int igt_main()
 {
 	igt_fixture() {
-		data.drm_fd =3D drm_open_driver_master(DRIVER_INTEL | DRIVER_XE);
-		data.gen =3D intel_display_ver(intel_get_drm_devid(data.drm_fd));
+		data.drm_fd =3D drm_open_driver_master(DRIVER_ANY);
=20
 		data.testformat =3D DRM_FORMAT_XRGB8888;
=20
@@ -242,6 +252,7 @@ int igt_main()
=20
 		for_each_crtc_with_valid_output(&data.display, crtc, output) {
 			uint64_t modifier[2];
+			char name[2][19];
 			igt_plane_t *plane;
=20
 			igt_display_reset(&data.display);
@@ -256,8 +267,14 @@ int igt_main()
=20
 			for_each_modifier_with_format(&plane->format_mods,
 						      data.testformat, modifier[0]) {
+				if (!igt_fb_supported_modifier(data.drm_fd, modifier[0]))
+					continue;
+
 				for_each_modifier_with_format(&plane->format_mods,
 							      data.testformat, modifier[1]) {
+					if (!igt_fb_supported_modifier(data.drm_fd, modifier[1]))
+						continue;
+
 					if (run_in_simulation &&
 					    (!is_basic_tiling_modifier(modifier[0]) ||
 					     !is_basic_tiling_modifier(modifier[1])))
@@ -266,8 +283,10 @@ int igt_main()
 					igt_dynamic_f("pipe-%s-%s-%s-to-%s",
 						      igt_crtc_name(crtc),
 						      igt_output_name(output),
-						      igt_fb_modifier_name(modifier[0]),
-						      igt_fb_modifier_name(modifier[1]))
+						      modifier_str(modifier[0], name[0],
+								   sizeof(name[0])),
+						      modifier_str(modifier[1], name[1],
+								   sizeof(name[1])))
 						test_flip_tiling(&data,
 								 crtc,
 								 output,
diff --git a/tests/meson.build b/tests/meson.build
index c809863bd..130e0b360 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -39,6 +39,7 @@ test_progs =3D [
 	'kms_feature_discovery',
 	'kms_flip',
 	'kms_flip_event_leak',
+	'kms_flip_tiling',
 	'kms_force_connector_basic',
 	'kms_getfb',
 	'kms_hdmi_inject',
@@ -262,7 +263,6 @@ intel_kms_progs =3D [
 	'kms_fbcon_fbt',
 	'kms_fence_pin_leak',
 	'kms_flip_scaled_crc',
-	'kms_flip_tiling',
 	'kms_frontbuffer_tracking',
 	'kms_hdmi_audio_bw',
 	'kms_joiner',
--=20
2.98.0.rc1.299.g237ac43ce3-goog

