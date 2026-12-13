Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942E0606A31D
	for <igt-dev@archiver.kernel.org>; Sun, 13 Dec 2026 07:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yl1OhRhG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AF5E10E32C;
	Sun, 13 Dec 2026 07:01:32 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA54810E32C
 for <igt-dev@lists.freedesktop.org>; Sun, 13 Dec 2026 07:00:25 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso5873872eec.0
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 23:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797145225; cv=none;
 d=google.com; s=arc-20260327;
 b=ctBDzyUAXN1umeLQhe2SAcPBUNiyfS5F+rHmegobzPcrAyCAcJz7m/+OiPjjJJdauy
 ZtTC6M9XNHrkiBirqP/oP19oUvvt3/9bYyEcxQQeLOyODQvzQXPKoC9D9X3I2IK16e3q
 ctPuWKeRt6lam+pyoLg2O797WiS+yiNJ0t13DUZ2ki1Z+YzluqgZCYF97fUD0Xu39cLg
 CQAiouMYvT9CbIrBG1URbUoxg0hhI7CHwUqVe0nDkat8mMEh35VKQCjzFpgL8iCTJ3A8
 GhB/lONsF1MrulZ4s6QG0b0GuOaYa/litru6anlbNPWHTA1dt90hefoquiPaBH6Y3CmF
 QS0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=DgCKS24K5hI2gYtjfRMf0EWZ4wqNcUOzOIuEtCHeVF4=;
 fh=YiHWXBFP+VIqVHEIFkC57rwQCmABsoA8j3HHoIbBaz8=;
 b=qM5UtOCfvN9ZaSWgi9N6r4ptN0qGlaON4SqLRefRmwVJn2sbbjiQlhQifzjXO2V6f3
 kyKGzLK63YHVZHiPB7SIe5FCTjgASkY7VCQNX4tttKCy6sV7+X0unm+0xiFbxXdynh+6
 x33tghazNLGUvDYntHIPiRn0/vsBzsRjw1EF9zOIORThczp6zgxJB2xc6yGB7ApcEXIf
 JtveXfwmyqdpsLuwLgQmjeS+H509p0fuBai9KIJwTh+fXBp3VJ+gZ8v7cq5mbAgSRWyH
 p7AIxxyQnPz/aIGmx/1IDbI2TjyQnsGL6Qr0xH0wB6aBZBuSU2Ttg1U/rMxd4B/hKURI
 WRlg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797145225; x=1797750025; darn=lists.freedesktop.org;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DgCKS24K5hI2gYtjfRMf0EWZ4wqNcUOzOIuEtCHeVF4=;
 b=yl1OhRhGHdIAR9CLTr38MRh5Bcqzz3qLEi4qMmgjExHf6heZnljJiw5JYKKIvx9kHT
 ZqQwZwcrXet76YwQAjktETiVhaSmWK9nmu5FH1xaLLNJnU9iYR5L7Ivtwc9lDsG29H/F
 Ue1Z7Dxjsiira39sCUMZKL1taPhrBY1LvJO0WaayWmWgHJJE9JcOgsxGAHyKg070dxPM
 bPPnBNwxY3wLiC5itdY3pyaiSyb8NU8LJEJEhOp+A+XYTfObzDBY46Z168KJh6nFGGaV
 3GHEPZ2fQOJmX+YXPujaHtnckPQdCm2Am42CmuTofI6RWb72EG0j29O6rxavDXE5oITf
 VloQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797145225; x=1797750025;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DgCKS24K5hI2gYtjfRMf0EWZ4wqNcUOzOIuEtCHeVF4=;
 b=vfvgTDK2pm0te3L1U3O3DFiAL/RhhPgWFFQaNvZbLWSso77gODBJborCaKkioGrO18
 XasJXiDE3UxvnEmHxJlryQQtR3D4sf/j3Vms3C6kBrqHjHb5M5hrWoeMM7HGDsirouK7
 AGG58xFRkItaOtbJhpCWzaCjl6cWgGJ/RHpWADBKBB4duukmHSK2nc/fMySK51abQ8Ic
 qnDSJ5tvenMVMZ61GoJZgk2Tr370IqTeb1gadmNsPmk0B9+KvWFskVBhU3dLJ2aZ6FOV
 ZJv5vDOcIfighzSQYVhyy7MTWCJ+8lV1UTlWjMLxgEU2yHSrpC6W9T38d3av87PZlzH+
 Nlsw==
X-Forwarded-Encrypted: i=1;
 AL+hErHQG1RgAAW9XJFst5RH4YhQyAAaPgzIqDVejrnjx9XqTNLyAOi3Wd0b3FXM6MZE9Ukf+ME4qSmK@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEiJoD8luOv/dZDC9pqHdMuPt7IMEUodL84QvwfAfSasU2TNwfd
 FanWjhPl5rq1K8dJYRyqZQO1L4zSma7ofMD+Luf0w1fOrAYdThQrJ8p9rBmBchmaTaLnOQL0mmf
 T4D/CNRKlHhgm/JIliF9ZFjoGLc7M97U=
X-Gm-Gg: AZFdTZdBjFDDaKpR6lJt1TdX3chXF8/yhImF7c2S2BBViuVLByDgmtz2H8V3wRxjhq1
 j/t0RF/P/se9c9cIbb95o9sGeikaPWTBBwAJ+lc6hQmp3MQ8I7K5HnDuKBmlrTq1iA+UBqULP/w
 MlqxqD/MQF3onYUTcwbEwIFKWyZGMPZsAV4pmYbG2aSxveLcJ1y8sKPbpuHGmmobEqAMQbmByNX
 wNO/ngtIXn98bn9VjpzMEUsR/xcC0PSBPJMNndCZWZi4z0n64/IMeVyIqabc6CFKqYb3I6a/iOO
 Q6E53c0Iod/tUqy8KFubceclxoGDqJgBd4PoPUjGeg0DvD/lKVQ4NS8eOMy2PBVK0RmwAyRrTvS
 sattp3KBNubHdwLq60CnxxqL44/Fgkhec+9GVco3wInod9lT6Px68T8rkZaiM
X-Received: by 2002:a05:7301:1689:b0:384:8f9:bbf6 with SMTP id
 5a478bee46e88-389fc98f854mr3442179eec.38.1797145225044; Sat, 12 Dec 2026
 23:00:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209102604.1931-1-lmamrikishvili01@gmail.com>
 <3jnvybypjffj2mmzp2gian6gc3a72w5xlwt3gwzyl35fu4nyde@uawyuwd5dljc>
In-Reply-To: <3jnvybypjffj2mmzp2gian6gc3a72w5xlwt3gwzyl35fu4nyde@uawyuwd5dljc>
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Date: Sun, 13 Dec 2026 08:00:14 +0100
X-Gm-Features: Aa3M54rmCLxLfgfmNHsG4s213-_kbX7ygr1WZUY_WsoeN7Eh5Uivn6HhHXvUYCQ
Message-ID: <CAL9e_DgqPdF4rru7gniZMjdQg0=hjz3MOAdOtnq5FfZDW_MX7Q@mail.gmail.com>
Subject: Re: [PATCH i-g-t] lib/igt_amd: Convert doc comments to gtk-doc format
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>, igt-dev@lists.freedesktop.org,
 Pawel Sikora <pawel.sikora@intel.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kamil,

Thanks for the review, and sorry I missed your mail before sending
the full series, which includes this patch with the same code. I'll
address your comments in v2 of the series.

> Add to cc a few developers contributing to this lib, [...]
> Also consider adding Vitaly to cc.

Sure, I'll add them.

> If there is a gitlab work item for this, please consider to add
> a link to it.

The commit message links to #47, the general issue for doc warnings.
Would that be enough, or should I open a separate item for this?

> Hmm, do amd uses its own markup system? This is a local function
> it should not clobber global doc and yes, imho this should be
> fixed.

Not as far as I can tell, only some amdgpu files use Doxygen-style tags.
For static functions like this one, should I switch them to plain /*
comments?

Best Regards,
Luka
