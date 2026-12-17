Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDEB606A691
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 21:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BD5ZE8Bz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C74211133E7;
	Thu, 17 Dec 2026 21:26:57 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A555610F0BA
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:22:42 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-560369c1dbbso72361cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 13:22:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797542562; cv=none;
 d=google.com; s=arc-20260327;
 b=Km3P9lb570Sd/X4yIXlXkhyeaQpvKWfi34U9ulInjTqPfOoK1gHSaYrpw0nIJZsms+
 WALY2qrDQDO4bpqQ6ikAkpiMaQhYmbqVH1GD2dECYbZ2dF3fYUHm1V8pcykH74UhEltq
 FUA/sXwHXbrPelvi3OIuk0AcSY9uCyNAVmc22QROsDux1dGKM2BMqJVKb6qHfbM0VbWD
 ks57Q5so8sVsQxbWds+qVNQ8PtNMzLGNQwMbPPed8ZAo/OzKfRFiCfwbG0jWZrLJ2Ivu
 4hbIWVSp7Nmz/q77P4fGwzjFAo4JKuRO/OFsH9EoMvZspoRAkHz2eNBzsS9OibCW8rEm
 JDew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=Q6obdcJ+nM1EQJ8pT0bsiMfa+npx7pywsLccMvn9KsE=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=BlLOdrF/JlAfipaDimhHOFi5j0DwXV/HpwKc2PX6OC2xgY1V9BQUjGd6oDGCtf5eYr
 /bpI+LGAdKPv4ypmkgxFbqU3Dmtf+rjNYVjhud6WsAdFBC57cTxhyJfJs4eIZUFwK/XC
 i/qnfnKQLKkoOpaZ8SSZonPfnjt+vR+4+DzAQrreZAP/qtUg4eNxhhsI4ZJkFKXTJyXP
 eRt9rLMcHcxPYUtiiaySnGS/gVN02Gev00vHZ2QfNDmqSAOs90Z/fnLvIybuWHLbCOTS
 Wrag7lQAzNeLuXZFNF3XVQbt6TdBfrLnItXogHnGHI00NjVvrfHIltkM9D8hCwcefJRn
 vkpA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797542561; x=1798147361;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Q6obdcJ+nM1EQJ8pT0bsiMfa+npx7pywsLccMvn9KsE=;
 b=BD5ZE8BzSv+cItyVj71utP6yEA2r7nh+iLdps3LkSZ2NwjD6sSshK8RmP2Ny10nBFY
 AbCI9S61mw+I30OMC9/O7E/bKbuLrs3EYTZCS75YCPhxZoU/w/pOc1Nq/mkF4qHXGPgs
 /yLHAc4HZwnKpI4spPwUBVi6QC5NqkRveVMR/TI/O2x5WO+93XAq4u6hhEizuVUXk9tr
 R6y4zy39YyJ/GP1N4UoWd3P1+Gsa3t6gYBebVBLLMYOTY5U2DgI4Bi/iilE7Vm47gIKL
 MRO5vsSdSUh/NR43QiLzTQF43cfZ+G9loz5MEEb7GB802Yl1XNeX7QWp+UAFZDwjxK6g
 VOJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797542562; x=1798147362;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Q6obdcJ+nM1EQJ8pT0bsiMfa+npx7pywsLccMvn9KsE=;
 b=cV5phPrWtdqpxmEVwdLRUw/x3FMvTWeS8V7zN27WWKQm1S5t8uZfy5q9q/Y36yGoke
 cUxu2vlOUr5UakB23ZolmbzIigoRZS4IDuNBCDhtsJwkDd8DD9+z6an9lYQOmIk8aODf
 3F+baZsC9mxc6RlnDgujaWQTIXN7zeHgW3wmvbaNBL9Hw8Owmp5tZI0rOxtCMCpAUsRN
 byMv+QaoIviPEcyMR6HYkjbHEwnFeBjraxeMUHPYK1+tH8jxuwpIQxmG1Vc/IijxEvjj
 LEqg4a2pWoIi+fTWArhH2XGwEVkhChPp+mBSLhRKJ0qtftVpHfSPO6ubFoklfdiysWNh
 qPSw==
X-Gm-Message-State: AB4q+uGD62PMR+qIGed8MgiQ+W5uj9aI3tSp034d0NBwP5Bm45TN8sEl
 79Yy6IGHoNOsQ8/DkNmOr3PJv3M8XC2McAG7TgYkmy07CiCGBcq5GtmDEv/E2eUeRqyyFUtYrAy
 tVN+e1ZiLPrFNSYc4cXNuGEFEz9LN2EWwkxe8o4LxRCPtRhgLEoD8R4LU
X-Gm-Gg: AZFdTZcBwg+K/DQmFEF2FgJbVpzqe39y01yGmi1HaVvTozklZDiy8mmvLOCIYNdzLsb
 sxj4hxx+38wR/b2zCUyb3gGvaP/R0gWUK8xpFJcnlKPIyk+RexYfabCF0G2hn4yKQMM3F5m0D81
 g+HqO9u1xSjW8TS0SaYNhGxl2I8ODjl6u2HFuwDwYaWQS8TjBxhP66yYw+VxLPPn0A++p7s5Tle
 vW8KpWYIoo4iP4icj4jLW1oWMnIduF5BNb7rrArPvV0iEO2DToiBMFHVlCjItfnLi96QWuvXFBv
 gCkXy54job446CcrECV3mSB098trCIlQcmf4oenxpusZoipz91a+dUxKTMZVJ5tJvX3ctNFjPU7
 dP0jaBcpWtUkgvKVx/SDHV+6M5ALInd47fs3ASUo15q8uGwvdeNOqy0IdjuySMS3BXi1lN1A07o
 zcPrKmJ8vx7dkC1V+p+N8YbDLGg2IXDfRkaTET79N+ZQ==
X-Received: by 2002:a05:622a:4089:b0:55f:fae9:3b69 with SMTP id
 d75a77b69052e-5605c325190mr2249541cf.12.1797542561099; Thu, 17 Dec 2026
 13:22:41 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 13:22:40 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 12:13:15 -0800
In-Reply-To: <20261217175110.2726334-4-markyacoub@google.com>
References: <20261217175110.2726334-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 13:22:40 -0800
X-Gm-Features: Aa3M54o1TkttJRt-Ss1USWalz4TqGanyXBXlGkXQT9nv63vZHWfeTVfXTrNSVkQ
Message-ID: <CAF60PtwAT0uqyH4P4qMjkM+w-y9+ibH=fP+YE=ym9rB3fb77Cg@mail.gmail.com>
Subject: Re: [PATCH i-g-t 3/4] tests/intel/kms_flip_tiling: Fix old_fb
 lifetime and lost-event hang
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 9:50 AM Mark Yacoub <markyacoub@google.com> wrote:
>
>  static void test_cleanup(data_t *data, igt_output_t *output)
>  {
>  	igt_plane_t *primary;
>  	primary = igt_output_get_plane(output, 0);
>
>  	/* Clean up. */
>  	igt_plane_set_fb(primary, NULL);
>  	pipe_crc_free(data);
>  	igt_output_set_crtc(output, NULL);
>
>  	igt_remove_fb(data->drm_fd, &data->fb[0]);
>  	igt_remove_fb(data->drm_fd, &data->fb[1]);
> +	igt_remove_fb(data->drm_fd, &data->old_fb[0]);
> +	igt_remove_fb(data->drm_fd, &data->old_fb[1]);
>  }

nit: Pre-existing, but test_cleanup() never commits the NULL
plane/CRTC teardown before calling igt_remove_fb() on the active
on-screen FB. Adding try_commit(&data->display) right after
igt_output_set_crtc(output, NULL) would detach the plane cleanly
instead of relying on kernel RMFB teardown.

> -	igt_assert(drmHandleEvent(data->drm_fd, &evctx) == 0);
> +	if (ret == 1)
> +		igt_assert(drmHandleEvent(data->drm_fd, &evctx) == 0);

nit: Logging an igt_warn() when ret != 1 would make timed-out or
failed waits visible if a following iteration hits EBUSY.

The old_fb[] / fb[] lifetime handling across early skips, commit
failures, and timeouts looks sound.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
