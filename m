Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F520606A6A4
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oJ0pJM99
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D725110EECA;
	Wed, 16 Dec 2026 20:37:48 +0000 (UTC)
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F28810EECA
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 20:34:41 +0000 (UTC)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b7c709b68cso11793337b3.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 12:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797453280; x=1798058080;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=caJ7V1xQIQpCtfDRzcPGUiyYbWqjrysvCpIgvU7L6w8=;
 b=oJ0pJM99b0tfNhW76r/KqrXOGNvz/FgWL3ktlx83sOANrgNSzHkWpOjcMgOnuZuqxz
 YayuRjleZA4kxJ9ostrR/S81sp0wzt7Y2xtHgQKZSzDkckXqxPbFlXBdEPttKed4iccR
 Gepu0rhpRgg05ZDaJg562f42d7S1F4NiYJo8BN/R1RAtb6E2WSzuxnLmMuZUl8pHDh1w
 skCHAUiw29dgLrxD5HVX2aovRNYKaZflYLUX+Tw+t6IkGePo0dy0FTVARdm3chkcyvEg
 DMnSCXBBp7OdAlJt8UNNLe/Kb508M0dbx+I8RomRyobVPo3sbJTkVWURTKJuNp77yoi8
 7h2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453280; x=1798058080;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=caJ7V1xQIQpCtfDRzcPGUiyYbWqjrysvCpIgvU7L6w8=;
 b=Z3MGwo/xeKsNzkf4qH1ppCAbY+OF2Olf1XB9+0u3xemH1V9dofXlK1xjIl0yUX382j
 aU4OIO+cCl0Lja+hsEeZsG7CQg3wv/h6g0Ohby7D5UAkbZSt+kAL3Z1AGOytslsXwmcf
 v+NcZLtC2ubQLDp1ZWYf2DsCoqNuXRXdx7zelNMUfmDk5LpvkXR5f+8BkRTuF2tc8fUm
 6vzGVKmMXepZHyykHTUY51ZWt3M5GuAl6qRIfRGUcmBBtQXtfHiRXeV9ePXcMtZdP2Dx
 VYZwmkV9APAWSMLGoXJ9hckGI2TuswpUcpSBk2fuKh2ZrBL0NhPkxOQ+0D7UVGT3vvJe
 0ROQ==
X-Gm-Message-State: AB4q+uH3f3OqbQFdN54CKxVSphPPrEN4wykF/i8T+8n7LImjK11ai4hg
 5lbrhCDt/i2E2zjRN6+8BWcmwokH8TiETcBenjbhX7+J4+e+tmrWIEWpRgoTE14MLF7CAA2/bl+
 Gw4o6adtKBKKVvbauL6wem1KUCmI5DmNmpOAqrLsD7I8BoF/mpbM9tqUlwtjVFyAyovBPGRg3Xp
 TeY/ZVcLCTzdBJGApBqy6Bz3XkgVq2UnIGBb88htInTUO0MwG8iGzZa1DGc+MOPFewloM=
X-Received: from ywbdt17.prod.google.com
 ([2002:a05:690c:2511:b0:8b4:c8ff:2947])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690c:9301:20b0:8b4:dc8e:2e6f with SMTP id
 00721157ae682-8b7bb2b22c6mr10413187b3.63.1797453279777; 
 Wed, 16 Dec 2026 12:34:39 -0800 (PST)
Date: Wed, 16 Dec 2026 15:34:34 -0500
In-Reply-To: <20261216203436.1998960-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216203436.1998960-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216203436.1998960-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/3] tests/kms_colorop_helper: Check LUT limits and
 FIXED_MATRIX read-only
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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

Make can_use_colorop() safe and complete across non-Intel drivers:

- Probe KMS_COLOROP_FIXED_MATRIX with read-only
  igt_colorop_has_prop_enum_value() instead of mutating
  igt_colorop_try_prop_enum(), matching KMS_COLOROP_ENUMERATED_LUT1D.
- Check IGT_COLOROP_SIZE <= MAX_COLOR_LUT_ENTRIES for
  KMS_COLOROP_CUSTOM_LUT1D so fill_custom_1dlut() cannot write past the
  fixed-size lut table.
- Match 3D LUT SIZE and LUT3D_INTERPOLATION in can_use_colorop() instead
  of calling igt_skip_on() mid-setup in set_colorop(), avoiding half-set
  pipeline state on skip.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_colorop_helper.c | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/tests/kms_colorop_helper.c b/tests/kms_colorop_helper.c
index 388b990ca..88d072ee6 100644
--- a/tests/kms_colorop_helper.c
+++ b/tests/kms_colorop_helper.c
@@ -267,17 +267,25 @@ static bool can_use_colorop(igt_display_t *display, igt_colorop_t *colorop, kms_
 	case KMS_COLOROP_CTM_3X4:
 		return (igt_colorop_get_prop(display, colorop, IGT_COLOROP_TYPE) == DRM_COLOROP_CTM_3X4);
 	case KMS_COLOROP_CUSTOM_LUT1D:
-		if (igt_colorop_get_prop(display, colorop, IGT_COLOROP_TYPE) == DRM_COLOROP_1D_LUT)
-			return true;
-		return false;
+		/* fill_custom_1dlut() writes SIZE entries into a fixed-size table */
+		return igt_colorop_get_prop(display, colorop, IGT_COLOROP_TYPE) ==
+		       DRM_COLOROP_1D_LUT &&
+		       igt_colorop_get_prop(display, colorop, IGT_COLOROP_SIZE) <=
+		       MAX_COLOR_LUT_ENTRIES;
 	case KMS_COLOROP_MULTIPLIER:
 		return (igt_colorop_get_prop(display, colorop, IGT_COLOROP_TYPE) == DRM_COLOROP_MULTIPLIER);
 	case KMS_COLOROP_LUT3D:
-		return (igt_colorop_get_prop(display, colorop, IGT_COLOROP_TYPE) == DRM_COLOROP_3D_LUT);
+		/* The test's 3D LUT data is built for one size and interpolation */
+		return igt_colorop_get_prop(display, colorop, IGT_COLOROP_TYPE) ==
+		       DRM_COLOROP_3D_LUT &&
+		       igt_colorop_get_prop(display, colorop, IGT_COLOROP_SIZE) ==
+		       desired->lut3d_info.size &&
+		       igt_colorop_get_prop(display, colorop, IGT_COLOROP_LUT3D_INTERPOLATION) ==
+		       desired->lut3d_info.interpolation;
 	case KMS_COLOROP_FIXED_MATRIX:
 		if (igt_colorop_get_prop(display, colorop, IGT_COLOROP_TYPE) == DRM_COLOROP_FIXED_MATRIX &&
-		    igt_colorop_try_prop_enum(colorop, IGT_COLOROP_FIXED_MATRIX_TYPE,
-					      kms_colorop_fixed_matrix_names[desired->fixed_matrix_info.fixed_matrix_type]))
+		    igt_colorop_has_prop_enum_value(colorop, IGT_COLOROP_FIXED_MATRIX_TYPE,
+						    kms_colorop_fixed_matrix_names[desired->fixed_matrix_info.fixed_matrix_type]))
 			return true;
 		return false;
 	default:
@@ -385,7 +393,6 @@ static void configure_3dlut(igt_display_t *display, kms_colorop_t *colorop, uint
 
 static void set_colorop(igt_display_t *display, kms_colorop_t *colorop)
 {
-	enum drm_colorop_lut3d_interpolation_type interpolation;
 	uint64_t lut_size = 0;
 	uint64_t mult = 1;
 
@@ -409,14 +416,8 @@ static void set_colorop(igt_display_t *display, kms_colorop_t *colorop)
 		igt_colorop_set_prop_value(colorop->colorop, IGT_COLOROP_MULTIPLIER, mult);
 		break;
 	case KMS_COLOROP_LUT3D:
-		lut_size = igt_colorop_get_prop(display, colorop->colorop, IGT_COLOROP_SIZE);
-		interpolation = igt_colorop_get_prop(display, colorop->colorop, IGT_COLOROP_LUT3D_INTERPOLATION);
-
-		/* Check driver's lut size, color depth and interpolation with kms_colorop */
-		igt_skip_on(colorop->lut3d_info.size != lut_size);
-		igt_skip_on(colorop->lut3d_info.interpolation != interpolation);
-
-		configure_3dlut(display, colorop, lut_size);
+		/* can_use_colorop() already matched SIZE and interpolation */
+		configure_3dlut(display, colorop, colorop->lut3d_info.size);
 		break;
 	case KMS_COLOROP_FIXED_MATRIX:
 		igt_colorop_set_prop_enum(colorop->colorop, IGT_COLOROP_FIXED_MATRIX_TYPE,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

