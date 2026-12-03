Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC31606A32D
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 17:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RNs8Fy7X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A014310E0FD;
	Thu,  3 Dec 2026 17:09:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C38B10E0FD
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 17:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796317709; x=1827853709;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=jN0QsPnHPrTGuI2AMLc1vMN5AM7EGCSIrQ3YbQT/P0w=;
 b=RNs8Fy7XoBNxK2JJlK2XzipuUF3zt0SGym+FyA+bdyRg3JwijkyXd31M
 E2zMVKP0N4SyT/brh6B5/RnBfNc9i/AdnuLZ+1z5+smDWjSRzhh4JAQDo
 zHeXG7j4cN9C7XVTbeJNKCaavOT79FNnJKvAaVB94tnGq0x0ztZ9JWqSO
 +uvvlC0ZbiDvVJ4Ea7C7AJ1JP548eoqhI1D+aFx8P0N9fEvrp5bzgql1C
 H1XlUiF0/pDsQCCrxeKTpIAK882qZN7S8PK1Cfy6qI/6M5HGlYsa/eWcI
 r268Ik48ytO88czyXLmlYZ6Y2lZ3sLEWVba/WR/sR1ZpkQFLwojgglBxG w==;
X-CSE-ConnectionGUID: AuV0+p9pTlaUUyVrVzFGOA==
X-CSE-MsgGUID: bxH1+CBpTGyMP+joSX3M3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5148407"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5148407"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:08:28 -0800
X-CSE-ConnectionGUID: tq9v6AYiSPe/BhFlkBTx/g==
X-CSE-MsgGUID: mx6RfybiRaCFc2KOihQ0zQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13652931"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:08:28 -0800
Date: Thu, 3 Dec 2026 18:08:24 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Gyeyoung Baek <gye976@gmail.com>
Cc: igt-dev@lists.freedesktop.org, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: Re: [PATCH i-g-t 3/3] tools/gputop: Show device node and driver name
 in client header
Message-ID: <cvs4lcr2olxamvndtrsyj6cezjh7wv5kjzadarmh5zsyomsiwq@ewblvideabhd>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Gyeyoung Baek <gye976@gmail.com>, igt-dev@lists.freedesktop.org, 
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
References: <20261121094225.628262-1-gye976@gmail.com>
 <20261121094225.628262-4-gye976@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261121094225.628262-4-gye976@gmail.com>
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
On 2026-11-21 at 18:41:57 +0900, Gyeyoung Baek wrote:
> Show the device node name and the driver name in the client header
> instead of "DRM minor N".
> 
> Before:
>   DRM minor 128
>   DRM minor 0
> 
> After:
>   renderD128 (panthor)
>   accel0 (rocket)
> 
> The minor alone does not tell which device or driver the clients belong
> to, and since accel nodes share minor numbers with DRM nodes,
> "DRM minor 0" cannot even tell card0 from accel0.
> 
> Take the node name from sysfs and the driver name from the drm-driver
> fdinfo key.
> 
> Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  lib/igt_drm_clients.c |  1 +
>  lib/igt_drm_clients.h |  1 +
>  tools/gputop.c        | 33 ++++++++++++++++++++++++++++++---
>  3 files changed, 32 insertions(+), 3 deletions(-)
> 
> diff --git a/lib/igt_drm_clients.c b/lib/igt_drm_clients.c
> index 4ab49a6b5..94e27f84b 100644
> --- a/lib/igt_drm_clients.c
> +++ b/lib/igt_drm_clients.c
> @@ -188,6 +188,7 @@ igt_drm_client_add(struct igt_drm_clients *clients,
>  
>  	c->id = info->id;
>  	c->rdev = rdev;
> +	snprintf(c->driver, sizeof(c->driver), "%s", info->driver);
>  	c->clients = clients;
>  
>  	/* Engines */
> diff --git a/lib/igt_drm_clients.h b/lib/igt_drm_clients.h
> index f2a7bab97..54bd12147 100644
> --- a/lib/igt_drm_clients.h
> +++ b/lib/igt_drm_clients.h
> @@ -65,6 +65,7 @@ struct igt_drm_client {
>  	struct igt_drm_client_engines *engines; /* Engines used by this client, to map with busynees data. */
>  	unsigned long id; /* DRM client id from fdinfo. */
>  	dev_t rdev; /* Device number of the DRM or accel node this client fd refers to. */
> +	char driver[128]; /* DRM driver name from fdinfo. */
>  	unsigned int pid; /* PID which has this DRM fd open. */
>  	char pid_str[10]; /* Cached PID representation. */
>  	char name[24]; /* Process name of the owning PID. */
> diff --git a/tools/gputop.c b/tools/gputop.c
> index e89a1e53e..fb1ee0fcf 100644
> --- a/tools/gputop.c
> +++ b/tools/gputop.c
> @@ -252,27 +252,54 @@ static char *get_frequencies(dev_t rdev)
>  	return NULL;
>  }
>  
> +/*
> + * Get the device node name (e.g. card0, renderD128) from sysfs, falling back
> + * to the major:minor numbers.
> + */
> +static void get_node_name(dev_t rdev, char *buf, size_t size)
> +{
> +	char path[64];
> +	char link[256];
> +	const char *name;
> +	ssize_t len;
> +
> +	snprintf(path, sizeof(path), "/sys/dev/char/%u:%u",
> +		 major(rdev), minor(rdev));
> +	len = readlink(path, link, sizeof(link) - 1);
> +	if (len == -1) {
> +		snprintf(buf, size, "%u:%u", major(rdev), minor(rdev));
> +		return;
> +	}
> +	link[len] = '\0';
> +
> +	name = strrchr(link, '/');
> +	snprintf(buf, size, "%s", name ? name + 1 : link);
> +}
> +
>  static int
>  print_client_header(struct igt_drm_client *c, int lines, int con_w, int con_h,
>  		    int *engine_w)
>  {
>  	int ret, len;
>  	char *freq_info = NULL;
> +	char node[256];
>  
>  	if (lines++ >= con_h)
>  		return lines;
>  
> +	get_node_name(c->rdev, node, sizeof(node));
> +
>  	printf(ANSI_HEADER);
>  
>  	/* Get frequency information */
>  	freq_info = get_frequencies(c->rdev);
>  
>  	if (freq_info) {
> -		ret = printf("DRM minor %u   Frequency(MHz) %s",
> -			     minor(c->rdev), freq_info);
> +		ret = printf("%s (%s)   Frequency(MHz) %s",
> +			     node, c->driver, freq_info);
>  		free(freq_info);
>  	} else {
> -		ret = printf("DRM minor %u", minor(c->rdev));
> +		ret = printf("%s (%s)", node, c->driver);
>  	}
>  
>  	n_spaces(con_w - ret);
> -- 
> 2.43.0
> 
