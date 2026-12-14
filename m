Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CF1606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QvmbUJ7W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A57310E0C6;
	Mon, 14 Dec 2026 19:18:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1359A10E0C6
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 19:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797275846; x=1828811846;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=m1lREesx00seFtCbVvH0Q+ANTHvDApza6gFUvpFgKFM=;
 b=QvmbUJ7Wm/qqANL721GiRwKFjwXET61wav5+Vh5tbcd0KcQm0MDPYq+6
 vdhHv/h5WslCK05ZVvHVLYd8WuCCq+HWcPDm/5UwMD7R86wdmzl3R5EUE
 qS6Vpi7Z1J7cl9ROKU3rUyQxSzBcLQjLLkJmY18LCJIBWmdvG4O0EzoCZ
 fVVDP+RdSKQD0+1kB2XLvzgrRY+Gl6R+g7xWOu26ovPcXmnde+r6LivGw
 HBDXIxbYU8SmIZGxTx1dcZ84hd1i2Mcc+b5sA+DhIGGhrqZUd6+26OXaK
 6gMqnMzXC62Mo+FP2KxlTNhqVs3Ihn/KqNWXfQsACxdC8609o0UcZvn8w w==;
X-CSE-ConnectionGUID: OdaUfkRISOyD853b04wj7A==
X-CSE-MsgGUID: QNnvBEXJRb+4VspvZ1H8xQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6345087"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6345087"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:17:26 -0800
X-CSE-ConnectionGUID: ZJH2PV43RI2V+ahVkUFBNQ==
X-CSE-MsgGUID: 38Iu9f4VTi+PPYDAhd7OyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16833868"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:17:24 -0800
Date: Mon, 14 Dec 2026 20:17:21 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, gildekel@google.com, 
 Anshuman Gupta <anshuman.gupta@intel.com>, Jeevan B <jeevan.b@intel.com>, 
 Mohammed Thasleem <mohammed.thasleem@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t v2] tests/intel/kms_pm_dc: Load MSR lazily only for
 PC8+ subtests
Message-ID: <llkedu3chlecmxhde5w7ipcasr34wy77xqtxdlcbjcy5lbpswc@vyybph7mko6y>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org,
 gildekel@google.com, 
 Anshuman Gupta <anshuman.gupta@intel.com>, Jeevan B <jeevan.b@intel.com>, 
 Mohammed Thasleem <mohammed.thasleem@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>
References: <20261212003821.18119-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212003821.18119-1-markyacoub@google.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,
On 2026-12-11 at 19:38:21 -0500, Mark Yacoub wrote:
> The global fixture unconditionally loads the msr module and opens
> /dev/cpu/0/msr, even though only the five PC8+-dependent subtests
> (dc3co-after-dc6, dc6-psr, deep-pkgc, dc6-dpms, and non-dgfx dc9-dpms)
> read it. On kernels built without CONFIG_X86_MSR, this causes every
> subtest in kms_pm_dc to skip in the fixture, including dc5-dpms and
> dc5-psr which never touch the MSR fd.
> 
> Move the MSR setup into a require_pc8_plus_residencies() helper that
> only the PC8+ subtests call. It opens /dev/cpu/0/msr first (helping
> environments without module metadata where msr is built in), falls back
> to loading the msr module only when the device node is missing
> (ENOENT), and asserts that the device opens once the module loads. In
> dc6-psr, check PC8+ before enabling PSR so a skip leaves PSR untouched.
> 
> v2:
> - Use igt_assert_f() after igt_kmod_load() succeeds and gate the
>   modprobe fallback on errno == ENOENT so broken udev or permissions
>   fail instead of skipping. (Gil)
> - Check intel_display_ver() >= 20 before require_pc8_plus_residencies()
>   in deep-pkgc. (Gil)
> - Move require_pc8_plus_residencies() inside the dc3co-after-dc6
>   igt_dynamic_f() block after the platform and sink checks, since
>   igt_assert_f() is not allowed in a dynamic container.
> - Clarify commit message on opening /dev/cpu/0/msr first in environments
>   without module metadata. (Gil)
> 
> Signed-off-by: Mark Yacoub <markyacoub@google.com>
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> ---
>  tests/intel/kms_pm_dc.c | 42 ++++++++++++++++++++---------------------
>  1 file changed, 21 insertions(+), 21 deletions(-)
> 
> diff --git a/tests/intel/kms_pm_dc.c b/tests/intel/kms_pm_dc.c
> index 318a5439e..88e47c32a 100644
> --- a/tests/intel/kms_pm_dc.c
> +++ b/tests/intel/kms_pm_dc.c
> @@ -125,7 +125,6 @@ typedef struct {
>  
>  typedef struct {
>  	int drm_fd;
> -	int msr_fd;
>  	int debugfs_fd;
>  	int debugfs_root_fd;
>  	uint32_t devid;
> @@ -948,6 +947,22 @@ static void kms_poll_state_restore(int sig)
>  	}
>  }
>  
> +static void require_pc8_plus_residencies(void)
> +{
> +	int msr_fd = open("/dev/cpu/0/msr", O_RDONLY);
> +	bool enabled;
> +
> +	if (msr_fd < 0 && errno == ENOENT) {
> +		igt_require(igt_kmod_load("msr", NULL) == 0);
> +		msr_fd = open("/dev/cpu/0/msr", O_RDONLY);
> +	}
> +	igt_assert_f(msr_fd >= 0, "Can't open /dev/cpu/0/msr.\n");
> +
> +	enabled = igt_pm_pc8_plus_residencies_enabled(msr_fd);
> +	close(msr_fd);
> +	igt_require_f(enabled, "PC8+ residencies not supported\n");
> +}
> +
>  int igt_main()
>  {
>  	data_t data = {};
> @@ -964,12 +979,6 @@ int igt_main()
>  		igt_require(igt_setup_runtime_pm(data.drm_fd));
>  		igt_require(igt_pm_dmc_loaded(data.debugfs_fd));
>  		igt_display_require(&data.display, data.drm_fd);
> -		/* Make sure our Kernel supports MSR and the module is loaded */
> -		igt_require(igt_kmod_load("msr", NULL) == 0);
> -
> -		data.msr_fd = open("/dev/cpu/0/msr", O_RDONLY);
> -		igt_assert_f(data.msr_fd >= 0,
> -			     "Can't open /dev/cpu/0/msr.\n");
>  		igt_install_exit_handler(kms_poll_state_restore);
>  	}
>  
> @@ -1020,10 +1029,6 @@ int igt_main()
>  	igt_describe("Verify DC3CO entry is still functional after a DC6 entry "
>  		     "and exit cycle");
>  	igt_subtest_with_dynamic("dc3co-after-dc6") {
> -
> -		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
> -			      "PC8+ residencies not supported\n");
> -
>  		for (int i = 0; i < ARRAY_SIZE(dc3co_cases); i++) {
>  			const char *name = dc3co_cases[i].name;
>  			data.op_psr_mode = dc3co_cases[i].mode;
> @@ -1037,6 +1042,7 @@ int igt_main()
>  				igt_require(psr_sink_support(data.drm_fd,
>  						     data.debugfs_fd,
>  						     data.op_psr_mode, NULL));
> +				require_pc8_plus_residencies();
>  
>  				test_dc3co_after_dc6(&data);
>  			}
> @@ -1081,18 +1087,16 @@ int igt_main()
>  		data.op_psr_mode = PSR_MODE_1;
>  		igt_require(psr_sink_support(data.drm_fd, data.debugfs_fd,
>  					     data.op_psr_mode, NULL));
> +		require_pc8_plus_residencies();
>  		psr_enable(data.drm_fd, data.debugfs_fd, data.op_psr_mode, NULL);
> -		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
> -			      "PC8+ residencies not supported\n");
>  		test_dc_state_psr(&data, IGT_INTEL_CHECK_DC6);
>  	}
>  
>  	igt_describe("This test validates display engine entry to PKGC10 state "
>  		     "during extended vblank");
>  	igt_subtest("deep-pkgc") {
> -		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
> -			      "PC8+ residencies not supported\n");
>  		igt_require(intel_display_ver(data.devid) >= 20);
> +		require_pc8_plus_residencies();
>  		data.dc3co_fb_format = DRM_FORMAT_XRGB8888;
>  		test_deep_pkgc_state(&data);
>  	}
> @@ -1141,17 +1145,14 @@ int igt_main()
>  	igt_describe("This test validates display engine entry to DC6 state "
>  		     "while all connectors's DPMS property set to OFF");
>  	igt_subtest("dc6-dpms") {
> -		igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
> -			      "PC8+ residencies not supported\n");
> +		require_pc8_plus_residencies();
>  		test_dc_state_dpms(&data, IGT_INTEL_CHECK_DC6);
> -
>  	}
>  
>  	igt_describe("This test validates display engine entry to DC9 state");
>  	igt_subtest("dc9-dpms") {
>  		if (!is_intel_dgfx(data.drm_fd))
> -			igt_require_f(igt_pm_pc8_plus_residencies_enabled(data.msr_fd),
> -				      "PC8+ residencies not supported\n");
> +			require_pc8_plus_residencies();
>  		test_dc9_dpms(&data);
>  	}
>  
> @@ -1175,7 +1176,6 @@ int igt_main()
>  		free(data.debugfs_dump);
>  		close(data.debugfs_fd);
>  		close(data.debugfs_root_fd);
> -		close(data.msr_fd);
>  		display_fini(&data);
>  		drm_close_driver(data.drm_fd);
>  	}
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
