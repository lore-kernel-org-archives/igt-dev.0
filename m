Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990C7606A323
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UfA+2CFD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C09F10E351;
	Thu, 17 Dec 2026 17:59:45 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B71FD1132D3
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:51:17 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f2c0e6653so182021785a.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 09:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797529877; x=1798134677;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WTtoQ5zp2CiZn51s5F9/GBTBmplSJGemxlK/a0Tn8Tg=;
 b=UfA+2CFDk8gS2Vt6+Ye/0lJaen4KrQzRmxCIHxG/tDB4/Rd+BZpgmtaTnIKfNrm1hX
 8cCMD11EwJGgYIxPOk7WB8ArR4Oo+cm4plkuiVLSiLFLeZ8G3/dR+KVSz+1Oo1oAu2rK
 Zvfv6wgljbBFX95d5NNb6EG3aok0Dw1dw7s+SaB+cNrfTAdI5N8mC4aZIcwcfp4C+LBv
 EbrLjayE22y88s+lKGznOjEvoSQO3M0gCIpi4bddgQghFoJInEMvlINffcM0hYYq0o7Y
 2aLA8yEkPc8KJij4otLYeMvtCtch6i2Xe1MMlLG4TnwmCesdPPxQOYahz8Ad/eIHO+et
 1mYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797529877; x=1798134677;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WTtoQ5zp2CiZn51s5F9/GBTBmplSJGemxlK/a0Tn8Tg=;
 b=05ga9RF8ZFGejxw7+oCBFQk0ow7dRkRyDLqdbiIMbEb4kHQelAx7CnqpNbb8W5pxiN
 re5mZP/PprRYwM6Fxvt43MqTmnY3kBhrMgtHugPLjzO25DySZkuuRONq9ioI8WF9DJdx
 5uOix6BULw+P4slkYZBbO9vEYF68ROc85EWOQcc7is3QZSaLmcf+w8BpaZQKj41WgH9E
 g6l4cxaHd0aI65dlplthQwyRsRqWC0OwXp8xoQ6eQyWT/DH3e74CXXiLTxQ9lEz0LuPq
 fem+XAlrSzGneSu10P8/Wt1wtQQQsPpoeFnATiZnptWQLDYSvSPReCSnfPLzfYlsklBr
 oE9A==
X-Gm-Message-State: AB4q+uHMx5y7W4Qk4ctgH6FBMVYE9/bfpFHrljzjziGvbT1BfRWV4k2t
 h9Gyo+Ogf72ifHV8cB0nsLPsERVBne+jO3fCojJtg5PzdXSWKNYLSqFdx5wwJf8dM49Zg3nC3+f
 CwzsIab9w06gdR7qzmPeuz0Mu/FvoeeO8ZcdppqRGaOUcD2p4x/M+e4rnU2WteTcXw5ZvhTPFAt
 BRTlq7m6WniU+86eX3yUx0jhWX/KuT7VOOMzI6JlxLESWpX+V3T2mxXnFJiYSEB8JzOcw=
X-Received: from qvrc4.prod.google.com ([2002:a05:6214:44:b0:91e:9c72:99e3])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:5402:10b0:94d:6c7c:f9a4 with SMTP id
 af79cd13be357-94f0f32819amr346576985a.8.1797529876450; 
 Thu, 17 Dec 2026 09:51:16 -0800 (PST)
Date: Thu, 17 Dec 2026 12:50:52 -0500
In-Reply-To: <20261217175110.2726334-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217175110.2726334-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217175110.2726334-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/4] lib/igt_fb: Add ARM AFBC and Qualcomm modifier names
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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

igt_fb_modifier_name() currently returns "unknown" for ARM AFBC and
Qualcomm modifiers, making logs and test output harder to read on ARM
and Qualcomm platforms.

Add names for QCOM compressed/tiled modifiers (COMPRESSED, TILED2,
TILED3) and ARM AFBC modifiers, and extend the igt_fb_modifiers unit
test to cover them.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_fb.c                 |  9 +++++++++
 lib/tests/igt_fb_modifiers.c | 26 ++++++++++++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/lib/igt_fb.c b/lib/igt_fb.c
index 232f6f8d4..a95bc302a 100644
--- a/lib/igt_fb.c
+++ b/lib/igt_fb.c
@@ -5424,7 +5424,16 @@ const char *igt_fb_modifier_name(uint64_t modifier)
 	case I915_FORMAT_MOD_4_TILED_MTL_RC_CCS_CC:
 	case I915_FORMAT_MOD_4_TILED_DG2_RC_CCS_CC:
 		return "4-rc-ccs-cc";
+	case DRM_FORMAT_MOD_QCOM_COMPRESSED:
+		return "qcom-compressed";
+	case DRM_FORMAT_MOD_QCOM_TILED2:
+		return "qcom-tiled2";
+	case DRM_FORMAT_MOD_QCOM_TILED3:
+		return "qcom-tiled3";
 	default:
+		if (fourcc_mod_is_vendor(modifier, ARM) &&
+		    ((modifier >> 52) & 0xf) =3D=3D DRM_FORMAT_MOD_ARM_TYPE_AFBC)
+			return "arm-afbc";
 		return "unknown";
 	}
 }
diff --git a/lib/tests/igt_fb_modifiers.c b/lib/tests/igt_fb_modifiers.c
index f35335a90..c7012f8a8 100644
--- a/lib/tests/igt_fb_modifiers.c
+++ b/lib/tests/igt_fb_modifiers.c
@@ -3,6 +3,9 @@
  * Copyright =C2=A9 2026 Google LLC
  */
=20
+#include <inttypes.h>
+#include <string.h>
+
 #include "drmtest.h"
 #include "igt_amd.h"
 #include "igt_core.h"
@@ -11,13 +14,36 @@
 IGT_TEST_DESCRIPTION("Test the modifier helpers in lib/igt_fb");
=20
 #define AFBC_16X16 DRM_FORMAT_MOD_ARM_AFBC(AFBC_FORMAT_MOD_BLOCK_SIZE_16x1=
6)
+#define AFRC_16 DRM_FORMAT_MOD_ARM_AFRC(AFRC_FORMAT_MOD_CU_SIZE_P0(AFRC_FO=
RMAT_MOD_CU_SIZE_16))
 #define AMD_MOD(ver, tile) (AMD_FMT_MOD | \
 			    AMD_FMT_MOD_SET(TILE_VERSION, AMD_FMT_MOD_TILE_VER_##ver) | \
 			    AMD_FMT_MOD_SET(TILE, AMD_FMT_MOD_TILE_GFX9_##tile))
 #define AMD_64K_S AMD_MOD(GFX9, 64K_S)
=20
+static void assert_name(uint64_t modifier, const char *expected)
+{
+	const char *name =3D igt_fb_modifier_name(modifier);
+
+	igt_assert_f(!strcmp(name, expected), "0x%" PRIx64 ": got %s, expected %s=
\n",
+		     modifier, name, expected);
+}
+
 int igt_main()
 {
+	igt_describe("Check names of ARM AFBC and Qualcomm modifiers");
+	igt_subtest("modifier-names") {
+		assert_name(DRM_FORMAT_MOD_LINEAR, "linear");
+		assert_name(DRM_FORMAT_MOD_QCOM_COMPRESSED, "qcom-compressed");
+		assert_name(DRM_FORMAT_MOD_QCOM_TILED2, "qcom-tiled2");
+		assert_name(DRM_FORMAT_MOD_QCOM_TILED3, "qcom-tiled3");
+		assert_name(AFBC_16X16, "arm-afbc");
+		assert_name(AFRC_16, "unknown");
+		assert_name(DRM_FORMAT_MOD_ARM_16X16_BLOCK_U_INTERLEAVED, "unknown");
+		assert_name(DRM_FORMAT_MOD_INVALID, "unknown");
+		/* Not ARM, but type bits 55:52 are 0 like AFBC. */
+		assert_name(DRM_FORMAT_MOD_BROADCOM_VC4_T_TILED, "unknown");
+	}
+
 	igt_describe("Check that only linear is supported without a driver");
 	igt_subtest("supported-modifiers-no-driver") {
 		igt_assert(igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_LINEAR));
--=20
2.98.0.rc1.278.g4ba0cf19fe-goog

