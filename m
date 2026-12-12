Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CE6606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mhSqnkqR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34D4010EF8E;
	Sat, 12 Dec 2026 00:39:33 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF9E510E469
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:38:22 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f5844cb60so129066585a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797035902; x=1797640702;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xK/VQmSGeCbtEB/C2yNnlEO/HcO6Cu8YbDHWmoacflk=;
 b=mhSqnkqRMRHC+YOMbaLHsgXFZHmcONu3GsaMItZQP5jm4VXuq52zI6b1hxHRZ6UmvF
 FAsTWZNKxAzh+RMUfROJZhMT8AWVRx/ZkMKtOOezOXsNrcVNMpClayRxZCWdYlcYYYhn
 9vDTnd0emv0nDHrbY2+FcOM74R5CnlLBmKOfYsikZJ4Q/6XS3klyR1fV8UrdW0POpCja
 +BePv3rgRTBPrpYIcpOJBQTLql4hK+5KhvjhUc0hI7P24oY7oJ+DR6CghKWXAKujHkHc
 fp81ws41NGbnAM6UN/hAMiazOBdXQy1ibeLMl/VpL45u9rgMjWa/233JIhY1xsoXIzNU
 bT+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797035902; x=1797640702;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xK/VQmSGeCbtEB/C2yNnlEO/HcO6Cu8YbDHWmoacflk=;
 b=NKAhEzP8XiEmafENN9QUOS48CT0Rrs+sjJT+Oandebqtq3vcLw6Aj9wF5fpPZB1FMj
 lZTxMN+cgzcaXwGA/2IbuBXcjZaiRd2Tj/Eodeg0yukLw758KJrK+VuXRga691FMlbMS
 D4jb7v3SrXKEaYyi5w3U9nRMt5IFA4zj2k5VuTh/xoA8x006pOm0bCViqyQ4YJgS1CBB
 Vv3YiB2FZKNDVz1jKsHMDdF97nzg7Vsi4NOHdB/qdFoZvnJylVCQ2kCzjJ6DNFic7ziO
 yTlbfkn0sq4sZmzBjVobQBZ5R7a1F4rXwg0pQh+yNx5DJsZ1pI5uo0U3QrVEZHtID+Om
 Hqlw==
X-Gm-Message-State: APuU4Z8FYupPDNH1y60BE+AqnoS9buKtD0r5/VjZuea9G6Hv1SKEZFbq
 lCIJVzevxKtyxVCB09APz1FwNYzfpjnflKnoV/ABJdoiqk0okOd+WDNxpSu1xkuQuMX/eEAcTFt
 NA11KOGvu1M4qTvB4qew0RA==
X-Received: from qknpy11.prod.google.com
 ([2002:a05:620a:878b:b0:94a:53ac:a18a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2904:b0:94a:7cbc:1fbe with SMTP id
 af79cd13be357-94af87656f8mr146078785a.8.1797035901552; 
 Fri, 11 Dec 2026 16:38:21 -0800 (PST)
Date: Fri, 11 Dec 2026 19:38:21 -0500
In-Reply-To: <20261212001057.1298917-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001057.1298917-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212003821.18005-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t] tests/intel/kms_pm_dc: Load MSR lazily only for
 PC8+ subtests
From: Mark Yacoub <markyacoub@google.com>
To: Gil Dekel <gildekel@google.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 07:10:57PM -0500, Gil Dekel wrote:
> > Move the MSR setup into a require_pc8_plus_residencies() helper that
> > only the PC8+ subtests call. It opens /dev/cpu/0/msr, loads the msr
> > module only if that open fails (so kernels with MSR built in also
> > work), and skips if the device still cannot be opened.
>
> Minor wording note: standard libkmod with modules.builtin already
> handles built-in msr; opening first specifically helps environments
> without module metadata.

Done in v2. Reworded the commit message to explain that opening first
helps environments without module metadata.

> > +	if (msr_fd < 0) {
> > +		igt_require(igt_kmod_load("msr", NULL) == 0);
> > +		msr_fd = open("/dev/cpu/0/msr", O_RDONLY);
> > +	}
> > +	igt_require_f(msr_fd >= 0, "Can't open /dev/cpu/0/msr.\n");
>
> Previously open() failing after igt_kmod_load("msr", NULL) == 0
> succeeded was an igt_assert_f() so broken permissions/udev would fail
> instead of silently skipping. Putting igt_assert_f(msr_fd >= 0, ...)
> inside the if-block (after igt_kmod_load succeeds) preserves that
> behavior while still skipping when msr cannot be loaded.

Done in v2, plus one extra guard: I gated the modprobe fallback on
errno == ENOENT and left igt_assert_f() right after the if-block. That
way permission errors (EACCES/EPERM) fail loudly even in environments
without module metadata where igt_kmod_load() would return an error.

Since require_pc8_plus_residencies() now uses igt_assert_f(), I also
moved its call in dc3co-after-dc6 inside igt_dynamic_f() after the
display version and PSR sink checks. Calling igt_assert() in a dynamic
container outside igt_dynamic_f() aborts the test process.

> >  	igt_subtest("deep-pkgc") {
> > -		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
> > -			      "PC8+ residencies not supported\n");
> > +		require_pc8_plus_residencies();
> >  		igt_require(intel_display_ver(data.devid) >= 20);
>
> Consider putting intel_display_ver(data.devid) >= 20 before
> require_pc8_plus_residencies() so older platforms skip without loading
> msr.

Done in v2.

> For v2, please also Cc the Intel PM maintainers and recent reviewers on
> this file: Anshuman Gupta <anshuman.gupta@intel.com>, Jeevan B
> <jeevan.b@intel.com>, Mohammed Thasleem <mohammed.thasleem@intel.com>,
> Swati Sharma <swati2.sharma@intel.com>, and Kamil Konieczny
> <kamil.konieczny@linux.intel.com>.

Done, added all five to Cc on v2.
