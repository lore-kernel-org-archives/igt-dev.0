Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E01B606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 22:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=prhsj8Tg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E286710EB5D;
	Thu,  3 Dec 2026 22:22:11 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57FA510EB72
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 22:20:19 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-150ef97e790so1319c88.1
 for <igt-dev@lists.freedesktop.org>; Thu, 03 Dec 2026 14:20:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336419; cv=none;
 d=google.com; s=arc-20260327;
 b=dXpkBp5QHpjVpHfr0X25Jt03p2Jw0UBeKA6Gvmg2EPKqOe9GNmFGkTOlhmlWJhcDH8
 6pm2u4S5syD2ApK5s3JGXECr4aC+fyII2nJ05Exmr5oYondFu8LcXSvzlKrBt9d/6ToS
 G5MLpa8jhx2iQyk6lr9hIJwdU7DlK3QC5LXYSI7tfYgilqc7KvUNVUcxZwQB2fYIwpIq
 /TEqgfBxvtQvg4HnJLC0G0noZyW7aW+NGSyVYRE4kttXZTNBM6VkFMKI0YwaJmxaWSaY
 UvVgxOdUMpKBtRNWxVKncXfQ+ui1fKwOp7aaKcZDwKNp2ibKm29ZT5nvpi330sNjvvMm
 lXpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=Pgk+xzQ+R+vdTZHrbGoBogg73PZqizuBWxe3kjzBCjw=;
 fh=JyXPOAuNHPP1NCZE778qcMov+/HBZ4ewg42L7rcEtNc=;
 b=NLlKxFdmvshx/LB4sv+Uw5mKfsdihTHmY4x3BS/caj5XTJKYLy/cbRMLLCghY/1U1U
 jztSMqt/huhhOm/qz9+S63/XIqrOw9J5o4k6aJRlWbEP5kNSwITZYWahDGm6iuHsMFiR
 8JlgXqMawYso/3xfvfNc984kRVvkTQ3WoPI8IyEMsgHZdu/dxCG7yu+JUVd9UH2Guiv7
 u0QPtCboxAM33r0ACBYwzK3C60kOnzmle667zACQDNt7vzP/iEejPRzO8DOJTLQh5Kq3
 K23F4kYqy+JjCEw4RqKP9KO2Fk8Fei5tFv7jNk/SjS7CSI0xVsIhpxURpE4nrkTViG7w
 LSKQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796336419; x=1796941219;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Pgk+xzQ+R+vdTZHrbGoBogg73PZqizuBWxe3kjzBCjw=;
 b=prhsj8TgzfYiBPLI9iefVqpUxcSNEjngb4UMUuyJ5XzHEiJXpHC7jPgp7WQm3n7s/q
 vRJlrgQSXjL92NGb9Ymm/A0ukubcBS4i91zqRvwkMzIZQ/o7nmkmUHKTJ1gzCu1tI2iD
 jutIyqBDJsqUgaVwWnt8vpMa1T5X60RMeaUUB/yJueCvCaIgdtGX8bRoGbSOLVLONPBe
 tApQFHf9sdwXcq/G0eX+ITox5QCm6BAhU9GT3PE5oV4It2tzann9Lu7zUluFfM8r9UCc
 fKyINqsvxC0rNyZPlb96oTTHuhAFE6C7O3AFtKoRatfrEQIvmPgzgRz/jbxMfUSBNfMH
 3IlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796336419; x=1796941219;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Pgk+xzQ+R+vdTZHrbGoBogg73PZqizuBWxe3kjzBCjw=;
 b=VTCjLC79yJ1406U3Xj1WQsQeiBMjqTlY7rYSrPw7CmRoQ06nFKbQr/85rsIuO611tb
 +uoNvCX4e9iE43f0zxGC90AIr73fqzXwCk+QQq23BJ3LUCNQKzopnwrLTFDcqmARdeM/
 sXrhq+3DAx3l0ZcPxDcEfn2TMI6fu9aXvf9cwUzi5oVz1JYUrHpaws6uPzVMP2/1oHTz
 qJhsfNhw/UGly1aPiZgR/nH19SlMvN+9nG8kZJIWnpNjl5YUF9LEqUTLnJqmL1lsfHUf
 gpRAnxZ9iB/HwEj8Nu6FBQK4B326r3iVTEPP8LpP8l0Q9PJBQDrs/+sPf5Qzm4mF0k76
 HQ9g==
X-Gm-Message-State: APuU4Z8QJpMQBNrXA+G39QJk2j1mCcz7TZeCtgObPccJa2IDPyv2L4LO
 FKr5pODbpYsMIraslgRhVgJl3hboizuo9yMmdJN/+w4VPsGnttzAqxWdxEjcrZO5XOEtmirlDcV
 wbbugl7KAxgBxoYPbk/+qMnD/Okkj/iJxrdW9Hu52
X-Gm-Gg: AZFdTZdVlkHfeqEzNEQWlwiLK6FNDjMWOgEPayMgvIt1YnVP7DtnSLmd0TovmDFIbSh
 2Is9fjKr5UoA3PbbaauhJYuBhjtA4go5vHnETlOAUEtg2qZKw7XP77cG6ZpprZfLm8clU//cg3L
 JT0ga8ankOiR9DOwXTbn7YtqnJqf84/KJ3cFQKS6Gn+n57E2OOLpootPds9Ru6eecVmo3lnkS3P
 p/ZIRlAP+HujuGX6hOpuiaAwd9DRbuI5ZD0C5+LRamQqVkuNH0e3VcvbsevXIheQUZxznE/+P4u
 /AF++oW6qXDK+Hyq8xuuqGDsKKClYPuaf41Q+KuyH0IlBMwJLl/N6uQQxQK++0LhvnADAP4DgzU
 a1zMbj5CuDntW/KsWC0QlfioQoexvbn5ORXBZlKcyY7l1GSW9YhwjgyrDk7bTmAyK/qiDUaNwSJ
 4l9vCZH0jIdptI
X-Received: by 2002:a05:701a:cc96:10b0:14e:e4bf:7974 with SMTP id
 a92af1059eb24-1b5d754a167mr73488c88.4.1796336417586; Thu, 03 Dec 2026
 14:20:17 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 16:20:17 -0600
In-Reply-To: <20261203165233.770085-2-contact@emersion.fr>
References: <20261203165233.770085-1-contact@emersion.fr>
 <20261203165233.770085-2-contact@emersion.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gil Dekel <gildekel@google.com>
Date: Thu, 3 Dec 2026 16:20:17 -0600
X-Gm-Features: Aa3M54oPkvzT4DcReIlLc2uFGZbJ7Dx8BJ3xKSlJHETvHC2JFIU3SZKsZSy8Dlg
Message-ID: <CA++eeRPw7VvMacZe5bav-C8_u4nHQU95oH7jf66HChEMc5SM6Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] meson: require libdisplay-info v0.4.0
To: Simon Ser <contact@emersion.fr>
Cc: igt-dev@lists.freedesktop.org, Jani Nikula <jani.nikula@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>, 
 Mark Yacoub <markyacoub@google.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Ryszard Knop <ryszard.knop@intel.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Simon,

Looks good to me.

Reviewed-by: Gil Dekel <gildekel@google.com>

Two minor non-blocking notes in case they come up in CI:
- .gitignore doesn't currently ignore subprojects/* (with
  !subprojects/*.wrap), so a fallback clone leaves an untracked
  subprojects/libdisplay-info/ directory.
- build:tests-fedora-oldest-meson currently tests against meson 0.52.1;
  until Fedora ships libdisplay-info 0.4.0, falling back to the wrap
  there will hit libdisplay-info's meson_version >= 0.60.0 requirement.

I'll follow up with a Tested-by soon.

Thanks,
Gil
