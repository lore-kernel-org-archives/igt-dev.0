Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297D1606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HL4Gg+k0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0E5310E6F0;
	Fri, 11 Dec 2026 19:22:32 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23A3610EE35
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:11:14 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-946038e22f5so316621185a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016273; x=1797621073;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HvIVGYL2udi011zmxvwXFCYdXQScgFmZyLz89fGp4NE=;
 b=HL4Gg+k0suSTVn1SNRirfOxh/hnAe7JKCmjvu/KwxvJDttQs3tx9WAJu+fvdQumpWS
 PTbSRmmEU70h+mOg/r+Z5wx8oALz1dMclcrKZa/C1uMECeiG7lphqGs1vm+Ro9sSYyMr
 E7A3nrf+S6RzQ/CywtRSAHcEtX9WSp2mO1oPLLfO3lG0OEYdJBzBcBCPq/Q7RxTXWt2G
 uOasW6L9GlJNkxw9xE1UvFjX/fqmhHDbb4sPCCnDVDUufM/cyQIuA4NkWPlD3u4XzpdO
 Evcd90P0r3tRu345EbIAiKThc8RcSQat1rFvmHRId9l8TBK3lJ9mi/vEDY33H0OBjU6P
 F5CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016273; x=1797621073;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HvIVGYL2udi011zmxvwXFCYdXQScgFmZyLz89fGp4NE=;
 b=CvFkw9tx5yjfWtnXFLJmY0ETxTPCV6v04M8p44Aj46nBwNrXh34aHSQ9IImHA5qqb6
 euGwDuXW1hmvOFQy9Fkxe/6RYxCJBwziLST1mNq7wVcROQbgt01q9c8m2Xmp7B67f/Lj
 lSof5DGl5W6QUZXReno5PldDWrpSaMQTGoWkS8N09AdHQDiLnD3SE6zAoG3PfXHTppw/
 tZJBY2KWGe5r1BpeeYM+aV1kDPeJ6yBCRmNso7tIzZswYReKev9ZMUtPyadySjHbA72H
 mSmhY+kmJBNCVHcDOeLkOuYFTtwbvXfUF+y5w48eN3UvqYeCzcPfIDFEcJjKm0Wda3j8
 sl2g==
X-Gm-Message-State: APuU4Z9bT3t1KgHf5prrwLYMAv68ai1D+8J9mlJo5PAJwxr5isq9qO/n
 +l8Y1f9fyGiT3jEYjMjEQqE/mS/6Vqen0kqJrEWnU+Kw4L966Q2UqUWbQw1R1itTKtwXJyeeyzp
 U2vjh4+VSnaR9D7dDqEHxsg==
X-Received: from qkbs24.prod.google.com ([2002:a05:620a:43f8:b0:949:a367:e788])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:468a:b0:93e:7834:3940 with SMTP id
 af79cd13be357-94ae6cc302cmr552383885a.18.1797016272870; 
 Fri, 11 Dec 2026 11:11:12 -0800 (PST)
Date: Fri, 11 Dec 2026 14:11:12 -0500
In-Reply-To: <20261211184117.3695004-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211184117.3695004-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191112.2484092-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 3/3] tests/kms_multipipe_modeset: Fit simultaneous
 modes within bandwidth
From: Mark Yacoub <markyacoub@google.com>
To: gildekel@google.com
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

Hi Gil,

Good catches on both points. Addressed in v2 patch 4:

1. Primary plane FB before igt_fit_modes_in_bw(): data->fb is now sized
   across all connector modes of the selected outputs and attached to
   each selected primary plane before calling igt_fit_modes_in_bw(),
   then planes and outputs are detached before the reference CRC loop.
   Also moved intel_pipe_output_combo_valid() after
   igt_fit_modes_in_bw() so joiner checks run on the fitted modes.
2. Assertion vs skip: switched igt_require_f() to igt_assert_f() on
   igt_fit_modes_in_bw() so real multi-CRTC atomic failures are not
   masked as skips.

Thanks,
Mark
