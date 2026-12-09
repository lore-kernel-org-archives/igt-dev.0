Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B43606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 07:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AMvhadxL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02F0910FF99;
	Wed,  9 Dec 2026 07:16:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B333F10FF99
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 07:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796800523; x=1828336523;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=t/RJHCDjOLmCBSh6iicibHqrMJ2z3TOw1JFuOouDLAw=;
 b=AMvhadxL4jF0ctnQFguJ7sdEfEfvmCDAbnxVGBuMhcbe4q2+2zdTISuW
 jS4XisVvP5h+EnNCszxW36iFk+3XzJ23iHQ2iq1G9FpZ4GcCSIdfFllnW
 pcdsuw35QfxIrC8lXQLSEvF6Xjj+QASjcrf4SdzeCvrImwL0lzHhGhITT
 mtZa/hygOxPLfewfnMd6aVfDb3a31V/c13jbVD755YzxMbO3raAJI8rjB
 DvA8RNt0HFpfj669HXM2fvFIoeYZ0EonebVJhGpnbkhSOCdPs+LcR9jaT
 w3FjV+ofT117jaEmeo7QmYl5YN/lM99ySkhu6aw8Ysi+8lV8ttYwVaKY3 Q==;
X-CSE-ConnectionGUID: FPPe/A39RlWm5zjiO407Sg==
X-CSE-MsgGUID: JXs9jn0bSFmz4UwJQCtH9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5767286"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5767286"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:15:23 -0800
X-CSE-ConnectionGUID: xDjRwvSyQliT05zHP4i5vg==
X-CSE-MsgGUID: CM4RL47JSlKTtuhQ1Jz8ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15707838"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.26])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:15:22 -0800
Date: Wed, 9 Dec 2026 08:15:19 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH 3/8] lib/gpgpu_shader: replace igt_require with
 igt_assert in emit_iga64_code
Message-ID: <rqexiqghmbj5xcl734qbtyx5ynjynjhfaiq7scl7webwpnc77a@7hjoqalevjkj>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
 <20261207-xe_exec_sip_xe3p-v1-3-245f870905be@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-3-245f870905be@intel.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 05:44:34PM +0100, Andrzej Hajda wrote:
> In case emit_iga64_code is used multiple times in the test, igt_require
> spams debug log with redundant messages.
> Replacing it with assert allows to keep the log smaller.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> 
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
> ---
>  lib/gpgpu_shader.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index cf37d6c9a7c4..17b59c5aa04a 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -46,8 +46,7 @@ __emit_iga64_code(struct gpgpu_shader *shdr, struct iga64_template const *tpls,
>  {
>  	uint32_t *ptr;
>  
> -	igt_require_f(shdr->gfx_ver >= SUPPORTED_GFX_VER,
> -		      "No available shader templates for platforms older than XeLP\n");
> +	igt_assert(shdr->gfx_ver >= SUPPORTED_GFX_VER);
>  
>  	while (shdr->gfx_ver < tpls->gfx_ver)
>  		tpls++;
> 
> -- 
> 2.55.0
> 
