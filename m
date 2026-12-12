Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02D4606A31D
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K9qLkg/1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96A0810EF7F;
	Sat, 12 Dec 2026 00:18:47 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED1A610E9E6
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:10:59 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923d5f78210so28745696d6.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034259; x=1797639059;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=jiNmbRbsRl3jhR61RwjWTAFAi+VQGwOVeLGfyLW1V6E=;
 b=K9qLkg/1A1GVSG4V6ebk1Adnbgeacm5ibfGu4ObB7i5vg2UI/fhBxMuR6S3WUrgb4Z
 PxRf9HzohPxN5gLuq3MO0yVQK9af8sRoIqL3uKmgVazhN54k2bCUIQ6WS4RZlATu3PZk
 oUa4VO12CY0S3ojBV3UGrPtuf/kxa9Dm05m/e9bb0jCowu9LQWQuEVnFrRytNR8jPxAz
 4E3rsLxcnfe4mxV37DIe85IED4RgCP04fuPmnbMmQN3JJUw/JvTDSydwOM6OXrzZB+89
 m25/dwhuirnsPUtvgP1YrMMTa3DeUgzVbymdkvO4egbqMBjKBElxRfb/KmiGpG5WQH9h
 stkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034259; x=1797639059;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jiNmbRbsRl3jhR61RwjWTAFAi+VQGwOVeLGfyLW1V6E=;
 b=MqbZ+me9FJZweKhY51WbrEPPJ6Pym3vcILU9ZFsD8XAqsep2UjTmqfdMRNV8IX7hXt
 Ir8g+7sN+nTcLe9zEUBk249kilBTqq9vsQ52yaCokVEQlYx0BKQUYNvS/6yqzZUNGTog
 hlwck5dZfZS6+GIlIzAHwrfO7jWcNR59gBVDcZ9rXtzx5/9aB7IslvPSdIrGqoHfCt/O
 KDeu0EMQgnVy3+6n1LIE26wbyLdVFQemsTD0/xg5Pd+a0pCMOZKXqRyuYeA+ePIFvpWT
 yyHjb/Wi7W8uIv+CQJdpKgo4psPfPdKgeSbGI1tVTvMFPNZJt41BdV94SCh35o4v3y8W
 HlpA==
X-Gm-Message-State: APuU4Z9GsDuwAUOoPOvht0VDDaC/43NZwd8Cu51WxdGyDmQFBcfkhtXf
 JFBTUlJGYSdiivKDeNreCk2bKjI7Ure3nBr3lUDa7alMuMn6MPOKlu0U10llUst0cwSXPfj+RZw
 KcE51WUVTz/CAZA==
X-Received: from qkdd5.prod.google.com ([2002:a05:620a:a505:b0:949:58f2:3778])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4492:b0:949:9a8c:7052 with SMTP id
 af79cd13be357-94ae6f05301mr658629885a.70.1797034258708; 
 Fri, 11 Dec 2026 16:10:58 -0800 (PST)
Date: Fri, 11 Dec 2026 19:10:57 -0500
In-Reply-To: <20261211194327.2714945-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211194327.2714945-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212001057.1298917-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t] tests/intel/kms_pm_dc: Load MSR lazily only for
 PC8+ subtests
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Move the MSR setup into a require_pc8_plus_residencies() helper that
> only the PC8+ subtests call. It opens /dev/cpu/0/msr, loads the msr
> module only if that open fails (so kernels with MSR built in also
> work), and skips if the device still cannot be opened.

Minor wording note: standard libkmod with modules.builtin already
handles built-in msr; opening first specifically helps environments
without module metadata.

> +	if (msr_fd < 0) {
> +		igt_require(igt_kmod_load("msr", NULL) == 0);
> +		msr_fd = open("/dev/cpu/0/msr", O_RDONLY);
> +	}
> +	igt_require_f(msr_fd >= 0, "Can't open /dev/cpu/0/msr.\n");

Previously open() failing after igt_kmod_load("msr", NULL) == 0
succeeded was an igt_assert_f() so broken permissions/udev would fail
instead of silently skipping. Putting igt_assert_f(msr_fd >= 0, ...)
inside the if-block (after igt_kmod_load succeeds) preserves that
behavior while still skipping when msr cannot be loaded.

>  	igt_subtest("deep-pkgc") {
> -		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
> -			      "PC8+ residencies not supported\n");
> +		require_pc8_plus_residencies();
>  		igt_require(intel_display_ver(data.devid) >= 20);

Consider putting intel_display_ver(data.devid) >= 20 before
require_pc8_plus_residencies() so older platforms skip without loading
msr.

For v2, please also Cc the Intel PM maintainers and recent reviewers on
this file: Anshuman Gupta <anshuman.gupta@intel.com>, Jeevan B
<jeevan.b@intel.com>, Mohammed Thasleem <mohammed.thasleem@intel.com>,
Swati Sharma <swati2.sharma@intel.com>, and Kamil Konieczny
<kamil.konieczny@linux.intel.com>.

Assisted-by: Gemini, Claude
