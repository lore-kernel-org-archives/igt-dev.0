Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D750606A322
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 20:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=movJtXQ3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C48A110FD04;
	Tue,  1 Dec 2026 20:31:07 +0000 (UTC)
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10DC210FCA2
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:31 +0000 (UTC)
Received: by mail-dl1-f46.google.com with SMTP id
 a92af1059eb24-1b592998331so45c88.0
 for <igt-dev@lists.freedesktop.org>; Tue, 01 Dec 2026 12:26:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156790; cv=none;
 d=google.com; s=arc-20260327;
 b=Ee9lB/fqln04vU7jJ6K+RYuRAsRXT6jnKECfJ5uz1j52d79KPE2zt3lJI8DhVJ5hrp
 qUPMII9ARj7oAd6A9+bO0dZAFpdVCVFkREEfeYCGYZQQvwvA8bkHFqMbhez63fGXSuaj
 rFYePlJemm9X8vmjtDqsPSXx362doJfTdi9VwyFHUtLJgZIPlKbwgnAJcKtJ2/qIOdU/
 oRtiFqtDhZFpYHKNVFyKV9lOiA4gae/Y8tvsCN6lG5/xU6HwYJpr2IWEH4nTlmG2HDKq
 Qy1+2nHZvNxxSTt+kYQEvJ8oUvhytjrMkR8FPsgwjxXANN9hYTF5Sau99vyp/uBIa2e0
 GCOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=7f1XaDLDf8evA0OLV20E+ZPE2YS/HPJdWfUlWBDYGk4=;
 fh=S9YscWdj0o4ukoETKnTIGeOOXRPslQNa60x5DXX8PYw=;
 b=AphCqgWD9Tiuqg58ESysGCQhEaa/2BN8/L5evFDLotf8L9kv6hmDCdDpm3fY9oVDuZ
 FP85mffcRoYUKupIemW+1ZpaUP/gyedEnoP7X90CBhPHOr4bFaJgiX4joPuOj4o2XYvX
 sGrh1vkCgUSSCKZTRLVAFlQFNGe7n5OrcBDOctcM1Jr7IklV0JYu4sa/GIN1ruhHMsam
 QqwHAwnmMsfO9rJCpgLOxOZLFXAjua7sSwu18TgE6xoq1yWeyGKavS8FdTXsATM3OPsW
 eVRvqeNvJY8VDv1kQVmudxG4HrK52e8VXQFy2USotx1tVKRXtBrQaSk2wSxMhmUpa8yR
 MeHQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796156790; x=1796761590;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7f1XaDLDf8evA0OLV20E+ZPE2YS/HPJdWfUlWBDYGk4=;
 b=movJtXQ3CuNHyYRGrGvIEd5KDObPlpi3pggQZYiiuU69W5R1u3YRynle9w2ImURM38
 prEdEj39MLE5KFJWYe/Lc4dBpAjUcovb/hqK3YWKuEpDSIwV9H67xzpa9IKc3xXU/ITH
 yoZbzpbp57aLJ1uS/ui08XB5fFQMeG2oSmvFo6EvGMACItJ+n4J9uc4tvyaLBy0SYW42
 eTXEE0avlA53XDHmWz7fLpKnNAI8C1upxbeED/BiNrJsousOnr128Q94HDYMSyzNxhag
 Q9WK0P+X3dLBPxELPL7ggo1Zb6jlC5MSmfasiY5CSz2rEr7NZ9dhK8jtC3pXYBFv+AlO
 O8fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156790; x=1796761590;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7f1XaDLDf8evA0OLV20E+ZPE2YS/HPJdWfUlWBDYGk4=;
 b=1d2Am/aTDaAdq88liwEcUTZHSWQOo2PUovCVo51CZyEDGEL/aD9VnvIQi/Yl5EFUja
 f2vZzbwzi0UPp14YandmF97CYGTxVKrcyW2/t1Qv8xlenC9UbSRfCOMOoJ8YyLooO9Lh
 EojfV1yqc9Geioaj/mdDb6EzOwi0wYW78Gk2qp/MstJFndI5dbdoKc7Cb/p58VdffLIf
 spxVO+2X9VxO9PjDlC/n4ogfK3aRz5HTJD0O55O+kgB+m29iBqjuuwvAXAaK+ZDPsUa+
 t6ng0q0nCy9J4xQBNFuHUy/3bqu+SgfITfOkg4gWUrx/wHY1eitIMVOb/3awzkU/iUJH
 GMtA==
X-Gm-Message-State: APuU4Z8ZpTtX3QYqO43/fh+QO6WtOLX1z7iuzkIdvBiecS/oYnxiPgyS
 iB/UbIX4Gb3IMfnQB+b4632tS+/IVQiz2VEwBj6L2GZYIZgIAFGkZSq8UeODsSMBX117/gIWzus
 jX6SXA/LEmlYfL+v1vek9MTBwO/XhGefnOIzBD6v6R9OM5R7HjPcTkyyU
X-Gm-Gg: AZFdTZfo7aJWhz388rDYFSNsB2fXbH83CQkPAsvCO5HHlIuHx6VkLCYz4A1lykV6l8y
 dHI59F7jxdkrBUwYlm2Db7Vl2/3ewCkVD1BmodY+E/H8qxYuGCes4kOak2vox/8WWxIBOBLNdIv
 8PBMO3OFomhGf7rdWmOvOBzumHN/zG/4g6jwgMYtQ1N8cR8euyskKTA9GpK9duj76y8TjS8S9zr
 t2noulwn+MSpdZyqqFmglduXmaFef8QWnEjVo+qIV5PQ9qKgn5FIJYwQtasyhRd2CZrXdmbjbd6
 BmfwB+P+H94+JvCIEEGFBpXKKYo1EFeWTSLx1lBA9A93Ix/6iFozeodQoKHhClPfm3FaAK38z1K
 nUQ0+THs0ZbXiGMnYHqJg8SaT3JQeVcoJNjWvlz9fp3zuhG7/G4AcgfTcIzQAH5HTQYA=
X-Received: by 2002:a05:701a:844e:10b0:1b5:5249:bd37 with SMTP id
 a92af1059eb24-1b56337df93mr8939214c88.1.1796156789481; Tue, 01 Dec 2026
 12:26:29 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 14:26:28 -0600
In-Reply-To: <20261124194441.314626-1-gildekel@google.com>
References: <20261124194441.314626-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gil Dekel <gildekel@google.com>
Date: Tue, 1 Dec 2026 14:26:28 -0600
X-Gm-Features: Aa3M54pUO1MxqN-wsZDStNlKT0-NR_PulMsir4sFEwVWMS7uHuhEwJl8ITo7eSk
Message-ID: <CA++eeRM555+J0_ZnGXfQdHM9T5vg1Bw7XjAbtkgLCj=-yQr12w@mail.gmail.com>
Subject: Re: [PATCH i-g-t v3 0/2] lib/igt_kms: Skip non-scanout connectors
To: igt-dev@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@intel.com>, 
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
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

Hi Jani, all,

Gentle ping on v3, which splits the kms_setmode change into patch 2/2
and switches to for_each_output() per your v2 feedback.

Xe.CI.BAT, i915.CI.BAT, and Xe.CI.FULL all passed with no regressions.
The i915.CI.Full hits (gem_softpin@noreloc-s3,
kms_frontbuffer_tracking@psr-2p-primscrn-cur-indfb-draw-pwrite on
shard-dg1, and kms_plane_cursor@overlay on shard-rkl) are unrelated --
i915 exposes no WRITEBACK or VIRTUAL connectors, so the new
classification path executes zero extra ioctls and leaves
non_scanout_sink false for every connector.

Thanks,
Gil
