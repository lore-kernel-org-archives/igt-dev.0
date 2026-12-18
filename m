Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64EA606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gk1plIkT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6789110E4E1;
	Fri, 18 Dec 2026 20:32:17 +0000 (UTC)
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com
 [209.85.160.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 291F010E534
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 20:28:02 +0000 (UTC)
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-54492d8a988so90631cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 12:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625681; cv=none;
 d=google.com; s=arc-20260327;
 b=XJs9T0+Ss2lim0L0EykicRxw6ZsRQ8oXuMDvcNQew6ZJ8xWlnT7t69Zi/Ebm19l+XB
 0GVvXW5CLZmiKWSv5qrBayEzeZeDCnRsVwd1zcj3v1Tv5HxFHrWf3CnWykLOqwbd33qC
 0tolmQvRjqpxj+4Jvs4Lev1ODHVSCXzY1v86Gpmhthu/e3T/0dMz3paY12kJcERopjfZ
 lcie4i8PXQ+qH03+xGzEaQ7ilQmpH4JZP5mRtfbOJS9bzWJ0/tBPyPS1Uu6UkFo5lxoQ
 CVoOdH3torQipP/+a6yV8iT2KmZc9/nj3k6VjUBTIL64tMVJ1iMiFFQAuWlRUuMeoRmm
 4kMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=BcMMhTXXBWbP4S7cfXPf+VWY1ExbY532L/CuxZFOsWU=;
 fh=74lGt/LlDtN79UdoaEjUZyJ2RJMZ5p4+HFjxKvJrZzA=;
 b=KLViM58clGYq/nStgW9tgUMsJlrc/GNELAsmAcpBGR2FrbeVpuDao2G/FdAU5PlglG
 7WqqDWGKjD3MZELSLqrbOCWn4wn9MeQSXAHpLN66qM+CTDIAyEfbm+zaJ0JG4+zGhhoJ
 kwCB/S42s00F06nSOb/LtHiqRG+G57dfUd9X9DvTvKJ1vr9jYycHHA0BS061wLoHBHmi
 Kqbi691hDyIek/e5tpVhQD+KE53E+bLBEAd7ZDzDdZSlfbt5C2+1OzryDsyNBds9VyQE
 OEfF5i+mtOTkq0eU75HnuqF1+eTynfxQBigZ5+B+9+b3Dxk/PjKbQRZihw+hG1L1/oZU
 4UcQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797625681; x=1798230481;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BcMMhTXXBWbP4S7cfXPf+VWY1ExbY532L/CuxZFOsWU=;
 b=gk1plIkTEUKRvcjoPKx7Cgq9bYTGAp/uiOl93KiRPfmy45y6Mz2AraZiDfEjDL1XMZ
 5VvbZSPGTZD2hxRL9TEUaXlewkcAEig7XbLH/RQo8nKxjulPYRdL5tHRh0OS9CttWIxx
 uOzSENcCzHkfhlzky+E4aLpz9MQMyzcJA7eYFE8MePFbXwCVmFdLndhKp8Clv4IPaq9l
 KBdI7p4V+j6gadDFoMahk6Uks5vlJnPGheHcXizbxKCjHs8ecP7oMHbimwpjrJ+uBJb0
 vMRX8UWPxruppHW5JoB2vpSzJMNQFaumQzDsW6h22nU6Dii1VB1UEI+ARNQieTfZ5HpN
 4wxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625681; x=1798230481;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BcMMhTXXBWbP4S7cfXPf+VWY1ExbY532L/CuxZFOsWU=;
 b=wFtcn96OkHs4GW+iFNs8yB0x9QWjMNJSg2cuPVrk7qvvQK9MP1HJeEZc4upeieTPAd
 Ev2Cw0wEeXJ9Jyz48WQYodaZlLxhlZij5OtcbvMiIuifBEjselhUUSf7U+XSUSt3NzwI
 KG05c4C7Lhn0TAFWms29Ebg9TniojqhjGd2hBmfHpS1vP/rnoccWUJtanpCYPsDUgTyh
 GGtUdZlpdGkYjyvwNdccZNpeV4FtGNumApFusNmOJaMFKQKwTplHXME9gSejCpEYeO22
 0Im7No0rzNYWeUR1clT/Xi6Lj0rvAHgpILl42DFlaoLr+cKtgUO03kRmK2vsGxMndceZ
 vQiw==
X-Gm-Message-State: AB4q+uEbh+BX9EANXv43bUgN4pji7KySIXrTHfREK2+AL5XRaUuZsTAA
 kXdoYpNxM9kAqyodmphWZ1lX8b8u6a8xo2IiTcc5/VeS4BVnTQsDsc3UeXnFjHEI5jgJI0MoeXf
 DSZtIguRbEUxJG/jlyQ/rDg8Q93eTzR3bl3N0YUif
X-Gm-Gg: AZFdTZcY2KFJhILr+mWdsYkWuCxTTWyfu/Ke7rJEWEzueE3wkOmY20NsBTPk3RAkzA0
 qvUH6lYSt+2V+l2DVo/CT+qVdpSDf49lyLEvy/JudhROnCy5yn9QQgwSyp/OQrk2xNj9SVzxc+N
 SchgZPSmxY9n/9IzkFSWWvZ1MIxGIqSXTBE2Dhtami4I3wwv8baHXbf2mr6IiXj9LGFeXPolzsT
 dOHM1NHslu5coPVekw75Pe/oaxgVM6H5WIByac6PwKmK847IvQwqTXUVP74EzkyQq4UnWp+EMTo
 FXzstYFRtqTvs70jFL5b+M290Q8Fs7o8JHIZwjJl8ZSkRLtMJzt2vqcqNfviLGCjpicMqPbzxJ2
 rm88R/KDJWWlgi8gQp/Bbhm6CdLm03grwbzLBFvgSv6zYSSBD3Yl326Z77R9+sMOZ/TDoAv0Pc+
 1DvWbaSLi6wmHQSs3q8EgDEvTgypQSd9IMRqFB8yENGg==
X-Received: by 2002:a05:622a:4006:b0:560:2907:1a61 with SMTP id
 d75a77b69052e-560683964demr1417041cf.31.1797625680192; Fri, 18 Dec 2026
 12:28:00 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 22:27:59 +0200
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:15:02 +0200
In-Reply-To: <20261218182024.3622464-2-markyacoub@google.com>
References: <20261218182024.3622464-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Fri, 18 Dec 2026 22:27:59 +0200
X-Gm-Features: Aa3M54ol17PqLL5pgLWPurBzYgzwW7mWA_yrKMLs7WQelEG4ihWgFgqsrugZ8SI
Message-ID: <CAF60Ptyw8=rAsdbhWz04_qSp2yHjkOzD0jGDtSL0Z6mvw85_cg@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/3] tests/unigraf/unigraf_lt: Copy probed mode
 before igt_output_set_crtc
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, louis.chauvet@bootlin.com, 
 kory.maincent@bootlin.com, kamil.konieczny@linux.intel.com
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

On Fri, Dec 18, 2026 at 10:20 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> Copy the first mode by value into a local struct and free conn in the
> loop instead of mutating output->config.connector, which
> igt_output_set_crtc() replaces anyway.

Verified against lib/igt_kms.c: igt_output_set_crtc() calls
igt_output_refresh() -> kmstest_free_connector_config(), which
previously freed output->config.connector while mode pointed into
conn->modes[0], and igt_output_override_mode() copies *mode by value
into output->override_mode so passing &mode from the stack is safe.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
