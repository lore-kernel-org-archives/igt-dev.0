Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C70606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 16:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VvsbFusE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5145310E9C5;
	Wed, 16 Dec 2026 16:17:16 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07A9A112AA9
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 16:14:06 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5363b06bcb2so35812311cf.2
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797437645; x=1798042445;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=leted4kagbuAguASjeMPAaEbxFrRHZFU2K+NpBJ9xbA=;
 b=VvsbFusEza+8EFMX/1TgZL4CnH724KRyRWof1hAXxvaKQTZvaWbPpzdpeMY5nXDYs+
 aDU+foHfgsPMFHYY5ZL2ZT5j7A97yq5S2vVw1935boaLLnGFzbfHFSvyPbmRwvT1L8bw
 QWxWlhGmA/hoMPREZASp00m5bKZIdr67ofvAyEj3PRl5cOkrnQ31ssKblFQXn7f7gXQo
 dAGmG2hunYZZwsXofAlC64M+k4bkrQ6XuxJ9oJLdiozmCu3Hosk7G+tJKjzV3dAP4dpe
 9S56NbYR1//Z/sCThdEr1Ow9Kzl7TYNMd6sZNTWfu8RPqThXnAH+750ufO5+lz/dM8hk
 Fb/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797437645; x=1798042445;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=leted4kagbuAguASjeMPAaEbxFrRHZFU2K+NpBJ9xbA=;
 b=klEXHzYkXEiY4oeXBSYY0B/kn9r2eI9dXwZNVtmAh/I1KAhfPtgJE3PQJgDkbosqiP
 MHpQXzGkKCLGySX5ZaOen8pmVkb+UF+o8RpotV1KvCQcY2yjSbpkZpUk4fs8730DScIW
 k3mrbw9Z8PxYAiVDpFEfFvThdDvDiZq2wrr36pGr04tlXZ0se4uQ84zGi+eaAHkdDkC5
 /CzUcSkgzqrlBdy8sCeKGxBuq0JT9ykKd8mhEZjszoVmWJZseamnRL8CBummjTbXBeo1
 rGezDcmgsW9HKEHJQNyUTim78hq/hJwDYoOz4G/uGqwF+h5ebzR6vtmztj6Tq1MtusmR
 ycIg==
X-Gm-Message-State: AB4q+uH5ITVlNR/86YsRvksETu9JOL0VIiENoeJH4yAMWoOWqgEBXeRS
 Pqox/PECmlr0aa7ToW6AKJZ2a0ysvmu7B61eY0mCex8aPfWKYl25nbgbOv57gTuYkH7hRwwImPC
 3h6aKSttKtoOwYRrBUQQozIGzdycWW04IYbZv1XHNdhyj6KOyqfXNoO0a3GiKhjsBuf323RQ05i
 +k7HW0yzF/nORabUzI5H/uHDsiWwYcVsFOcylAC3qN/uavhYuNmt0pIjkxnoPbUC7BF2Y=
X-Received: from qtbp4-n2.prod.google.com
 ([2002:a05:622b:c4:20b0:54a:11c2:9b05])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:47cf:0:b0:560:29bc:7c20 with SMTP id
 d75a77b69052e-5603ddf1aaemr53167661cf.47.1797437644776; 
 Wed, 16 Dec 2026 08:14:04 -0800 (PST)
Date: Wed, 16 Dec 2026 11:14:01 -0500
In-Reply-To: <20261216161402.425614-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216161402.425614-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216161402.425614-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/3] lib/igt_aux: Fall back to pm_test=devices on Android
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

Android ships toybox rtcwake, which lacks the -n dry-run option used
by suspend_via_rtcwake(). As a result, every subtest calling
igt_system_suspend_autoresume() with SUSPEND_TEST_NONE skips on
Android. Full system suspend over ADB-over-USB/TCP can also drop or
wedge the test transport on Android devices.

When built for Android, fall back from SUSPEND_TEST_NONE to
SUSPEND_TEST_DEVICES if /sys/power/pm_test is readable and writable.
This exercises the kernel driver suspend and resume callbacks via sysfs
without powering down the platform or firmware, leaves non-Android
Linux unchanged, and keeps SUSPEND_TEST_NONE intact if pm_test is
unavailable.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_aux.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/lib/igt_aux.c b/lib/igt_aux.c
index 31fbef933..9f441e9cf 100644
--- a/lib/igt_aux.c
+++ b/lib/igt_aux.c
@@ -1076,7 +1076,8 @@ static void igt_aux_enable_pm_suspend_dbg(int power_dir)
  * delay for a test cycle can be configured by the suspend.pm_test_delay
  * kernel parameter (5 sec by default).
  *
- * #SUSPEND_TEST_NONE specifies a full suspend cycle.
+ * #SUSPEND_TEST_NONE specifies a full suspend cycle. On Android it is replaced
+ * by #SUSPEND_TEST_DEVICES when /sys/power/pm_test is writable.
  * The #SUSPEND_TEST_FREEZER..#SUSPEND_TEST_CORE test points can make it
  * possible to collect error logs in case a full suspend cycle would prevent
  * this by hanging the machine, or they can provide an idea of the faulty
@@ -1095,6 +1096,19 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 
 	igt_require((power_dir = open("/sys/power", O_RDONLY)) >= 0);
 	igt_require(is_state_supported(power_dir, state));
+#ifdef ANDROID
+	/*
+	 * Android's toybox rtcwake lacks -n (--dry-run), and full system
+	 * suspend over ADB-over-USB/TCP can drop or wedge the test transport.
+	 * Fall back to pm_test=devices when /sys/power/pm_test is writable so
+	 * driver suspend/resume paths still run.
+	 */
+	if (test == SUSPEND_TEST_NONE &&
+	    faccessat(power_dir, "pm_test", R_OK | W_OK, 0) == 0) {
+		igt_info("Android: using pm_test=devices instead of rtcwake\n");
+		test = SUSPEND_TEST_DEVICES;
+	}
+#endif
 	igt_require(test == SUSPEND_TEST_NONE ||
 		    faccessat(power_dir, "pm_test", R_OK | W_OK, 0) == 0);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

