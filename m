Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B399606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R53FMxzl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA83710E38F;
	Thu, 10 Dec 2026 10:53:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9296210E38F
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 10:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796899945; x=1828435945;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=y35xRqZY0nQvdRvfjmvb6F1y+c36n6VwFccJnM4sfCs=;
 b=R53FMxzlCdJV0DVf/eGMgARa5QjdAUtnyVAcPCSL2AsOEZJXUPbNXZ9N
 lv2ETnRBbFtWPDWU5NCxuIgVAD6c7PxlFnI8xl3spMxqlWYmWOfaZtTH+
 jboj4m+E8oBJgnefDUvzxL6ilhqw88nMB0W7/piBJrm7BwZVgBMkfAfLf
 4mKadlZFtzWkOg5Kjm8SKlJst0qWvyU6FuVZaLJJ8sVBsmbLfKwswTBO/
 2gFhQlujAHGGHuCRUMM+NE7sA/eGv9WXnNVV39azsLrwRk+8El9E4Sg5H
 UFEWkgv4PuwU78R05FpFztRny6UzoZ+RZDOHOAH6cyAdWJVpilQqk6IAX A==;
X-CSE-ConnectionGUID: DmsBjBTISRavAWuu+mjD8g==
X-CSE-MsgGUID: +dYP2NLoQa6EsU7RsNrLEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="6002437"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="6002437"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:52:25 -0800
X-CSE-ConnectionGUID: 6lW9JFPVSYOPAhEBIlO7dg==
X-CSE-MsgGUID: ruodB0RFTTGz17ej8KpHmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15511107"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.32])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:52:24 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 igt-dev@lists.freedesktop.org
Cc: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 kamil.konieczny@linux.intel.com, krzysztof.karas@intel.com,
 krzysztof.niemiec@intel.com
Subject: Re: [PATCH i-g-t] lib/igt_macros: Add dependency-free header and
 use it for ARRAY_SIZE
In-Reply-To: <aa178c51354145bff4084b0ed0bc918138764119.1796891287.git.sebastian.brzezinka@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <aa178c51354145bff4084b0ed0bc918138764119.1796891287.git.sebastian.brzezinka@intel.com>
Date: Thu, 10 Dec 2026 12:52:19 +0200
Message-ID: <b55ba4b3a6bda3168d11ba030fcd9a68aff1b57a@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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

On Thu, 10 Dec 2026, Sebastian Brzezinka <sebastian.brzezinka@intel.com> wr=
ote:
> ARRAY_SIZE() lives in drmtest.h, which drags in xf86drm.h and igt_core.h.
> Tools and small library objects that only need the macro have worked
> around this by defining their own copy.
>
> Add lib/igt_macros.h as a home for pure preprocessor helpers. It has no
> Move ARRAY_SIZE() there, keep drmtest.h including it so existing users
> are unaffected.

"It has no"?

I suggest *not* including igt_macros.h from drmtest.h because drmtest.h
*itself* doesn't need ARRAY_SIZE(). Just add the includes where
ARRAY_SIZE() is needed.

It will seem like unnecessary churn, but in the long run, it's just much
better to include what you need, everywhere, and not include anything
extra.

Other than that, good stuff.

BR,
Jani.





>
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  lib/drmtest.h                        |  9 +--------
>  lib/i915/intel_decode.c              |  5 +----
>  lib/i915/perf.c                      |  3 +--
>  lib/i915/perf_data_reader.c          |  2 +-
>  lib/igt_drm_clients.c                |  5 +----
>  lib/igt_macros.h                     | 28 ++++++++++++++++++++++++++++
>  lib/igt_map.c                        |  3 +--
>  lib/tests/igt_stats.c                |  3 +--
>  lib/xe/xe_oa_data_reader.c           |  2 +-
>  tests/amdgpu/amd_mem.c               |  5 +----
>  tools/cnl_compute_wrpll.c            |  3 +--
>  tools/gputop.c                       |  3 +--
>  tools/i915-perf/i915_perf_recorder.c |  2 +-
>  tools/intel_gpu_top.c                |  3 +--
>  tools/intel_reg_spec.h               |  6 ++----
>  tools/skl_compute_wrpll.c            |  2 +-
>  tools/skl_ddb_allocation.c           |  2 +-
>  17 files changed, 45 insertions(+), 41 deletions(-)
>  create mode 100644 lib/igt_macros.h
>
> diff --git a/lib/drmtest.h b/lib/drmtest.h
> index 012de9dee..6e556df45 100644
> --- a/lib/drmtest.h
> +++ b/lib/drmtest.h
> @@ -37,6 +37,7 @@
>  #include <xf86drm.h>
>=20=20
>  #include "igt_core.h"
> +#include "igt_macros.h"
>=20=20
>  int __get_drm_device_name(int fd, char *name, int name_size);
>=20=20
> @@ -83,14 +84,6 @@ void __set_forced_driver(const char *name);
>=20=20
>  unsigned int drm_get_chipset(int fd);
>=20=20
> -/**
> - * ARRAY_SIZE:
> - * @arr: static array
> - *
> - * Macro to compute the size of the static array @arr.
> - */
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> -
>  /**
>   * ALIGN:
>   * @v: value to be aligned
> diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
> index 0b404ae53..5cb7f4fd4 100644
> --- a/lib/i915/intel_decode.c
> +++ b/lib/i915/intel_decode.c
> @@ -32,6 +32,7 @@
>=20=20
>  #include "intel_chipset.h"
>  #include "intel_decode.h"
> +#include "igt_macros.h"
>=20=20
>  /* Struct for tracking intel_decode state. */
>  struct intel_decode {
> @@ -84,10 +85,6 @@ static char saved_s2_set =3D 0, saved_s4_set =3D 0;
>  static uint32_t head_offset =3D 0xffffffff;	/* undefined */
>  static uint32_t tail_offset =3D 0xffffffff;	/* undefined */
>=20=20
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(A) (sizeof(A)/sizeof(A[0]))
> -#endif
> -
>  #define BUFFER_FAIL(_count, _len, _name) do {			\
>      fprintf(out, "Buffer size too small in %s (%d < %d)\n",	\
>  	    (_name), (_count), (_len));				\
> diff --git a/lib/i915/perf.c b/lib/i915/perf.c
> index 9eb1141d4..461501cc5 100644
> --- a/lib/i915/perf.c
> +++ b/lib/i915/perf.c
> @@ -68,8 +68,7 @@
>  #include "i915_perf_metrics_acmgt3.h"
>  #include "i915_perf_metrics_mtlgt2.h"
>  #include "i915_perf_metrics_mtlgt3.h"
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> +#include "igt_macros.h"
>=20=20
>  static int
>  perf_ioctl(int fd, unsigned long request, void *arg)
> diff --git a/lib/i915/perf_data_reader.c b/lib/i915/perf_data_reader.c
> index 2272ae2c6..eed7cf81b 100644
> --- a/lib/i915/perf_data_reader.c
> +++ b/lib/i915/perf_data_reader.c
> @@ -35,9 +35,9 @@
>  #include "intel_chipset.h"
>  #include "perf.h"
>  #include "perf_data_reader.h"
> +#include "igt_macros.h"
>=20=20
>  #define MAX(a,b) ((a) > (b) ? (a) : (b))
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
>=20=20
>  static inline bool
>  oa_report_ctx_is_valid(const struct intel_perf_devinfo *devinfo,
> diff --git a/lib/igt_drm_clients.c b/lib/igt_drm_clients.c
> index 94e27f84b..5b7b9ba39 100644
> --- a/lib/igt_drm_clients.c
> +++ b/lib/igt_drm_clients.c
> @@ -19,10 +19,7 @@
>=20=20
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
> -
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
> -#endif
> +#include "igt_macros.h"
>=20=20
>  /**
>   * igt_drm_clients_init:
> diff --git a/lib/igt_macros.h b/lib/igt_macros.h
> new file mode 100644
> index 000000000..546fb8d9a
> --- /dev/null
> +++ b/lib/igt_macros.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright =C2=A9 2026 Intel Corporation
> + */
> +
> +#ifndef IGT_MACROS_H
> +#define IGT_MACROS_H
> +
> +/*
> + * Dependency-free helper macros.
> + *
> + * This header must stay free of any #include of other IGT or system hea=
ders
> + * so that tools and small library objects can use these helpers without
> + * pulling in igt_core.h, drmtest.h and friends. Only pure preprocessor
> + * helpers belong here.
> + */
> +
> +/**
> + * ARRAY_SIZE:
> + * @arr: static array
> + *
> + * Macro to compute the number of elements of the static array @arr.
> + */
> +#ifndef ARRAY_SIZE
> +#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> +#endif
> +
> +#endif /* IGT_MACROS_H */
> diff --git a/lib/igt_map.c b/lib/igt_map.c
> index ffa1e6bea..c6cdbfce7 100644
> --- a/lib/igt_map.c
> +++ b/lib/igt_map.c
> @@ -36,8 +36,7 @@
>  #include <stdlib.h>
>=20=20
>  #include "igt_map.h"
> -
> -#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
> +#include "igt_macros.h"
>=20=20
>  /*
>   * From Knuth -- a good choice for hash/rehash values is p, p-2 where
> diff --git a/lib/tests/igt_stats.c b/lib/tests/igt_stats.c
> index f4c09e22f..bc3092030 100644
> --- a/lib/tests/igt_stats.c
> +++ b/lib/tests/igt_stats.c
> @@ -24,8 +24,7 @@
>=20=20
>  #include "igt_core.h"
>  #include "igt_stats.h"
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> +#include "igt_macros.h"
>=20=20
>  static void push_fixture_1(igt_stats_t *stats)
>  {
> diff --git a/lib/xe/xe_oa_data_reader.c b/lib/xe/xe_oa_data_reader.c
> index b463f63c4..3dd5af80a 100644
> --- a/lib/xe/xe_oa_data_reader.c
> +++ b/lib/xe/xe_oa_data_reader.c
> @@ -18,9 +18,9 @@
>  #include "intel_chipset.h"
>  #include "xe_oa.h"
>  #include "xe_oa_data_reader.h"
> +#include "igt_macros.h"
>=20=20
>  #define MAX(a,b) ((a) > (b) ? (a) : (b))
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
>=20=20
>  static inline bool
>  oa_report_ctx_is_valid(const struct intel_xe_perf_devinfo *devinfo,
> diff --git a/tests/amdgpu/amd_mem.c b/tests/amdgpu/amd_mem.c
> index 310ddf1a2..9960a7006 100644
> --- a/tests/amdgpu/amd_mem.c
> +++ b/tests/amdgpu/amd_mem.c
> @@ -36,14 +36,11 @@
>  #include <sys/ptrace.h>
>  #include <sys/prctl.h>
>  #include <pthread.h>
> +#include "igt_macros.h"
>=20=20
>  #define GB(x) ((x) * 1024ULL * 1024ULL * 1024ULL)
>  #define DRM_GEM_MAP_SHIFT 20
>=20=20
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
> -#endif
> -
>  static void test_mmap_large(amdgpu_device_handle dev);
>  static void memory_alloc_all(amdgpu_device_handle dev, bool userq);
>  static void amdgpu_memory_alloc(amdgpu_device_handle device, bool userq);
> diff --git a/tools/cnl_compute_wrpll.c b/tools/cnl_compute_wrpll.c
> index 9caf69f13..ba43dcc9a 100644
> --- a/tools/cnl_compute_wrpll.c
> +++ b/tools/cnl_compute_wrpll.c
> @@ -30,8 +30,7 @@
>  #include <stdlib.h>
>  #include <string.h>
>  #include <math.h>
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> +#include "igt_macros.h"
>=20=20
>  static inline uint64_t div_u64(uint64_t dividend, uint32_t divisor)
>  {
> diff --git a/tools/gputop.c b/tools/gputop.c
> index fb1ee0fcf..6c83ee6f6 100644
> --- a/tools/gputop.c
> +++ b/tools/gputop.c
> @@ -30,6 +30,7 @@
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
>  #include "igt_profiling.h"
> +#include "igt_macros.h"
>=20=20
>  enum utilization_type {
>  	UTILIZATION_TYPE_ENGINE_TIME,
> @@ -42,8 +43,6 @@ enum intel_driver_type {
>  	INTEL_DRIVER_UNKNOWN,
>  };
>=20=20
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> -
>  static const char *bars[] =3D { " ", "=E2=96=8F", "=E2=96=8E", "=E2=96=
=8D", "=E2=96=8C", "=E2=96=8B", "=E2=96=8A", "=E2=96=89", "=E2=96=88" };
>=20=20
>  #define ANSI_HEADER "\033[7m"
> diff --git a/tools/i915-perf/i915_perf_recorder.c b/tools/i915-perf/i915_=
perf_recorder.c
> index 3f3692dc8..e8842c5b3 100644
> --- a/tools/i915-perf/i915_perf_recorder.c
> +++ b/tools/i915-perf/i915_perf_recorder.c
> @@ -50,9 +50,9 @@
>  #include "i915/perf_data.h"
>=20=20
>  #include "i915_perf_recorder_commands.h"
> +#include "igt_macros.h"
>=20=20
>  #define ALIGN(v, a) (((v) + (a)-1) & ~((a)-1))
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof((arr)[0]))
>  #define MAX(a,b) ((a) > (b) ? (a) : (b))
>  #define MIN(a,b) ((a) < (b) ? (a) : (b))
>=20=20
> diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
> index 6155272eb..4b94de998 100644
> --- a/tools/intel_gpu_top.c
> +++ b/tools/intel_gpu_top.c
> @@ -49,8 +49,7 @@
>  #include "igt_perf.h"
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> +#include "igt_macros.h"
>=20=20
>  struct pmu_pair {
>  	uint64_t cur;
> diff --git a/tools/intel_reg_spec.h b/tools/intel_reg_spec.h
> index af396a294..b8c6d9e99 100644
> --- a/tools/intel_reg_spec.h
> +++ b/tools/intel_reg_spec.h
> @@ -24,6 +24,8 @@
>  #ifndef __INTEL_REG_SPEC_H__
>  #define __INTEL_REG_SPEC_H__
>=20=20
> +#include "igt_macros.h"
> +
>  enum port_addr {
>  	/* Negative port numbers are not real sideband ports. */
>  	PORT_MMIO_32 =3D -127,
> @@ -77,10 +79,6 @@ struct reg {
>  	char *name;
>  };
>=20=20
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(x) (sizeof(x)/sizeof(x[0]))
> -#endif
> -
>  static inline void *recalloc(void *ptr, size_t nmemb, size_t size)
>  {
>  	return realloc(ptr, nmemb * size);
> diff --git a/tools/skl_compute_wrpll.c b/tools/skl_compute_wrpll.c
> index 0e5965cf8..25b759515 100644
> --- a/tools/skl_compute_wrpll.c
> +++ b/tools/skl_compute_wrpll.c
> @@ -31,9 +31,9 @@
>  #include <string.h>
>=20=20
>  #include "igt_stats.h"
> +#include "igt_macros.h"
>=20=20
>  #define U64_MAX         ((uint64_t)~0ULL)
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
>=20=20
>  #define WARN(cond, msg)	printf(msg)
>=20=20
> diff --git a/tools/skl_ddb_allocation.c b/tools/skl_ddb_allocation.c
> index ff4c0aaff..c538d2f95 100644
> --- a/tools/skl_ddb_allocation.c
> +++ b/tools/skl_ddb_allocation.c
> @@ -26,6 +26,7 @@
>  #include <stdbool.h>
>  #include <stddef.h>
>  #include <string.h>
> +#include "igt_macros.h"
>=20=20
>  /**
>   * container_of - cast a member of a structure out to the containing str=
ucture
> @@ -46,7 +47,6 @@
>=20=20
>  #define I915_MAX_PIPES	3
>  #define I915_MAX_PLANES	3
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
>=20=20
>  #define for_each_pipe(p) for ((p) =3D 0; (p) < 3; (p)++)
>  #define for_each_plane(pipe, p) for ((p) =3D 0; (p) < 3; (p)++)

--=20
Jani Nikula, Intel
