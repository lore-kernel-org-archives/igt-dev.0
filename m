Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43201606A68F
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 18:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GWu2V4J9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F07D110EE56;
	Mon, 21 Dec 2026 18:15:40 +0000 (UTC)
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com
 [209.85.222.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 95F8A10EE56
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 18:14:29 +0000 (UTC)
Received: by mail-qk1-f177.google.com with SMTP id
 af79cd13be357-9543c361cb3so124342685a.3
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 10:14:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876868; cv=none;
 d=google.com; s=arc-20260327;
 b=A4iiEN1HgyplhHa3MyJ3IXKRKOUkudMPXYi37xVLmFDNyR9gLhXqgzkp2L0o55gr2K
 4ek0i/5XoHDE7V/MKtWsONPrkVCGAEGR+6hjyBTjGKfjJEUcCTB3Pk5cTLo88DJ1e6Ux
 pzugs5JbFjxgZkwBZxORNYvR+a8CHZD39X7zZZ3mhXudObc6KL8LrXPMpfiU1usdaR8a
 mErn4nwHL/jn8riAUnDjmgiIgzNr9E86oE2p/zbFxE6GgppBC3C4nNk68Qe8h6aYLF+S
 Z5XTnTAQm5AmQQEpG8HJYcex33MhrKStzJ6cz3x7LpngP1/kMAk4O94nYB5QIKXfqgTG
 i80g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yYvhh8rpg4IKcQS/MmokrZI2M4fupTmkgGfAZupDCqg=;
 fh=jyBvv3NBkpwc/S74VDtGehp1ty+WwuGkMI6oZh+T5BE=;
 b=MxbDnXxXyoP+uVrT/AeyM3U5KkDjyHQ6Xq4TsC4o8K9BMz1x+gNSdrK5tpiJ2zWcPM
 qtzVIPYhYQ9Mi27GkErSM4UopVvtw6EC8zcMeGpXojY59fZo1dIPOXq6bmpK5ScCHeRE
 pUW1R8kBRacBlrV4XpSH6WFbZmWyiF9KVNu4d29vMO8RyQxh+VVn6aLlbqB9Knn+42RS
 HDGEG45DfYzI6+rsC0vFAcfg/WYnnwZobJZv6bO1bdgI/BR06k1m56CzdHLgrvN4QYi+
 rCzQaeFwYXRfToQCRiDn6saEsezfuONTjEh4pNW5QEW1FCx2oD2svPl9Il94BIDz+EQz
 gFhQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797876868; x=1798481668;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yYvhh8rpg4IKcQS/MmokrZI2M4fupTmkgGfAZupDCqg=;
 b=GWu2V4J9NrmwSYQ7mPmu7kyQt9grCZ+LPVevmsEZ60uInsTxtymhLv2iaSJc9t3tdV
 6QTkJZTnQax63+PI9as81DIQqAXyociD1Dl2nMSJ3SLeuhyGNpuqsgjGxAKcDRc7pWKQ
 P9a3FBDi7WPu55JAtV6zBgffhvac8lnZmlxCD2qKJGm813+f6ueSIbqgG5srijTXf1p7
 qSEY92xbglW5pY2U3AAmDDSAs/K7iQ6TLqQPfzoZwHlnJR4pj53WjZAWy0rs2DRHA++s
 O4pGwhv8HqubMeTZsp903X6Y8cZE19Eq3IXYQznYTr/gTTnc0/BM02//KIQ8YpPLiNdc
 XN9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797876868; x=1798481668;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yYvhh8rpg4IKcQS/MmokrZI2M4fupTmkgGfAZupDCqg=;
 b=iwQxpVyPH9l/pjA84lk9pnB2j0tj7og/8knM+F8wSpE10YcN8mh6VuSb9DbDEoeS3Y
 cPmXtp//JYc/+d2JG4EJ9HoZweBn3Pxv7y0VEIN67HdZ4U9/WF2k+t9NiUXgtnclNIIz
 JRiC7C5zjnXgyvX/K+1vq80P+emEZIfk8aLxJSauNf8bXbMdwZUxkZreoLj9pzRQvyOF
 Y7F36NItxxKamymUiXYBxSJfH0WNF+dfxZtjCwNueU7h/bC1TJqv7NH5tt5JILOWKiSo
 Zyp+7P5LDdgX6Xa5opdH4ZLKBOKCBnNXQTdfoTsdhwAUf0IOXzcOxTymIN1u5SsKDeTg
 zIlg==
X-Gm-Message-State: AB4q+uHcjFQb/u0ieFv1FDbc2Snj84OzIXmuuT4A4iq87/F2OU13tH3+
 xQSSZZbs6QE/QTCf3RnhAEgsqNt8whiP+1Q6KjU0UA40o7Xwamr8rphHhAT0+YWL5D9oZwAv3Th
 sModnitNuUaKQE7qR+xAU1VzPMygzF0TDmqvWMFX/
X-Gm-Gg: AZFdTZfE2AJD/nHIhPujHQTBTHz7rP3zu3PsLK104KPsjpLsrL93O6/Uk/Vo+00/ty0
 Jbdr7/4ToLpe6qOOwbM/ooXH3+ruBiCuylwn54RdmMH59onsDSea0rsWeUlaZFehf8+/CilHLz8
 k8nAdGRy+0WQasZQ1IGghNI7KzEQwCCYRDDl2KAXlPgzrBzQrHnYJS9JN6eN09EewtpkECPxTh1
 CLislyNT+iA2RQCS2bG/UshhU+3IrbPcXKfWgj5PYU6RU/t4QL6V/kDH6WM3GWWO90HbkJitP2R
 pcgQEw8pOxLBRPSypUVNw5fxn4cuqx4Zf4mFJwWErmyURm4kQbg9LJniAhI4gn02WhYeMryngR3
 jNRmQgmVFnPjPaZ7Jr6eu7QsUvzlNRiI4sBeInpvG4Fbfl9iuoy7BOgSsG6ArioVGhzYgehs2Jk
 1ycvb/2rW54WOA25qu4l5sTVMD5oem+UaJig==
X-Received: by 2002:a05:620a:118a:b0:954:9838:2258 with SMTP id
 af79cd13be357-95498382988mr439194185a.5.1797876867902; Mon, 21 Dec 2026
 10:14:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218164323.1371258-1-markyacoub@google.com>
 <20261220074417.3056022-1-markyacoub@google.com>
 <6d8fc0c8918191957b10d4baf726602e11b2b3bc@intel.com>
In-Reply-To: <6d8fc0c8918191957b10d4baf726602e11b2b3bc@intel.com>
From: Mark Yacoub <markyacoub@google.com>
Date: Mon, 21 Dec 2026 13:14:17 -0500
X-Gm-Features: Aa3M54odDerhx6HJ5-redpVbnmrpLcVeAQ9OXUQP-ihDTnw4aB0ws4_LMieAUtU
Message-ID: <CAC0gqY7-NhOSLSGJSs0Z--TgxhNGY-Go58W5ODSO=RJUKbzDWA@mail.gmail.com>
Subject: Re: [PATCH i-g-t 0/5] tests/kms_mst: Enable mst-suspend-read-crc on
 non-Intel drivers
To: Jani Nikula <jani.nikula@intel.com>
Cc: igt-dev@lists.freedesktop.org, bbrotherton@google.com, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Bhanuprakash Modem <bhanuprakash.modem@gmail.com>,
 Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

My apologies.
This was part of a series that has been stretching for around 2 weeks,
leaking into this Christmas week.
I'll address your reviews and wait for explicit approval.
I'll pause the improvement effort for this Christmas week and resume next y=
ear.

On Mon, Dec 21, 2026 at 4:47=E2=80=AFAM Jani Nikula <jani.nikula@intel.com>=
 wrote:
>
> On Sun, 20 Dec 2026, Mark Yacoub <markyacoub@google.com> wrote:
> > Thanks for the review, Brett!
> >
> > Both Xe.CI and i915.CI BAT + Full completed with no regressions from
> > this series (kms_mst@mst-suspend-read-crc remains SKIP on non-MST CI
> > hosts under its new path tests/kms_mst.c). Pushed all 5 patches to
> > master:
>
> What?! WHAT?!?!?!
>
> Patches posted on a Friday before holiday season, after European/Indian
> working hours, reviewed by someone who so far has authored 0 commits in
> upstream IGT, and pushed on following Sunday.
>
> Did it not occur to you that maybe you should wait for Intel developers
> to review code touching Intel specific tests before pushing? Or even
> give them a sliver of regular working hours chance of review?
>
> The patches have a lot of people Cc'd, giving the false impression that
> their input was solicited and considered.
>
> I had a brief glance, and I didn't think the patches were ready. They
> make maintaining at least the tests/intel/ code harder. They add
> technical debt.
>
> I think they should be reverted and returned to the drawing board.
>
> Cc a bunch of maintainers.
>
>
> BR,
> Jani.
>
>
> >
> >   934bf53dfd29 lib/igt_kms: Keep fitting modes on -E2BIG and -ENAVAIL
> >   04137ee121e2 tests/intel/kms_joiner_helper: Support non-Intel pipe as=
signment
> >   530da566c733 tests/intel/kms_mst: Fit modes with primary planes attac=
hed
> >   3de2bbeeda9e tests/intel/kms_mst: Skip MST subsets that cannot be set=
 up
> >   5f58939ec89e tests/kms_mst: Run the MST suspend test on non-Intel dri=
vers
> >
> > Thanks,
> > Mark
>
> --
> Jani Nikula, Intel
