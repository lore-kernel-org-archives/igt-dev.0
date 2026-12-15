Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0557606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VHbIvbxV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6772311220C;
	Tue, 15 Dec 2026 19:10:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F02C112237
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797361771; x=1828897771;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=1I5aNp3BUrhBPPLVt1omX/uRAh2f3/1TWKf5RR7doLo=;
 b=VHbIvbxVqg7DrVigm8hjOYagN8HDzKyrKI5MEBRmfgPw2qoSDo24aTQJ
 xtsESBlADM0+UnJ/P25SMK2OeP4OtOk3nJ7xCW1XoPrOZ77eDj10+vOIp
 d5fSCbGaEfgvMV62fmMQsWhyzh1e7X+OMMAjgtJGLrSsIvdn0FYaM4spQ
 a4OHfLBLYDA3JHzvIGOSMZZGLVoR1kdlryXamkpZvRJvxtthxwz1vt6E4
 XqAJq/qfFShopsqJcJaV/d5OTW0qjfl5k791m7cfXUp4yDDDtNK7xxdle
 m4vj1KHzCVJqjZPean5f0aRms+hqQWLgAHSHnHxA93Rkw8gLZGvwlJ/ho Q==;
X-CSE-ConnectionGUID: usEqo4YdT9uPAI3p4EYq0Q==
X-CSE-MsgGUID: PdntUgPrQGOYGKvAXcWIew==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6384674"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6384674"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:09:30 -0800
X-CSE-ConnectionGUID: RqgEi6RDT9S/CiI16+ZFhw==
X-CSE-MsgGUID: AzdPQXo3QrWXNM7eHNu6EQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17581358"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.79])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:09:29 -0800
Date: Tue, 15 Dec 2026 20:09:26 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>,
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Subject: Re: [PATCH v2 13/17] lib/gpgpu_shader: Add bb_sync to gpgpu_shader
Message-ID: <5gzzxmecwf7456wa5uqogevd5igodr47mjtuivvka5pro2a73k@2ffg6paol7mn>
References: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
 <20261215-xe3p_lib_changes-v2-13-7127568e9f02@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-xe3p_lib_changes-v2-13-7127568e9f02@intel.com>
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

On Tue, Dec 15, 2026 at 04:45:19PM +0100, Andrzej Hajda wrote:
> From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> 
> Some tests needs bb_sync control to avoid blocking
> of intel_bb_sync inside intel_bb_exec.
> 
> Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

Andrzej, you should add your sob here. With this one:

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> ---
>  lib/gpgpu_shader.c | 3 ++-
>  lib/gpgpu_shader.h | 1 +
>  2 files changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index b294bd622591..5a06892b30f7 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -262,7 +262,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
>  
>  	engine = explicit_engine ? ring : I915_EXEC_DEFAULT;
>  
> -	intel_bb_exec(ibb, intel_bb_offset(ibb), engine | I915_EXEC_NO_RELOC, true);
> +	intel_bb_exec(ibb, intel_bb_offset(ibb), engine | I915_EXEC_NO_RELOC, shdr->bb_sync);
>  }
>  
>  static void gpgpu_alloc_gpu_addr(struct intel_bb *ibb, struct intel_buf *target)
> @@ -338,6 +338,7 @@ struct gpgpu_shader *gpgpu_shader_create(int fd)
>  	shdr->large_grf_mode = false;
>  	shdr->simd_size = 16;  /* Default SIMD size */
>  	shdr->hw_local_id_generation = false;
> +	shdr->bb_sync = true;
>  	igt_assert(shdr->code);
>  
>  	return shdr;
> diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
> index 5318660efb62..372ee95ca2b5 100644
> --- a/lib/gpgpu_shader.h
> +++ b/lib/gpgpu_shader.h
> @@ -37,6 +37,7 @@ struct gpgpu_shader {
>  	bool hw_local_id_generation;
>  	int grfs_per_thread;
>  	int slm_size;
> +	bool bb_sync;
>  };
>  
>  struct iga64_template {
> 
> -- 
> 2.55.0
> 
