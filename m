Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F871606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lGxXMFW3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9C0510E070;
	Thu, 10 Dec 2026 23:21:39 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EA4E10E043
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:17:37 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9308eafb465so76312085a.2
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796944657; x=1797549457;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vBFv1P4sYxmfmMdYO2q+M8DQ+yOnlzwhYMz62brOIYY=;
 b=lGxXMFW3oZ5ZJAcsysDKKYOU8K+qEMYNqneQqElbTVwTFoBWpvUCZgXvxrXTWHf6hP
 mMtkOu4Q3Lu+NHS7meK7F0wMHx6HivGCIjda5lHD00dyk8Gc/ME6BasyNVrRJ8X9EXDv
 WycwXXHIpP+Nu4fG0mStAK/s20BeFKlMB5f9rwrRlz1xjv5xBgmyzHsih6Yxa1fA4w3M
 rFgxF7fdJSzPS0B4xoF2IHSy2GwHNm4IuwiEZytUO/IpYDeYBhLaQLKLxwKxX6PJzTJY
 wNldmDhAejYDPYea1pKnKe76DItljrMLV/VjIcuyB1ENXDCxgHEC9A3KchCRMIAnGobr
 1q4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944657; x=1797549457;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vBFv1P4sYxmfmMdYO2q+M8DQ+yOnlzwhYMz62brOIYY=;
 b=VrqJUvprrmoVWwj7SBBd2+G6xCxKC9EFKh5Wq/UZZ9iKXFjsoUQ1t++KMMT12csrcm
 qARmqnFlLSJNNua4HZGCVQ+u7yTkok1ymMuLh/Xjr70ems11EPWKPvMgD09p6A47tZmF
 EOHlntj+O6VQmuG7/a4VOH9WvY7Q0Iy711UUvJwVJlm5xfM/hJGDByGLzvXt5m4qhmFT
 UAuxxtzZbQ81LYc7+fQxIpV7Gx0pM/Dg39bSFUlTxxT3+97d6oyLo5aXECwYi7C4j/xC
 Age2ZidodN7OaP1z5NaBPuP812zjBrpfIzcYM7Tf3HUQEOe1yIKXqHnjkQB2tNchKkIL
 XeTQ==
X-Gm-Message-State: APuU4Z/8Xmf7qmeYc3MN3HURq6xYlaOShCpOfM38iZQGOBmTgAndB9GR
 /f8RodK/s0u+0KzVjiP6Rma5i4vawgQi9EXGG/JRMo6yoAZb3jQV6c9TAsb73mdZdWQwia7tN/2
 mAj+BOdLPbLhwBqFrG5NZAGOqG11czmmoZIuQ77PHc1+HZLLeGI7BQgXiA0g67Spe+nc6zIp41Q
 C2LqoHraeM1jiAuhCUBX4eyxvlfGiMYlcsSHeVM4HbbYG/lYR9i8HCJd+UtgnEhyy2sUc=
X-Received: from qknuo8-n1.prod.google.com
 ([2002:a05:620a:6308:10b0:93f:2194:e3a7])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4490:b0:93f:5519:5e87 with SMTP id
 af79cd13be357-94ae6b396a8mr100707485a.4.1796944656405; 
 Thu, 10 Dec 2026 15:17:36 -0800 (PST)
Date: Thu, 10 Dec 2026 18:17:33 -0500
In-Reply-To: <20261210231733.1754386-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210231733.1754386-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/3] tests/kms_multipipe_modeset: Fit simultaneous modes
 within bandwidth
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

When multiple high-resolution displays are driven simultaneously,
their preferred modes can exceed link or display bandwidth and cause
the atomic commit to fail.

Call igt_fit_modes_in_bw() on the active CRTC-output assignment before
sizing the framebuffer and collecting reference CRCs, so both the
per-output reference CRCs and the simultaneous commit use the same
bandwidth-fitted modes. Clear any mode overrides on teardown.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_multipipe_modeset.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tests/kms_multipipe_modeset.c b/tests/kms_multipipe_modeset.c
index a29b0dac4..445d892d8 100644
--- a/tests/kms_multipipe_modeset.c
+++ b/tests/kms_multipipe_modeset.c
@@ -154,12 +154,20 @@ static void run_test(data_t *data, igt_output_t **outputs,
 	drmModeModeInfo *mode;
 	int i;
 
+	/* Fit simultaneous modes within available bandwidth before sizing FB */
+	for (i = 0; i < n_pairs; i++)
+		igt_output_set_crtc(outputs[i], crtcs[i]);
+
+	igt_require_f(igt_fit_modes_in_bw(display),
+		      "Unable to fit modes in bw\n");
+
 	for (i = 0; i < n_pairs; i++) {
 		mode = igt_output_get_mode(outputs[i]);
 		igt_assert(mode);
 
 		width = max(width, mode->hdisplay);
 		height = max(height, mode->vdisplay);
+		igt_output_set_crtc(outputs[i], NULL);
 	}
 
 	igt_create_pattern_fb(data->drm_fd, width, height, DRM_FORMAT_XRGB8888,
@@ -218,6 +226,7 @@ static void run_test(data_t *data, igt_output_t **outputs,
 						DRM_PLANE_TYPE_PRIMARY);
 		igt_plane_set_fb(plane, NULL);
 		igt_output_set_crtc(outputs[i], NULL);
+		igt_output_override_mode(outputs[i], NULL);
 	}
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

