Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16761606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=efss3Hqt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF5A610E9E9;
	Mon, 21 Dec 2026 19:38:19 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D66710F9D5
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 19:32:47 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92493ba548dso24425506d6.3
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 11:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797881566; x=1798486366;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PlXlu2qSAziIRBVWq0k4e0HZ6ywgQOQfr0dnsjY/OvU=;
 b=efss3Hqt6MZ1f2dQaOD7Gir9uHdnXa0/NhZJ7yc1BgI14Ur2prE1yv+pEHzYLG5z59
 9bMZeVqa+upqmWK2KW3y6emD7WKQ/H08JAcyMCZAx0ZjZrhOCW1BTINRk+EqSsgqnDTM
 o2LOV9C1SmcEiF+DuBxwfv4q6yJz1cKZXtAV8iZqoTe2HoemaaWlTEutn9xF96xsExvS
 1jaoEaX1LlqDD5IObWWuzMiAf+r+CdQd8l9+9a7bITlnSyIPjPrWNqzIOpwaSV37aAgi
 IYYU99thkdRAaGkAgS6ogxuLoXsPH9Uoy3qaPdp+WPzpVBH+/UCh3FuuxOCsw+CA0US7
 DWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881566; x=1798486366;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PlXlu2qSAziIRBVWq0k4e0HZ6ywgQOQfr0dnsjY/OvU=;
 b=I2Q3TkrKpIr4mk0dTAPoE3oDGMZh9uW6DeMTFu5eskWdBqnPoCRokaDvCPNCEl84eW
 1SwX2mmi0K4lKoZfZUKHbjrnDC96hyvi+Bcz3dcVPw0KS9Rofvjcrbq7CV2CnkFr539T
 Gdzyzgo6N/+tjoqwEtg6n10+lMiwmhd4/JAFWZAYGQg5Xlm350spOdlyGaV9hST/UJDn
 2ZidB92TAXtxdOxslvbpEbb//h2hcURCjFqrM3chRKgSaMqjtfswNVMqQmuPJ8VlD4fN
 WUlNu6Oj8tRjf9XjMYgyMtnTQIdahU7Ijy36g2p6MPaYtl7JAgjjJcVdrD15TpxiLWqU
 AlNg==
X-Gm-Message-State: AB4q+uESqW7jIauMSA5h4gpQjjDVFQuJXjulyr33d/GfObDfVLKGbvNQ
 zL85ltZsk7apTkzftjGUsRck1eWFWusx7AysSuVSlEYqzu7ml4wSl2iMm098lM+flDWviJHuGQa
 6ZP3hOL9mbtjdpGw4cT2eXh86kl1b5bR+cORQW6Hw+Mxm7luPg7d3kUICxSfrUt8xMDjHex9A21
 cfAKZGEcFG4y+fVj4K3726Tu+aSvANpseBfo2fvw21FKPGDGCTWlG/lBmC5fUl8HhXbUg=
X-Received: from qvqs3.prod.google.com ([2002:ad4:5243:0:b0:921:7e88:f30])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:3f8d:b0:924:9dee:90d5 with SMTP id
 6a1803df08f44-9249dee90e3mr10377416d6.10.1797881565498; 
 Mon, 21 Dec 2026 11:32:45 -0800 (PST)
Date: Mon, 21 Dec 2026 14:32:41 -0500
In-Reply-To: <20261221193242.518241-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221193242.518241-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221193242.518241-5-markyacoub@google.com>
Subject: [PATCH i-g-t v2 4/4] tests/kms_mst: Move to common tests and open
 DRIVER_ANY
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, jani.nikula@intel.com, kunal1.joshi@intel.com, 
 suraj.kandpal@intel.com, swati2.sharma@intel.com, 
 Mark Yacoub <markyacoub@google.com>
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

Now that kms_mst no longer depends on tests/intel/ helpers, move it
from tests/intel/kms_mst.c to tests/kms_mst.c, open DRIVER_ANY, and
require atomic modesetting so DP MST suspend CRC testing runs on all
atomic DRM drivers.

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Kunal Joshi <kunal1.joshi@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/{intel => }/kms_mst.c | 3 ++-
 tests/meson.build           | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)
 rename tests/{intel => }/kms_mst.c (99%)

diff --git a/tests/intel/kms_mst.c b/tests/kms_mst.c
similarity index 99%
rename from tests/intel/kms_mst.c
rename to tests/kms_mst.c
index 203fe4f09..8decbea56 100644
--- a/tests/intel/kms_mst.c
+++ b/tests/kms_mst.c
@@ -416,10 +416,11 @@ int igt_main()
 	int drm_fd;
 
 	igt_fixture() {
-		drm_fd = drm_open_driver_master(DRIVER_INTEL | DRIVER_XE);
+		drm_fd = drm_open_driver_master(DRIVER_ANY);
 		kmstest_set_vt_graphics_mode();
 		igt_require_pipe_crc(drm_fd);
 		igt_display_require(&display, drm_fd);
+		igt_require(display.is_atomic);
 		igt_display_require_output(&display);
 	}
 
diff --git a/tests/meson.build b/tests/meson.build
index d525d17b2..f3f4f0d46 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -47,6 +47,7 @@ test_progs = [
 	'kms_hdr',
 	'kms_invalid_mode',
 	'kms_lease',
+	'kms_mst',
 	'kms_multipipe_modeset',
 	'kms_panel_fitting',
 	'kms_pipe_crc_basic',
@@ -269,7 +270,6 @@ intel_kms_progs = [
 	'kms_joiner',
 	'kms_legacy_colorkey',
 	'kms_mmap_write_crc',
-	'kms_mst',
 	'kms_pipe_b_c_ivb',
 	'kms_pipe_stress',
 	'kms_pm_dc',
-- 
2.98.0.rc2.307.g244b56dba8-goog

