Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5E2606A321
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 17:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bY2npwSU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0100910EE29;
	Wed, 16 Dec 2026 17:06:37 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E39DF10EE1D
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 17:03:22 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9210ad74fdeso42565096d6.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 09:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797440602; x=1798045402;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+Kf2fJ4xXBztnShlZJjwOSFkJlR0HUiR6FlGHpHQPik=;
 b=bY2npwSU3boTUKTGit1w0PBgZp74khkf5AdyVHsKvnLlGWM0ekNcjv3Rmnm1+aoCLR
 hRwwgXuG6xYxpQjNDQlNN1dnVsHCbpLbPbyhA17AQBfOscMIJWz3t9AyMckO7wEIU1VH
 ZZ2ZvXf2+Ah+7uILff1bTs5imNYnFirOVCtAaeBSbIbcAal4VDLHa4EWcLacB7o4oCnn
 NHaPekLKtNVBzddWTjZsCzGjjlOn7O7+fxm4bp1IG5kbIrM9D4DnYRJ+zYkyhuZ33lUM
 yvMtbZE9B899e5RPrxgqQ8G8q7061PpnyGJ/ydKjdPYuzsXZsPOjNiJntIwtAvtpi4ra
 EOlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440602; x=1798045402;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Kf2fJ4xXBztnShlZJjwOSFkJlR0HUiR6FlGHpHQPik=;
 b=JqKg08Jafpz0UpFW30zCEklSE7oSpx39gJG4AHGAjOp/B2pdzQv6xKMxH9ZL+gqsph
 U99zPAsz6hjialVuvYa3mwzPRM4evAQIC/fVHxppXahvQ+2xIKbfSFRh7Q3V7MI2tWj+
 7bB/kqtQvr023/sze90JWpqGtMKu5WV/e6rIpyrs0bfu+iVsLT4QRwJLl41ZPqoqG7g2
 kxOVUl8WY1BK/EEcKZ5otCDcWibMGTopLwJQ+GMR97rbYL20UKZ0rjXkYmWDMQ7k5v8E
 8j0eUsP11O5OvZ7bSTudR9r9r/j7bExce+A9pfYmKxUl0MjjH9B70dGXdDXG6s9lIb/z
 FOTQ==
X-Gm-Message-State: AB4q+uHARLCkRWW3/cLnZbFPpJizyiQ6MF6teGfZIKsPohqKRuh+KgFq
 wB+hE0g3n5IDTp+0V0PeymNiMxKptaSJRU+3kqWVMuww5psiGAVL8LEYEbMvAtevbi2dRIVLwhx
 Xn3WH6BMyH0ZLLZ1c0hxKSF8HhrpXxX57ft+gd2aAYWz+LZFVjCH2tHKq+On9Z2BZyb/dcDqOVy
 qRhuejppW7E0gOUhctQvbspZY2YkVprLLpFrXCdtxgkagxZjq2pcgRgCgOmIRFkRfAcH0=
X-Received: from qkad11.prod.google.com ([2002:a05:620a:204b:b0:946:7d9:9d53])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:414d:b0:949:730b:53e9 with SMTP id
 af79cd13be357-94d8042c2c7mr473686585a.31.1797440601429; 
 Wed, 16 Dec 2026 09:03:21 -0800 (PST)
Date: Wed, 16 Dec 2026 12:03:17 -0500
In-Reply-To: <20261216170317.1365325-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216170317.1365325-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216170317.1365325-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/2] tests/kms_pm_backlight: Move from tests/intel to
 tests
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

Now that kms_pm_backlight opens DRIVER_ANY and discovers backlight
sysfs entries generically across DRM drivers, move it out of
tests/intel/ into the common tests/ directory.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/{intel => }/kms_pm_backlight.c | 0
 tests/meson.build                    | 2 +-
 2 files changed, 1 insertion(+), 1 deletion(-)
 rename tests/{intel => }/kms_pm_backlight.c (100%)

diff --git a/tests/intel/kms_pm_backlight.c b/tests/kms_pm_backlight.c
similarity index 100%
rename from tests/intel/kms_pm_backlight.c
rename to tests/kms_pm_backlight.c
diff --git a/tests/meson.build b/tests/meson.build
index f543e955e..bd62d8f71 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -54,6 +54,7 @@ test_progs = [
 	'kms_plane_lowres',
 	'kms_plane_multiple',
 	'kms_plane_scaling',
+	'kms_pm_backlight',
 	'kms_prime',
 	'kms_prop_blob',
 	'kms_properties',
@@ -271,7 +272,6 @@ intel_kms_progs = [
 	'kms_mst',
 	'kms_pipe_b_c_ivb',
 	'kms_pipe_stress',
-	'kms_pm_backlight',
 	'kms_pm_dc',
 	'kms_pm_lpsp',
 	'kms_pm_rpm',
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

