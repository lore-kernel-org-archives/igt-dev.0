Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8023C606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bo/KnuKW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34DA3113890;
	Fri, 18 Dec 2026 16:36:40 +0000 (UTC)
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35E5F113880
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:28:15 +0000 (UTC)
Received: by mail-yw1-f198.google.com with SMTP id
 00721157ae682-8b4ca583164so8436347b3.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611294; x=1798216094;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ihAOL83BmVGyEW497N4o8EMMt2ZwEoiqPmcVW8i1CBQ=;
 b=bo/KnuKWh/aEg5lUxTVm2mZrI3v0OOsjoRhLSe5ovabC/6FEOKdm2+oKfQHKPTAfmY
 UC02dDdyNwCzqgc2kWmEIXAJV8u4J7lOC8o6DgJ9aznbCnBQZj4aHYnVKsr1/7i5U9iN
 bMnM+qPiJ7qf6/0dmhdFAKAfTX+YRzUYqawUUNin/0Q9+t56mUwDQuxJcj5E1s7cilwd
 Ji3YUUHKf2OnqK3Xs7JBoTxX2PqFo9eU1XaEmbe4cbUzUCvjwtU53bZXnZBmCPI3enU4
 3sp8uVe/tFcz1bC0Z891AqLgm0/gQjsLJrZvWUgTYb0mocsainXnvrdv7UMAPG4lchqj
 zFkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611294; x=1798216094;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ihAOL83BmVGyEW497N4o8EMMt2ZwEoiqPmcVW8i1CBQ=;
 b=uYt2dF72ZKspE+HNJ/h6hxfX+kFQOGVhOsZ+92D3YWs1aplbnOBpCgp+7E18g34UGG
 HIUt2KVGhRJvRK7q7Y9A6PCFc45dHpQgn2yRdnZhlY3cwJCaSxw9HWnb37dVJpJ1vxmD
 GVETsqEgJJkb/Dhnq52upSup41vUFXXL09OaWGufGIgT6QhCDRIWIt5f/XqQWDcQ1oiU
 4atlIKlLaEZlFUux9UV3jXQLttJhTQ7bNNps8/OT6+4FAx5CMJwnM/kL7+A2CPfG39V9
 k42+Iznsjj9S6kZ49jaGRK95ALC3gqLtd81WMpZ79Ug82oS7W/M6bcUfBPpvqikIxXaO
 shMA==
X-Gm-Message-State: AB4q+uGmDqM8gQHjg+obpKU8ivf/xi6YU3RU94WPWLFGCVzsEy8VjI2M
 161LGjevaNTS3c/rNKs6lx9uKYYDttN4Ca3VngoZ0pM5Wt5vv8oDWS6wWEswiqdRMH/fF/+5te0
 r1aNQbz3a4G8X9uFQZfO6MexUXH9ufc+5pyVOuCfzpvsdBRauD/vQN42+pPGSbQ7HmBO8MHpoiD
 gtrGJhImpoXMGg4sNFVdWsFrWULBWFrMvUEUnkrqDWkUTFuVw2OWe7onko8H0vnGESkaM=
X-Received: from ywbdy10.prod.google.com
 ([2002:a05:690c:270a:b0:8b4:cca7:549d])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690c:6a08:b0:8b5:5f32:d40c with SMTP id
 00721157ae682-8b8dcb19cfemr1597087b3.14.1797611293616; 
 Fri, 18 Dec 2026 08:28:13 -0800 (PST)
Date: Fri, 18 Dec 2026 11:28:12 -0500
In-Reply-To: <20261216170317.1365325-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216170317.1365325-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218162812.1010328-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 0/2] kms_pm_backlight: Generalize backlight
 discovery and move to tests/
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the reviews, Brett! Pushed both patches to master:

- 7d1a0a433be6 ("tests/intel/kms_pm_backlight: Make sysfs backlight discovery generic")
  https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/7d1a0a433be6bb3f595440b168959f064e8b25f9
- f5843fd9ee5c ("tests/kms_pm_backlight: Move from tests/intel to tests")
  https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/f5843fd9ee5c61078d449e5f277e980388afd9e1
