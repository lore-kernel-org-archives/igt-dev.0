Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E091606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 14:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i6o+PV4I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E80410E501;
	Thu, 17 Dec 2026 14:39:51 +0000 (UTC)
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5607C10EFFC
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 14:35:26 +0000 (UTC)
Received: by mail-yw1-f198.google.com with SMTP id
 00721157ae682-836c416b236so12879167b3.0
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 06:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797518125; x=1798122925;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UhFsCFkSEv3+j5xKKK9SzFCw6WMRhNWmkw3A4mwse0k=;
 b=i6o+PV4Iv+ZWwBu1kmxgT9vlKUKFAfAAkJavLx+r/sblSuuNUVZrKJ8RyRyXwLZ+50
 jro+7IALt8xOYDZUOQCS7YwBtjxhVv77qnW1fSToBk8zdUUpESbsR0B8zNbAL+3CVq6u
 0/DWIUYmoVS4i87bsyJ/jSSZlT5fZaGds+J/XmZgKrMTU+SmGDpV4sXI7eVsbSwEghR1
 FEmJWDeMNmZDI2XnVufyuGPxk6FB7vok46lFjxeIIvi2rSSgs8Xiluzw70BYXNSFVLxl
 DVj39vuyZNNZUN+411lMLYBVgi/c0LubkkBEFtTopG2Rq7Z5qIUfGuiJIYPiV1x+y9Ws
 Fq4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518125; x=1798122925;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UhFsCFkSEv3+j5xKKK9SzFCw6WMRhNWmkw3A4mwse0k=;
 b=SXM+PDGjyNdAZdY/b/Y9TTdr8lbizwS/VAailPxdcWMbgAWP3T7qXDGbciZiX2b0MB
 tvkNTCwpYQbT8TeHs19q1ucs2k7z/+lR66T4HBDkT6/tU7aiuRbg5o/BAHXXxJwJsK8y
 tjS/ioO88qNsWmQCQKGRgjsIr8rO7k7RC46ktQY39gZxfHySQt6v4Z9QRtupVZtaUNUF
 CxULDLXDBF1MpLk/Hw9/9XDrHu4+Y7cMRt4dhyeydJVrWOPYf4188JFNe4lhzRMr4830
 uVaojpc/ewQJcvPBW7cbAUDT8uxTs5pz9RNGNhaKCzWPTuEypj3646Of8JApiQKPnm/c
 +CEQ==
X-Gm-Message-State: AB4q+uElCI94iR6A53wHtYutg+pcsxlDiAPBQNAzuE1WqzIqetHuNKkZ
 7Wz3iUiZllek3hsLsDrCooqZdKEcgwSRMZU7nQDHwg2l5WjOYUe91J6VWF4gv3NwkN+ySOrCwFE
 b4o5BCcRPUMLZTVXVKtCghAEGgVluE4wns37kreVG4Gvj0VPVWCGTlSIDw2vjpCP8g5EkbnxLaC
 O6sS95WdLg/EHQ2XzKFfNg4OUsoREqUBvvoBbgSAz9kb1XkY5MQMKSWDLpbivrSTPX42g=
X-Received: from yxlg19.prod.google.com ([2002:a53:b1d3:0:b0:676:8341:3a38])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:4848:b0:680:9546:ac7 with SMTP id
 956f58d0204a3-680bd5acc4amr427774d50.40.1797518124769; 
 Thu, 17 Dec 2026 06:35:24 -0800 (PST)
Date: Thu, 17 Dec 2026 09:35:20 -0500
In-Reply-To: <20261217143523.2607764-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217143523.2607764-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217143523.2607764-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/3] tests/kms_vrr: Pass PCI device ID to
 intel_display_ver()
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

config_constraint() passes data->drm_fd directly to intel_display_ver()
instead of looking up the PCI device ID with intel_get_drm_devid().
Because a file descriptor does not match any Intel PCI ID,
intel_display_ver() returns -1u (>= 20), so config_constraint() rejects
every output for the seamless VRR and DRRS subtests on every platform,
including pre-LNL Intel devices.

Guard the check with is_intel_device() and pass
intel_get_drm_devid(data->drm_fd) to intel_display_ver().

Fixes: 734ee5297842 ("tests/kms_vrr: Skip DRRS-related tests on LNL and newer platforms")
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_vrr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
index 5c8b95d1f..eb5eb302d 100644
--- a/tests/kms_vrr.c
+++ b/tests/kms_vrr.c
@@ -1358,7 +1358,8 @@ static bool config_constraint(data_t *data, igt_output_t *output, uint32_t flags
 	}
 
 	if ((flags & (TEST_SEAMLESS_VRR | TEST_SEAMLESS_DRRS)) &&
-	    (intel_display_ver(data->drm_fd) >= 20)) {
+	    is_intel_device(data->drm_fd) &&
+	    intel_display_ver(intel_get_drm_devid(data->drm_fd)) >= 20) {
 		igt_info("DRRS is not supported on LNL and newer platforms\n");
 		return false;
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

