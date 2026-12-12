Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F383606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Voh+7Ts9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF5C910EF7C;
	Sat, 12 Dec 2026 00:11:53 +0000 (UTC)
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34CA510E438
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:10:48 +0000 (UTC)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55db3f05536so43997761cf.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034247; x=1797639047;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IjYqrZPtFW8kfSWskxqgvvjK8N3LMabMKtsNZqNC4hQ=;
 b=Voh+7Ts9Ke0hw06f5Hfs5QO1x5k10bvqDMX0M5gCweDMQn2HmjqIopMiN+cv4JatzI
 QnKy4ar6g3a6Dq7M90chECTQcE7/bn6eO+0qtsVHR6EMsbDj/vm6nPBOuONZCJ4PGWeF
 dlJOxCaRDj6PEK2a3dFRyJ/997IodY8Dle4O0GeXqcsi4FReZ7JTyj8CW4hPnGqmolgr
 N3G+9C2uodFriQtPAroBwiLCH0Tv4uVFYRG29+VwmaQHW6QrOIDQJiL+AZyYNUQCxhGZ
 IQYZkDBvvW2n41MGYowqjtBe16lkdWh8ijPf7b3FEdavMxU3J45rRJMSIAcoQGpdw+zE
 C1WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034247; x=1797639047;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IjYqrZPtFW8kfSWskxqgvvjK8N3LMabMKtsNZqNC4hQ=;
 b=ku5v+fKhs44Saifjlu8FRS4LEdLHAzY+rtnOc5MQpT5pyBSZDZH/Hz+9+6BXHt7xuK
 Orxkyv4kYnN0VFKKf6jQZDbfO3YhbM8NFcO9lSGpFBvoVBuIFby2PbmgFK4Yzn2ImqXk
 7+0x//HodXLlVwvNORbHxSxnhmSvzS+awEXz103unYECyKlnFbg113Qm++Ll1p4IFaVm
 xAy7PVzSiutd/UO47pxEKCOLvxdG0QrSxhKtiIkqRycM+br9axnVZ13+hJXL5lVbtbUS
 2amNw7/9Olh3chru7JwmbzT+jQMkn8Z5ZLzTFDAJgGr8nMbbta/eV6uw+UWHttEONYFe
 54OQ==
X-Gm-Message-State: APuU4Z8xoKsRTKCXQ4lysu20iBz6azjzfzrg3wFzYyPwp5p5etd/5tFi
 fASNhhvlA/rwesSeijIgRSSBOVp839U40V04jRdIYYdhWGtHolBWBbW2Ev3Sb8lLLxdTV/3dfnd
 5SM1lYRadYToxog==
X-Received: from qtuu13-n1.prod.google.com
 ([2002:a05:622a:aa4d:10b0:54e:1c56:1901])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5a08:0:b0:537:c478:70e6 with SMTP id
 d75a77b69052e-55e991d4454mr67163541cf.36.1797034246784; 
 Fri, 11 Dec 2026 16:10:46 -0800 (PST)
Date: Fri, 11 Dec 2026 19:10:45 -0500
In-Reply-To: <20261211191227.2494278-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191227.2494278-1-markyacoub@google.com>
 <20261211191227.2494278-3-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212001045.1296877-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v3 2/4] lib/igt_kms: Add
 igt_assign_crtcs_for_outputs() helper
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com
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

> +static bool assign_crtcs_rec(struct crtc_assign_ctx *ctx, int idx,
> +			     int n_assigned, uint32_t used_crtc_mask)

The backtracking solver works for typical 4-6 CRTC hardware, but when
the target count cannot be reached (e.g. a CRTC valid for no output),
it explores permutations factorially: with IGT_MAX_PIPES=16 (reachable
on VKMS configfs), N=12 already takes ~217M calls (~3s) and N=16 stalls.

Since this is now a public lib/igt_kms helper sized for IGT_MAX_PIPES,
a ~15-line augmenting-path (Kuhn) bipartite matcher is both simpler and
polynomial O(V * E).

Optional nit: a small host unit test under lib/tests/ would lock down
asymmetric masks and connected > n_crtcs without hardware.

Assisted-by: Gemini, Claude
