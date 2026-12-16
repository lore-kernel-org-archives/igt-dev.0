Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C799C606A321
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mrlbuiwo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C57410E9F0;
	Wed, 16 Dec 2026 18:29:39 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AD1B10E667
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:26:39 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-56025714867so10061741cf.2
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797445598; x=1798050398;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JHdHdoY5d9n8wYexU3mTQHOwvinQq4Oq2MnJtHkgF74=;
 b=mrlbuiwo9gBw57olwJiihwUnZ0iEVPWZj9dEtm/mTpOdJlETUgDygiARciuBaQ3Mbx
 lgyVyhRQG6KCFNXvbK7q8QetnAEIOq9Ii5fEYj/ntfO5ROWFGh+eCJFVNGEeJlSRavP4
 X+2NOEA6ctu8WsrJsQlCXbAuB/GJgWqtv2eop96D0Q34NU6QBmLZH8ssCIwdGCkYcQxn
 utD7BTncRT5NiH+0nD3Fulk1oR0oAo5ym1M6lHjdBfGC7CEWW3X7hTQcdbCljCNP1IF+
 J221p/jn7yw7DflgJ+WU1JwfdQzf0Y+J48ovCtetCMGri9kGX/xgDNmxefcEEW7+EWwB
 hNYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445598; x=1798050398;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JHdHdoY5d9n8wYexU3mTQHOwvinQq4Oq2MnJtHkgF74=;
 b=jv9I3M2dDqvKqWGotYhJsKcTti5f3OenqrblEZHgIr+lEUNU5F05czRzdshFwWw7F3
 hVIZqEFQbY5xfVui6EKBBSuUV/zIq2Qzsy7bSXKvNIaAMtgANEx0xwqu0VRdcBTOqbcP
 2qNWvuZt04uNNexzj7JxhH5WmKhBrcXwWoYVTeGf7HBTU5/2x1RmcgUupAmtK8E+LeV4
 zWdqeX3yAerCIOGRPBhht8MVzZ6+Tvl7C7WhNUIYNNOI/MTZGgSC4GFaml93TI3sijvF
 +sU5Hh5uxCOJ9szim1cBL5WSZatfjQThaILqDnaN7s52PX8vpQueZ0Xz/nLm3bma1BLm
 8AvQ==
X-Gm-Message-State: AB4q+uE2EL1dC0uw9E9/qdxxB31UTIEapByl3azbXLAevibOmfqHqdRn
 sRUayQnxD3BIWhXFfzqsSF6Yprxsq8n6RG9+j/mK05/NX9kBlsIi8Qx8P0FLay2XVyC9080usb7
 7n1S6ZA2I23s7/XoX4SEYzYm5owF7HFVuh5UiUr4U2HluFgO0hdMN0jCR7VuiIbN+O9VB4Nx+le
 9COIDAHcYo84Ii2ZRZ2yTXGPW3/agDCbFwD62RJJ3dUTIfL7PBZjvj1UKTG63iwI2Sxc8=
X-Received: from qtf4-n2.prod.google.com
 ([2002:a05:622a:6804:20b0:55e:2968:72c7])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:6907:0:b0:55d:32ed:38c0 with SMTP id
 d75a77b69052e-5603dd0080cmr66270261cf.67.1797445597752; 
 Wed, 16 Dec 2026 10:26:37 -0800 (PST)
Date: Wed, 16 Dec 2026 13:26:28 -0500
In-Reply-To: <20261216182628.3504071-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216182628.3504071-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182628.3504071-4-markyacoub@google.com>
Subject: [PATCH i-g-t v2 3/3] lib/igt_aux: Allow overriding suspend test mode
 via IGT_SUSPEND_TEST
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

In some lab environments (such as Android DUTs controlled over
ADB-over-USB/TCP), full system suspend drops or wedges the host test
transport, so runners need to exercise driver suspend/resume via
/sys/power/pm_test (for example "devices") instead of rtcwake.

Rather than overriding SUSPEND_TEST_NONE unconditionally at compile
time, allow test runners to opt in explicitly via the IGT_SUSPEND_TEST
environment variable (accepting any /sys/power/pm_test mode name).
The override only applies when the caller passed SUSPEND_TEST_NONE
and the target state is not SUSPEND_STATE_DISK, and still requires
/sys/power/pm_test to be readable and writable.

v2:
- Replace the compile-time #ifdef ANDROID override of
  SUSPEND_TEST_NONE (and drop the amd_hotplug workaround) with an
  explicit IGT_SUSPEND_TEST runner opt-in that excludes
  SUSPEND_STATE_DISK, and update lib/igt_aux.h docs to match (Brett).

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_aux.c | 32 +++++++++++++++++++++++++++++++-
 lib/igt_aux.h |  2 ++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/lib/igt_aux.c b/lib/igt_aux.c
index ddc790e50..0b15c2a90 100644
--- a/lib/igt_aux.c
+++ b/lib/igt_aux.c
@@ -782,6 +782,22 @@ static void set_pm_test(int power_dir, enum igt_suspend_test test)
 	igt_assert(igt_sysfs_set(power_dir, "pm_test", suspend_test_name[test]));
 }
 
+static enum igt_suspend_test get_suspend_test_override(void)
+{
+	const char *env = getenv("IGT_SUSPEND_TEST");
+	enum igt_suspend_test test;
+
+	if (!env || !*env)
+		return SUSPEND_TEST_NONE;
+
+	for (test = SUSPEND_TEST_NONE; test < SUSPEND_TEST_NUM; test++)
+		if (strcmp(suspend_test_name[test], env) == 0)
+			return test;
+
+	igt_warn("Ignoring unknown IGT_SUSPEND_TEST=%s\n", env);
+	return SUSPEND_TEST_NONE;
+}
+
 #define SQUELCH ">/dev/null 2>&1"
 
 static bool rtcwake_supports_dry_run(void)
@@ -1107,7 +1123,12 @@ static void igt_aux_enable_pm_suspend_dbg(int power_dir)
  * delay for a test cycle can be configured by the suspend.pm_test_delay
  * kernel parameter (5 sec by default).
  *
- * #SUSPEND_TEST_NONE specifies a full suspend cycle.
+ * #SUSPEND_TEST_NONE specifies a full suspend cycle. A test runner may
+ * override #SUSPEND_TEST_NONE for non-disk suspend states by setting the
+ * IGT_SUSPEND_TEST environment variable to a /sys/power/pm_test mode
+ * (for example "devices"). An unknown value logs a warning and is ignored,
+ * and a valid override skips the test if /sys/power/pm_test is not readable
+ * and writable.
  * The #SUSPEND_TEST_FREEZER..#SUSPEND_TEST_CORE test points can make it
  * possible to collect error logs in case a full suspend cycle would prevent
  * this by hanging the machine, or they can provide an idea of the faulty
@@ -1126,6 +1147,15 @@ void igt_system_suspend_autoresume(enum igt_suspend_state state,
 
 	igt_require((power_dir = open("/sys/power", O_RDONLY)) >= 0);
 	igt_require(is_state_supported(power_dir, state));
+	if (test == SUSPEND_TEST_NONE && state != SUSPEND_STATE_DISK) {
+		enum igt_suspend_test override = get_suspend_test_override();
+
+		if (override != SUSPEND_TEST_NONE) {
+			igt_info("Using suspend test '%s' from IGT_SUSPEND_TEST\n",
+				 suspend_test_name[override]);
+			test = override;
+		}
+	}
 	igt_require(test == SUSPEND_TEST_NONE ||
 		    faccessat(power_dir, "pm_test", R_OK | W_OK, 0) == 0);
 
diff --git a/lib/igt_aux.h b/lib/igt_aux.h
index 8d7168fe7..7af8ed638 100644
--- a/lib/igt_aux.h
+++ b/lib/igt_aux.h
@@ -169,6 +169,8 @@ enum igt_suspend_state {
 /**
  * igt_suspend_test:
  * @SUSPEND_TEST_NONE: no testing, perform a full suspend/resume cycle
+ *		       (may be overridden for non-disk states via the
+ *		       IGT_SUSPEND_TEST environment variable)
  * @SUSPEND_TEST_FREEZER: complete cycle after freezing all freezable threads
  * @SUSPEND_TEST_DEVICES: complete cycle after the above step and suspending
  *			  devices (before calling the drivers' suspend late and
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

