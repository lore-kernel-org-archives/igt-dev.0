Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C38606A32E
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 16:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TlG5XE5K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0BF8112AAA;
	Wed, 16 Dec 2026 16:16:13 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8769112AA4
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 16:14:06 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923d5f78210so42190456d6.2
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 08:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797437646; x=1798042446;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hdseTeJQZhI6HlACtZbmRY0YTylrF3coCGbO5HrLMrY=;
 b=TlG5XE5K1nqrryBoCJnEABwDHduMQt3miM2sBwuRVziaRz/ng+5oLFtDtpxYChdLYx
 6llLDwFzPyiNBzhQTpfgJZUQMPHnKtrF22sqt8AeNIjW68B/N0j+PnvItUb7abWR+zdm
 PXuiYWJLpY6usZ4XORKGwA8vv543C1aUZVtYXOUjL2ENKV9ePOZddyaMOMMHYj2ZJQ34
 sOSMS2wNrwQ6EESEgNGamZuDVw4k2+h0FoUZxsc4UOZZ3G2YsUSbjZPPamfmsHFckWp+
 rZHcAPVfClwWhTvp5OVzLEHdWbMXSX6Xbe6ayB/QxS0e7u/ZRED2KaLiWkz/6xI3WavA
 Llig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797437646; x=1798042446;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hdseTeJQZhI6HlACtZbmRY0YTylrF3coCGbO5HrLMrY=;
 b=m1GpW5FGY6cSEzpiBdl2cie1s7sUXVjLgwlRbxJPS/C3In0kLgbwmmU/PKsYsAMHer
 K8ssrdTjOJKljjFoE3eVvyYy0h3vqxfIEl7esWaQtmDMFnKSk+9/6pfgXEpWRrMAH0D9
 KXLM5v0av9BZ0f0IdhtYn4ARMsyaZZy+E4RalGCdblaXLqJAp0kON6QknkX16V+Wxd8Y
 BHQN1yXq+TtsasjrBNG+wFihDdum/A9eqy1c+e+xP7tHyMYBsKZlnwstkZ6i7R9RM48R
 shPW4vYRj087txIFFisarTPAKKt4RYQxBq8i+mo4t6MVnYhMcC6BL/a27pChdk2FAXX9
 7cwA==
X-Gm-Message-State: AB4q+uHtPxeoZgD1pV1JlJYxUZNqwuUYWIyYEpWn4NHHvxgnZqnkqj5R
 7VD2GP60uKI+UEdeuogboVIU+cHMIODf0+6iIJp3mZtGhLI2fny3UArgrRrH3pA5xKM5PcsNSUG
 Dqmb3U2WKFTtS/yAHnnoFTUFCG7mPciWsfOTrFLQ62R/IsTOkVhTtQacSaCWWj8Kr19O0L2XNxb
 y3ZbtS8p8UhA3W7zuNsijWXxwvqseIvaYYGzedvMDkUZsaz7AD0sXLjc6e6+BlTrboUrA=
X-Received: from qvho14.prod.google.com ([2002:ad4:5c8e:0:b0:924:2594:432a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:19e1:b0:923:b4ce:c229 with SMTP id
 6a1803df08f44-924366b535emr51126606d6.28.1797437645441; 
 Wed, 16 Dec 2026 08:14:05 -0800 (PST)
Date: Wed, 16 Dec 2026 11:14:02 -0500
In-Reply-To: <20261216161402.425614-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216161402.425614-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216161402.425614-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/3] tests/amdgpu/amd_hotplug: Skip last_hw_sleep check
 on Android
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

On Android, igt_system_suspend_autoresume() falls back from
SUSPEND_TEST_NONE to SUSPEND_TEST_DEVICES when /sys/power/pm_test is
writable, so suspend completes at the devices stage without entering
hardware sleep.

Skip the /sys/power/suspend_stats/last_hw_sleep pre-check and
assertion on Android so basic-suspend still exercises suspend/resume
and post-resume hotplug CRC verification instead of skipping or
failing on zero hardware sleep time.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/amdgpu/amd_hotplug.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tests/amdgpu/amd_hotplug.c b/tests/amdgpu/amd_hotplug.c
index 29d0df153..19b8f0e64 100644
--- a/tests/amdgpu/amd_hotplug.c
+++ b/tests/amdgpu/amd_hotplug.c
@@ -101,6 +101,7 @@ static void test_fini(data_t *data)
 	igt_display_commit_atomic(display, DRM_MODE_ATOMIC_ALLOW_MODESET, 0);
 }
 
+#ifndef ANDROID
 /* Return the last hw_sleep duration time */
 static int get_last_hw_sleep_time(void)
 {
@@ -120,6 +121,7 @@ static int get_last_hw_sleep_time(void)
 
 	return strtol(dst, NULL, 10);
 }
+#endif
 
 static void test_hotplug_basic(data_t *data, bool suspend)
 {
@@ -129,9 +131,11 @@ static void test_hotplug_basic(data_t *data, bool suspend)
 	igt_display_t *display = &data->display;
 	igt_crtc_t *crtc;
 
+#ifndef ANDROID
 	/* Check reporting before setup or suspend; an initial zero is valid. */
 	if (suspend)
 		get_last_hw_sleep_time();
+#endif
 
 	test_init(data);
 
@@ -165,8 +169,11 @@ static void test_hotplug_basic(data_t *data, bool suspend)
 	if (suspend) {
 		igt_system_suspend_autoresume(SUSPEND_STATE_FREEZE,
 					      SUSPEND_TEST_NONE);
+#ifndef ANDROID
+		/* Android uses pm_test=devices, which never reaches hardware sleep. */
 		igt_assert_f(get_last_hw_sleep_time() > 0,
 					  "Suspend did not reach hardware sleep state\n");
+#endif
 	}
 
 	/* Trigger hotplug and confirm the reference image is the same. */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

