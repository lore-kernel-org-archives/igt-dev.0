Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C8A606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 23:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=emersion.fr header.i=@emersion.fr header.a=rsa-sha256 header.s=protonmail2 header.b=E7S2PM6X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10BC510E54A;
	Thu,  3 Dec 2026 23:30:39 +0000 (UTC)
X-Greylist: delayed 23775 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 23:29:34 UTC
Received: from mail-08.mail-europe.com (mail-08.mail-europe.com
 [57.129.93.249])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FA2810E54A
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 23:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emersion.fr;
 s=protonmail2; t=1796340569; x=1796599769;
 bh=aFDwFfrpK6EcijL28m744KMpQJUt6QJESMyHaEgqGyg=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=E7S2PM6X84bRoSqUdU1S902poBPv23e+zuTm0tBjLB+14veBHwvZ3LD4Pl3MfWSsv
 YvERUe+f1egJ91S5zgVFPo1UBmauTU6ezjRHIDxcXLWXmdkg8ylsMbjfCdcqvG43bA
 RzOCB7yQjeoK3izZUadGDaK+PHcklVljVBDumFw5+MtpzpHhfuhohW7g0NOa7EGZnP
 Mu1NKBbVbA5S4YR+G8tKqhrhX2qgXxLz+Bt9v+/mO7ILeKGrm5/JnuHEvR13Xv7s7p
 wNRewHBzkKvVYpr8sj80mUCxBV41jIgHdmUVG3YhbNZoFqGjgYVWqr9Oq+GHfN5war
 EmS1RLOftw/RQ==
Date: Thu, 03 Dec 2026 23:29:26 +0000
To: Gil Dekel <gildekel@google.com>
From: Simon Ser <contact@emersion.fr>
Cc: igt-dev@lists.freedesktop.org, Jani Nikula <jani.nikula@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>,
 Mark Yacoub <markyacoub@google.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Ryszard Knop <ryszard.knop@intel.com>
Subject: Re: [PATCH v3 2/2] meson: require libdisplay-info v0.4.0
Message-ID: <nSoRnI2BYfgpLrw7DDEjCUWsYKljeaZtm-GnT2uH0TPJpR4qaM9qzLdHKqGOrABoNnlGzeltDe0tl0x0r04uOt2TrGs3npGBqqZF966yxZ4=@emersion.fr>
In-Reply-To: <CA++eeRPw7VvMacZe5bav-C8_u4nHQU95oH7jf66HChEMc5SM6Q@mail.gmail.com>
References: <20261203165233.770085-1-contact@emersion.fr>
 <20261203165233.770085-2-contact@emersion.fr>
 <CA++eeRPw7VvMacZe5bav-C8_u4nHQU95oH7jf66HChEMc5SM6Q@mail.gmail.com>
Feedback-ID: 1358184:user:proton
X-Pm-Message-ID: 3adec07963f45cab53cc73c47fa53cc813240921
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 3rd, 2026 at 23:20, Gil Dekel <gildekel@google.com> w=
rote:

> Looks good to me.
>=20
> Reviewed-by: Gil Dekel <gildekel@google.com>

Thanks for the review!

> Two minor non-blocking notes in case they come up in CI:
> - .gitignore doesn't currently ignore subprojects/* (with
>   !subprojects/*.wrap), so a fallback clone leaves an untracked
>   subprojects/libdisplay-info/ directory.

Ah right, forgot about that. Fixed in v4!

> - build:tests-fedora-oldest-meson currently tests against meson 0.52.1;
>   until Fedora ships libdisplay-info 0.4.0, falling back to the wrap
>   there will hit libdisplay-info's meson_version >=3D 0.60.0 requirement.

Makes sense, will wait to hear about CI results and see what's up.

Speaking of which, I think CI hasn't been running because i-g-t is
missing from the subject prefix. v4 is a good excuse to resend the
series with the correct prefix.
