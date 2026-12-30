Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25053606A335
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 07:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FMQxJ9jf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFD4710E14F;
	Wed, 30 Dec 2026 07:58:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B96A010E090
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 07:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798617431; x=1830153431;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=B7HvNJ1QRK/Kvlzh370469G8uEjssJwWRUYX4pI6RQw=;
 b=FMQxJ9jfId8emnKJnB0zLMpv1PvWFr31dhTteqjzlvytmUYK+3rhkncH
 jm1UF47Fot06rwuiXrC7Dmm5+swJHTRjk7bs2Sdwvs7TUkDnfGJZWx3qT
 QLUOrO90c0l4B9ZNX07Z+0CLxCMGFaHmrqUGLZwL4jvJmx5DagLsITyvV
 BNNTdXT0Xqhiy1/cq8QgaZUlUoffhsPzm+LnUX4U6GDXuHEx811uBNyZB
 ouuMH8WigcKQfzYKEAe1keY6xku2Xb7hVWSzF/WaZXbYDTJMGOs4ZGTy7
 deSOnldSDsOq5TBAuH+Vefe9dNwz9Jox7CeiKzVgsejTCkgK6YuIEs0iY w==;
X-CSE-ConnectionGUID: sy/QGWCvRsCw5dfDk2SCWA==
X-CSE-MsgGUID: DsJUZnf4STeWdj7mqgbj1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7476555"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7476555"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 23:57:11 -0800
X-CSE-ConnectionGUID: N1+S6/uwQkKe6iFlGe0fNQ==
X-CSE-MsgGUID: dkUHTKuYRlWeY+BlmCYxEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="17300483"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.56])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 23:57:11 -0800
Date: Wed, 30 Dec 2026 08:57:08 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: Jan Maslak <jan.maslak@intel.com>
Cc: igt-dev@lists.freedesktop.org
Subject: Re: [PATCH i-g-t 1/7] lib/rendercopy: Fix stencil buffer and
 WM_HZ_OP packet lengths
Message-ID: <e5j7md34c6kevnhfxqpx3apzvefccaqhz3j4t2eewo2yaxohnk@qfsces4yrn25>
References: <20261221125514.3986729-1-jan.maslak@intel.com>
 <20261221125514.3986729-2-jan.maslak@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221125514.3986729-2-jan.maslak@intel.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 01:55:07PM +0100, Jan Maslak wrote:
> Gen12+ expects an 8-dword 3DSTATE_STENCIL_BUFFER with SURFTYPE_NULL when
> unused, and Gen12.5 expects a 6-dword 3DSTATE_WM_HZ_OP. Select those
> packets instead of the 5-dword Gen9 ones, use ibb->devid consistently,
> and assert that commands do not overwrite the state area.

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>

--
Zbigniew

> 
> Signed-off-by: Jan Maslak <jan.maslak@intel.com>
> ---
>  lib/rendercopy_gen9.c | 26 ++++++++++++++++++--------
>  1 file changed, 18 insertions(+), 8 deletions(-)
> 
> diff --git a/lib/rendercopy_gen9.c b/lib/rendercopy_gen9.c
> index d3f793fcc3..51d28588f7 100644
> --- a/lib/rendercopy_gen9.c
> +++ b/lib/rendercopy_gen9.c
> @@ -933,8 +933,10 @@ gen9_emit_ds(struct intel_bb *ibb) {
>  
>  static void
>  gen8_emit_wm_hz_op(struct intel_bb *ibb) {
> -	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20) {
> +	if (intel_gen(ibb->devid) >= 20) {
>  		igt_genxml_emit(ibb, GFX20_3DSTATE_WM_HZ_OP, hz) { }
> +	} else if (intel_graphics_ver(ibb->devid) >= IP_VER(12, 50)) {
> +		igt_genxml_emit(ibb, GFX125_3DSTATE_WM_HZ_OP, hz) { }
>  	} else {
>  		igt_genxml_emit(ibb, GFX9_3DSTATE_WM_HZ_OP, hz) { }
>  	}
> @@ -996,7 +998,7 @@ gen8_emit_ps(struct intel_bb *ibb, uint32_t kernel, bool fast_clear) {
>  		cps.MOCS = intel_get_wb_mocs(ibb->fd);
>  	}
>  
> -	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20) {
> +	if (intel_gen(ibb->devid) >= 20) {
>  		igt_genxml_emit(ibb, GFX20_3DSTATE_PS, ps) {
>  			ps.KernelStartPointer0 = kernel;
>  			ps.Kernel0Enable = true;
> @@ -1024,7 +1026,7 @@ gen8_emit_ps(struct intel_bb *ibb, uint32_t kernel, bool fast_clear) {
>  		blend.HasWriteableRT = true;
>  	}
>  
> -	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20) {
> +	if (intel_gen(ibb->devid) >= 20) {
>  		igt_genxml_emit(ibb, GFX20_3DSTATE_PS_EXTRA, extra) {
>  			extra.PixelShaderValid = true;
>  		}
> @@ -1047,7 +1049,7 @@ gen9_emit_depth(struct intel_bb *ibb)
>  		igt_genxml_emit(ibb, GFX20_3DSTATE_DEPTH_BUFFER, db) {
>  			db.MOCS = mocs;
>  		}
> -	} else if (HAS_4TILE(ibb->devid)) {
> +	} else if (intel_graphics_ver(ibb->devid) >= IP_VER(12, 50)) {
>  		igt_genxml_emit(ibb, GFX125_3DSTATE_DEPTH_BUFFER, db) {
>  			db.MOCS = mocs;
>  		}
> @@ -1061,14 +1063,21 @@ gen9_emit_depth(struct intel_bb *ibb)
>  		hdb.MOCS = mocs;
>  	}
>  
> -	igt_genxml_emit(ibb, GFX9_3DSTATE_STENCIL_BUFFER, sb) {
> -		sb.MOCS = mocs;
> +	if (intel_gen(ibb->devid) >= 12) {
> +		igt_genxml_emit(ibb, GFX12_3DSTATE_STENCIL_BUFFER, sb) {
> +			sb.SurfaceType = GFX12_SURFTYPE_NULL;
> +			sb.MOCS = mocs;
> +		}
> +	} else {
> +		igt_genxml_emit(ibb, GFX9_3DSTATE_STENCIL_BUFFER, sb) {
> +			sb.MOCS = mocs;
> +		}
>  	}
>  }
>  
>  static void
>  gen7_emit_clear(struct intel_bb *ibb) {
> -	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20)
> +	if (intel_gen(ibb->devid) >= 20)
>  		return;
>  
>  	igt_genxml_emit(ibb, GFX9_3DSTATE_CLEAR_PARAMS, cp) {
> @@ -1079,7 +1088,7 @@ gen7_emit_clear(struct intel_bb *ibb) {
>  static void
>  gen6_emit_drawing_rectangle(struct intel_bb *ibb, const struct intel_buf *dst)
>  {
> -	if (intel_gen(intel_get_drm_devid(ibb->fd)) >= 20) {
> +	if (intel_gen(ibb->devid) >= 20) {
>  		igt_genxml_emit(ibb, GFX20_3DSTATE_DRAWING_RECTANGLE_FAST, dr) {
>  			dr.ClippedDrawingRectangleXMax = intel_buf_width(dst) - 1;
>  			dr.ClippedDrawingRectangleYMax = intel_buf_height(dst) - 1;
> @@ -1338,6 +1347,7 @@ void _gen9_render_op(struct intel_bb *ibb,
>  		gen12_emit_pxp_state(ibb, false, pxp_scratch_offset);
>  
>  	intel_bb_emit_bbe(ibb);
> +	igt_assert_lte(intel_bb_offset(ibb), (uint32_t)BATCH_STATE_SPLIT);
>  	intel_bb_exec(ibb, intel_bb_offset(ibb),
>  		      I915_EXEC_RENDER | I915_EXEC_NO_RELOC, false);
>  	dump_batch(ibb);
> -- 
> 2.43.0
> 
