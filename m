Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60091606A321
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 16:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eBJd8z9S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CF7D10E8C6;
	Wed, 16 Dec 2026 16:18:18 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E757112AB6
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 16:14:05 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92135a58c91so52872096d6.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797437644; x=1798042444;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YhKZDKZByGb1z39ApjhgD8T3UyQm08eQO2sr9YRsyG0=;
 b=eBJd8z9SpxsQuh83hGa5yKvGrA2iXU+Aoy223RSGYXtBf3b3CZ8t6Pglpbsn2/D2jf
 xF4Q+QJmu/jJ2FSfLZ1zyZ+E1DNb8Hy91gynla92VEE5d5wDR6+NPrJK7qBkBxUGybsU
 ZN7YEmXMFSVEcti80K+NPMUBy3ojAtExP0CkJsgJ3aVjq7z/rB+WQ8D0oA6sEngYa1Du
 JPSvqgPl0OZGjCd8FHORD00/d48rFIzbmBom+lq4+T+E9iNTu3aYW5cntwVja0BoRGtE
 ImzWe/CjKWqfqekPEmjrVKYd0BIijXX+sTvuYiGGwgaHuLzyHVr4ZDryNtHH4hMw8xao
 vOqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797437644; x=1798042444;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YhKZDKZByGb1z39ApjhgD8T3UyQm08eQO2sr9YRsyG0=;
 b=FocOqdRqr3b0sfo5R4werii3ZxU4MGHm6I642uBhc4FM6H0L15BI6GF5pRVj5bgYst
 w6hG3mSSHrSAQsC7G4XBmzn17B1q1jHZbjKLhsLaobhiApxWwwL4IKfoUittGkKYGb62
 MSwmq8v/B+k7mdGuFWVOknNTqZYcOcpAvUdwZytp/rl7+9cnY0hXdTld82LRw6WuKRVD
 bmJYbJKfALZyO6yvLxE3fzrgCblCFcmPQ3Ajd/PDpVgRhSZE1uCLLHtjqgPE0+lluQk3
 eowV4s0xaOsUu+XIYeCmj7BAX92/MZlldBNULBozl8mv34sdXMiFsQS29vTscnUbj1OO
 ONxw==
X-Gm-Message-State: AB4q+uEPDQ+5K1zf/wQBLwc9nMHlMLAsvhwyGqeM8a2FxVkK1+YQ4BfT
 LgH3k9Hql+/eYJ4nGfmP+i/Im7nKwrGXMr4Nle2QS2hjULgefQa3xwI3SHnpFBfqzxCM3+Qry68
 8X91P5t7EEov+5XOPlmtR3z6IhhbGrpTXKdZ+MBA06+eg1D3nxAks8X/E56gmR6sWzQ6tAmzXzL
 ko0H+Jtp/VGB72F88zGdUxPFaZq8TCBodoJE/ZQaGJNLiZc1IqvB2cO1pRc9E65UBG8Ko=
X-Received: from qtbma27-n1.prod.google.com
 ([2002:a05:622a:861b:10b0:560:2ab7:eae8])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622b:290:b0:55f:92e1:1927 with SMTP id
 d75a77b69052e-5603de360c1mr45122891cf.77.1797437644048; 
 Wed, 16 Dec 2026 08:14:04 -0800 (PST)
Date: Wed, 16 Dec 2026 11:14:00 -0500
In-Reply-To: <20261216161402.425614-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216161402.425614-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216161402.425614-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/3] lib/igt_aux: Restore pm_test on suspend failure or
 exit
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

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_aux.c | 40 ++++++++++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/lib/igt_aux.c b/lib/igt_aux.c
index dec8073d3..31fbef933 100644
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
@@ -938,11 +939,10 @@ static void igt_aux_pm_suspend_dbg_restore_exit_handler(int sig)
 	}
 
 	sysfs_fd = open(SYSFS_MODULE_PRINTK, O_RDONLY);
-	if (sysfs_fd < 0)
-		return;
-
-	igt_sysfs_set_boolean(sysfs_fd, "console_suspend", __console_suspend_saved_state);
-	close(sysfs_fd);
+	if (sysfs_fd >= 0) {
+		igt_sysfs_set_boolean(sysfs_fd, "console_suspend", __console_suspend_saved_state);
+		close(sysfs_fd);
+	}
 
 	power_dir = open("/sys/power", O_RDONLY);
 	if (power_dir <  0)
@@ -951,6 +951,14 @@ static void igt_aux_pm_suspend_dbg_restore_exit_handler(int sig)
 	if (!faccessat(power_dir, "pm_debug_messages", R_OK |  W_OK, 0))
 		igt_sysfs_set_boolean(power_dir, "pm_debug_messages", __pm_debug_messages_state);
 
+	/* A failed or killed suspend test must not leave pm_test set. */
+	if (__pm_test_saved_state < SUSPEND_TEST_NUM &&
+	    !faccessat(power_dir, "pm_test", W_OK, 0) &&
+	    !igt_sysfs_set(power_dir, "pm_test",
+			   suspend_test_name[__pm_test_saved_state]))
+		igt_warn("Unable to restore pm_test Err:%d\n", errno);
+	__pm_test_saved_state = SUSPEND_TEST_NUM;
+
 	close(power_dir);
 }
 
@@ -1082,6 +1090,8 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 	int power_dir;
 	enum igt_suspend_test orig_test;
 	enum igt_mem_sleep orig_mem_sleep = MEM_SLEEP_NONE;
+	bool suspended = true;
+	int err = 0;
 
 	igt_require((power_dir = open("/sys/power", O_RDONLY)) >= 0);
 	igt_require(is_state_supported(power_dir, state));
@@ -1092,7 +1102,10 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 		      !igt_get_total_swap_mb(),
 		      "Suspend to disk requires swap space.\n");
 
-	orig_test = get_pm_test(power_dir);
+	/* Keep the original left by an earlier subtest that did not restore it. */
+	if (__pm_test_saved_state == SUSPEND_TEST_NUM)
+		__pm_test_saved_state = get_pm_test(power_dir);
+	orig_test = __pm_test_saved_state;
 	igt_aux_enable_pm_suspend_dbg(power_dir);
 
 	if (state == SUSPEND_STATE_S3) {
@@ -1109,7 +1122,9 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 	if (test == SUSPEND_TEST_NONE)
 		suspend_via_rtcwake(state);
 	else
-		suspend_via_sysfs(power_dir, state);
+		suspended = suspend_via_sysfs(power_dir, state);
+	if (!suspended)
+		err = errno;
 
 	igt_aux_restore_suspend_serial_logs();
 
@@ -1117,7 +1132,12 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 		set_mem_sleep(power_dir, orig_mem_sleep);
 
 	set_pm_test(power_dir, orig_test);
+	__pm_test_saved_state = SUSPEND_TEST_NUM;
 	close(power_dir);
+
+	errno = err;
+	igt_assert_f(suspended, "Writing %s to /sys/power/state failed\n",
+		     suspend_state_name[state]);
 }
 
 static bool igt_aux_hibernation_supported(void)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

