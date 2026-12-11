Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C60606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JBnnn70x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0920113567;
	Fri, 11 Dec 2026 19:36:39 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5DE510E6F0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:24:53 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94a7d3639f5so228349085a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797017093; x=1797621893;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=d4By378TooTzV5X/POXCutYg+nB/Hq4c006qULZEc/o=;
 b=JBnnn70xwAnv7178QO70kJfi2YTAuVEIzDtl8U+Kd48wPRayCUxrwdkXT980c1sNVw
 34KJTwHDklXXjZeqcACxidnYcoGFwWinnP7DpEXwiEHpEq6C4VmGD1BHIwCkFIqc3+bO
 tD8GHq+iHXS5QpTwnJkM1ufsuUavmKTDGZ4ScTitYzJrGQwurjXjbAdDBhGs3VAY5CMu
 QT7Wm5W1k1jVnySPNMTe78fO1pIMtXxqSWwdfWPJLCQtZIKoLBsCQs3v02vIM0ICpVut
 ek4npRs6wTxgrDfk/Yifo+4D8vaRCGezuBK1TXgBjHykQOQpMnN6/u4vnZEwpJGETjW9
 RKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017093; x=1797621893;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d4By378TooTzV5X/POXCutYg+nB/Hq4c006qULZEc/o=;
 b=FXOBJEh+LZox66RNbZI7M76KeHRzZ2GzZMySboHYGLDCEr7fDqoF4wM9dnR6/GoMrN
 En/os7QObj1Kw5tP4m5FaaecasssNut5nyQ+bV2UIwwUsAHg1HWakqjae4m7/G/dKNbF
 UeUjeCZ4KTP3ZEJPHsC6+mHGsLMEUR4fxhwFiA7F1wkl8f0S/3yW3uSOqieo0kUtDXHm
 4UOr3vFZbQzWpnPBq2m/tiyy2SuOjRfSeLIt2CXs3SIQxIe3fEeaROeFJTT1PMUlcBPI
 ps97UT2bkPagZZ7TibpmDqtIVuiUPeb6iSf1aZZP5RUcZDFhCvsItqvUXX7Xd70kXoBT
 9v6Q==
X-Gm-Message-State: APuU4Z8PlSOKuMVC3V5rSnkJT4ivp0A2s9lvg8uR8LLwQ2Wb7SKsGN5z
 Tgn1Hm+SEhlMUWp/UGpcEBJt4u+mY3qR2pnDc1AZ0oN9BdWxbkTG6rI/tyvZxWhG8pwq3RZu0qq
 /heGL+bIvBPZ/kg==
X-Received: from qknvq8.prod.google.com ([2002:a05:620a:5588:b0:93f:3f60:d305])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2a10:b0:94a:581e:c1ae with SMTP id
 af79cd13be357-94ae6e05377mr568270485a.46.1797017092660; 
 Fri, 11 Dec 2026 11:24:52 -0800 (PST)
Date: Fri, 11 Dec 2026 14:24:51 -0500
In-Reply-To: <CAC0gqY5CJoSvzz-h-85=h8pxoT=iOvhSstPde+9G5gQKzU5hVQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210024442.412555-1-gildekel@google.com>
 <20261210024442.412555-2-gildekel@google.com>
 <CAC0gqY5CJoSvzz-h-85=h8pxoT=iOvhSstPde+9G5gQKzU5hVQ@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211192451.4043353-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 1/2] lib/igt_kms: add wildcards to --connector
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

> > -#include "igt_core.h"
>
> Could we keep this include? igt_kms.h still uses igt_can_fail() in
> for_each_crtc_with_valid_output() and for_each_plane_on_crtc(), and
> none of the remaining headers pull in igt_core.h.

Good catch, thanks. I restored the include block in lib/igt_kms.h for
v2.

> nit: uwildmat's case handling is lopsided. A lowercase letter in the
> pattern matches either case, but an uppercase one only matches
> uppercase. So "hdmi-*" matches HDMI-A-1, "EDP-*" doesn't match eDP-1,
> and a plain "hdmi" (strstr) matches nothing. --run-subtest behaves the
> same way, so a one-line note here would be enough.

Agreed. In v2 I added a brief note in lib/igt_core.c advising exact
kernel connector case, and added an igt_info() log in
igt_display_require() when an active filter matches no outputs (along
with including the active filter in igt_display_require_output()'s skip
message).

> Separately, are you planning a follow-up for kms_setmode and kms_bw?
> They walk connectors without for_each_connected_output(), so
> --connector doesn't reach them yet.

Yes, a follow-up series covering kms_flip, kms_setmode, kms_bw, and
disconnected-output filtering is queued behind this base matcher
series.

v2 with your Reviewed-by carried has been posted:
https://lore.kernel.org/igt-dev/20261211192406.4039797-1-gildekel@google.com/

Assisted-by: Gemini, Claude
