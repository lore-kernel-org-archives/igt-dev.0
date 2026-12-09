Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B67606A684
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cbCbewiE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DD3710E4BF;
	Wed,  9 Dec 2026 11:37:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63C03112236
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 11:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796816169; x=1828352169;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=r6i5sAGq+r1Zxv50O13FU2i2MggClX/w40j+EOmmy9w=;
 b=cbCbewiE9+MolG4yn/4hWgh13W1n15L3CU0971XBworcuaHs2YvFdKHe
 lx9VE4Zzp2Mblwi7/tRv9KK3z4f0wecnqaEuSEzDkgDxoLw9BtAH1+9hg
 Gb1ZjC14qkRGTGvJ/x/PGXP49Vlm1JuG0gsm7oyx2CqWVPfTylCH1nZK7
 wnrfyTIn+W0PPyvlqGvXNAuZMoKzvBMYfkQI+u/vm+H2vHoMEl9ZKwG4w
 Ze4LJ6fNVOwoZQeLKW6KGMZmIMmPGs1g/oUfQFH0WJIpOBXPgjXlwvmz0
 5K6X9FTlRS6tZh2tzuLOC1TXLtuHVlfM0dlv5cLmJBaEg9+Vq3u96Dxqd w==;
X-CSE-ConnectionGUID: a93/mfzVQA6SjXo/2pA9PQ==
X-CSE-MsgGUID: luxzMLmOQQandDt6GH6rjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5706177"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5706177"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:36:08 -0800
X-CSE-ConnectionGUID: wBmuqNN0Qlm5EJ5LlsoxuQ==
X-CSE-MsgGUID: e14vai1gRF6VKhjo592Rig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15269890"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:36:05 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Gil Dekel <gildekel@google.com>, igt-dev@lists.freedesktop.org
Cc: Karthik B S <karthik.b.s@intel.com>, Swati Sharma
 <swati2.sharma@intel.com>, Juha-Pekka Heikkila
 <juhapekka.heikkila@gmail.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Melissa Wen <mwen@igalia.com>, Louis
 Chauvet <louis.chauvet@bootlin.com>, Alex Hung <alex.hung@amd.com>, Thadeu
 Lima de Souza Cascardo <cascardo@igalia.com>, Mark Yacoub
 <markyacoub@google.com>
Subject: Re: [PATCH i-g-t v5 0/2] lib/igt_kms: Skip non-scanout connectors
In-Reply-To: <20261208201639.12380-1-gildekel@google.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261208201639.12380-1-gildekel@google.com>
Date: Wed, 09 Dec 2026 13:36:02 +0200
Message-ID: <682c739c77bbc40f75e2b71c3ff68b25506dc0f3@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026, Gil Dekel <gildekel@google.com> wrote:
> For example, Qualcomm's downstream msm SDE driver exposes its
> writeback output as an always-connected VIRTUAL connector next to
> physical eDP and DP connectors.

I'm still pretty strongly of the opinion that IGT should not cater for
random downstream drivers that do what upstream drivers should not
do. Upstream IGT developers should not and can't be expected to take
into account various downstreams.

My suggestion is to fix the downstream, and the *entire ecosystem* will
be better for it. If you enable downstreams to do silly things, they
absolutely will.

And if you can't, well, downstream IGT goes really well with downstream
drivers.

Disclaimer, I'm not an IGT maintainer, and I don't make the final
decisions here. But I'm still sharing my opinion nonetheless, because I
believe it's an important one for the future maintainability of IGT.


BR,
Jani.


-- 
Jani Nikula, Intel
