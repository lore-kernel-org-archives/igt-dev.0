Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256FB606A32E
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 08:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NUqcK+iX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D076910EB01;
	Mon, 14 Dec 2026 08:00:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ADBD10EB01
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 07:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797235184; x=1828771184;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=UKqMGzm5M2Nx7THwrEcYPi+IC7nspCmToxaqXYTjzZk=;
 b=NUqcK+iXoyTmktTmXpOq9vsauRypnvjpbYyELJ+0PHs3eBo57DoH8U95
 k+G91Cy0subPttbHMtAFe11siyDRWPelSBich1GBIdA+P8TYSk/R74n7e
 7myy1J9LtB3nB2Q0YPDzgaeGpScDgPNV9R2EdhSgqAzIbS0Zo46havcC8
 a0A2PGu0t7xrQtcQKPHwIe6uo/f3kfNbEIeKB6EH+yvOVrfWf1iwbP0NI
 aVvOOoD6gJ4fPZ/Og2TEiZYpRiKSmXP+hzRLseBfosvglQ+iI4kjoRqf2
 8yufgx0RyqwuQfjcSPVQ8B2KIqM8LpyCv3ONXmXnk/HYAl4IFCrU5ue2b g==;
X-CSE-ConnectionGUID: 10XwEq+ySt2qnPHP3Rt+HQ==
X-CSE-MsgGUID: M4gquHWRSzKU3P/2R0YKZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6134466"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6134466"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:59:44 -0800
X-CSE-ConnectionGUID: AfP4cBLQRy2QZ6HZ7m+pEw==
X-CSE-MsgGUID: R52mAfttSti/LZIhP6MGNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18195850"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.138])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:59:42 -0800
Date: Mon, 14 Dec 2026 08:59:39 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH 01/16] lib/gpgpu_shader: remove VRT dependency in EOT
 shader
Message-ID: <twntuvbjpcvcpvs3ff7matjmxdizforajmwvmayuzc4lgwb24s@m3m6asbdvf3o>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-1-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211-xe3p_lib_changes-v1-1-93a5a8f34274@intel.com>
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

On Fri, Dec 11, 2026 at 03:30:53PM +0100, Andrzej Hajda wrote:
> r112+ HW workaround is required only for xe and xe2 platforms,
> on the other side variable registers (VRT) are present since xe3.
> So for xe3 we can drop the workaround. It allows to remove VRT dependency.
> While at it the code can be simplified.
> 
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
> ---
>  lib/gpgpu_shader.c                          | 24 +++++++++------------
>  lib/gpgpu_shader.c.gen.iga64_codes.c        | 33 +++++------------------------
>  tests/intel/xe_exec_sip.c                   |  2 +-
>  tests/intel/xe_exec_sip.c.gen.iga64_codes.c |  2 +-
>  4 files changed, 17 insertions(+), 44 deletions(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index e153c362f3a7..c0f7214e4874 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -579,24 +579,20 @@ void gpgpu_shader__nop(struct gpgpu_shader *shdr)
>   */
>  void gpgpu_shader__eot(struct gpgpu_shader *shdr)
>  {
> -	if (shdr->vrt == VRT_96)
> -		emit_iga64_code(shdr, eot_vrt, R"(
> -(W)	mov(8)		r80.0:ud	r0.0<8;8,1>:ud
> -(W)	send.gtwy(8)	null		r80	src1_null	0	0x02000000	{EOT}
> -		)");
> -	else
> -		emit_iga64_code(shdr, eot, R"(
> +	emit_iga64_code(shdr, eot, R"(
> +#if GFX_VER >= 3500
> +(W)	sendg.gtwy(1)	null		r0:1	null		0x0		{EOT}
> +#elif GFX_VER >= 3000
> +(W)	send.gtwy(8)	null		r0	null		0		0x02000000	{EOT}
> +#elif GFX_VER >= 1250
> +// On xe1-2 platforms only r112+ registers can be used for EOT, bspec: 56815(xe2), 47443(xe)
>  (W)	mov(8)		r112.0:ud	r0.0<8;8,1>:ud
> -#if GFX_VER < 1250
> -(W)	send.ts(16)	null		r112	null		0x10000000	0x02000010	{EOT,@1}
> -
> -#elif GFX_VER <= 3000
>  (W)	send.gtwy(8)	null		r112	src1_null	0		0x02000000	{EOT}
> -
>  #else
> -(W)	sendg.gtwy(1)	null		r0:1	null:0		0x0		{EOT}
> +(W)	mov(8)		r112.0:ud	r0.0<8;8,1>:ud
> +(W)	send.ts(16)	null		r112	null		0x10000000	0x02000010	{EOT,@1}
>  #endif
> -		)");
> +	)");
>  }
>  
>  /**
> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
> index f70e62f2cc34..18ad7e5fb34f 100644
> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS fdc82d36ed261f1600eee32c6f881a54
> +#define MD5_SUM_IGA64_ASMS 5d2c3c78d62dc5f3fa13ae55aa5a464c
>  
>  struct iga64_template const iga64_code_read_a64_d32[] = {
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
> @@ -847,10 +847,12 @@ struct iga64_template const iga64_code_jump[] = {
>  };
>  
>  struct iga64_template const iga64_code_eot[] = {
> -	{ .gfx_ver = 3500, .size = 8, .code = (const uint32_t []) {
> -		0x800c0061, 0x70050220, 0x00460005, 0x00000000,
> +	{ .gfx_ver = 3500, .size = 4, .code = (const uint32_t []) {
>  		0x8000c033, 0x00000001, 0x3000000c, 0x00000000,
>  	}},
> +	{ .gfx_ver = 3000, .size = 4, .code = (const uint32_t []) {
> +		0x800cc031, 0x00000004, 0x3000000c, 0x00000000,
> +	}},
>  	{ .gfx_ver = 2000, .size = 8, .code = (const uint32_t []) {
>  		0x800c0061, 0x70050220, 0x00460005, 0x00000000,
>  		0x800f2031, 0x00000004, 0x3000700c, 0x00000000,
> @@ -875,31 +877,6 @@ struct iga64_template const iga64_code_eot[] = {
>  	}}
>  };
>  
> -struct iga64_template const iga64_code_eot_vrt[] = {
> -	{ .gfx_ver = 2000, .size = 8, .code = (const uint32_t []) {
> -		0x800c0061, 0x50050220, 0x00460005, 0x00000000,
> -		0x800f2031, 0x00000004, 0x3000500c, 0x00000000,
> -	}},
> -	{ .gfx_ver = 1270, .size = 12, .code = (const uint32_t []) {
> -		0x80030061, 0x50050220, 0x00460005, 0x00000000,
> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x80034031, 0x00000004, 0x3000500c, 0x00000000,
> -	}},
> -	{ .gfx_ver = 1260, .size = 8, .code = (const uint32_t []) {
> -		0x800c0061, 0x50050220, 0x00460005, 0x00000000,
> -		0x800f2031, 0x00000004, 0x3000500c, 0x00000000,
> -	}},
> -	{ .gfx_ver = 1250, .size = 12, .code = (const uint32_t []) {
> -		0x80030061, 0x50050220, 0x00460005, 0x00000000,
> -		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x80034031, 0x00000004, 0x3000500c, 0x00000000,
> -	}},
> -	{ .gfx_ver = 0, .size = 8, .code = (const uint32_t []) {
> -		0x80030061, 0x50050220, 0x00460005, 0x00000000,
> -		0x80039031, 0x00000004, 0x3000500c, 0x00000000,
> -	}}
> -};
> -
>  struct iga64_template const iga64_code_nop[] = {
>  	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
>  		0x00000060, 0x00000000, 0x00000000, 0x00000000,
> diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
> index e9909b9bff29..fc575cb45589 100644
> --- a/tests/intel/xe_exec_sip.c
> +++ b/tests/intel/xe_exec_sip.c
> @@ -119,7 +119,7 @@ static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
>  		gpgpu_shader__write_on_exception(shader, SHADER_CANARY2, 1, 0,
>  						 ILLEGAL_OPCODE_ENABLE, expected_cr0_bit);
>  		emit_iga64_code(shader, xe_exec_sip_illegal, R"(
> -		illegal
> +	illegal

Noise.

Rest looks good. Remove this and add my:

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

>  		)");
>  		/* SIP should clear exception bit, negative check */
>  		gpgpu_shader__write_on_exception(shader, SHADER_CANARY2, 0, 0,
> diff --git a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> index 5c3a7851304a..0c4ac68703ba 100644
> --- a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> +++ b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS 455f26a95f552163a71eac70cf8cbd3f
> +#define MD5_SUM_IGA64_ASMS fdb3ae17244425efcb12e3fda0679efa
>  
>  struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
>  	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
> 
> -- 
> 2.55.0
> 
