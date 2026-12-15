Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB6E606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZqxLbWWQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1A0511221C;
	Tue, 15 Dec 2026 19:09:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F6C411220E
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797361729; x=1828897729;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=dua87ErVaVP+LXw1/61lagc3QBRxhZxvSZlBpVfEzn0=;
 b=ZqxLbWWQXeaRUf8Ll8oUIiylwwUsXKukqIQvnfWr6Y+OKDtcIKQStbgE
 uDUeRQkR5flguEDJEp0Mk5PYm+F1faPE37pxDoAoPFzeqjO7A4jBkER1c
 4qB2n/Ml27IVOHmASmqchHORSBzaGfroMUxcIjz9LhvbRm+RmPHRqnucW
 9MCkD4EaPFOoqG7szlQjfCoUfw2lVq3TLFK0YM091vAjhsWUBRqnvRimW
 i4VH/kQo2l5g53AQzfI+VGh8LbwObFtEUGZ7DJOy1uV3brj+J0wJKIwP+
 5rCwQiAnDI8as9Gg7Pk/j7kziN/r0tMVqCFVs8FyWojTEYdeVm58c8k6K A==;
X-CSE-ConnectionGUID: tDepxTnrSdSm44hk8GP4mw==
X-CSE-MsgGUID: CJxpUSzZQViy7oeQXIwcZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6470234"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6470234"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:08:49 -0800
X-CSE-ConnectionGUID: JIFEnoaOSVCABZRITYwzXw==
X-CSE-MsgGUID: mj7L08boQ4S2AbnCChP5LQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16877042"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.79])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:08:47 -0800
Date: Tue, 15 Dec 2026 20:08:44 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>
Subject: Re: [PATCH v2 12/17] lib/gpgpu_shader: fix arguments in
 intel_bb_exec call
Message-ID: <fiflaknsophalsglials2nyex3i6m67hrqtmd27oxcuhw4ircd@azwiif4wbypp>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
 <20261215-xe3p_lib_changes-v2-12-7127568e9f02@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-xe3p_lib_changes-v2-12-7127568e9f02@intel.com>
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

On Tue, Dec 15, 2026 at 04:45:18PM +0100, Andrzej Hajda wrote:
> intel_bb_exec was called with incorrect list of arguments,
> which accidentially did not caused build and apparently
> run errors.
> 
> Suggested-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
> Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
> ---
>  lib/gpgpu_shader.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index 2665ad88d17a..b294bd622591 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -262,7 +262,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
>  
>  	engine = explicit_engine ? ring : I915_EXEC_DEFAULT;
>  
> -	intel_bb_exec(ibb, engine | I915_EXEC_NO_RELOC, false, true);
> +	intel_bb_exec(ibb, intel_bb_offset(ibb), engine | I915_EXEC_NO_RELOC, true);

Now imo looks correct, lets see will this break sth. From me:

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

>  }
>  
>  static void gpgpu_alloc_gpu_addr(struct intel_bb *ibb, struct intel_buf *target)
> 
> -- 
> 2.55.0
> 
