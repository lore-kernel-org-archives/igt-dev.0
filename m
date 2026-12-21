Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E36606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 09:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VxQh5U0r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 115D210E6B2;
	Mon, 21 Dec 2026 09:19:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D064B10F450
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 09:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797844673; x=1829380673;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=AGhhW+aBsNDqaXYvGt9JlMoxTWNabK093apJ09vJJGU=;
 b=VxQh5U0r23QY2i0qePjdekn330UZil5X/Ma+uOLULNbkshmnjEPyZtgr
 cm/SbbWVTasd4TdcmeKOQJPPQpBga3QqyGQzJ6Ocn2BcA+Hrlez+WqqE9
 kKqViOn4IAAUCn3eAJk6wMCJ82RhI3d7yyaSKvboZR/HUBuuLeJXH/U8u
 hF97IikG0Exs8VGeJJmDCCd8j0acXxjMQURYncuEjMsJzbLFcgi3a/yFY
 Nt7VzuB1CFleko+OcoygIzv77t0dANRNWQSJxThmO70T+7C6ZZHvvurGB
 x56PRCfRKrmGbYWqX+e5lN1nX8H1A7Rmk1JKnYKYnJQ2Cl0DvE4fdXc/b A==;
X-CSE-ConnectionGUID: cPY2PljyQl+AygvnnfmZyA==
X-CSE-MsgGUID: YaeNz/wgRKC+Alas07G2mQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="7058010"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7058010"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:17:52 -0800
X-CSE-ConnectionGUID: 9veKdierTvyYrtfBDvHd7w==
X-CSE-MsgGUID: /u+d1vvQTdGYn6MoWqCjPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19193734"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.119])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:17:50 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, Kunal Joshi
 <kunal1.joshi@intel.com>, Karthik B S <karthik.b.s@intel.com>, Swati
 Sharma <swati2.sharma@intel.com>
Subject: Re: [PATCH i-g-t 2/5] tests/intel/kms_joiner_helper: Support
 non-Intel pipe assignment
In-Reply-To: <20261218164323.1371258-3-markyacoub@google.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261218164323.1371258-1-markyacoub@google.com>
 <20261218164323.1371258-3-markyacoub@google.com>
Date: Mon, 21 Dec 2026 11:17:48 +0200
Message-ID: <5843cbf0880d80644384e66f23b12d7564d5f36d@intel.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Mark Yacoub <markyacoub@google.com> wrote:
> igt_assign_pipes_for_outputs() calls get_required_pipes(), which
> returns -1 on non-Intel devices and makes pipe assignment fail
> unconditionally on non-Intel drivers. Non-Intel platforms do not use
> Intel pipe joiner, so each output needs one pipe.
>
> Add bipartite single-pipe matching on non-Intel devices so outputs are
> assigned to distinct CRTCs that each connector can drive, check
> igt_crtc_connector_valid() on the Intel path as well, fail cleanly if
> an output disconnects during CRTC binding, and unwind partial CRTC
> assignments and pipe masks on failure.
>
> Cc: Kunal Joshi <kunal1.joshi@intel.com>
> Cc: Karthik B S <karthik.b.s@intel.com>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Signed-off-by: Mark Yacoub <markyacoub@google.com>
> ---
>  tests/intel/kms_joiner_helper.c | 101 ++++++++++++++++++++++++++++----
>  1 file changed, 91 insertions(+), 10 deletions(-)
>
> diff --git a/tests/intel/kms_joiner_helper.c b/tests/intel/kms_joiner_helper.c
> index 361680304..9e081df04 100644
> --- a/tests/intel/kms_joiner_helper.c
> +++ b/tests/intel/kms_joiner_helper.c
> @@ -17,9 +17,6 @@ static int get_required_pipes(int drm_fd, igt_output_t *output)
>  	int max_dotclock;
>  	drmModeModeInfo mode;
>  
> -	if (!is_intel_device(drm_fd))
> -		return -1;
> -
>  	max_dotclock = igt_get_max_dotclock(drm_fd);
>  
>  	is_ultra = ultrajoiner_mode_found(drm_fd,
> @@ -49,18 +46,25 @@ static int get_required_pipes(int drm_fd, igt_output_t *output)
>  static int find_consecutive_pipes(int n_pipes,
>  				  uint32_t available_pipes_mask,
>  				  uint32_t master_pipes_mask,
> +				  igt_output_t *output,
>  				  int count)
>  {
>  	int i = 0, pipe_idx = 0;
>  	bool can_use;
>  
>  	for (int start = 0; start < n_pipes; start++) {
> +		igt_crtc_t *crtc;
> +
>  		if (((start + count) - 1) >= n_pipes)
>  			break;
>  
>  		if ((count > 1) && (!(BIT(start) & master_pipes_mask)))
>  			continue;
>  
> +		crtc = igt_crtc_for_pipe(output->display, start);
> +		if (!crtc || !igt_crtc_connector_valid(crtc, output))
> +			continue;
> +
>  		can_use = true;
>  		for (i = 0; i < count; i++) {
>  			pipe_idx = start + i;
> @@ -75,6 +79,33 @@ static int find_consecutive_pipes(int n_pipes,
>  	return -1;
>  }
>  
> +/*
> + * Augmenting-path step of a 1:1 output-to-pipe matching: find a free valid
> + * pipe for outputs[idx], moving earlier outputs to other pipes if needed.
> + * owner[pipe] holds the index of the output using that pipe, or -1.
> + */
> +static bool match_output_to_pipe(igt_output_t **outputs, int idx, int n_pipes,
> +				 uint32_t available_pipes_mask, int *owner,
> +				 uint32_t *visited)
> +{
> +	for (int pipe = 0; pipe < n_pipes; pipe++) {
> +		igt_crtc_t *crtc = igt_crtc_for_pipe(outputs[idx]->display, pipe);

Please do *not* use loops on pipes if it can be avoided.

What's wrong with for_each_crtc() here? It'll skip the non-existent
pipes for you for free.

A lot of coffee, sweat and tears was put into making IGT (mostly)
independent of "pipes", and I'd hate to see it slip it back. A pipe is
largely an Intel hardware implementation detail. A joiner test does need
to deal with them, yes, but it should be as isolated as possible.


BR,
Jani.


> +
> +		if (!(BIT(pipe) & available_pipes_mask) || (*visited & BIT(pipe)) ||
> +		    !crtc || !igt_crtc_connector_valid(crtc, outputs[idx]))
> +			continue;
> +
> +		*visited |= BIT(pipe);
> +		if (owner[pipe] < 0 ||
> +		    match_output_to_pipe(outputs, owner[pipe], n_pipes,
> +					 available_pipes_mask, owner, visited)) {
> +			owner[pipe] = idx;
> +			return true;
> +		}
> +	}
> +	return false;
> +}
> +
>  static enum hardware_pipe get_next_master_pipe(uint32_t pipe_mask)
>  {
>  	int i;
> @@ -123,10 +154,12 @@ void igt_set_all_master_pipes_for_platform(igt_display_t *display, uint32_t *mas
>   * @valid_pipes_mask: bitmask of valid (non-fused) pipes
>   *
>   * Assign pipes to outputs based on the number of required pipes.
> - * This function will assign 1, 2, or 4 consecutive pipes to each output.
> + * On Intel this assigns 1, 2, or 4 consecutive pipes to each output; on other
> + * drivers it assigns one pipe per output that the connector can drive.
>   * It will also mark the used pipes in the bitmask.
>   *
> - * Returns: true if all outputs can be assigned successfully; false otherwise.
> + * Returns: true if all outputs can be assigned successfully; false otherwise,
> + * leaving @used_pipes_mask unchanged.
>   */
>  bool igt_assign_pipes_for_outputs(int drm_fd,
>  				  igt_output_t **outputs,
> @@ -138,25 +171,63 @@ bool igt_assign_pipes_for_outputs(int drm_fd,
>  {
>  	int i = 0, idx  = 0, needed = 0, start = 0;
>  	uint32_t available_pipes_mask = 0;
> +	uint32_t orig_used_pipes_mask = *used_pipes_mask;
>  	enum hardware_pipe mp = PIPE_NONE;
>  	igt_output_t *out;
>  
> +	/* No joiner: one pipe per output, matched so asymmetric CRTC masks fit. */
> +	if (!is_intel_device(drm_fd)) {
> +		int owner[IGT_MAX_PIPES];
> +
> +		_Static_assert(IGT_MAX_PIPES <= 32,
> +			       "visited mask requires IGT_MAX_PIPES <= 32");
> +		igt_assert_lte(n_pipes, IGT_MAX_PIPES);
> +		available_pipes_mask = (~(*used_pipes_mask)) & valid_pipes_mask;
> +		for (i = 0; i < IGT_MAX_PIPES; i++)
> +			owner[i] = -1;
> +
> +		for (idx = 0; idx < num_outputs; idx++) {
> +			uint32_t visited = 0;
> +
> +			if (!match_output_to_pipe(outputs, idx, n_pipes,
> +						  available_pipes_mask, owner,
> +						  &visited)) {
> +				igt_debug("Cannot allocate a pipe for output %s\n",
> +					  outputs[idx]->name);
> +				return false;
> +			}
> +		}
> +
> +		idx = num_outputs - 1;
> +		for (start = 0; start < n_pipes; start++) {
> +			if (owner[start] < 0)
> +				continue;
> +
> +			out = outputs[owner[start]];
> +			igt_info("Assigning pipe %s to output %s\n",
> +				 kmstest_pipe_name(start), out->name);
> +			igt_output_set_crtc(out, igt_crtc_for_pipe(out->display, start));
> +			if (!igt_output_is_connected(out))
> +				goto fail;
> +			*used_pipes_mask |= BIT(start);
> +		}
> +		return true;
> +	}
> +
>  	for (idx = 0; idx < num_outputs; idx++) {
>  		igt_crtc_t *crtc;
>  
>  		out = outputs[idx];
>  		needed = get_required_pipes(drm_fd, out);
> -		if (needed < 0)
> -			return false;
>  
>  		available_pipes_mask = (~(*used_pipes_mask)) & valid_pipes_mask;
>  		start = find_consecutive_pipes(n_pipes, available_pipes_mask,
> -				master_pipes_mask, needed);
> +					       master_pipes_mask, out, needed);
>  
>  		if (start < 0) {
>  			igt_debug("Cannot allocate %d consecutive pipes for output %s\n",
>  					needed, out->name);
> -			return false;
> +			goto fail;
>  		}
>  
>  		igt_info("Assigning %d pipes [start=%s..%s] to output %s\n",
> @@ -172,17 +243,27 @@ bool igt_assign_pipes_for_outputs(int drm_fd,
>  			if (mp == PIPE_NONE) {
>  				igt_debug("Failed to confirm master pipe for %s\n",
>  						out->name);
> -				return false;
> +				goto fail;
>  			}
>  			igt_debug("Using pipe %s as master.\n", igt_crtc_name(crtc));
>  		}
>  
>  		igt_output_set_crtc(out, crtc);
> +		/* set_crtc re-reads the connector; an MST output may be gone */
> +		if (!igt_output_is_connected(out))
> +			goto fail;
>  
>  		for (i = 0; i < needed; i++)
>  			*used_pipes_mask |= BIT(start + i);
>  	}
>  	return true;
> +
> +fail:
> +	/* Leave no output bound to a CRTC when the whole set cannot be assigned. */
> +	for (i = 0; i <= idx; i++)
> +		igt_output_set_crtc(outputs[i], NULL);
> +	*used_pipes_mask = orig_used_pipes_mask;
> +	return false;
>  }
>  
>  /**

-- 
Jani Nikula, Intel
