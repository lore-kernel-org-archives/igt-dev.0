Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02807606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 14:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NhBvEyra
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A744E10E218;
	Wed, 16 Dec 2026 14:32:19 +0000 (UTC)
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E04DF1129B0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 14:28:03 +0000 (UTC)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-86c3a053d9bso36577577b3.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 06:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797431283; x=1798036083;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+8HCPjhDVOQKa8GYhQbGxnqiFkMFfcqV6zO1/oHADDg=;
 b=NhBvEyra5EwY8u2Cu6db3GL3jCVmDhxSBXifMNO2JT4mY/+p/6p8eMu/8wg8ZfcKJn
 zzhKPPbzFxiEzkGcv4es5Zt6dVlfUGOycZq6UdiefVlx/Uc2s6u6Txz59LWs3kLoThN9
 gq3fwJn8JnOg8tKd98b6BYlgbx+NEWGqehM9ff6x+xpGgIdvnDq05wQSD8aX628PWlSe
 1M5ghsWma6yctj8Phb47qMcGLuvjg62f73s3v45tuh38y5TnXRf3WAFmC8bfsR7wJBII
 wk5bLmJOSDt/OLJVbPdl4Qg5fkhZZzk7zObiNDH0YeRCQPlUzRzIAftF4cKQMqUrES3v
 glTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431283; x=1798036083;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+8HCPjhDVOQKa8GYhQbGxnqiFkMFfcqV6zO1/oHADDg=;
 b=gaQ332RSR3uyUXeRXuiSxFr/rwLpcZ9zwJKsJTWLhuaEtFBiZvc2+OdqoGmRj/Lr6t
 FF+ulz90OpeUlktwrGUyARbx6uzUbj0esbiaPVCnG7syeRh9e7sEo4SjmieyNpmb8KB9
 +Z89LJMDvcnLdrsOCBOXmOWKVUGGxhCxVkRoWmfsIt4iP0tiaSbXN2VaEpm4pT2UV1BM
 eLEoCwcS3ZkTkcyZgH4XaEs5uOX6RPH9jrBGXZBENdML5nWB3U5Kiyp/iqqfsO+IkWeZ
 nfFm9VsNyLUedoya8y/NXKqD8YtxAhSOqhPhGbdExCTP+pICi/AKfPgkQIA52kMc9vYf
 ew7Q==
X-Gm-Message-State: AB4q+uFXDEfYooFa5qElR1J05ooz4dX/1ATuW6NUKJru4PnuUYSIrvng
 NHRwwkMc7GCWTgBsSgcCRzKwuGcIlIHERRiU6Igwjk1hymDoG7VPpPCztWpSUyPHRaRXVIM0Gw+
 9BYKwcBcgb7a49ig55C1lsqlBjUhrSKHfpmUh0y6JyrGrYxLJFQ89p4vGuo4/8D+XZNQ52nO31l
 buKJqD9TGOOuyBoNGaPHW5xYURCSzLiAzblbXxsd8cQm/jBf5tjv/LFXskFzfGBG2OlOc=
X-Received: from ywbg11-n2.prod.google.com
 ([2002:a05:690c:e18b:20b0:8b4:cca7:549d])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690c:800a:10b0:8b7:5954:a729 with SMTP id
 00721157ae682-8b7baf5294amr10392247b3.2.1797431282695; 
 Wed, 16 Dec 2026 06:28:02 -0800 (PST)
Date: Wed, 16 Dec 2026 09:27:58 -0500
In-Reply-To: <20261216142758.3713717-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216142758.3713717-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216142758.3713717-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/3] tests/kms_hdr: Skip unsupported formats in
 test_hdr()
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

test_hdr() creates a framebuffer for each format in hdr_test_formats[]
(including DRM_FORMAT_XRGB16161616F) without checking whether the
primary plane supports that format and modifier. Drivers without FP16
support hit an assertion failure inside igt_create_fb() before reaching
igt_dynamic_f().

Check igt_plane_has_format_mod() after prepare_test() and skip
unsupported formats cleanly, mirroring the format check in
test_bpc_switch().

Fixes: 5d46625cfb21 ("tests/kms_hdr: add FP16 format coverage")
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_hdr.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tests/kms_hdr.c b/tests/kms_hdr.c
index 8cbd12de3..c7deb6031 100644
--- a/tests/kms_hdr.c
+++ b/tests/kms_hdr.c
@@ -647,6 +647,16 @@ static void test_hdr(data_t *data, uint32_t flags)
 				prepare_test(data, output,
 					     crtc);
 
+				if (!igt_plane_has_format_mod(data->primary,
+							      hdr_test_formats[i],
+							      DRM_FORMAT_MOD_LINEAR)) {
+					igt_info("%s: Primary plane doesn't support format %s.\n",
+						 igt_output_name(output),
+						 igt_format_str(hdr_test_formats[i]));
+					test_fini(data);
+					continue;
+				}
+
 				data->mode = igt_output_get_mode(output);
 				data->w = data->mode->hdisplay;
 				data->h = data->mode->vdisplay;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

