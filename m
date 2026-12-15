Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6030D606A327
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ewf6SCPa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D3D81121F7;
	Tue, 15 Dec 2026 19:14:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BD021121F7
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797361985; x=1828897985;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=I+3AdxzflPiMlEb7dZ7f4aVsZ9LTvEJXHX/hB7UHwr8=;
 b=Ewf6SCPa0/H1SGZfeh0j4reHyVd4/oUWnmSClcxb5KNhITDj09UJcVxS
 TtpPPTXgTdWpyptioh/nc7pDlEAZebWyyRfP15XdsLL4LebeHVVx3DeEp
 kZ5FAToYKG7B74QHZTOmYtGhQ/QoRg7v3a6d8Z4ecLoHGB6M+eIqoE5LI
 CqZAyJexmyrY7FAUV6ly2JDTGaOV+X6I3d3jPpFRL/s2T++mgonzxIXnR
 yKchQvOe6mHk8PcRhTUJ6/gGjKcz+KUUtZ+M7ZdjndFOyX9bzTuJJQ0pS
 d0tiDxwzFlROqITw1Jfn7/j9E97bgA3s2YWiw8NJY3G6mSvId1k9SR3GE w==;
X-CSE-ConnectionGUID: 4XS9V7bqSwOrB77jX3oqtQ==
X-CSE-MsgGUID: iIgaZCTRT0KAqYd+yi44fQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6470883"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6470883"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:13:05 -0800
X-CSE-ConnectionGUID: HN6pflgqTBmNXJfZwvYDVA==
X-CSE-MsgGUID: CFLbA7xlTfOEfHBsmdZRjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17032950"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.79])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:13:03 -0800
Date: Tue, 15 Dec 2026 20:13:00 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH v2 17/17] lib/gpgpu_shader: Avoid overwriting shader
 registers in SIP
Message-ID: <2t3zn6f4xsbl4wt6o7zp2jbvoctej4wp2jq2olwc2mbpnoyypu@d5d2dlvuoway>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
 <20261215-xe3p_lib_changes-v2-17-7127568e9f02@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-xe3p_lib_changes-v2-17-7127568e9f02@intel.com>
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

On Tue, Dec 15, 2026 at 04:45:23PM +0100, Andrzej Hajda wrote:
> From: Jakub Legowski <jakub.legowski@intel.com>
> 
> The SIP reuses r4/r5, which the application shader uses
> to calculate store addresses and hold payload data. If an
> asynchronous interrupt occurs during address calculation, SIP
> overwrites values still needed by the shader after resume.
> 
> The SIP epilogue also overwrites f0.0, potentially changing
> the outcome of a pending conditional branch in the shader.
> 
> Use r6/r7 for SIP AIP stores and f1.0 for the end of SIP
> to avoid these register collisions.

Ahhh, this one is I've spotted in review of one previous patch
(f0.0 vs f1.0). I think this commit message should be altered
to not confuse the reader as it doesn't touch f0.0 at all.

--
Zbigniew

> 
> Signed-off-by: Jakub Legowski <jakub.legowski@intel.com>
> Reviewed-by: Andrzej Hajda <andrzej.hajda@intel.com>
> ---
>  lib/gpgpu_shader.c                   |  6 +--
>  lib/gpgpu_shader.c.gen.iga64_codes.c | 94 ++++++++++++++++++------------------
>  2 files changed, 50 insertions(+), 50 deletions(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index 7162c8c77117..c6b43b086d53 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -756,9 +756,9 @@ void gpgpu_shader__write_aip(struct gpgpu_shader *shdr, uint32_t y_offset)
>  {
>  	emit_iga64_code(shdr, media_block_write_aip, R"(
>  // Payload
> -(W)	mov(1)		r5.0:ud		cr0.2:ud
> -	SET_THREAD_SPACE_ADDR(r4, 0, ARG(0):ud, 4)
> -(W)	STORE_SPACE_DW(r4, r5)
> +(W)	mov(1)		r7.0:ud		cr0.2:ud
> +	SET_THREAD_SPACE_ADDR(r6, 0, ARG(0):ud, 4)
> +(W)	STORE_SPACE_DW(r6, r7)
>  	)", y_offset);
>  }
>  
> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
> index d21f23d7c762..3ce94b593d7b 100644
> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
> @@ -423,79 +423,79 @@ struct iga64_template const iga64_code_write_aip[] = {
>  
>  struct iga64_template const iga64_code_media_block_write_aip[] = {
>  	{ .gfx_ver = 3500, .size = 52, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008020, 0x00000000,
> -		0x80000961, 0x04050330, 0x00000104, 0x00000000,
> -		0x80000040, 0x04258220, 0x06000124, 0xffffffff,
> -		0x80000040, 0x04358220, 0x06000134, 0xffffffff,
> -		0x80000040, 0x04458220, 0x06000124, 0xffffffff,
> -		0x80000069, 0x04558220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04558220, 0x02000454, 0x00000000,
> -		0x80000040, 0x04658220, 0x02000064, 0xc0ded000,
> -		0x80000061, 0x04754220, 0x00000000, 0x00000003,
> -		0x80032033, 0x00000000, 0xf002040c, 0x8007050c,
> +		0x80000961, 0x07050220, 0x00008020, 0x00000000,
> +		0x80000961, 0x06050330, 0x00000104, 0x00000000,
> +		0x80000040, 0x06258220, 0x06000124, 0xffffffff,
> +		0x80000040, 0x06358220, 0x06000134, 0xffffffff,
> +		0x80000040, 0x06458220, 0x06000124, 0xffffffff,
> +		0x80000069, 0x06558220, 0x02000014, 0x00000002,
> +		0x80001940, 0x06558220, 0x02000654, 0x00000000,
> +		0x80000040, 0x06658220, 0x02000064, 0xc0ded000,
> +		0x80000061, 0x06754220, 0x00000000, 0x00000003,
> +		0x80032033, 0x00000000, 0xf002060c, 0x8007070c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008020, 0x00000000,
> -		0x80000969, 0x04058220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
> -		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> -		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> -		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
> +		0x80000961, 0x07050220, 0x00008020, 0x00000000,
> +		0x80000969, 0x06058220, 0x02000014, 0x00000002,
> +		0x80001940, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06158220, 0x02000064, 0xc0ded000,
> +		0x8000195b, 0x06040220, 0x02020604, 0x01240614,
> +		0x80001940, 0x06050330, 0x02000104, 0x00000604,
> +		0x80032031, 0x00000000, 0xfb08060c, 0x00a0070c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 1270, .size = 40, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008040, 0x00000000,
> -		0x80000969, 0x04058220, 0x02000024, 0x00000002,
> -		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
> -		0x8000195b, 0x04040220, 0x02020404, 0x01440424,
> -		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> -		0x80009031, 0x00000000, 0xfb08040c, 0x00a0050c,
> +		0x80000961, 0x07050220, 0x00008040, 0x00000000,
> +		0x80000969, 0x06058220, 0x02000024, 0x00000002,
> +		0x80001940, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
> +		0x8000195b, 0x06040220, 0x02020604, 0x01440624,
> +		0x80001940, 0x06050330, 0x02000104, 0x00000604,
> +		0x80009031, 0x00000000, 0xfb08060c, 0x00a0070c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008020, 0x00000000,
> -		0x80000969, 0x04058220, 0x02000014, 0x00000002,
> -		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04158220, 0x02000064, 0xc0ded000,
> -		0x8000195b, 0x04040220, 0x02020404, 0x01240414,
> -		0x80001940, 0x04050330, 0x02000104, 0x00000404,
> -		0x80032031, 0x00000000, 0xfb08040c, 0x00a0050c,
> +		0x80000961, 0x07050220, 0x00008020, 0x00000000,
> +		0x80000969, 0x06058220, 0x02000014, 0x00000002,
> +		0x80001940, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06158220, 0x02000064, 0xc0ded000,
> +		0x8000195b, 0x06040220, 0x02020604, 0x01240614,
> +		0x80001940, 0x06050330, 0x02000104, 0x00000604,
> +		0x80032031, 0x00000000, 0xfb08060c, 0x00a0070c,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 1250, .size = 48, .code = (const uint32_t []) {
> -		0x80000961, 0x05050220, 0x00008040, 0x00000000,
> -		0x80030961, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04058220, 0x02000024, 0x00000002,
> -		0x80001940, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
> +		0x80000961, 0x07050220, 0x00008040, 0x00000000,
> +		0x80030961, 0x06054220, 0x00000000, 0x00000000,
> +		0x80000069, 0x06058220, 0x02000024, 0x00000002,
> +		0x80001940, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
> +		0x80000061, 0x06454220, 0x00000000, 0x00000003,
> +		0x80000061, 0x06850220, 0x000000a4, 0x00000000,
>  		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> -		0x80004031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x80004031, 0x00000000, 0xc0000614, 0x02a00000,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000901, 0x00010000, 0x00000000, 0x00000000,
>  	}},
>  	{ .gfx_ver = 0, .size = 44, .code = (const uint32_t []) {
> -		0x80000161, 0x05050220, 0x00008040, 0x00000000,
> -		0x80030161, 0x04054220, 0x00000000, 0x00000000,
> -		0x80000069, 0x04058220, 0x02000024, 0x00000002,
> -		0x80000140, 0x04058220, 0x02000404, 0x00000000,
> -		0x80000040, 0x04258220, 0x020000c4, 0xc0ded000,
> -		0x80000061, 0x04454220, 0x00000000, 0x00000003,
> -		0x80000061, 0x04850220, 0x000000a4, 0x00000000,
> -		0x80009031, 0x00000000, 0xc0000414, 0x02a00000,
> +		0x80000161, 0x07050220, 0x00008040, 0x00000000,
> +		0x80030161, 0x06054220, 0x00000000, 0x00000000,
> +		0x80000069, 0x06058220, 0x02000024, 0x00000002,
> +		0x80000140, 0x06058220, 0x02000604, 0x00000000,
> +		0x80000040, 0x06258220, 0x020000c4, 0xc0ded000,
> +		0x80000061, 0x06454220, 0x00000000, 0x00000003,
> +		0x80000061, 0x06850220, 0x000000a4, 0x00000000,
> +		0x80009031, 0x00000000, 0xc0000614, 0x02a00000,
>  		0x80000001, 0x00010000, 0x20000000, 0x00000000,
>  		0x80000001, 0x00010000, 0x30000000, 0x00000000,
>  		0x80000101, 0x00010000, 0x00000000, 0x00000000,
> 
> -- 
> 2.55.0
> 
