Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7003606A32D
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 05:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NB+Gn3i1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60A2A10E599;
	Sat, 19 Dec 2026 05:15:20 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DF6710E3FE
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 05:12:26 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f26dd2165so858798385a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 21:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797657145; x=1798261945;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xLucr7zK5S9r3loiizpA5rWxQ0COf2T7v0WenSQPYnA=;
 b=NB+Gn3i10k2qAjOemEpus/L2GgxnCZg8PbyILAbhVJVdvBPfkSBlQ5KNBaQfZuwZ4K
 8Nk8THb/xP4Z9+bUYhrIEkVD8nwREl56lWZjMTaJmLE7Q2V8fLzxZBowyMqSAcRc6NMS
 7c+36rgBieJFY7J8Zs+EEiSsBFOhU0+IkQ3L56b1j7nKlusDEQqIWq69BGH3WVLwlWiB
 ZtOHoFj96oNCQ13TfZY4P/+y6cSFjwghRDCehdlGmpW0m3hdO69DgNdqzQ3043Tf5iXP
 uThho9iPU9eu914uNVXlWGpuxvc76ZOuBM4NN6gHZXSdp5HCDvhvriEN2e32hQinDtCe
 bKFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797657145; x=1798261945;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xLucr7zK5S9r3loiizpA5rWxQ0COf2T7v0WenSQPYnA=;
 b=C7Mw1OvQt9KCJtGUxvNjk8hp/Dflk2oeyU31VaLs3wiZP3RF+v1c9fgSidZFYeKqcj
 0Kl68xTlCeHe5imMjqp4CJzpZYf/odSwI04o2l2lAZbdVlk9uI4g18x+y74uuXqRixjo
 HDeEBz3rlfaMJH+uLSGv01Pt/S9t9XBMHcQXwFkv7rAmef1yA8KO3lEi34wodqhb6nj5
 n3+ifOb6L22CKbX5oxL6gIBxLnl7AHGMEux7aI3x8db7jjqM72azKuWXMbCt1UFizWDo
 Hi0x/J7TarKWEdD1STFV3lx47RIC9TZV0kgtm0BxfJbBwgzkTjV76DmxzCdDpKp49Zfc
 4Klg==
X-Gm-Message-State: AB4q+uEvdFmtu1cbESYrZYASNqlKEWg7hstfH8Q03YFRjxpmevMKr3Zs
 do8ipQmetx3hdoMIJA7Z3lbuJWPSlzVp0opT/L6Zv/1TWeWh151sxGaJrdjI3WapVprc9Fh/mOR
 lcpPq0oUGOY+OhF70wUByN0b5R8sRatgJGYGf3lUvBllDfYlhwrTjFmd0ZaBbJKLyZaiZeAXzwU
 wbUn/dzLuu2VsIcRtSNzFDdn53k5Pa40MW155JKIsLexewhe3d8YRweWwhV+atb4wwae0=
X-Received: from qkkf3.prod.google.com ([2002:a05:620a:15a3:b0:94b:302:f222])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:450f:b0:94c:b660:d28f with SMTP id
 af79cd13be357-9520abf3da4mr68260685a.18.1797657144968; 
 Fri, 18 Dec 2026 21:12:24 -0800 (PST)
Date: Sat, 19 Dec 2026 00:12:24 -0500
In-Reply-To: <20261217143523.2607764-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217143523.2607764-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219051224.3733124-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 0/3] tests/kms_vrr: Fix devid check and enable
 seamless/fastset subtests on all drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xe.CI.FULL caught a real regression from patch 2 ("Don't request a flip
event on setup commits"): dropping DRM_MODE_PAGE_FLIP_EVENT from the
HIGH_RR_MODE setup commit removed the 1-frame event offset that
flip_and_measure() relies on for fixed-RR modes, locking
seamless-rr-switch-virtual-top-down to 60 Hz (half rate) on shard-ptl
and shard-lnl.

I sent a standalone v2 without patch 2, addressing Brett's two nits on
patch 3 (checking vrefresh != HIGH_RR_MODE.vrefresh before marking
tested = true and wrapping the two igt_describe() lines under 100
columns), keeping Brett's Reviewed-by on both remaining patches, and
adding scoped tests/kms_vrr.c maintainer CCs:

https://lore.kernel.org/igt-dev/20261219051159.3731424-1-markyacoub@google.com/

This v1 series (PW 182024) is superseded and can be dropped.
