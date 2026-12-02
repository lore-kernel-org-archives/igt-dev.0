Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D90606A323
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 12:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aW9Esu0d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C427B11219F;
	Wed,  2 Dec 2026 12:40:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1EFC10E598
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 12:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796215195; x=1827751195;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=mqhsKV4s/nPoIcESSV2P6jykh8ByrYDUBXfjJkZkbsw=;
 b=aW9Esu0d/9ReF9UiDF+t7LVIp5PvWXEo+/s9bTq0p5eqjfGFZrQK2JDN
 RXR1t39WMVSZfx4BNyYO+3sJs304ubCAjO6kEP0o8eV4xfxheBZdpRFUv
 PqlDZryLSN5ueSkurPdnig7+XfjWsiS7RPEQQH5xNGubFyyVY+QH3eFsc
 O84COxwTazSkKxIt6uIFdGb9Pp0z+cGpliuArrFhJVOVvIbvuXvJ7OjZi
 Ey3rJ+ORRBNNTonLtgqVuxSl1KgtDUMbRjCTgsGjfAVLmNVnV7tWoIzn0
 E4w1nts50F3NCem6z+Eb0stVrM69Beco0Y5kZpnhfmY/EtBwL/PIWJBAJ A==;
X-CSE-ConnectionGUID: vlAYfBplQICRq2SSRoEk1g==
X-CSE-MsgGUID: tasD77zNTby9kpWvpGgJHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5101212"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5101212"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:39:54 -0800
X-CSE-ConnectionGUID: Esv3UItqT/O6/iSt7wFr0w==
X-CSE-MsgGUID: 4/GMQk4oR6Ox/x5+Qt0SSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13814366"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.149])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 04:39:52 -0800
Date: Wed, 2 Dec 2026 13:39:48 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Krzysztof Karas <krzysztof.karas@intel.com>
Cc: igt-dev@lists.freedesktop.org, Andi Shyti <andi.shyti@linux.intel.com>, 
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>, 
 Krzysztof Niemiec <krzysztof.niemiec@intel.com>
Subject: Re: [PATCH i-g-t 1/2] tests/intel/gem_userptr_blits: Ensure memory
 requirements can be satisfied
Message-ID: <jikrtudemulii5eiwl5v3dotktjly6t4p4e5tgi2m3sncmkxkb@kb4a4h5atnwq>
References: <20261202100746.785372-1-krzysztof.karas@intel.com>
 <20261202100746.785372-2-krzysztof.karas@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202100746.785372-2-krzysztof.karas@intel.com>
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

On Wed, Dec 02, 2026 at 10:07:45AM +0000, Krzysztof Karas wrote:
> Currently, test_coherency() may require up to 150% of total
> RAM causing SKIPs. This is happening because the buffer count
> may be set to 3/4 of memory and then doubled when passed to
> igt_require_memory() in test_coherency() function.
> 
> Detect this condition and reduce the number of used buffers
> to fit into available memory.
> 
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17433
> Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
> ---
>  tests/intel/gem_userptr_blits.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/tests/intel/gem_userptr_blits.c b/tests/intel/gem_userptr_blits.c
> index d8d227100..6d4c09da8 100644
> --- a/tests/intel/gem_userptr_blits.c
> +++ b/tests/intel/gem_userptr_blits.c
> @@ -1719,8 +1719,16 @@ static int test_coherency(int fd, int count)
>  	uint32_t *cpu, *cpu_val;
>  	uint32_t *gpu, *gpu_val;
>  	uint32_t start = 0;
> +	uint64_t avail_ram;
>  	int i, ret;
>  
> +	avail_ram = igt_get_avail_ram_mb();
> +
> +	if (count > avail_ram * 3 / 8) {
> +		igt_info("Reducing buffer count to fit inside available RAM\n");
> +		count = avail_ram * 3 / 8;
> +	}

Looking at commit 863c0730f3aa695f2e968e1f38e0f36c4f8af310 I got
impression we want to enter swap for eviction.

I may be wrong but for this particular case buffer count should
be bigger than RAM size / buffer size (for example RAM + SWAP/3
/ buffer size if it exists). Otherwise we don't have eviction at all.

--
Zbigniew

> +
>  	igt_info("Using 2x%d 1MiB buffers\n", count);
>  	igt_require_memory(2*count, sizeof(linear), CHECK_RAM);
>  
> -- 
> 2.34.1
> 
