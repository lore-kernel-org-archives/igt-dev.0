Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED5D606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 07:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KEX7nO6C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC0F210E2A7;
	Wed, 30 Dec 2026 07:03:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE88710E34E
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 07:01:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798614114; x=1830150114;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=o0Dc6DqDFJK1NvR5JvZ3G8uf3WZB7EuGl0ZbmyyJ0R0=;
 b=KEX7nO6C3+JbKPPLCJQ+H+j7RiUf1FbwB18OiYI9pTbEwh7ZNj0ufB2E
 qKSyOaIeszFJESD3JN6zfC4uM6ThcWDIz5LVc36ygukJm52iiT2AnzPxA
 XJ+IzT2HxLZ3IPnV0OusQ4QxHjFMUB8hdaP9iTF7fCKQiXNrzPFWh7UVG
 /gqnlRiOmxY8bWMteinqpBinPaJQmu2HbuYJLQyJt9rEADSmgAU2C6IPI
 HInymUhhnTiTobnszhfrcn3d7HNYECEWAqIPpL4WI3Q5kP6RYBs8H0BCV
 85SccwHvFnYft8NXhl28CjLg3p+JMBMMgX+dIC1HsM8JdeQ6Wyf1kwihx w==;
X-CSE-ConnectionGUID: NYovHO18QVWtU8notuQdBw==
X-CSE-MsgGUID: Djv5iEBhSMG54qlrUHQMvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7506463"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7506463"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 23:01:54 -0800
X-CSE-ConnectionGUID: XrGlmNhfRkWkzTrqBXdi5A==
X-CSE-MsgGUID: edzxx62nSXawfjoxQTadSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="22575907"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 23:01:51 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jeevan.b@intel.com, karthik.b.s@intel.com, ramanaidu.naladala@intel.com,
 swati2.sharma@intel.com, Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH i-g-t] tests/kms_plane: Accept odd height/vertical pan on
 display ver 35+
Date: Wed, 30 Dec 2026 12:25:53 +0530
Message-Id: <20261230065553.650283-1-arun.r.murthy@intel.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On display ver 35 and later the kernel only rejects an odd vertical source
size or pan of a semiplanar YUV420 framebuffer when the plane touches the
bottom of the pipe source with no delayed vblank and no scaling, as the
chroma upsampler needs a 1 line window in that case (Bspec: 68903).

The nv12-odd-height and p016-odd-vertical-pan subtests use a plane at the
top of the pipe, which does not touch the bottom, so expect success for
display ver >= 20 and -EINVAL only below that.

Bspec: 68903
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 tests/kms_plane.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tests/kms_plane.c b/tests/kms_plane.c
index 388b869ea..cf2458f21 100644
--- a/tests/kms_plane.c
+++ b/tests/kms_plane.c
@@ -1399,7 +1399,9 @@ test_nv12_odd_width(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 
 /*
  * Verify odd-height (257px) NV12 framebuffer is rejected by the kernel on
- * Intel hardware (display ver < 20 or >= 35 expects -EINVAL).
+ * Intel hardware (display ver < 20 expects -EINVAL). On display ver >= 35 odd
+ * height is only rejected when the plane touches the bottom of the pipe
+ * source, which is not the case here.
  */
 static void
 test_nv12_odd_height(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
@@ -1407,7 +1409,7 @@ test_nv12_odd_height(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 {
 	igt_plane_t *primary = planar_test_setup(data, crtc, output);
 	igt_fb_t fb;
-	int expected_rval = (display_ver >= 20 && display_ver < 35) ? 0 : -EINVAL;
+	int expected_rval = display_ver >= 20 ? 0 : -EINVAL;
 	int rval;
 
 	if (!igt_plane_has_format_mod(primary, DRM_FORMAT_NV12,
@@ -1467,7 +1469,9 @@ test_nv12_odd_horizontal_pan(data_t *data, igt_crtc_t *crtc,
 
 /*
  * Verify odd vertical pan on P016 framebuffer and check CRC matches a
- * reference XRGB8888 blue fill on Intel hardware.
+ * reference XRGB8888 blue fill on Intel hardware (display ver < 20 expects
+ * -EINVAL). On display ver >= 35 odd pan is only rejected when the plane
+ * touches the bottom of the pipe source, which is not the case here.
  */
 static void
 test_p016_odd_vertical_pan(data_t *data, igt_crtc_t *crtc,
@@ -1476,7 +1480,7 @@ test_p016_odd_vertical_pan(data_t *data, igt_crtc_t *crtc,
 	igt_plane_t *primary = planar_test_setup(data, crtc, output);
 	igt_fb_t fb, fb_ref;
 	igt_crc_t crc, crc_ref;
-	int expected_rval = (display_ver >= 20 && display_ver < 35) ? 0 : -EINVAL;
+	int expected_rval = display_ver >= 20 ? 0 : -EINVAL;
 	int rval;
 
 	if (!igt_plane_has_format_mod(primary, DRM_FORMAT_P016,
-- 
2.25.1

