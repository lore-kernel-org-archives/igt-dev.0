Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CED606A338
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bohIdta/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3995310E3B1;
	Wed, 16 Dec 2026 20:36:49 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C23A710EEF6
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 20:34:42 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92109408212so38758076d6.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 12:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797453282; x=1798058082;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mptyKrCnYfD6nF15o3yOOUhGtQYMm5eqalov6G62v4w=;
 b=bohIdta/FL4s1QDrE5R9avTTBfWad5NsV2ZTT/76O8q2ns2+zswIHbEGDQFuDqJRhp
 +q5dJkWlQjMmW/tfd+mex9cJXn4qHAT3dQDa/5dSulo1NRexs0CwHTwfN8/2Jxc4K3A5
 /ke0cGrGF5RXCnI+b4zAInsbMPIJyIOJ8h9tXvZbC6pZ1gCd7LXIJPjOV1pGNQ/VRquA
 G3lA6LANFRfO3Qpb7Vugn6jqmMdAKLoL02YnxzCVdRlkEPfYN3Xf46FQ6blb0Sle6FR3
 tktO4iarPQXIZuP3fw6DWkuq+D+jpxjjFRLeNp00Pwz3hs7yAzVNNPIZnOQqLqeq2kj5
 vSwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797453282; x=1798058082;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mptyKrCnYfD6nF15o3yOOUhGtQYMm5eqalov6G62v4w=;
 b=q7VZCSS8jBctFFaWnChtJXz+eJcLTklYBUk2ffoEYBNRZMmullOzQxUYV3Ac8y/Zre
 r/ERjd4Fi4ce68/I1+gln5bZveS9yyCPmcCki3jeV1Y003hku7/x2z5NduxcizSBXWLG
 7DUEDNOPHxa+djhhTB15hn4EN26IGw0D+gepMGgBmA+OXuoAkKrT12cf5stPmFGjtqJw
 6sSOGZRmjWAjg/anCjCRnkcA8qt7HyRDsIAbFAewbFObWddDFWqfCp1hOijOGjDoS+UL
 1pZzrkCveLHnbo5KRwC3GE/J5K3CDnkP2udF1tpmzyqDYOtj7TqKRk3ffM7XHE46IhXh
 YKmA==
X-Gm-Message-State: AB4q+uEyFdE0YySC9mjLVEXfWpeSfAslhXRL9j8bHV4nPdAzedKoifaW
 qYKfbmT6UH/yC7v/phR17RPlzXjS0VeRMys8qYeFkGO0t2oLvQdZ1UxKJM4nQK8BdhIDdudUxol
 4HpUw5Eutkx2RpTEh40aSbAcuUaPJQ3Pm5SZAJ3bznCAs9pYSDDCzH2VFSlVKVCr4gteetL+KBk
 n+Mu6dVXijYAAn6m08K+6KhXYxZsiMH7RtxcsIt4CGZrXBOoi13Nh5d6DyJaC+pZFeU+I=
X-Received: from qvbhu15.prod.google.com
 ([2002:a05:6214:234f:b0:923:e69f:9f14])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:85cb:10b0:924:3cfe:7c51 with SMTP id
 6a1803df08f44-9243cfe7f34mr34054706d6.44.1797453281446; 
 Wed, 16 Dec 2026 12:34:41 -0800 (PST)
Date: Wed, 16 Dec 2026 15:34:36 -0500
In-Reply-To: <20261216203436.1998960-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216203436.1998960-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216203436.1998960-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/3] tests/kms_color_pipeline: Move to common tests and
 open DRIVER_ANY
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

Commit 79d3771d186a ("tests/intel/kms_color_pipeline: move
driver-specific test to intel's folder") moved kms_color_pipeline under
tests/intel/ and restricted it to DRIVER_INTEL | DRIVER_XE on the
assumption that other drivers supporting colorops also expose writeback
connectors for kms_colorop.

Non-Intel KMS drivers that support pipe CRC without a writeback
connector (such as mediatek-drm) skip all plane subtests in kms_colorop
and need CRC-based plane color pipeline coverage. With the portability
fixes in place, nothing in kms_color_pipeline.c is Intel-specific, and
crtc_output_combo_valid() only adds Intel bigjoiner checks on Intel
devices.

Move kms_color_pipeline.c back to tests/, open DRIVER_ANY, and add
igt_require(has_plane_color_pipeline) in the fixture (matching
kms_chamelium_color_pipeline) so kernels without
DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE skip immediately. Drivers with no
plane exposing COLOR_PIPELINE skip each subtest.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/{intel => }/kms_color_pipeline.c | 3 ++-
 tests/meson.build                      | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)
 rename tests/{intel => }/kms_color_pipeline.c (99%)

diff --git a/tests/intel/kms_color_pipeline.c b/tests/kms_color_pipeline.c
similarity index 99%
rename from tests/intel/kms_color_pipeline.c
rename to tests/kms_color_pipeline.c
index 4042df087..0afb45852 100644
--- a/tests/intel/kms_color_pipeline.c
+++ b/tests/kms_color_pipeline.c
@@ -745,7 +745,7 @@ int igt_main()
 	data_t data = {};
 
 	igt_fixture() {
-		data.drm_fd = drm_open_driver_master(DRIVER_INTEL | DRIVER_XE);
+		data.drm_fd = drm_open_driver_master(DRIVER_ANY);
 
 		/*
 		 * Plane color pipeline support requires atomic modesetting.
@@ -764,6 +764,7 @@ int igt_main()
 		igt_display_require(&data.display, data.drm_fd);
 		data.display.has_plane_color_pipeline = has_plane_color_pipeline;
 		igt_require(data.display.is_atomic);
+		igt_require(has_plane_color_pipeline);
 	}
 
 	igt_subtest_group()
diff --git a/tests/meson.build b/tests/meson.build
index f543e955e..a7c657a46 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -25,6 +25,7 @@ test_progs = [
 	'kms_atomic_transition',
 	'kms_bw',
 	'kms_color',
+	'kms_color_pipeline',
 	'kms_concurrent',
 	'kms_colorop',
 	'kms_content_protection',
@@ -251,7 +252,6 @@ intel_kms_progs = [
 	'kms_busy',
 	'kms_ccs',
 	'kms_cdclk',
-	'kms_color_pipeline',
 	'kms_dirtyfb',
 	'kms_dp_link_training',
         'kms_dp_linktrain_fallback',
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

