Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EABF606A31C
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dLkLhWf1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B89F310F21B;
	Mon, 30 Nov 2026 16:03:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BD0C10E90C
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 16:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796054496; x=1827590496;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=1L9N1T0Hk3jygniTJ550Zk4IKs3fJvHU1v4ULcm3cMU=;
 b=dLkLhWf1GEjWCiDYdYQm5zPspac1CHpXI96lv/A4lMeDRicSv3xPJHkT
 xxGyVadt0A87uM6NwgG1dACvX4NCFbkB8Wijzt+eoOcvANZZz8loG87Xo
 X8iOiQppml28/184mN+TjACM6sabODY+McjyM6QcwyUKgx8j7h4+JQLiB
 iW2rhPFqVlnNOj4wM0XfcKMFemoWOSmvG7g0Qe0Xcvb6DnqEUcCX52kj9
 hgqQYpgBpr9Ti42tnmzIkOf0iP/urOViWDGX+xQg29ZxyitKSG8Isr836
 pynujLyGE5WSTbzOR/nhSD3vj/tVLHE1dCKEE9W+zArLBZnZyDYMc99Ng g==;
X-CSE-ConnectionGUID: Kz9nG+44S3K8OQpiiP4kUw==
X-CSE-MsgGUID: CgJeer/mSKeWeuzq8tQduA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4780659"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4780659"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:01:35 -0800
X-CSE-ConnectionGUID: bdQ0i0NqTpGwkg2TvL0Ftw==
X-CSE-MsgGUID: zc2lG+UFR+ulrygFuNzY4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12812900"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:01:33 -0800
Date: Mon, 30 Nov 2026 17:01:29 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: David Francis <David.Francis@amd.com>
Cc: igt-dev@lists.freedesktop.org, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>, 
 Christian Konig <christian.koenig@amd.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>
Subject: Re: [PATCH v6 2/2] tests/intel: Add edge case and race condition
 tests for GEM_CHANGE_HANDLE
Message-ID: <7tanubauuwenv7m74ex277c27aepbtwpo33nzcods2czeqdujp@3zcr4gmx4sbb>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 David Francis <David.Francis@amd.com>, igt-dev@lists.freedesktop.org, 
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>, 
 Christian Konig <christian.koenig@amd.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>
References: <20261125144110.2198338-1-David.Francis@amd.com>
 <20261125144110.2198338-2-David.Francis@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261125144110.2198338-2-David.Francis@amd.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,
On 2026-11-25 at 09:41:10 -0500, David Francis wrote:
> Add a GPU-agnostic GEM_CHANGE_HANDLE tests. These test for basic
> functionality, edge cases, and race conditions of this ioctl against
> itself, gem close, gem create, and prime import and export.
> 
> GEM_CHANGE_HANDLE is currently wired to drm_invalid_op in DRM core. This IGT
> coverage is a prerequisite for validating the eventual kernel-side ioctl
> implementation and makes fixing its security bugs safer.
> 
> v2: Small cleanups, including cutting some includes and no assert in threads
> v3: Skip if ioctl disabled
> v4: hop around randomly on race tests
> v5: Add fcntl include
> v6: split into two patches
> 
> Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> Cc: Christian Konig <christian.koenig@amd.com>
> Cc: Simona Vetter <simona@ffwll.ch>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Signed-off-by: Vitaly Prosyak <vitaly.prosyak@amd.com>
> Signed-off-by: David Francis <David.Francis@amd.com>
> Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>  tests/intel/gem_change_handle.c | 726 ++++++++++++++++++++++++++++++++
>  tests/meson.build               |   1 +
>  2 files changed, 727 insertions(+)
>  create mode 100644 tests/intel/gem_change_handle.c

Applied, thank you all!

Regards,
Kamil

> 
> diff --git a/tests/intel/gem_change_handle.c b/tests/intel/gem_change_handle.c
> new file mode 100644
> index 000000000..06dddfe89
> --- /dev/null
> +++ b/tests/intel/gem_change_handle.c
> @@ -0,0 +1,726 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright 2026 Advanced Micro Devices, Inc.
> + * Copyright 2026 Intel Corporation
> + *
> + * GPU-agnostic race condition tests for GEM_CHANGE_HANDLE ioctl
> + *
> + * NOTE: This test is located in tests/intel/ directory because:
> + * 1. All gem_* tests are traditionally placed in tests/intel/ regardless
> + *    of GPU vendor, following IGT convention for GEM-related tests
> + * 2. The test uses i915/gem.h and i915/gem_create.h for GEM object creation
> + *    on Intel platforms, though it works vendor-agnostically via DRM core
> + * 3. Some subtest designs (noop-same-handle, invalid-*, edge-*, functional-*)
> + *    were proposed by Simona Vetter (Intel), hence Intel copyright header
> + *
> + */
[cut]
