Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C36606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 18:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YNJQAnwo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DB041132F7;
	Thu, 17 Dec 2026 18:00:47 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EABCC1132C7
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:51:18 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55dbf67a45dso12994851cf.2
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 09:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797529878; x=1798134678;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=c5F7c0Mxj0w046KUy7L+dSrDEKdlaNwBPhBn9y5Fz6g=;
 b=YNJQAnwoPgKveGWybq4RjKv6a69vLAHDLC4yJag57GlXMIWCZRQ+qOS9bJh11JjLMi
 1e1ipDnZ9Gxd+iJckGpPRrgp5ofkWlSDygDlop3MPvRci8ukiAUGhKuOCYp4Sf0na11k
 95FCPqOR2Il2MK/EWTGnhqhiyqhPCKCUkBNKQUUXpvGcJFAYMnZiqoRBxdRGgh6hBcoy
 D3Xh089fS3gZ0lFjFO7LTtYluXvvcEc48NwCYZJufhMycY3pJ87nZNnNkkMiWT8GSkF+
 XkZjEoKXwEukF/oflBlOyEIa1Z64YpAvYikHXU37HN15fKtoRYLTrd/NeO1FYRVMKy3+
 0mvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797529878; x=1798134678;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c5F7c0Mxj0w046KUy7L+dSrDEKdlaNwBPhBn9y5Fz6g=;
 b=AWRzEoSaEvIuaYI9XE221fXeYjBYGiGT41J1K+vL0QKC1jHpev8CfoJsvUppQV/jKd
 Mx9VTEvRMGmEOixypa/kZiz9KJEszjnJ2KfQUjWPwkFLvL9OztynPNHXfO0XNLL0C4BS
 m1wIrNwYSluo7ffyUzhdLY/RpJCfSiT00CJuhlZAwjkTNvQTWLrlQ8vTwTOcZTEuw+s7
 y8auWXd1EZoCgTyY/ZScVrP+LHyg6ZKhBd9ATIe9zo9WkUViETmXDpBMO4Slt3Nd5Cvn
 2lE0ZsohKT/jbB+CNhhPEy6WghmwMf6wSTYAFLFV3g7OUf4nGpgm18P7QN6QUa+Lp1My
 Ek0A==
X-Gm-Message-State: AB4q+uFkPY+ADtXvKtcoKnDlddluO2lbyjfIqgUKpBd0lkzVIL784BnP
 0cLoRFIcBa5pgDCkzWGM4B8nikXEkB63B78eRlBco2+vjeyg3whDuxMTUhqzkArhq0BUP+UJLDb
 99/2VKPjWn6CxaGStgcCJTomGOqzgO6GNGQV3otv9a5Y7T9X33j6NqLcD/UapyEJzHpkU5a9BZ+
 IFoEpIa51Wxnxdhr3FB3+TG2pC1o8qMOovIHZLixh96DBRJh0A0vueR+3uYDCUDP41NvY=
X-Received: from qtxx1-n1.prod.google.com
 ([2002:a05:622a:aac1:10b0:560:35d4:6206])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:351:b0:560:513b:4560 with SMTP id
 d75a77b69052e-560513b48f2mr43442581cf.9.1797529877376; 
 Thu, 17 Dec 2026 09:51:17 -0800 (PST)
Date: Thu, 17 Dec 2026 12:50:53 -0500
In-Reply-To: <20261217175110.2726334-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217175110.2726334-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217175110.2726334-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/4] tests/intel/kms_flip_tiling: Fix old_fb lifetime
 and lost-event hang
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

If a dynamic subtest skips or fails before reaching the end of
test_flip_tiling(), data->old_fb[] is left behind and later overwritten,
leaking FBs. Also, handle_lost_event() ignores the select() return value
and blocks forever in drmHandleEvent() if no pageflip event arrives.

Remove old_fb[] right after the first try_commit() replaces it on
screen, preserve active old_fb[] (and drop uncommitted fb[]) when a
prior iteration exited before committing, remove old_fb[] in
test_cleanup(), and only call drmHandleEvent() when select() returns 1.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_flip_tiling.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/tests/intel/kms_flip_tiling.c b/tests/intel/kms_flip_tiling.c
index ff79e1458..aac48e409 100644
--- a/tests/intel/kms_flip_tiling.c
+++ b/tests/intel/kms_flip_tiling.c
@@ -115,7 +115,17 @@ test_flip_tiling(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 	igt_crc_t reference_crc, crc;
 	int fb_id, ret;
 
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
 
 	mode = igt_output_get_mode(output);
 
@@ -139,6 +149,9 @@ test_flip_tiling(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 	igt_require_f(try_commit(&data->display) == 0,
 		      "commit failed with " IGT_MODIFIER_FMT "\n",
 		      IGT_MODIFIER_ARGS(modifier[1]));
+	/* fb[1] replaced old_fb[] on screen. */
+	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
+	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
 	crtc_crc_new(data, crtc);
 	igt_pipe_crc_get_current(data->drm_fd, data->pipe_crc, &reference_crc);
 
@@ -164,9 +177,6 @@ test_flip_tiling(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 	/* Get a crc and compare with the reference. */
 	igt_pipe_crc_get_current(data->drm_fd, data->pipe_crc, &crc);
 	igt_assert_crc_equal(&reference_crc, &crc);
-
-	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
-	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
 }
 
 static void test_cleanup(data_t *data, igt_output_t *output)
@@ -181,6 +191,8 @@ static void test_cleanup(data_t *data, igt_output_t *output)
 
 	igt_remove_fb(data->drm_fd, &data->fb[0]);
 	igt_remove_fb(data->drm_fd, &data->fb[1]);
+	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
+	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
 }
 
 static void handle_lost_event(data_t *data) {
@@ -200,11 +212,10 @@ static void handle_lost_event(data_t *data) {
 	// TODO: if still failed may need to reset/restart everything to
 	// avoid consecutive tests failing.
 
-	igt_assert(drmHandleEvent(data->drm_fd, &evctx) == 0);
+	if (ret == 1)
+		igt_assert(drmHandleEvent(data->drm_fd, &evctx) == 0);
 
 	data->flipevent_in_queue = false;
-	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
-	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
 }
 
 static data_t data = {};
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

