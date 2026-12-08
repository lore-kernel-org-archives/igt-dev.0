Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E7E606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iRkAomOo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1ED1910FE7C;
	Tue,  8 Dec 2026 21:29:28 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6543010E734
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:27:34 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55c5cbc838aso811931cf.3
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796765253; x=1797370053;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=B6JotpePTEB84r9xcFmeBJ3dSsBV9HO6kDMSg63Fs74=;
 b=iRkAomOoLFWFeRfMj9l8ae0EWkOv/WOS5NIW5j8Y7xISJsUfmd6lr1J0bZERvQMoot
 PV48P9lh+zLPFlcEJ2CUvqBvQH5+35XqY+67loQEijQTAHOt36yptvBQkRSbAfHMkKct
 1bBCoRIpBIbk7hZmLBE8FUPOaDwQzizCHsriK4L5bVJ0dMoiwrTu/kJz6nDXZ5JLmizL
 iDdgVBU4xAyhP/UNPDx+D9fEgz+iEHAAqcU8ZgElGtN1ydrRXLbn2sHGkYfinzlpurC+
 7avnGhMZEhbPUiq7rVjINuuvzOltZ5LYKJzaohstCT5f/VMIpuoR3aM/M2OSPfmFkd+Q
 WRRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796765253; x=1797370053;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=B6JotpePTEB84r9xcFmeBJ3dSsBV9HO6kDMSg63Fs74=;
 b=iO66tm1lvcypkjtJd3Gwgeq5VqDpPxFVymkoDFu+kyN8DZLPrr+wNn//Yg+LDPY+14
 uwqLRe/zRlDuFlEoJ7DPSGz0JYeYnedtjn7u3so7JFVw/RG9acSj1Mfoa6U/Arl8LsiN
 iA1nod1K5k3vWW5AkpKIawHfqNm0GB/jXuG97XoKcrWzYvE4fFpHjXuxM+pjn26cQ0Ww
 0R4twwqQqgRfMiPMsLVEijDqREOE0oJs5WteDEeNjdu77ih/ceoCz7yIqlyytttRJEEk
 FZ5PKFIf8j1eRpN4hoojSdvZ7rneGN+1N0UqDXku2Q6LeoepRevYeWYXfWeE/WiDhWsa
 LS8Q==
X-Gm-Message-State: APuU4Z9ieJAEDBl4WLwTNu42ldRLzQLUj0rwqyH0douqrVUj2ATFFt+y
 89WccXEb02WP7xtaqp1Kt+7IagoRETOpLcug1dtNWsbzB4aBQpLy3b6isau0cMjCHXRGhm62JgY
 EmM8P/eZJ5WQUdg==
X-Received: from qte24.prod.google.com ([2002:a05:622a:8f18:b0:536:ffb:4cac])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:1f0a:b0:55c:9b4f:f362 with SMTP id
 d75a77b69052e-55e7da3d029mr5250131cf.34.1796765253024; 
 Tue, 08 Dec 2026 13:27:33 -0800 (PST)
Date: Tue,  8 Dec 2026 16:27:31 -0500
In-Reply-To: <20261208210124.1709674-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208210124.1709674-1-markyacoub@google.com>
 <20261208210124.1709674-4-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208212731.332112-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v3 3/3] tests/kms_plane_multiple: Clamp n_planes to
 crtc->n_planes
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

On Tue, Dec 8, 2026 at 4:01 PM Mark Yacoub <markyacoub@google.com> wrote:
>
> In test_plane_position(), n_planes defaults to DEFAULT_N_PLANES (3)
> without clamping to crtc->n_planes. On a 2-plane CRTC (such as primary
> plus cursor), the plane-count probe reaches 3, causing prepare_planes()
> to read and write index 2 out of bounds on the heap arrays sized to
> crtc->n_planes.

Good catch. Clamping to crtc->n_planes matches what
test_plane_position_2_display() already does, fixes the heap OOB on
2-plane CRTCs, and the n_planes >= 2 check prevents the mod-by-zero in
prepare_planes(). Tested on a 3-display xe laptop alongside patches 1-2.

Reviewed-by: Gil Dekel <gildekel@google.com>
Tested-by: Gil Dekel <gildekel@google.com>

Thanks,
Gil
