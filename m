Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A8D606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IEARfajp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A05610E477;
	Thu, 17 Dec 2026 16:52:14 +0000 (UTC)
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com
 [209.85.160.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C0E711322E
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:46:02 +0000 (UTC)
Received: by mail-qt1-f175.google.com with SMTP id
 d75a77b69052e-560369c1dbbso25961cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:46:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525961; cv=none;
 d=google.com; s=arc-20260327;
 b=KYFgUTBsLEzNspHYg/8jj/KQA1C6whs8tYa6LA/Nv1mmKQfwpmhiTTBHpjzr7sXLG7
 LzjGsq3o/aYnH1aARnRjqmO5+ptzgIQBAgBVVQLarTLdNwNhlBCvgtLfvWJLO5jN/iRP
 n8D6R8ze7RvejREjZwll4ULCuFJoKFIOj7sg672jq5bN6kDN5BNo4rq4yZo8O4MN7JKl
 Y/odocYE/o5yUo4ukOVl8tsHVifQ+DHYIJFJc0fI+F8/4+wG8YTRc/v3I+NAtWl0bg8Q
 wpBDgmRiY+Dxpzviwk81+XUEG4TWfCimhy2e3Xf5IPg4dg3r+ubIKxsZrretq83dKMz5
 pYkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=8h+3PPxBfryd5YDcvnK/2F5dvH3xQxqsvu73iXhGRwk=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=iO4nOU1dHy17uH1Khub+mdHPgFATHxpPC3lrJkAyR/V3TT/akPMZ9AbT4sHlh5I34S
 PGDhQETZITf6dVN7HAkuA6gVKpH8c/tD6AEyOcEcOhxFu8BsfbJwa9n967E4hjWMvw3Z
 goQw3TThTibqnkxxi6MOW7G2zP811qGc0vEYkN/QDYQD0andsgh1JqrdWScNJYvb5yfl
 Az1ryG4zlFDRnrtR9yfwF+MAnFxhBwFpJj4jsKkCi2LLUabH6HJWngaoLKyayor3GVPe
 G9fb1rQtar8/1KE1rDOLmeYorSbVlG37EenO+nNEGScjUpQjoM+hutQeg47X3dmUhXHP
 JPkg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797525961; x=1798130761;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8h+3PPxBfryd5YDcvnK/2F5dvH3xQxqsvu73iXhGRwk=;
 b=IEARfajpJB9v/Ty7iEVLEOwgI84DGNd3tof+aBvo8yL2eU5cbHdngyzn232WbZro1E
 tz9rz2xhQZY6RncwbJlXaWuqbEWR45Gu1K5w9trfTIy2aBCuiYq9+cWh/tABA/7KfQGk
 hLprJ9n4SWP7g3zG6KUK09IsqNpJ9HfDmg14Iazr0MRbeFlHjmLvyrG9f2QdjPQjLWpz
 YS7L6AMiQ63U05FxrhjpblIgtbe0ZSerlyjN63Bthd1+L6B3rZrUnJJxe3YjyvnqzBW2
 mKrfu92AUGbwYxVSaX6TK7s3qSR8d8TtYZk0ynp58t3yOHZSphQMkDj2kFsQKsod15Nm
 qr0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525961; x=1798130761;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8h+3PPxBfryd5YDcvnK/2F5dvH3xQxqsvu73iXhGRwk=;
 b=Vu8xzyD/kTvdz9Z0nqLuoZH5saYSbuFjnqTbCatjrANI4N2SY0J/nlvQ5TSEG9qfxh
 TJpebTH06J2AZrnWH8bESybK9DrfqjtNteRTb7q/y1jnv/y+Gc/lYSkd0l5I2o3HKEoN
 KVB1aBt75wtkwj9XJ0neGyhGbTCg27Capd7RFlY6zqrbay5mEn/jPkW822NC1GuYHezm
 zTBVZycphwdP8+Sw8rKWoTQvri5Hbr094r+YAfKV+N2pZZ/0jRnJTsaKTcRl6pJqhsxK
 lXQEVe0UgaxLtFj1pfITTGY6dUd39+BYorpXDk3lAHarJGqawQC3lHn0R99bA/8Ro6up
 csHw==
X-Gm-Message-State: AB4q+uFZv1sFtrcSDbpLZQhVv55DcziuzK+06AvcZ0UcNuh6B21iNTdT
 ltB317WPanjsCbuDsDQLt+xrz9udxTmm1wevQuDKs019NgxAoRrrlEm0ra3h65wPy63uHsYd21E
 zr1PUinDxnIKSpd3RJxNxYB9e/Vu4YPqTSFNYsCVmybUGpoie4iRSKaIp
X-Gm-Gg: AZFdTZcSRMhK26T/N6AV5gj9Jnwq1fAQXppGwfG8TF1si88kwy2XJxXwQ3pVQCJgI87
 q5uhouiq79g1MiNObUxRuvVZ04pnZ1SUGUZ5XPreoNIxQK8Gn2OejEP7Okez2nncJi45zSFhYV7
 32ZqJgWrzqlNXC87ze4lbMfaPP2gEagC1pLu92jV8dxCATJmCXbYSMofuAyDofWLmEosFVv4mz8
 /u98oqdui6iyFZJYFe8oh1I20TxAh54ByLpFe8L0ohUwWAzo3bT3nMH2Y5k3myNcLGOKYMyGC9N
 X19T/HBhBm1/xsdY6q3bO92XZ/QS3xUc8FgmuPs6PLrchU+VXs3BhDfEnbVQdify9PPgdNzWYVH
 fi+bSCMjVCN9/I55ZjKBdCzupfXUvkElwn2cy5EcHtYLcEdXyrtSvXLjh85334YKyqAPnWr8rFy
 mo2p4bRGlva7xkTFddLeQ36nRkjH+hg/9ozhwXE0LX+Q==
X-Received: by 2002:a05:622a:a991:20b0:55e:d1ec:4640 with SMTP id
 d75a77b69052e-5605aa5b7d0mr663491cf.2.1797525960627; Thu, 17 Dec 2026
 08:46:00 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:46:00 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:20:01 -0800
In-Reply-To: <20261217143523.2607764-3-markyacoub@google.com>
References: <20261217143523.2607764-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 08:46:00 -0800
X-Gm-Features: Aa3M54q4hRA9n6qlrDZ0NL1m91TX7qIJueFjG35DGyIYvqzdDMidLz3FEb2IM9w
Message-ID: <CAF60Ptwrp371pgdfWSKkXJjLWE23swG1Hsx225wXH3=eS36s8g@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/3] tests/kms_vrr: Don't request a flip event on
 setup commits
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
> -		igt_assert(igt_display_try_commit_atomic(&data->display, DRM_MODE_PAGE_FLIP_EVENT, NULL) == 0);
> +		igt_display_commit_atomic(&data->display, 0, NULL);
> ...
> -	igt_assert(igt_display_try_commit_atomic(&data->display,
> -						 DRM_MODE_PAGE_FLIP_EVENT |
> -						 DRM_MODE_ATOMIC_ALLOW_MODESET,
> -						 NULL) == 0);
> +	igt_display_commit_atomic(&data->display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);

Checked all `DRM_MODE_PAGE_FLIP_EVENT` callers in `tests/kms_vrr.c`;
only `do_flip()` remains, and its callers consume the event
immediately via `get_kernel_event_ns()`.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
