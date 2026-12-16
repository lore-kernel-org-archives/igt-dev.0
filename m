Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9915606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 14:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWYufdRx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FFB61129AD;
	Wed, 16 Dec 2026 14:30:16 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EB641129AE
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 14:28:02 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921d32919a3so51238256d6.2
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 06:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797431281; x=1798036081;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XNzJhnZi2lbrniJbhr7WFQGTJvI+BTW/7cFJkF6W2ts=;
 b=OWYufdRx5xkVQfX5jLrg8clmEv2+QyAjUSkE5BgYkWqtZ5MH1SYtxHH45iiu+vMo8Q
 bmT/62/0ADBSB7cwaEiGnOFWbQinCs1eNC1l7yhIsDcFDin75mEHgMLXMDXhW/ah0j15
 ZEp2BcRUztXX13ffFwyJr4WJBz+tIyY+mKVE6BUJKGvF10nZ1dGntkm3bYtVpz8uUSlZ
 VezyPPvQWsSUri/sCgvDRtDCYf5ToG8ZnZm0MimScFqqzKwVeuC01mBWvLW9EAJFDIn2
 gv++anEaer3ZxdCjfp2KBM7Jd5MjjmXUWjLmEnt1T4O9kp/E7vLF/dv4/Ow+0wOIv3qF
 yV/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431281; x=1798036081;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XNzJhnZi2lbrniJbhr7WFQGTJvI+BTW/7cFJkF6W2ts=;
 b=ENQ7OF1Wzp8lwMxXl7Jd/H6GT6MA4J+VuNdE6lgXgxJ3GsRx0Ng/O0zA7AIt1nIdbW
 HqLBsaDmMcG0KdQsFpZO8r7aGWAmglL3P7fezIBkOjwh36SmAPVaYTFtzW0nDMeGwdV1
 hua/G641fG/W3Y0aZr0RjQ0Jx5knd5Tp3R7UneDBdzpIzSnU5ObUNTUo6QXXd7o8y7D/
 Qb1qqJAdNaAj5e3+x8j31HZi/GnbfX1Z0d1rX5JI5P5PFs0e5cUeH3kmj+CAY65ThXPJ
 YLMsmkmUJymBcyRrkpxpL2HojR0mmwSeadG4OAlEM2m03G0iq1BSJiTXTeH2JjLFg4aN
 d56w==
X-Gm-Message-State: AB4q+uEZbuXGR9DwCQC+Nderccpa/9wMDxZmytqzoBCm8eblPFH3US3c
 vGHPRCOXZX5aLyx67PlsBG5OTUZqWADn00AZyzx39n2dTqqut3Zq39HtFTeokDRplGpG7HByReV
 +7PDTNtltncM3S904pakVhyndtohE3xPSmpb4+sY/CYQZ1Yg0aX9RVGR007ABdUY4Z2eoJ3R/eY
 QcvhlHqtwi7mwjtWnEmrOs9miDOgyPEG9LZKQmAzG2QQrAnhF0rxhlp55T16pdsTPU69I=
X-Received: from qtbby2-n2.prod.google.com
 ([2002:a05:622a:942:20b0:55a:414c:b9f6])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:650:b0:560:3107:4186 with SMTP id
 d75a77b69052e-5603fd21edfmr38692601cf.2.1797431280578; 
 Wed, 16 Dec 2026 06:28:00 -0800 (PST)
Date: Wed, 16 Dec 2026 09:27:56 -0500
In-Reply-To: <20261216142758.3713717-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216142758.3713717-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216142758.3713717-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/3] lib/igt_kms: Skip unsupported drivers in
 igt_get_crtc_current_bpc()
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

igt_get_crtc_current_bpc() declares a stack buffer debugfs_name[24] and
only populates it for Intel, AMDGPU, and MediaTek devices. On any other
driver, it passes an uninitialized stack buffer to
igt_debugfs_simple_read().

Select the debugfs filename via a const char pointer and call igt_skip()
for unsupported drivers before opening the CRTC debugfs directory. Also
close the directory fd before igt_require(res > 0) so a failed read does
not leak it.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_kms.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index dfb478232..6c843d823 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -7160,25 +7160,26 @@ unsigned int igt_get_crtc_current_bpc(igt_crtc_t *crtc)
 	igt_display_t *display = crtc->display;
 	int drmfd = display->drm_fd;
 	char buf[24];
-	char debugfs_name[24];
+	const char *debugfs_name;
 	char *start_loc;
 	int fd, res;
 	unsigned int current;
 
-	fd = igt_crtc_debugfs_dir(crtc);
-	igt_assert(fd >= 0);
-
 	if (is_intel_device(drmfd))
-		strcpy(debugfs_name, "i915_current_bpc");
+		debugfs_name = "i915_current_bpc";
 	else if (is_amdgpu_device(drmfd))
-		strcpy(debugfs_name, "amdgpu_current_bpc");
+		debugfs_name = "amdgpu_current_bpc";
 	else if (is_mtk_device(drmfd))
-		strcpy(debugfs_name, "mtk_current_bpc");
+		debugfs_name = "mtk_current_bpc";
+	else
+		igt_skip("Current bpc debugfs not supported for this driver\n");
 
-	res = igt_debugfs_simple_read(fd, debugfs_name, buf, sizeof(buf));
-	igt_require(res > 0);
+	fd = igt_crtc_debugfs_dir(crtc);
+	igt_assert(fd >= 0);
 
+	res = igt_debugfs_simple_read(fd, debugfs_name, buf, sizeof(buf));
 	close(fd);
+	igt_require(res > 0);
 
 	igt_assert(start_loc = strstr(buf, "Current: "));
 	igt_assert_eq(sscanf(start_loc, "Current: %u", &current), 1);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

