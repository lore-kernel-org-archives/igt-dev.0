Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971ED606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cyFctUuY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FDD5113402;
	Fri, 11 Dec 2026 14:09:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D73F113402
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796998079; x=1828534079;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=04bCIMay10r70vIgnFIQq6cHs09/5x9i+bqWyA39wd8=;
 b=cyFctUuYzeF5GBHP05kBWdaFMTEtDzpkouGBO97f3twXT4ae6CNvebf2
 2YqSifbz2v0vGM1h/MLSZuKrdR3p6R6T3eUfw+wYGtW5/iZrNQgYsKV3k
 i/bSmFNwkq3cjTM0+t6v/RTiJ2k8YCniYSHIUORusC5qlAHvwmQ0duU9X
 BZCCiKP1ZBaKegQ1Yw/uEGtM94ke7v9ip+/DCr/dVi8NNngKLTM2hGrvJ
 xXbq+gGrmq1vLzONNBBoJjXs/Tn0+GJZPztWDpKI308ig3thDYkbj543r
 Gm+psVbRler4ibzCN0YEK1oZt/HVJsIozYN5XRw8iCpG7BC2uWI9UKhW2 A==;
X-CSE-ConnectionGUID: fCdg5sJzTsqTf9iuM4Wg/g==
X-CSE-MsgGUID: cQ325rZbQAu+N52BpYSBvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6136817"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6136817"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:07:55 -0800
X-CSE-ConnectionGUID: fpKUkefIRQCZlKDiIURWWg==
X-CSE-MsgGUID: 2k+G9l6VREO2ZUWWlfg+RQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15774606"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:07:53 -0800
Date: Fri, 11 Dec 2026 15:07:50 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Cc: igt-dev@lists.freedesktop.org, Pawel Sikora <pawel.sikora@intel.com>
Subject: Re: [PATCH i-g-t] lib/igt_amd: Convert doc comments to gtk-doc format
Message-ID: <3jnvybypjffj2mmzp2gian6gc3a72w5xlwt3gwzyl35fu4nyde@uawyuwd5dljc>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>, igt-dev@lists.freedesktop.org,
 Pawel Sikora <pawel.sikora@intel.com>
References: <20261209102604.1931-1-lmamrikishvili01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209102604.1931-1-lmamrikishvili01@gmail.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luka,
On 2026-12-09 at 10:26:03 +0000, Luka Mamrikishvili wrote:
> Many doc comments in igt_amd.c use Doxygen syntax (@brief, @param,
> @return) or put a short description on the symbol line, which gtk-doc
> can't parse and building docs reports as "Symbol name not found at
> the start of the comment block". Convert doc comments to the gtk-doc
> layout: symbol line, parameters, description, then Returns.
> 
> While at it, fix a few errors/typos in the existing comments:
> - igt_amd_trigger_hotplug was documented as igt_amd_trigger_hotplut
> - is_dp_dsc_supported() and is_dp_fec_supported() documented a
>   @display parameter they don't have; document @connector_name instead
> - igt_amd_output_has_odm_combine_segments() described the dsc entry
>   instead of odm_combine_segments
> - typos in igt_amd_get_subvp_status() parameter descriptions
> 
> No functional changes. This removes all "Symbol name not found" and
> "Parameter description missing" warnings for igt_amd.c from the
> igt-gpu-tools-doc build.
> 
> Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
> Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
> ---
>  lib/igt_amd.c | 287 ++++++++++++++++++++++++++++++++++++--------------
>  1 file changed, 209 insertions(+), 78 deletions(-)

Add to cc a few developers contributing to this lib, for example
you can use:
git log -- path/to/file.c

Also consider adding Vitaly to cc.

If there is a gitlab work item for this, please consider to add
a link to it.

> 
> diff --git a/lib/igt_amd.c b/lib/igt_amd.c
> index ba1cfabcf..f947aa65f 100644
> --- a/lib/igt_amd.c
> +++ b/lib/igt_amd.c
> @@ -251,12 +251,14 @@ bool igt_amd_is_tiled(uint64_t modifier)
>  }
>  
>  /**
> - * @brief generic helper to check if the amdgpu dm debugfs entry defined
> + * amd_has_debugfs:
> + * @drm_fd: DRM file descriptor
> + * @interface_name: The debugfs interface entry name with prefix "amdgpu_"
> + *
> + * Generic helper to check if the amdgpu dm debugfs entry is defined.
>   *
> - * @param drm_fd DRM file descriptor
> - * @param interface_name The debugfs interface entry name with prefix "amdgpu_"
> - * @return true if <debugfs_root>/interface_name exists and defined
> - * @return false otherwise
> + * Returns: true if <debugfs_root>/interface_name exists and is defined,
> + * false otherwise.
>   */
>  static bool amd_has_debugfs(int drm_fd, const char *interface_name)

Hmm, do amd uses its own markup system? This is a local function
it should not clobber global doc and yes, imho this should be
fixed.

Regards,
Kamil

[cut]
