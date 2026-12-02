Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27A2606A322
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 13:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m+7jNU2X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75D0510FF60;
	Wed,  2 Dec 2026 13:34:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFBAD10E59E
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 13:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796218430; x=1827754430;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=h8A3QOvTeaeh/efRDEfLYiQYNohTNbJPbDaAku8+WRw=;
 b=m+7jNU2XEg0auGlpPaBSQKCawVOhLTbAtUh7x/nfPSAtKE8/LTYjOKc+
 bXfmdcI7b4WN3nqn7qcPhHu7JNsBN3XpAKhdhBZnKU6DBVvtMhw3krACG
 uaJD0R5DaE4pUEuXmQyBkKa9do55w7FKFetMl7eSUyevJ0aoOThfktMhF
 q34vLXHLmvmR+uOOfi336y16gNnRbzvL62exoVQ99O+bFQ7hthaIMb1or
 iyYHYmkS6W4LCIc4ftnou5KO7rtL1HeGOyhjCeUYFs2x3h5UtzPcY4igA
 9hscRDOxxR1XAQNkRXvAvuGhRgZufOUn4i7m1zr3UwLJ/fwc+WgmhWBuG w==;
X-CSE-ConnectionGUID: 5gN7dHHYSfmcO2FZ/kAyWg==
X-CSE-MsgGUID: +U+tbEAlTIKudKFQBIfUlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5183322"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5183322"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:33:50 -0800
X-CSE-ConnectionGUID: Y9VFkUtXTTSHUVDtb24Agw==
X-CSE-MsgGUID: 52huFxF8RdO9ssRGT9IUAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13380790"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.149])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:33:48 -0800
Date: Wed, 2 Dec 2026 14:33:44 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Krzysztof Karas <krzysztof.karas@intel.com>
Cc: igt-dev@lists.freedesktop.org, Andi Shyti <andi.shyti@linux.intel.com>, 
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>, 
 Krzysztof Niemiec <krzysztof.niemiec@intel.com>
Subject: Re: [PATCH i-g-t 2/2] tests/intel/gem_userptr_blits: Use proper
 offsets as hints for relocations
Message-ID: <3tchhs5f2lxeodisdpeokwnbendbncjsnfmlcqdz6bjxdrg3gk@wmzdjpi7b3y4>
References: <20261202100746.785372-1-krzysztof.karas@intel.com>
 <20261202100746.785372-3-krzysztof.karas@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202100746.785372-3-krzysztof.karas@intel.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:07:46AM +0000, Krzysztof Karas wrote:
> copy() writes dst/src_offset into the batch, but sets
> presumed_offset to 0 in both relocation entries. If eviction is
> disabled and another object is still present at the hinted
> address, from a previous copy() call for example, then
> ev_pin_vma() falls back to binding at the first available slot,
> which could be at offset 0. Later, the kernel sees that the
> target object is present at the presumed_offset == 0, so it
> skips patching the addresses in the batch. Then, blitter reads
> from or writes to the stale addresses, where another object
> resides, so the data lands at a different destination than
> expected. This is detected in test_coherency() -> check_gpu()
> when running coherency-sync subtest and reported as test failure
> due to a value mismatch.
> 
> Match the presumed_offset with the actual values set in the
> batch, as blit() already does.
> 
> Fixes: b696705a6fb8 ("tests/gem_userptr_blits: Adopt to use allocator")
> Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>

IMO if kernel decides to select different offset than proposed
in obj.offset and we got relocations enabled it should perform
relocation always, regardless presumed_offset value.

But if kernel can pin some object at offset 0 and it will compare

if (!DBG_FORCE_RELOC &&
	    gen8_canonical_addr(i915_vma_offset(target->vma)) == reloc->presumed_offset)
		return 0;

presumed_offset == 0 will prevent to update batch.

So for this patch:

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> ---
>  tests/intel/gem_userptr_blits.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/tests/intel/gem_userptr_blits.c b/tests/intel/gem_userptr_blits.c
> index 6d4c09da8..5f7340a16 100644
> --- a/tests/intel/gem_userptr_blits.c
> +++ b/tests/intel/gem_userptr_blits.c
> @@ -279,7 +279,7 @@ static int copy(int fd, uint32_t dst, uint32_t src)
>  	reloc[0].target_handle = dst;
>  	reloc[0].delta = 0;
>  	reloc[0].offset = 4 * sizeof(batch[0]);
> -	reloc[0].presumed_offset = 0;
> +	reloc[0].presumed_offset = dst_offset;
>  	reloc[0].read_domains = I915_GEM_DOMAIN_RENDER;
>  	reloc[0].write_domain = I915_GEM_DOMAIN_RENDER;
>  
> @@ -288,7 +288,7 @@ static int copy(int fd, uint32_t dst, uint32_t src)
>  	reloc[1].offset = 7 * sizeof(batch[0]);
>  	if (intel_gen(intel_get_drm_devid(fd)) >= 8)
>  		reloc[1].offset += sizeof(batch[0]);
> -	reloc[1].presumed_offset = 0;
> +	reloc[1].presumed_offset = src_offset;
>  	reloc[1].read_domains = I915_GEM_DOMAIN_RENDER;
>  	reloc[1].write_domain = 0;
>  
> -- 
> 2.34.1
> 
