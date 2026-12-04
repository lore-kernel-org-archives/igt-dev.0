Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1C1606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 11:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vw6Plhl/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42678112EDF;
	Fri,  4 Dec 2026 11:07:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E012910E6E5
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 11:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796382410; x=1827918410;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=Dwf8ku5h4RD9FFRiXC/x7ex6LVVkO7vqwXVZe7GeXjg=;
 b=Vw6Plhl/Q35cVVkmULfCPkhk0H4c/sTc/CCv2AarhOTgP9Of18L9RFyh
 6IlfICiF4305QXbwbmrW0lJnyUbYTUt4akZhiZtNNKsuZ/45Z0ql6AEDM
 iGGJUu+hl6srC+hfjx252KMk6Sb4+ibFB7rzliJrFN7f6osM9lx6Ziw5+
 RUL6hAM2Z456HrRC92GDv04i3vTfAFhzbB6zMSudsi8oCo4rvNVXn58J+
 504/SGiwrYepWayBDloMjK0UPOARaf+HSXBtCcDC/XYf1SdcQnIpuTqTR
 SjxdNAJDd+aiOkeusqywJfxfNxF3Bmst5SoOkm9EFrmWEbbEbND9VkYrq g==;
X-CSE-ConnectionGUID: hvtaTxWbRRqADUd1IQ7UGQ==
X-CSE-MsgGUID: S9qfe4riSKCHeeRGAxnwJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5261802"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5261802"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:06:49 -0800
X-CSE-ConnectionGUID: wheIJ9fmSxKXDNBmVzol7g==
X-CSE-MsgGUID: FOrER69lQY2gM6IaLYiWFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13877518"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.244])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:06:47 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: "Li, Yuling" <Yuling.Li@amd.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>
Cc: "Prosyak, Vitaly" <Vitaly.Prosyak@amd.com>
Subject: Re: [PATCH i-g-t] tests/kms_plane_cursor: add native cursor test
 with multiple overlays
In-Reply-To: <BY5PR12MB42281469E60FB530A7B986CAF64A2@BY5PR12MB4228.namprd12.prod.outlook.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261120073049.91138-1-Yuling.Li@amd.com>
 <BY5PR12MB42281469E60FB530A7B986CAF64A2@BY5PR12MB4228.namprd12.prod.outlook.com>
Date: Fri, 04 Dec 2026 13:06:45 +0200
Message-ID: <e2902d01db2d721fb4fddeae4b95962adc0986ed@intel.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026, "Li, Yuling" <Yuling.Li@amd.com> wrote:
> AMD General
>
> Hi @jani.nikula@intel.com<mailto:jani.nikula@intel.com>,
>
> Could you please review the AMD display / multi-overlay cursor coverage in this patch?

Sorry, no, please ping your colleagues at AMD and/or the IGT
maintainers.

BR,
Jani.


-- 
Jani Nikula, Intel
