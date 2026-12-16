Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291C5606A69B
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cIaNJOou
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D232F112BF9;
	Wed, 16 Dec 2026 20:26:34 +0000 (UTC)
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com
 [209.85.160.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 916EC10E903
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 20:25:25 +0000 (UTC)
Received: by mail-qt1-f181.google.com with SMTP id
 d75a77b69052e-56020306a65so54071cf.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 12:25:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797452724; cv=none;
 d=google.com; s=arc-20260327;
 b=Jt6+PnG0GIh9ocHCV69O97OUZFaZot40WTBAQJqbxmXFATjzN5Jgg2m6rd1ZGp2KUr
 b2ERAe5/efIIzDsHS8iUDyRz6lBIWRL0pldadXU0mHfT2TBLFDf0cM7tBRmJJKUMCqau
 TlluL1Md6g5DI8+Q0GjPQjyntoF+ynjdGUA+PseZpKwc6ktg0FyHbmvM4EQxmOnciX7q
 kTa8RGYqxD0hu38sCH71DDXQu7OGhy6UaqMoVR24Nc5y86V5CIJzhgGJ+ghYj8SeCMw7
 sWdNahsGJoO7iJX9NtDDMm7+0yReVsWupr0n8Co8nsY6q85bl4MFSCv+S77PEUz63Zug
 m6mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=QAtatBRcdDXVJ2WZ0dDaib8fIOHY4CwwLBVHdUdcICc=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=YcualybKVxw7jWsmrDSkNP10sF6LVljvWUPHHHErEmvDWP+XTEvR56IOIeiosu6jWr
 V/kn2W8o5EvaZnTDBSyVQaWqX1EDKfHgAUjaYXmTMOHGEegiW96MGQ+OVm195Fp/kJK+
 2Za7LGA0uXDycuDWROrU/cI7q2kQ7npyiZNx1a/JxwVHPIhysUkZ/W/j2HJBnHtqKSLm
 Jz+xrurKlJqXVRblxmaLwCj7fQdGPOKQRisv16aLvjRDSn1ggsMzTLn/SFyJxDFGWbm8
 ozstGHBG/OrzcNT9lqGaRJlUdOS7oEJNWE8JKZtpM1BHujB7DIbxTd1KiAvQ+gW+okg2
 5Rbg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797452724; x=1798057524;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QAtatBRcdDXVJ2WZ0dDaib8fIOHY4CwwLBVHdUdcICc=;
 b=cIaNJOoutdDtr8vmfcRspPzV/Ap1wwE0ZQnGczF+VsR8vhiLGXlcd2fg0ZO3+Wfg89
 4eOOKalUyJOyXu1mOniw/Nkp0O5J/fgQeE5Kuylj6JXgLhCmjOR9azQTJW+z15n4j6lV
 XyWY7YXJ5FZn5Qdm0pfBYfHFGgyoAlpitNWEBoJFVGrzL++2mslp8jaEhxJzuAsSCo1L
 3jfoXzBH53U+YyGzyW5nVn6wy+lCL20RqLeFRwVLa5ANWtl39qfXb3Dse6s5UmNykcHB
 yIUTj52DX39FCwvxawRTje6cIqWpgO7PkG4q1lwpP/Bb2VnoI7xm2jfd5B7os1F98Exe
 YH8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452724; x=1798057524;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QAtatBRcdDXVJ2WZ0dDaib8fIOHY4CwwLBVHdUdcICc=;
 b=lPqJP14qwJClqtnuMEmMCTzUOSmSt1vH3iYg5oJcufUHmEG5GFvYGZThw0UMUoUtQO
 eWOYfZ/wueMGL1KsOAupuFvol16pjLBbeKEPrgfvsv+rZj9fRxNp4BBcrff7wgR7RMH0
 LUQsJhCIL2yqbbhx/RUYvZ/bt+eQ49OM61vVpFN/Hb1TLXYRhrX1uHN5Spknpxu1gDLq
 GbCqIcZURch6FOifWuCGA5WLaTkFVHV1G8fGX45540LSwULrIxLSFj9COEuCAfnr+1TZ
 t2F4f0pLiDrpeJP6Sni0ObFPjxa3Enfirzi9GlG1xtVPVUSt9Yotgs6YUVuyGYXcpJBP
 mwmg==
X-Gm-Message-State: AB4q+uFgLw8spf0T5SDkfOwFqXMFjNGuS9fvk8DZWK9cuWBHeJvBh8/n
 gOCPWkYrZMiIcE36Y5c5HPvG23HHBB2Ib/tBn0Llf1sdb2KxqIkxFpT/TDXZ5a2Ot6akYKWYxcv
 a9mSGmnsyus4LRH/vMEySWl17kRnE1XH424rnQ7a5
X-Gm-Gg: AZFdTZciKXVENmov2/VihNRKpRKXfq3UDoN61bL8yGu3k38BKdO0FHKq7mkffN7dHR7
 jHDYaP9/fDCglDS6JIotXo8ShDS8kDAu//3XLoqmAhNZ0+Sh6GNkwoGF4w7Us52WB5Raw34Q3Jr
 QQOGXkReiFjmhJh65NvAc/KoKZTCo0y3Y+fZ9Plxp8aWDVTejBengyUCVJ7qlY2fjc38rVhhSIL
 XfgNmhuZQ0D4HckqUKzZQr0+KDN9wzwcuVcV1R5w/+fvpJfNEd4NfmSq9HGWsIa7zLrOpdw34Z7
 NftnyUPy8T8mdhjRXTiJWsF9th5BkQXrATKm9BDJj2tzjZZiqmzj33zt62627Gp056kHEJnbNDw
 YbxuEfYRwiiVN5trOXfJz9T/P6Gecwm8w+W7tkEnbFye9756RiaYaHjPBfxjS5RNOCUK+bH901N
 L+X+gAW+s6WaaOPJ/I+VXuw2bHijBo4JCpduC7RQHRSQ==
X-Received: by 2002:a05:622a:4816:b0:535:30a:76c7 with SMTP id
 d75a77b69052e-56049fc2badmr3384091cf.3.1797452723494; Wed, 16 Dec 2026
 12:25:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 14:25:22 -0600
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 11:02:30 -0800
In-Reply-To: <20261216182628.3504071-2-markyacoub@google.com>
References: <20261216182628.3504071-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Wed, 16 Dec 2026 14:25:22 -0600
X-Gm-Features: Aa3M54rDqEr5VeANCiuVtH7JvfGqo044Gdu6zX0RDmvg_0WNmrc8UraFUV3XxZY
Message-ID: <CAF60PtyfTjaMQrFgyWjmeWGAkWSGAcO-b0yb-e6MT8JmD7BYCQ@mail.gmail.com>
Subject: Re: [PATCH i-g-t v2 1/3] lib/igt_aux: Restore pm_test on suspend
 failure or exit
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

> v2:
> - Restore pm_test right after opening /sys/power and use non-asserting
>   __igt_sysfs_set_boolean() + igt_warn() for console_suspend and
>   pm_debug_messages in the exit handler (Brett).

Confirmed the updated exit-handler ordering and non-asserting restores
look good.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
