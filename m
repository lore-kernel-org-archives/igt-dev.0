Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327FF606A330
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 16:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HY9Juvzz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC95610E28F;
	Fri, 11 Dec 2026 16:52:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 432E910EE2E
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797007892; x=1828543892;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=7iVzmSPgzGipFO25boNu7TVlAo6yMCml1k2aYxgne3M=;
 b=HY9JuvzzRt2l+cL6kbvQqEEkk2xwRuKlm7x03r5K/bYGq08TGEQLOxQe
 JpD+uSfXxXQZHitrf8n/ubE13RSZ7YdGO0/cRK+tK/8NC6VY58l1mcb8F
 X4n6DXnlc6BeGYH7x6DGO+1nubplcoqj0NqJtq5SHyCPuEn61AWTDVcDR
 f5hszbFZStSi144JRDzwPUII3T8hEqR47RPIN5jmrVjmEsA/TybubRYhQ
 tgL2Kwico0EQlna7IMn95a+vQNiCgvuYKDeZ1zFYGx7H/tO50ZnzYR3zq
 UiHMbTgK637S9l/BmaubY7Tnjzu60cgtsYk50/GVZSgu+YZDawJrW24Bd A==;
X-CSE-ConnectionGUID: XeWBK/lySoWp5nd0GV1k4Q==
X-CSE-MsgGUID: /FvoitO9SiyD21yoFQM6UQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="790318"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="790318"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 08:51:31 -0800
X-CSE-ConnectionGUID: 0NMlRt4CTxaFCxvGLQ2QRg==
X-CSE-MsgGUID: 17SUXT91SGu55k8RkljSGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15688838"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 08:51:29 -0800
Date: Fri, 11 Dec 2026 17:51:09 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Cc: igt-dev@lists.freedesktop.org, soham.purkait@intel.com, 
 badal.nilawar@intel.com, riana.tauro@intel.com, anshuman.gupta@intel.com, 
 raag.jadav@intel.com, mallesh.koujalagi@intel.com, sk.anirban@intel.com
Subject: Re: [PATCH v3 1/4] tests/xe_err_injection: add CPER tracefs event
 format validation
Message-ID: <lrx2rxtslg4o7bevixtl4t2balzsw3cs24sot4cj2xr5rd2dis@7ol4xkmmdgb5>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 igt-dev@lists.freedesktop.org, soham.purkait@intel.com, 
 badal.nilawar@intel.com, riana.tauro@intel.com, anshuman.gupta@intel.com, 
 raag.jadav@intel.com, mallesh.koujalagi@intel.com, sk.anirban@intel.com
References: <20261116145410.1649875-1-ravi.kishore.koppuravuri@intel.com>
 <20261116145410.1649875-2-ravi.kishore.koppuravuri@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261116145410.1649875-2-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,
On 2026-11-16 at 20:24:07 +0530, Ravi Kishore Koppuravuri wrote:

small nit about prefix in subject, imho better insert 'intel/':

[PATCH v3 1/4] tests/intel/xe_err_injection: add CPER tracefs event format validation

This aplly also to other patches in this series.

> Add CPER tracefs paths and verify that the existence of xe_error_cper

Please deciper CPER here.

> event and cper_on_query sysfs entry, exposes the expected format fields,
> and supports enable/disable through tracefs and sysfs.
> 
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v3:
>   - Introduced validation of configuring cper_on_query sysfs entry for CPER records
> ---
>  tests/intel/xe_cper.h          |  21 ++++
>  tests/intel/xe_err_injection.c | 180 +++++++++++++++++++++++++++++++++
>  2 files changed, 201 insertions(+)
>  create mode 100644 tests/intel/xe_cper.h
> 
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> new file mode 100644
> index 000000000..706c63715
> --- /dev/null
> +++ b/tests/intel/xe_cper.h
> @@ -0,0 +1,21 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef XE_CPER_H
> +#define XE_CPER_H
> +

Here also write a comment what CPER means.

Regards,
Kamil

> +/* tracefs paths */
> +#define TRACEFS_ROOT		"/sys/kernel/tracing"
> +#define XE_CPER_EVENT_DIR	TRACEFS_ROOT "/events/xe/xe_error_cper"
> +#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR "/enable"
> +#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR "/format"
> +#define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
> +#define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
> +#define TRACEFS_TRACE_CLEAR	TRACEFS_ROOT "/trace"
> +
> +/* Timeout waiting for a trace event to appear (seconds) */
> +#define CPER_EVENT_TIMEOUT_SEC		10
> +
> +#endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index 74ae9b243..6efe092c7 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -18,13 +18,17 @@
>  #include <string.h>
>  #include <time.h>
>  #include <unistd.h>
> +#include <sys/types.h>
> +#include <sys/stat.h>
>  
>  #include "igt.h"
> +#include "lib/igt_device.h"
>  #include "lib/igt_drm_ras_nl.h"
>  #include "lib/intel_chipset.h"
>  #include "lib/intel_reg.h"
>  #include "lib/intel_compute.h"
>  
> +#include "xe_cper.h"
>  #include "xe_drm.h"
>  #include "xe/xe_ioctl.h"
>  #include "xe/xe_mmio.h"
> @@ -531,6 +535,163 @@ static void require_cri_gpu(int fd)
>  		      "This test requires CRI GPU, but found device ID 0x%04x\n", dev_id);
[cut]
