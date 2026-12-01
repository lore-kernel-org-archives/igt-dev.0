Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7264C606A320
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 20:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=la9iP170
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23B5210FCFD;
	Tue,  1 Dec 2026 20:29:12 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9243E10FCC6
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:26 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-150ef97e790so12c88.1
 for <igt-dev@lists.freedesktop.org>; Tue, 01 Dec 2026 12:26:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156786; cv=none;
 d=google.com; s=arc-20260327;
 b=Po5+N2WRPgMhfZFtztG26OifsJtUbfpQD9oLCWX5ngqe8PCnENmqimDAFd2DmjES1i
 xuAJbg1pbOTBEAkFw4o6j7gUYPzad+4CzDnF18FcPEiWyWR0RMpCkWKYjSMqbzaMKr6P
 WYh0elt1NWjfAEOFeIpMX3gfPVAAujDDfjB2cTBftjabEfY098IogkYIy6VpMdA3ourE
 We3cc6YqpSeDbpjte88nVm7SQPZLc9f8SINSqPv/Lp619Xkf7mNTRCX1/uV3E6WJDMZg
 k9AxAR9T8lNAA/EAnU8l/ijvyXY3HvwzWjhx5bdgnE8wVa5tiND49x7MLgwRhWlSLSmz
 ai5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=nVlDbptWdh5SZx9lK2d/Kq3bkbz1dzOSmR/we9kue+Q=;
 fh=ygZ/oxF/seKF1SKcsVS8z1Au/vrJpVfVuzB1Ahtmy7Y=;
 b=PDZw9U6Cs6zPiGHDkfgDnO4HNwthWkIwfqb5x98SRGqF+98YIZCKMAezHG1c3TdxvH
 62KUyanDDvHn1WAm4AmJlKqFKgpBbelVE+ORCyKHNci9RStWhDGTCiT56HHfHzbLYs4g
 jfPHiZz7LC82MJuRcWeycqzrx6ZOzvYQSAZ0BD706H/JyP4VuWkdsLKilCK4jmAGgqvR
 NEXyDGqrAtiTOdOkOeHF8AtQtO/FVa/vl7QjfZITT8AsuaR+wwMy6mn/JwCifvx94n1b
 Wxy5FNJcD4PBxzPAlH/ONFXCvjcERe/C1nVcav2E8WrRxm7gWNV0ulBhFYtDWnrwnte2
 H0PQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796156786; x=1796761586;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nVlDbptWdh5SZx9lK2d/Kq3bkbz1dzOSmR/we9kue+Q=;
 b=la9iP1706w2TXHfP3t2lkV8mnsYWJO88RhmUUdITOyn37FLcMbwl/DQwTG4AZVgeZz
 p5+TOu5Sc8XIdbc+6zjo/bsrSglm1SrdWWnPcBbud/DebIEQoEX2BUzPWl9ZvUJJZXa8
 RpHkcqXSiL9JqmuS6edVUp1AqcLt1ZT0qgLYGalbBUxEZZwuTk43w7ouNamoIfMkRWAB
 r80FeEF+VS9MJ8spzZM3LVaORxzSIQ+GtRKd0PEhZgUAoENFbLHd6DRdbYBNtAPPmriA
 IlG3wBKhz9cGFjPbScEmAK7QFcVwvhg3PDRTlQEpavLOc3zfg/zLNTzqyXwzlX2ZJO3f
 T+tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156786; x=1796761586;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nVlDbptWdh5SZx9lK2d/Kq3bkbz1dzOSmR/we9kue+Q=;
 b=HFT4aV7Z0A9zE+sMD6EgDeElCNHEP+x3z0vvKtNfloj1MRMWNWyqluITe2rOQzipO8
 SgbBAeUU+/LXE/XkTj7BoLlH+f0m1Qbskez6RkUreK6ZPvwc6zTu5ndxV9nDb7Lo9lEq
 DRHwuk/nU8daJU+UV6aQ/wddMaAJHQnO+Qw+WhyeZdDkiJIlKRmCIyhf8FUmDPK0ElFt
 WEJm0KXGWYYJdF6Dvz0U24jCDes2gULimq5jjM7Whd+T183kJAbNi88OpEqrhErNngRp
 oSMavHDgWp+MCUu/JyCvpSVlcL5UPgAwQ1X6wAaG2pEsP1TwoBtyR1jjD+rzv734p0Px
 gXvw==
X-Gm-Message-State: APuU4Z+o2sCTb31EJ51pwgELDsz+Sawk04YCYON8buR9noUBAQcXY9Jj
 OrKoiWgkMjgZedFT7FoQ5OtCXDozbn349CvMMU13SaXyCrzUqwwead3rgsT3k002DbTQKfv98i+
 qqXLII80JAuEZYbPjK2AwnBLkqkCdNPQOapKrSp/M/GCZ7AqGMcmUxsJl
X-Gm-Gg: AZFdTZdX4d30jhy/dIMvypWpJsFwINRmf4bzAddaSdq1ZEmV1wMaWauHKLVWX81jeKM
 LV2NHXIfDXiK1G0yvz2ObkmJooQOkJIke/tSwOGQwFF5fOoS0y+XQxBHo4dZENgOTD4g0hORTFh
 ctlkcdKY+L0yUIN0WqaAXsZ/5ATks141+7YMhaPBVqaqy1X60q5S7su+NcmhMewxnnz9PoKyviL
 VjJzwO8jEyVfuQBOjxV7RVBLaso+NQ7o/kpZbeQ72Uy8D8Lso6CkWNqtM5gPpYzOJKrtj4ZFqME
 0N9nEfBUN9N5hm5Gg7YwpjuMJy/UZTGKta6QcKK2Zw14Pqlcwc5flKiIFJryIquLvcaBGV20bW0
 HJWgl0EgLO432ba9nBmq4TK1G7dXQW+zLte1TYrsKFGHw+aE8Dr7JN8pIKj5pIhh2qXI=
X-Received: by 2002:a05:701a:cca2:20b0:1b3:c4ba:8e0b with SMTP id
 a92af1059eb24-1b56338d12dmr8655509c88.2.1796156785010; Tue, 01 Dec 2026
 12:26:25 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 14:26:24 -0600
In-Reply-To: <20261124194438.314352-1-gildekel@google.com>
References: <20261124194438.314352-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gil Dekel <gildekel@google.com>
Date: Tue, 1 Dec 2026 14:26:24 -0600
X-Gm-Features: Aa3M54oAx9OWzW7uCxhWAA3dp3bUQ1uWuNr-rE5zq2mTGqA_lzcPP3nn20jJp84
Message-ID: <CA++eeRN2bv6LWROpDG_=JFOcQWh3xB8i7k3=sAzH8wxyP6ARyQ@mail.gmail.com>
Subject: Re: [PATCH i-g-t] tests/kms_hdr: Use /dev/kmsg in invalid-hdr
To: igt-dev@lists.freedesktop.org
Cc: Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>,
 Jani Nikula <jani.nikula@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Gentle ping on this patch; it hasn't had a review yet.

Both Xe.CI.BAT and i915.CI.BAT passed. The Xe.CI.FULL failure
(kms_pm_dc@dc5-psr-suspend-resume on shard-ptl) and i915.CI.Full
failures (gem_busy@close-race, kms_pm_rpm@i2c, perf_pmu@rc6-suspend) are
all outside kms_hdr and unrelated to this change.

Thanks,
Gil
