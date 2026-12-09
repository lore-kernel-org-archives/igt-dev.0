Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0970606A336
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 07:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9Ss6wBE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B6C810FF99;
	Wed,  9 Dec 2026 07:14:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADECE10FCC3
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 07:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796800377; x=1828336377;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=FF8HLlh2DwvpOgwGTjoiNfWK4w3W1UzAUG3/NqAF8B0=;
 b=j9Ss6wBEEVEsnG87+qYRegiLR3InioEJIRu+hxvLBI8bufY5goH/Vap7
 6z7TXG/uLNlDPo8GtcsOFrwe19xFVIj8m8QPQ4Y+EnTpCHwL1e8f8TjXV
 xMLp3khzCM6JC2pFe0Um29NMkIJ7KtXJJOcqfW0wHPUoOR9a4Hbcpk2c6
 W4M9WsaXnB8SMWptleRVzDsSmdSjC5LdH4lySMdTieKXAbmHEVDquk2Az
 OA7VShDhJ/c1vV/bZGpe9kBxjsvP3R/c6elwInti4E/ckWAaeyWkzmFWT
 OI6s3X58fBfzBY7j53W/60Pbd7X0fL8mN+MwuqYJjlsoInk3V3YGEhYlH g==;
X-CSE-ConnectionGUID: 2VkBk3IyT4udoluSnV4f+g==
X-CSE-MsgGUID: F4ky1wL7TNKPxpBch0gByg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5765687"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5765687"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:12:56 -0800
X-CSE-ConnectionGUID: 4JhEHc3JRS+h/Be8LcF1nw==
X-CSE-MsgGUID: azetTMsuRa2/fSfrmlsL0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15329782"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.26])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:12:54 -0800
Date: Wed, 9 Dec 2026 08:12:52 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH 2/8] lib/gpgpu_shader: calculate maximum number of
 concurrent threads
Message-ID: <ycmzf3tker52p6wr3cq4fqeafj7gpwxol5q7qwoui3tdp7o6ov@bmnyf7fh44ty>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
 <20261207-xe_exec_sip_xe3p-v1-2-245f870905be@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-2-245f870905be@intel.com>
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

On Mon, Dec 07, 2026 at 05:44:33PM +0100, Andrzej Hajda wrote:
> Newer hardware requires that maximum number of concurrent threads passed
> to COMPUTE_WALKER2 is not greater than number of physical threads.
> 
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> ---
>  lib/gpgpu_shader.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index 32a777c519da..cf37d6c9a7c4 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -254,7 +254,8 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
>  	/* Inline data is at 32th dword of COMPUTE_WALKER_2 */
>  	inline_data = intel_bb_ptr(ibb) + 4 * 32;
>  	/* Pass a value of "SIMD_SIZE(16) * x_dim" as the argument for width */
> -	xe3p_emit_compute_walk2(ibb, 0, 0, x_dim * 16, y_dim, &idd, x_dim * y_dim, NULL);
> +	xe3p_emit_compute_walk2(ibb, 0, 0, x_dim * 16, y_dim, &idd,
> +				xe_query_eu_thread_count(ibb->fd, 0), NULL);
>  	fill_inline_data(inline_data, xe_canonical_va(ibb->fd, target->addr.offset), target, x_dim);
>  
>  	intel_bb_out(ibb, MI_BATCH_BUFFER_END);
> 
> -- 
> 2.55.0
> 
