Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474E3606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XtwJOiET
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1E9310E4E1;
	Fri, 18 Dec 2026 20:33:18 +0000 (UTC)
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com
 [209.85.160.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78E2210EB31
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 20:28:02 +0000 (UTC)
Received: by mail-qt1-f173.google.com with SMTP id
 d75a77b69052e-5605ae666fcso46851cf.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 12:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625681; cv=none;
 d=google.com; s=arc-20260327;
 b=S50ePDL+CturIQEOey3IfVousyOL+g8Ne0Tted6ZDs0WGayPMFAwFlI0xMLIVsQAe3
 RHAsjsJj8WTiNoBwPkKv+4VOIdxBTpNbtqZk2CVlaF7y9wU9KLCwBwiqZXSVxg9mY9X5
 Ooia9R5Zfov4aHvAyC5Ki+kTa1zbQMCfnUKtG2+PS+aU95/BXCF2BmkWywOpO8URZ/Rx
 RVfVJyWQ2Hzk6LX23QMgLK/QzJtQ7VfacAxu4q/5d7fZj1JRczqO6NYxHKspq1cLRRVb
 qO5UUXw+R4fftzeHR27sfH/X+DZ4JYvEb5wLgCu3WbfT5BhkY3HKvDoc69nswIC7Sw3A
 lxLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=giHYzzsSEvYP4fu2/Ezg4vHpxI3QzPI7eT13A2KEJJg=;
 fh=GNCI3gWh3yfihkj8waiwxCveLLihDtJCDvTBKkEVqfg=;
 b=oaELZ6oQ2utl9WLBBkK3jRK4ohBU8Fs7oSOTXkD/6Z3vMCVS44KkLjBkT9T9Ej7Hx0
 9zxL734jgIwQGeVPwLLurecbOhL8/2ksHfgpAeRVkuD5Fw+KIltcI1zsLH9WvUjdfPE/
 7X9gVOyu+RBPeGtCAB8j0G6yMLj8FGhztEr8tT/gSOl1z1BFqEp9npfIW42OKjN7rnRq
 HaBw41RRH9uxT7k9xzD2ZzK0n5FiufObJTyg6IcxfBAbWx60z76c9PWIiXE471uqLTnz
 KCz/dGKh57BNRbdLaaCGVDqpONRbqKtW8mO8w9Zr2elndWjFE9bddvx3E3MrLBYAwpdB
 2+5w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797625681; x=1798230481;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=giHYzzsSEvYP4fu2/Ezg4vHpxI3QzPI7eT13A2KEJJg=;
 b=XtwJOiETLKtF+AZ1Zpzh/El4RAObrQPunmhnxtBf6guuB9VFoz+i5bOYGzh50Kh6cw
 DaS0rGalLa/sDW7Kkbv5C0xrXAlzOrg5lZ7bWIxMqDZp2U4ptaYFxDLQKtL6MADDAGCT
 WasGALnCoFBs3cIZ9GVo5ZH2fnoNJyRf9MWBApDggx/3eK1XYxWt0SVMNdzKRMh10Y4h
 nunRYojoLREix7TZewB1CB4u+VSTOU6XwSTEVxTq4A+8d9b+6+us1eVlr6Sc3DfsnX3L
 tP4WMevK0YLbJQGuHM7N4LEAROzZXhEsMLwfrl8rgRdauXYHbo/D6NQtVF2BuIwmCJDP
 mAsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625681; x=1798230481;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=giHYzzsSEvYP4fu2/Ezg4vHpxI3QzPI7eT13A2KEJJg=;
 b=ERf39hhL4n9OAifBHQXujgk09/DiveKSN27vEkk7XupqgZD+yrmRyizJK54Pyzm/xt
 igREt0RdzjKlMeXEciRt/q0QA8AG4r7SPEBXtpXgeGG2suzysmWV7AobfVBBcyvZkh2C
 1PCuff4HZwz1RyPE//piPcqgcQjqjL5M7k1RkOXCulCXDdLw6KGuzi2PqdzD2mPJSytu
 MatKcqIUZtrn66jolX+YgX8xr1n7KpaOrHFzPtpc5W4CpRn+0EVU7jeFI2Jzwe/N/FGj
 WswJzkrW1kEWxAFM0+Ir5cBvaYRDyddc/PzNMDIvLZU59P/rxP+N4JSMD23Mv+Fdm99v
 mYgw==
X-Gm-Message-State: AB4q+uFNsn4H1WXWC0/cUTZpgpXUHBVdYWzH1mUbTmkeZu4Ilwu3OS0c
 7yvkwbD27Z8nfYMhnx9s7VCdKwCC8YX+/2aSQ6Z1dRWeKy+hwKMnsTBvcprR34MegBGXGE9cuoy
 1JvmpLzYVyGbEIGzNwlqNPjFcXAbcbNcOObuYaAr3
X-Gm-Gg: AZFdTZeMmB8nxKyHHsO3qVrvW+CqQokQAr4hVaBi2YITolB173o5OKQMZM0R90BtBxf
 9FrmkYWqcOrT1iSSsN9COInsV69rXllXSbjd4RgyZXqE6qhGDOsEKkWWBUzn6cDmCgvQPn6lYEh
 qyNKahZwumhpyq8fOGz29n+npk68x0ij26lW1/Y8q8+M0K0zomDldkJTSSN7MurQzEBC8qt0vo/
 GrgUAmtIoK56Cg9VE7f+lKmYC/arRvugAcK7ip1CTWfL2pYgC5q+R8cynmYqd/31vCsVOoAuGQM
 To2LVOXO1QO2F887c5NcQiDl3IapUWqH8D6lwhIxrfW9iw4VFFplPNBN63lIG4ae/6WvjCUmrUJ
 1s354yCG6xxOiIkkJWcz0SQHR3wJcTQmLCAtOZHw0uLVrTwlccViqHtBfCiORZ36AY8BIFMNSx7
 /Ve3YooECMmHJLQV5T59jw+B71J+fPV1+tY6Zxo/YKuW/E3Kqwrl5l7tGyuCuo4q4x
X-Received: by 2002:a05:622a:5514:b0:55e:36f3:8152 with SMTP id
 d75a77b69052e-5606835e981mr1463601cf.24.1797625680813; Fri, 18 Dec 2026
 12:28:00 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 22:27:58 +0200
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 19:18:49 +0200
In-Reply-To: <20261218164323.1371258-6-markyacoub@google.com>
References: <20261218164323.1371258-6-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Fri, 18 Dec 2026 22:27:58 +0200
X-Gm-Features: Aa3M54oOnwRZJRO08wCjMnSMC7QiydiZ7D2INBt6kToyjtkNtrxuxBQu2oSbyy4
Message-ID: <CAF60PtyBQt_TceYOYMzZ=HA4vx1jWa5arRnCnjFYahoRAPsg0A@mail.gmail.com>
Subject: Re: [PATCH i-g-t 5/5] tests/kms_mst: Run the MST suspend test on
 non-Intel drivers
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Kunal Joshi <kunal1.joshi@intel.com>, 
 Suraj Kandpal <suraj.kandpal@intel.com>, Jani Nikula <jani.nikula@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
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

On Fri, Dec 18, 2026 at 8:43 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> -	if (!select_non_joiner_modes(drm_fd, active_outputs, num_active))
> +	if (is_intel_device(drm_fd) &&
> +	    !select_non_joiner_modes(drm_fd, active_outputs, num_active))
>  		return SUBSET_NO_FIT;
> ...
> -		drm_fd = drm_open_driver_master(DRIVER_INTEL | DRIVER_XE);
> +		drm_fd = drm_open_driver_master(DRIVER_ANY);
>  		kmstest_set_vt_graphics_mode();
>  		igt_require_pipe_crc(drm_fd);
>  		igt_display_require(&display, drm_fd);
> +		igt_require(display.is_atomic);

Verified all remaining Intel joiner calls are gated on
is_intel_device(), master_pipes_mask is zero-initialized,
display.is_atomic is required before COMMIT_ATOMIC, and
tests/meson.build extra_sources and kms_test_config.json cover the
moved target cleanly.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
