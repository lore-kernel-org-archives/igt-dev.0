Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4670A606A333
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 12:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPcGQ5wB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB49210E70B;
	Thu,  3 Dec 2026 12:34:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECF7810E6DA
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 12:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796301224; x=1827837224;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=BIsosJj/TIs9HO0TUQ/rf5inSjebXMVv7piuARTRtLY=;
 b=iPcGQ5wBnzPRmYF9pwPtcC4Msn88QOEDKZ7FW3fvTkVR3Hxz3SFuq8RL
 UxLdjLl5m4qYv+onkVdIq71//NhUfc1GjvlTn5ZsJL9+Tij1uOjRisWwE
 fbP9pXt8kpNRlDUS1sezlkB7dn9rcmAXmuT7EJcCRs/cWJazeCIcCc54D
 Pr6UYLg3dPwdcyaCfPUDBqlIFoOIDcLQmj5X7LNuellYQFRALk05sONrg
 Ev3+8OxgqcViz7grEFGVS1GfXvFdWLpMqx/uGXKyER0rpT7ti216qo2Ct
 XWrYA0zChmZLEZ0YRRAAmq55WYGyURwcrEpKmPOuvMk092PebAbuXGmOm g==;
X-CSE-ConnectionGUID: BEk1n0kpSLSOII9V21KcUw==
X-CSE-MsgGUID: cGmqNbSeSgaP1dKMz5IP/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5170076"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5170076"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 04:33:40 -0800
X-CSE-ConnectionGUID: f22CmcYLSEeWmmjXY08KBg==
X-CSE-MsgGUID: a+0aWNo3SKmI2+EuIIroDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="14117019"
Received: from kamilkon-desk.igk.intel.com (HELO localhost) ([10.211.136.201])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 04:33:39 -0800
Date: Thu, 3 Dec 2026 13:33:32 +0100
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>
To: Gil Dekel <gildekel@google.com>
Cc: igt-dev@lists.freedesktop.org, Swati Sharma <swati2.sharma@intel.com>, 
 Karthik B S <karthik.b.s@intel.com>, Jani Nikula <jani.nikula@intel.com>, 
 Mark Yacoub <markyacoub@google.com>
Subject: Re: [PATCH i-g-t] tests/kms_hdr: Use /dev/kmsg in invalid-hdr
Message-ID: <gkqkwavr4ty76yu47zbw2dn4hy27npx4ibw5uzqge4yp6qbrm3@5rnajtzr7yph>
Mail-Followup-To: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Gil Dekel <gildekel@google.com>, igt-dev@lists.freedesktop.org, 
 Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, Mark Yacoub <markyacoub@google.com>
References: <20261124194438.314352-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124194438.314352-1-gildekel@google.com>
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

Hi Gil,
On 2026-11-24 at 14:44:38 -0500, Gil Dekel wrote:
> invalid-hdr checks that the kernel rejected the EOTF by running
> system("dmesg|tail -n 1000|grep -E \"Unknown EOTF [0-9]+\""). That grep
> also matches "Unknown EOTF" lines left in the ring buffer by earlier
> format iterations, the preceding TEST_ONLY check, or other outputs, so
> it can pass when the commit under test logged nothing; conversely,
> verbose DRM_UT_KMS modeset logs after infoframe setup can push the line
> past tail -n 1000. It also requires sh, dmesg, tail, and grep on the
> target.
> 
> Open /dev/kmsg with O_NONBLOCK and seek to SEEK_END right before the
> HDR metadata commit (skipping if /dev/kmsg is inaccessible). After the
> commit, read records until EAGAIN, continue past EPIPE if older records
> were overwritten, and assert that a record logged during this commit
> contains "Unknown EOTF <n>".
> 
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Karthik B S <karthik.b.s@intel.com>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Mark Yacoub <markyacoub@google.com>
> Assisted-by: Claude:claude-fable-5.2
> Signed-off-by: Gil Dekel <gildekel@google.com>
> ---
LGTM
Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Regards,
Kamil

> 
> Notes:
>     Resent standalone after withdrawing patches 1/3 and 2/3 of the HDR
>     DisplayID series in favor of Simon Ser's libdisplay-info conversion:
>     https://lists.freedesktop.org/archives/igt-dev/2026-November/118994.html
>     
>     Changes since patch 3/3 of that series:
>     - Skip cleanly on EACCES/EPERM/ENOENT when opening /dev/kmsg in
>       restricted environments.
> 
>  tests/kms_hdr.c | 51 ++++++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 50 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/kms_hdr.c b/tests/kms_hdr.c
> index e23d5e469..e273c6932 100644
> --- a/tests/kms_hdr.c
> +++ b/tests/kms_hdr.c
> @@ -29,6 +29,8 @@
>   */
>  
>  #include "igt.h"
> +#include <ctype.h>
> +#include <errno.h>
>  #include <fcntl.h>
>  #include <termios.h>
>  #include <unistd.h>
> @@ -354,6 +356,46 @@ static void adjust_brightness(data_t *data, uint32_t flags)
>  	igt_assert_eq(igt_backlight_write(context.old, "brightness", &context), 0);
>  }
>  
> +/*
> + * Opens /dev/kmsg positioned at its end, so that only kernel messages
> + * logged after this call are read back.
> + */
> +static int kmsg_open_at_end(void)
> +{
> +	int fd = open("/dev/kmsg", O_RDONLY | O_NONBLOCK);
> +
> +	if (fd < 0 && (errno == EACCES || errno == EPERM || errno == ENOENT))
> +		igt_skip("Cannot open /dev/kmsg: %s\n", strerror(errno));
> +	igt_assert_f(fd >= 0, "Failed to open /dev/kmsg: %s\n", strerror(errno));
> +	igt_assert(lseek(fd, 0, SEEK_END) >= 0);
> +
> +	return fd;
> +}
> +
> +/* Returns true if a record read from @kmsg_fd contains "Unknown EOTF <n>". */
> +static bool kmsg_has_unknown_eotf(int kmsg_fd)
> +{
> +	static const char pattern[] = "Unknown EOTF ";
> +	char buf[8192];
> +	ssize_t len;
> +
> +	for (;;) {
> +		const char *match;
> +
> +		/* Each read() returns one record, EAGAIN once drained. */
> +		len = read(kmsg_fd, buf, sizeof(buf) - 1);
> +		if (len < 0 && errno == EPIPE)
> +			continue; /* Older records were overwritten, keep going. */
> +		if (len <= 0)
> +			return false;
> +
> +		buf[len] = '\0';
> +		match = strstr(buf, pattern);
> +		if (match && isdigit((unsigned char)match[sizeof(pattern) - 1]))
> +			return true;
> +	}
> +}
> +
>  static void test_static_toggle(data_t *data, igt_crtc_t *crtc,
>  			       uint32_t format, uint32_t flags)
>  {
> @@ -361,6 +403,7 @@ static void test_static_toggle(data_t *data, igt_crtc_t *crtc,
>  	struct hdr_output_metadata hdr;
>  	igt_crc_t ref_crc, new_crc;
>  	int afb_id;
> +	int kmsg_fd = -1;
>  
>  	/* 10-bit formats are slow, so limit the size. */
>  	afb_id = igt_create_fb(data->fd, 512, 512,
> @@ -392,11 +435,17 @@ static void test_static_toggle(data_t *data, igt_crtc_t *crtc,
>  	}
>  
>  	/* Apply HDR metadata and 10bpc. We expect a modeset for entering. */
> +	if (flags & TEST_INVALID_HDR)
> +		kmsg_fd = kmsg_open_at_end();
>  	igt_hdr_set_metadata(data->output, &hdr);
>  	igt_output_set_prop_value(data->output, IGT_CONNECTOR_MAX_BPC, 10);
>  	igt_display_commit_atomic(display, DRM_MODE_ATOMIC_ALLOW_MODESET, NULL);
>  	if (flags & TEST_INVALID_HDR) {
> -		igt_assert_eq(system("dmesg|tail -n 1000|grep -E \"Unknown EOTF [0-9]+\""), 0);
> +		bool logged = kmsg_has_unknown_eotf(kmsg_fd);
> +
> +		close(kmsg_fd);
> +		igt_assert_f(logged,
> +			     "Kernel did not log \"Unknown EOTF\" for invalid HDR metadata\n");
>  		return;
>  	}
>  
> -- 
> Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display
> 
