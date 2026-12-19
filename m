Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 180B0606A332
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 09:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dhfRVCZR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C286A10E301;
	Sat, 19 Dec 2026 09:33:29 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8686610E1F3
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 09:32:19 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95041ca2e02so371813385a.0
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 01:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797672738; x=1798277538;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SnG/kdj+rFErGjOC8untWEa55CcGgy3EY2CauDzVoW0=;
 b=dhfRVCZRkhq/kB5/jbNaPOhYnhIcTaLJYV91WDu3qGKcZ+/GToqD63fa9tYnlVXZqA
 C46x/ROSXGvE4x5LM9QUTrRH4qe9Y6JYHdRh9ck78sYyYEmdo0HTh6vIbZx1Izck84pN
 JC8i2/BbgzXBcW2MgpzZi2qzASwiy3KEew4Kdm2Mi4UYkWH+4APXMzxn40IiZK6IQJoM
 4PuXEgzAPIAaD0ZDElh0OpqaXC5dZ7j0+vgf/nyJRc2Clt/QJPps8476UV7wEm84Y6+4
 EjFZi1N5ns+jznRPTOYgDDHaQ4vsB1sIE+5hiD5pVseObsKUebICRQsTtdv1tL7+ZGEA
 qBOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797672738; x=1798277538;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SnG/kdj+rFErGjOC8untWEa55CcGgy3EY2CauDzVoW0=;
 b=Mihj0T1TExQvLvYkI6MBVoT6l53oQgZpJW8TJmw4FDGwX3OEjM9YW+7Dnp3yZzCKNe
 /MRQ0g51YoTQrA3WeAbRUu9bYyO6NqzjipciwEr2WA9nrDFhd3JrULQ0hEMyRX49Mkbi
 U6bAGwWm21lklJoPLojncRb1avTEOfhLROpee+4aq7DoSiLvKbq3rdwcAuTo6hLC1mrg
 NcDxHdJS0coGkGyUAHwdp1Q1Ejs6CVXIIgzaaDWUBxI6QlnLWkd9ww4c9jSrMZJ2MSlN
 DBxzUtEAymzg0aa8JHG970GZqUv5SaIICABzmHojIpm389ZRpFI/CvFlzibCGuWaVe49
 EYYQ==
X-Gm-Message-State: AB4q+uGzvrIqBq0s/pXZOpe8oO2uAts7Pt4c72jPyT7yLbTlRdLxZAsh
 4pbArkIeg2QAha0To81HtKbbhltTEUkHPjcv7368tflhePA8Edjrqm3RVwwDMEHjz7r9x3OVQRH
 KH87FJzCgAauXsGbU58fCADpmzSupzkBAo95PSqpukNwBW0aLA8SFHC/Qw3hWXlkpqifpituPuX
 MyJVRhFP+7RvtestMNWFmY+qWyCpmH+oKgldv1aBvZCvFTGBhQPiPgRdng/6vTna+hhhM=
X-Received: from qkau11-n1.prod.google.com
 ([2002:a05:620a:a1cb:10b0:94d:edd7:8883])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:44c8:b0:93a:11a4:223c with SMTP id
 af79cd13be357-951dadef153mr195941585a.9.1797672737878; 
 Sat, 19 Dec 2026 01:32:17 -0800 (PST)
Date: Sat, 19 Dec 2026 04:32:16 -0500
In-Reply-To: <20261217165618.1354888-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217165618.1354888-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219093216.661619-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 0/3] tests/kms_flip_scaled_crc: Enable linear
 subtests on non-Intel
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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

Thanks for the review, Brett. Both BAT and Full CI runs (i915 and Xe)
showed zero regressions (only expected skip path shifts from moving out
of tests/intel/).

Pushed all three patches to master:
- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/ace6e50ff57fcebe89d311b7d0bf25ae8c5237d3
- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/4533ad968b22d1ba156fbf821d299b664b4db1d4
- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/d708b69e1d00faa8825dd3132a2d8fdb192288c0
