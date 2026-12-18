Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0B7606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SPF9r/bZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70BAD10E12B;
	Fri, 18 Dec 2026 16:33:31 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70066113872
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:27:17 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d7544d113so48216701cf.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611236; x=1798216036;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=r59nyTqNmxj6nCtNmGcKsSLoSxIqDZkpM5e+TAl5TnQ=;
 b=SPF9r/bZxocXOdGl/OrJ5DUNF64qbhQY8F/Gpydq2TqrFQpSJGadBst19+RMi5RpNH
 UGFwew2FnUD4lr+5Y6bKoi3MtEx2k0Fac+OrKBK4FpbqHZWIC1DvLBEEYudthfRbu+lY
 WWpog+UHEy5iJZe4HZVs7O46LirkVA4M/bYtuBcVWL/nsomBbbEe5ZGDeGY5DEhVPbIO
 ps4Vto1WzR1WgNIXWgbWio/EB1DuUazcbfjmt75wJKU2y5NwXq/GTFUS7P/1SHfEQPVW
 7BaERe4yBBGlKXqVjpFIKD6UiELcSE0lEh7iq+XF5EQ+7JPOrXTnDDuzANkXq+wa7rPM
 E1XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611236; x=1798216036;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r59nyTqNmxj6nCtNmGcKsSLoSxIqDZkpM5e+TAl5TnQ=;
 b=JIJmGF70hq9IBdcARLYaBNohMZmOyfcqd7DV1zHoyQb9Mu+J+mslfKOHWXU9OPaWW+
 RpAnYQnnmu2fK7Jo2uiY68dAhvCQJhxedYCAStGKUO8Q3Ow2ANlI0GCIZigCnASjgtzS
 Bq+GWLMvVTTKfTpoRKbmFgba9qGbQIGxOC8mTf46aV71BWnu2E3JuO2TT175L6xBGK/q
 YXkYRi9Ir0WIIrYMgT8bvmFQ1+akRC0BRsdHscG50sAIuU/qBC4Sn18wAeqETBOJGnSV
 JfMdwh5guApncf0sMgltY11mon2sGX4/Cf/p75TrkgEIC7BUiGpos0n1PbPTtBuvUDfw
 AJTA==
X-Gm-Message-State: AB4q+uGG+c6F+IS72ps92qw8CdDlI2r/B9vtTCa7C5M5l3SG0RgPV8Ep
 XsG6egAd7ZR0bHE6F2wiHTdYpvE8jv/MOmFMgQ/+vjdSsY9+JJYv3CpqUzLe2SZTuJFhgMwd2zn
 e/LJoI4lObODMIo6YQGF51H8EfxHh3CPKh9bJEhNpuzUnAUDats0JIhj5Si64mghooY7RIRZ9AJ
 9Vfit8N1dbuvqTBbI45Rr2bqGZmaaN2rRLRgu+FTix5kk5k9G6ac5vBSFc8eXwkGuR8xs=
X-Received: from qtca28.prod.google.com ([2002:a05:622a:e7dc:b0:536:18bc:b19c])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:120a:b0:55e:af3a:ff59 with SMTP id
 d75a77b69052e-56050a2a7e7mr105724281cf.39.1797611236022; 
 Fri, 18 Dec 2026 08:27:16 -0800 (PST)
Date: Fri, 18 Dec 2026 11:27:03 -0500
In-Reply-To: <20261218162705.981179-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218162705.981179-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218162705.981179-3-markyacoub@google.com>
Subject: [PATCH i-g-t v2 2/4] lib/igt_fb: Add ARM AFBC and Qualcomm modifier
 names
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, kamil.konieczny@linux.intel.com, 
 Mark Yacoub <markyacoub@google.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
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

v2: Add scoped maintainer Cc: trailers and Brett's Reviewed-by.

Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Brett Brotherton <bbrotherton@google.com>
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
2.98.0.rc1.299.g237ac43ce3-goog

