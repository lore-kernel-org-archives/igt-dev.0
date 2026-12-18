Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC82F606A331
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qCNeEt4t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A00E810E7EC;
	Fri, 18 Dec 2026 20:36:26 +0000 (UTC)
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com
 [209.85.160.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A30C113A4A
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 20:28:03 +0000 (UTC)
Received: by mail-qt1-f172.google.com with SMTP id
 d75a77b69052e-55df91cf1e0so105281cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 12:28:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625682; cv=none;
 d=google.com; s=arc-20260327;
 b=SchrKICK/seCrO/Xth6z7RbXWz5sZpIsLil1pghq8KbT2LEcfFatGkQYdRhp54t/2g
 3NS+z+0d1SnWfPmjhDVLy7wk2fVjJbS9e/+xEuZ/qeQO8kXDjibG9tQgSDoPosMIdrnh
 ctnCQf2T5buMPnJCq66M3fRxQozGxp2PzEEHt6HisScgmxZopXVqZzOfwQqNLUIki5kT
 xaibE8yf5FyCE8cWZZlwKZAIuQLd4hQgR3SgvoLu/PPZA7tDm6ctTrCMV3pHo4WbUB6D
 0QaD3Cn9+fpQouxa+OhKQd2J301x+bh3XdaMI5nUyvIAt8EwCvi52MTFCFn8lW5eiY1I
 MCVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=/f+rOI6SzsmkmGyEGJ71cv4lY16ivuzeVee1iWGFu9U=;
 fh=74lGt/LlDtN79UdoaEjUZyJ2RJMZ5p4+HFjxKvJrZzA=;
 b=lAkw/ROU0SP4V/C4/LKUdtprMchRbp7dxSbzukMG7MjTJ51uPd+G4O78b6ylD9t0ZU
 ZkiFtGVHHtMGD0JGMMaqdzoVSFmdXxtg6fZ0SqNULax5av7HZ4qNZjNpEhUwkxwyx/Kn
 IwwSjnrG7jQy2OZfL5YrNnvHoFqxVMBt5ctR/c3bf8aencR/pEX+dZ9r8+n9If5sQ/Ly
 SQ2TZ096YZv3awnNP7A5zZGZ9kTS9FTGHKTKj0InX0ezo0quhf8RHO7dEsZ5gC8Fqwd4
 kgyj7qQwBCJIS/6ZZxVLWk7uoVoMfQcDVlmM77tNtdxo1DIXSPOGyUYhwPZoKP8rheFT
 U4IA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797625682; x=1798230482;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/f+rOI6SzsmkmGyEGJ71cv4lY16ivuzeVee1iWGFu9U=;
 b=qCNeEt4tZ+Pbd910gNpg5D0N2pRYvfh9ZVyDbkoQ6KPOaentzLFw2JR2SmZLyCQjMx
 MEy5xjPCs56WrOD2YGP50/cdtzT4PTl4U6gquJH300Ow/7PnUJHG13JYXoRxwHYC1CJq
 SHL5IMT/EissfWQNCokAI0rWUVuuD0bkM5nUmxykv53zSAneis6XkgeFi1H2vMuydMyd
 nwBCfe1TW/BhNBhVL6+k6Tp6B24QHsGBWcACRJK2qvU78VmUl9qqdxI601uRZ2SWwBi1
 /2lAgTmZvvguJx4JY4nmMCRa+9aAp6bsH7N8M90eojXs6peeo5fIP17GDCA0nLtG9b4/
 VRYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625682; x=1798230482;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/f+rOI6SzsmkmGyEGJ71cv4lY16ivuzeVee1iWGFu9U=;
 b=mJ0MlUDndObvoL18vO2eYMQvzB/VPcr0dDhfsxJ7Mu0gyuySAlvkpkeyzgcTMD97+r
 KvytnFk3yQwYURXTKCuDocZky2lkYPbIwOwcxQC5DZX3bhHbQmG5hZ4ZE+DEge5CliYG
 9LzjD/jl2ljZlgDSfkdqJ7XuIeDkVr8Vxay49VMyiTFhV4Dadr3KtELQ7ljhR17X7+HE
 WHvJXuMGBzAGJG/RdfY0/bOQJFPqCCrNnpjytYhJUfUv0Jig+2gWMT4o91/TPxhUrqoJ
 j1VWJ2RD9UfozpGIItgEPdRi1mDzzC/qTNGdAIeBTXunwQAa806+dxW0GHeZ85XTxmxN
 wImQ==
X-Gm-Message-State: AB4q+uFgp6SspFmi424d/YBE2q3OBUuJUhHmi9BEF5PuDFsjoQwta3ce
 nWvviDHBEtDP4dVmQI4SuKuyCcahq+DanRBtIViyynrn0KBBV90nZh4Bf9hoaWtvGhIIpq1svkQ
 LlF+MKWvhM7lVpkds9+nUvWuQ2i7YcXsIV1D+1g8t
X-Gm-Gg: AZFdTZdHDCGHDSyJ42DFIIDhcp9BD7OXdw5mK0iCoiLlVfEpbHYJMgE5SOmX101QPh9
 jIbTDaEbHhSgZy+04Hyl9I8GNtB7dBZyZqHYCzD0rHvxzOXhsPjUyVwQdx1z38D5RZUCIp3g0eV
 oBhwhuvZvJceWMlHVubrSpG36Aq9hcCGYT7YeXV3tVUbAY4WX60TW2vEx6aGb2yrOyfE/tDpQ2h
 pF+1U07IYdw+ut8qOhxesrnmW2wPLhLyrl5mqz1jNgzIAIlw6h7bS8sSAcjxvoSOJtFLg8p5Lxm
 yfd7sAkahMR6pc5pqROdztV76MCNl3TwS2hWIMPB4+wwKIL7EJNOXuMoeoQiTL8Z9cQrUvJolI3
 vVU7E4ji63M9PU5AXUKP7Ie92bfS+kYfVsdixq0yLw+liHDXasBXGq9EJdCFQlsrzg2wzvuyJWi
 prNkzMsDNl9rShSBC6ya098eN9L1hNsRUGQ5haCPxaWw==
X-Received: by 2002:a05:622a:2510:b0:55e:3713:54d9 with SMTP id
 d75a77b69052e-5606837ba44mr1382901cf.31.1797625681428; Fri, 18 Dec 2026
 12:28:01 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 22:28:00 +0200
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:15:03 +0200
In-Reply-To: <20261218182024.3622464-4-markyacoub@google.com>
References: <20261218182024.3622464-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Fri, 18 Dec 2026 22:28:00 +0200
X-Gm-Features: Aa3M54q8dFcp8IHBSLCTsb8METlazFi4dhWedAM0BEhiSYS_M0SOIQB2b5xPcAE
Message-ID: <CAF60PtwNZ0_H=uTd56JM4pPcz7YVtvj6JBtXPO6VNGPS4x9u4w@mail.gmail.com>
Subject: Re: [PATCH i-g-t 3/3] tests/unigraf/unigraf_lt: Enable output before
 querying DP link state
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, louis.chauvet@bootlin.com, 
 kory.maincent@bootlin.com, kamil.konieczny@linux.intel.com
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

On Fri, Dec 18, 2026 at 10:20 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> +				unigraf_reset();
> +				if (!output_enabled) {
> +					/*
> +					 * Enable the output before the first HPD pulse so the
> +					 * driver stays active for long-HPD link-param resets.
> +					 */
> +					init_output_and_display_pattern(&display, output);
> +					output_enabled = true;
> +				}

Moving the output lookup and igt_dp_get_max_supported_rate() inside
igt_dynamic_f() with volatile state and a positive-rate assertion
fixes both standalone runs and the non-dynamic assert rule, and
enabling the output in unigraf-dp-link-suspend-resume avoids the
Output not enabled failure in i915_dp_get_current_link_rate().

nit: Since init_output_and_display_pattern() starts with
igt_modeset_disable_all_outputs(), if the second call later in the
dynamic subtest fails midway and longjmps out, output_enabled stays
true even though the output was disabled, so the next rate subtest
will skip the pre-HPD enable. Setting output_enabled = false before
that second call and true after it returns would keep the flag
accurate across failures.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
