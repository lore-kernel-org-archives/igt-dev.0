Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99361606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 17:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ngSOQw5T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46EC310E7C8;
	Tue,  8 Dec 2026 17:56:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 617FB10E791
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 17:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796752540; x=1828288540;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=ALTnuhxHPkIoxXeu0tQNCwVUglrNkjtPgpV+k0J3hBk=;
 b=ngSOQw5TS3vUas7YsenUkEuKs3AyUtJV5Ixqe+LiB1/3kwdn0gobI1Vl
 EibYdeni5oS6p4vGL6HSlpkmLdoCm5u7mD2e3g5Zb1HTSYr1rIDgE9NlL
 u7JsRRNq/+S6V1OU6OL5HKtWmUUZRdEaR1u13ZGVmr9E8ksQ38OPwvpib
 4ogA7vxrl18tNKLZWfeqv6nmf7kO/cgdYUcJuWsax8Svah98/dAGwhE8S
 OWGr1Su7ofBiu095UL8C7/dhyL+KbLwGtWSr7TRVdbwdN3QjUK2tDL7Jm
 IwQhsF4oK7wACe9y6WONFb5N9Tl8ZfpCWy4/C+Imii7d597kemTFZeBHW Q==;
X-CSE-ConnectionGUID: yR7qheBMRdiTmQi+XcdQVw==
X-CSE-MsgGUID: gJM9Y/27RBmAoGsTX0a3hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5632719"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5632719"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 09:55:32 -0800
X-CSE-ConnectionGUID: IXoaJLh3Qe+YACmi5nvYKw==
X-CSE-MsgGUID: OSNFUTvbSGKcl8S9iXA4fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15054054"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.252])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 09:55:29 -0800
Date: Tue, 8 Dec 2026 18:55:28 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Subject: Re: [PATCH i-g-t v3] tools/intel_gpu_top: Create fall through for
 VMs with passthrough
Message-ID: <uvynjkjy6cystzq4ispz5saxrckzrwmw2y3caceugq25tk5mw4@lbooezzboe2v>
References: <20261208142222.139621-1-kamil.konieczny@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208142222.139621-1-kamil.konieczny@linux.intel.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:22:22PM +0100, Kamil Konieczny wrote:
> When using Virtual Machine/QEMU with passthrough, the iGPU could
> be undetected or the GPU device could have simple 'i915' name,
> instead of 'i915:BDF'. Create a fall through for such cases so
> intel_gpu_top can work on VMs.
> 
> v2: add missing free, change description and subject (Kamil)
> v3: fix typo and use /sys/devices/ (Sebastian)

I've tried this on vm with vfio and i915 but on 7.3.0 kernel.
If older kernels expects pmu_device == "i915_0000_00_04.0"
(remapped 00:02.0 -> 00:04.0) it will work, so you can add my

Reviewed-by/Tested-by.

I would rephrase commit a bit to distinguish these two cases.

--
Zbigniew

> 
> Cc: "Zbigniew Kempczyński" <zbigniew.kempczynski@intel.com>
> Cc: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> Closes: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/work_items/191
> Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> ---
>  tools/intel_gpu_top.c | 24 ++++++++++++++++++++----
>  1 file changed, 20 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
> index 027041684..6155272eb 100644
> --- a/tools/intel_gpu_top.c
> +++ b/tools/intel_gpu_top.c
> @@ -2331,6 +2331,25 @@ static char *tr_pmu_name(struct igt_device_card *card)
>  	return device;
>  }
>  
> +static char *get_pmu_device(struct igt_device_card *card)
> +{
> +	char *pci_slot_name = card->pci_slot_name;
> +
> +	if (pci_slot_name[0] && !is_igpu_pci(pci_slot_name)) {
> +		char buf[128], *pmu_device;
> +		int ret;
> +
> +		pmu_device = tr_pmu_name(card);
> +		ret = snprintf(buf, sizeof(buf), "/sys/devices/%s/events", pmu_device);
> +		if (ret > 0 && ret < sizeof(buf) && !access(buf, F_OK))
> +			return pmu_device;
> +
> +		free(pmu_device);
> +	}
> +
> +	return strdup("i915");
> +}
> +
>  static void interactive_stdin(void)
>  {
>  	struct termios termios = { };
> @@ -2757,10 +2776,7 @@ int main(int argc, char **argv)
>  		goto exit;
>  	}
>  
> -	if (card.pci_slot_name[0] && !is_igpu_pci(card.pci_slot_name))
> -		pmu_device = tr_pmu_name(&card);
> -	else
> -		pmu_device = strdup("i915");
> +	pmu_device = get_pmu_device(&card);
>  
>  	codename = igt_device_get_pretty_name(&card, false);
>  
> -- 
> 2.55.0
> 
