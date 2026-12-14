Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175C9606A33A
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 20:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gOlcfxZA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCF3110FA5F;
	Mon, 14 Dec 2026 20:43:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AEDDD10FA57
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 20:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280906; x=1828816906;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=W4QqYVMVTUFR+5Wd4oa06kgcQ/AVTWlNKA7L6CAS86s=;
 b=gOlcfxZAJK1JHdAXsJj0hvy+vPWL6qHA0YoWLS4pV8+MddAafVxJRItZ
 fV2ldZphUe+4jm53o6JEt1qZOEdvWV4Pw20wLL8lvn55JzUCdCubmCL0k
 t7c8GMkko68Z4iU6ZXVklzbZ6SKyAkn/ajo/Nbc/o1I8/uyt4WNQCSrUx
 /XWWWylunmSVCx93Uw0FMLKDWBWrK8ShYHiZM73aH9AR4fHwX52WfUnYI
 hpqehTy0NUnuhSYbIA1yit1VKZ3ldS3uFpcqyg0iS6o5fk/GTGefDIjWr
 RkxJedcBHOQv/fMe9Cko3RHmJXmyP41AFcM0WwRXW/Tk+x7VWgfMX9NVx w==;
X-CSE-ConnectionGUID: ccBO/8sMTGqbuGcXrLINLQ==
X-CSE-MsgGUID: tiF/sXh1Rt6bvhZwEA1PdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6319289"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6319289"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:41:45 -0800
X-CSE-ConnectionGUID: JmoViPJPR+Oc8DtFa5sYUg==
X-CSE-MsgGUID: 2rIRREPWQbiWs5p4S1fs/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16940738"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:41:44 -0800
Date: Mon, 14 Dec 2026 21:41:41 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH 13/16] lib/gpgpu_shader: do not add sync.nop after nop
 instruction
Message-ID: <ocs4jg6czyenjhbmsephfkpoaeifhdua6sf6vx3z4m4rw3s34m@intgaafu3q2u>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-13-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-xe3p_lib_changes-v1-13-93a5a8f34274@intel.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 03:31:05PM +0100, Andrzej Hajda wrote:
> Compiler sometimes adds synchronization instruction (sync.nop)
> at the end of the assembly snippet with default compilation
> options.
> We do not need this, and it can affect tests as they often assumes
> that nop snipped is single instruction.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> 
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
> ---
>  lib/gpgpu_shader.c                   | 1 +
>  lib/gpgpu_shader.c.gen.iga64_codes.c | 9 ++-------
>  2 files changed, 3 insertions(+), 7 deletions(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index 91c08ecc4c0d..b7730943beca 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -546,6 +546,7 @@ void gpgpu_shader__wait(struct gpgpu_shader *shdr)
>  void gpgpu_shader__nop(struct gpgpu_shader *shdr)
>  {
>  	emit_iga64_code(shdr, nop, R"(
> +#define IGA64_FLAGS ""
>  (W)	nop
>  	)");
>  }
> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
> index b7629e8c4b34..2cc983f688fc 100644
> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS db7c9b6abeeffb7891b54c2e682bdac1
> +#define MD5_SUM_IGA64_ASMS 4f1e48eeabe8e0bc36f9ca62f5db391c
>  
>  struct iga64_template const iga64_code_read_a64_d32[] = {
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
> @@ -753,13 +753,8 @@ struct iga64_template const iga64_code_eot[] = {
>  };
>  
>  struct iga64_template const iga64_code_nop[] = {
> -	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
> -		0x00000060, 0x00000000, 0x00000000, 0x00000000,
> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> -	}},
> -	{ .gfx_ver = 0, .size = 8, .code = (const uint32_t []) {
> +	{ .gfx_ver = 0, .size = 4, .code = (const uint32_t []) {
>  		0x00000060, 0x00000000, 0x00000000, 0x00000000,
> -		0x80000101, 0x00010000, 0x00000000, 0x00000000,
>  	}}
>  };
>  
> 
> -- 
> 2.55.0
> 
