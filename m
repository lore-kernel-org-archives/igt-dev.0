Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB89C606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 22:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j0ftT1ol
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70DF2112F55;
	Thu, 10 Dec 2026 22:04:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 327ED10ED96
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 22:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796940184; x=1828476184;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=jOmwYyMfgkMKcjZJm4Y0Y00pvi5F43w1X68ZS7mSdXg=;
 b=j0ftT1olCeyZilEM/iitJvfr6XXLywepIwMjAn4HaU8pLEVn1fmm+JEj
 4v7phgORgeOBabLiRjbDSPyb9E717dC1SRi6L6AfdVrAiqoMyIz/wlT37
 fOi8lhDMq5/YX5yke7iUZCnawM3hghN8OH6lpdcCqlpl3pJfPedA9Z/t2
 lmTl/kgYbdbC88XQrCFiPa40TjO40HZ6HYdlWWJakXhyGZRkeKb+t6ZjE
 TNXCZbllF/bMRR1L1TFyEZ2fihE1vXVOKs7DsiVdUJXLV7Q7bF9k737D5
 UbyRGYejOEBSN8+k5AQ5Fi9L+o6enwgEDw7JxOVZ8FuE3ueBXDAVp61J7 g==;
X-CSE-ConnectionGUID: l/DztdgfSEiGyKCTpv5+ig==
X-CSE-MsgGUID: iO176F0jR+WilNB3C/JQ4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5902754"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5902754"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:03:03 -0800
X-CSE-ConnectionGUID: tF3NNgR6TH62cEHv4DEYEA==
X-CSE-MsgGUID: ALcZix9QRpmQROA+sgbQug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17346060"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost)
 ([10.245.245.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:03:02 -0800
Date: Thu, 10 Dec 2026 23:02:59 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>,
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Subject: Re: [PATCH v2 5/8] lib/gpgpu_shader: remove explicit suppress
 breakpoint param
Message-ID: <jiolsuxp7ovn4udo62rhheunmnxaz753dehwhlhm3ykh4tgfr2@eami4iijfocd>
References: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
 <20261210-xe_exec_sip_xe3p-v2-5-73bd14f204a2@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210-xe_exec_sip_xe3p-v2-5-73bd14f204a2@intel.com>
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

On Thu, Dec 10, 2026 at 03:10:23PM +0100, Andrzej Hajda wrote:
> Remove explicit suppress breakpoint param, instead
> dynamically enable breakpoint suppression in sip code
> if breakpoint status is set.
> 
> Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
> ---
>  lib/gpgpu_shader.c                   | 23 ++++++-----------
>  lib/gpgpu_shader.c.gen.iga64_codes.c | 48 +++++++++++++++++++-----------------
>  lib/gpgpu_shader.h                   |  3 +--
>  tests/intel/xe_exec_sip.c            |  2 +-
>  4 files changed, 36 insertions(+), 40 deletions(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index 4f0396df3095..e153c362f3a7 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -877,28 +877,21 @@ void gpgpu_shader__write_on_exception(struct gpgpu_shader *shdr, uint32_t value,
>  /**
>   * gpgpu_shader__end_system_routine:
>   * @shdr: shader to be modified
> - * @breakpoint_suppress: breakpoint suppress flag
>   *
>   * Return from system routine. To prevent infinite jumping to the system
> - * routine on a breakpoint, @breakpoint_suppress flag has to be set.
> + * routine on a breakpoint suppress breakpoint.
>   */
> -void gpgpu_shader__end_system_routine(struct gpgpu_shader *shdr,
> -				      bool breakpoint_suppress)
> +void gpgpu_shader__end_system_routine(struct gpgpu_shader *shdr)
>  {
> -	/*
> -	 * set breakpoint suppress bit to avoid an endless loop
> -	 * when sip was invoked by a breakpoint
> -	 */
> -	if (breakpoint_suppress)
> -		emit_iga64_code(shdr, breakpoint_suppress, R"(
> -(W)	or(1)		cr0.0:ud	cr0.0:ud	0x8000:ud
> -		)");
> -
>  	emit_iga64_code(shdr, end_system_routine, R"(
> -(W)	and(1)		cr0.1:ud	cr0.1:ud	ARG(0):ud
> +(W)	mov(1)		f1.0:ud		0x0:ud

Ok, there's no risk on current shaders to interfere outside SIP shader.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> +(W)	and(1)(ne)f1.0	null:ud		cr0.1:ud	0x80000000:ud
> +(W&f1.0)or(1)		cr0.0:ud	cr0.0:ud	0x8000:ud
> +// clear all exceptions, except read only bit
> +(W)	and(1)		cr0.1:ud	cr0.1:ud	0x047fffff:ud
>  // return to an application
>  (W)	and(1)		cr0.0:ud	cr0.0:ud	0x7FFFFFFD:ud
> -	)", 0x7fffff | (1 << 26)); /* clear all exceptions, except read only bit */
> +	)"); /* clear all exceptions, except read only bit */
>  }
>  
>  /**
> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
> index cb36998670db..f70e62f2cc34 100644
> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS 0c79cb03ae27f62406e222cb2f485de6
> +#define MD5_SUM_IGA64_ASMS fdc82d36ed261f1600eee32c6f881a54
>  
>  struct iga64_template const iga64_code_read_a64_d32[] = {
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
> @@ -153,44 +153,48 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  };
>  
>  struct iga64_template const iga64_code_end_system_routine[] = {
> -	{ .gfx_ver = 2000, .size = 12, .code = (const uint32_t []) {
> -		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> +	{ .gfx_ver = 2000, .size = 24, .code = (const uint32_t []) {
> +		0x80000061, 0x31014220, 0x00000000, 0x00000000,
> +		0x80400965, 0x00018220, 0x22008010, 0x80000000,
> +		0x84400966, 0x80018220, 0x02008000, 0x00008000,
> +		0x80000965, 0x80118220, 0x02008010, 0x047fffff,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1270, .size = 12, .code = (const uint32_t []) {
> -		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
> +	{ .gfx_ver = 1270, .size = 24, .code = (const uint32_t []) {
> +		0x80000061, 0x31014220, 0x00000000, 0x00000000,
> +		0x80800965, 0x00018220, 0x22008020, 0x80000000,
> +		0x81800966, 0x80018220, 0x02008000, 0x00008000,
> +		0x80000965, 0x80218220, 0x02008020, 0x047fffff,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1260, .size = 12, .code = (const uint32_t []) {
> -		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> +	{ .gfx_ver = 1260, .size = 24, .code = (const uint32_t []) {
> +		0x80000061, 0x31014220, 0x00000000, 0x00000000,
> +		0x80400965, 0x00018220, 0x22008010, 0x80000000,
> +		0x84400966, 0x80018220, 0x02008000, 0x00008000,
> +		0x80000965, 0x80118220, 0x02008010, 0x047fffff,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 1250, .size = 12, .code = (const uint32_t []) {
> -		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
> +	{ .gfx_ver = 1250, .size = 24, .code = (const uint32_t []) {
> +		0x80000061, 0x31014220, 0x00000000, 0x00000000,
> +		0x80800965, 0x00018220, 0x22008020, 0x80000000,
> +		0x81800966, 0x80018220, 0x02008000, 0x00008000,
> +		0x80000965, 0x80218220, 0x02008020, 0x047fffff,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
> -	{ .gfx_ver = 0, .size = 12, .code = (const uint32_t []) {
> -		0x80000165, 0x80218220, 0x02008020, 0xc0ded000,
> +	{ .gfx_ver = 0, .size = 24, .code = (const uint32_t []) {
> +		0x80000061, 0x31014220, 0x00000000, 0x00000000,
> +		0x80800165, 0x00018220, 0x22008020, 0x80000000,
> +		0x81800166, 0x80018220, 0x02008000, 0x00008000,
> +		0x80000165, 0x80218220, 0x02008020, 0x047fffff,
>  		0x80000165, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000101, 0x00010000, 0x00000000, 0x00000000,
>  	}}
>  };
>  
> -struct iga64_template const iga64_code_breakpoint_suppress[] = {
> -	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
> -		0x80000966, 0x80018220, 0x02008000, 0x00008000,
> -		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> -	}},
> -	{ .gfx_ver = 0, .size = 8, .code = (const uint32_t []) {
> -		0x80000166, 0x80018220, 0x02008000, 0x00008000,
> -		0x80000101, 0x00010000, 0x00000000, 0x00000000,
> -	}}
> -};
> -
>  struct iga64_template const iga64_code_write_on_exception[] = {
>  	{ .gfx_ver = 3500, .size = 64, .code = (const uint32_t []) {
>  		0x80000061, 0x05054220, 0x00000000, 0xc0ded002,
> diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
> index d55bd8c364f7..082cadd3e3ed 100644
> --- a/lib/gpgpu_shader.h
> +++ b/lib/gpgpu_shader.h
> @@ -97,8 +97,7 @@ void gpgpu_shader__common_target_write_u32(struct gpgpu_shader *shdr,
>  				     uint32_t y_offset, uint32_t value);
>  void gpgpu_shader__clear_exception(struct gpgpu_shader *shdr, uint32_t value);
>  void gpgpu_shader__set_exception(struct gpgpu_shader *shdr, uint32_t value);
> -void gpgpu_shader__end_system_routine(struct gpgpu_shader *shdr,
> -				      bool breakpoint_suppress);
> +void gpgpu_shader__end_system_routine(struct gpgpu_shader *shdr);
>  void gpgpu_shader__end_system_routine_step_if_eq(struct gpgpu_shader *shdr,
>  						 uint32_t dw_offset,
>  						 uint32_t value);
> diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
> index 024c594f5df3..b7cc91e79fd4 100644
> --- a/tests/intel/xe_exec_sip.c
> +++ b/tests/intel/xe_exec_sip.c
> @@ -133,7 +133,7 @@ static struct gpgpu_shader *get_sip(int fd, enum sip_type sip_type, unsigned int
>  		break;
>  	}
>  
> -	gpgpu_shader__end_system_routine(sip, false);
> +	gpgpu_shader__end_system_routine(sip);
>  
>  	return sip;
>  }
> 
> -- 
> 2.55.0
> 
