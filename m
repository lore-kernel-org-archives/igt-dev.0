Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F902606A325
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DyMg4lT9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08984112342;
	Wed,  2 Dec 2026 16:02:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7CE65112451
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 16:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796227264; x=1827763264;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=pQS/BGI/mwGDjhGgXEh22uNmt0yFK2kGXYQpKuLwVnY=;
 b=DyMg4lT90UF5w4WT8Dy1egeoA9hbfs4yud3Jc2MGhH+RCQkdxlJ2OowU
 QxhxyjZo0cSCyKIYEi2CN0M1HEitCrGY59kUmqm4BWN4gWg2mp6IC+/UD
 6H4e1TDZf/nRluFJIWAsMsw4njMtnJscKXxnrHqdgGrJbIUwDhazZBepr
 QfVPJB/Uqe4elSth0XN3jOQp94VJxqf4yRs4EZvSp3Q/Zwwfk0rMbvI62
 gVKThzhB6QOZ9+7OMIsWpetDLNfsXK8/HXipe9o0L12rY4u8bdEXp5OXL
 IPln1Woscga3Xj8uLyeACpK6LrMT5DhZ2wzaRmsXaXR7ZUZLEZDY2OyOG A==;
X-CSE-ConnectionGUID: Z3glJ5mrRt28Bntwyt2/JA==
X-CSE-MsgGUID: CkSYaB+fT4eVfOZIa8gIDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5072877"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5072877"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:01:03 -0800
X-CSE-ConnectionGUID: 2c16KEonQ6SJ0jWP6qwxYg==
X-CSE-MsgGUID: fkJpacnbTUanNsrD7xmL+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13659434"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:01:01 -0800
Date: Wed, 2 Dec 2026 17:00:42 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Gustavo Sousa <gustavo.sousa@intel.com>
Subject: Re: [PATCH i-g-t v3 1/3] runner/executor: Build test command line
 before fork
Message-ID: <zrqf666jgmgrm3o33swjixiuidbi4bbyx4df6o25dlzhhtlsfq@d7lwolrtvhhh>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 igt-dev@lists.freedesktop.org, Gustavo Sousa <gustavo.sousa@intel.com>
References: <20261201171719.69166-1-kamil.konieczny@linux.intel.com>
 <20261201171719.69166-2-kamil.konieczny@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201171719.69166-2-kamil.konieczny@linux.intel.com>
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

Hi igt-dev,
On 2026-12-01 at 18:17:16 +0100, Kamil Konieczny wrote:
> Create a separate test command line building in main runner
> process before forking, so it could be later processed for other
> purposes like reporting.
> 
> v2: free cmd line before closing fd, rename label (Gustavo)
> 
> Signed-off-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Sorry, I forgot to add here r-b from Gustavo, as this patch didn't change.


Regards,
Kamil

> ---
>  runner/executor.c | 68 ++++++++++++++++++++++++++++++-----------------
>  1 file changed, 43 insertions(+), 25 deletions(-)
> 
> diff --git a/runner/executor.c b/runner/executor.c
> index 8103c2a52..5bd95b929 100644
> --- a/runner/executor.c
> +++ b/runner/executor.c
> @@ -1618,28 +1618,29 @@ static int monitor_output(pid_t child,
>  	return killed;
>  }
[cut]
