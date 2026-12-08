Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC783606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CNiBafjx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77B6D10E56D;
	Tue,  8 Dec 2026 21:49:41 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B24E210FE92
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:47:38 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f26dd2165so8561885a.3
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796766458; x=1797371258;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wNEOSrkvs2InOloCI6fIa334/DQVV0oa9BhJcXMzqwo=;
 b=CNiBafjxVU428CCSCKVakEx8vvHNsgasE9Vx9WLhqsp/+LbzrCFEwd28JooOTPPB1y
 TGq+Dy2GXgbXZMKfJqMaL1gKqoa6obAGmRKSI0pvQfATbtIVDg+Pwj9WvOUoVV/q0Dw+
 06Ss5msfw6PqA5BICJEF4KLRCOlWDyop2znFiYxZFc5U3c0ONyZgo+4FsHl80nJd2bud
 QoLJ/psrEb5Pw+9cJVtQ/nd1d/oYhsBU/Jmxg9s2y2/457oErAIbtv6BAaJvH2OFs4p3
 0o4ufsEo9GZIXufzaTyHaeUwoDZ4s86GxW8gcF+qp0EJtNYVcpQnoieCuogT4KXb9Fes
 G1tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796766458; x=1797371258;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wNEOSrkvs2InOloCI6fIa334/DQVV0oa9BhJcXMzqwo=;
 b=mdaOYGUm2e8tDkuLJoad5uqTKmG3Iq/7vFKmo+8wTfrU9w8rvx8Z0RGn1W8YrihVsz
 ZkH4NIkBwQAc3cev0eGbqPx05HmkqJ+RdYsQY3ZJ54P3Jw82lJon5V3lo1gbJ4riPr68
 d2B0qVWcHisFlARa5QZv3f2tzrm+27z8DwtvBRkZR4nltxbIMrY0E/V61jTFhKevSXP5
 fTrDeXnjNQIIdQxwMEjH2Udi41yh7DrUcT5ZPgO8BLV8lVzjVRt/6PrANXpynNbRY1ke
 xDVRa7I8o/Y4S6AdpJan1BIJVTeiI743Lly9ZEUiCSMvCMjKWkC/Vlzuxkorpp71Gq5D
 nHEw==
X-Gm-Message-State: APuU4Z+bLHP6QmqbJ3IclXg1Q14HZEFHlEPa/VSD+2dn3KyrQkT0ihRY
 iJXACVfFkY1UxawKr4J22TM5TT1P8Of9FVq0Y1Dqiyx8tXNYOJ14fdWy9lt+FmGbOqj6Rhcsn3N
 k4xbbkZWo1pB2yGb+V8X+eHPqMArDbkAFJcjS9LPToODmkL3TvOkpVFAsBE6upnKETJpGDXn+i+
 g659iNOIRYkbz5L2W268vjUJA6/hI+M5bzSfuNkoqGsTE3HMwnc4zBznF9IpVJiYYuOG0=
X-Received: from qkab11.prod.google.com ([2002:a05:620a:88b:b0:949:75e8:9e97])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2b89:b0:93c:5bfb:9a80 with SMTP id
 af79cd13be357-94ac2ccc96bmr164543885a.3.1796766457394; 
 Tue, 08 Dec 2026 13:47:37 -0800 (PST)
Date: Tue,  8 Dec 2026 16:47:33 -0500
In-Reply-To: <20261208214736.2122879-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208214736.2122879-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208214736.2122879-2-markyacoub@google.com>
Subject: [PATCH i-g-t v4 1/3] tests/kms_plane_multiple: Query cursor size via
 DRM caps
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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
2.56.1.987.g2ec0ab4260-goog

