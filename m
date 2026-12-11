Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C0C606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mumS1KF4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA37010E36A;
	Fri, 11 Dec 2026 18:45:24 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFB4110EE87
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 18:41:18 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921e4a71d6cso21100886d6.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 10:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797014478; x=1797619278;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ECIOHA0K5kHj64BcKdeBZCC/0Qi6jL2qJKs3Yr3goh8=;
 b=mumS1KF4mtbh/kXWjFevvruRWXPhdm26t5r97X1wZZQdnLr08l0wXx7QkUhjr7MC0i
 gs6/QKi245z6zsxRdSgAKc473QYWgac49/Dv1oMcQkg+kaC8Lb9xaAccOVsnGyMdfcv5
 5tXuvUZOd1gK/hNnFGwIBbubHd6pa0Cet+3urI+oOw3+lQelX/MujAoOnkhudMJpYDfO
 lSOqMbgpKn2cOkk/DLsZAtRLEi1VYd9ylu8ZRgGaqB+G5V/UT0F+h/Fr1uE2GxqcARJ4
 dbvwb4sD2IzXbDeFc6YkZFXHPZ+g8XZi0wnPRgPyrtj4i0SEMls20B4LVSfsIGHnH8cN
 qDJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014478; x=1797619278;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ECIOHA0K5kHj64BcKdeBZCC/0Qi6jL2qJKs3Yr3goh8=;
 b=cDMpmtZcH+1iLGcxrstOpe3Uo0yaJRTl1sV8n9s1RSCvahn3XI19Dv0liqnVWtDAc+
 YDr+3XlgQL356vHOsAXapEpMRJx6IqHx5IWMnVCIsVbZd7ToI8w12OxkuC5DRNchgpf3
 hWjC9QsOMefYpb48ZmT0VzzkuGUgYjbohr1mmf/zSZiPC8gOpfIGaKaZYNbrZYdj6Rsg
 IUxjN/jlXq/5ffhC0WSVbM3sC5zDBKV7y7LWZzxHhUwmlmNcYgPf5k3B/N/oNrLrbSrE
 UN/IeODPCqxhypOm2/16sHcXoV4YNULB/RtE1cDVW9GuCBsAl7593boq2XsFYZhb/rYn
 iNlg==
X-Gm-Message-State: AB4q+uEbjyoFylLTSDjzLRJx6stJMeLCuy8fVf5CvVmFOHRAr5Ok82u7
 +CZmcHYbrNE9duURrFjSwR600Xv2vwRoCBluaPGr18ale3W1VNDLmns2V1i7gEGGwnKbuugGrgE
 5/Do4BC763jpikg==
X-Received: from qvtw8.prod.google.com ([2002:a0c:ff08:0:b0:91f:312d:d5c6])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:ad4:5cee:0:b0:921:d543:dc2f with SMTP id
 6a1803df08f44-923e577392cmr48319306d6.24.1797014477389; 
 Fri, 11 Dec 2026 10:41:17 -0800 (PST)
Date: Fri, 11 Dec 2026 13:41:16 -0500
In-Reply-To: <20261210231733.1754386-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
 <20261210231733.1754386-3-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211184116.3694697-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 2/3] tests/kms_multipipe_modeset: Support partial
 outputs and valid CRTC routing
From: Gil Dekel <gildekel@google.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>  /**
>   * TEST: kms multipipe modeset
>   * Category: Display
> - * Description: Test simultaneous modeset on all the supported pipes
> + * Description: Test simultaneous modeset on multiple connected pipes
>   * Driver requirement: i915, xe
>   * Mega feature: General Display Features
>   */

If targeting non-Intel drivers as well, update or drop "Driver
requirement: i915, xe".

> +static bool assign_crtcs_rec(struct crtc_assign_ctx *ctx, int idx,
> +			     int n_assigned, uint32_t used_crtc_mask)

Handling possible_crtcs and connected > count_crtcs is genuinely useful,
but adding another 60-line ad-hoc CRTC router inside a single test
duplicates logic across lib/igt_kms.c (__igt_output_crtc_populate),
kms_joiner_helper.c, and kms_atomic_transition.c. Could this live as a
shared 1:1 helper in lib/igt_kms.c (which kms_bw connected-* also
needs)?

Also note: intel_pipe_output_combo_valid() adds nothing beyond
igt_crtc_connector_valid() on non-Intel drivers, and on Intel it checks
joiner constraints against preferred modes before patch 3 lowers modes.

> +	ctx.target = min(ctx.n_connected, num_crtcs);
> +	ctx.target = min_t(int, ctx.target, IGT_MAX_PIPES);

igt_display_require() already guarantees display->n_crtcs <=
IGT_MAX_PIPES, so the min_t clamp and drmModeGetResources() (used only
for res->count_crtcs instead of igt_display_n_crtcs()) are redundant.

> -	igt_require_f(valid_outputs == num_crtcs,
> -		      "Number of connected outputs(%d) not equal to the "
> -		      "number of CRTCs supported(%d)\n", valid_outputs, num_crtcs);
> +	n_pairs = assign_crtcs(&data->display, num_crtcs, outputs, crtcs);
> +	igt_require_f(n_pairs >= 2,
> +		      "At least 2 valid connected outputs are required (found %d)\n",
> +		      n_pairs);

basic-max-pipe-crc-check was specifically added to validate the max-pipe
configuration and skip when fewer displays are connected. Relaxing it in
place makes 2-display runs on 4-pipe systems pass under the "max-pipe"
name (note BAT does not run kms_multipipe_modeset, so BAT passing does
not reflect this).

Fixing valid_outputs == num_crtcs to handle >= num_crtcs belongs here,
while partial-pipe coverage (< num_crtcs) should be a separate subtest
(e.g., dynamic %dx-outputs), with the commit message explaining what it
adds over kms_atomic_transition@modeset-transition (e.g., driver-agnostic
CRC verification without 2^N transition runtime).

Assisted-by: Gemini, Claude
