Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10979606A32F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 21:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nz29FVSC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C00CF10EE4A;
	Wed, 16 Dec 2026 21:15:45 +0000 (UTC)
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com
 [209.85.160.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D438010E9FC
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 21:14:36 +0000 (UTC)
Received: by mail-qt1-f179.google.com with SMTP id
 d75a77b69052e-55df91cf1e0so126111cf.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 13:14:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455676; cv=none;
 d=google.com; s=arc-20260327;
 b=DX17EDfYBxVKsk4AM1WSVpQz5MW+BHG0M+YjC7IwE8VqsfNiHG5PUJn2lU+w8DGbTW
 oBl9CAvh3ZpME533boYurYmUutEnrPHLpLpQGPA/xdA4m2DCyOFYMeT2ySUt6WjFcF8j
 8ObTqtXjTKGdHTlWSjdXKFEi+uXY4CiEefTcEyLnfJaWi56+qzlGbTMdTi2ro+wYCWgd
 TjhKpKjYZGK/X7f/1vo42T3vUtp9nBaRU5lZFHtO0Ym3lhYDleIF5kLaU6Axfp/xwjI+
 55QdMqhnWtm6FFLjBTWr801IJM4dGyOGnl3VGx2BSjaEIwfgicS1U1eX0eRSA1R9/pLs
 DHeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=1mgjv09ssbbdlKPfC/9tzBJtPlITh80vo+DC696HaR0=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=jRs2geNtH4bKzEIUNSampPSDThJfYfegyIFdhCxVFwxhMciueWmCY1FVyW5hR1ccyw
 g8FBjrPwzjfPRsSx+AroN4uw0zjEyOE8iXb6mH69uYUAcV6TA8QB6w53a0Vk8j2JHEcz
 oLNLPLNwYpAPpVRBusxOP3md/uD2ri+0/A+uuUU+/1k16B4KG1o3Xh5wgTers3aNbnPY
 MqsWnu+mGqUOj4tvvlpzEgyl/zpg7dJ64WL1/RXWpmPH78H9BOBQhAtf1vs3lezSk7Sg
 HbsoYeGLcCVuc1G/fWXwFJHnLlTeYkJ2G8zFH0MunP62F8nepPi1GEsdbwIas1hHm0xQ
 1JGA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797455676; x=1798060476;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1mgjv09ssbbdlKPfC/9tzBJtPlITh80vo+DC696HaR0=;
 b=nz29FVSCTCvzieXWQRqOl8MwVGyVca1K3zUOFqsU0RNgWiWSS14mwanuVOP67GZoT5
 MMV7C6ISnpbdGiYyhC00N2SwBli8Lx7j3wU/hBrtF9WIgvYohXFT/9tbx6URY17Dwi2/
 JtC60ASCG4KfwgGxoUdJydlyMutXaEa1/qOZa1B76Gfj91k+1RQPlpcXPJN2SaBdNDwP
 I34XDRtWYHJDSNAyBfDATXEh674pjxFzTWuXlNh07Av2QhI9ZFgCT7IUTElg9GhKgnSr
 fwM/m5gDcJ7mfmbvVAQ6kFwrdn0X3wab06yDyBU9fyfaERnaZLlTyJxIL3XQYuv81IgM
 mPOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797455676; x=1798060476;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1mgjv09ssbbdlKPfC/9tzBJtPlITh80vo+DC696HaR0=;
 b=PY8ZyX7SbSaXY8IQ/eS6Mc+niAfu/zHLHy8m18Qzhd0I+iOPbSKMcOCJVeWddVOU67
 0kOjFRM/zpb4ANJCNiiQoWMC+amXXcRfkNbmMLhgm65rjz2P/SI1R3Eoz1fQ4F+g0tkU
 11FiUIDrgDI8R4frQ2ehrcGIiEygE55B3uDd9tVWxdV1V7Fmj+NuI+vYl+ppvDX5vtR1
 yzdaqReqabYRt37wbZTV8wERnCu5cwy0JmVvNg9IQodY5/ts+BhvP/Bz01Jc8J6k5gUs
 g5gcze3Rr1YLjAkun5I3ZhVfhiEI/mX2oUFKzRH0U7ol3cA1E1zAHTY5BTX0QgNwM3ky
 du2g==
X-Gm-Message-State: AB4q+uGWrJUPUyTz2socoYnk/zsAURmPx9Ah5FETWppdOP8SB6tOZUIR
 DxSWhlPge+b9ovxPcSpX6tBlid2cnCfIphtLe3D0cCFtWQlzYGm2TZkh1Yxt9T0yi4RyTJ69tJm
 lNmfss43XUWs7ebQ7pRSAhV5hKCGG3YZLgJ2upS1466TPfAsN33XC+69Y
X-Gm-Gg: AZFdTZfmVBljdLgEWfeBdNAX8M/p/oFcsDQU0g/0jScjM1xt1CKRt8pIIP6b9Mp07xy
 K3Jzh0YlkkHHQXNUhOBbLQuj9IZonWT5EhswFjmAIMLL98Qm74CZ+etuxky5U50gP1IksBrEDrA
 OsvRnqrZC302qU0p/zWCKQ55V87O2eSF4v7xdC9OFEFIQ0awePbHiO/0xN8OVREiIogQ88/vsIl
 2+8zEVws6NvTmPmWyp0gz5Y7iY4bSlakkG8ax35JiBlfm09/EipTPvQ+ektFqBPA6JDurt0hLK/
 Hym/riyiQPuj6fYqtvwt10Xgg6CFQ/S8Hu2UF2oV+OWqLRJj/fCL7TzZpnuKQ8m2tn8q7v/k5Zd
 7m9rz6EMYqwWxwwu8O3BJG681kLrwwPpHpdMmwH9IzASEnq1IEudxRHJJ6XAGopOhOVTUfknWhw
 lmJSIwt/U0bgUEj2IvYuzxldkx7KLi4H67g/uiQNH+Ew==
X-Received: by 2002:ac8:6f1a:0:b0:536:78de:775f with SMTP id
 d75a77b69052e-5604aecf5bdmr2207471cf.15.1797455675275; Wed, 16 Dec 2026
 13:14:35 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:14:34 -0600
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 21:14:33 +0000
From: Brett Brotherton <bbrotherton@google.com>
In-Reply-To: <20261216170317.1365325-2-markyacoub@google.com>
References: <20261216170317.1365325-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:14:34 -0600
X-Gm-Features: Aa3M54q_2msXFbbwpihWoxWnBP-pWMFu8poAE9sU92awknUUeojRzAEE5s6dzJM
Message-ID: <CAF60PtyH2PRgtFOSL-f9UYHark2GhpWbTOn4Y2JWhvWTk=NURA@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/2] tests/intel/kms_pm_backlight: Make sysfs
 backlight discovery generic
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

> +	if (match[0])
> +		return backlight_init_context(context, match, output);
> +
> +	if (raw_count == 1)
> +		return backlight_init_context(context, raw_match, output);
> +
> +	if (raw_count == 0 && any_count == 1)
> +		return backlight_init_context(context, any_match, output);

Making contexts static (so cleanup_fbs() sees zero-initialized fb_ids
when a subtest skips), clamping the fade step to max(1, ...), counting
internal panels before --connector filtering, and restoring brightness
from an exit handler all look solid. Also verified igt_sysfs_get()
strips trailing newlines so strcmp(type, "raw") matches sysfs output.

Optional follow-up nit (pre-existing): test_setup() passes
igt_display_t by value and leaves its local struct igt_fb fb unremoved
in test_cleanup().

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
