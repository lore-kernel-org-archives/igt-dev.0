Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC06A606A334
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 19:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G6gZwFzO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 854461125C1;
	Wed,  9 Dec 2026 19:24:27 +0000 (UTC)
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 160AC10EC48
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 19:23:18 +0000 (UTC)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9213659143bso27734716d6.0
 for <igt-dev@lists.freedesktop.org>; Wed, 09 Dec 2026 11:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796844197; x=1797448997;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SfoXukumf+MG7pvWkD6LV5CrpinLQxIGhqJuPnl672s=;
 b=G6gZwFzORpDXyv8pOcQ2odE8Sb5LbLzBFJLiSmuHmG+DGTvMaYj6Xqs2vIay/OPc0U
 X+/nutR9+c+ubH8tO3yDNn946Twf0VuqN3kuYHZpTP02OssnoNXRr6gKpimm0mp/AM/T
 m8GvZDe5j2K7wXgK+7atSDmYw654tXoYDatXzaGP6Kcft8P4JQCc/apny96DtX8bZBzn
 MCiz0Q+JK9VI9hEg01I+lBoqNrFWDYH1WsENZlZfS/J4uXEHKYEYE6ZN/EESTsEWQuPk
 dycfu0894WJ7aue3ACJ6lSkIQ1xHp2TdY5R9/B5ZVtkBiQhF4wDmhC6E57I/u27+9nIE
 7OFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844197; x=1797448997;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SfoXukumf+MG7pvWkD6LV5CrpinLQxIGhqJuPnl672s=;
 b=b69djngbYH7o5iNQUTds8RRylq2NTwjhcVQP568CjZ8uuI5JjmViVdVMxPMDvq+P4o
 yaGYG0xKMnqpisccAjVcILQLqnD8QKAlVoeMmpkV4El1oQEVpo+eFkBNOBlAaaWc8LQv
 FtYkPNODgESK/GBFv1GdC+OT8yMm4TCD//JxaKCkxTwO9+O2DSzGEMO0joeeTRelkA7E
 zz+zUgcXUTSAwVM8dvZ452gpBwZ5ZPseTa9lC6yjp7GczW/HRxkQTOMw3ue7ELFGdRKw
 MAbArQC+L13cmeLhy+0cFP9pf5e62ejDNJmD3yz5l+b58591S8I1/H9kwbEjovB46lyg
 K4vA==
X-Forwarded-Encrypted: i=1;
 AL+hErEwMoaEw7ZKjgclGo1SLKuSwLF8i6WqjQEgXSEJqD9uZ9gaC7k2WvtcWU667FPaAhCMYovesHWi@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEBa9hWgVhkGWdZ1e2S9Q0f4LJ2t/Yay27tGyMbeaMInLlhZ08T
 /ZTh/2aNnvogvuu4eb04gBSBXOPnw5zt8syl18fq3mTitKemALnR1cYKvjbaimh8hCXHTY71rfi
 0gG4baXU0VQ4tEw==
X-Received: from qvox13.prod.google.com ([2002:a0c:eb8d:0:b0:921:cae0:9ed])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:27e1:b0:921:19b3:4c2e with SMTP id
 6a1803df08f44-923c35eff0dmr55701566d6.3.1796844195438; 
 Wed, 09 Dec 2026 11:23:15 -0800 (PST)
Date: Wed,  9 Dec 2026 14:23:14 -0500
In-Reply-To: <682c739c77bbc40f75e2b71c3ff68b25506dc0f3@intel.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208201639.12380-1-gildekel@google.com>
 <682c739c77bbc40f75e2b71c3ff68b25506dc0f3@intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209192314.1973192-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v5 0/2] lib/igt_kms: Skip non-scanout connectors
From: Gil Dekel <gildekel@google.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: Gil Dekel <gildekel@google.com>, igt-dev@lists.freedesktop.org, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Melissa Wen <mwen@igalia.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, Alex Hung <alex.hung@amd.com>, 
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 Mark Yacoub <markyacoub@google.com>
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

On Wed, 09 Dec 2026, Jani Nikula <jani.nikula@intel.com> wrote:
> I'm still pretty strongly of the opinion that IGT should not cater for
> random downstream drivers that do what upstream drivers should not
> do. Upstream IGT developers should not and can't be expected to take
> into account various downstreams.
>
> My suggestion is to fix the downstream, and the *entire ecosystem* will
> be better for it. If you enable downstreams to do silly things, they
> absolutely will.

Fair point. We revisited the DRM uAPI and IGT contracts and they back up
your feedback: exposing a non-scanout writeback sink as a connected
virtual connector violates DRM uAPI, and IGT shouldn't work around that
upstream.

I'm withdrawing this series and will track fixing it on the driver side
instead. Thanks for the feedback, and thanks Mark for the earlier
reviews.

Best,
Gil
