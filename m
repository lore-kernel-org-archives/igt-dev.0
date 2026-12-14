Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B66606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EjzbmBGU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DE7010E4B1;
	Mon, 14 Dec 2026 19:16:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF96610E4B1
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 19:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797275698; x=1828811698;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=w2dSEgLAxMOxMGg1NB/ll8XHSv3n9bZwG1Uh9+NamOI=;
 b=EjzbmBGUCUFVUIIkRHV9aMrwPwS8j+anj/kMViSkh/MALajcB74XPFkT
 4c5KYR+r2f4TqGfFSECxYDPE881PesE0k1W6dGCc7px/BTO55vEkTtRFq
 qpz5aFXXmCuZHDd40P7QfGlfc5Hmi2mTinGTtZgaYKRFQnNlvHANaosIN
 q+bfaowZqK9TvX4WhW1NjBYVBkxd8V0hZneoMOd08AKpTvjBP5uFUTFQn
 xA0Zr1pp234bfqRIHN/CsZolirKvnMSCic7c5vk3FIgANhq3Ny7D8COYA
 73s7cNpIBvBSJ2VL3nt0cFbfIyP7v1ZKmvt9A6w2h3NnrR2a7QZLNux0u Q==;
X-CSE-ConnectionGUID: c6o3CrSRToKUaT8G42U4GA==
X-CSE-MsgGUID: Zm91N8l8S8OfjzPd63/0Zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6227605"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6227605"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:14:58 -0800
X-CSE-ConnectionGUID: 3TtzQ8joRXizDeAApswZtw==
X-CSE-MsgGUID: QJ/x6KDJQa6Z/4cfVMg+Cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="18736361"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:14:56 -0800
Date: Mon, 14 Dec 2026 20:14:54 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Cc: Krzysztof Niemiec <krzysztof.niemiec@intel.com>, 
 igt-dev@lists.freedesktop.org, krzysztof.karas@intel.com, jani.nikula@intel.com
Subject: Re: [PATCH i-g-t v2 1/3] lib/igt_macros: Add dependency-free header
 and use it for ARRAY_SIZE
Message-ID: <4sjvfru764k4cbguu5qlkujkpyqti2bhfqwjeaf5ljgaliepxf@koft3pnlrvdj>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 Krzysztof Niemiec <krzysztof.niemiec@intel.com>, 
 igt-dev@lists.freedesktop.org, krzysztof.karas@intel.com, jani.nikula@intel.com
References: <cover.1796904868.git.sebastian.brzezinka@intel.com>
 <53defe1f574bd44ef52230f24f01b6c21aa077c8.1796904868.git.sebastian.brzezinka@intel.com>
 <axxsM5rdBsM2saHZ@kniemiec-mobl1>
 <DNKBAK9T5ESG.3GCLKF6KX1LXT@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DNKBAK9T5ESG.3GCLKF6KX1LXT@intel.com>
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,
On 2026-12-14 at 09:27:33 +0100, Sebastian Brzezinka wrote:
> Hi,
> 
> On Fri Dec 11, 2026 at 10:56 PM CET, Krzysztof Niemiec wrote:
> > Hi Sebastian,
> >
> > On 2026-12-10 at 13:19:05 +0100, Sebastian Brzezinka wrote:
> >> ARRAY_SIZE() lives in drmtest.h, which drags in xf86drm.h and igt_core.h.
> >> Tools and small library objects that only need the macro have worked
> >> around this by defining their own copy.
> >> 
> >> Add lib/igt_macros.h as a home for pure preprocessor helpers. Move
> >> ARRAY_SIZE() there.
> >> 
> >
> > Probably out of scope of this patch, and this should IMO go in regardless
> > to get the separate file started; but I imagine you can put more macros
> > in igt_macros.h? for example ALIGN() from lib/drmtest.h seems generic
> > enough; tools/null_state_gen/intel_batchbuffer.h defines its own ALIGN()
> > doing the same thing. tools/intel_watermark.c (to list an example random
> > file in tools) has a MASK() thats just bit shifts; there's 9 (almost)
> > identical definitions of MAX() in the codebase, 7 distinct MIN()s, etc.
> > I think it's worth a follow up series to put all of the very generic
> > macros in igt_macros.h, especially since there's (seemingly) not that
> > many of them and it's not much more costly linker wise to do that.
> I'll handle that in a followup this series already has plenty of
> small changes.

Please wait with merge until a fail in testing will be resolved,
see may reply to 3/3.


Regards,
Kamil

> 
> >
> > Otherwise LGTM.
> >
> > Reviewed-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
> >
> > Thanks
> > Krzysztof
> >
> >> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> Thanks.
> 
> -- 
> Best regards,
> Sebastian
> 
