Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06D7606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZAWbUwwe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8719710F7C8;
	Mon, 14 Dec 2026 16:26:08 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A0E510F7CB
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 16:24:57 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5602bc25cd4so3807351cf.1
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797265496; x=1797870296;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Tq1HttA6azzFA3FiN5ryo5Z6qpMSm8zFxahJ5cRiCOo=;
 b=ZAWbUwwe6YRCUSX7JgYypHohbCOyL2txJJc5vmmKOth7B7gu63kNkErkGHMsKSEVod
 ETdWv81kuwXtgxloCsCbiD5wA2RbBK9KsTLlLOEMOuFbpanLkJDmjjCM7N9nkPLPwSqk
 mP6TLu44EnvehvUCmIunkAb5USTA+sbjk4FNjhgzqnT7ZtuPB9gfyZu8GZDVJ8h+hCj7
 IAifephfXxZ1FnIk5KkIUhNBXQCh3Sv58OPZ2rI/4+q1omtB9yhJbJL4v60VMCwtv3I/
 WKMCNXjQwmgLFloTAuCqMXIS7GTwFNsRrQqIy5oORCIuzni2zfy1bgfztqQuDqy/XWsv
 DHRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265496; x=1797870296;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tq1HttA6azzFA3FiN5ryo5Z6qpMSm8zFxahJ5cRiCOo=;
 b=GwG4byZlH//xTCGasbZKMVoxRl5AzyCNZ+pii5gQ8OGqdRxRgP6cGdDr/au/B/Nvml
 vburEorRkjDzeLCHywjwV5R2Ej1KhTUCphUUJYu99NVgfDO5Gz8BjxndLPRNU+SVdS/Q
 o5LrZlJzX/bxtTW5hQS9uDQrrPs0epD3o0ZjX0H5Mdz0New2GTjxWdqczuDKI57Lh6iU
 AxEYJdBMg9KjB8MVk5bG5CWm7HEHU/VrAjyXhk9TfWhZJ9FpChttIRZQMdcvHCEAONey
 8WDWM8+L9+sKbNaRd/NZ70jm/oAuOF/T00zsiPkwFxb+8a7UHKK+neAAVwvcPqsguCyl
 8/Qw==
X-Gm-Message-State: APuU4Z8nIrRdDKj6ahcUWyJPMtd1+Vcq5uKHzxzkzoWQo5W0KZqELKPT
 VkePxQ6sXOcQSK+/asUKS5D0/yKrU1tiUVbGuVrWvfo/Uv6cuRLSSmzkg/BviE8AoGkJLFDYun/
 zbJDsYqX7Aqm/Ya+0BXt9wHvsr4AYqoCBFsvKZft/Xszm5EXjSs0IaIggZbr8aQ5sKQ0PvBy0ns
 H2SuS+hVXyCMM00y4O0KxaWFOZoTs4W44d059tnBzTSutk6euTDmnQ0V+/CkW8BMbcJsQ=
X-Received: from qtbmd9.prod.google.com ([2002:a05:622a:4689:b0:535:d04c:ec22])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:553:b0:55d:1944:a2a8 with SMTP id
 d75a77b69052e-55ea9db007dmr129474671cf.50.1797265495547; 
 Mon, 14 Dec 2026 08:24:55 -0800 (PST)
Date: Mon, 14 Dec 2026 11:24:55 -0500
In-Reply-To: <20261212003821.18119-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212003821.18119-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214162455.1268090-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v2] tests/intel/kms_pm_dc: Load MSR lazily only for
 PC8+ subtests
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, anshuman.gupta@intel.com, jeevan.b@intel.com, 
 mohammed.thasleem@intel.com, swati2.sharma@intel.com, 
 kamil.konieczny@linux.intel.com, dibin.moolakadan.subrahmanian@intel.com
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

Hi all,

Friendly ping for review on v2. Both BAT runs passed, and the Full runs
(IGTPW_16318_full and XEIGTPW_16318_FULL) show no kms_pm_dc regressions:
the only kms_pm_dc entries in i915.CI.Full are the expected skips on
BIOS-limited platforms moving from the global fixture into
require_pc8_plus_residencies().

Adding Dibin as a recent kms_pm_dc reviewer as well.

Thanks,
Mark
