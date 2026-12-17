Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB724606A329
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nSpL3EcP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CDA910EEBB;
	Thu, 17 Dec 2026 16:59:33 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F36AD113266
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:56:24 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-946038e22f5so219240285a.0
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797526584; x=1798131384;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0DEeCf1i+Cve5p+TsGf7kkPJKcHmHSWwWkUffEdJLf8=;
 b=nSpL3EcPkpPwgMMern9EKEUSU3wRujryjaQPoHuNb+/3CQLe2XmkNOe1mHVo3SjNLZ
 I0vOC7hzQUIvZY9RsgFIHZOQh4JD+KASUv7dxaWjlNQpBehiHkW0MFX0CqOuK6m/T4Af
 2Da99wdkE3H/zqyLTddBK3sVnQfo0Q7DwpTD2P7b7GvD4c0ki7+eWyz9+BuXWXsmuF9J
 H/Z4VCCKwGY6Xo1nZHuWOIygjfV+DYUsBHgS1EHLT1o+8MNrnVGO1Dxzp4LfhiTCFpWk
 SUp+Ze60Q2TutUClM1UkH5mXqYXZ9PXt6eLxKUHFUDckH8ZUX7hP3gNB5Xw0/OHft8Td
 X2iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797526584; x=1798131384;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0DEeCf1i+Cve5p+TsGf7kkPJKcHmHSWwWkUffEdJLf8=;
 b=c9mM1423ob+N6Dg+jMdjx5KuoaNUY/XYtXIafxipTu8bSmGdQw6QNpk1TjmLTExGs1
 IVSzuiOO1G4X/oV0o4+DjHrOjs7dIb0G0X4C+YCEHgnLVbZT9qRdUsPWGfvFUQx0BWS9
 khJ+IUBYQJR/8sYc2AJx9cBWXdqUnfkCQpdNntLq9bhq2+gCezuOuzy6+w2Rv2FAjnAL
 xs7AMZ68mGPMvUuwu9Un8Mm9JvxBVBAahTlaP/+fdkF7rt0iCNnK2qpp/U3qVukO3EHg
 /mLM1P1YYocmXe2P9y8TRMxuPZHC0WtSpcL/Kxkqwte0x9IIS/V7c+7atH8GVhEZg3M0
 3mmw==
X-Gm-Message-State: AB4q+uG8M/xTeYteI3rKbZ2IGE00DAp1gWfZZ+z1s5KA1J2Oyqe9GTjH
 zQ+BGmdo1RtD2fB8BcNwOnWcMLrz8QG+cqWlkjYZ8g3JJXVfMHMuqezLcVlk9pQZfVV9fAh8hKF
 symvOx+9+WpTaxtL3ZgwpP1rik+b2B41VpmO3ldQAapAX5Ces2/9jH2gb3Yebq8rxHxNQiCw7WL
 rBF36Sx/QHfWh6bvXNotuyHyDCvOJYmGULagD+DYcEwknw3dGShbLFPHv+hY1yDweJc1s=
X-Received: from qknwg19.prod.google.com
 ([2002:a05:620a:5693:b0:94d:3b52:ffd5])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2406:10b0:949:57b4:387a with SMTP id
 af79cd13be357-94f120f3370mr310029585a.36.1797526583517; 
 Thu, 17 Dec 2026 08:56:23 -0800 (PST)
Date: Thu, 17 Dec 2026 11:56:18 -0500
In-Reply-To: <20261217165618.1354888-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217165618.1354888-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217165618.1354888-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/3] tests/kms_flip_scaled_crc: Move out of tests/intel/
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

Now that kms_flip_scaled_crc opens DRIVER_ANY and runs its linear
subtests on non-Intel atomic pipe-CRC drivers, move it from
tests/intel/kms_flip_scaled_crc.c to tests/kms_flip_scaled_crc.c and
from intel_kms_progs to test_progs in tests/meson.build.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/{intel => }/kms_flip_scaled_crc.c | 0
 tests/meson.build                       | 2 +-
 2 files changed, 1 insertion(+), 1 deletion(-)
 rename tests/{intel => }/kms_flip_scaled_crc.c (100%)

diff --git a/tests/intel/kms_flip_scaled_crc.c b/tests/kms_flip_scaled_crc.c
similarity index 100%
rename from tests/intel/kms_flip_scaled_crc.c
rename to tests/kms_flip_scaled_crc.c
diff --git a/tests/meson.build b/tests/meson.build
index f543e955e..bf7e0339d 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -39,6 +39,7 @@ test_progs = [
 	'kms_feature_discovery',
 	'kms_flip',
 	'kms_flip_event_leak',
+	'kms_flip_scaled_crc',
 	'kms_force_connector_basic',
 	'kms_getfb',
 	'kms_hdmi_inject',
@@ -261,7 +262,6 @@ intel_kms_progs = [
 	'kms_fbc_dirty_rect',
 	'kms_fbcon_fbt',
 	'kms_fence_pin_leak',
-	'kms_flip_scaled_crc',
 	'kms_flip_tiling',
 	'kms_frontbuffer_tracking',
 	'kms_hdmi_audio_bw',
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

