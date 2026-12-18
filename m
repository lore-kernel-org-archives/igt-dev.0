Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11E7606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W7+yPbyw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8148A10E997;
	Fri, 18 Dec 2026 20:34:21 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 307BB113A4B
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 20:28:03 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-54492d8a988so90651cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 12:28:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625682; cv=none;
 d=google.com; s=arc-20260327;
 b=GMPLJ679fcASt6gyxS9G8QXXycyBOyGsV3Ef2FEX1h7RqtxRFwpAMDKRZWTzJvJE2T
 OpBwwwtcPNybRrKNaR6CGZJ32DOQ51lbBCKp/FopovJikdgZLkTamiuwxSH72lZVp/JA
 4haS3i3BppC7DQ3knIMItsiyKS/DBVDMP1WfLCK7lqhCcDaeC/spX6+R2NtTSqPFF8+X
 EqwJnWP3BzUR28Rsf2GiH78Rw01Vx0/SeD6EP3PPSJ0SfzJftz3ikVQ5PXNXQVphPTig
 TJQqgsVODMB1MaCXoUwVvj96O5KYERwCpLf3BUmODBGmSbzr4emEtWGHzPCzWXqXY54y
 aFYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=jV4g/ZjZ3FNa2l38AOn6PQoebiSFVbxQie51/BeJ+qg=;
 fh=74lGt/LlDtN79UdoaEjUZyJ2RJMZ5p4+HFjxKvJrZzA=;
 b=Nfq0GS/EjfS31EkffaIs32jsc1YMuo6TU2szz3emFTxyLt3QnYonpeRD/aoOqV9X5B
 yMZaBVLdHq0z5N3hCpUfqbGEN4zluKErVqX1kvndc4losGKp4AW4WqEhgZ09KI2sDqe9
 jSSZ5R5n7md89adW9BoekUlU6NuQE6HLXNJ2Q7uMOpDaPsb2laqT6I7QNV5KQadLbjWO
 WJVHIajAbR8ziWcMS7q+z2oULnamHyWcWHvZtYIK3dTi0reBkwI77j8mBFFUQK6CjrKz
 YajTGtkyykV+mB9oZ8B8J/hvz9kbGF5k6ZnVQ4m7nXDht7nP6L4S2rE9pLG9R9vgOOjH
 eUEA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797625682; x=1798230482;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jV4g/ZjZ3FNa2l38AOn6PQoebiSFVbxQie51/BeJ+qg=;
 b=W7+yPbyw2ltWnBAmiURgFY65+G1c25EJXDnjXnG/vV90jljEc2EaKNso1hy1tLyOk0
 hn8+VNt7+qZ04Oz0fW7AleakeQGcNhMKRYOfB5Bz6VRgDKZCwZW6LG59RfMzlKt7Bwci
 4uNjM1Aur8Dj05x/wszAE9AXQ7P1fYt2+5f6d0hHnSAusf36IXy1HENKIIh5thb1J3P2
 +dMB85Ev8SPmopieeoNG/TlE88ou6rdUasEW+ddmQc8m2AzeSRB048EGv5tmfgh+iRPr
 gfLQNN43LvNdZRiDlV5vgYdjMl2wv77PTo+FrQOtIOYBK3yFcoUc+IevBJYJKVtHr5i5
 WXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625682; x=1798230482;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jV4g/ZjZ3FNa2l38AOn6PQoebiSFVbxQie51/BeJ+qg=;
 b=JoF5nrzOPE971iM+xTYvT0d1UjTucHeAkY9rkg4jQ5YSAFGBpYBQpK1djhRv0aOXme
 MfjlGbUk+zVMmbq4fkssbWFttLfHbdhC7Sh8TYFq+eKzA3HsSR47xMpT6CK0rtyAgGCU
 y4jOvw4IamsUxsjVVzCNfd+5hSKsiQsYbk319MwYKFXJMZSpENgNZZhJ+Mp+XXl/MpHe
 uJsTbNltnnVM3w1YVQE+TA+6jgETCDEVBGlbrKKjsNqcSFUIDUDq3cYOKvypGeubLC71
 KFz00IFuyIwTMq+QTFuzFk1kCuZVplpVPsJveuwOJfybVPwX6yMK4dCBJOnDz1/TYit6
 RcSQ==
X-Gm-Message-State: AB4q+uFFeynyH6O2Jh7c+9kV9Gxn5OpwtoSkiXYU87XwLnhdl6zCziEp
 L/7dPIp9CM1ygEk2WVIE/VqfzINaYcELKK+kq4QYWa41G279znYnAHh52FQJtF6bUI4vMkCl0TL
 BZrtzMwQ63s5+E7+V6bn/iXs8p14lKJzxk0rxmcSr
X-Gm-Gg: AZFdTZcBsnpQ8zCf0VlYMUc9eoHFhYndsmVdpJpiKWg0IenG8/x3MoPIyhtVbXNAAVR
 BXo3VTa2QJJWTQvxA5xuflJ80bXDNfNsL3JsIxs60036iJ4KrGVpidk+shcW/7e/97LwpsFOXV7
 jyxq9KlU+P8Y0C6gWcgQoYMwTf/D8rXJmbOA+XF/9lF566Sxlmnbg0he7TFDGS5gozTDqOrITdY
 MF/A9OvhMNDWJc6pfAZFqkEJzcyLpUtG/JSRHn2M0SDVSkPEEMY1CxAx750MMmGK+R2Dl17LbJt
 yrI1cuAjO3MhQmK5qvkrIrAiWDnzl+uiNC+hPcs1BKXu2xfuB1peflrgRTXyg0Jtpg8FUvo63Kd
 fR8ODR7q8VEVAQS5z3/eUdUvEmkwalCzh+m8ZWxdaBdLNGyuCoKgRY/nuupfFeHBF0JfhXkM7KZ
 9uZccVg74QXIi19RVVX/WLpHzooFEi/JkhAWJkHA2+Dtg=
X-Received: by 2002:a05:622a:5590:b0:560:66e1:5366 with SMTP id
 d75a77b69052e-56068394a72mr1451271cf.30.1797625681658; Fri, 18 Dec 2026
 12:28:01 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 22:28:00 +0200
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:15:03 +0200
In-Reply-To: <20261218182024.3622464-3-markyacoub@google.com>
References: <20261218182024.3622464-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Fri, 18 Dec 2026 22:28:00 +0200
X-Gm-Features: Aa3M54qjBKqEnWQQxC9hoFCGUfvjels1XrB0BFRkjn8A5MWQpCmjS0ZD9td90E0
Message-ID: <CAF60Ptw2XjbiRM5P8wpxUO8GJV7ZHtpqPNSRUEwAfAMTZrYy3g@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/3] tests/unigraf/unigraf_lt: Require Unigraf
 device before display init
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
> Call unigraf_require_device() before igt_display_require() to match
> unigraf_connectivity.c, skip early when no Unigraf device is present,
> and avoid depending on the HAVE_UNIGRAF side effect.

Confirmed that unigraf_open_device() returns early when unigraf_device
is already open, so the HAVE_UNIGRAF call inside igt_display_require()
stays a no-op, and if unigraf_require_device() skips in this fixture
then __igt_fixture() skips the teardown igt_display_fini(&display) as
well.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
