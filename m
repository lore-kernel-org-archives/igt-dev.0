Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B809606A688
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zfp/DXey
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC5281138D1;
	Fri, 18 Dec 2026 16:49:52 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B5981138BE
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:43:31 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-921dafa1ce6so43067096d6.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797612210; x=1798217010;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tnjfaLH520Hdd+QaHrYliSMy/qxkjVRtWLSYHuctthE=;
 b=Zfp/DXey5otw8+8sMl7BVk6jX03KSFTyhUloImBBNY2mjBwWITNy1tsmr+rq92SBaT
 aa8A4M++bSa6foZ81ezCAcn57MdQmpSMs03wHet5JM9WrFvQCvNH8wBPAOsZwR1uLGD/
 qyqVdwBwIygELk1Lyfuo0f99WjnDXdKfJXaSkDv5gy/Ybp8Pj9cX7MND7goiAxKF/h5N
 XKVpDCMjngVaqxa68ONXtTVD8BbvRCnX2nzuA3RhcRdw3aXcq5JKNavTnw5B6qhR2UDu
 h+rBu1WLuep/CsY/jXyqEbnrv9bjSqn5qp7uRedxHUpkGJsooNyUiLAtSaQJuy4eJ/4k
 y27Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612210; x=1798217010;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tnjfaLH520Hdd+QaHrYliSMy/qxkjVRtWLSYHuctthE=;
 b=0AS12FCSlUkjb0LZaKASV1v/HCGGa8Rw41BS8HiItPOHjY4c7Oq7GUjFzmy+QLW+xO
 +TlXdC+imPAwuktWEZJFSkfOpiC01gIygMdoUYa99LnwT8RL+tJfeThvWY426CKkv896
 4CVHCjW0ZOD2O3AKaHjytvRkEIZ6zbrzgzZd+zgfqeKnWZ5U6xBTutjP35pzyGlTqvGZ
 izDD7+8JqFzEq0gm7hK6xoNQn74s+F0GyMsVL15OLmU/AJt7dpiWUw84rtqSe5BU1FdI
 HQP+cyb3hKZhsgmpADJoJbXwTCz7nYQf3kVCJpvUhTKgZ+jOpxyPi4cF78Xyw+kdJs9g
 cOCg==
X-Gm-Message-State: AB4q+uGrTs/7TvlLpqc6YNW2xDWZe72t1qodypxiAh4UGDYDIy69P6t3
 IYsEIwcXxHsJZdve+/kP+E2gean4B9jBBXaKoa83d8vMiqrvPOOTOijSXtzUJo0u2H2hu2Hz6BX
 jF2gAW6itge5bDnWpSvV9fm0TkQAQ52/AaWMrUDGXXuDt4vuRBx+RBsTQL0Cv/jjqe7lqFK3cNE
 uK+8QWeptgVG2XDIEBqo/aS0etQN9dtpraP2zwLD8WABsJJ6ASgiYQ2Nb5h4VTUGKi1yY=
X-Received: from qvbqk17.prod.google.com ([2002:ad4:5611:0:b0:921:eca8:bc49])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:5296:b0:924:3036:c8d8 with SMTP id
 6a1803df08f44-924533d789cmr107160356d6.22.1797612209860; 
 Fri, 18 Dec 2026 08:43:29 -0800 (PST)
Date: Fri, 18 Dec 2026 11:43:21 -0500
In-Reply-To: <20261218164323.1371258-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218164323.1371258-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218164323.1371258-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/5] tests/intel/kms_mst: Fit modes with primary planes
 attached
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

run_mst_subset_and_verify() calls igt_fit_modes_in_bw() before any
primary plane framebuffer is attached. Drivers such as amdgpu reject
an active CRTC with no primary plane with -EINVAL, and drivers such as
msm DPU omit plane fetch bandwidth when no primary plane is attached.

Attach a single XRGB8888 linear framebuffer sized to the max mode
dimensions across active outputs to each primary plane during the
TEST_ONLY mode-fitting probe, then detach and remove it before
creating the per-output framebuffers.

Cc: Kunal Joshi <kunal1.joshi@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_mst.c | 42 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/tests/intel/kms_mst.c b/tests/intel/kms_mst.c
index 8b04cd3cf..fcbbe1238 100644
--- a/tests/intel/kms_mst.c
+++ b/tests/intel/kms_mst.c
@@ -155,6 +155,46 @@ static void create_fbs_for_outputs(int drm_fd, igt_output_t **outputs,
 	}
 }
 
+/*
+ * Fit modes with primary planes attached: some drivers reject an enabled CRTC
+ * without a primary plane, or skip plane bandwidth in the TEST_ONLY probe.
+ */
+static bool fit_modes_with_primary_fb(igt_display_t *display,
+				      igt_output_t **outputs, int num_outputs)
+{
+	igt_plane_t *primaries[MAX_MST_OUTPUT];
+	uint16_t width = 0, height = 0;
+	drmModeModeInfo *mode;
+	struct igt_fb fb;
+	bool fitted;
+	int i;
+
+	for (i = 0; i < num_outputs; i++) {
+		primaries[i] = igt_output_get_plane_type(outputs[i],
+							 DRM_PLANE_TYPE_PRIMARY);
+		for_each_connector_mode(outputs[i], mode) {
+			width = max(width, mode->hdisplay);
+			height = max(height, mode->vdisplay);
+		}
+	}
+	if (!width || !height)
+		return false;
+
+	/* Only used in TEST_ONLY commits, so its contents do not matter. */
+	igt_create_fb(display->drm_fd, width, height, DRM_FORMAT_XRGB8888,
+		      DRM_FORMAT_MOD_LINEAR, &fb);
+	for (i = 0; i < num_outputs; i++)
+		igt_plane_set_fb(primaries[i], &fb);
+
+	fitted = igt_fit_modes_in_bw(display);
+
+	for (i = 0; i < num_outputs; i++)
+		igt_plane_set_fb(primaries[i], NULL);
+	igt_remove_fb(display->drm_fd, &fb);
+
+	return fitted;
+}
+
 static void run_mst_subset_and_verify(igt_display_t *display,
 				      igt_output_t **active_outputs,
 				      int num_active,
@@ -183,7 +223,7 @@ static void run_mst_subset_and_verify(igt_display_t *display,
 
 	select_non_joiner_modes(drm_fd, active_outputs, num_active);
 
-	igt_require_f(igt_fit_modes_in_bw(display),
+	igt_require_f(fit_modes_with_primary_fb(display, active_outputs, num_active),
 		      "Unable to fit modes in bw\n");
 
 	create_fbs_for_outputs(drm_fd, active_outputs, num_active, fbs);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

