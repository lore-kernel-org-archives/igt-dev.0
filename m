Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FECA606A333
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 18:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R8sYkpA6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 569E810E9F1;
	Thu,  3 Dec 2026 18:06:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5D5C10EA73
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 18:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796321104; x=1827857104;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=JPM/61YGxudAyVc4p/RpcG82Ve6g0fuBMKMD5Q3LPg8=;
 b=R8sYkpA6b9AGFY6sDQ+21quAil8pcLn/nL/is2A7O3DWkvRMmN+txrNR
 pEd59EHHOFI03lc3uuTxO7RyiGytxuqNggQ3aX1lQYeeesWp2XrKzp+1R
 Ytu3H/GfiPxPDYROTmGV5ny54vlvG6pGcXmAW+WBng5+rqIquRdMim1Hd
 Ejl1CU47GWCIX7vHSKoMiYCQtxHzXJQAh33PUKu3jFiZlqNz7nkou+/rI
 zLNRNKJDgvt+A6Vo1DN2O6LCXODOiVQVNuo2BVBe67iwaFDO72n8yRwoK
 TAvQZ9uKHWpIsaskdtu+Msee397zDmSd4905mxaJRAlib4lqDr5p6nNST Q==;
X-CSE-ConnectionGUID: oAVUzYI3TiioTxAYRuJQDw==
X-CSE-MsgGUID: Ll1LLrgxRdyKKXqlHmyq3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5194921"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5194921"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:05:01 -0800
X-CSE-ConnectionGUID: EUadyqfqRL+5O83hdBRiyQ==
X-CSE-MsgGUID: hfsn8aW3R7qYlPk813/waw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14154055"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:05:00 -0800
Date: Thu, 3 Dec 2026 19:04:56 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t] lib/intel_chipset: Check pci device class for
 default device
Message-ID: <iid7uurcfq5dtjnwiw3m3wqd6nfztx6exo4jrzisd3ns7ctrax@ulfruziovnsn>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 igt-dev@lists.freedesktop.org
References: <20261203172547.1445863-2-zbigniew.kempczynski@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203172547.1445863-2-zbigniew.kempczynski@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zbigniew,
On 2026-12-03 at 18:25:47 +0100, Zbigniew Kempczyński wrote:
> Integrated Intel GPU devices are wired to 00:02.0 PCI BDF. On VMs
> where device is passed via PCI passthrough 00:02.0 might not point
> to GPU device. For example it may be Intel network device so BDF
> and vendor matches. It may be surprising when using intel_reg because
> no error occurs but it accesses network instead GPU MMIO. Take into
> account device class and use iterator if default device is not a GPU.
> 
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  lib/intel_chipset.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/lib/intel_chipset.c b/lib/intel_chipset.c
> index 283ee4a066..da20140e15 100644
> --- a/lib/intel_chipset.c
> +++ b/lib/intel_chipset.c
> @@ -83,7 +83,8 @@ static struct pci_device *intel_pci_device_by_class(unsigned int class)
>  	/* Grab the Intel device. Try the canonical slot first, then
>  	 * walk the entire PCI bus for a matching device. */
>  	pci_dev = pci_device_find_by_slot(0, 0, 2, 0);
> -	if (pci_dev == NULL || pci_dev->vendor_id != 0x8086) {
> +	if (pci_dev == NULL || pci_dev->vendor_id != 0x8086 ||
> +			pci_dev->device_class >> 16 != class) {
>  		struct pci_device_iterator *iter;
>  		struct pci_id_match match;
>  
> -- 
> 2.43.0
> 
