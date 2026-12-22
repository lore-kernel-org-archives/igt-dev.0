Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D934606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 06:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dbzfceIC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6FAE10E053;
	Tue, 22 Dec 2026 06:38:14 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C44D910E29C
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 06:37:05 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-924766feb7bso3347866d6.2
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 22:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797921425; x=1798526225;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Bzl0Nr5o4Z1biGmaBfCVRlH5VK163NNzgP1VJZckSTM=;
 b=dbzfceICUjtKH55fbWm8rWdsHaCTjloOwSlMaKx6oZb1147OZp9igpASSLnbpHVaEe
 0zJsAHI3QsZkHPGKJqhlcd62LSgVCQEWR6z8PrTvxTgczCv74h0Z58YLSvaydj6BlRFu
 H1V2B6bax7pQ5RR0CuvmyLcHiiZ4/y2KnwbCihcfm5/f+iW5zCj4DdiX1KZeEf9qt0Zc
 YFrNLrd/NONO+yA0D60zFOA9SgzycFyC38H85HhSt1+aUFl/CjvSesHgP1sVQISxsRzB
 yf9R26iCoei7zXzSjSW9VUEREzdAGGjDB++2Mf+JhZ7E7h8yTxPtP4guwCVqk6ArKKAu
 GOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797921425; x=1798526225;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Bzl0Nr5o4Z1biGmaBfCVRlH5VK163NNzgP1VJZckSTM=;
 b=lPdSx5JOXbKmCH6cKvBHIYgeOcfBpjb0PYJeMzVcY76ld7BOuT8p6mXolkxFg12zdN
 gqm/m+Kf6TjXg8IfC+H09e50nJXwvrC75C4URmCxUvvopf2YYfokT6aRNOvGYIssmbKO
 uDnS9TCRvfrdHaD0hDPIYAKBaqTGPPdgPzRL149AoarPY0JGOxz8LIH44DVu3nITeKOC
 wS60MqybKqRxTyXYiynf9k0KRm9UEdOKUXu0lM0O/RCm9iHxwSZSPNx5bNOmeuDmLRlv
 ibxjpA1pXWH66Zt3Z2sF14JJek5/hFqwlX+lG6pCyfzGa0qd5JJfhol9xWGidzrMWLOb
 vWew==
X-Gm-Message-State: AB4q+uH0Hzy7cOBiSfQ6SlW7c/UU8oMCRWfvhLpRtNEkF9IeaDImAzJp
 rHMpWHNDjnq/hN4H36Fqk/c63SnTOMdwzKIERBhWEcQaG37m2Ix0Fxn5wuDDuv6KLxVguloIl9x
 I6dI/T/UBlTrWoVr4QQbYJg==
X-Received: from qvbpj5.prod.google.com ([2002:a05:6214:4b05:b0:926:4a3c:d2d7])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:1c4e:b0:924:9616:9ea5 with SMTP id
 6a1803df08f44-9249fe1d893mr21980826d6.17.1797921424461; 
 Mon, 21 Dec 2026 22:37:04 -0800 (PST)
Date: Tue, 22 Dec 2026 01:37:03 -0500
In-Reply-To: <DM4PR11MB532520B6ECEB3F689FFCB0C49058A@DM4PR11MB5325.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <DM4PR11MB532520B6ECEB3F689FFCB0C49058A@DM4PR11MB5325.namprd11.prod.outlook.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222063703.861483-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v2 1/2] tests/kms_vrr: Pass PCI device ID to
 intel_display_ver()
From: Mark Yacoub <markyacoub@google.com>
To: jeevan.b@intel.com
Cc: igt-dev@lists.freedesktop.org, ramanaidu.naladala@intel.com, 
 ville.syrjala@linux.intel.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the review, Jeevan! Pushed patch 1/2 to master:

https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/44c328201fab83326b25060410ea941d25b34b49
