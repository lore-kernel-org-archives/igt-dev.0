Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9530A606A32D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HeD6b4Wz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47D54112B90;
	Wed, 16 Dec 2026 18:07:29 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DA0910E2FC
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:04:21 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-54492d8a988so50871cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:04:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797444260; cv=none;
 d=google.com; s=arc-20260327;
 b=Q2ehFgGUIq2rThmNMbKzlDXXLBoWcszqwMAM3+IwUOlmAD4AQ19qE3BOF8mU6NXbjJ
 1eREMJ68AZiczDq2BRzSmEjud1ssOBXWP4KethtjdWDrlPjUIsXhr8pscfdkKjIE07Kt
 KK8MKe6vBC0T9NIVUXpmTeP/kRY8D5Kioy0bAxc0oA566HLoWMWpTNJtwBEcc1r8yCOM
 Ao27FIbq93tBDaciCy0BO0gTHN9DcqL+KOwa2CWDfAgE/h9N7jGdhzVf70khretQOhHy
 ls7sT1YwODjXptKISjcWqdHko7Goqb1l4Jlow4UhZ3G7DaOTS8xpBgFSDyvCw9+3HbGO
 QZMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=BkSl7vRGImYFoH1Uhu3465VNki9kcSSoZd0EmRtbVOw=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=NKP+X1IRRPFvCX0lUY7dgoIDgGRpi3O3q1UmuNWFU5WkOprSzECr+QVu8o6/YKCa3+
 xQ/ayrNrfACK3xSk1xwkGg3rd6Ul+Syp1BBPf0mz18kgsk8EazroSj4ADgyrYhXv7Q3g
 7heVRU6lvyjceIgLakOYYSM3OFxWQWdlcTto/Rb75saezQVJuxdS8lnze+/2wgKBfOFC
 AnZ0RLQzSQzmzw6rO3PzUpY4c9Gazz2w2FFY6Knj3yU6VfFZSjskkU/KL+/g7WEIrRaL
 v05aO7t1Wvo3TTEhYS+eS7vJfuh9pD/Fh3bcKbRB0zVa0snY5p1yrHJ5B2bRbI8YoYLF
 F0bg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797444260; x=1798049060;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BkSl7vRGImYFoH1Uhu3465VNki9kcSSoZd0EmRtbVOw=;
 b=HeD6b4WzMMQQDUty4gb5mAEijYPIPn+fY7abaOLhKu0B4+lebnSxOtD0+qhzcy7Hwf
 TpPoFxnbs0eGJPjnGL1yRWZbwzHDyjenr55d7zaHXG86MEhmJHd2AOYosnE3fFROp/H4
 I1X2SgnmWsqfgtQE1yJ29pk2JYo7n4LXLqMqqLKMHWAczyWevPDKqqNs+n5HtQi6ppc9
 lMpmsMfm8DKauMovHLwmmrDtjtKb92Vnl01HaXl3UQm9q1TvCxWXiMH1dzuDgKgW6BPh
 v56ochOOO+qth64hh9xAETZlIsfe/OVOAdpgw5DF2G+COhM2RssbnNP1qdkuZPhApT1t
 t/9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797444260; x=1798049060;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BkSl7vRGImYFoH1Uhu3465VNki9kcSSoZd0EmRtbVOw=;
 b=jJaBIRrkrtcpk+7EUwiWiREz4+oUx16BTtSipZs7zuX8gF0PplKXC2W2yltI9rekLM
 WpcZXfC4Vt2f1Kt3th1uBIs1wMlQRf7KfEZRX6N2swmIFCS2q2kVNVXrSC0Kx+z1u52Z
 mZ9lfnlrAx3FMYT0cU9YvRIPZiASVTP78cIIze5wjKaXQTxwmrBwBbzWCWnkx9gB52ae
 qUf3Se+urnIUMWKlHR337XbmGJFalJez9FLbu972rV8zuLcGTGBCW3RT1cIVB+07mKO7
 Dwoc+UmKPt57IbmCWx67aRDDtKJPpHEZVf0h0WJslAW0J0mM3aio4vS3jsB6IGNPNkmE
 EVAw==
X-Gm-Message-State: AB4q+uEQP8HEU/O3x4jCiCWRU/Ji524/CueJwQE7fkXmjRd27zCdp+nf
 IAy0v0sZwbekw4i1ZpalqmKWtQS2Hp6ybkCDjV8KmpelUHKdsyLd4UDKZvzySdPylxnyurP8/1q
 HkhLbxJwvMVoxeth6DQ5ByK+oSgAKYkE0NCprtHfL
X-Gm-Gg: AZFdTZfi/mZnKi06ohr3ag08e7KQggcOzAzF89Q1kJgOIXmvL1mTJs36z8ZlppWre1A
 JAeEo9vYYdO/E0OUmA93c82T0AtWfXmMQjnGDPF5xAP2Y4okHkSjbca/MvDE1v9WTTQGy4WwzeE
 7nlm2IdfO//iXsRrWKCRodP5YWZetoUwYAYwqKBqOSff+6ZNdCd3gvxSK789w7MGEI9YrifnbiY
 GmYQXZvaD+M5cfn50q7ZCfynv2812Vr7Q1fEnkiDzdHDD0G9syQf/YFtkb4zeoQ/mm05dZ305SS
 Er1To/JQIooSa6aPUWD9loHOHE28koIU+7aBfD9Pn0UB/kdlz5IV+kVJZtqBAsIz7krL1DdWGOO
 dGO9YlP5d1nKpNjAoQCrMbQxgQJF/WNR4Jsx/QxUuYRw8lv5YKe+py2nudK/MIiZTYCIaphhuWK
 W/Urk53OZ7D9Qd5tYaCrdOYnlC4Pj/QdMJ6XlUv0GyhF4=
X-Received: by 2002:a05:622a:5c10:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-5604a199a65mr1460961cf.7.1797444259725; Wed, 16 Dec 2026
 10:04:19 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 12:04:18 -0600
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 17:05:59 +0000
In-Reply-To: <20261216161402.425614-4-markyacoub@google.com>
References: <20261216161402.425614-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Wed, 16 Dec 2026 12:04:18 -0600
X-Gm-Features: Aa3M54ocbTAS0qcnq4pOxvFd1lX5Dpqe6IOxBk5DLpqr2U4suztLi1HfKWsIgEk
Message-ID: <CAF60Ptw8FjOwntCVcstO8V6Z=Xt9RQojSiNC8TBcR3W2cvJTow@mail.gmail.com>
Subject: Re: [PATCH i-g-t 3/3] tests/amdgpu/amd_hotplug: Skip last_hw_sleep
 check on Android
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +#ifndef ANDROID
> +		/* Android uses pm_test=devices, which never reaches hardware sleep. */
>  		igt_assert_f(get_last_hw_sleep_time() > 0,
>  					  "Suspend did not reach hardware sleep state\n");
> +#endif

Holding Reviewed-by pending how Patch 2/3 lands. A couple of issues with
the #ifndef ANDROID guard here:

1. Patch 2/3 only falls back to pm_test=devices at runtime when
   /sys/power/pm_test is readable and writable, whereas #ifndef ANDROID
   compiles out the assertion unconditionally. If /sys/power/pm_test is
   unavailable on an Android build and rtcwake succeeds, full suspend
   runs without verifying hardware sleep (and if rtcwake -n fails, it
   skips after test_init() and framebuffer/CRC setup).

2. All existing ANDROID guards under tests/ only handle android/glib.h;
   having a test guess what igt_system_suspend_autoresume() did at
   compile time couples it implicitly to Patch 2/3. If a devices-only
   path is needed on Android, an explicit devices-only subtest (like
   tests/amdgpu/amd_suspend.c) or querying runtime fallback/pm_test
   state avoids hardcoding #ifndef ANDROID.

> @@ -101,6 +101,7 @@ static void test_fini(data_t *data)
>  	igt_display_commit_atomic(display, DRM_MODE_ATOMIC_ALLOW_MODESET, 0);
>  }
>
> +#ifndef ANDROID
>  /* Return the last hw_sleep duration time */
>  static int get_last_hw_sleep_time(void)

Minor nit if this guard stays: #include <fcntl.h> and
#define LAST_HW_SLEEP_PATH at the top of the file are only used inside
get_last_hw_sleep_time(), so they should be under #ifndef ANDROID as
well.
