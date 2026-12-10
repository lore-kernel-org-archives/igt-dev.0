Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E70606A693
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTSvwNH6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 268F610E227;
	Thu, 10 Dec 2026 10:15:40 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBEEB10E262
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 10:14:31 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38747f42472so3122410eec.0
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 02:14:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796897671; cv=none;
 d=google.com; s=arc-20260327;
 b=RWymJqK32y4M3CkhNDvz2YNSgJlFFND/HKUKvuhWY9dRzTy7Yu/M9oI8XAmD8cpLzn
 SbwJbubZIhUhIF8q8NffejCNWqTiZ4ahRBtya2EEEMIcbV1yVql9yFSsjZeuq8dQaxne
 BKSXxnYlXhw1mMVUpPrAq8pmuNzIuvsMXVq9O9I8Q9UU7cg2uVQVP8ItnhGTcNjfrCuU
 SPpFUz9Sy+FxEd2x5RN18+qev0+24QZh/zcq34zp2JPRvxdmcHSyijQ4OnRnRCu/G/KC
 KetsWof36cGd+74HF3z99epqQUg+tgpn2OR1gywpwC+AshdOrNzgzqDCRpYsLka6Gra9
 JQqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=T+51oTcrJW/EU+sEcJ2Q9x0biwUJMlfK3jB5tiqKYdo=;
 fh=SRrbUYtGMETyIukVE9SvsymyNSRTvWv4bQ7z+257/g4=;
 b=A4VNOC/g21odb0IKnC5ZS3x3KDpHIn7LoUoWwuEuROcUvdYW2aNvDvX7Rp5aFaIWgi
 ha+0gIwTq0JXVCdoJVPHnWlWVDmyaPjoOaeII6FrAj3pzw2oEOPmVHGwWV1/971PTke0
 Ka7gnO6UB4Hh+ujl2DRGAmWi6pUu0eoF5v7Kx/BuWl20eczigjnejcrR4Kwx3c+DUNQs
 Zu/cM2qImk7vQwvtozoJJJ0UCIaJZV5stDC4PZMTj/45lLL0KtQ8RplUPs61Uiq/ANLZ
 PlUcvbRKoHjSiel21cv91a/Hxy45vgzpT4AMg2BtQasqqic4cG45cKBKO7TVwSzzDLtS
 t52Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796897671; x=1797502471; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=T+51oTcrJW/EU+sEcJ2Q9x0biwUJMlfK3jB5tiqKYdo=;
 b=pTSvwNH6qrczN0r7sJhQ1vN7aWQ8oFDG1oeZPtlInCoAz1fisLoJGExIbRCUHYyGbu
 5gpS9YImKJnbIG+uSvFLwU2kJ0TMiscXdpu015KTTFtsBhY9grX3CzPtQkFPjQkW4C/e
 LJg9dU8QnvI6a4zpfDNHjwMKnmwI7FzQsYYqeWLuS8Cbo3W/ENzpJLEkNbC1OkF1I+Cu
 NyITfcH+Wn6w+3LG2nOp5b+SqkUJffe3Wd74PK7Pn2dOGUpYoMu7Al8DBpMzFPxlP64u
 dXpjuFXScD20jTK6IR9PmI+ubpI5984UQvlZnFes4o8RoIt3yo37svd/Wj5/jQpEBPWL
 A68A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897671; x=1797502471;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T+51oTcrJW/EU+sEcJ2Q9x0biwUJMlfK3jB5tiqKYdo=;
 b=E/FB/O/agkUvZxM9lv7THW09qlevXS0nfTfHb+Xn0B/BJ9BHDO+qBxJtqvHqEORI3n
 exp5pZ4Hb6VmoEmLuo460OGAgy4iYF3bm0Lv50WaiX13yW9219fNkVTpbnGNJLfDvdZO
 OxJSxNxyCt9poxl2T3QgoZR0Mo84tCxE0+we88M+Ag+HkyyBWzOl4U/spnv69s2Rt6C+
 PpdXLEjsAF1+UOd+TljjdjDNjVxi1a22hcAC9BMT61ZAUl7J2w7jNJhGsCjbR1BAXGWs
 Pl6iJ7WUl2iIYBC40gaYZf6isVhFTAy3MPPgcv0MCJvluHT74MCtUcwFuMj9vLfTiIwv
 hPCg==
X-Gm-Message-State: APuU4Z9nDlVEwhG0gh4JfF6thTTFqC8mXL4R4F6OQ+Hu8W50tNpSGgch
 XNqoUCOVdMiJgpNxtCLBTZcn+hG0vF5DSt+o4oT/vHxlKBUUrYsqRdq70+bg06IYRvaJ3zxuWHI
 JxcnyZtkJwjd2ntLvW3EPJJtnLWrjIw0=
X-Gm-Gg: AZFdTZc3uAyxA5+FNfoQpBRZmrDpAJTWmkuzr7k7l1i4DIpfjbCN00QVDxbv71qGowl
 /l8dZhuiI5jg98b20U2b17tK6fqvnXaDWo+OE7zWe7Jr3V7P6GCGL/zOuOCJ9lebchy/dhtPbat
 vmOwG1ydrDPAESb3MPonwNKA80WHzchwxOwV62PaUKgggd34vzvq2zdKI5VLW/NwUiT5ESuqzwT
 97CpuOjOzo1ctddh09c4q8JgI/d46ibaVXwOtZjTFyXkaPvsUJEceDDPj2LXtYp8tSUy+YdinRD
 Pmai1YGsHj/L1bnrjK6hGqVjse2WrQfiYTXvhoAA5M17KJuGV/FQNr2iZLTqHzxI6irVkOWsR6+
 xxb7Xj4dVG2pjBbVIrknazsqdZNb67HqmJw==
X-Received: by 2002:a05:7300:d10f:b0:386:9ffb:33b4 with SMTP id
 5a478bee46e88-389bc39c3d3mr5319215eec.33.1796897671176; Thu, 10 Dec 2026
 02:14:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209102604.1931-1-lmamrikishvili01@gmail.com>
 <20261210015155.icosaiqfpbxp7hin@pawelsik-desk>
In-Reply-To: <20261210015155.icosaiqfpbxp7hin@pawelsik-desk>
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Date: Thu, 10 Dec 2026 11:14:18 +0100
X-Gm-Features: Aa3M54r7-urFBAP2LhKoCyB474xBvtChYdnaCpHIedjoy8npzG9YvAx9YWlQdb4
Message-ID: <CAL9e_Dgj-QwT9GmqCJhe8G2mDOmRG8sfF-P9kNLx7=Yb6qb8gg@mail.gmail.com>
Subject: Re: [PATCH i-g-t] lib/igt_amd: Convert doc comments to gtk-doc format
To: Pawel Sikora <pawel.sikora@linux.intel.com>
Cc: igt-dev@lists.freedesktop.org, Pawel Sikora <pawel.sikora@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 2:58=E2=80=AFAM Pawel Sikora
<pawel.sikora@linux.intel.com> wrote:
>
> I would rather see it as a series of patches to fix all the warnings at o=
nce, could you do that?

Hi Pawel,

Thanks for the ack and the pointer to the cdoc series. Yes, I'll send
the fixes as one series, with this patch as the first one.

Best Regards,
Luka
