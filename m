Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1A5606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 14:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lNdPXVnr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A3A310E716;
	Fri, 18 Dec 2026 14:24:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CAD610E716
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 14:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797603824; x=1829139824;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=0/HAVTId6fx4RLfoRyio1Rsk0uHGxPVT4NEoQV8CPao=;
 b=lNdPXVnr36nE/94FdufOLKPYutoVBi/1zaASoKZfLURtNRroubFWM5rW
 sAQEoJ6ooHBpdQbpiNFJgPPaKtTGtvYNHOWNFuwKYwLoVQ7AigXs3yFur
 JkkOFI0/+xHzS6716nOiOq0ZycrztW6clEz/qt7ch+vrVbeIwoodiHfJS
 jm1AGHE9JHGO1jodQOWz71px+i+hlhNJGV5ioBkaXLLA/wA7PvPjHyCiA
 zRpU1SC9qnX8nF6Zv3WU5ZvX2ma5FoGBzL68lVntJfuXxd9uj+YYZG/+1
 /xA4xxeBvXDWQOFxM+jmtW0tEv2+R0KtL6pRZQ8TXjkuvyUdU0hp0NqZR w==;
X-CSE-ConnectionGUID: u5nhbVtnTdavepPBY5ZEug==
X-CSE-MsgGUID: 0MZMGREBRqWvMizmDKmjcA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6768241"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6768241"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:23:42 -0800
X-CSE-ConnectionGUID: lEzr7/Q9SCWZT6rk8/f+Fw==
X-CSE-MsgGUID: iocMF6mbReivfiZJNuypDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18069693"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:23:40 -0800
Date: Fri, 18 Dec 2026 15:23:37 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, bbrotherton@google.com, 
 Ray Wu <ray.wu@amd.com>, Alex Hung <alex.hung@amd.com>, 
 Harry Wentland <harry.wentland@amd.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t 1/4] lib/igt_fb: Add igt_fb_supported_modifier()
 helper
Message-ID: <j2kxt76haoyjxmwnxo7qlq3wwb6wwnezai5lwbfpq4apa275v6@tpx5dkzoimsg>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org,
 bbrotherton@google.com, 
 Ray Wu <ray.wu@amd.com>, Alex Hung <alex.hung@amd.com>, 
 Harry Wentland <harry.wentland@amd.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
References: <20261217175110.2726334-1-markyacoub@google.com>
 <20261217175110.2726334-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217175110.2726334-2-markyacoub@google.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,
On 2026-12-17 at 12:50:51 -0500, Mark Yacoub wrote:
> Drivers can advertise modifiers in IN_FORMATS (such as ARM AFBC or
> Qualcomm UBWC) that lib/igt_fb cannot allocate or tile in software.
> Passing such a modifier to igt_create_fb() hits igt_assert(false) in
> igt_get_fb_tile_size().
> 
> Add igt_fb_supported_modifier() (with a pure igt_amd_can_tile() helper
> in lib/igt_amd) so tests iterating over plane modifiers can check
> whether IGT can create and draw a framebuffer for a modifier before
> trying, along with unit tests in lib/tests.
> 

Please add here few AMD devs, found by git log -- file
+cc
Cc: Ray Wu <ray.wu@amd.com>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Harry Wentland <harry.wentland@amd.com>


Also, as you touch lib/igt_fb, +cc Intel KMS devs

Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Juha-Pekka Heikkila <juha-pekka.heikkila@intel.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>

You can instead add them in cover letter.



Regards,
Kamil

> Signed-off-by: Mark Yacoub <markyacoub@google.com>
> ---
>  lib/igt_amd.c                | 11 +++++++++
>  lib/igt_amd.h                |  1 +
>  lib/igt_fb.c                 | 33 ++++++++++++++++++++++++++
>  lib/igt_fb.h                 |  1 +
>  lib/tests/igt_fb_modifiers.c | 46 ++++++++++++++++++++++++++++++++++++
>  lib/tests/meson.build        |  1 +
>  6 files changed, 93 insertions(+)
>  create mode 100644 lib/tests/igt_fb_modifiers.c
> 
> diff --git a/lib/igt_amd.c b/lib/igt_amd.c
> index ba1cfabcf..4ec85d3c2 100644
> --- a/lib/igt_amd.c
> +++ b/lib/igt_amd.c
> @@ -242,6 +242,17 @@ void igt_amd_fb_convert_plane_to_tiled(struct igt_fb *dst, void *dst_buf,
>  	}
>  }
>  
> +/* igt_amd_fb_convert_plane_to_tiled() only does GFX9-GFX11 64K_S, no DCC planes. */
> +bool igt_amd_can_tile(uint64_t modifier)
> +{
> +	return IS_AMD_FMT_MOD(modifier) &&
> +	       AMD_FMT_MOD_GET(TILE_VERSION, modifier) >= AMD_FMT_MOD_TILE_VER_GFX9 &&
> +	       AMD_FMT_MOD_GET(TILE_VERSION, modifier) < AMD_FMT_MOD_TILE_VER_GFX12 &&
> +	       AMD_FMT_MOD_GET(TILE, modifier) == AMD_FMT_MOD_TILE_GFX9_64K_S &&
> +	       !AMD_FMT_MOD_GET(DCC, modifier) &&
> +	       !AMD_FMT_MOD_GET(DCC_RETILE, modifier);
> +}
> +
>  bool igt_amd_is_tiled(uint64_t modifier)
>  {
>  	if (IS_AMD_FMT_MOD(modifier) && AMD_FMT_MOD_GET(TILE, modifier))
> diff --git a/lib/igt_amd.h b/lib/igt_amd.h
> index 27a06f6f3..cb783e630 100644
> --- a/lib/igt_amd.h
> +++ b/lib/igt_amd.h
> @@ -186,6 +186,7 @@ void igt_amd_fb_to_tiled(struct igt_fb *dst, void *dst_buf, struct igt_fb *src,
>  				       void *src_buf, unsigned int plane);
>  void igt_amd_fb_convert_plane_to_tiled(struct igt_fb *dst, void *dst_buf,
>  				       struct igt_fb *src, void *src_buf);
> +bool igt_amd_can_tile(uint64_t modifier);
>  bool igt_amd_is_tiled(uint64_t modifier);
>  
>  /* IGT DSC helper functions */
> diff --git a/lib/igt_fb.c b/lib/igt_fb.c
> index e993d7d71..232f6f8d4 100644
> --- a/lib/igt_fb.c
> +++ b/lib/igt_fb.c
> @@ -446,6 +446,39 @@ static bool is_yuv_semiplanar_plane(const struct igt_fb *fb, int color_plane)
>  	       color_plane == 1;
>  }
>  
> +/**
> + * igt_fb_supported_modifier:
> + * @fd: the DRM file descriptor
> + * @modifier: tiling layout of the framebuffer (as framebuffer modifier)
> + *
> + * Checks whether a framebuffer with @modifier can be created by igt_create_fb()
> + * and drawn to by igt_get_cairo_ctx() on @fd: linear, or a tiling IGT
> + * implements for the driver behind @fd (Intel on i915/xe, AMD GFX9-GFX11 64K_S
> + * without DCC on amdgpu, NVIDIA block linear on nouveau). Other modifiers, such
> + * as Broadcom, ARM AFBC or Qualcomm UBWC, are not supported. If @fd is not a
> + * DRM device IGT recognizes, only DRM_FORMAT_MOD_LINEAR is supported. Every
> + * Intel modifier is reported as supported on Intel, so that one IGT does not
> + * know yet fails loudly in igt_create_fb() instead of being skipped.
> + *
> + * Returns: true if IGT can create and draw a framebuffer with @modifier on @fd.
> + */
> +bool igt_fb_supported_modifier(int fd, uint64_t modifier)
> +{
> +	switch (fourcc_mod_get_vendor(modifier)) {
> +	case DRM_FORMAT_MOD_VENDOR_NONE:
> +		return modifier == DRM_FORMAT_MOD_LINEAR;
> +	case DRM_FORMAT_MOD_VENDOR_INTEL:
> +		return is_intel_device(fd);
> +	case DRM_FORMAT_MOD_VENDOR_AMD:
> +		return is_amdgpu_device(fd) && igt_amd_can_tile(modifier);
> +	case DRM_FORMAT_MOD_VENDOR_NVIDIA:
> +		return is_nouveau_device(fd) && igt_nouveau_is_tiled(modifier);
> +	default:
> +		/* Broadcom too: vc4 tiled drawing in setup_linear_mapping() is broken */
> +		return false;
> +	}
> +}
> +
>  /**
>   * igt_get_fb_tile_size:
>   * @fd: the DRM file descriptor
> diff --git a/lib/igt_fb.h b/lib/igt_fb.h
> index 4562164df..a9e7955ae 100644
> --- a/lib/igt_fb.h
> +++ b/lib/igt_fb.h
> @@ -248,6 +248,7 @@ int igt_fill_cts_color_square_framebuffer(uint32_t *pixmap,
>  
>  int igt_fb_get_fnv1a_crc(struct igt_fb *fb, igt_crc_t *crc);
>  const char *igt_fb_modifier_name(uint64_t modifier);
> +bool igt_fb_supported_modifier(int fd, uint64_t modifier);
>  
>  #endif /* __IGT_FB_H__ */
>  
> diff --git a/lib/tests/igt_fb_modifiers.c b/lib/tests/igt_fb_modifiers.c
> new file mode 100644
> index 000000000..f35335a90
> --- /dev/null
> +++ b/lib/tests/igt_fb_modifiers.c
> @@ -0,0 +1,46 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Google LLC
> + */
> +
> +#include "drmtest.h"
> +#include "igt_amd.h"
> +#include "igt_core.h"
> +#include "igt_fb.h"
> +
> +IGT_TEST_DESCRIPTION("Test the modifier helpers in lib/igt_fb");
> +
> +#define AFBC_16X16 DRM_FORMAT_MOD_ARM_AFBC(AFBC_FORMAT_MOD_BLOCK_SIZE_16x16)
> +#define AMD_MOD(ver, tile) (AMD_FMT_MOD | \
> +			    AMD_FMT_MOD_SET(TILE_VERSION, AMD_FMT_MOD_TILE_VER_##ver) | \
> +			    AMD_FMT_MOD_SET(TILE, AMD_FMT_MOD_TILE_GFX9_##tile))
> +#define AMD_64K_S AMD_MOD(GFX9, 64K_S)
> +
> +int igt_main()
> +{
> +	igt_describe("Check that only linear is supported without a driver");
> +	igt_subtest("supported-modifiers-no-driver") {
> +		igt_assert(igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_LINEAR));
> +		igt_assert(!igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_INVALID));
> +		igt_assert(!igt_fb_supported_modifier(-1, I915_FORMAT_MOD_X_TILED));
> +		igt_assert(!igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_BROADCOM_VC4_T_TILED));
> +		igt_assert(!igt_fb_supported_modifier(-1, AFBC_16X16));
> +		igt_assert(!igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_QCOM_COMPRESSED));
> +		igt_assert(!igt_fb_supported_modifier(-1, AMD_64K_S));
> +		igt_assert(!igt_fb_supported_modifier(-1, DRM_FORMAT_MOD_NVIDIA_16BX2_BLOCK(0)));
> +	}
> +
> +	igt_describe("Check which AMD modifiers IGT can tile in software");
> +	igt_subtest("amd-can-tile") {
> +		igt_assert(igt_amd_can_tile(AMD_64K_S));
> +		igt_assert(igt_amd_can_tile(AMD_MOD(GFX11, 64K_S)));
> +		igt_assert(!igt_amd_can_tile(AMD_64K_S & ~AMD_FMT_MOD_SET(TILE_VERSION, 0xff)));
> +		igt_assert(!igt_amd_can_tile(AMD_MOD(GFX12, 64K_S)));
> +		igt_assert(!igt_amd_can_tile(AMD_MOD(GFX9, 64K_D)));
> +		igt_assert(!igt_amd_can_tile(AMD_64K_S | AMD_FMT_MOD_SET(DCC, 1)));
> +		igt_assert(!igt_amd_can_tile(AMD_64K_S | AMD_FMT_MOD_SET(DCC_RETILE, 1)));
> +		igt_assert(!igt_amd_can_tile(DRM_FORMAT_MOD_LINEAR));
> +		/* Same low 56 bits as AMD_64K_S, but not the AMD vendor. */
> +		igt_assert(!igt_amd_can_tile(fourcc_mod_code(NONE, AMD_64K_S)));
> +	}
> +}
> diff --git a/lib/tests/meson.build b/lib/tests/meson.build
> index 18967e592..43142740e 100644
> --- a/lib/tests/meson.build
> +++ b/lib/tests/meson.build
> @@ -9,6 +9,7 @@ lib_tests = [
>  	'igt_edid',
>  	'igt_exit_handler',
>  	'igt_facts',
> +	'igt_fb_modifiers',
>  	'igt_fork',
>  	'igt_fork_helper',
>  	'igt_hook',
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
