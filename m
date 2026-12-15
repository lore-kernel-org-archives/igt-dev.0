Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D8D606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ibc7ShQQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A914510E6E3;
	Tue, 15 Dec 2026 08:36:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A062010E6E3
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 08:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797323724; x=1828859724;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=Nvd3zc0M+cQYJRilJtETIziEYEwQnfqhp8X7XPlEzyc=;
 b=Ibc7ShQQAjCyN6e/kMocC74sB95B2G0rL2to59JTJyI0/QsCggDG/HPU
 ynN3lnOAGK7VjVQJjvih6lCGHXq0783qty7dOyEFMADvRiGjtpMLnZt99
 BdnYTnDDfC6ktvZEeUji+GFEqobbHlMbvrm/BZb7I7zFgusRL9MMNohBJ
 5to79jGMbkZx2m8Qs8GjPjnCTwapHQ46eyUD1ul2gQ5zJQQ8HOS8IzDIo
 kX0I+lxdg+VV93UfIjENuwbe3T4wd/yduY/lOcJwR/WzunRbwke1vCQKL
 iZOlAVwdSrB3GupvoOY3ArxT7Dw0D1NKUw9MJEMGKLplnxQVaQICuIE8x g==;
X-CSE-ConnectionGUID: WgjmDEQsQyWkcVs4cVvrPw==
X-CSE-MsgGUID: Dbsdi5/+T+S8KfRy5pUZKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6401831"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6401831"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:35:23 -0800
X-CSE-ConnectionGUID: ySKZUkuET4O1AqgOcWudug==
X-CSE-MsgGUID: kqxYzkykTMSvHvJuq9334w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17084850"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.79])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:35:22 -0800
Date: Tue, 15 Dec 2026 09:35:19 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>,
 Maciej Patelczyk <maciej.patelczyk@intel.com>
Subject: Re: [PATCH 09/16] lib/gpgpu_shader: Fix address in
 gpgpu_shader__end_system_routine_step_if_eq
Message-ID: <bloillkrxqmsxbawt7exqeoo4wa724hqd35ma4uommmtk7azva@tizbcsi2buku>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-9-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-xe3p_lib_changes-v1-9-93a5a8f34274@intel.com>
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

On Fri, Dec 11, 2026 at 03:31:01PM +0100, Andrzej Hajda wrote:
> From: Maciej Patelczyk <maciej.patelczyk@intel.com>
> 
> SET_SHARED_SPACE_ADDR(r30, ARG(0):ud, 4) is a common pattern in
> gpgpu_shader.c
> 
> For gpgpu_shader__end_system_routine_step_if_eq() the ARG(0) is a
> control register bits to mask. The Address is in ARG(1) which is
> y_offset.
> 
> Signed-off-by: Maciej Patelczyk <maciej.patelczyk@intel.com>
> ---
>  lib/gpgpu_shader.c                   |  2 +-
>  lib/gpgpu_shader.c.gen.iga64_codes.c | 14 +++++++-------
>  2 files changed, 8 insertions(+), 8 deletions(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index 407ce637ced5..c2742c3c6106 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -881,7 +881,7 @@ void gpgpu_shader__end_system_routine_step_if_eq(struct gpgpu_shader *shdr,
>  	emit_iga64_code(shdr, end_system_routine_step_if_eq, R"(
>  (W)	or(1)		cr0.0:ud	cr0.0:ud	0x8000:ud
>  (W)	and(1)		cr0.1:ud	cr0.1:ud	ARG(0):ud
> -	SET_SHARED_SPACE_ADDR(r30, ARG(0):ud, 4)
> +	SET_SHARED_SPACE_ADDR(r30, ARG(1):ud, 4)

I've took a look to the code after applying the patch because
it doesn't provide full context here.

I think to avoid bugs in the future best would be to unify ARG(0)
and ARG(1) usage. I see:

	)", 0x807fffff, /* leave breakpoint exception */
	y_offset, value, 0x7fffff /* clear all exceptions */ );

I think for keep SET_SHARED_SPACE_ADDR(r30, ARG(0)) I would reorder
arguments to:

	)", y_offset, value,
	    0x807fffff, /* leave breakpoint exception */
	    0x7fffff /* clear all exceptions */ );

--
Zbigniew


>  (W)	LOAD_SPACE_DW(r31, r30)
>  // clear the flag register
>  (W)	mov(1)		f0.0:ud		0x0:ud
> diff --git a/lib/gpgpu_shader.c.gen.iga64_codes.c b/lib/gpgpu_shader.c.gen.iga64_codes.c
> index ae67c5a67b7d..b7629e8c4b34 100644
> --- a/lib/gpgpu_shader.c.gen.iga64_codes.c
> +++ b/lib/gpgpu_shader.c.gen.iga64_codes.c
> @@ -3,7 +3,7 @@
>  
>  #include "gpgpu_shader.h"
>  
> -#define MD5_SUM_IGA64_ASMS f4b5c47580e19f73c017d317a68a4e5a
> +#define MD5_SUM_IGA64_ASMS db7c9b6abeeffb7891b54c2e682bdac1
>  
>  struct iga64_template const iga64_code_read_a64_d32[] = {
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
> @@ -52,7 +52,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  		0x80000040, 0x1e358220, 0x06000134, 0xffffffff,
>  		0x80000040, 0x1e458220, 0x06000124, 0xffffffff,
>  		0x80000061, 0x1e554220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e654220, 0x00000000, 0xc0ded000,
> +		0x80000061, 0x1e654220, 0x00000000, 0xc0ded001,
>  		0x80000061, 0x1e754220, 0x00000000, 0x00000003,
>  		0x80032033, 0x1f000002, 0xf0021e0c, 0x80030000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> @@ -64,7 +64,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  	{ .gfx_ver = 2000, .size = 40, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>  		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> -		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
> +		0x80000941, 0x1e058220, 0x02000124, 0xc0ded001,
>  		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>  		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> @@ -76,7 +76,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  	{ .gfx_ver = 1270, .size = 44, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>  		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
> -		0x80000941, 0x1e058220, 0x02000144, 0xc0ded000,
> +		0x80000941, 0x1e058220, 0x02000144, 0xc0ded001,
>  		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>  		0x80005101, 0x00010000, 0x00000000, 0x00000000,
>  		0x80004031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
> @@ -89,7 +89,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  	{ .gfx_ver = 1260, .size = 40, .code = (const uint32_t []) {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>  		0x80000965, 0x80118220, 0x02008010, 0xc0ded000,
> -		0x80000941, 0x1e058220, 0x02000124, 0xc0ded000,
> +		0x80000941, 0x1e058220, 0x02000124, 0xc0ded001,
>  		0x80001940, 0x1e050330, 0x02000104, 0x00001e04,
>  		0x80032031, 0x1f0c0000, 0xfb001e0c, 0x00a00000,
>  		0x80000061, 0x30014220, 0x00000000, 0x00000000,
> @@ -102,7 +102,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  		0x80000966, 0x80018220, 0x02008000, 0x00008000,
>  		0x80000965, 0x80218220, 0x02008020, 0xc0ded000,
>  		0x80030961, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
> +		0x80000061, 0x1e254220, 0x00000000, 0xc0ded001,
>  		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
>  		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
>  		0x80001901, 0x00010000, 0x00000000, 0x00000000,
> @@ -117,7 +117,7 @@ struct iga64_template const iga64_code_end_system_routine_step_if_eq[] = {
>  		0x80000166, 0x80018220, 0x02008000, 0x00008000,
>  		0x80000165, 0x80218220, 0x02008020, 0xc0ded000,
>  		0x80030161, 0x1e054220, 0x00000000, 0x00000000,
> -		0x80000061, 0x1e254220, 0x00000000, 0xc0ded000,
> +		0x80000061, 0x1e254220, 0x00000000, 0xc0ded001,
>  		0x80000061, 0x1e454220, 0x00000000, 0x00000003,
>  		0x80000061, 0x1e850220, 0x000000a4, 0x00000000,
>  		0x80009031, 0x1f0c0000, 0xc0001e0c, 0x02400000,
> 
> -- 
> 2.55.0
> 
