Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F443606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MJWqZrgO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0572210EEAE;
	Fri, 11 Dec 2026 19:44:35 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAB5310EEAE
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:43:28 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92135a58c91so29920056d6.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797018208; x=1797623008;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=y+nXPMoYx/ico/j4+lGlH4+kLPCXdU3htSx4QNHtmJM=;
 b=MJWqZrgO/rCDm/bqvn/iejH2qobMG9Lk0LHsY9LJbwS2enbDU7PvwHFeQO5Am2HgFq
 HJlGehOZxoB/tmWuffTB8s1DzUr3BzlQrHvY7ESUclevA8pYH+7peZcpapGKtnOMMDKk
 HZT7yLGQeuizn7+HS5swd2vc86mdBXF7hQw7fUUQWMv3XGmwyCEBbL7msALADGS9wnQg
 vrklZjHwrDiN1vBaXy+QKuM8cCxgxQzOy0npzuJHci0dTC0n09rhzS3G8z8z9mL/fIi0
 VkM1fvqMK5xaeLL4N2O4a2mE+BseaB+Kfqz64byCi+RHQZwd1bhBez3oQnbs0hVkstqR
 xQHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797018208; x=1797623008;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y+nXPMoYx/ico/j4+lGlH4+kLPCXdU3htSx4QNHtmJM=;
 b=vX4doUKSjWjWJAorjskDgxF+hLc6u7GXSi0DgWaYEM4IW57CKTMMqwEyDDTWRsblDL
 uP5YSF+h7ETQRItcfc82KudREyFDwQwyFQnDTuVqviDAZtdk4liICUgL9LqTfTn/3S2n
 qNx6SqUeHTB8L/ZS6PbRX9nAXJaIE/UbSViMYzjpK8SWa986pRUR486xXsSmMk3mO4k4
 qondZdJf/aNy/alzEkZ1Tnuo1rlFcQjOPg2eTFPDSN8YJmgDzwJg5pyvktU7C4pi/E8J
 0QHtw6rkXRMpQphwvJieGQAiUYw7nVKk8Gq3jrSelAHEjQrnYSp7sCx1uI+fA/2vU6Vq
 cnfw==
X-Gm-Message-State: APuU4Z+O19+UNPh4w8oh6dKl4yFTofCphirD+w6Ly63KwrFow5Wt6OMv
 EgOd5Ks6yb8AYXdhknNjBuElFCVW2JPHz5RzzWdpmXF0lImYfQrTuwFJ9/0odGfvPEpQqpku2c6
 UkkzKehXeyN24dhUMBXY5k7XKGxGTMrmZXhRj2OnRij3SZNQ7tgWKVwOm69JHtuyDdAqc37qGPy
 fYUZrUNr4BSKAyiDK/0hNX5dU5V2SdxTdb+GiZficM2ydc4jnbTjUuJ/FyTzCbKmgiIZI=
X-Received: from qtbs15-n2.prod.google.com
 ([2002:a05:622a:e48f:20b0:53b:fb6b:5bc0])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:4cd:b0:55e:8178:2d38 with SMTP id
 d75a77b69052e-55e990cf27emr63298391cf.34.1797018207493; 
 Fri, 11 Dec 2026 11:43:27 -0800 (PST)
Date: Fri, 11 Dec 2026 14:43:27 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211194327.2714945-1-markyacoub@google.com>
Subject: [PATCH i-g-t] tests/intel/kms_pm_dc: Load MSR lazily only for PC8+
 subtests
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Mark Yacoub <markyacoub@google.com>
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

The global fixture unconditionally loads the msr module and opens
/dev/cpu/0/msr, even though only the five PC8+-dependent subtests
(dc3co-after-dc6, dc6-psr, deep-pkgc, dc6-dpms, and non-dgfx dc9-dpms)
read it. On kernels built without CONFIG_X86_MSR, this causes every
subtest in kms_pm_dc to skip in the fixture, including dc5-dpms and
dc5-psr which never touch the MSR fd.

Move the MSR setup into a require_pc8_plus_residencies() helper that
only the PC8+ subtests call. It opens /dev/cpu/0/msr, loads the msr
module only if that open fails (so kernels with MSR built in also
work), and skips if the device still cannot be opened.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_pm_dc.c | 41 +++++++++++++++++++++--------------------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/tests/intel/kms_pm_dc.c b/tests/intel/kms_pm_dc.c
index 318a5439e..715d9252a 100644
--- a/tests/intel/kms_pm_dc.c
+++ b/tests/intel/kms_pm_dc.c
@@ -125,7 +125,6 @@ typedef struct {
 
 typedef struct {
 	int drm_fd;
-	int msr_fd;
 	int debugfs_fd;
 	int debugfs_root_fd;
 	uint32_t devid;
@@ -948,6 +947,22 @@ static void kms_poll_state_restore(int sig)
 	}
 }
 
+static void require_pc8_plus_residencies(void)
+{
+	int msr_fd = open("/dev/cpu/0/msr", O_RDONLY);
+	bool enabled;
+
+	if (msr_fd < 0) {
+		igt_require(igt_kmod_load("msr", NULL) == 0);
+		msr_fd = open("/dev/cpu/0/msr", O_RDONLY);
+	}
+	igt_require_f(msr_fd >= 0, "Can't open /dev/cpu/0/msr.\n");
+
+	enabled = igt_pm_pc8_plus_residencies_enabled(msr_fd);
+	close(msr_fd);
+	igt_require_f(enabled, "PC8+ residencies not supported\n");
+}
+
 int igt_main()
 {
 	data_t data = {};
@@ -964,12 +979,6 @@ int igt_main()
 		igt_require(igt_setup_runtime_pm(data.drm_fd));
 		igt_require(igt_pm_dmc_loaded(data.debugfs_fd));
 		igt_display_require(&data.display, data.drm_fd);
-		/* Make sure our Kernel supports MSR and the module is loaded */
-		igt_require(igt_kmod_load("msr", NULL) == 0);
-
-		data.msr_fd = open("/dev/cpu/0/msr", O_RDONLY);
-		igt_assert_f(data.msr_fd >= 0,
-			     "Can't open /dev/cpu/0/msr.\n");
 		igt_install_exit_handler(kms_poll_state_restore);
 	}
 
@@ -1020,9 +1029,7 @@ int igt_main()
 	igt_describe("Verify DC3CO entry is still functional after a DC6 entry "
 		     "and exit cycle");
 	igt_subtest_with_dynamic("dc3co-after-dc6") {
-
-		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
-			      "PC8+ residencies not supported\n");
+		require_pc8_plus_residencies();
 
 		for (int i = 0; i < ARRAY_SIZE(dc3co_cases); i++) {
 			const char *name = dc3co_cases[i].name;
@@ -1081,17 +1088,15 @@ int igt_main()
 		data.op_psr_mode = PSR_MODE_1;
 		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
 					     data.op_psr_mode, NULL));
+		require_pc8_plus_residencies();
 		psr_enable(data.drm_fd, data.debugfs_fd, data.op_psr_mode, NULL);
-		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
-			      "PC8+ residencies not supported\n");
 		test_dc_state_psr(&data, IGT_INTEL_CHECK_DC6);
 	}
 
 	igt_describe("This test validates display engine entry to PKGC10 state "
 		     "during extended vblank");
 	igt_subtest("deep-pkgc") {
-		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
-			      "PC8+ residencies not supported\n");
+		require_pc8_plus_residencies();
 		igt_require(intel_display_ver(data.devid) >= 20);
 		data.dc3co_fb_format = DRM_FORMAT_XRGB8888;
 		test_deep_pkgc_state(&data);
@@ -1141,17 +1146,14 @@ int igt_main()
 	igt_describe("This test validates display engine entry to DC6 state "
 		     "while all connectors's DPMS property set to OFF");
 	igt_subtest("dc6-dpms") {
-		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
-			      "PC8+ residencies not supported\n");
+		require_pc8_plus_residencies();
 		test_dc_state_dpms(&data, IGT_INTEL_CHECK_DC6);
-
 	}
 
 	igt_describe("This test validates display engine entry to DC9 state");
 	igt_subtest("dc9-dpms") {
 		if (!is_intel_dgfx(data.drm_fd))
-			igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
-				      "PC8+ residencies not supported\n");
+			require_pc8_plus_residencies();
 		test_dc9_dpms(&data);
 	}
 
@@ -1175,7 +1177,6 @@ int igt_main()
 		free(data.debugfs_dump);
 		close(data.debugfs_fd);
 		close(data.debugfs_root_fd);
-		close(data.msr_fd);
 		display_fini(&data);
 		drm_close_driver(data.drm_fd);
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

