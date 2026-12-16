Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40175606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mBiTD/Uq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E864110E9F0;
	Wed, 16 Dec 2026 18:32:43 +0000 (UTC)
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBA2810E97E
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:26:35 +0000 (UTC)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5602bc25cd4so32221821cf.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797445595; x=1798050395;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1XCYKfCdzGyrt+XGlrmoXU6Ex3ADP7V8LQlG+ms1ei8=;
 b=mBiTD/UqsYX9Jdfxfn/1/2TuCPLNv/T/TaDlS/mtfNRtXVxxBLiKQyAHpHibs7r7ft
 z/nZf161aP3yuAuzY4+H0wY1gKtAZQinfuakbcefq/VFhVkB9WlQ05t6sMq/d14lUzfC
 iGnHANfMzd/RwLD789ZrEvGOr6Mn+MYDxO3gyI7J95v5um7s9wdUbB0FwxuYCoo0ubqP
 IjrekpBJQheIg5dcGm5dxFvILrH0TI6HBrFRmrld6Mt97Njq3+j21zNmnc6AYVgvaurI
 k3WZ3+WJvgfxCs84iPE3Va3EN6LrxOu/iRJG9pETgCpsdvH2+AXNVsdJv/0HhQv2323J
 CG9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445595; x=1798050395;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1XCYKfCdzGyrt+XGlrmoXU6Ex3ADP7V8LQlG+ms1ei8=;
 b=yby4Df3F8kBw/TJZxTrfWeLnTa0sk+Qr1EhoVnUlII6guMda5EUMhA4qBMO++0L4VQ
 0cfwQZa9W66o3qYb0wf5erKkZNROFOu1TMWg1S79eVImI/NKGGHz6XX4MiPmygEiUyMo
 aCkpwvf/v2HJygv49LgsCdt/fwmwffl/bmBXx0irS+zGVIab0vD36IKSBQ45zZCF/p3M
 xmBZe0eb0saeXBh9UJ826RVtY+0Y9MaXYDXuC46d+yIP3TsnIYZLjK2Y2iZxp67qiuTT
 uywne/2oeQECfAM+ty/1cjCc4mqE13VZDIq+yWXxy3pi7XMtKcZJxgFWJf5zK0UyBuFX
 4Bdg==
X-Gm-Message-State: AB4q+uFxHQcLdvr5PF/hCo3t/imUfsIrRfhxAuPoraoClMYzVrd3HpKm
 3XpBgnQjoFuH7dt7+8zvlKcOo5Q0Re/AnHbw4y3f+MQ7iK1FDwfNJI1sMkJBKibCQPmUyCF53Ym
 3abdwBVgKSmLnCRI/VKOHNH4sKh6fPO8axbzwMXxwqVDD1l5IAFTfM9LykcQo8oWOvb013aCfgV
 9ZfQgdUkemt7+HMDJlxeOMPTcSCBAHfqqFlLnLDWWkHrDQsqGAv6e0JASwsPKCOb0eEjI=
X-Received: from qtww14-n1.prod.google.com
 ([2002:a05:622a:684e:10b0:55e:b0d2:26f0])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:8595:b0:533:2feb:9fe0 with SMTP id
 d75a77b69052e-5603dd14ee1mr53754021cf.31.1797445594540; 
 Wed, 16 Dec 2026 10:26:34 -0800 (PST)
Date: Wed, 16 Dec 2026 13:26:27 -0500
In-Reply-To: <20261216182628.3504071-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216182628.3504071-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182628.3504071-3-markyacoub@google.com>
Subject: [PATCH i-g-t v2 2/3] lib/igt_aux: Fall back to rtcwake -m show when
 -n is unsupported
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

suspend_via_rtcwake() probes rtcwake with -n (--dry-run) before
entering suspend. Toybox rtcwake (shipped on Android) does not
implement -n and exits with an unknown-option error, causing every
SUSPEND_TEST_NONE subtest to skip before attempting suspend.

Check whether rtcwake --help advertises --dry-run / -n before passing
-n. When it does not, probe with "rtcwake -m show" instead, which
opens /dev/rtc0 and reads the wake alarm without suspending (while
is_state_supported() has already verified /sys/power/state). Systems
with util-linux rtcwake keep the existing -n dry-run path unchanged.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_aux.c | 32 +++++++++++++++++++++++++++++---
 1 file changed, 29 insertions(+), 3 deletions(-)

diff --git a/lib/igt_aux.c b/lib/igt_aux.c
index 843f2c2d5..ddc790e50 100644
--- a/lib/igt_aux.c
+++ b/lib/igt_aux.c
@@ -784,6 +784,27 @@ static void set_pm_test(int power_dir, enum igt_suspend_test test)
 
 #define SQUELCH ">/dev/null 2>&1"
 
+static bool rtcwake_supports_dry_run(void)
+{
+	FILE *fp;
+	char buf[256];
+	bool supported = false;
+
+	/* Like igt_system(), keep the signal helper off while spawning. */
+	igt_suspend_signal_helper();
+	fp = popen("rtcwake --help 2>&1", "r");
+	if (fp) {
+		while (fgets(buf, sizeof(buf), fp)) {
+			if (strstr(buf, "--dry-run") || strstr(buf, "-n,"))
+				supported = true;
+		}
+		pclose(fp);
+	}
+	igt_resume_signal_helper();
+
+	return supported;
+}
+
 static void suspend_via_rtcwake(enum igt_suspend_state state)
 {
 	char cmd[128];
@@ -795,10 +816,15 @@ static void suspend_via_rtcwake(enum igt_suspend_state state)
 
 	/*
 	 * Skip if rtcwake would fail for a reason not related to the kernel's
-	 * suspend functionality.
+	 * suspend functionality. Some implementations (such as toybox) lack
+	 * -n (--dry-run); fall back to "rtcwake -m show" to verify RTC access
+	 * since /sys/power/state was already checked by is_state_supported().
 	 */
-	snprintf(cmd, sizeof(cmd), "rtcwake -n -s %d -m %s " SQUELCH,
-		 delay, suspend_state_name[state]);
+	if (rtcwake_supports_dry_run())
+		snprintf(cmd, sizeof(cmd), "rtcwake -n -s %d -m %s " SQUELCH,
+			 delay, suspend_state_name[state]);
+	else
+		snprintf(cmd, sizeof(cmd), "rtcwake -m show " SQUELCH);
 	ret = igt_system(cmd);
 	igt_require_f(ret == 0, "rtcwake test failed with %i\n"
 		     "This failure could mean that something is wrong with "
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

