Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F5D606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 19:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VZ4vrkQU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6639710E88F;
	Tue, 29 Dec 2026 19:50:00 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBE2110F88F
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 19:48:47 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92499e7d218so111170126d6.2
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 11:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1798573727; x=1799178527;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2bqynPUlkHxIxVKSMPfXD0Znd3tuH0HxolIEfUYNJqM=;
 b=VZ4vrkQUXw8OZVimtDUVum7x1fqGfQz3yUj/d5yYHKL7nJkCuOiSNLSfw0E0ByZZtF
 20+4phLfQm13e4blccM+rMFTtMcYxAmMgmz7ZU2PuPNtE5+N018EqkvPmGGDNUdis+tg
 iunB0VMerSn6Z1qSNxInBRplZ+LdqfwWpU58bq3T9PEdZQ8Lz0pdqul3dMwl30fuNJLL
 5jLKHScIGDfOIjVC6mLqtYX8kwVKDJDhT6JSVlz+9cFQqLrrCPeJU7Q0BoqBvCD+hO92
 Ryd6OrHb/xlb7LeqTRQnqNjb0H2egv6gkwyD5mcuf1NNLKoTcv9yWGmw78PvITpWohxq
 d1/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573727; x=1799178527;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2bqynPUlkHxIxVKSMPfXD0Znd3tuH0HxolIEfUYNJqM=;
 b=xAVXhAAaBDOE6QTGyK6/+XuOrsGOgfTy6hTulDFLCdXaWiFXeW0uGj1EFRlKcfWuzo
 ktDx7nHFtlfd/MnF7Ixko4z9cfV0WdMR4NVdnxZA7F8j7+pY0VQ8SH3JxF8uojqOzzSJ
 ljgQUIe5B4aNLOEQ+uO2MDS4yeFOsAx+KQWeDGHoSBb9+Tz0pL+5hH8DT8V82moRTl+d
 +QU811LO4L5Tk0UIprYqvMHDT4OC7LWtdtm0jZFQ7r7NfzY6JWayzpNBS76a2/Nw5/h8
 N8HI1GN19BeZMgTDoqXk0IHCUEPKJTABTaabI2i0u7HLyKk9XPUM4mVtKVAK1hC0fRYH
 Djvg==
X-Gm-Message-State: AB4q+uHBTDt89I7LC9QYOW6yd240wzLJomcrwMBY8Aw0oUrSAP3JW4za
 hjqj8DR6zM6sUXCI80ag4GebOdTujUl7gtl3Z863Pp4+JZ1pyXcs8pX9J840Shf009OBRDF65gn
 Afd0ncMFVPCmCZ3MVY9Sg+w==
X-Received: from qvhm1.prod.google.com ([2002:ad4:5dc1:0:b0:926:87df:1f6e])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:cc4:b0:926:7953:fd2f with SMTP id
 6a1803df08f44-9267953fe53mr165624916d6.20.1798573726327; 
 Tue, 29 Dec 2026 11:48:46 -0800 (PST)
Date: Tue, 29 Dec 2026 14:48:45 -0500
In-Reply-To: <21eb95f2-f2b1-4e11-9d50-dfb645d9e372@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <21eb95f2-f2b1-4e11-9d50-dfb645d9e372@intel.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229194845.1312785-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v2] benchmarks/kms_throughput: Add KMS atomic flip
 throughput benchmark
From: Mark Yacoub <markyacoub@google.com>
To: swati2.sharma@intel.com
Cc: igt-dev@lists.freedesktop.org, kamil.konieczny@linux.intel.com, 
 jani.nikula@intel.com, ville.syrjala@linux.intel.com, 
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Swati,

Thanks for the review. Addressed all five points in standalone v3:

1. Commit message: added the tested platforms/drivers (Intel xe, and
   earlier revisions on MediaTek mediatek-drm and Qualcomm msm) along
   with a real histogram and summary output from an Intel xe run.
2. CLI options: replaced getenv() with igt_simple_main_args() options
   (-n/--num-fbs, -w/--width, -H/--height, -i/--iterations) so they
   show up in --help, and return IGT_OPT_HANDLER_ERROR (exit 79) on
   invalid values instead of skipping.
3. Histogram summary: added a Total line at the end of histogram_print()
   with flip count, elapsed time, flips/s, and min/avg/max latency.
4. Renamed make_display() to setup_display().
5. Dropped the redundant "Success" print since IGT already prints its
   own SUCCESS line.

Also added an exit handler to restore mutable zpos if interrupted
mid-loop.

Thanks,
Mark
