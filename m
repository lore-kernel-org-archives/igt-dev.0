Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60E3606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bdxTLT2T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77C7310E0F0;
	Tue, 15 Dec 2026 08:37:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5B9210E5E3
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 08:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797323752; x=1828859752;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=bhmFrBXFDgbG2Lf1lsxuWPtPH7bZ9QElApziu+xU8IE=;
 b=bdxTLT2TpS/PGtQd/h5Ydi8AHHxbSScKkbsvFOxJmivcEVN7PjboHdd5
 BHVzz1t7t2j8o/uL1eGFH8QkJbMmzRwnVLS/xp6ActSzaaYh811w0w/sr
 h8IxqWSvoJxGAtQCIXn3opzvT/CpZ36NFuPwXvJWXvs3kaaY+zMt4x7lC
 3wP2RLwc8g2UyP82oIlJ4KKs5nCGWTnoHDwB5JWN+s3gVDe2IYO2Al8F1
 RiMxsotuuWaG0FfsibCjI2xY4DJgKHluHAGhAw3bdgkcv+ZXTyjmNVWzm
 yfBmN3+2fpuJKgggiCFTHfqZz+L06THXBcuzK4wzlADHi/UPat8Cktu02 g==;
X-CSE-ConnectionGUID: 4NzZ+FLHT/2wP+QcG0nI2w==
X-CSE-MsgGUID: 87fVNMO8Tue8WHpkM70G3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6365174"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6365174"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:35:52 -0800
X-CSE-ConnectionGUID: wv5RAXv7TSuu3SgoGbW5TA==
X-CSE-MsgGUID: f6ObfizOReu2fQdllobS+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18903695"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.79])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:35:51 -0800
Date: Tue, 15 Dec 2026 09:35:48 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>,
 Kolanupaka Naveena <kolanupaka.naveena@intel.com>
Subject: Re: [PATCH 10/16] lib/gpgpu_shader: Define breakpoint bit as a macro
Message-ID: <tqa3epgw5cna3bie7fzimhksfdaocjrnjbo7oo27vad2fh44ks@lepzwb5sdx4k>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-10-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-xe3p_lib_changes-v1-10-93a5a8f34274@intel.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 03:31:02PM +0100, Andrzej Hajda wrote:
> From: Kolanupaka Naveena <kolanupaka.naveena@intel.com>
> 
> Introduce a macro to improve code maintainability.
> 
> Signed-off-by: Kolanupaka Naveena <kolanupaka.naveena@intel.com>

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> ---
>  lib/gpgpu_shader.c | 2 +-
>  lib/gpgpu_shader.h | 2 ++
>  2 files changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index c2742c3c6106..74e2796c2ee8 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -504,7 +504,7 @@ uint32_t gpgpu_shader__get_max_threads_in_tg(struct gpgpu_shader *shdr)
>  void gpgpu_shader__breakpoint_on(struct gpgpu_shader *shdr, uint32_t cmd_no)
>  {
>  	igt_assert(cmd_no < shdr->size / 4);
> -	shdr->instr[cmd_no][0] |= 1<<30;
> +	shdr->instr[cmd_no][0] |= GENISA_BF_DBG_EXCEPTION;
>  }
>  
>  /**
> diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
> index 8c90221124c0..4b343799f709 100644
> --- a/lib/gpgpu_shader.h
> +++ b/lib/gpgpu_shader.h
> @@ -10,6 +10,8 @@
>  #include <stdint.h>
>  #include <stdlib.h>
>  
> +#define GENISA_BF_DBG_EXCEPTION		REG_BIT(30)
> +
>  struct intel_bb;
>  struct intel_buf;
>  
> 
> -- 
> 2.55.0
> 
