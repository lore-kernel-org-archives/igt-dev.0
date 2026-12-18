Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD43606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VF3Q0K8i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A3FE11388E;
	Fri, 18 Dec 2026 16:32:30 +0000 (UTC)
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1311B113872
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:27:23 +0000 (UTC)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-536720195ebso40296951cf.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611242; x=1798216042;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XPRN2KJA0HOIrmfFssTMa1K/cXs4k6jNZV5wNXP5t6w=;
 b=VF3Q0K8ilfdpJR9nJrE/86Wvv7/YB5l2NFqDOGHy3erbozCegC1aiEks4SmAy6wNNJ
 fXh9F4Tvk32uZmeJHN3HanDhKc/UGLy1DsmDL0C1uOVA30jY1yLtxeJB7FsUwhrzlVJ7
 ltgoNgnbtEFMvlMg5ywBB20vRUsHxJD6+87LMi7WZ9L82msG3IpmdgjEBxersYaJqg43
 kVMDdXStav4O2B6KE6uOmsrdG6aGHxJkPsFRmSmuT98p/7SWileUEIE9C4PZVveYsDxi
 8HHV3auVWZMqXT/4KDcM4WQsXQW6GlXKlM3xGkSqftWJiwJMAtlxf4cP5d49bwf+dVjk
 9brQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611242; x=1798216042;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XPRN2KJA0HOIrmfFssTMa1K/cXs4k6jNZV5wNXP5t6w=;
 b=ErIil3swh/L3qlWhGskWUG5O3MEJD9Y/zlGS4jKFSS+4Gjtq8THroXsdM1YkEpSOy8
 uLmrmVvx1BMj/kFkS3K3rJzSPHV/0ejTBZL7hAOhkqVk7dcQDZOvWpKJih6tzXClkaXc
 42i+nswMJT6Q43NFRYhBQyhJGk+Mf4YySQHL340aiMjh7J6zZcy5t/K4kMj8XIoQevYh
 5BA8bkurBQym3yc34JC3yiMdUyxLin47cypoET9xU2wKxstrCTZepWgdJTzyhg17am27
 D4qE6EEtTP1IBhk+uHn14yboBYxUZXvrS0964606QZb0BmaysUA3d4jljkvoQP1XkCrz
 3sxA==
X-Gm-Message-State: AB4q+uHBbS2DxJTZGKNwoS//MYvyiyS3L3aUDMXM4vnuZ0DONO5j/k34
 wYTz0JlnpZuk4iGOpE+UsyasbBSEQW5dcnLivsjGsoTwYQUAGdZj91vZAQthGcFge/dVv6COBEh
 rPLm2Cb9TFIahmHmAwccH/KQIH8vTmFkSjg18hKz3gPrE0Jb//AkrleSAzNcOzzahb2E7ic2K39
 BwQXmc5tVChmoYS/qneCJtQyiCoXSW9AR1C0AuLtr9bnbPMOb9y8gRXF7iGVabOhwMEyY=
X-Received: from qtpp22-n1.prod.google.com
 ([2002:a05:622a:9d6:10b0:55e:b067:3e08])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5745:0:b0:55d:385e:2827 with SMTP id
 d75a77b69052e-56050ae76cdmr100231151cf.71.1797611241582; 
 Fri, 18 Dec 2026 08:27:21 -0800 (PST)
Date: Fri, 18 Dec 2026 11:27:04 -0500
In-Reply-To: <20261218162705.981179-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218162705.981179-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218162705.981179-4-markyacoub@google.com>
Subject: [PATCH i-g-t v2 3/4] tests/intel/kms_flip_tiling: Fix old_fb lifetime
 and lost-event hang
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, kamil.konieczny@linux.intel.com, 
 Mark Yacoub <markyacoub@google.com>, Jeevan B <jeevan.b@intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, 
 "=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?=" <ville.syrjala@linux.intel.com>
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

If a dynamic subtest skips or fails before reaching the end of
test_flip_tiling(), data->old_fb[] is left behind and later overwritten,
leaking FBs. Also, handle_lost_event() ignores the select() return value
and blocks forever in drmHandleEvent() if no pageflip event arrives.

Remove old_fb[] right after the first try_commit() replaces it on
screen, preserve active old_fb[] (and drop uncommitted fb[]) when a
prior iteration exited before committing, remove old_fb[] in
test_cleanup(), and only call drmHandleEvent() when select() returns 1.

v2: Add scoped maintainer Cc: trailers and Brett's Reviewed-by.

Cc: Jeevan B <jeevan.b@intel.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Brett Brotherton <bbrotherton@google.com>
---
 tests/intel/kms_flip_tiling.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/tests/intel/kms_flip_tiling.c b/tests/intel/kms_flip_tiling.c
index ff79e1458..aac48e409 100644
--- a/tests/intel/kms_flip_tiling.c
+++ b/tests/intel/kms_flip_tiling.c
@@ -115,7 +115,17 @@ test_flip_tiling(data_t *data, igt_crtc_t *crtc, igt_o=
utput_t *output,
 	igt_crc_t reference_crc, crc;
 	int fb_id, ret;
=20
-	memcpy(&data->old_fb, &data->fb, sizeof(data->fb));
+	if (data->old_fb[0].fb_id || data->old_fb[1].fb_id) {
+		/*
+		 * An earlier iteration exited before committing fb[], so old_fb[]
+		 * may still be on screen: keep it and drop the uncommitted fb[].
+		 */
+		igt_remove_fb(data->drm_fd, &data->fb[0]);
+		igt_remove_fb(data->drm_fd, &data->fb[1]);
+	} else {
+		memcpy(&data->old_fb, &data->fb, sizeof(data->fb));
+	}
+	memset(&data->fb, 0, sizeof(data->fb));
=20
 	mode =3D igt_output_get_mode(output);
=20
@@ -139,6 +149,9 @@ test_flip_tiling(data_t *data, igt_crtc_t *crtc, igt_ou=
tput_t *output,
 	igt_require_f(try_commit(&data->display) =3D=3D 0,
 		      "commit failed with " IGT_MODIFIER_FMT "\n",
 		      IGT_MODIFIER_ARGS(modifier[1]));
+	/* fb[1] replaced old_fb[] on screen. */
+	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
+	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
 	crtc_crc_new(data, crtc);
 	igt_pipe_crc_get_current(data->drm_fd, data->pipe_crc, &reference_crc);
=20
@@ -164,9 +177,6 @@ test_flip_tiling(data_t *data, igt_crtc_t *crtc, igt_ou=
tput_t *output,
 	/* Get a crc and compare with the reference. */
 	igt_pipe_crc_get_current(data->drm_fd, data->pipe_crc, &crc);
 	igt_assert_crc_equal(&reference_crc, &crc);
-
-	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
-	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
 }
=20
 static void test_cleanup(data_t *data, igt_output_t *output)
@@ -181,6 +191,8 @@ static void test_cleanup(data_t *data, igt_output_t *ou=
tput)
=20
 	igt_remove_fb(data->drm_fd, &data->fb[0]);
 	igt_remove_fb(data->drm_fd, &data->fb[1]);
+	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
+	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
 }
=20
 static void handle_lost_event(data_t *data) {
@@ -200,11 +212,10 @@ static void handle_lost_event(data_t *data) {
 	// TODO: if still failed may need to reset/restart everything to
 	// avoid consecutive tests failing.
=20
-	igt_assert(drmHandleEvent(data->drm_fd, &evctx) =3D=3D 0);
+	if (ret =3D=3D 1)
+		igt_assert(drmHandleEvent(data->drm_fd, &evctx) =3D=3D 0);
=20
 	data->flipevent_in_queue =3D false;
-	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
-	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
 }
=20
 static data_t data =3D {};
--=20
2.98.0.rc1.299.g237ac43ce3-goog

