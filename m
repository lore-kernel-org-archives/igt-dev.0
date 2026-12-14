Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFB7606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 20:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QEaHmo2e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAD4C10FA57;
	Mon, 14 Dec 2026 20:42:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6441410FA74
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 20:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797280860; x=1828816860;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=UodmpxwkpkzEhk89SGfK8PLHU8fLUfr6wjaSoPjy228=;
 b=QEaHmo2e9XslebGGtUv/cLWt3MYlWxWWgh1Db65ziUQXZ/Cw14098KAk
 m7GyTLEgOO4Pks5O7/GV3ztn5mafjVuEXYGhq6vmE4NHxaz99rhEmgiDN
 2HLLyj5iPcaa/kghJYGur4ItoDvL6fQuTs+fJ8Cl3upra0dn9q9ZTgPmN
 DRBnI7sxM5OYGeUyuZW5blLIRTWArQ0uR6dW/ZlQ8flhUKfxUp5UbVVTz
 94/TwLgpNIMlByaRqZlYTNysWxSpGdjhgs76KhgD1I49MNNkIFF1lXuPK
 TUCN6CyTAhDe246SmQ78KoSjZTXKKoyp2xjynCibyEiy8CZa9JnV55Pcp A==;
X-CSE-ConnectionGUID: xheAh5X+RNqMJB4NgZNmbw==
X-CSE-MsgGUID: XXM7hprzSMuzYWYE4TN3HA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="135508"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="135508"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:40:59 -0800
X-CSE-ConnectionGUID: MmUncfYNSCO20dkC+LDMJg==
X-CSE-MsgGUID: 7/Rc48wWQNCz+tpzxM4E9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16682664"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 12:40:57 -0800
Date: Mon, 14 Dec 2026 21:40:55 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>,
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Subject: Re: [PATCH 12/16] lib/gpgpu_shader: Add bb_sync to gpgpu_shader
Message-ID: <77y54ea4ulhbym6j266igo5w2snaiostpkx5do53vqcpcqmwvp@alan37fmxzip>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
 <20261211-xe3p_lib_changes-v1-12-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-xe3p_lib_changes-v1-12-93a5a8f34274@intel.com>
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

On Fri, Dec 11, 2026 at 03:31:04PM +0100, Andrzej Hajda wrote:
> From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> 
> Some tests needs bb_sync control to avoid blocking
> of intel_bb_sync inside intel_bb_exec.
> 
> Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> ---
>  lib/gpgpu_shader.c | 3 ++-
>  lib/gpgpu_shader.h | 1 +
>  2 files changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index e9c36ce89dbb..91c08ecc4c0d 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -262,7 +262,7 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
>  
>  	engine = explicit_engine ? ring : I915_EXEC_DEFAULT;
>  
> -	intel_bb_exec(ibb, engine | I915_EXEC_NO_RELOC, false, true);
> +	intel_bb_exec(ibb, engine | I915_EXEC_NO_RELOC, false, shdr->bb_sync);

Is this really working? I mean prototype of intel_bb_exec is:

void intel_bb_exec(struct intel_bb *ibb, uint32_t end_offset,
		   uint64_t flags, bool sync)

end_offset likely is not engine | I915_EXEC_NO_RELOC

--
Zbigniew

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
