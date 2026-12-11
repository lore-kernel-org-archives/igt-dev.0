Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36EB606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pu0mv0up
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A627210EECA;
	Fri, 11 Dec 2026 19:29:33 +0000 (UTC)
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27DFE10EE93
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:19:24 +0000 (UTC)
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bc1e8d04b0so7019765e9.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016762; x=1797621562;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=R8H6OtpA7xc520Gs+3QKPxMqYphf7Iz3EokYm+dHWXc=;
 b=pu0mv0upy0CJ/Jrm3eX0XhTIAbGxMBadtQHkCRStGly/gF9201aITsqvDUC5szQTbB
 xn5N4l1H93gWhpJw9D6/VJTOkRnngLMViBbIHS1B04Dbh+U39hcutqBhXH7WWCczcJ4w
 2zb3yYrm8evWHMMWLyElslWxxhfNDJ+5cZ0ibpDLimYDjCTsg/3uyHF1PmqH3+zcqmh5
 +VKuhn1btX1BSmpB9rnSONOBevibNc8tttMpTwTgXuUQM5W08Ql55TnXlq476v2w1HFj
 O9CF89xvevkKoflFirqXl/UM/I6QxTiZBF+Dnl8BMmCm00Y7EgkWDWKaA1MCl/1yzVTL
 1yUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016762; x=1797621562;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R8H6OtpA7xc520Gs+3QKPxMqYphf7Iz3EokYm+dHWXc=;
 b=A/G1nazWal8G2q6fs0A/nlNwgotxigJ/JiYOujCm3qP6LSfm8ufIB8MnB7/gtLTZyp
 9997iMwFBBoujySPTWaHIUs3OX5XMI+tOe25XAj5TKHsoeHmzPZ1MZdBXxFCXP7zLgAc
 MF1p3FjYxAjNudmxrwvHuu09zOZVNRHcZVtM8BIUV1YXvZga7k6yPcTH72JEDKqeHbwo
 FLQAlHLhsRw/aTONAfRXAmaviKMuF4sOHvd2K1igFh45G7xq/Ki7b13bVxYu0F0rhhvr
 F9QDPXXT8Rigtp4ZjZs0KlXH2NByoGW16yij8nqcPrgpgOBmLoxCBcPpq5EFlzL5ysvz
 z8pA==
X-Gm-Message-State: APuU4Z/tiV/YSwlvOgXd5S/VgeoVAn2nv6en/cNXborzEUaCDYx5w3vH
 QaaWnvdPp5giGyp6d0LtpTdAjUDuSLNReFb3YUhDW+4yihc1s1m6rGx7bXhTWAdx0oBfBR+QY4i
 kY7zFlWkH1QrwQD7Djx4BUP9BET8vSSaHtkaL26/Lqje40gEdnRnkGVHyH6aLsngKTTt9rYiYVe
 f3JlMVwbMCuci/EZs7QOPFTXjOr8StK58No5wUSS4lBj/Plkg6pcaiNpxICPl1DviFTaQ=
X-Received: from wrwd3.prod.google.com ([2002:a5d:6443:0:b0:4e3:28cd:e753])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e47:b0:4bc:252a:19f7 with SMTP id
 5b1f17b1804b1-4bc27a31ea3mr74123955e9.27.1797016762295; 
 Fri, 11 Dec 2026 11:19:22 -0800 (PST)
Date: Fri, 11 Dec 2026 14:19:16 -0500
In-Reply-To: <20261211191918.2569150-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191918.2569150-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191918.2569150-2-markyacoub@google.com>
Subject: [PATCH i-g-t v5 1/3] tests/kms_plane_multiple: Query cursor size via
 DRM caps
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com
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

The test currently hardcodes SIZE_CURSOR to 128, which fails on
hardware whose maximum cursor size is smaller (such as 64x64).

Query DRM_CAP_CURSOR_WIDTH and DRM_CAP_CURSOR_HEIGHT in the fixture
and clamp the cursor plane size to SIZE_CURSOR.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Gil Dekel <gildekel@google.com>
Tested-by: Gil Dekel <gildekel@google.com>
---
 tests/kms_plane_multiple.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index 0d338eeb5..bfe6001e9 100644
--- a/tests/kms_plane_multiple.c
+++ b/tests/kms_plane_multiple.c
@@ -89,6 +89,7 @@ typedef struct {
 	igt_pipe_crc_t *pipe_crc1, *pipe_crc2;
 	igt_plane_t **plane1, **plane2;
 	struct igt_fb *fb1, *fb2;
+	int cursor_size;
 } data_t;
 
 /* Command line parameters. */
@@ -275,7 +276,7 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_t *color,
 		if (plane[i]->type == DRM_PLANE_TYPE_PRIMARY)
 			continue;
 		else if (plane[i]->type == DRM_PLANE_TYPE_CURSOR)
-			size[i] = SIZE_CURSOR;
+			size[i] = data->cursor_size;
 		else
 			size[i] = SIZE_PLANE;
 
@@ -650,12 +651,18 @@ struct option long_options[] = {
 int igt_main_args("", long_options, help_str, opt_handler, NULL)
 {
 	igt_fixture() {
+		uint64_t cursor_w, cursor_h;
+
 		data.drm_fd = drm_open_driver_master(DRIVER_ANY);
 		kmstest_set_vt_graphics_mode();
 		igt_require_pipe_crc(data.drm_fd);
 		igt_display_require(&data.display, data.drm_fd);
 		igt_require(data.display.is_atomic);
 		igt_display_require_output(&data.display);
+
+		do_or_die(drmGetCap(data.drm_fd, DRM_CAP_CURSOR_WIDTH, &cursor_w));
+		do_or_die(drmGetCap(data.drm_fd, DRM_CAP_CURSOR_HEIGHT, &cursor_h));
+		data.cursor_size = min_t(uint64_t, min(cursor_w, cursor_h), SIZE_CURSOR);
 	}
 
 	for (int i = 0; i < ARRAY_SIZE(subtests); i++) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

