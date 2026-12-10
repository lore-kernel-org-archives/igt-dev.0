Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B176F606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pF+sq615
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FDDA112BF8;
	Thu, 10 Dec 2026 15:52:28 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCFC4112C14
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:49:25 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921dfb7ca12so15410406d6.1
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 07:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796917765; x=1797522565;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=A+f9K+Q/MGX4xMT5pnImzyS/cO2XM2wkoBOAKDTQsq8=;
 b=pF+sq615p2Chb7tyTRjCULU+XG7A3yGtKGOMQJ89glSV0cfxrpy24mG+K1rJVORmSs
 be/0uS8UbqXN9uU1eyjOxSk1uQm6ChhKEb7+i6UuveQ7JnvpyBF/fyfkU6a9waezFmeh
 UKewFieN14isceG6b0Y8xfgd+grcm9kDfCMjiGsuaKIqfu608xbayf3Saf+kAzlqkGN7
 Ws88SK3qjqAxzefzCZbuRUWb2BXaraKJnRxtOLd+iB1c9H089CNhLYRIBRv+yzYJxBC6
 OXTbEiNAncNvmLKZSNRZN9YtS7i4+YljD6NjaUIdrd+LvK7B0zwAuR3oom7/ozZY8hfn
 YfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796917765; x=1797522565;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A+f9K+Q/MGX4xMT5pnImzyS/cO2XM2wkoBOAKDTQsq8=;
 b=CTIK9KhuKB4/haQL8oM7pDlXTSdbwqcULukb8gA+zSsROC+aisQIZ8ewHp6WQMELkf
 hQleNtgBaILdkffWO+b4fVFqJ2yHRz0xtog4M97vPwT73i4fvAxIAkrrZlsQIaCkDCq1
 dSvksS8ipTdmcRJVe7PgmcZO/R/DM3OCuGEF4XboZMD6PnqCRXWhbDV7rmnX3gK3brQs
 y6QL7e0VmGaYywbTJUkTDcnjMxbbXRTNm2FgRL4uV4GGq44o+vJYs79bCAoWZtLy27zS
 96A+2EANNzZPOxelaiCP0wO13KrLlSGbeKGHPPkNm/QIX8duseAhvOqUCZ23q5YgZ+Aj
 98YA==
X-Gm-Message-State: AB4q+uGdHOtD3zn7kHKsIt1adjoKvfx+c8jujeO/HRA/jRkyW6nGm1FE
 v708cTBOxhU9WUJY1Hjd3P8xPMUSTYwUj8l3nRml58V3I1+wAGbHdgOqWqi4CDYfx2TPUVC2dUe
 mgckThPEQ/OPVACJ74Fv4PpFraewdWafZqKlhSbMkJ8k4gV2c0TeoisseHKqsMKkr+zaEnxphTV
 MLxCukBJFV29xG//D8QqYHA/kAPKsVabSONi5+GgxGxjR9QLWnCCilwpq/w1v30OL5VZk=
X-Received: from qvzd12.prod.google.com ([2002:a05:6214:16cc:b0:921:d791:ce85])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:2b8e:b0:921:d7d0:6824 with SMTP id
 6a1803df08f44-923c35f00d3mr96672556d6.8.1796917764437; 
 Thu, 10 Dec 2026 07:49:24 -0800 (PST)
Date: Thu, 10 Dec 2026 10:49:22 -0500
In-Reply-To: <20261210154922.1710566-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210154922.1710566-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210154922.1710566-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/2] tests/kms_rotation_crc: Remove unused format loop
 in test_plane_rotation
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

Since commit 3f62e3da85b7 ("tests/kms_rotation_crc: Test all pixel
formats on all planes."), test_plane_rotation() iterates over all
plane formats and passes each format to test_single_case() and
prepare_fbs(). However, prepare_fbs() ignores its format parameter and
always uses data->override_fmt or DRM_FORMAT_XRGB8888 (DRM_FORMAT_ARGB8888
for cursors).

Because ref_crc and flip_crc are cached per rectangle shape across the
loop, every iteration after the first just repeats the exact same
XRGB8888 test once per plane format (or per reduced format class on
Intel). Making prepare_fbs() actually use the iterated format would
break the per-shape CRC cache and require per-format modifier and
rotation checks; multi-format rotation coverage already lives in
test_multi_plane_rotation() on Intel gen9+.

Drop the unused format loop, test_format(), the unused format parameter,
and the now-unused igt_vec.h include.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_rotation_crc.c | 58 +++++-----------------------------------
 1 file changed, 6 insertions(+), 52 deletions(-)

diff --git a/tests/kms_rotation_crc.c b/tests/kms_rotation_crc.c
index dc25f1aef..fe667302e 100644
--- a/tests/kms_rotation_crc.c
+++ b/tests/kms_rotation_crc.c
@@ -31,7 +31,6 @@
  */
 
 #include "igt.h"
-#include "igt_vec.h"
 #include <math.h>
 
 /**
@@ -407,7 +406,7 @@ static void prepare_crtc(data_t *data, igt_output_t *output, igt_crtc_t *crtc,
 	 min_t((km)->vdisplay, (km)->vdisplay, TEST_MAX_HEIGHT)
 
 static void prepare_fbs(data_t *data, igt_output_t *output,
-			igt_plane_t *plane, enum rectangle_type rect, uint32_t format)
+			igt_plane_t *plane, enum rectangle_type rect)
 {
 	drmModeModeInfo *mode;
 	igt_display_t *display = &data->display;
@@ -546,16 +545,14 @@ static void prepare_fbs(data_t *data, igt_output_t *output,
 
 static void test_single_case(data_t *data, igt_crtc_t *crtc,
 			     igt_output_t *output, igt_plane_t *plane,
-			     enum rectangle_type rect,
-			     uint32_t format, bool test_bad_format)
+			     enum rectangle_type rect, bool test_bad_format)
 {
 	igt_display_t *display = &data->display;
 	igt_crc_t crc_output;
 	int ret;
 
-	igt_debug("Testing case %i on pipe %s, format %s\n", rect,
-		  igt_crtc_name(crtc), igt_format_str(format));
-	prepare_fbs(data, output, plane, rect, format);
+	igt_debug("Testing case %i on pipe %s\n", rect, igt_crtc_name(crtc));
+	prepare_fbs(data, output, plane, rect);
 
 	igt_plane_set_rotation(plane, data->rotation);
 	if (igt_rotation_90_or_270(data->rotation))
@@ -621,28 +618,6 @@ static void test_single_case(data_t *data, igt_crtc_t *crtc,
 	}
 }
 
-static bool test_format(data_t *data,
-			struct igt_vec *tested_formats,
-			uint32_t format)
-{
-	if (!igt_fb_supported_format(format))
-		return false;
-
-	if (!is_intel_device(data->gfx_fd) ||
-	    data->extended)
-		return true;
-
-	format = igt_reduce_format(format);
-
-	/* only test each format "class" once */
-	if (igt_vec_index(tested_formats, &format) >= 0)
-		return false;
-
-	igt_vec_push(tested_formats, &format);
-
-	return true;
-}
-
 static bool plane_rotation_requirements(data_t *data, igt_plane_t *plane)
 {
 	if (!igt_plane_has_prop(plane, IGT_PLANE_ROTATION))
@@ -759,29 +734,8 @@ static void test_plane_rotation(data_t *data, int plane_type, bool test_bad_form
 				data->use_native_resolution = false;
 			}
 
-			if (!data->override_fmt) {
-				struct igt_vec tested_formats;
-				uint32_t format;
-
-				igt_vec_init(&tested_formats, sizeof(uint32_t));
-
-				for_each_plane_format(plane, format) {
-					if (!test_format(data, &tested_formats, format))
-						continue;
-
-					test_single_case(data,
-							 crtc,
-							 output, plane, i,
-							 format, test_bad_format);
-				}
-
-				igt_vec_fini(&tested_formats);
-			} else {
-				test_single_case(data,
-						 crtc,
-						 output, plane, i,
-						 data->override_fmt, test_bad_format);
-			}
+			test_single_case(data, crtc, output, plane, i,
+					 test_bad_format);
 		}
 		if (is_intel_device(data->gfx_fd)) {
 			igt_pipe_crc_stop(data->pipe_crc);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

