Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1869606A332
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d5sw0Ksv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53C31113880;
	Fri, 18 Dec 2026 16:31:27 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E942711387E
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:27:09 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so449829985a.2
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611229; x=1798216029;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HIU8ArtxQxbmIvYkufxdXyBaKQJ4QpFuAHjpMK8y6OI=;
 b=d5sw0KsvHOQ2dMqkWWGUZ3Qz59Az9bxCak1s88u8B4etvL2X66voKtiuWSnOln6RSH
 ehkWbQwz5uFd0Sr7lbE7kByDMRb1e1kDakIpbae1VEc4QYMngYXYKZKJQFeqLqY9RdE7
 E/RGaPAs4+t3OwUqS4yt/jzXbZ97mf+sGsz75T1zlRAgl5cssf62fzGDHrX/oCleMtSr
 xCyi5PCIkQLfPSCGcrFWuqhderdhvfaCAvy3Mmdl+FgbTSrdkMC4JxlDV06w4Vj6/2dW
 ORsJsp5ssbajayqOCsxxb0CtWtNyhS0b+O2d15N12Wa19CX0wSIsNh/VdTxw0Md9AqxW
 Ef/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611229; x=1798216029;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HIU8ArtxQxbmIvYkufxdXyBaKQJ4QpFuAHjpMK8y6OI=;
 b=oTqsnbFyuuy1qn2cIORcz4Hx9d/AeoYWjVv0Fd/orYNketIhkzEd0IMydgeE3quILM
 JdgsqfzAjl7O/PYYqW+BOzMZaPT4r87odOE/JKO+/Rv2Nnj/EUTKGIntRvs8n1wWHMB/
 COf6X8CDSI0Frii4fGb9GTEhsEfCwCJekXcIUvTDuGtDAjjkebx9HlWt6ZgTHqz8oGno
 /550zq4oWIuNchru98JWpARuSRailPN4QqA1J5X68bv2JJJW1K8/bf7r+W8s7CGfFIT7
 JvRlN/cCsdB9XOcJcCZmpl/phgIVCk2aDOUIIyIiWf7C5/PQibVrvk4DdEietc0iPJyF
 LQng==
X-Gm-Message-State: AB4q+uEWWIB8TfitwGp2qTUeU9jUpywc8VwBJa3s1hi0dYuOq712d/4M
 rmge8JteJjNCzYiONnitSGDt0qIsLB70Y5wmrrP+73dHbbG7nM3RetsIc3MqwUC1Fkin3SWFG2l
 Ro7phMcNkeY04+/8ZPbSlwucRtkmeckcY/3THpkAJpxWgX7Ha6/IbW3fDUTvB3iVRAqmJTRgFX+
 W+eh8upz+Gr3FKCH6HJvjHyvmw3JQp1CuiUJqZpxr0PKsiqEDWeSzvj80taxRoqxmXbDQ=
X-Received: from qkbbp44.prod.google.com
 ([2002:a05:620a:45ac:b0:94e:f497:a4d8])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4448:b0:949:b837:fec1 with SMTP id
 af79cd13be357-94f12e8af05mr1003154085a.83.1797611228480; 
 Fri, 18 Dec 2026 08:27:08 -0800 (PST)
Date: Fri, 18 Dec 2026 11:27:02 -0500
In-Reply-To: <20261218162705.981179-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218162705.981179-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218162705.981179-2-markyacoub@google.com>
Subject: [PATCH i-g-t v2 1/4] lib/igt_fb: Add igt_fb_supported_modifier()
 helper
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, kamil.konieczny@linux.intel.com, 
 Mark Yacoub <markyacoub@google.com>, Ray Wu <ray.wu@amd.com>,
 Alex Hung <alex.hung@amd.com>, Harry Wentland <harry.wentland@amd.com>,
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

Drivers can advertise modifiers in IN_FORMATS (such as ARM AFBC or
Qualcomm UBWC) that lib/igt_fb cannot allocate or tile in software.
Passing such a modifier to igt_create_fb() hits igt_assert(false) in
igt_get_fb_tile_size().

Add igt_fb_supported_modifier() (with a pure igt_amd_can_tile() helper
in lib/igt_amd) so tests iterating over plane modifiers can check
whether IGT can create and draw a framebuffer for a modifier before
trying, along with unit tests in lib/tests.

v2: Add scoped maintainer Cc: trailers and Brett's Reviewed-by.

Cc: Ray Wu <ray.wu@amd.com>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Harry Wentland <harry.wentland@amd.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Brett Brotherton <bbrotherton@google.com>
---
 lib/igt_amd.c                | 11 +++++++++
 lib/igt_amd.h                |  1 +
 lib/igt_fb.c                 | 33 ++++++++++++++++++++++++++
 lib/igt_fb.h                 |  1 +
 lib/tests/igt_fb_modifiers.c | 46 ++++++++++++++++++++++++++++++++++++
 lib/tests/meson.build        |  1 +
 6 files changed, 93 insertions(+)
 create mode 100644 lib/tests/igt_fb_modifiers.c

diff --git a/lib/igt_amd.c b/lib/igt_amd.c
index ba1cfabcf..4ec85d3c2 100644
--- a/lib/igt_amd.c
+++ b/lib/igt_amd.c
@@ -242,6 +242,17 @@ void igt_amd_fb_convert_plane_to_tiled(struct igt_fb *=
dst, void *dst_buf,
 	}
 }
=20
+/* igt_amd_fb_convert_plane_to_tiled() only does GFX9-GFX11 64K_S, no DCC =
planes. */
+bool igt_amd_can_tile(uint64_t modifier)
+{
+	return IS_AMD_FMT_MOD(modifier) &&
+	       AMD_FMT_MOD_GET(TILE_VERSION, modifier) >=3D AMD_FMT_MOD_TILE_VER_=
GFX9 &&
+	       AMD_FMT_MOD_GET(TILE_VERSION, modifier) < AMD_FMT_MOD_TILE_VER_GFX=
12 &&
+	       AMD_FMT_MOD_GET(TILE, modifier) =3D=3D AMD_FMT_MOD_TILE_GFX9_64K_S=
 &&
+	       !AMD_FMT_MOD_GET(DCC, modifier) &&
+	       !AMD_FMT_MOD_GET(DCC_RETILE, modifier);
+}
+
 bool igt_amd_is_tiled(uint64_t modifier)
 {
 	if (IS_AMD_FMT_MOD(modifier) && AMD_FMT_MOD_GET(TILE, modifier))
diff --git a/lib/igt_amd.h b/lib/igt_amd.h
index 27a06f6f3..cb783e630 100644
--- a/lib/igt_amd.h
+++ b/lib/igt_amd.h
@@ -186,6 +186,7 @@ void igt_amd_fb_to_tiled(struct igt_fb *dst, void *dst_=
buf, struct igt_fb *src,
 				       void *src_buf, unsigned int plane);
 void igt_amd_fb_convert_plane_to_tiled(struct igt_fb *dst, void *dst_buf,
 				       struct igt_fb *src, void *src_buf);
+bool igt_amd_can_tile(uint64_t modifier);
 bool igt_amd_is_tiled(uint64_t modifier);
=20
 /* IGT DSC helper functions */
diff --git a/lib/igt_fb.c b/lib/igt_fb.c
index e993d7d71..232f6f8d4 100644
--- a/lib/igt_fb.c
+++ b/lib/igt_fb.c
@@ -446,6 +446,39 @@ static bool is_yuv_semiplanar_plane(const struct igt_f=
b *fb, int color_plane)
 	       color_plane =3D=3D 1;
 }
=20
+/**
+ * igt_fb_supported_modifier:
+ * @fd: the DRM file descriptor
+ * @modifier: tiling layout of the framebuffer (as framebuffer modifier)
+ *
+ * Checks whether a framebuffer with @modifier can be created by igt_creat=
e_fb()
+ * and drawn to by igt_get_cairo_ctx() on @fd: linear, or a tiling IGT
+ * implements for the driver behind @fd (Intel on i915/xe, AMD GFX9-GFX11 =
64K_S
+ * without DCC on amdgpu, NVIDIA block linear on nouveau). Other modifiers=
, such
+ * as Broadcom, ARM AFBC or Qualcomm UBWC, are not supported. If @fd is no=
t a
+ * DRM device IGT recognizes, only DRM_FORMAT_MOD_LINEAR is supported. Eve=
ry
+ * Intel modifier is reported as supported on Intel, so that one IGT does =
not
+ * know yet fails loudly in igt_create_fb() instead of being skipped.
+ *
+ * Returns: true if IGT can create and draw a framebuffer with @modifier o=
n @fd.
+ */
+bool igt_fb_supported_modifier(int fd, uint64_t modifier)
+{
+	switch (fourcc_mod_get_vendor(modifier)) {
+	case DRM_FORMAT_MOD_VENDOR_NONE:
+		return modifier =3D=3D DRM_FORMAT_MOD_LINEAR;
+	case DRM_FORMAT_MOD_VENDOR_INTEL:
+		return is_intel_device(fd);
+	case DRM_FORMAT_MOD_VENDOR_AMD:
+		return is_amdgpu_device(fd) && igt_amd_can_tile(modifier);
+	case DRM_FORMAT_MOD_VENDOR_NVIDIA:
+		return is_nouveau_device(fd) && igt_nouveau_is_tiled(modifier);
+	default:
+		/* Broadcom too: vc4 tiled drawing in setup_linear_mapping() is broken *=
/
+		return false;
+	}
+}
+
 /**
  * igt_get_fb_tile_size:
  * @fd: the DRM file descriptor
diff --git a/lib/igt_fb.h b/lib/igt_fb.h
index 4562164df..a9e7955ae 100644
--- a/lib/igt_fb.h
+++ b/lib/igt_fb.h
@@ -248,6 +248,7 @@ int igt_fill_cts_color_square_framebuffer(uint32_t *pix=
map,
=20
 int igt_fb_get_fnv1a_crc(struct igt_fb *fb, igt_crc_t *crc);
 const char *igt_fb_modifier_name(uint64_t modifier);
+bool igt_fb_supported_modifier(int fd, uint64_t modifier);
=20
 #endif /* __IGT_FB_H__ */
=20
diff --git a/lib/tests/igt_fb_modifiers.c b/lib/tests/igt_fb_modifiers.c
new file mode 100644
index 000000000..f35335a90
--- /dev/null
+++ b/lib/tests/igt_fb_modifiers.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright =C2=A9 2026 Google LLC
+ */
+
+#include "drmtest.h"
+#include "igt_amd.h"
+#include "igt_core.h"
+#include "igt_fb.h"
+
+IGT_TEST_DESCRIPTION("Test the modifier helpers in lib/igt_fb");
+
+#define AFBC_16X16 DRM_FORMAT_MOD_ARM_AFBC(AFBC_FORMAT_MOD_BLOCK_SIZE_16x1=
6)
+#define AMD_MOD(ver, tile) (AMD_FMT_MOD | \
+			    AMD_FMT_MOD_SET(TILE_VERSION, AMD_FMT_MOD_TILE_VER_##ver) | \
+			    AMD_FMT_MOD_SET(TILE, AMD_FMT_MOD_TILE_GFX9_##tile))
+#define AMD_64K_S AMD_MOD(GFX9, 64K_S)
+
+int igt_main()
+{
+	igt_describe("Check that only linear is supported without a driver");
+	igt_subtest("supported-modifiers-no-driver") {
+		igt_assert(igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_LINEAR));
+		igt_assert(!igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_INVALID));
+		igt_assert(!igt_fb_supported_modifier(-1, I915_FORMAT_MOD_X_TILED));
+		igt_assert(!igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_BROADCOM_VC4_T_=
TILED));
+		igt_assert(!igt_fb_supported_modifier(-1, AFBC_16X16));
+		igt_assert(!igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_QCOM_COMPRESSED=
));
+		igt_assert(!igt_fb_supported_modifier(-1, AMD_64K_S));
+		igt_assert(!igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_NVIDIA_16BX2_BL=
OCK(0)));
+	}
+
+	igt_describe("Check which AMD modifiers IGT can tile in software");
+	igt_subtest("amd-can-tile") {
+		igt_assert(igt_amd_can_tile(AMD_64K_S));
+		igt_assert(igt_amd_can_tile(AMD_MOD(GFX11, 64K_S)));
+		igt_assert(!igt_amd_can_tile(AMD_64K_S & ~AMD_FMT_MOD_SET(TILE_VERSION, =
0xff)));
+		igt_assert(!igt_amd_can_tile(AMD_MOD(GFX12, 64K_S)));
+		igt_assert(!igt_amd_can_tile(AMD_MOD(GFX9, 64K_D)));
+		igt_assert(!igt_amd_can_tile(AMD_64K_S | AMD_FMT_MOD_SET(DCC, 1)));
+		igt_assert(!igt_amd_can_tile(AMD_64K_S | AMD_FMT_MOD_SET(DCC_RETILE, 1))=
);
+		igt_assert(!igt_amd_can_tile(DRM_FORMAT_MOD_LINEAR));
+		/* Same low 56 bits as AMD_64K_S, but not the AMD vendor. */
+		igt_assert(!igt_amd_can_tile(fourcc_mod_code(NONE, AMD_64K_S)));
+	}
+}
diff --git a/lib/tests/meson.build b/lib/tests/meson.build
index 18967e592..43142740e 100644
--- a/lib/tests/meson.build
+++ b/lib/tests/meson.build
@@ -9,6 +9,7 @@ lib_tests =3D [
 	'igt_edid',
 	'igt_exit_handler',
 	'igt_facts',
+	'igt_fb_modifiers',
 	'igt_fork',
 	'igt_fork_helper',
 	'igt_hook',
--=20
2.98.0.rc1.299.g237ac43ce3-goog

