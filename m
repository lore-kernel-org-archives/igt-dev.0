Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D764606A6A0
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cvugGAj4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D8781138C1;
	Fri, 18 Dec 2026 16:46:42 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC9531138BD
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:43:34 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f32050e72so626734885a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797612214; x=1798217014;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0ODyhaYlHPiiSC21P7Y0K9nK21tNLcyDfdwR5NR8E84=;
 b=cvugGAj4Ied/t54Yp5pabGpR2spf06fW1y1V8uO1R0OLejca8n3oJE2gVYx6Tyq+s3
 u6Sbryy6T1pFHY3JPit/5ABcypDdkv1nH9eVJ1OhsCYVqYJkWWRVlZhw1uincwtYUVHU
 V+EOohi+DalXEQ/o+Mddb+QtQ//I8RN90gTDxDgHVfrgmhSjoEvM8ghry8mCsziZI1G9
 6p5i4HGT4ow8rS+tkAwvNlZfmVFlb/JBRvxhag/V5le2z8oHx8LwF4BxB4KbVs7hsx7S
 GW4kZyNJPwAKfjIqNloMAAgKbTNlIwrVMGDsXx47vRKPhdshPsKQZ3SJMwmS2zXW/IDo
 IgZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612214; x=1798217014;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0ODyhaYlHPiiSC21P7Y0K9nK21tNLcyDfdwR5NR8E84=;
 b=FVgJ4aWox6WoVhR+l97P47jzVRL2KIJeb+hfNjCgNC648vFSl7yToPjW/Oc5GuX8a6
 +Xa6Xkh1q6w1kPh/weqKqKjnWRfeFZ6kTDq2leA2q4KG+xzgTd+EniRv7xMvadYt2H/3
 eodUGO7cQPJjFV8WIUW5iBdMhzBVZPEN+Czjpf7bcLi226wJ3MuCoA7U84tOE0lwkndo
 8MSyV+R/9t5nPvZOr7WD8zOa5jniK7QJbah7n93eSnfsbkkQ48eo3M2zjhe8BtC3LF13
 zWnR3J15j2w3Pts7497lR1oVlOb9KcKRVXzDJD51719oJR/Aa+CZjjqQOB42oWXseq0s
 A9wQ==
X-Gm-Message-State: AB4q+uE0W/LB/C8in0GEBnXqYmposcj/Yl1RA++LXAc6iFd5gC8d0kW1
 cpyBZgEOBNMuV5qcAPYKgzCEDxXpM8Uq9OvunTbAEE45XAn0ET603w2+3U8pcyBnA8OYOa65DZO
 QRir3uhRLPeswz/b7MvzQ5He+Zu6m0Y1VGWZ8E9Agr/+cCH0OowvciasWuDttaUTcl6TY5gzQhz
 SuejcKY7UjJQgIl0L4KnQEQc3SxRpDe0M1uDgALtE7U5A8wTWmAflQdmJZ2/n5Wgedx9E=
X-Received: from qkms8.prod.google.com ([2002:a05:620a:308:b0:94c:a6cd:f7c4])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:298f:b0:94d:9170:ab5 with SMTP id
 af79cd13be357-94f138434e8mr1184308885a.64.1797612213345; 
 Fri, 18 Dec 2026 08:43:33 -0800 (PST)
Date: Fri, 18 Dec 2026 11:43:23 -0500
In-Reply-To: <20261218164323.1371258-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218164323.1371258-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218164323.1371258-6-markyacoub@google.com>
Subject: [PATCH i-g-t 5/5] tests/kms_mst: Run the MST suspend test on
 non-Intel drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Kunal Joshi <kunal1.joshi@intel.com>, Suraj Kandpal <suraj.kandpal@intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, Swati Sharma <swati2.sharma@intel.com>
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

select_non_joiner_modes() reaches intel_get_drm_devid() and aborts via
igt_assert() on non-Intel devices. Guard Intel joiner mode selection and
master pipe setup behind is_intel_device(), and require atomic
modesetting in the fixture since the test commits with COMMIT_ATOMIC.

With non-Intel pipe assignment and guarded Intel joiner helpers in
place, move kms_mst.c from tests/intel/ to tests/ and open DRIVER_ANY
so all atomic KMS drivers with DP MST and pipe CRC support can run
mst-suspend-read-crc.

Cc: Kunal Joshi <kunal1.joshi@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/{intel => }/kms_mst.c | 16 ++++++++++------
 tests/meson.build           |  2 +-
 2 files changed, 11 insertions(+), 7 deletions(-)
 rename tests/{intel => }/kms_mst.c (96%)

diff --git a/tests/intel/kms_mst.c b/tests/kms_mst.c
similarity index 96%
rename from tests/intel/kms_mst.c
rename to tests/kms_mst.c
index ea56726a3..8f484337f 100644
--- a/tests/intel/kms_mst.c
+++ b/tests/kms_mst.c
@@ -13,8 +13,8 @@
 
 #include "igt.h"
 #include "igt_sysfs.h"
-#include "kms_mst_helper.h"
-#include "kms_joiner_helper.h"
+#include "intel/kms_mst_helper.h"
+#include "intel/kms_joiner_helper.h"
 #include <limits.h>
 
 /**
@@ -257,7 +257,8 @@ run_mst_subset_and_verify(igt_display_t *display,
 							  SUBSET_NO_CRTC;
 	}
 
-	if (!select_non_joiner_modes(drm_fd, active_outputs, num_active))
+	if (is_intel_device(drm_fd) &&
+	    !select_non_joiner_modes(drm_fd, active_outputs, num_active))
 		return SUBSET_NO_FIT;
 
 	if (!fit_modes_with_primary_fb(display, active_outputs, num_active)) {
@@ -356,7 +357,7 @@ static void mst_suspend_read_crc(igt_display_t *display)
 	struct mst_root_info roots[IGT_MAX_PIPES];
 	igt_output_t *active_outputs[MAX_MST_OUTPUT];
 	uint32_t valid_pipes_mask = 0;
-	uint32_t master_pipes_mask;
+	uint32_t master_pipes_mask = 0;
 	int n_crtcs = igt_display_n_crtcs(display);
 	int num_roots, num_active, i;
 	igt_crtc_t *crtc;
@@ -364,7 +365,9 @@ static void mst_suspend_read_crc(igt_display_t *display)
 	for_each_crtc(display, crtc)
 		valid_pipes_mask |= BIT(crtc->hardware_pipe);
 
-	igt_set_all_master_pipes_for_platform(display, &master_pipes_mask);
+	if (is_intel_device(display->drm_fd))
+		igt_set_all_master_pipes_for_platform(display,
+						      &master_pipes_mask);
 
 	num_roots = discover_mst_roots(display, roots);
 	igt_require_f(num_roots > 0, "No MST roots found\n");
@@ -424,10 +427,11 @@ int igt_main()
 	int drm_fd;
 
 	igt_fixture() {
-		drm_fd = drm_open_driver_master(DRIVER_INTEL | DRIVER_XE);
+		drm_fd = drm_open_driver_master(DRIVER_ANY);
 		kmstest_set_vt_graphics_mode();
 		igt_require_pipe_crc(drm_fd);
 		igt_display_require(&display, drm_fd);
+		igt_require(display.is_atomic);
 		igt_display_require_output(&display);
 	}
 
diff --git a/tests/meson.build b/tests/meson.build
index 8cfb7ed2b..36da16186 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -46,6 +46,7 @@ test_progs = [
 	'kms_hdr',
 	'kms_invalid_mode',
 	'kms_lease',
+	'kms_mst',
 	'kms_multipipe_modeset',
 	'kms_panel_fitting',
 	'kms_pipe_crc_basic',
@@ -269,7 +270,6 @@ intel_kms_progs = [
 	'kms_joiner',
 	'kms_legacy_colorkey',
 	'kms_mmap_write_crc',
-	'kms_mst',
 	'kms_pipe_b_c_ivb',
 	'kms_pipe_stress',
 	'kms_pm_dc',
-- 
2.98.0.rc1.299.g237ac43ce3-goog

