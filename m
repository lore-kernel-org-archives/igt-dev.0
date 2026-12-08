Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171FF606A32D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d9p7vN9u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFBC510E449;
	Tue,  8 Dec 2026 11:47:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C09A010F9DB
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 11:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796730391; x=1828266391;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=C+iw9PQBXijhjIbwxMTlylWpHdJpyIsqRo5ZmPFjN64=;
 b=d9p7vN9uIhxPccBnIOGiB4jt0D7nIIxkyFwPtl4fZZUTduWKIBv7fojR
 kLtGxVs3UH4dIpxJ6I4xNmEKsn6GF0ASBZ2Lo4wjnNO3id0gwmsyt4CJ4
 z0Rz4PP7RK7eqxnqfV1qJ99CjFfs8dgNHhtHJLSVKqEENlL54qbBVdjob
 b0TqyLTdpnb6AMCVrjPoGXFF2x3PAeaXZFLIJIRJeFObBnfDCk7ZcSoFC
 fK+jD+0hGqEtGY4DQMWex4W/xwQY3Z4TgqAqoM4odL019svKcLvTMuwhY
 ty+6oHP2Jl1N2Y9rd1OZG52TrY+redZtstnS+vZWinX4LhZ+ea2tQTCnz A==;
X-CSE-ConnectionGUID: ZWd8F6vPTwWJRRbnbMdFkQ==
X-CSE-MsgGUID: i95GnUFSTnyhAzm511xDfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5595452"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5595452"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:46:31 -0800
X-CSE-ConnectionGUID: d6nW4KjtShucfoI54K5Dpw==
X-CSE-MsgGUID: DP89ilUDRUqCLhMixXRSWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15258612"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 03:45:56 -0800
Date: Tue, 8 Dec 2026 12:45:53 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH 1/8] scripts/generate_iga64_codes: add custom IGA64 flags
 support
Message-ID: <dfmqya3trutm5rqrsh47oed34fn4422r2pb7o5wrjaf73ld44h@xr3cuo3jzfdw>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, igt-dev@lists.freedesktop.org, 
 Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
 <20261207-xe_exec_sip_xe3p-v1-1-245f870905be@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-1-245f870905be@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrzej,
On 2026-12-07 at 17:44:32 +0100, Andrzej Hajda wrote:
> In some cases GPU shaders require custom compile flags instead
> of default "-Xauto-deps".
> It can be achieved by adding '#define IGA64_FLAGS "..."' to the asm.
> 
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  scripts/generate_iga64_codes | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/scripts/generate_iga64_codes b/scripts/generate_iga64_codes
> index 6b0984c16f83..e07065db9e5c 100755
> --- a/scripts/generate_iga64_codes
> +++ b/scripts/generate_iga64_codes
> @@ -97,10 +97,11 @@ EOF
>  
>  # Compiles assembly to binary representation sent to stdout.
>  compile_iga64() {
> +    flags=$(grep -oP '(?<=#define IGA64_FLAGS ")[^"]*' <<< "$asm_body") || flags="-Xauto-deps"
>      cmd="cpp -P - -o $WD/$asm_name.$gen_name.asm"
>      cmd+=" -DGFX_VER=$gfx_ver -D'ARG(n)=$IGA64_ARG0 + n' -imacros $IGT_SRCDIR/lib/iga64_macros.h"
>      eval "$cmd" <<<"$asm_body" || die "cpp error for $asm_name.$gen_name\ncmd: $cmd"
> -    cmd="iga64 -Xauto-deps -Wall -p=$gen_name"
> +    cmd="iga64 $flags -Wall -p=$gen_name"
>      cmd+=" $WD/$asm_name.$gen_name.asm"
>      [ -n "$SHOW_CMD" ] && warn "$cmd"
>      eval "$cmd" || die "iga64 error for $asm_name.$gen_name\ncmd: $cmd"
> 
> -- 
> 2.55.0
> 
