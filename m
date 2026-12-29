Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A12606A31F
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 09:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f2EbRLoX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B190610F456;
	Tue, 29 Dec 2026 09:06:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAC7010F454
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 09:04:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798535101; x=1830071101;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=ra3B+BAk5koKMpnZiKj13211HfSpwnTs8SwF2yeKd1M=;
 b=f2EbRLoXNNPVvNNhAfQwN6eoKzuvnL77USU01X3s9h8kJSnisgjkma1y
 tG4/N58BZWY3SqzvoHAXNnOEEkAjMuF5mO4++wIipMPd7KhdFTlnok3UE
 1xjPMprzKmq6OXBrpCg2CZryzy3Q1Sfwdj7F9HAcu5L4Vbzg9YD9S6Lxz
 sdobym6msiMt6SvrZ86k92k6Bjh9wtwcrE88L8u/Pfkn2F2N7z1MdZhUo
 Vzi29YHx0Y/hi7a4cW/6Oxf034b/bAXvuLC3UKBa85n3OYFnm/yZGYwUW
 n07jAtXF7ddP69Y712tyAPqC0tjFLN6ur/HZbqx9NDcLpUGq7L+cBsNNF Q==;
X-CSE-ConnectionGUID: Zg7VjoAgSS++VtDVIDbDyA==
X-CSE-MsgGUID: Xs5Xzql6QZ6bGdBoZiuREA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7398766"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7398766"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 01:04:58 -0800
X-CSE-ConnectionGUID: ZRYYyPw6Qd+ij/lx2PbmYA==
X-CSE-MsgGUID: /9HSDwqDSkqanTCp6Tuujg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20309033"
Received: from black.igk.intel.com ([10.91.253.5])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 01:04:57 -0800
Date: Tue, 29 Dec 2026 10:04:54 +0100
From: Raag Jadav <raag.jadav@intel.com>
To: himanshu.girotra@intel.com
Cc: igt-dev@lists.freedesktop.org, ramadevi.gandi@intel.com
Subject: Re: [PATCH i-g-t] tests/intel/xe_pm: Clarify skip when Xe I2C device
 is missing
Message-ID: <azN3tmJlbXDN_o9u@black.igk.intel.com>
References: <20261229083015.54785-1-himanshu.girotra@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229083015.54785-1-himanshu.girotra@intel.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 02:00:15PM +0530, himanshu.girotra@intel.com wrote:
> From: Himanshu Girotra <himanshu.girotra@intel.com>
> 
> The d3hot-i2c and d3cold-i2c subtests skip with a generic "file
> descriptor adapter_fd failed" message when the i2c_designware device is
> not present under the Xe PCI device. This happens on cards without an
> AMC, but also when the KMD was built without Xe I2C support (e.g. a
> kernel whose i2c-designware lacks the Intel Xe quirk), which makes the
> skip easy to overlook during triage.
> 
> Print the expected device path and the likely reasons instead.
> 
> Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>

Reviewed-by: Raag Jadav <raag.jadav@intel.com>
