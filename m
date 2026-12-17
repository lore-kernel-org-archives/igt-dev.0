Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43CC606A337
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fcz366iO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 565DA1132BB;
	Thu, 17 Dec 2026 17:44:32 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 756101132B1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:41:25 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-5605ae666fcso31481cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 09:41:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529284; cv=none;
 d=google.com; s=arc-20260327;
 b=YtEXnvA2qPkrsjw/8NA2cWU5sJKVXELc0LG+gX4W8yp2K8dMHSYPDt+b3jzAQvCHpk
 4bdoYUD7Sh1X+WVvtz9TvoH9CoLF76JBb23wkz7leJ5HSANMMavSmRJW1EzP9JQerjZs
 FX6/wkUSgSLWIK0iE4BZ4sbBES/T3RVhM5antpCurbzf7pEqbSrS5Lo//tgfYybeBs7V
 k1PPlOD20ZE/1HowobBbI+F5vvt11k9Uu1wNkcMCAvYjn9lDwArshySu6cyMlPvs4OCO
 Fkxjdg9I6ViVfwhzcK15p4ok9oRtcmBnAxsbEwuGfgSFXL49irpZl1ErXfCHswJM/2Cq
 3lAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=LJlYKjTSUUYj8rAQMlGYtzmMjiVean0vXoB35VR/XrQ=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=D6WGHzbzOB8+l3lwbfIyjHa68MnH+j98rnExVWwG+h8nqmdEMx9z2XDU6ybn6HX2BT
 uRq/HP+HNrM+8WPPiX1lHXBWkXsw+XocXjVNiGSAQ/8wdcn+ag4+4ctTFt0ArucbvgFc
 JfJFNY69/h9Eg/cPvWeqg/FWsJl4Yd4dmmudTs1TA6s66GNLjs2zk775L5qDlcFyE//f
 JvTfaLs0JL9p3MP52dc9BhGdN8UuDLYiM2fu57l7knVepZzUgmK5V/AylosrD7dZPMZ3
 qVvqyW8mRPainQ2t2cAB0Y7r/9FtrSZc16ctO8RsZ9YeH6koMwYaIzfVVaD4JYai7WR/
 KusA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797529284; x=1798134084;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LJlYKjTSUUYj8rAQMlGYtzmMjiVean0vXoB35VR/XrQ=;
 b=fcz366iOEVSpnHbPRj35cAJ456e9yQCg9X6zuiFlwOkR4ea3iyP+boFgO+8N0qE5Ul
 lY/PY3qaXnFoscTR8wmX7N5JIFwFojOQVYNgd8g/UJquVW6Z9ooi5LZcAaP1Wx1TjxmL
 flWTz0c5/7ATFJvC+jeVGmex/o2ixFnnsG9VIAASNIh/kbOKq2RitJSXAvNLxknkqpSB
 Hisz+rRmebb4sO1o1QcpR1wWIUIczBYV8I4HQer/zeTdJQvmpB7DKrqhWGfYHqLzifK/
 Ji6OC6EJzeI5Y2JDoMqwZrJmbsYSCWzdvQ7GnZ320yzk0aZj1wVTANdOUVTK5VVkkCyn
 ZuLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797529284; x=1798134084;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LJlYKjTSUUYj8rAQMlGYtzmMjiVean0vXoB35VR/XrQ=;
 b=hXo+XrXtDGq2eZrDujkC6Wm46SYaEkmpqMDKKAGUdsl9ldDlBHoZgf05olCNmncAoz
 6dUlyiQsptSus/VFMPGTVoQ0R7/r6GU1i0bUbCm+3Wq9v6mPRr6ArDjV516/8I7AIMZ5
 zvL6zGlGLPgwx4gZfL6stC2h+wqBF+S3I/uslMHZ+c9rd+GSFM7HjFOeOOk6e0+6X159
 swA29Ri4kksW8+LyoiJXuAbp8I+0O+iSh26M1iLSDwBiBOOwu+K6TodoqvxeG7vmRwRH
 eGbjF78axNlf7ZRb9hT17ITDqVT5f0rlcs2SZc6OQ/20kthDX7lc8jzvaTAmLKX+ME9A
 asvQ==
X-Gm-Message-State: AB4q+uGPrhEhwpR8faW2CY+Z+jxmTWO35EkZ15/V6CVAmeZ+kUsYDUW8
 FHO2Wzcx0uJ9gqrfQoGy+cAFYhjsIU9ikv+X+PVJo0rn4Hsyu3eUAh3y3rMSWgsC52QWnBE4A+c
 8koKNQMgaWueEt8PNdUuv2Z72QZKEbrC65VaQI/6w
X-Gm-Gg: AZFdTZeNZbBvr1OjEJTV7Q0NFKCThTVRT3T0sa+mOT9vI8dgji+BrRdjzNuJ+W4eN8W
 Lxidae+ay4rZeh75QnXVRCt1nWDoJ99QXcmwozeEODT8zoykVuJhq+669eY49tWKshvJotkTj/L
 lXiATaCinDjzBRQBzCYY8x6CXVYk5BzstS3oEmMzs9l+IzFQiR53r6ZQFRBhF1ogQgHRmHTGoOj
 1BPBDFFo9NmmlKKelaxnbDGKhIVBHEjlg+9Tb/Bq5V4CZtRSLtvnfnNNRNUDTqUN3blsC+Dd5+e
 2NzpjwGBIxDWtOQRWE8+TxcoQSKlNfRY1nsmXSofAyJ1d1Bk7XdDweZPJQwHBFK/4Q3C7F7uqGk
 Zu6GL6ULlwUUFlu15qxvIYD7GfTESn7rgjHhLDPWwm9Z+sfmjIBq+4s3dKLPBc7L8l242FtSyDZ
 ZL7ZlCImX2BC/N9YWRlu8gkvsADwE5obn8k9vHpqDkMg==
X-Received: by 2002:a05:622a:4116:b0:55f:fae9:3b68 with SMTP id
 d75a77b69052e-5605ab6cf03mr1284711cf.17.1797529283801; Thu, 17 Dec 2026
 09:41:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:41:22 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:30:54 -0800
In-Reply-To: <20261217165618.1354888-4-markyacoub@google.com>
References: <20261217165618.1354888-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 09:41:22 -0800
X-Gm-Features: Aa3M54pYwoRtQM7C6zxvdANtLSFNypm_nZvZc8b1cpx_1sxlDabk4rpYnsQi9w0
Message-ID: <CAF60PtxdEyaTJ1YReEQfpddyxj7Cs-1=fNBim_E0NBJpY=pw0g@mail.gmail.com>
Subject: Re: [PATCH i-g-t 3/3] tests/kms_flip_scaled_crc: Move out of
 tests/intel/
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

On Thu, Dec 17, 2026 at 8:56 AM Mark Yacoub <markyacoub@google.com> wrote:
>
>  rename from tests/intel/kms_flip_scaled_crc.c
>  rename to tests/kms_flip_scaled_crc.c
>  diff --git a/tests/meson.build b/tests/meson.build

Checked `tests/intel/kms_test_config.json` (already covers
`../kms_*.c`) and the `tests/intel-ci/*` blocklists (match by binary
name). Target ordering in `tests/meson.build` is clean.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
