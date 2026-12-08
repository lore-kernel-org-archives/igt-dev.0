Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B489606A32D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CJ4/arQf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D210C10FE45;
	Tue,  8 Dec 2026 20:57:29 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24E6E10FE2C
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:54:24 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9212d968d19so4622476d6.3
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796763263; x=1797368063;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=clG3l85VwimxIFCUeaW7qY6CD03U3sPUKwHBMN+5/r0=;
 b=CJ4/arQf1PloT9mBs/YSszwUXJfJPUTcECii+JJ1x2ppB6cDIwKYjkxO7ruiyNcGuI
 Fnh/FqDs35bpMJJLgtOhieznPudzb1GK6nxbg4Wjt57lDycbN/Ny75Xyce1VAiOQMNOd
 Yqp9tugF71b2eaDfF1qVpfpIIvatEC1+BFcOS0aDYqZexaMqRqDBWkN3o0fcpKeRjFG3
 kB7yjaBZm32s6qShyOya2QzDthPvxfCApvkg85mjKeI+zxYqXmRYkLQ1E8Nl8CGIPnth
 0yDI/Q/Ad/REHT8eWjfZ/HzY8n0IsRrqGzl/CstaCsHW3Nd/BpJN04cdLuj4WHkGQuD4
 bB1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763263; x=1797368063;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=clG3l85VwimxIFCUeaW7qY6CD03U3sPUKwHBMN+5/r0=;
 b=26OCFB2C3UxIwDql23zwPq3w4T3+SKlvXb7xJ0eZBSY3QDca0GfsPSyrEjhT3e4h/+
 IPTVu/TPCEa11pHs4NVxcnnNmEBfkK8oErJN2fW9zLECBycaypOzVuCUyriv6CgD5HE8
 fNtvlfqRE9/PTgbbZ3RCcffQbG77IPJAzUUEvyO6qozgO4XRhlPozoxZddA3Bljhp0I1
 rEvc82XmUnE09BetK4muVvk3xKq2hOx/FKSL1kWlURCFJLcZUoIQ+n+32Sq32EQfZjev
 j9KDjT8SMv3Xx4xD4TNIgllZD9FPmUrX+y/RuFZTRGPucbSP7UvvZIouHWsU5x2F5mBs
 7O5w==
X-Gm-Message-State: AB4q+uHMWGe7EaSPshGJUs6SzLUv7wdubvf0jESEyF1fKgfxhK3cM0mY
 3atKWdQmdg0B8SY0RxcyTBiJHgfjQ9zPE8t7xUU1eONUufmrG+ArDqwCI0ug+rokbC6FXBq4VSX
 ab561oH6beMvCJw==
X-Received: from qvqe17.prod.google.com ([2002:ad4:50d1:0:b0:921:dd9c:4308])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:76a:b0:921:2fb5:2fe6 with SMTP id
 6a1803df08f44-923c3701171mr5453416d6.34.1796763262883; 
 Tue, 08 Dec 2026 12:54:22 -0800 (PST)
Date: Tue,  8 Dec 2026 15:54:21 -0500
In-Reply-To: <20261208195346.960055-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208195346.960055-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208205422.161170-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t] tests/kms_explicit_fence: Call
 igt_require_pipe_crc() in fixture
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

On Tue, Dec 8, 2026 at 2:53 PM Mark Yacoub <markyacoub@google.com> wrote:
>
> Call igt_require_pipe_crc(data.drm_fd) in the setup fixture before
> igt_display_require(), matching other CRC-dependent KMS tests, so
> drivers without pipe CRC support skip cleanly.

LGTM. Placement before igt_display_require() matches kms_pipe_crc_basic
and kms_plane, and skipping in the setup fixture cleanly bypasses the
teardown fixture. Verified multiplane-atomic-fence-wait still passes on
xe.

Reviewed-by: Gil Dekel <gildekel@google.com>
Tested-by: Gil Dekel <gildekel@google.com>

As a follow-up note, tests/kms_display_modes.c and tests/kms_hdr.c also
call igt_crtc_crc_new() without igt_require_pipe_crc() if you are
cleaning up CRC-less drivers across the suite. Also worth Cc'ing
Karthik B S, Jani Nikula, and Kamil Konieczny when ready for merge.

Thanks,
Gil
