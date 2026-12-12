Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05ADD606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fxi3PB+R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0CB410EF8E;
	Sat, 12 Dec 2026 00:40:33 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD71B10EF88
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:38:23 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9496ff065bcso230879385a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797035903; x=1797640703;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wo0kz3Z2ZsxxWtJt16Dq7eZ2OMvy/Spo0k072jnDRKo=;
 b=fxi3PB+R/4T8bd3Og/nURLQtO+saOLiBq7ILxrc+WXkQzhTIKrWsKk+DRKqcM/l3Pe
 0IA2AOx8InXjcdmcUu2ydiOBrfyL62r5CuygFql1McfvULDp5MFJe9S3kekPPfl1ZeOo
 Ml708k7J0gwtjzA0ibbKBsbRB0/vX85oVf2O813ZkiJ/3LOGo9YLsfmfbQ2S2pvp0O+u
 YRSARxkjDy0QQMuteeXbPSJUgvkn/Cw+wqzrckbUgLsQBtHHBhHDpba9AikpIfwjLebX
 iOC9nMv2hFmfna+Yo820OHfnU0XB3P+mZY7jfOTSvsd4EgG7g2ObxeQjwbJuXYET1UE1
 V3wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797035903; x=1797640703;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Wo0kz3Z2ZsxxWtJt16Dq7eZ2OMvy/Spo0k072jnDRKo=;
 b=1ExDb5NZHdMXoxYTbtFItYK3jdgJaMwdO0ZXDtKRwV6P4BJgH1bRbNeGp63fmjAB2D
 7nmb9QaXB39n6DvUvfWPAAHmadALH9OfOTZzyicwJYonpPUb/dovmS5gEatTR1bSKcFn
 2LJ93ynHrCG0baWcNOsmrpfIfkhh4HnTmi+SKLWEfnwJCyZbOHnaCptBj52CfLQ5LAKz
 8aiy1cd1VkXmwvSe0ZomGj+j/rgtaF/IbBLD6G2muC0S9L8HLptbq4lLOc3gJn8WnDRM
 Nzu9jwIj23RGGruCnxPGaRJVoSUmEM2quuk6og5EdCAqxdkSJuV+ywjn3qhf4zdMR/Cd
 crrg==
X-Gm-Message-State: APuU4Z8PM0bncjn9Y0QE6yh9aWpnEOb5ljzfgV1a6ZPna3ebxLjidIRh
 zeai/VINcCEdQVJ6DLvWJEzmj1fJoLaaImaWIL/jKvLeEepaGRQ5iHcCTIJjxzBVKrovV2F433R
 +bUJ7t92UQlKdAhw3EprYSdurgkcI4Au5LBrB08vvoP+MPUqMtOhIabcxDDUqdjtI7VtxuDqtdO
 ILVD2Mbe9AK0CZMK28dVVfpRB83ts79CcGUhjXsosrKiIbypHfogb2TAlpXB/hf9IV5wk=
X-Received: from qkkc14.prod.google.com ([2002:a05:620a:11ae:b0:93f:2194:e3a7])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:710b:b0:949:6e15:e1d7 with SMTP id
 af79cd13be357-94afde2d1b3mr1946685a.25.1797035902502; 
 Fri, 11 Dec 2026 16:38:22 -0800 (PST)
Date: Fri, 11 Dec 2026 19:38:21 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212003821.18119-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2] tests/intel/kms_pm_dc: Load MSR lazily only for PC8+
 subtests
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Anshuman Gupta <anshuman.gupta@intel.com>, 
 Jeevan B <jeevan.b@intel.com>, Mohammed Thasleem <mohammed.thasleem@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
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
only the PC8+ subtests call. It opens /dev/cpu/0/msr first (helping
environments without module metadata where msr is built in), falls back
to loading the msr module only when the device node is missing
(ENOENT), and asserts that the device opens once the module loads. In
dc6-psr, check PC8+ before enabling PSR so a skip leaves PSR untouched.

v2:
- Use igt_assert_f() after igt_kmod_load() succeeds and gate the
  modprobe fallback on errno == ENOENT so broken udev or permissions
  fail instead of skipping. (Gil)
- Check intel_display_ver() >= 20 before require_pc8_plus_residencies()
  in deep-pkgc. (Gil)
- Move require_pc8_plus_residencies() inside the dc3co-after-dc6
  igt_dynamic_f() block after the platform and sink checks, since
  igt_assert_f() is not allowed in a dynamic container.
- Clarify commit message on opening /dev/cpu/0/msr first in environments
  without module metadata. (Gil)

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_pm_dc.c | 42 ++++++++++++++++++++---------------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/tests/intel/kms_pm_dc.c b/tests/intel/kms_pm_dc.c
index 318a5439e..88e47c32a 100644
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
+	if (msr_fd < 0 && errno == ENOENT) {
+		igt_require(igt_kmod_load("msr", NULL) == 0);
+		msr_fd = open("/dev/cpu/0/msr", O_RDONLY);
+	}
+	igt_assert_f(msr_fd >= 0, "Can't open /dev/cpu/0/msr.\n");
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
 
@@ -1020,10 +1029,6 @@ int igt_main()
 	igt_describe("Verify DC3CO entry is still functional after a DC6 entry "
 		     "and exit cycle");
 	igt_subtest_with_dynamic("dc3co-after-dc6") {
-
-		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
-			      "PC8+ residencies not supported\n");
-
 		for (int i = 0; i < ARRAY_SIZE(dc3co_cases); i++) {
 			const char *name = dc3co_cases[i].name;
 			data.op_psr_mode = dc3co_cases[i].mode;
@@ -1037,6 +1042,7 @@ int igt_main()
 				igt_require(psr_sink_support(data.drm_fd,
 						     data.debugfs_fd,
 						     data.op_psr_mode, NULL));
+				require_pc8_plus_residencies();
 
 				test_dc3co_after_dc6(&data);
 			}
@@ -1081,18 +1087,16 @@ int igt_main()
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
 		igt_require(intel_display_ver(data.devid) >= 20);
+		require_pc8_plus_residencies();
 		data.dc3co_fb_format = DRM_FORMAT_XRGB8888;
 		test_deep_pkgc_state(&data);
 	}
@@ -1141,17 +1145,14 @@ int igt_main()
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
 
@@ -1175,7 +1176,6 @@ int igt_main()
 		free(data.debugfs_dump);
 		close(data.debugfs_fd);
 		close(data.debugfs_root_fd);
-		close(data.msr_fd);
 		display_fini(&data);
 		drm_close_driver(data.drm_fd);
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

