Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B925606A32C
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 17:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fkvssH9h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C16A210E0FD;
	Thu,  3 Dec 2026 17:08:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A50710E02D
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 17:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796317618; x=1827853618;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=/bMVApctUh1EGvFAKnR0MBcmq61Ld412Hs2sWxWbUEk=;
 b=fkvssH9h/gR/WYpK53VUJKpfxDZbuurU0eRqIWXmaUq71Ic4TPyoDiyg
 I9wMvZw8aEpq4Fv9LOuXzZm3+z9K4/i6bXUJhnIspY66YRpl33Fue5nQX
 1tvQfFAdemNUpRf602mRbldeAMiLjAcD/Nd42TTnlTd5EIzKPjcDaYUUa
 MuyXn/qX29lIP42wBBu7UTQ+iZQeOFLfjFFXYupiVPhRO+ooS7MquOBnl
 FaKvOYIul3Iwipjrid4YVA9Pem572SC96aI7n8AUJoQDykRs4MKe4k5Bo
 5nJCHTNSn16Hr2KqHYd2t41AXiNcxZ3xi0L/xZ5S8ZN2D9aNEdR8kRHHy A==;
X-CSE-ConnectionGUID: 69i77ye/SHuvEvVW3f47Jw==
X-CSE-MsgGUID: ZS2kLC1RQz2ISe/YgLVToA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5141968"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5141968"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:06:57 -0800
X-CSE-ConnectionGUID: ST2gZ+U5Sjq1TZcjmW5JYQ==
X-CSE-MsgGUID: GAekz+5PRQKnc8euB+Zx4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="14103719"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:06:49 -0800
Date: Thu, 3 Dec 2026 18:06:46 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Gyeyoung Baek <gye976@gmail.com>
Cc: igt-dev@lists.freedesktop.org, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: Re: [PATCH i-g-t 2/3] lib/igt_drm_clients: Also scan accel device
 nodes
Message-ID: <qnsewnw4gykyacqu2qcuywcks2po42gvsmsp3at2umudy5azft@ygtff3uidlxn>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Gyeyoung Baek <gye976@gmail.com>, igt-dev@lists.freedesktop.org, 
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
References: <20261121094225.628262-1-gye976@gmail.com>
 <20261121094225.628262-3-gye976@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261121094225.628262-3-gye976@gmail.com>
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

Hi Gyeyoung,
On 2026-11-21 at 18:41:56 +0900, Gyeyoung Baek wrote:
> Scan accel nodes (major 261) for clients in addition to DRM nodes
> (major 226).
> 
> Accel drivers print the same drm-usage-stats fdinfo through
> drm_show_fdinfo() in the DRM core, so the existing fdinfo parsing works
> as is.
> 
> Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  lib/igt_drm_clients.c | 15 ++++++++++-----
>  lib/igt_drm_clients.h |  2 +-
>  2 files changed, 11 insertions(+), 6 deletions(-)
> 
> diff --git a/lib/igt_drm_clients.c b/lib/igt_drm_clients.c
> index 0b515c5aa..4ab49a6b5 100644
> --- a/lib/igt_drm_clients.c
> +++ b/lib/igt_drm_clients.c
> @@ -428,15 +428,20 @@ static bool is_drm_fd(int fd_dir, const char *name, dev_t *rdev)
>  	int ret;
>  
>  	ret = fstatat(fd_dir, name, &stat, 0);
> +	if (ret)
> +		return false;
>  
> -	if (ret == 0 &&
> -	    (stat.st_mode & S_IFMT) == S_IFCHR &&
> -	    major(stat.st_rdev) == 226) {
> +	if ((stat.st_mode & S_IFMT) != S_IFCHR)
> +		return false;
> +
> +	switch (major(stat.st_rdev)) {
> +	case 226: /* DRM */
> +	case 261: /* accel */
>  		*rdev = stat.st_rdev;
>  		return true;
> +	default:
> +		return false;
>  	}
> -
> -	return false;
>  }
>  
>  static void clients_update_max_lengths(struct igt_drm_clients *clients)
> diff --git a/lib/igt_drm_clients.h b/lib/igt_drm_clients.h
> index 288f58b89..f2a7bab97 100644
> --- a/lib/igt_drm_clients.h
> +++ b/lib/igt_drm_clients.h
> @@ -64,7 +64,7 @@ struct igt_drm_client {
>  	struct igt_drm_client_regions *regions; /* Memory regions present in this client, to map with memory usage. */
>  	struct igt_drm_client_engines *engines; /* Engines used by this client, to map with busynees data. */
>  	unsigned long id; /* DRM client id from fdinfo. */
> -	dev_t rdev; /* Device number of the DRM node this client fd refers to. */
> +	dev_t rdev; /* Device number of the DRM or accel node this client fd refers to. */
>  	unsigned int pid; /* PID which has this DRM fd open. */
>  	char pid_str[10]; /* Cached PID representation. */
>  	char name[24]; /* Process name of the owning PID. */
> -- 
> 2.43.0
> 
