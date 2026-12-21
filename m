Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84E9606A332
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 09:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A5KH01zn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7047510E8B8;
	Mon, 21 Dec 2026 09:27:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01EEA10F49B
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 09:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797845151; x=1829381151;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=HvJCmB+p8EPg5Juhvtqx4tLEIv+yqC34Far11gewR5M=;
 b=A5KH01znt0eRwUzOCoakqmkmNEHbrNjIuVEwZHSNszp6X8zyMH/Vmehd
 kc2QjJxkaGtwOOtTD9iLTMuSszmeevtmqB49HblfYrm5UZcenre7kLAFn
 fxAHE/9KJxwtuXQMdBQhxlupwWgLxefNowLnJ0Orgppjbnfgq09+Gvca6
 DhnjZkgXVShDkBOv6Zsyts6GunGRdqNXbZyfrWTIsfCVTlqzStX9qseg8
 OLlj9qiUuX4VZfiZlTRAo2aNMJ8YddBhPLnOPsbb0FF+DdchhiTv6yA3G
 KdenqWdqtlLtUPZRSMcIBJKrmpWNmRu87HiW55AF50GWtepSl2sM9L732 g==;
X-CSE-ConnectionGUID: C1di5HwmRpOKF9tkWE5Nng==
X-CSE-MsgGUID: geVJ4lotTNqXmGgVk6Px4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6787800"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6787800"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:25:51 -0800
X-CSE-ConnectionGUID: 08DkNpQQTF+al0fGzbLyMw==
X-CSE-MsgGUID: 7gnudnWbR4ebaUXTUqaChg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18933457"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.119])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:25:48 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Brett Brotherton <bbrotherton@google.com>, Mark Yacoub
 <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Kunal Joshi <kunal1.joshi@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma
 <swati2.sharma@intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Juha-Pekka Heikkila
 <juhapekka.heikkila@gmail.com>
Subject: Re: [PATCH i-g-t 2/5] tests/intel/kms_joiner_helper: Support
 non-Intel pipe assignment
In-Reply-To: <CAF60PtytX-8mfAnhxXfxUVx5p4Qit5ujY3=i-Q1D-XXNs0iVzw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261218164323.1371258-3-markyacoub@google.com>
 <CAF60PtytX-8mfAnhxXfxUVx5p4Qit5ujY3=i-Q1D-XXNs0iVzw@mail.gmail.com>
Date: Mon, 21 Dec 2026 11:25:46 +0200
Message-ID: <4bd9a6b7ec2192309360161851dd961b36f8f5f9@intel.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, Brett Brotherton <bbrotherton@google.com> wrote:
> On Fri, Dec 18, 2026 at 8:43 AM Mark Yacoub <markyacoub@google.com> wrote:
>>
>> +		idx = num_outputs - 1;
>> +		for (start = 0; start < n_pipes; start++) {
>> +			if (owner[start] < 0)
>> +				continue;
>> +
>> +			out = outputs[owner[start]];
>> +			igt_info("Assigning pipe %s to output %s\n",
>> +				 kmstest_pipe_name(start), out->name);
>> +			igt_output_set_crtc(out, igt_crtc_for_pipe(out->display, start));
>> +			if (!igt_output_is_connected(out))
>> +				goto fail;
>> +			*used_pipes_mask |= BIT(start);
>> +		}
>> +		return true;
>
> Checked this against lib/igt_kms.c: igt_assign_crtcs_for_outputs()
> walks all connected outputs and cannot assign a caller-specified
> subset or honor used_pipes_mask/valid_pipes_mask, so a local subset
> matcher here makes sense. The fail: unwind also safely clears
> pending_crtc, CRTC_MODE_ID, CRTC_ACTIVE, and used_pipes_mask even when
> an MST output disconnects during igt_output_set_crtc().
>
> nit: On the non-Intel fail path, setting idx = num_outputs - 1 causes
> fail: to call igt_output_set_crtc(outputs[i], NULL) even for outputs
> in outputs[] that were not bound yet (which triggers an extra
> igt_output_refresh() on them). Harmless after igt_display_reset() in
> kms_mst, though unwinding only the already-bound slots would avoid
> touching unbound outputs.
>
> Reviewed-by: Brett Brotherton <bbrotherton@google.com>

Any review is much appreciated, but did any of what I mentioned in my
comments cross your mind? Or is this just LLM based review that doesn't
take into account any higher level design or direction?

Cc Kamil and Juha-Pekka, is it time to start writing repo specific
AGENTS.md and skills for IGT?

BR,
Jani.


-- 
Jani Nikula, Intel
