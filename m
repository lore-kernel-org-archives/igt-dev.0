Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CD6606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MhNfccM3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA78E10EE1E;
	Thu, 17 Dec 2026 16:48:08 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF597113234
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:46:03 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-55df91cf1e0so26591cf.0
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:46:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525963; cv=none;
 d=google.com; s=arc-20260327;
 b=Wh5L1TW0E0b5rrYg/tazjG2bzevlGNWtI/t7mirkR8LXD2iCr8BHAOQdQq0kX4EUs7
 u0yhl3AytJv2SjYZZJo0u3zsgB8OBuETPpZgD5veuRz0xuVpbBcymbxiXUsVUSJkv2yV
 d+F4sU+zTv++JGLjgM6OOzP7nejyZpgelqdBAqGnHO+EpDz3QeFDb1UnUtHG94DQLY5l
 fV+Sg2GIN5PFcZ5y2/SeqvOoCOU/24mMK+r02P5LhTwMna4N16WwxWOeL8r7PA1Ie0d0
 scDP739YZpVHmwt1+Uc3p0qSrhSQyJi8C+lXZfSD8j48dbqQAmhuWOlIlABVWiBezxki
 kulA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=f3YuD+pBsFUA4VYYurJT7f2U+9SDlyAF7EhAmkJQ9dE=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=OsDg6E5MDY+/xNE9bl31Xf6OINubwXmFvmzLJtAWqdtQgoNsQT2Dm7d7ZAzUd+wlI+
 leL6hPYw9RxJYLb76uLyKBIZwTxCNlrmi2mY2WMFttfi9U0gFuLgd2VIsvz/febAv+lO
 TWhOY8oXlSvN2MNFvYH9wAAzGZkJDKJ4FdsY9sOAoUWZcwCBQDHIhE/RnCHe5ylXh7uJ
 cKzPS7T3Fj+0Qbtt2wGjgh/pS9nLNqaZZZSoRxC7AQmyanoTxssPrkYghsaUAUZYzmhV
 dwjyu91c512ijES8qYDl2eAuVNF+faIJhtvOIINXY55jSZZkc+nJU/Jxb8AkWa8yOt5Q
 JZdg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797525963; x=1798130763;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=f3YuD+pBsFUA4VYYurJT7f2U+9SDlyAF7EhAmkJQ9dE=;
 b=MhNfccM3FmCfMACB0Re4wXOf+R3zddqaBg2pNuyWwEv2xa6+fxxlus+xgI18RtE5tp
 aWcJqPoCGNGJWMrJGUDYe4BFjx1yEhYUwBSZ7L/6QbYBmoe/3fRrvz2BaZ3kgBMXywEA
 ZTUBYJpYPHUObS37yigzeZ6Utyxg5dwciN/uwmFPm9tlxokZB44d8pJHVjiv+TYSddma
 x7kFQ1PoktRoTJW8wWXb/9pSyJbugxu820st3ASmlzCzWyxHM1gLCbyU8Pd1fRQgHm7J
 L9TsfXAzkYXUwb/n+y99Yi1BK2Q8bbztwIf9yxWTdOUDwtlEVSLw6AlEstDNqUFwtoAs
 6i5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525963; x=1798130763;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=f3YuD+pBsFUA4VYYurJT7f2U+9SDlyAF7EhAmkJQ9dE=;
 b=gKX5PnfC2d80HZk3y7zT/qnQXleM6HOQgQFeFCnORh3pZx2Nkk9oRv6Ky3Mlsvm+Id
 +YQk6HeXmPFQYGUrq61JrBMVuduJyZCOkX+S9+qF6d48eyaiP6JkLrmYN30Y8FRSiUHx
 CIOHSkLfJ29LlaTE7BpHPban9Mwu2axpAQ7clQxDorS0YyayyG2PRgxxhg3Kawk2XWD/
 sqUAFvMnHcoXmbxCzFmnLHxZHD6xECWXL8ZahnXbKql/FVggwX24e208CAPU0GP2JqkR
 C0a0WQJlnLtJLNymx/YC802vlBpNlys1AFh9MZvVGnpAAElB50r8Mc90rhqnGufF2665
 EmVQ==
X-Gm-Message-State: AB4q+uEJEF4p9NgwaPOdCtO1MA0BVp8bcLDh33Y36tqXwtgVzC1Qs02P
 icm+pvBKcvTtx3a/hEFJqANHmWXWkOSLn6DNASKXMgQjdrOOtffdvPy8XwvhFTwNse6c2mea3/Y
 oSz4QBOk+FAYpPy6WuvNZtThOV80J0oGc9JQPhc+Wix50BfTBSoczJ2zm
X-Gm-Gg: AZFdTZde1QkgRb/aOlMHEwsdoiLwqpCen/9oileBl+5PCUrZG+jwyrMM9Iyo3CvSMMH
 VbU0X74RSiMSrQ2ATDoKiURudPNTHioOOlcG0wp73+24niZ3jWSglI3QBR5/+OCwg1fji78Fuks
 yuNJPQQp6qE3giamoAEHNG+KoRE1sMvjM6YpQfr7QVrufB5BMyzqUYIXCXhegeGLu0Ja0HYvWVN
 rp5HnhkZ3J0wBgSM6uOYppi1bagSQq2x5CQbqusDkpfI6VSJsFlz/k1KDHIS4X29QiUW3rmYLty
 FD6xq1VEyZ9n9eQ0tlE7I7Yy+pw2D/Sg2zK+V4nt3jq0b5iOJINKMqs+bp2wQHdRq8RImMJLoyl
 5Ynmnn8Ce+oehJIXKh6yZJeOHzw/kKB0AdhPwepDXYHL2cST7mXJyEDubiHepf7IdZKJAX/C6i/
 QX+DdNmcvtk28dV4Z+CMC9C/FOgR7oPmoBNtv4cABuMw==
X-Received: by 2002:a05:622a:1f8e:b0:560:2025:bfaa with SMTP id
 d75a77b69052e-5605a92a2bemr756881cf.0.1797525961964; Thu, 17 Dec 2026
 08:46:01 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:45:59 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:20:00 -0800
In-Reply-To: <20261217143523.2607764-2-markyacoub@google.com>
References: <20261217143523.2607764-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 08:45:59 -0800
X-Gm-Features: Aa3M54pWCV8NEgi3BMnfydhlsZvCFD37TpTyHbhdnX7fuwZoQW8BGSvdrLf7j1s
Message-ID: <CAF60PtxAxff2ywSOPpbtRveBx_eBj_V27+-rz4EJcYvqQOL-Vw@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/3] tests/kms_vrr: Pass PCI device ID to
 intel_display_ver()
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 6:35 AM Mark Yacoub <markyacoub@google.com> wrote:
>
>  	if ((flags & (TEST_SEAMLESS_VRR | TEST_SEAMLESS_DRRS)) &&
> -	    (intel_display_ver(data->drm_fd) >= 20)) {
> +	    is_intel_device(data->drm_fd) &&
> +	    intel_display_ver(intel_get_drm_devid(data->drm_fd)) >= 20) {

Good catch. Guarding with `is_intel_device()` also avoids the assert
inside `intel_get_drm_devid()` on non-Intel drivers. Checked the rest
of `tests/kms_vrr.c` and no other callers pass `drm_fd` to
`intel_display_ver()`.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
