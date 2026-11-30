Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD12A606A331
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TCFE0pj4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FF3D10E67B;
	Mon, 30 Nov 2026 10:20:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 783A410E67B
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 10:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796033956; x=1827569956;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=vi46V9X1Wx0xTAXofBO27bL1Dw8nkaykSFL8fkl5HHI=;
 b=TCFE0pj4dIpuKRLMm+zVeqwSTpNBvhaJsCW/UzSav4hKxwV5i0ut+qTG
 9vWg5fAxeiPj1zFRZlS9G7gWVlrrxtDzR9/E7jDoNPgYMrSB+I+sTmNzh
 4zPatsHeXYyEqox+fq2LpZ+1Fq966i2Bt/Ynh0WyPZNTXYODej0Gc1JOe
 eVZYCnUgM9tXIhdiEC8IPKDna1G0xrcLZ/5oCwtJtUwNSmCJQT7Sj1DZw
 R2CG671GK93L3p09UbC7Dp8CtkQF03NmCWFgYsJZTXDKc1dqbpuoR3H5c
 5gybBMFwVurSsVs6B8c+jjWWPd3lhaDeEpnqkoaYwCAH/GoP8ESDulswW w==;
X-CSE-ConnectionGUID: flckksTjTYKJ8ChRRLcNtA==
X-CSE-MsgGUID: 4z1EZ7huQGCwRItAoeA1VA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4879392"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4879392"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:19:15 -0800
X-CSE-ConnectionGUID: Td/H5270TdiAadl0oLreoA==
X-CSE-MsgGUID: h5J3uLKxSO+ehlZN1xnNYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13205879"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:19:12 -0800
Date: Mon, 30 Nov 2026 11:18:52 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Cc: igt-dev@lists.freedesktop.org, soham.purkait@intel.com, 
 riana.tauro@intel.com, anshuman.gupta@intel.com, raag.jadav@intel.com, 
 mallesh.koujalagi@intel.com, sk.anirban@intel.com
Subject: Re: [PATCH v2] drm-uapi/xe_drm: sync with kernel 69183b706206
Message-ID: <vdhgaor7jo3xl2jjivnajdmaa6q4x3otc3vxy4thj4ji2cy7nn@nci4ejbgv54t>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 igt-dev@lists.freedesktop.org, soham.purkait@intel.com, 
 riana.tauro@intel.com, anshuman.gupta@intel.com, raag.jadav@intel.com, 
 mallesh.koujalagi@intel.com, sk.anirban@intel.com
References: <20261127071423.2100739-1-ravi.kishore.koppuravuri@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127071423.2100739-1-ravi.kishore.koppuravuri@intel.com>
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

Hi Ravi,
On 2026-11-27 at 12:44:23 +0530, Ravi Kishore Koppuravuri wrote:
> Sync Xe drm uapi up to commit 69183b706206, this will bring
> following changes:
> 
> 69183b706206 ("drm/xe/uapi: Expose ban reason in EXEC_QUEUE_GET_PROPERTY_BAN")
> 88064894bcce ("drm/xe/vm: Add srcid to xe_vm_get_property_ioctl fault report")
> 3a8bfa1f2af7 ("drm/xe: Documentation: fix chars used for subsection")
> cdeb5e248de1 ("drm/xe/uapi: Add additional error components to xe drm_ras")
> 5150b57dacf9 ("drm/xe/uapi: Fix doc formatting and completeness in xe_drm.h")
> 96cc9d79df5f ("drm/xe/uapi: Fix code examples in xe_drm.h documentation")
> 4bd87e7c4d46 ("drm/xe/uapi: Fix kernel-doc cross-reference syntax in xe_drm.h")
> ea842c235828 ("drm/xe/uapi: Fix wrong names and references in xe_drm.h")
> 65d53c13d43b ("drm/xe/uapi: Fix grammar errors in xe_drm.h documentation")
> 3233db7682e7 ("drm/xe/uapi: Fix typos and spelling errors in xe_drm.h documentation")
> 
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v2:
>   - Synced the header by following the procedure described in IGT README.md (Kamil)
> ---
>  include/drm-uapi/xe_drm.h | 245 +++++++++++++++++++++-----------------
>  1 file changed, 135 insertions(+), 110 deletions(-)
> 

Applied, thanks!


Regards,
Kamil

> diff --git a/include/drm-uapi/xe_drm.h b/include/drm-uapi/xe_drm.h
> index 5a96a7910..e8181da88 100644
> --- a/include/drm-uapi/xe_drm.h
> +++ b/include/drm-uapi/xe_drm.h
> @@ -83,6 +83,7 @@ extern "C" {
[cut]
