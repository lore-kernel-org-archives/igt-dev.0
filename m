Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFE6606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d9Igx55V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3409210E120;
	Tue, 15 Dec 2026 19:07:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0B4F1121F6
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797361571; x=1828897571;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=jsqH+Ydn43RpEaoj8SHbb++LmXZVPmnwO4dwFBJfhYo=;
 b=d9Igx55VZRN8uaRknfQ0yuV4LBNACbVvlS246ms8pcdrbCOfnFnpPDVV
 QRTyWhZigBMftRzKGI+jzeylPzeGLgbzYGZmuxUHEgKI5zI0LCfB6JMdO
 5u5VkylhvNHjhpr4J/MnZ/MEAyQjZJ7aeFGHQYpKCGZiKu4NoQZMcy4rV
 yUp34+Aeu/n7MhPEMsNVQXVjVsgk4bk1PwjhmKOg/7TlVMjoAsH+ccvzu
 btD63fLQEOHOKNzNllq3lGaGCpKxqVqxrtqO1HIxoUZLZNhPnJ/R1CQp9
 vNV1vX/ZZ0ECBJa8T+OFooCF1cPgmYJ4HdonC4ihL2FosT95zpQ3VG83I Q==;
X-CSE-ConnectionGUID: PsYIhl7xSQaWBhc4Axg9+g==
X-CSE-MsgGUID: ePzVpW7cRUy42L7veBTFhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6310501"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6310501"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:06:11 -0800
X-CSE-ConnectionGUID: y4XkQy9PRiSgV0gETGsXeQ==
X-CSE-MsgGUID: VzEh/D0KTZ6645KfgxxjDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="8644126"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.79])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:06:09 -0800
Date: Tue, 15 Dec 2026 20:06:05 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>,
 Maciej Patelczyk <maciej.patelczyk@intel.com>
Subject: Re: [PATCH v2 09/17] lib/gpgpu_shader: Fix asm args in
 gpgpu_shader__end_system_routine_step_if_eq
Message-ID: <gbcc2xoj7pbjsggsxna2gyvp7p425ugwfocerxplosseftkgkz@s3itukxaegac>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
 <20261215-xe3p_lib_changes-v2-9-7127568e9f02@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-xe3p_lib_changes-v2-9-7127568e9f02@intel.com>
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

On Tue, Dec 15, 2026 at 04:45:15PM +0100, Andrzej Hajda wrote:
> From: Maciej Patelczyk <maciej.patelczyk@intel.com>
> 
> To avoid further confusion let's use the same order of args in the function
> and in the assembly.
> 
> Signed-off-by: Maciej Patelczyk <maciej.patelczyk@intel.com>
> [ahajda: fixed arguments order, instead of the code]
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
> ---
>  lib/gpgpu_shader.c                   |  9 +++++----
>  lib/gpgpu_shader.c.gen.iga64_codes.c | 26 +++++++++++++-------------
>  2 files changed, 18 insertions(+), 17 deletions(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index 407ce637ced5..aaa4f991c839 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -880,17 +880,18 @@ void gpgpu_shader__end_system_routine_step_if_eq(struct gpgpu_shader *shdr,
>  {
>  	emit_iga64_code(shdr, end_system_routine_step_if_eq, R"(
>  (W)	or(1)		cr0.0:ud	cr0.0:ud	0x8000:ud
> -(W)	and(1)		cr0.1:ud	cr0.1:ud	ARG(0):ud
> +(W)	and(1)		cr0.1:ud	cr0.1:ud	ARG(2):ud
>  	SET_SHARED_SPACE_ADDR(r30, ARG(0):ud, 4)
>  (W)	LOAD_SPACE_DW(r31, r30)
>  // clear the flag register
>  (W)	mov(1)		f0.0:ud		0x0:ud
> -(W)	cmp(1)(ne)f0.0	null:ud		r31.0:ud	ARG(2):ud
> +(W)	cmp(1)(ne)f0.0	null:ud		r31.0:ud	ARG(1):ud
>  (W&f0.0)and(1)		cr0.1:ud	cr0.1:ud	ARG(3):ud
>  // return to an application
>  (W)	and(1)		cr0.0:ud	cr0.0:ud	0x7FFFFFFD:ud
> -	)", 0x807fffff, /* leave breakpoint exception */
> -	y_offset, value, 0x7fffff /* clear all exceptions */ );
> +	)", y_offset, value,
> +	0x807fffff, /* leave breakpoint exception */
> +	0x7fffff /* clear all exceptions */ );

Nice, looks consistent now:

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew


>  }
>  
>  /**
> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
> index ae67c5a67b7d..a260c4b4aa6e 100644
> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS f4b5c47580e19f73c017d317a68a4e5a
> +#define MD5_SUM_IGA64_ASMS 3791fa469435fc603dc142cdf9c7470d
>  
>  struct iga64_template const iga64_code_read_a64_d32[] = {
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
> @@ -46,7 +46,7 @@ struct iga64_template const iga64_code_write_a64_d32[] = {
>  struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  	{ .gfx_ver = 3500, .size = 60, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
> -		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> +		0x80000965, 0x80118220, 0x02008010, 0xc0ded002,
>  		0x80000961, 0x1e050330, 0x00000104, 0x00000000,
>  		0x80000040, 0x1e258220, 0x06000124, 0xffffffff,
>  		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
> @@ -56,51 +56,51 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
>  		0x80032033, 0x1f000002, 0xf0021e0c, 0x80030000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> -		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
> +		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
>  		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
> -		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> +		0x80000965, 0x80118220, 0x02008010, 0xc0ded002,
>  		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
>  		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>  		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> -		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
> +		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
>  		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 1270, .size = 44, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
> -		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
> +		0x80000965, 0x80218220, 0x02008020, 0xc0ded002,
>  		0x80000941, 0x1e058220, 0x02000144, 0xc0ded000,
>  		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>  		0x80005101, 0x00010000, 0x00000000, 0x00000000,
>  		0x80004031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> -		0x80002070, 0x00018220, 0x22001f04, 0xc0ded002,
> +		0x80002070, 0x00018220, 0x22001f04, 0xc0ded001,
>  		0x81000965, 0x80218220, 0x02008020, 0xc0ded003,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
> -		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> +		0x80000965, 0x80118220, 0x02008010, 0xc0ded002,
>  		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
>  		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>  		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> -		0x80008070, 0x00018220, 0x22001f04, 0xc0ded002,
> +		0x80008070, 0x00018220, 0x22001f04, 0xc0ded001,
>  		0x84000965, 0x80118220, 0x02008010, 0xc0ded003,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 1250, .size = 52, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
> -		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
> +		0x80000965, 0x80218220, 0x02008020, 0xc0ded002,
>  		0x80030961, 0x1e054220, 0x00000000, 0x00000000,
>  		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
>  		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
> @@ -108,21 +108,21 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  		0x80001901, 0x00010000, 0x00000000, 0x00000000,
>  		0x80004031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> -		0x80002070, 0x00018220, 0x22001f04, 0xc0ded002,
> +		0x80002070, 0x00018220, 0x22001f04, 0xc0ded001,
>  		0x81000965, 0x80218220, 0x02008020, 0xc0ded003,
>  		0x80000965, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 0, .size = 48, .code = (const uint32_t []) {
>  		0x80000166, 0x80018220, 0x02008000, 0x00008000,
> -		0x80000165, 0x80218220, 0x02008020, 0xc0ded000,
> +		0x80000165, 0x80218220, 0x02008020, 0xc0ded002,
>  		0x80030161, 0x1e054220, 0x00000000, 0x00000000,
>  		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
>  		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
>  		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
>  		0x80009031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> -		0x80002070, 0x00018220, 0x22001f04, 0xc0ded002,
> +		0x80002070, 0x00018220, 0x22001f04, 0xc0ded001,
>  		0x81000165, 0x80218220, 0x02008020, 0xc0ded003,
>  		0x80000165, 0x80018220, 0x02008000, 0x7ffffffd,
>  		0x80000101, 0x00010000, 0x00000000, 0x00000000,
> 
> -- 
> 2.55.0
> 
