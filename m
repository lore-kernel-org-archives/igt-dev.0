Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EAB606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 07:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vy0l5Nxm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4B6710E1EA;
	Wed,  9 Dec 2026 07:53:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B65710E110
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 07:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796802721; x=1828338721;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=mJtWItUVbOaStL8Xycb+S3VA2NKFFodeNc89EURFLVY=;
 b=Vy0l5Nxm5vjydZGtFbTy3XaBonYze4l7FtowqYBEancdVCOkfXqBS59b
 IspqjQSiJx4Oyyvhs3QHzPJ5KPZ5TCuj0XRkPg9NQBO+rOkkVTXySsvdI
 xd74Af0SPhO+Mn2+Cxf7Nd0q82bdhuEBh5i1Q53hHTSTOu0z1yCDHrZqO
 SoMiHlvlYGLVSurK2DidEblLC9lQVWqvxAdY9hWuiDVGDfk7Ije6tCZEY
 73AFlzJgjOgUzuxT0eh2PKn3GAyvIj5eh8U0+R76FF9TLdTB3HKIHhSz4
 bMEdJ3AtBkS6hRGP8VcNsXkUH5DS94X71YRtyAEqjw+IflvgZZrf1DbWz g==;
X-CSE-ConnectionGUID: T5qYOljbQYaQOb3HLx1HRg==
X-CSE-MsgGUID: Bi5iwehQTo6YTl2tTBb2rA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5652139"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5652139"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:52:00 -0800
X-CSE-ConnectionGUID: 33mSJDjFTF2391Seh9ii8w==
X-CSE-MsgGUID: L0+gufTmRE6zc9r1Y7XrWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15535065"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.26])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:51:58 -0800
Date: Wed, 9 Dec 2026 08:51:55 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH 6/8] tests/intel/xe_exec_sip: simplify illegal assembly
Message-ID: <gu7r55755fsofvfs5cuo34izpaugcwoxlbj3bfm5xqodmggnb6@fupbmdbvvisl>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
 <20261207-xe_exec_sip_xe3p-v1-6-245f870905be@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-6-245f870905be@intel.com>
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

On Mon, Dec 07, 2026 at 05:44:37PM +0100, Andrzej Hajda wrote:
> It makes the code more readable and smaller.
> 
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> ---
>  lib/meson.build                             |  2 +-
>  tests/intel/xe_exec_sip.c                   |  7 +++----
>  tests/intel/xe_exec_sip.c.gen.iga64_codes.c | 17 +++++++++++++++++
>  3 files changed, 21 insertions(+), 5 deletions(-)
> 
> diff --git a/lib/meson.build b/lib/meson.build
> index 3848db03b73b..c34917bf2e79 100644
> --- a/lib/meson.build
> +++ b/lib/meson.build
> @@ -284,7 +284,7 @@ lib_version = vcs_tag(input : 'version.h.in', output : 'version.h',
>  		      fallback : 'NO-GIT',
>  		      command : vcs_command )
>  
> -iga64_assembly_sources = [ 'gpgpu_shader.c', 'gpgpu_fill.c', '../tests/intel/xe_prefetch_fault.c']
> +iga64_assembly_sources = [ 'gpgpu_shader.c', 'gpgpu_fill.c', '../tests/intel/xe_exec_sip.c', '../tests/intel/xe_prefetch_fault.c']
>  libiga64_asms = static_library('iga64_asms',
>  	iga64_assembly_sources,
>  	include_directories: inc,
> diff --git a/tests/intel/xe_exec_sip.c b/tests/intel/xe_exec_sip.c
> index b7cc91e79fd4..d657665ea1c8 100644
> --- a/tests/intel/xe_exec_sip.c
> +++ b/tests/intel/xe_exec_sip.c
> @@ -98,10 +98,9 @@ static struct gpgpu_shader *get_shader(int fd, enum shader_type shader_type)
>  				   0 : ILLEGAL_OPCODE_ENABLE;
>  		gpgpu_shader__write_on_exception(shader, SHADER_CANARY2, 1, 0,
>  						 ILLEGAL_OPCODE_ENABLE, expected_cr0_bit);
> -		gpgpu_shader__nop(shader);
> -		gpgpu_shader__nop(shader);
> -		/* modify second nop, set only opcode bits[6:0] */
> -		shader->instr[gpgpu_shader_last_instr(shader)][0] = 0x7f;
> +		emit_iga64_code(shader, xe_exec_sip_illegal, R"(
> +		illegal
> +		)");
>  		/* SIP should clear exception bit, negative check */
>  		gpgpu_shader__write_on_exception(shader, SHADER_CANARY2, 0, 0,
>  						 ILLEGAL_OPCODE_STATUS, ILLEGAL_OPCODE_STATUS);
> diff --git a/tests/intel/xe_exec_sip.c.gen.iga64_codes.c b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> new file mode 100644
> index 000000000000..98ef25c3fbdd
> --- /dev/null
> +++ b/tests/intel/xe_exec_sip.c.gen.iga64_codes.c
> @@ -0,0 +1,17 @@
> +// SPDX-License-Identifier: MIT
> +// Generated using Intel Graphics Assembler 1.1.0-int
> +
> +#include "gpgpu_shader.h"
> +
> +#define MD5_SUM_IGA64_ASMS 446091a941789fe807f9a07ba45a7855
> +
> +struct iga64_template const iga64_code_xe_exec_sip_illegal[] = {
> +	{ .gfx_ver = 1250, .size = 8, .code = (const uint32_t []) {
> +		0x00000000, 0x00000000, 0x00000000, 0x00000000,
> +		0x80000901, 0x00010000, 0x00000000, 0x00000000,
> +	}},
> +	{ .gfx_ver = 0, .size = 8, .code = (const uint32_t []) {
> +		0x00000000, 0x00000000, 0x00000000, 0x00000000,
> +		0x80000101, 0x00010000, 0x00000000, 0x00000000,
> +	}}
> +};
> 
> -- 
> 2.55.0
> 
