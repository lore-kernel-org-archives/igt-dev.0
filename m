Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69837606A698
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CYV99gyP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B22010E2FC;
	Wed, 16 Dec 2026 18:05:28 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84DE3112B7D
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:04:16 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-56020306a65so3261cf.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:04:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444255; cv=none;
 d=google.com; s=arc-20260327;
 b=o9gHX2cfXCNUV2wQcrpIX6bpa8dfOJ29Yh9Kr9JoUEc7fmAkFchMuLFI7d/MBV/umf
 Ptilsz8OTG8Q02eyOihihwIpuEwM8Tw3hrKVUnL40ZxLaIm6UR1rg8mH+gjvfbzRdFzf
 p1yGkCGR0SzPZbFbTMG0Itv3ROY+btOZH9B80sq/1FBTQ+V6e5NHS2Rnqzmmc+eXHy/u
 09NDrRf5DqRVTXaPYhhcA2Le9woyXLEpmWq8wmwup3Ruu/RyoVnH7FWdsUIt8YkVaQ1f
 e6kB56L1/0ouk8mY0lwdMbPxkUJV+LHTvzeIURriM7EiT8qDIyefw2om7uz3VikeAYwU
 GV4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=kbVpg9UfAiyy2PoCg3tRSbH64MRuKPAXLWbwb/XV5iI=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=RzpGokZX6KJa6dmJ7AnE2Pw5N084yy7Ybz1+ziR4+9sARRv/tRFrH9wqaP7O2qS5Lr
 JRsWYBjLfLn9IO2GYDDroZbMCZSmW1PYF0N9gyuhMhj044ppLdcVs2qo3mrfAWad/71M
 9uOwH1/zycssLHNr27G33qJ4RLydEo8MZ5SObMxmHbiX4s5xqlGwcR7HmGFgTo5P/iui
 IAix1TW7SPDmza36Mee155L+EeFQZBzg94S3K3BuWeirPf28T398x+LDBoxNHK870WeJ
 D6iuxqOiWGwWMPXXcvFfJ30vfDK31Bl8m/2wexJ2m8OguqYlGduRkNLc7XQClhmCV9b5
 ZAfA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797444255; x=1798049055;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kbVpg9UfAiyy2PoCg3tRSbH64MRuKPAXLWbwb/XV5iI=;
 b=CYV99gyP/yd7U9+CGIAYGFuZKoXge6u6TAq5QzbA8nBc9MGLKUIVTXHQKLoNtGlZJY
 z9LWgMG/q+baQXa+CBCHXGuNJm7C49pZHZasI2UDjfN/96ym060bBOp7bpRmDnvqhdIU
 7iuXxgyhZBvNjw7AYezrvq82keodMKeiEyReK9VDIuSRLKplVLf6oj1mJ79fbk+o/hxR
 ccEMKU0JEilZbB5Mu57AxfPgtIT6E1njIEgnzr3BpFplul5BDbgJq/bP68oKBUXqvLIf
 GCt9p43mCyRxSNWnSxNsKuxu+9XJ6sdAfxAJjap8qCx3EEd6aBLyWGV9e+CBlVTiFxjm
 +ykQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797444255; x=1798049055;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kbVpg9UfAiyy2PoCg3tRSbH64MRuKPAXLWbwb/XV5iI=;
 b=RpTS16B3ojG/XpCJ/XhqCT8/IRhMj+C1x0unEo5IDyzml1ipFJNo7AqGE9pdy3mhfF
 IzZP+4qGMoGS7QdMzW/Y8IEWOM7GqTovoKYhBjVGwPbRDe7O/TYoOmZ8cZY4m+hMibUT
 B3MzQxDjmGwgi4Z0K5HEJRUDkeZZUSdPK6T8A47FZUf6o01f3/JpA4LWj5o6NuellEcA
 Gl5pg13FEm1jM3MDpWJiLYoh1QERKGxLj3CH4nnzdPt16hbUQzzKJIlqj7R9EbKbZsXc
 ZbeZOLiVXBZneHSLqImPB0W3yYh1YLjqU7w1Wjlv2c+DN7ADY8tutKl4CBFz8WECWvUo
 9xBg==
X-Gm-Message-State: AB4q+uGs26Hrh8Ni0VrXxA9VfH079NvA6FyfGaULG+byiJmMNwfgAy4V
 dFv1/XmaZChUPy02x6pMwlEjSnDwxIoZ+/ntI59Lf9VZ8jxWxzrmOabsNC/HvBdeZWf3oX/LcQ0
 oI7r1XmcV7N2R2k0hJBHDaKugn400jpFSUf5yeZ29
X-Gm-Gg: AZFdTZekZZ+zoG3pTU21VVVVYBbBSjYwuyf1yS675cxj0XyCnO3yqbatxsdxkaUriQM
 TUbnlv4viE9SC7CZ9hN3/i4Xv7BZyEungBBOwjoqmfA4mlQ6tJkAkIuqktcczinN033vbnC7CqR
 p63LpbiU1owEP+QAzYKhTPdPa7JYtDPmLJ+n6ZbSy5ZbCQF8AkkCpU1jQz8Ywhzak94ihPxz80x
 hQRwheI8ZfJHpeQFAW4J77I5uJ7pzOra1/EGRTREaLi2/XCStF5XtlscgQIBm/2jz/En2yXIz2e
 V2X1KBbB/NPyFZaDGaaQlNSOBaT1Zt4HU7zjzoQ/TKu/wBOXrj8Ke1WREUb36EOCes646fxhOPm
 pU6YSHnVRgR2S6zSX+S3jFP9T1UhIkbVfcGEXZID3gvsc7McAac8nvndLS4nTDQkv5uB1+1FewA
 LGQdbEb9DoSPA5mLxfrTmFOal0iCM47EKPk608vqRgDg==
X-Received: by 2002:a05:622a:a9d4:10b0:560:217c:2a2b with SMTP id
 d75a77b69052e-5604a1e5a55mr1629061cf.10.1797444254600; Wed, 16 Dec 2026
 10:04:14 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 18:04:13 +0000
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 17:07:01 +0000
In-Reply-To: <20261216161402.425614-2-markyacoub@google.com>
References: <20261216161402.425614-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Wed, 16 Dec 2026 18:04:13 +0000
X-Gm-Features: Aa3M54ovEpbec_zHKjMBxqKaYVW3t8E2-FchUqQUMK9hHg4pQGvFdqGVm58V044
Message-ID: <CAF60PtxsHtgwMhJUoU3mNrqktmkmPsCBJr8K2iRkuqLG_L9gFA@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/3] lib/igt_aux: Restore pm_test on suspend failure
 or exit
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
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Return the sysfs write status from suspend_via_sysfs() so cleanup runs
> before asserting (preserving errno across cleanup), and save the
> initial pm_test value so the exit handler restores it on abnormal
> exit.

The pm_test save/restore across suspend_via_sysfs() failure, errno
preservation, and dropping the early return when
/sys/module/printk/parameters/ is missing look solid.

> @@ -951,6 +951,14 @@ static void igt_aux_pm_suspend_dbg_restore_exit_handler(int sig)
>  	if (!faccessat(power_dir, "pm_debug_messages", R_OK |  W_OK, 0))
>  		igt_sysfs_set_boolean(power_dir, "pm_debug_messages", __pm_debug_messages_state);
>
> +	/* A failed or killed suspend test must not leave pm_test set. */
> +	if (__pm_test_saved_state < SUSPEND_TEST_NUM &&
> +	    !faccessat(power_dir, "pm_test", W_OK, 0) &&
> +	    !igt_sysfs_set(power_dir, "pm_test",
> +			   suspend_test_name[__pm_test_saved_state]))
> +		igt_warn("Unable to restore pm_test Err:%d\n", errno);
> +	__pm_test_saved_state = SUSPEND_TEST_NUM;
> +
>  	close(power_dir);

Optional nit: the pre-existing igt_sysfs_set_boolean() calls for
console_suspend and pm_debug_messages above this block assert via
igt_assert_f() if a write fails, which would abort the exit handler
before pm_test restoration runs (and console_suspend has no W_OK check).
Restoring pm_test right after opening power_dir (or switching those to
non-asserting __igt_sysfs_set_boolean() + igt_warn()) would avoid that.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
