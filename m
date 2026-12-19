Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1408A606A32F
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 05:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y+ImtwDZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C657810E2C2;
	Sat, 19 Dec 2026 05:14:17 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 335D910E3FE
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 05:12:05 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94ff1ac3a60so268340385a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 21:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797657124; x=1798261924;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oRZMuQYtxfATxt6Mrurdoh160dqAyfZPHOQuKeqcOe8=;
 b=Y+ImtwDZjQu1Fu8s6OcdFcxfbFgN3amqu2xZD0WK+lTQupHo64nedCizSn8yg6RwXJ
 2T2Z5mHcGNeeEHezvGdAaxoAfQQTA39mFIo2xQD94Qs0Dw0CU6BUgBbZyoFtSOgNYov4
 jM05TbB++IICIll//rjCMzcux3msZuhTYvG7/ggVjSpCy7kKbSpccTUFd4BLEPIALEfU
 c6IZchrPx1SPZ0dLkGwQYi1NcOhCyW2OEiUM9W97725aYf9Zr5RGaShoP3p/LrE+fGIY
 LKMZ+yRfwwjMU+rn4jfr76UooElkoKDDi9fsNEvFXwGdO/3D3O4CDKM1hCaoq2l/e89F
 kn/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797657124; x=1798261924;
 h=content-transfer-encoding:content-type:cc:to:from:subject
 :message-id:references:mime-version:in-reply-to:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oRZMuQYtxfATxt6Mrurdoh160dqAyfZPHOQuKeqcOe8=;
 b=toJpBcNutLUYWMLz3f+7TdGgdCeMiPQTq1JVyyyDM2q6yEJp0zfXLMKzegadd0RheP
 w2CN9CVTeRPEnc8ZV/j1n/vFTBLUU9cPwHL+Lkiqf/kYxfozfjQp8PS49MacKkAZdYr5
 2dx7acGCmgRUGP3SWCug+KGogMbcUaTlMFpqDm49fi9+slJnR/rDhjSe4RI7/20UWZUR
 ZWGky6OlyNaYyVTnJWxfmqXGvegOic+H+iwEA8XCchPK2oQ/F7P6LZaL2QJ31Iz11Pdm
 iHCXYe5dq3lPK6nvszBGSsSX3psuNbKipIGRsGZynHt9fprnHRGVTqprESsoxViSc7+t
 jntg==
X-Gm-Message-State: AB4q+uG3hQKI4mKdTAedubomviWrGvdv6HT9P9XgXwxgZXLd18udwsIl
 6yj3GM1Tsa5m3soeK3VXO0owtsuJkCEUB+qhq6JFL4bH3uIgxbTdH95H9Y+76+vg/GzPrwZEhyC
 5wRD9QtwlrKos7G3G+5Dw8sehUeJErUO8hjVVbmm23cBIvCW+vbjOxH3qlpzxd9/WdhwcbPFbFI
 tcN4UW4c4XgCyNVQvshZt7egUYzS6jyGocUNypZDAoKRsnj1JcCu7WAdFvvHr97OqipwM=
X-Received: from qkkd7.prod.google.com ([2002:a05:620a:1587:b0:93f:37c1:8e79])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:45a8:b0:94a:d0c2:ea56 with SMTP id
 af79cd13be357-9515be6f18dmr367851085a.9.1797657123854; 
 Fri, 18 Dec 2026 21:12:03 -0800 (PST)
Date: Sat, 19 Dec 2026 00:11:58 -0500
In-Reply-To: <20261219051159.3731424-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219051159.3731424-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219051159.3731424-2-markyacoub@google.com>
Subject: [PATCH i-g-t v2 1/2] tests/kms_vrr: Pass PCI device ID to
 intel_display_ver()
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Naladala Ramanaidu <ramanaidu.naladala@intel.com>,
 Jeevan B <jeevan.b@intel.com>, 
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

config_constraint() passes data->drm_fd directly to intel_display_ver()
instead of looking up the PCI device ID with intel_get_drm_devid().
Because a file descriptor does not match any Intel PCI ID,
intel_display_ver() returns -1u (>=3D 20), so config_constraint() rejects
every output for the seamless VRR and DRRS subtests on every platform,
including pre-LNL Intel devices.

Guard the check with is_intel_device() and pass
intel_get_drm_devid(data->drm_fd) to intel_display_ver().

Fixes: 734ee5297842 ("tests/kms_vrr: Skip DRRS-related tests on LNL and new=
er platforms")
Cc: Naladala Ramanaidu <ramanaidu.naladala@intel.com>
Cc: Jeevan B <jeevan.b@intel.com>
Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Brett Brotherton <bbrotherton@google.com>
---
 tests/kms_vrr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
index 5c8b95d1f..eb5eb302d 100644
--- a/tests/kms_vrr.c
+++ b/tests/kms_vrr.c
@@ -1358,7 +1358,8 @@ static bool config_constraint(data_t *data, igt_outpu=
t_t *output, uint32_t flags
 	}
=20
 	if ((flags & (TEST_SEAMLESS_VRR | TEST_SEAMLESS_DRRS)) &&
-	    (intel_display_ver(data->drm_fd) >=3D 20)) {
+	    is_intel_device(data->drm_fd) &&
+	    intel_display_ver(intel_get_drm_devid(data->drm_fd)) >=3D 20) {
 		igt_info("DRRS is not supported on LNL and newer platforms\n");
 		return false;
 	}
--=20
2.98.0.rc2.307.g244b56dba8-goog

