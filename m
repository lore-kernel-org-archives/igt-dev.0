Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1F660A2602
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 21:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MY1vx/Kn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7063310EF00;
	Wed, 16 Dec 2026 21:16:45 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0832A10EE4A
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 21:15:04 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-56020306a65so68591cf.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 13:15:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455703; cv=none;
 d=google.com; s=arc-20260327;
 b=ZlNZ1DP9hNVxT1IrEb+RjgDDQSFkmHQDLX1bd8+CskicMWWX7VHGVOVW3fT1FiTl6j
 7zeDQthp0prkaV588KzLm9SD7NGsT+rOBrl2LeS4OzL6PrDuimrHEuUtaht2b1uWYqPe
 aI1PP31sOC47ZYLrPUFDKBOjw9grKMtlWbtE2No7CEJ+nk8dsc1kpuEqG5rqMp/jhf8J
 IZiYf1DW37BlhjU8aybPb0v12wN3TDfx7VLpc7pPncPC6cmvfQCZcaXSFKsVa4mg8Nq/
 WYl0IofdBqUOJO9lxXak4ruLocn0GAay34ixiiZtoGbWS8rD7LJKdf0gO1xSL5BwHYgb
 Cicg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=15dgBkpB7W63FI/VACxhu77VzESxnv1fhgUDWVgSkAk=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=Rjk7nfZOFfYd5/rTvLfJ1DOGnKTPY1wdOOXin3fyOFsia8sJaZlvNZgL35T0ijsJQR
 tRI6VVxCAE8/1aZmwN/Me1oEBb9jQsbbo5Ft1V+8lfRnx1OaK17BOvM7SSL21jzcGEYx
 oZXShl0h2/IkWtrxacc/0T4ZTdyNTiS+sI6ac09lzvMuFd8TZH/PEItjYDg/e18gO/sD
 sbWy81XuKNmEs4CRwgGoOYZ7Qo28PvIr77FqSJlKu+9+ZvnNO6FlqHT2GPMB+hEIH8xG
 xl+q4UiVspDKcOFN2E4H2vrNLikKTAazeqVU7tnX57UxVC2XzKZ0hFtpmzBGLtFjdojI
 Q4hQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797455703; x=1798060503;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=15dgBkpB7W63FI/VACxhu77VzESxnv1fhgUDWVgSkAk=;
 b=MY1vx/Kn442dSD1wuwktzUDP+fA6/zus3kMSDqvxT+urtRiJsNWG1Shwj9XRtye/1m
 Rhf2p3lRA93ei2fML85EvwvA+QfeZ76v+Dx4KlZNyP9hCBTRKJBI+lgBFlPFDLRaKuJr
 FlTxEcli3v9iB5BULi7YUYiOEC64l68FNiz0FIRSZ+9WpGvCvoCzDj0KjVVaexPLcODn
 gsjK+N+x0iJpWTx5s6cOt2Z3UcYfb0hRyaE10fZiYUCYjmSR3Cd/xsbx85Rlw3F+i7ga
 e56L6se6jVc41JzR9as2f1vyeBLFBTjwdaAqNy7XL/9P+fUp9gLEapwCNzTd7Y/D+ybb
 nPdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797455703; x=1798060503;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=15dgBkpB7W63FI/VACxhu77VzESxnv1fhgUDWVgSkAk=;
 b=xjBTMYnVem/SvGPFSVKROntK3iiEeKLBsg6wCkieUiXLFANUNNVv18+k/4/PGKZR2n
 tdeUHVpXgW+gTwPrjvZNrfJeFEsU4j0giIoy3dfv0ajJXgrcR2yDbJTEJSxXmHlCJlb9
 fWqkaJrZKX4uN1bDm9HihLBMGffnCEtKuouhcR2yoKxqnwPLA+GoJWbzKOf7vxVY26UL
 vPoGeqLTx08seQUQdt1FGqMRDQvgRdM2gykPZAajiQUzYrus9JDIVBCHD4VYi5o7DoZJ
 VkrxIEsdUz7c/5zBj9cx8dGaZmyiuh+akadRS1TFRykEETWGwuE7mmMIzEeJA793kVnG
 A3vg==
X-Gm-Message-State: AB4q+uF5pXr2/EUGfudc3Y9MjoA8VW2UNtIexAu/nITNKpLZgDViL5Bf
 Cxv2xAHQasz2RkvcbdzlQ6MNiMbZc/fiRQnftpY13D8Fn4kqFd7dmo3OaBtXbDbRh9IQ9LEbnRN
 GBRYuI5ABTKagjXYdFPqztEZh8HodY2B0CACSTbIXqbknxp3bADsHKUBP
X-Gm-Gg: AZFdTZeEXpGo6Of+ZxBrH/COMCzQfUvn/mhn2eV9CLWVqSx3VsBC6A77sKrx0Tq71cN
 nXczCUtJrdMz6OKuLKBX6DAdynPrDrgsObmA3DQIU5Y59WuUjoUHvRdAtAGc05ZvGrY4PaKreqi
 pZdL73p3rD/zMe9quxwXK9czmDS77xHIhkrUcdMOkv1A7Z3arC0Zg0/YZE34xjLIEqdlo0mUth8
 QahtN/PzkurDjYWQWC6r4ZBcG8u7satyCCUF/0p7JIrv+HMFietc9IoNnP+2SRFPcE7pppkaKj7
 XdkAJgQdGVxDiDbgQfCbFxz6wH7IZDGQIQfvAuP1OVvsDckGkaZlPfEmATHiU40KwJUPCt8C1sp
 KPnHgLHzfuy0ADqu6aNCL5M4aTLmv9iHap6T2CqHmjNIY/FuCRTa14MQcAt/Pu0mDb9KEwLBK0L
 y3mP5+l9NXD3oLSE1Ig5zIRQ5rV1eeEEJ2f+zuKPlmFg==
X-Received: by 2002:a05:622a:a9d4:10b0:560:217c:2a2b with SMTP id
 d75a77b69052e-5604a1e5a55mr4032641cf.10.1797455702438; Wed, 16 Dec 2026
 13:15:02 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:14:59 -0600
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 19:04:28 +0000
In-Reply-To: <20261216170317.1365325-3-markyacoub@google.com>
References: <20261216170317.1365325-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Wed, 16 Dec 2026 15:14:59 -0600
X-Gm-Features: Aa3M54o1Ln1PPCkNz82h0pIpv4OxqLtJquQaJDfPG8Dm45SIjXYIK6qLIhhmCoc
Message-ID: <CAF60PtwDc3=1MBk2yej7V1VHkkrb2ZDRBYUNziVfMJ0hpz55QA@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/2] tests/kms_pm_backlight: Move from tests/intel
 to tests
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

>  tests/{intel => }/kms_pm_backlight.c | 0
>  tests/meson.build                    | 2 +-

Verified tests/meson.build alphabetical placement in test_progs and
checked kms_test_config.json and CI testlists/blocklists.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
