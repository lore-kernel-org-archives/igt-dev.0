Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C544606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BkyYGHRW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08032113965;
	Fri, 18 Dec 2026 18:24:43 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A8CB10F22B
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 18:20:29 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9308eafb465so612583685a.2
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 10:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797618028; x=1798222828;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=c2nmJrigqjqVv65fGGNNjxf7eAqdY2iBb8Onpxg2Uqk=;
 b=BkyYGHRWXrWOwJKPuuxVL1awEX2i7UMsbUH8mnQ2OI5LEMLGovU1BcHGc6YGmhS8kZ
 d7TwfpXbT+DxGhRMDEyYMSdQD4ZunB+TDlxjmov1nmA7E9N+hdE+y75WIxPm41l2PQlB
 CsQF3uoIvishbmtImPN5lv73tx68TUxy0kHwmtkYfTpH1yl54aGCIO94RKzVhFtv9O3U
 VI0Y7QB2bAc8fensiX3KH9hYgvUtKeAHbBoKRS4rWFGsraI0w3UqB1Cw0m0R9m1qBt51
 RBdXp//+PzrM/qm8FVZXcHsEy2m+SD3SUrnez20u4jwkXNWQjFvctZdYW+NFHwjV3rKV
 iNDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797618028; x=1798222828;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c2nmJrigqjqVv65fGGNNjxf7eAqdY2iBb8Onpxg2Uqk=;
 b=wpGkYBF8Oke2Mt0KSPeLknT8PuPHvXEVXfMeZOICwbCgORWAnB/cWKoXKQcuyf128Z
 xMhxfFp+Mo2Rfejd/c903AInwxuLcg6kuOJw/ZVaeMe+ItOe7XW4dPAoPOLTUrFzmBY5
 0ZQVgeWzgo4S5psrHay6lHT9xE6Xp1OvTQvuaugEAp8mqdOdbYRSMtD1rsaxf/IeiYBl
 30A7j3/mmDqtp+LIwWrTTHh8GQdAT7/Arp28x05YBgtpQw9axWMQqiHKB98Pe1QPPQoi
 z423XBAPp1/ug6JtfagwDsofaK6xUBGGfezTPi5juzt7+ylh/f8ZtGP+8tE5bye1yEIr
 +IWA==
X-Gm-Message-State: AB4q+uFlPTdLIaI8axv6KUb2ttoCHjsPtAV/iPnXGGWgd72U6J11DTXv
 xtlDPI+0NeRZaQEeLXiKt15RoxBbIeSBt8IcXoFq/h8V01qsCVsMYxy12nJeFrb13EdOVFX6J5u
 Q1c8mpkerCqgxQZ0vx3wQ5hgdKvWQ38+rn6zu0LBYlcWRRoCAlI+11rH2AbRYMWmXJVCgySE0LJ
 Itp2oWHWdXu5a0FgAWs1zeu6bhe/HZPGuO3dkqBU0acmWHwVkLkAtgk7B42tLCkpG1QLk=
X-Received: from qkk8.prod.google.com ([2002:a05:620a:9608:b0:94d:1874:f1a9])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:a805:b0:93f:2ab9:7294 with SMTP id
 af79cd13be357-94f11ff6d5dmr882045985a.29.1797618027425; 
 Fri, 18 Dec 2026 10:20:27 -0800 (PST)
Date: Fri, 18 Dec 2026 13:20:22 -0500
In-Reply-To: <20261218182024.3622464-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218182024.3622464-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218182024.3622464-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/3] tests/unigraf/unigraf_lt: Copy probed mode before
 igt_output_set_crtc
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, louis.chauvet@bootlin.com, 
 kory.maincent@bootlin.com, kamil.konieczny@linux.intel.com, 
 Mark Yacoub <markyacoub@google.com>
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

init_output_and_display_pattern() keeps a pointer into conn->modes[0]
after replacing output->config.connector. Calling igt_output_set_crtc()
immediately afterward refreshes the output and frees that connector,
leaving the mode pointer dangling for the framebuffer, plane, and
override-mode calls that follow.

Copy the first mode by value into a local struct and free conn in the
loop instead of mutating output->config.connector, which
igt_output_set_crtc() replaces anyway.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 tests/unigraf/unigraf_lt.c | 36 ++++++++++++++----------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/tests/unigraf/unigraf_lt.c b/tests/unigraf/unigraf_lt.c
index e46f4262e..c9530f179 100644
--- a/tests/unigraf/unigraf_lt.c
+++ b/tests/unigraf/unigraf_lt.c
@@ -38,7 +38,7 @@ static void init_output_and_display_pattern(igt_display_t *display, igt_output_t
 	igt_crtc_t *crtc;
 	struct igt_fb fb;
 	igt_plane_t *primary;
-	drmModeModeInfo *mode = NULL;
+	drmModeModeInfo mode = {};
 	int fb_id;
 	int retries = 10;
 
@@ -51,36 +51,28 @@ static void init_output_and_display_pattern(igt_display_t *display, igt_output_t
 		/* Force an active hardware probe instead of a cached one */
 		drmModeConnector *conn = drmModeGetConnector(display->drm_fd, output->id);
 
-		if (conn && conn->count_modes > 0) {
-			/* Found dynamically probed modes! Update the output config */
-			drmModeFreeConnector(output->config.connector);
-			output->config.connector = conn;
-
-			/* DO NOT call igt_output_refresh here! It would free our probed
-			 * connector and replace it with drmModeGetConnectorCurrent. */
-			mode = &conn->modes[0];
-			if (mode && mode->hdisplay > 0)
-				break;
-		} else if (conn) {
-			drmModeFreeConnector(conn);
-		}
+		if (conn && conn->count_modes > 0)
+			mode = conn->modes[0];
+		drmModeFreeConnector(conn);
+		if (mode.hdisplay > 0)
+			break;
 
 		igt_info("Waiting for connector modes to repopulate after HPD pulse... (%d)\n",
 			 retries);
 		sleep(1);
 	}
 
-	igt_assert(mode);
+	igt_assert(mode.hdisplay > 0);
 
 	igt_output_set_crtc(output, 0);
 	crtc = igt_get_crtc_for_output(display, output);
 	igt_output_set_crtc(output, crtc);
 
-	igt_info("Final Mode: %dx%d\n", mode->hdisplay, mode->vdisplay);
+	igt_info("Final Mode: %dx%d\n", mode.hdisplay, mode.vdisplay);
 
 	/* Create a framebuffer with a solid color pattern */
-	fb_id = igt_create_color_pattern_fb(display->drm_fd, mode->hdisplay,
-					    mode->vdisplay, DRM_FORMAT_XRGB8888,
+	fb_id = igt_create_color_pattern_fb(display->drm_fd, mode.hdisplay,
+					    mode.vdisplay, DRM_FORMAT_XRGB8888,
 					    DRM_FORMAT_MOD_LINEAR, 0, 0, 0, &fb);
 	igt_assert(fb_id > 0);
 
@@ -88,9 +80,9 @@ static void init_output_and_display_pattern(igt_display_t *display, igt_output_t
 
 	igt_assert(primary);
 
-	igt_plane_set_size(primary, mode->hdisplay, mode->vdisplay);
+	igt_plane_set_size(primary, mode.hdisplay, mode.vdisplay);
 	igt_plane_set_fb(primary, &fb);
-	igt_output_override_mode(output, mode);
+	igt_output_override_mode(output, &mode);
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
 
@@ -101,8 +93,8 @@ static void init_output_and_display_pattern(igt_display_t *display, igt_output_t
 	igt_plane_set_prop_value(primary, IGT_PLANE_FB_ID, fb.fb_id);
 	igt_plane_set_prop_value(primary, IGT_PLANE_CRTC_X, 0);
 	igt_plane_set_prop_value(primary, IGT_PLANE_CRTC_Y, 0);
-	igt_plane_set_prop_value(primary, IGT_PLANE_CRTC_W, mode->hdisplay);
-	igt_plane_set_prop_value(primary, IGT_PLANE_CRTC_H, mode->vdisplay);
+	igt_plane_set_prop_value(primary, IGT_PLANE_CRTC_W, mode.hdisplay);
+	igt_plane_set_prop_value(primary, IGT_PLANE_CRTC_H, mode.vdisplay);
 
 	/* Commit the changes atomically */
 	igt_display_commit_atomic(display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
-- 
2.98.0.rc2.307.g244b56dba8-goog

