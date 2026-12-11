Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E2E606A325
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jfZJIK4C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AC1F10EE52;
	Fri, 11 Dec 2026 18:10:30 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BB0B10EE52
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 18:09:23 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-53634b8328eso11336731cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 10:09:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012562; cv=none;
 d=google.com; s=arc-20260327;
 b=WhT9NzPngXq5WArwPwIhrbvG5qlKrr/onKivtROf/fA8K5x7J4j2pXMaHNYm1aTf1A
 nJh7EElpJ7zd6KpmIUTp/2RMaKb5fy5zLsQbL3gDMLB98FxHeFigwyMd1jgV+j+oa8KZ
 H69IKWKn4BryiHUP8fAR9C6QYqVty8hS/uK9+OfloU5Jh01/XMdS6MNmEJuOqzQepq7/
 qsRC9GweK73ziwMLHXyo4Bkv9veC9c70vLagB0g5ephfvfaM5abivZ0cLGkP0fLDh3gM
 YieMcSBQcLm64/yugFMfnDkX35URvc/opFiUoLdcsmgfjxPGTaVbcy+LWEuBAt+a9nOY
 Z5qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=3efj5x1ESOdVCm6MRlJBa9Nng3slcqbSGWpJX2601/Y=;
 fh=Wiih/Y/g2tcESlunocEKDeSXf62VClccd67cNoTUoS4=;
 b=rDKk6WeFz/+th44jvovUEXQRLMbeqACLTJftG3EY0qMU+reweTZ+weGG1offMeEa7v
 dVf+3tUAXuCzer2EYk1ffmqeZbGMEn4eYAN2zzv2UmXHMlv8FH+dy+CwvsyvyxGwbOIh
 XfmuOreYVuXBP/A/2u1VXRbbSu4Mw0Utxm+VB3fu6fo8TDcSBl7VBPz9yzC7yljt+Eio
 ypR50HbZNzqTTBn0nXyCAgNoL12Vtdp0sKpUe0cFtPXqxZ0hXN2ejc/bQNJYoK2ss2Vu
 H+adBdq3AxNWy+C9gfPDrEITpP+if1kVLOB7Ps4I7BxIwAniWzeiaEW04b1LNA2e5Eqc
 d7lg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797012562; x=1797617362;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3efj5x1ESOdVCm6MRlJBa9Nng3slcqbSGWpJX2601/Y=;
 b=jfZJIK4CiyF71GFoSf4ftwHaLd6s3kKiRqFyaXPRWiBTpW1/Y8aErLHAEYzi77jsZn
 AwafXuzWsN8FQrZH+IYzGX61BaT0vHDotLA/VUNoVuu9CzaSQu3MxgQg/VFyWEwuqF/u
 ZVeBUGiqOP0BD+M1t5kN00JjxtEQ3hImmNYqTi/qO1UEo8CX1/xUI7P84WMGJOZGLmob
 1H0TFqbUsDwcHh2e1jrNfXvBGyn0l86UQp+tho1MilRxP1zgcHbQhXJWg40k/9mxZONn
 AqrE0kbgnN/EOqdcE5pjHQEd+RgUdTNcUqHDEQt2BtZLwZDoXUNVcJKIslGzIPrwZTqr
 XP5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797012562; x=1797617362;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3efj5x1ESOdVCm6MRlJBa9Nng3slcqbSGWpJX2601/Y=;
 b=2Jl0XCA/GyxHFvr/3uD9MUe47yviKqUy4pd19kfWbq90Ps+Bm2PVC0wOOoC+gSiJhI
 tWFxDwHuNoz7nHNl379MYyqxiGKNtagtfnfMtxQc+e5mRKb1dWu/zS93YO6RdDBM20qb
 upKmYm+n6+Z/55Qc3pUrognonkzdXqCNAXFDZjlJleh9iTan+AzoWT4ClqhIwZ1j867N
 5HQpuZdTuBfebj7+YVlGmTfqd8EAucK7A/qIO40iyNxh3Fn06eaDDCGTF+ULq2zSz5K2
 Ph7zzLjq9Lce1G5Uj6IEWHm21xVCCqEmLq3Rxr8NeIe3NBXOT4373FTuTG+/hIKCZLnp
 sZ+Q==
X-Gm-Message-State: APuU4Z8WOZVSvm7k/NqhhXB3YMAptYb0wmm9Yhl1AhsSm+E+QoY16Za/
 4331eAiO6DtVif0XE+NNHbyhLFSICHKcFmsaMt3A2/44A/NRNspuuhi0HZXXxa/OgkxkfZwGEiN
 Ee0lQl4RlUWqtClVJG+rAhfeKYazbj5NhixnA8TKF
X-Gm-Gg: AZFdTZdgEvsNybIqg2WkR1lXiC9I3P1WnKN5V2nBXymJX49iuhxilvr/IWA2eJ/JhBL
 3+17BBdJ+LbXTol8FVhW5hleqoOZEKwxO9Yqk6W1aB1pM47t1ej8zA63KxClyKfPD0cStXd2DT9
 pwPPq8b4fCy3BgBMyvyANW06N7/6jSCyKZfkh40Tape2pwQpQr7/bUDxssUvA/vHVZd5L0mx8Lm
 sca27naesvUNxb4cojqi6n/3fMf2wzxdO5tsdpmyY/r0/HfcV7bxb5KkJ7TUUisygD1ptUCWPnA
 ZQVStZcXD8ZujqSRrQb8nQ5IPA4gfY98N2aSR7AIa2JCz1ZVawzFaVAUd8EO2wKWsSb3+4l55rk
 B+xvWTf8Btq94DvkKCJZXbriIo8p07f5y7bDJhM41FKl63mCDdxyc7JLgcsxNebI6bSBKlLXylz
 6hOrEn3cbtjA==
X-Received: by 2002:a05:622a:1ba4:b0:55d:30f5:34f4 with SMTP id
 d75a77b69052e-55e990ec9e5mr68861701cf.53.1797012561268; Fri, 11 Dec 2026
 10:09:21 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 13:09:20 -0500
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 12:08:55 -0600
In-Reply-To: <20261210024442.412555-2-gildekel@google.com>
References: <20261210024442.412555-1-gildekel@google.com>
 <20261210024442.412555-2-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 11 Dec 2026 13:09:20 -0500
X-Gm-Features: Aa3M54pNt3fsKcYvjRd08LEwYqfAFcqgyYyhSmJWW69yZm655VHx_QhSfCne_sk
Message-ID: <CAC0gqY5CJoSvzz-h-85=h8pxoT=iOvhSstPde+9G5gQKzU5hVQ@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/2] lib/igt_kms: add wildcards to --connector
To: Gil Dekel <gildekel@google.com>
Cc: igt-dev@lists.freedesktop.org, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>,
 Karthik B S <karthik.b.s@intel.com>, Jani Nikula <jani.nikula@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

On Wed, Dec 9, 2026 at 9:44 PM Gil Dekel <gildekel@google.com> wrote:
> -#include "igt_core.h"

Could we keep this include? igt_kms.h still uses igt_can_fail() in
for_each_crtc_with_valid_output() and for_each_plane_on_crtc(), and
none of the remaining headers pull in igt_core.h. A file that includes
only igt_kms.h and uses either macro now fails to build with an
implicit declaration of igt_can_fail(). In-tree tests are fine only
because they include igt.h first. It's also unrelated to the filter
change, so if you want the cleanup, a separate patch would be easier
to review.

> + * The same wildcard expressions can be passed to --connector (or the
> + * IGT_CONNECTOR environment variable) to filter KMS outputs by connector name,

nit: uwildmat's case handling is lopsided. A lowercase letter in the
pattern matches either case, but an uppercase one only matches
uppercase. So "hdmi-*" matches HDMI-A-1, "EDP-*" doesn't match eDP-1,
and a plain "hdmi" (strstr) matches nothing. --run-subtest behaves the
same way, so a one-line note here would be enough.

Separately, are you planning a follow-up for kms_setmode and kms_bw?
They walk connectors without for_each_connected_output(), so
--connector doesn't reach them yet.

With igt_core.h kept:

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
