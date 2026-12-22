Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B079F606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 08:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gxtbwOg8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6630410E2CC;
	Tue, 22 Dec 2026 08:38:33 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B185A10F810
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 08:36:38 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-56075c00877so15520491cf.0
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 00:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797928597; x=1798533397;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ccH/Vw8m2yXjnueGV9s15G8SgIyPuVv4TLM8bCF1TMg=;
 b=gxtbwOg8u1PtNmxCocwhDx/ea+zZyyXMiZJUcpwQwxitk+Ar9tI7a5OV5BmUo5A526
 t42xo6WaStBwYHbDAXOALNOafFi5nOX/a6GRyASp9S81mVQCJKSyDjNxvwBNgYUcb3pC
 hkITpBEQJ9A4pn637eOuCS4F6DihWsnEwRHYWFCl6l5q0MEWvDdwY69+dHtjeghXw4oT
 zQskof8J0iOLGXX/8jk/RHYpWhmpO4ZRCBVDVbwtrM3cm1v4aDmpkm6Yx+nUYzsA1SY3
 jZvqFwON66UsboB/sb2ZugbHDjGl/JXmx+xcxdxRr4OPPNaBjELQfuLwsZGTbNoxCcRf
 wGFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797928597; x=1798533397;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ccH/Vw8m2yXjnueGV9s15G8SgIyPuVv4TLM8bCF1TMg=;
 b=mbJpimzUH96MYOM1QDS5lkzsbx4fj3PdDqPeW3wTwc7gUyEzn8gv7bZZSTZpl2LGcp
 EuIfcrosBc56aD/xWqJrU3pCIsyK0ewTCCBNOmPSHcEDtjN/8ECwzF/6n8zdRsusNRz0
 0mNNEXlZ0oDPorB9gOMinJuN1xqRXYqg2thKgZen299B55xjbM6R1guLrEiggylrDk/U
 RpS0FGNhnOVzgt/meYKj5UdxDsomZZQs10aGoA0FDFYrbahExIMefH0gUd35Wj94Ldhx
 u+yHMp/qnInb+AUosG7nHJFWtMaf23V0Erg6pFgapz4gejdftS3khi1ATFc81S8oNWzt
 Xreg==
X-Gm-Message-State: AB4q+uGT+UKFQDhmumrVa4PI559pAYVXTNHBN07X70oVTaGbsAHGSGW+
 hd6Mlb8nbR2tQgBm/F1GiRyso4Lyy+EqHI/jLIJdyhkap3Orc9LYQVhjQfkxuJRauQXbTCeAdGS
 P+x6tFn+zw/PZ3dVm7Ha0Dg==
X-Received: from qtss2-n2.prod.google.com
 ([2002:a05:622a:a9c2:20b0:560:4529:2c99])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5a10:0:b0:535:6e9c:d374 with SMTP id
 d75a77b69052e-5608c93be44mr47596361cf.14.1797928597324; 
 Tue, 22 Dec 2026 00:36:37 -0800 (PST)
Date: Tue, 22 Dec 2026 03:36:36 -0500
In-Reply-To: <DM4PR11MB53250E5CC1899B5A0CEF83CE9058A@DM4PR11MB5325.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <DM4PR11MB53250E5CC1899B5A0CEF83CE9058A@DM4PR11MB5325.namprd11.prod.outlook.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222083636.1419579-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v2 2/2] tests/kms_vrr: Allow seamless VRR and
 fastset subtests on all drivers
From: Mark Yacoub <markyacoub@google.com>
To: jeevan.b@intel.com
Cc: igt-dev@lists.freedesktop.org, ramanaidu.naladala@intel.com, 
 ville.syrjala@linux.intel.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review, Jeevan! Addressed all four points in standalone v3:

1. Pulled the TEST_ONLY | ALLOW_MODESET probe out of igt_skip_on_f() in
   commit_without_modeset().
2. Added an inline comment in test_seamless_virtual_rr_basic() noting
   that rejected rates continue while modeset-requiring rates skip the
   subtest in commit_without_modeset().
3. Noted in the commit message that skipping empty virtual RR sweeps
   applies to Intel as well.
4. Moved Driver requirement: i915, xe from the top-level TEST header to
   the five Intel-only subtests.

v3 (with already-merged patch 1/2 dropped):
https://lore.kernel.org/igt-dev/20261222083617.1418575-1-markyacoub@google.com/
