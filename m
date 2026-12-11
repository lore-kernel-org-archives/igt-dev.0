Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE612606A688
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=dhGXrWvt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 459A710E9CA;
	Fri, 11 Dec 2026 14:51:49 +0000 (UTC)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com
 [209.85.218.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2E3810E9A8
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:43:30 +0000 (UTC)
Received: by mail-ej1-f41.google.com with SMTP id
 a640c23a62f3a-c521de65d01so169729266b.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 06:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1797000209; x=1797605009; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=H/cyOk+CruRg8PKIQ7Qs0zc9FIKGYB4gWXMll8XXg44=;
 b=dhGXrWvtAu4JaFdMak6qLlf/0Qa7/hC35bMF9YajKBUWi2R0+s39TJFbY1gJ2zgJ2u
 wOlsnpTcXjdPZckIH7e62jfAYsywfu2EYhEOS1zUNa4s726tFiZJnaZBHSWB4r+m74GP
 Cryej+738G75DIMd0sTmWM5cwTbrxJJZm9yxXWwW1PJ9EJ4QBPIsv04KnfU7Fp9JwdGp
 qL7LAATrYZUlB6Ree4S1pCorQiIUG9BF3GxKY3n1Lu2ARS8HXRlDvX/uIBOrszF0O+IU
 F/ljcm6CzE40ASFhdY/airTE/fAWacxdblL2SGzdIqmoMraugv6vwxq/RsJZALP7J8O7
 RPKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797000209; x=1797605009;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H/cyOk+CruRg8PKIQ7Qs0zc9FIKGYB4gWXMll8XXg44=;
 b=WOjSDVdtDhu3dUB9BsA7mWj6GHuPLtF1cRjr1ZVd9j0jEXBXP5y4qb7LhddGK6CwzN
 9XaYbRYK5/95HlI7r3JrV6ffBJO4eCHd1XyxyJYMrbg9zPM/DjgM5W8Vlf9Q5psbEIgt
 4Awq5OWhStMUqEhd3CR3hbdmJICi5WWLFu3/zBMbOXMJbqlgKUY+MiPNjduJ9hexNaTk
 ED7Hss8CHYKYnwWSd/VrL34H7fOlJ5rwBq7j8xKclpv4qDuR0KhQvZo+GJ6bZKM9kfw5
 xfhXOxHVaMxVFeqh9z22ZJPwFvmTGrW2z119laMYv2vLagGHW5M4+4eOv2ONa/Pt/gwv
 YRGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHY8jp6aK0xZDNMmwPNopndzesiCIPHBLp32sarjZWguvwMKNE2oim6BhKOovb4jryqfFF3X8Bc@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHXHqp97lQk53M8v38x/j69urZPoj2U8NqL2n1tO8ZtrV7DwVNC
 cMoz7l7nMOI36lGyru3zT6g8wuGI53cXL9ml3FO77nAIKxDDOUaQuUDtZa5sa3GfPq4=
X-Gm-Gg: AZFdTZdzBLTkjntcPX+39qjZPxdwLjJtbxVNVTnYL7p5A4LF08RA0ptf+9cjlKjustv
 DvXSv3P6DkIqjSKOEDBEagOYi8QgbQCZwPPSi91aaaNIf0pXWH6zgczRLe94CDWDCReDijjQQ93
 lLQWEBKTrMeCl6IqhnykiF1MoOfryI838SmvM8c8hL7YL+ZfMiOATOw4TyUdBckZva4fAKluq9u
 ahv5SeyvCFo8uRFG8SMcP+OCR0PyJXUFGnok8fnWxFKd9v5eNTbZKbaI8jUc3VLBD7g0pxZL0d/
 DLiqUT9lB7ipKaxLDHkvTyumORfw+1R40r4hlHJQyhHnDVB+dBWwQSdOnhIJ4PuYAn9NusiSuKg
 SSHIZQhbCm1oO7sky09g6Z4H62I7lqflaPpGRsT7G5fH0C/VK3tacYCmapaQYDuHJKCjkdEFYr5
 PBvRayGAd4vvok23VaYPvE+AsfJEmxzClzm5cZwLgNLEwcSItfysZntveLwChvS6PIPZDtxLf3z
 xUj/riEoA50/I+3kZawrrpeDUhkvPBEeDVXzoe2aYhMyh7p71hI+E+EsapmyVHPBe1pxp9Rvb6O
 jc2iDaf/vE+awCJm3bVLbZ4pf7bcosJo2xashLgW45QqYw==
X-Received: by 2002:a17:906:9c89:b0:c55:4ffb:cd96 with SMTP id
 a640c23a62f3a-c55d10fabcbmr229742266b.10.1797000208695; 
 Fri, 11 Dec 2026 06:43:28 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0656a80sm87863466b.8.2026.12.11.06.43.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 06:43:28 -0800 (PST)
Message-ID: <90d461b8-2f2d-43a5-baed-19a422b4e132@ursulin.net>
Date: Fri, 11 Dec 2026 14:43:27 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v3 00/12] tools/gputop: add i915 PMU engine
 monitoring
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 igt-dev@lists.freedesktop.org
Cc: kamil.konieczny@linux.intel.com, krzysztof.karas@intel.com,
 krzysztof.niemiec@intel.com
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <cover.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 08/12/2026 13:08, Sebastian Brzezinka wrote:
> This series fixes the existing (currently disabled/broken) xe PMU
> backend for gputop, adds an equivalent i915 PMU backend, and wires
> both into the main gputop display loop so that per-engine busyness
> is shown for whichever Intel GPU driver is bound. It also adds
> tools_test subtests covering engine discovery, graceful handling of
> denied PMU access, and PMU sampling correctness.
> 
> As suggested by Tvrtko, the PMU code that was duplicated between
> intel_gpu_top and the new backends now lives in one place, a small
> static library (lib/igt_gputop).
> 
> v2:
>    - pmu_read_multi() stays void for xe: its percentage calculation
>      doesn't need the time value, unlike i915.
>    - Simplified the commit message.
>    - gputop_no_crash_unprivileged now uses igt_system_quiet() instead
>      of igt_system_cmd()
> 
> v3:
>    - Moved the code shared with intel_gpu_top into a new library,
>      lib/igt_gputop, used by gputop (xe and i915) and intel_gpu_top
>      (Tvrtko).
>    - Reordered the series: xe fixes first, then the library and its
>      users, then the i915 backend.
>    - Fixed xe backend struct layout, error handling and leaks, and
>      count counters per engine; query engines directly instead of via
>      xe_query.
>    - A failed PMU read now drops the sample instead of printing from
>      library code.
>    - Build the backends as part of gputop and drive them from a table
>      in the main loop.
>    - Fixed the tools_test temp file templates and tightened the
>      sampling check.
> 
> Sebastian Brzezinka (12):
>    tools/gputop/xe_gputop: fix struct layout
>    tools/gputop/xe_gputop: fix error handling, clean_up index and leaks
>    tools/gputop/xe_gputop: count counters per engine
>    lib: add igt_gputop helper library
>    tools/gputop/xe_gputop: use the shared igt_gputop library
>    tools/intel_gpu_top: use the shared igt_gputop library
>    tools/gputop/i915_gputop: add i915 PMU engine monitoring
>    tools/gputop/xe_gputop: query engines without xe_query
>    tools/meson: build gputop PMU backends as part of gputop
>    tools/gputop: integrate i915 and xe PMU engine monitoring
>    tools/gputop: drive the PMU backends from a table
>    tests/tools_test: add gputop PMU engine monitoring subtests

I unfortunately have no time to review but on a very quick glance it 
looks very nice - thank you for working on it, this is the way! :)

Tvrtko

> 
>   lib/igt_gputop.c           | 265 ++++++++++++++++++++++++
>   lib/igt_gputop.h           |  79 +++++++
>   lib/meson.build            |   9 +
>   tests/tools_test.c         | 194 ++++++++++++++++++
>   tools/gputop.c             | 241 ++++++++++++++++------
>   tools/gputop/i915_gputop.c | 407 +++++++++++++++++++++++++++++++++++++
>   tools/gputop/i915_gputop.h |  45 ++++
>   tools/gputop/utils.c       |  51 -----
>   tools/gputop/utils.h       |  10 +-
>   tools/gputop/xe_gputop.c   | 243 ++++++++++++----------
>   tools/gputop/xe_gputop.h   |  24 +--
>   tools/intel_gpu_top.c      |  71 ++-----
>   tools/meson.build          |  13 +-
>   13 files changed, 1359 insertions(+), 293 deletions(-)
>   create mode 100644 lib/igt_gputop.c
>   create mode 100644 lib/igt_gputop.h
>   create mode 100644 tools/gputop/i915_gputop.c
>   create mode 100644 tools/gputop/i915_gputop.h
>   delete mode 100644 tools/gputop/utils.c
> 

