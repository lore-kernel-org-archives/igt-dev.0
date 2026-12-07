Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9EA606A6AA
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c0w8B76m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37E6310EA55;
	Mon,  7 Dec 2026 14:36:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0342C10EA55
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 14:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654151; x=1828190151;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=6uuD9B3B4gU7gN/jk2hd6iGgQ1s/7L6gZezEKf+HVKk=;
 b=c0w8B76mlU5286oKtPWtZzXCoJ/8hwTW8w3nuU0xpAXCwYOq2BvaTNpC
 t4C1ktpPvpauhEjGaMi8OOuaGp6d9ZqN9Eg+Kzs7zrvh/nBTiYg3WRHhy
 ReOVdIbm3k/jbY9SlDEllxZs/MZS7yjdqK/gu5B8IrPKdqe9oK3A7Jvt4
 Sya5OHyBbldnT2gkOXeiXjpVjJXKoDg14ogkk2D1y6oDcdjnxtuIfPgrJ
 Um6sPpHWJAgmIOnvmNvsasFlR+YBegfknZFZItQT7Mgmfu3uXHQkyVWn+
 rNVfklWAQeGPHR0hGGaL4YlHJPRQU/Zv+UMTatztSxwvLtc8H3P8ogZxk Q==;
X-CSE-ConnectionGUID: OSM0ETVUQ0OSdu6/KDt5Bg==
X-CSE-MsgGUID: lXnAnHiWTxSrV+tCZH9+CA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5550562"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5550562"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:35:45 -0800
X-CSE-ConnectionGUID: nYnGtaG9Rli8LSXPdMZNPw==
X-CSE-MsgGUID: AcV+rJL4R5StxTrVb7y44Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14819251"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:35:44 -0800
Date: Mon, 7 Dec 2026 15:35:27 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: "Li, Yuling" <Yuling.Li@amd.com>
Cc: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, 
 "Prosyak, Vitaly" <Vitaly.Prosyak@amd.com>, "LIPSKI,
 IVAN" <IVAN.LIPSKI@amd.com>, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t] tests/kms_plane_cursor: add native cursor test
 with multiple overlays
Message-ID: <isks2izz6frpmbdyd5tpnn5qwt4bsstckbgfrwltxcnvsrtmlp@vbqprtdnszqz>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 "Li, Yuling" <Yuling.Li@amd.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, 
 "Prosyak, Vitaly" <Vitaly.Prosyak@amd.com>, "LIPSKI,
 IVAN" <IVAN.LIPSKI@amd.com>, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>
References: <20261120073049.91138-1-Yuling.Li@amd.com>
 <BY5PR12MB4228DE1EADD63B9F9F124566F6572@BY5PR12MB4228.namprd12.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <BY5PR12MB4228DE1EADD63B9F9F124566F6572@BY5PR12MB4228.namprd12.prod.outlook.com>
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

Hi Li,,
On 2026-12-07 at 09:13:59 +0000, Li, Yuling wrote:
> AMD General
> 
> +Cc: @LIPSKI, IVAN<mailto:IVAN.LIPSKI@amd.com>
> 
> Hi Ivan,
> 
> Could you please review the AMD display / multi-overlay cursor coverage in this patch?

Please subscribe to igt-dev mailing list or expect delays in
reaching it.

grep -A2 subscribe *

CONTRIBUTING.md:- If you plan to contribute regularly, please subscribe to igt-dev mailinglist:
CONTRIBUTING.md-  https://lists.freedesktop.org/mailman/listinfo/igt-dev

Sidenote: please also avoid top-posting, and do not cite a header
with all fields like 'From:' etc. When citing, you can also cut off
main body, see example 'cut' below.

> 
> Best regards,
> Yuling
> 
> ________________________________
> From: Li, Yuling <Yuling.Li@amd.com>
> Sent: Friday, November 20, 2026 3:30 PM
> To: igt-dev@lists.freedesktop.org <igt-dev@lists.freedesktop.org>
> Cc: Prosyak, Vitaly <Vitaly.Prosyak@amd.com>; Li, Yuling <Yuling.Li@amd.com>
> Subject: [PATCH i-g-t] tests/kms_plane_cursor: add native cursor test with multiple overlays
> 
> Exercise native cursor visibility while three overlay planes are
> switched between quadrant positions.
> 
> This reproduces incorrect cursor suppression when a split overlay
> is mistaken for a split partner that covers the lower pipe.
> The issue exposed by this test was fixed in Linux kernel.
> 
> Signed-off-by: Yuling Li <Yuling.Li@amd.com>
> ---
>  tests/kms_plane_cursor.c | 233 ++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 228 insertions(+), 5 deletions(-)
> 
> diff --git a/tests/kms_plane_cursor.c b/tests/kms_plane_cursor.c
> index 4b69f1a17..48e5a1c13 100644
> --- a/tests/kms_plane_cursor.c
> +++ b/tests/kms_plane_cursor.c
> @@ -24,7 +24,7 @@
>   * TEST: kms plane cursor
>   * Category: Display
>   * Description: Tests cursor interactions with primary and overlay planes.
> - * Driver requirement: i915, xe
> + * Driver requirement: i915, xe, amdgpu

No need for adding here amdgpu unless you will use testlist
generation. For this, ask you CI team.

>   * Mega feature: General Display Features
>   */
> 
> @@ -37,6 +37,10 @@
>   * SUBTEST: primary
>   * Description: Tests atomic cursor positioning on primary plane
>   *
> + * SUBTEST: multi-overlay
> + * Description: Tests native cursor positioning with three overlays arranged in
> + *              quadrants while switching their positions
> + *
>   * SUBTEST: viewport
>   * Description: Tests atomic cursor positioning on primary plane and overlay plane
>   *              with buffer larger than viewport used for display
> @@ -47,13 +51,14 @@
>   *
>   * Some assumptions made:
>   * - Cursor planes can be placed on top of overlay planes
> - * - DRM index indicates z-ordering, higher index = higher z-order
> + * - Overlay z-order follows zpos, with plane ID used to break ties

I am not sure here if this is correct for other drivers.
+cc Karthik and Swati



Regards,
Kamil

>   */
> 
>  enum {
>          TEST_PRIMARY = 0,
>          TEST_OVERLAY = 1 << 0,
>          TEST_VIEWPORT = 1 << 1,
> +       TEST_MPO = 1 << 2,
>  };
> 
[cut]
