Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381E2606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 14:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DIPSkV7f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC95C10E869;
	Tue, 29 Dec 2026 14:33:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A734410E6A6
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 14:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798554738; x=1830090738;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=mevquli8qXhnZiEZsc3Yc+GBTYaZCkcoSf7QV8qONVA=;
 b=DIPSkV7f9h+LcKrS5+kplcTlZMn/0tVLRsLQNCmZIFEbxdEQJ2Cq96G6
 WHRsap12lnL3ZEkruwjI4AxxP5uxGCV2JfO8vlHxLNIwHdX4ZVvkwURIo
 fzLHNI7tnHt7TEVTbcr/sJXB0jgtkWq46aJ+ZS76s7gAZJcdcRiRnDgAg
 mALBsGX7al7EL9UfjrpaCZ4lGfPWrWQK6nwt0vuPd9Slp+SrPkCHZuTIt
 hgEXl2PxTrHEXhQIeJZauyDQ47ZTnJKrZZHdT0Mu/OM+7sA/Jfd/ws8XS
 KpgVdN129BZLh2s292EWBgGiFSZQdkbn2uEz1W+DV9NLULNubwdJxHbcl g==;
X-CSE-ConnectionGUID: TF/dFyrJReKw1IPAdbIwnA==
X-CSE-MsgGUID: QS1IFzTSTySsob3ctXHTdg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="2233922"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="2233922"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:32:18 -0800
X-CSE-ConnectionGUID: W+yc/KzmSNi5PHbQ6UNszw==
X-CSE-MsgGUID: 9VHcHdroQGiYy7D0szWarg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20236369"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:32:16 -0800
Date: Tue, 29 Dec 2026 15:31:59 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: himanshu.girotra@intel.com
Cc: igt-dev@lists.freedesktop.org, ramadevi.gandi@intel.com, 
 raag.jadav@intel.com
Subject: Re: [PATCH i-g-t] tests/intel/xe_pm: Clarify skip when Xe I2C device
 is missing
Message-ID: <nx4n6phxrpgyesa4lawby6ox26bfmie6sjlknrerg6ldw5jk2d@unlaczhvroth>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 himanshu.girotra@intel.com, igt-dev@lists.freedesktop.org,
 ramadevi.gandi@intel.com, raag.jadav@intel.com
References: <20261229083015.54785-1-himanshu.girotra@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229083015.54785-1-himanshu.girotra@intel.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi himanshu.girotra,
On 2026-12-29 at 14:00:15 +0530, himanshu.girotra@intel.com wrote:
> From: Himanshu Girotra <himanshu.girotra@intel.com>
> 
> The d3hot-i2c and d3cold-i2c subtests skip with a generic "file
> descriptor adapter_fd failed" message when the i2c_designware device is
> not present under the Xe PCI device. This happens on cards without an
> AMC, but also when the KMD was built without Xe I2C support (e.g. a
> kernel whose i2c-designware lacks the Intel Xe quirk), which makes the
> skip easy to overlook during triage.
> 
> Print the expected device path and the likely reasons instead.
> 
> Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>

Applied, thanks!


Regards,
Kamil

> ---
>  tests/intel/xe_pm.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/intel/xe_pm.c b/tests/intel/xe_pm.c
> index 543f46f5b..7490b8a4e 100644
> --- a/tests/intel/xe_pm.c
> +++ b/tests/intel/xe_pm.c
> @@ -870,7 +870,9 @@ static int find_i2c_adapter(device_t device, int sysfs_fd)
>  		 (device.pci_xe->domain << 16 | device.pci_xe->bus << 8 |
>  		  (device.pci_xe->dev << 3 | device.pci_xe->func)));
>  	adapter_fd = openat(sysfs_fd, adapter, O_RDONLY);
> -	igt_require_fd(adapter_fd);
> +	igt_require_f(adapter_fd >= 0,
> +		      "Xe I2C device %s not found (no AMC, or KMD built without Xe I2C support)\n",
> +		      adapter);
>  
>  	dir = fdopendir(adapter_fd);
>  	igt_assert(dir);
> -- 
> 2.53.0
> 
