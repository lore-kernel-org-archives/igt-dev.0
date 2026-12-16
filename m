Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8CC606A6A3
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FU/9jYIl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EB29112B6F;
	Wed, 16 Dec 2026 18:06:28 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CDC3112B74
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:04:20 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-55df91cf1e0so60411cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:04:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444259; cv=none;
 d=google.com; s=arc-20260327;
 b=rCOMS8t++PhCcRyXOw13Vx97E0Gy0JckXH8dbOcfnn7uM6izW9nGu24JfxQbT0Wmzf
 UvzNhS0OJ9hdVsGEU6KvnUj2+0rz5ZoeMF8LULAHU0+Y2ltoGNhccBhwkJ5a9yULRcY7
 j1JjU4BDD40/9h7wsBrcl49DKZzLaH5DlkIMAAoZVSJytPPqfeufHJYgE0xYWammIgcZ
 Ib1g5e78CzA1gp1so3lsTDVUDQl4/PUh6NCyF226dXSRNM1vdxP4/538WM0XnchtXTJd
 kx4QyDtyKEAsxGA+iF+GJkKZPeugr2IgG9L/OQutfUo8qDur8tZvkm3YvDvjNYAiy1OK
 C4Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=lF45OX374pEFL+GY8gRudCoAkkJpv4RdzBZJtDzdezw=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=LKhxMyHaKSPqPmBREYdp/bZpj8ZhxU94dJrxbZs4F+m9n7SVoKX7k4fmPEPud2I6gg
 OGDpCGmkmS7s1WGb9372HRAD5H+DzD0arOMN7X9BjJh4uJjRWB7LLPxBJu+yteTxXLub
 MnKwUbNBQJzqxvKOzs2KE1tHVzSK+ESeUorSGY/rzhfIjh6jsa/ahVg9qec97Oeyq8u6
 Ael5ZuoelpFfba038eTiuyB2OsFMOH69DZJCGiaI/rRCuoVbBS/8xpvGF9OEkArTYlro
 VKHULQXahzjM34kFDa+LtLoxcdqqtA4p4hUnLPy9wdZ6vahs0DKC9eJMP1gDmjV57khD
 4iXg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797444259; x=1798049059;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lF45OX374pEFL+GY8gRudCoAkkJpv4RdzBZJtDzdezw=;
 b=FU/9jYIlm+03rOIxYRIWNIA6xt8ERF2gLIIPVOQ+kX8jZZEwKDNcleNlSUUOgBq1gZ
 PszjwF5n8z4vUwy5+ntEyPugNuITlMAfBh7EX1w0BvvReX/i+IshUxfsg+6QJehhFE6K
 jKnWDc0RyxT3IUivtetqF7LqZbrdKQc1zjA/Xa1wf8aSH40ssCfJ9i0jj7pOLLjHRsDR
 +Y5A0J9KZexnFlnyutcQ6zUWA4t2GV8OtfZPJH49+q/+niEuZrVWJ4xEk7GJyKik15VR
 q6LjrKcfibN0rs68aAVEGfM6eW5oCo1wSLOpUXbg6eS8pXDp9EGN1gju81xrVjmzFGF6
 JkTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797444259; x=1798049059;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lF45OX374pEFL+GY8gRudCoAkkJpv4RdzBZJtDzdezw=;
 b=TPjJZNaJ30IPy/HCfz8ivoSw8y1YBg9fhFFa7tYXxn+wDUEJ7q1zPNduqLzIHAjAbT
 It9Qnt1dejSnvrpIEdcn6cjBZn0e7vwTKGcQYt61SdsvRGkAPcLjIF1g+gsf2CmMWURo
 CAoGoFjZgPbJFjZpNbW56JSwuNaPcsap8M+p+lm9ChHQgQ6jjWIT3XBM+o3M5lL5IYtC
 fTDzvuQf4A6itLB7i7XtXkU7n+nCqzK8h5eIEK+H7GHaneslssZktTjWidMcL7dVCkct
 PiXkJC6aswCwPAK2S37QwPW6S6GJu0WiBN5xbB3JoDOd0ScKwSA+jMcR206jHxCegP8j
 xjNA==
X-Gm-Message-State: AB4q+uFk7rj8VVXE1HuLECmOoBs8Kxj/eqzQYbp3NpXAdpUBrdhes5Bq
 mrvmHJsp7cHSCc75ZaZ+w+/SHl9eWHc6fJiRyCMsRS/DbEjqBVr5y4yDhpwP780uelsSjvKPHhV
 CklZT0owyj0YPFEolnhVKPo+vFeV+8nz23Xld+o5E
X-Gm-Gg: AZFdTZc/iQNo5k8J7ZAsygvCFxFZeuM3c6L5KqwlD5sz71Bmuu+VLjH1tis3zt320OJ
 vFQaqakijLng2+LGlqxweD6X3TrIn36DHHwqzV2wQ+p6JvyePZITQ60CevEESqpRIIWxpbmlmMB
 7cO87iHhD2pEsqj3wwJdLZGjrB8GuArTEjLEg0g144GKbzUYKaoJFX8idTVtElQhEDBzfB5Skk8
 NXqX0DHUe6a3Xl+woEvS3gVTwfyCDKF0J8tbY7GZe/ibIidQDYz/pnSxMj8KB0GARwCZesFA0/J
 Wc49Ne8IgPQw17v/F+CQjwjT6Dqwqu2RuXifF/HE95huoaNmUMmdhz85y2NeuITKxeZxWoV7P0T
 WF7ah3WMkgkhSqLkRL3C5ifp1qCO7B0LX6HaddakFvXUK6Sh1Tqj8BhBeHfCe018VgAEjh+Rh9T
 BGl4pWTvP1lJELNaGPQ7RRPtES0fLJ2dICNlXVDpmQy/VKWF6yAmLnbzb/2QaebFQ=
X-Received: by 2002:a05:622a:58c4:b0:536:6ae9:f55f with SMTP id
 d75a77b69052e-5604a19e24cmr1516761cf.7.1797444258671; Wed, 16 Dec 2026
 10:04:18 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 12:04:17 -0600
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 17:48:53 +0000
From: Brett Brotherton <bbrotherton@google.com>
In-Reply-To: <20261216161402.425614-3-markyacoub@google.com>
References: <20261216161402.425614-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:04:17 -0600
X-Gm-Features: Aa3M54oK9GYjOOig0wtkCk6otPxRFmNkCD-ivqnqzD4Muw8GWIjrGX3QW_gSm98
Message-ID: <CAF60PtxiSygxiNGzhxV_94yTax22sev4Hd-7NqB-gNg=QNYvAw@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/3] lib/igt_aux: Fall back to pm_test=devices on
 Android
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> - * #SUSPEND_TEST_NONE specifies a full suspend cycle.
> + * #SUSPEND_TEST_NONE specifies a full suspend cycle. On Android it is replaced
> + * by #SUSPEND_TEST_DEVICES when /sys/power/pm_test is writable.

Minor nit: lib/igt_aux.h still documents @SUSPEND_TEST_NONE as "no
testing, perform a full suspend/resume cycle" without matching this
update.

> +#ifdef ANDROID
> +	/*
> +	 * Android's toybox rtcwake lacks -n (--dry-run), and full system
> +	 * suspend over ADB-over-USB/TCP can drop or wedge the test transport.
> +	 * Fall back to pm_test=devices when /sys/power/pm_test is writable so
> +	 * driver suspend/resume paths still run.
> +	 */
> +	if (test == SUSPEND_TEST_NONE &&
> +	    faccessat(power_dir, "pm_test", R_OK | W_OK, 0) == 0) {
> +		igt_info("Android: using pm_test=devices instead of rtcwake\n");
> +		test = SUSPEND_TEST_DEVICES;
> +	}
> +#endif

I think silently rewriting SUSPEND_TEST_NONE to SUSPEND_TEST_DEVICES
inside igt_system_suspend_autoresume() under #ifdef ANDROID changes
the API contract for callers in ways that mask or break tests:

1. SUSPEND_TEST_DEVICES stops before suspend_late/suspend_noirq,
   platform/core suspend, and hardware sleep. Tests that measure
   hardware residency, battery drain, or full power-loss state
   survival (for example xe_pm_residency, perf_pmu, kms_pm_dc,
   amd_suspend power-S0/S3, and gem_exec_suspend) will silently pass
   without entering hardware sleep. Subtests that already pair full vs
   devices-only runs (e.g. basic-S3 vs basic-S3-devices in amd_suspend,
   gem_exec_suspend, gem_ctx_isolation, and i915_pm_rpm) also become
   duplicates.

2. This also catches SUSPEND_STATE_DISK (including
   igt_system_hibernate_autoresume() and S4 subtests), turning
   hibernation into a 5-second in-memory device suspend instead of
   suspend-to-disk.

3. Timing mismatch: tests like tests/chamelium/kms_chamelium_hpd.c
   schedule events at igt_get_autoresume_delay(state) / 2 (7.5s default
   for MEM), whereas pm_test=devices wakes via pm_test_delay (5s
   default), so the DUT resumes before the HPD toggle fires.

4. Existing tests that run on systems without rtcwake handle this at
   the call site (e.g. the is_mtk_device() -> SUSPEND_TEST_DEVICES
   pattern in kms_cursor_crc, kms_pipe_crc_basic, and kms_mst).

Would it make more sense to fix the rtcwake -n probe in
suspend_via_rtcwake() separately, and handle pm_test=devices via an
explicit caller/runner opt-in (or running the *-devices subtests)
rather than a compile-time #ifdef ANDROID override of SUSPEND_TEST_NONE?
