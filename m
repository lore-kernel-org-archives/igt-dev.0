Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DF9606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QLQv+1wt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E39EE10EEDA;
	Fri, 11 Dec 2026 19:33:33 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5410E10EE93
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:24:55 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9210ad74fdeso22415616d6.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017094; x=1797621894;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vz47MMFrSxds8jw6AJWC/1YhB+lRi2cnwx+hB21TqQE=;
 b=QLQv+1wtlrcL52p7OCGqrDhdI65NBSkuhCV01U80htedQSkbQfyVqNqHZjRn/HrQ+m
 emCp4mNf5EZXKFVjN+MMEVoQjgAG1I4/kZ+CdFEIMg7HNaKDtsQDpM0QG2OstV7pGhco
 XyGQHFxjeq3OFrk29PctkEwOmIkm0UnPT82kfMBczor2QkizlLmsQ65iHggTYOwdmH/V
 09Y3Su6yTmjU9J0HE6hmPpBtlUE80JaiCQB4mYLqyD7ADuLb6f1SWCVqIl1mkuC3su4s
 bGIUssuq2k9I+Zm/e2W/b0AGHvGhHGjCEdVC2EeXd2lPdJoTqI/CXQJeNBwBNGLISQw9
 UaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017094; x=1797621894;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vz47MMFrSxds8jw6AJWC/1YhB+lRi2cnwx+hB21TqQE=;
 b=UQAUMNJ05jngNykqtur+sBhRphSz3yWNaFdhhMYdzSm4lpN/RQ2pbnZwy3NE0SBmnk
 PwBtQdcZRpOqSyPPCih9Dh0G0dke9y0mN5R+hx4NJMUNIm3BmwlALnxyepiILIIi5tqx
 CF/XwHFTM9SVTPTJ42JM9cJQZOqQoXwJjw5EDzBtSdVWDsg0RSdS4tOGy/7HLBKDFohG
 0+ouU7d07XcaoLFpZu5IuV4QIX0DcZg/nMJmHSd+2ggr2GDe5ffqFYeCxec57NqkB+2j
 /FrJU8almiZFzE8NlzugVas6+1bXj7aLgmz4QAsVCirhEnyzEJxAkx370wdUP7DYgXxi
 dTkg==
X-Gm-Message-State: AB4q+uHsfTVxEH2QA0ReiiV1k2NgsawQ8k8oL3g3yj69O7IlQpdy0wvQ
 C3Xl7KZgKVo/ch4FxGfdYKPSNVBVLkubAulg+HqPkbO89HSbrZliW0iF5FAV1tnipBmYK6Icvzs
 6CsodxZbWikRKog==
X-Received: from qvbow16.prod.google.com
 ([2002:a05:6214:3f90:b0:921:435a:2fe4])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:76f:b0:91f:808:3ca3 with SMTP id
 6a1803df08f44-923e492d287mr53900426d6.1.1797017094129; 
 Fri, 11 Dec 2026 11:24:54 -0800 (PST)
Date: Fri, 11 Dec 2026 14:24:53 -0500
In-Reply-To: <CAC0gqY7FeeiL8CS-REEzKhLFxJy-nTapWC-=9X4z9A3z-Ua4Dg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210024442.412555-1-gildekel@google.com>
 <20261210024442.412555-3-gildekel@google.com>
 <CAC0gqY7FeeiL8CS-REEzKhLFxJy-nTapWC-=9X4z9A3z-Ua4Dg@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211192453.4043514-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 2/2] lib/tests: add connector filter unit tests
From: Gil Dekel <gildekel@google.com>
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> nit: there's no case for mixed case ("hdmi-*" vs HDMI-A-1, "EDP-*"
> vs eDP-1) or for a backslash escape. Not required, but it would lock
> down the case behavior I mentioned on patch 1.
>
> Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks for the review. I left out asymmetric mixed-case tests so
igt_connector_filter.c does not lock in uwildmat's asymmetric folding if
that is ever changed, as well as backslash escapes since connector names
contain no metacharacters. Your Reviewed-by is carried into v2:
https://lore.kernel.org/igt-dev/20261211192406.4039797-1-gildekel@google.com/

Assisted-by: Gemini, Claude
