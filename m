Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E82606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 14:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eUvt/Drz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63EB810E501;
	Thu, 17 Dec 2026 14:38:45 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 583C0112E05
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 14:35:27 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94cf0da7f56so182557885a.0
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 06:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797518126; x=1798122926;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bRYvi3IO2OpKOUF8ZxPjzpIc/rWNMqmZNQAtR6MBQ2s=;
 b=eUvt/Drz9C87cV0PnlSZHs9rktZL80hcDt0GvEXaBrSsqGi29XX5FJvz5cDYQj/gfI
 GImbcipdYAESwCf5AWic216aDC/Ccbo0u25mpED2nIzjzIKx/eFNusG1ETGq1mc2kzIo
 tBLIJNrkqClb2PAzBUaFbYVCel0NAajx8VDTHkHlMm7JN1IHhg+xU5SHAnGEN85t0osx
 +ATKMGWoHbwCLvD4atLTQfIxE26rKVbaec1zJTvH8h4oxlu5wGk7vY/bP1tecwQNp9tv
 LDvj626SCxQodWtHDIxQE2o44JjmIVkFh+ygxhgnyjQ5NQZ9I2iIp+UNYpFDmzxGGG34
 OPXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518126; x=1798122926;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bRYvi3IO2OpKOUF8ZxPjzpIc/rWNMqmZNQAtR6MBQ2s=;
 b=mMKNmIGDm83N4c1PBnpf/1iG5V7bZqJ+0sbrLYWkd+pq55qgktqrf7CJuZ5uH7/gFZ
 liECNz83nJM0tp4X+JkaptGCTBGXLD4B8C1gaIu+OTfCOsHTixg9+FhyXFbSV8pL6fwP
 nJXUDiQzi8qrQOKMHL5MWwladotxeAHBd9jYpvspqRA09qeDt/vFnNZdfPIK+0TDBwLm
 xrGtMWTolTU5yiU9gfxXZH5Vf499iyckm53sUw9yAilqTqFtmgc90NEVQMO3xmYFuTEB
 wN2RyJrVenTRwmcePH8Z34RHsiSLbTlHeT+mXMp/TmEjHciv3UZ1zCtx5VlhYq9PldWd
 pwoQ==
X-Gm-Message-State: AB4q+uGoKFvJ+rslcWnnCXUYVz1wY1GnU5KoEDp2hRPHGRtT/e0PtyYb
 cCWsxhMDLYnWZsRX6h6mhnl0NlcrhzK6mQU1HzAmfi+MMMRRYBbE4BjMHD2nqFPlssa5oZbhEjm
 XjUjEzc0Ps+B9hbkK+1Uw0eOhEbfh7ToMEj0i8Puw6UYzeaQBul5111d+N7bwjA/BKCkauGbQDF
 GGUKmM0IDvr8am/L0+iDhB1Pr8wQC/mRrp0LXXCAChSYu2OVPhenVrTymP/CLA69zyFZ0=
X-Received: from qkiu20.prod.google.com ([2002:a05:620a:c54:b0:94b:844:d31a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4895:b0:94e:49e3:9f1d with SMTP id
 af79cd13be357-94f12aa8d80mr338969785a.62.1797518125796; 
 Thu, 17 Dec 2026 06:35:25 -0800 (PST)
Date: Thu, 17 Dec 2026 09:35:21 -0500
In-Reply-To: <20261217143523.2607764-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217143523.2607764-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217143523.2607764-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/3] tests/kms_vrr: Don't request a flip event on setup
 commits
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

Both test_seamless_rr_basic() (DRRS path) and
test_seamless_virtual_rr_basic() pass DRM_MODE_PAGE_FLIP_EVENT on their
initial HIGH_RR_MODE setup commit without reading the resulting event.
Because prepare_test() already ran igt_display_commit2() and cleared
display->first_commit, that event stays queued in data->drm_fd.

When flip_and_measure() starts, its first get_kernel_event_ns() reads
the stale setup event instead of waiting for its own flip, shifting
every flip measurement by one frame, leaving an unread event at subtest
exit, and making do_flip() spin on -EBUSY.

Drop DRM_MODE_PAGE_FLIP_EVENT from both setup commits and use
igt_display_commit_atomic().

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_vrr.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
index eb5eb302d..913e1abde 100644
--- a/tests/kms_vrr.c
+++ b/tests/kms_vrr.c
@@ -1028,7 +1028,7 @@ test_seamless_rr_basic(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 		 * so switch to High clock mode as test preparation
 		 */
 		igt_output_override_mode(output, &data->switch_modes[HIGH_RR_MODE]);
-		igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_PAGE_FLIP_EVENT, NULL) == 0);
+		igt_display_commit_atomic(&data->display, 0, NULL);
 	}
 
 	rate[0] = vtest_ns.max;
@@ -1097,10 +1097,7 @@ test_seamless_virtual_rr_basic(data_t *data, igt_crtc_t *crtc,
 	 * switch to highest refresh rate mode.
 	 */
 	igt_output_override_mode(output, &data->switch_modes[HIGH_RR_MODE]);
-	igt_assert(igt_display_try_commit_atomic(&data->display,
-						 DRM_MODE_PAGE_FLIP_EVENT |
-						 DRM_MODE_ATOMIC_ALLOW_MODESET,
-						 NULL) == 0);
+	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
 
 	result = flip_and_measure(data, output, rate, 1, TEST_DURATION_NS);
 	igt_assert_f(result > 75,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

