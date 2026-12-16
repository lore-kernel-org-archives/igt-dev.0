Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70A6606A33D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWcd0MVb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C1FA10E9F0;
	Wed, 16 Dec 2026 18:31:43 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C01B210E667
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:26:31 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55ed4f0a7b0so9291011cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797445591; x=1798050391;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=avnEHBY45fsXCweTqigMne4oPWI+Bw32JQUmyBl6MaM=;
 b=OWcd0MVbVRFY9Dwv/M+1XplmwsJVFqPiWRX170owMZ0PVFKKnFW/oEVPVRRzvk0cj9
 Hs9G1U4uZrsMSBBaZYnXuT/eX2Tc8nUo46NC5I3Je5LMQ5qhzmN+dbdIiU+fwG9kY6bU
 6dTXnjRTVBbHwdT9gVx2bKKp2htXTvfLLbDPeUlO2W34qUbIPDqsMb2dg0NXrcYnk8Qn
 NPi3WtEhq6HSkY0OWrcw0+snw/nMO2rmZo7WqoFwAIFpBxOYmun+yiw6AHeLEqHDi6pG
 /FI0druMFVIsUmrzvCPFell9GUG/JePLsY+6pEMhEMsUWjZbRh61alRAjBTK+W9W4pKC
 EjvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445591; x=1798050391;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=avnEHBY45fsXCweTqigMne4oPWI+Bw32JQUmyBl6MaM=;
 b=BnrWXYFvbWU7Ad3kC9UrbZixe4JFpY70aRr1uBh8TQoQpPlVKX2+AmjpeqvBTfxx0J
 U3ZmIBtPk7e3InVXa7bAbo9JL2hgf49dv+DcBN9Cjb9qVXOHXtAABgEtkA9XD9aeiNqx
 w/bXNRjPmKpjQqsJtlLXusl/I07vD5FRZxKi5h93lqNGtP4JlEV8JP6ZMlJLKwU3jYRY
 eHK+iEn5KYjiXye9b79m7r9ukrH1ccWQYzm359Cqx2jBzHY3/B+U8Zl9/KkT5EH/tyP3
 Mrd/vYaCk2S/uuqAUnwXmeigjMyAr+w0vZQ51TcQDSe8fFiGF4pnkR5heGjY0F2T/w60
 t9/Q==
X-Gm-Message-State: AB4q+uGOSWRZprbaWanjkkcqRNz6b6asZPgzQV+IM8Ws/lMDFCrECndL
 ++i4DQ0RvnstrPDtpwTfH7xq1i+Hhgpjra070Eo4p0N7etoMYRAtDCPsssWwwTUaxapu2fnm3UZ
 CzSkQlpPdZzwW66nC0cBOjQuiiOWvqQ6T6aICfU7oFx0PT63hCd1AERz25iwk3GrOBEphkNldrA
 56u1uOu9JXytnLueD1TfY7r/bAri92O3kgs9galsxMudXQ3oseJbM8RB+O8pLCIArRvoY=
X-Received: from qtbw8-n2.prod.google.com
 ([2002:a05:622a:e608:20b0:55d:c843:758])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:408c:b0:536:e29:e774 with SMTP id
 d75a77b69052e-5603ff9d1e5mr43922651cf.77.1797445590497; 
 Wed, 16 Dec 2026 10:26:30 -0800 (PST)
Date: Wed, 16 Dec 2026 13:26:26 -0500
In-Reply-To: <20261216182628.3504071-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216182628.3504071-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182628.3504071-2-markyacoub@google.com>
Subject: [PATCH i-g-t v2 1/3] lib/igt_aux: Restore pm_test on suspend failure
 or exit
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

igt_system_suspend_autoresume() sets /sys/power/pm_test before calling
suspend_via_sysfs(), which previously aborted via igt_assert() on write
failure and skipped set_pm_test(power_dir, orig_test). A fatal signal
or timeout during pm_test_delay also left pm_test set until reboot,
because igt_aux_pm_suspend_dbg_restore_exit_handler() did not restore
it and returned early if /sys/module/printk/parameters/ was missing.

Return the sysfs write status from suspend_via_sysfs() so cleanup runs
before asserting (preserving errno across cleanup), and save the
initial pm_test value so the exit handler restores it on abnormal
exit.

v2:
- Restore pm_test right after opening /sys/power and use non-asserting
  __igt_sysfs_set_boolean() with igt_warn() for console_suspend and
  pm_debug_messages in the exit handler (Brett).

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_aux.c | 55 ++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/lib/igt_aux.c b/lib/igt_aux.c
index dec8073d3..843f2c2d5 100644
--- a/lib/igt_aux.c
+++ b/lib/igt_aux.c
@@ -701,6 +701,8 @@ bool __console_suspend_saved_state;
 bool __pm_debug_messages_state;
 static char __printk_saved_state[64];
 static ssize_t __printk_saved_state_len = -1;
+/* SUSPEND_TEST_NUM means there is no saved pm_test to restore. */
+static enum igt_suspend_test __pm_test_saved_state = SUSPEND_TEST_NUM;
 
 #define SYSFS_MODULE_PRINTK "/sys/module/printk/parameters/"
 #define PROC_SYS_KERNEL_PRINTK "/proc/sys/kernel/printk"
@@ -826,11 +828,10 @@ static void suspend_via_rtcwake(enum igt_suspend_state state)
 	igt_assert_eq(ret, 0);
 }
 
-static void suspend_via_sysfs(int power_dir, enum igt_suspend_state state)
+static bool suspend_via_sysfs(int power_dir, enum igt_suspend_state state)
 {
 	igt_assert(state < SUSPEND_STATE_NUM);
-	igt_assert(igt_sysfs_set(power_dir, "state",
-				 suspend_state_name[state]));
+	return igt_sysfs_set(power_dir, "state", suspend_state_name[state]);
 }
 
 static bool is_state_supported(int power_dir, enum igt_suspend_state state)
@@ -938,18 +939,30 @@ static void igt_aux_pm_suspend_dbg_restore_exit_handler(int sig)
 	}
 
 	sysfs_fd = open(SYSFS_MODULE_PRINTK, O_RDONLY);
-	if (sysfs_fd < 0)
-		return;
-
-	igt_sysfs_set_boolean(sysfs_fd, "console_suspend", __console_suspend_saved_state);
-	close(sysfs_fd);
+	if (sysfs_fd >= 0) {
+		if (!__igt_sysfs_set_boolean(sysfs_fd, "console_suspend",
+					     __console_suspend_saved_state))
+			igt_warn("Unable to restore console_suspend Err:%d\n",
+				 errno);
+		close(sysfs_fd);
+	}
 
 	power_dir = open("/sys/power", O_RDONLY);
 	if (power_dir <  0)
 		return;
 
-	if (!faccessat(power_dir, "pm_debug_messages", R_OK |  W_OK, 0))
-		igt_sysfs_set_boolean(power_dir, "pm_debug_messages", __pm_debug_messages_state);
+	/* A failed or killed suspend test must not leave pm_test set. */
+	if (__pm_test_saved_state < SUSPEND_TEST_NUM &&
+	    !faccessat(power_dir, "pm_test", W_OK, 0) &&
+	    !igt_sysfs_set(power_dir, "pm_test",
+			   suspend_test_name[__pm_test_saved_state]))
+		igt_warn("Unable to restore pm_test Err:%d\n", errno);
+	__pm_test_saved_state = SUSPEND_TEST_NUM;
+
+	if (!faccessat(power_dir, "pm_debug_messages", R_OK |  W_OK, 0) &&
+	    !__igt_sysfs_set_boolean(power_dir, "pm_debug_messages",
+				     __pm_debug_messages_state))
+		igt_warn("Unable to restore pm_debug_messages Err:%d\n", errno);
 
 	close(power_dir);
 }
@@ -1082,6 +1095,8 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 	int power_dir;
 	enum igt_suspend_test orig_test;
 	enum igt_mem_sleep orig_mem_sleep = MEM_SLEEP_NONE;
+	bool suspended = true;
+	int err = 0;
 
 	igt_require((power_dir = open("/sys/power", O_RDONLY)) >= 0);
 	igt_require(is_state_supported(power_dir, state));
@@ -1092,7 +1107,9 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 		      !igt_get_total_swap_mb(),
 		      "Suspend to disk requires swap space.\n");
 
-	orig_test = get_pm_test(power_dir);
+	if (__pm_test_saved_state == SUSPEND_TEST_NUM)
+		__pm_test_saved_state = get_pm_test(power_dir);
+	orig_test = __pm_test_saved_state;
 	igt_aux_enable_pm_suspend_dbg(power_dir);
 
 	if (state == SUSPEND_STATE_S3) {
@@ -1106,10 +1123,13 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 
 	set_pm_test(power_dir, test);
 
-	if (test == SUSPEND_TEST_NONE)
+	if (test == SUSPEND_TEST_NONE) {
 		suspend_via_rtcwake(state);
-	else
-		suspend_via_sysfs(power_dir, state);
+	} else {
+		suspended = suspend_via_sysfs(power_dir, state);
+		if (!suspended)
+			err = errno;
+	}
 
 	igt_aux_restore_suspend_serial_logs();
 
@@ -1117,7 +1137,14 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 		set_mem_sleep(power_dir, orig_mem_sleep);
 
 	set_pm_test(power_dir, orig_test);
+	__pm_test_saved_state = SUSPEND_TEST_NUM;
 	close(power_dir);
+
+	if (!suspended) {
+		errno = err;
+		igt_assert_f(suspended, "Writing %s to /sys/power/state failed\n",
+			     suspend_state_name[state]);
+	}
 }
 
 static bool igt_aux_hibernation_supported(void)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

