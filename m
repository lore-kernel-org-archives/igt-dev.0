Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3694606A6A5
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pl3aDVwc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A511A10E9FF;
	Wed, 16 Dec 2026 20:28:43 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9910110EA43
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 20:26:02 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-55df91cf1e0so111031cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 12:26:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797452761; cv=none;
 d=google.com; s=arc-20260327;
 b=stjdaOrQcBgd7YWcoTMjYfQulggBeLE6Xx4xHDjc07smLzzX7paFjNC+y/QQA8+bK3
 PpHL8jwpHjPgK7V4c7wca4oE7QCnApNg96PpR2nLMQAv5m2rDnfa42wjpv+Jd0E0I48t
 GwQ+tON4/07bwmx2pvAHmJqp8VQezV2eD2c2hcuhr3C+TWgUAV70/KNFfkBBxQvBklNW
 U4HARMbO6SZivoIHyi/6uG/0MimcQGS0CVhcL84/3ZEKVfRQRyeQ2c5nhee7EppcwS3J
 g1XPKFVo7z8Yswqv2odt/TzOCEPeVnY396HnDmhKR+6CPJQb7Ntw6WkZCShHHpgERzON
 mDog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=WoV/VgOTGJnNb5WqT97MS7xGtzDTFcjkmAbJkNNwn/c=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=c2lknPu9ZVA140nDGz/CIabqx7uiKXI8HH0riX4FL/6ohPxbmnBHm77gEIVvNU6Blk
 S/JV1nQgX6sU6RODUjSB213CZBW8fbC9AVigNTR2Ju6hxiKzT/RY6cpY1SD/r5CaFrqU
 uPbF99+90ayUReGC3xosQW2PUvMPlmK7jlFRH+tzZwgizrx0VQeuCbIhsDlT6RPLsQ1U
 LxquinJYl+nbY++c0YfQ/xqSh4TGshemo0NhPT0xesrPu8D84RqlSHzsg/FYnrF5jah7
 CAvM5VtsCujioR2Fqw8ydRC0/ZKdirlkAHk2kSLuHJCkb8MNXMgpxrb1qpKlsmsyjGvn
 FhOQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797452761; x=1798057561;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WoV/VgOTGJnNb5WqT97MS7xGtzDTFcjkmAbJkNNwn/c=;
 b=pl3aDVwccPogUyln4jAnsjjYd7lJ69cIkqAD/A12h9HNZ0cBSy8eELxMoWF0Thzr+x
 mbbK03u8CEPLBQ0HZ8b8egoDWPMyXifgZ5foNbkN/CMPQM0fCRhicgrT7HuThz6swmPS
 2Fkj0FLreZPCyIPs+NdaIenV9dwbCdq2qNVjetVPoGhZfYTu9z2CszWHE9ZVmZoZ7+UT
 Af07DjRMAnAR7Dj/aKJ2XlUfopMly1EFWeMcRXq/kHHYs7vrKrSoIVcCmnM7NjfW7sT+
 GzXVWKOhzztT+sIxRgA59VC5/kBoRjarFKB8hGpp2INlXDQJcsYsvpg5YaNtwsVMdlsd
 85sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452761; x=1798057561;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WoV/VgOTGJnNb5WqT97MS7xGtzDTFcjkmAbJkNNwn/c=;
 b=tP4X4c2RtuloHdl6NSoYZCGgmve8he8GfTeTpyZ4cNZUhie+lNLdkKT/+Ol+A1ATrl
 Fa8q5ZZwFDvlC0WYUevso6zn1yFc9/0BZs2vQYrkd2TZFYjjTt9dSLIlp4SiM+qzcEVi
 1/AKNTei9wBrWL9mafOwaQmY+5Jc1LaVmyMau3f9LAdM/2zM/rscpvVrgk03ajB+oZbC
 +xDmy644gXXaX765wPdlWFDOU50IsYlayqIn1ErlLnl+Y5OcJ/JcE0O07aeI2BW14Tsa
 t6T+qujnZC/T9H1rk8MACWeTKaUT8tyBXBcuYdDTCMdBP1MnZeEu/IXPLU9VfSM0adf/
 G09w==
X-Gm-Message-State: AB4q+uEPbTB5lBuhb2V34xJo97yTXguMIP1pMuTbWyohg4HPFp4+700s
 4CqYFD8ftuWbFlF4ZT4g24FiMzCO0PLnuRKFvR/dBkuOqybU5coHwy+xB/BdqDu9hhSFGkrjPnK
 pZ8FHN+IEqy+dm+g1kQzSaM9zEkRmRsUGnKbhO9qRCtuWpD5BcTLfPaew
X-Gm-Gg: AZFdTZc9n5mIJ5LYVK8qolsik5eqdlZ+8x0ZIeiZWwhDrwWbkNkXFD4kQYMfbikN0vq
 YjoVnSrjLZUcHC1ypEnaK/GxKiWZXcpsNg9bk2k9WualyR/9B3L7Y+5nsyKnrUzSTUwqG82WYxD
 pH1d2XKSajh4X/t4fvqxdMMtbGFRgFLqd4n+17W/iyXNyz2V4mRh3O7zbVOIwG7rAooJRxq7aiP
 ecHC/AU+wUaZ/tLqEUI+Xpkcg/daccLZNucOLb+zGkjIdECOgVpjafjRVN4KS8Tf/h5aCGYGUR1
 rUo7jplwTqbMGY9TmD0nTPT5KHSJsnl7Q0RcM2Mw0ceuD3fqsfgQ6SXbNSBHRfs7Sw+FNB5eV4n
 aHu7syntT5Jv2BIQogB60k0YXMdkoyBhUw/RKICIgxJOM3Yx0d5iFe83bfPc8/SI9LPxM4tLhJV
 ItHcdXXtoxdQKA6bf1/rGx+SDJRmSx8e0XyItrouqojNs=
X-Received: by 2002:a05:622a:2510:b0:55e:36f3:8152 with SMTP id
 d75a77b69052e-5604aef1d5bmr1401221cf.24.1797452760889; Wed, 16 Dec 2026
 12:26:00 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 14:26:00 -0600
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 13:04:20 -0600
In-Reply-To: <20261216182628.3504071-4-markyacoub@google.com>
References: <20261216182628.3504071-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Wed, 16 Dec 2026 14:26:00 -0600
X-Gm-Features: Aa3M54pnFVIgQgnoXX6tuFj7WOD3a5Gr9TQUf3K654qLIlxjS6q1wJaQZAyZh0g
Message-ID: <CAF60PtyG_-E+DSqNyymCx5im=u4nTAivKmU+mr7EfGPhj2VbKw@mail.gmail.com>
Subject: Re: [PATCH i-g-t v2 3/3] lib/igt_aux: Allow overriding suspend test
 mode via IGT_SUSPEND_TEST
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

> +	if (test == SUSPEND_TEST_NONE && state != SUSPEND_STATE_DISK) {
> +		enum igt_suspend_test override = get_suspend_test_override();
> +
> +		if (override != SUSPEND_TEST_NONE) {
> +			igt_info("Using suspend test '%s' from IGT_SUSPEND_TEST\n",
> +				 suspend_test_name[override]);
> +			test = override;
> +		}
> +	}

Scoping the opt-in to test == SUSPEND_TEST_NONE and excluding
SUSPEND_STATE_DISK, warning on unknown values, and keeping both
lib/igt_aux.c and lib/igt_aux.h docs aligned looks clean.

Optional nit: the lib/igt_aux.c kernel-doc could mention that tests
asserting hardware sleep duration or suspend wake timing (such as
amd_hotplug or xe_pm_residency) should not be run with a non-none
IGT_SUSPEND_TEST.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
