Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66227606A334
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RtqtWzLt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1839F10EB50;
	Tue,  8 Dec 2026 20:17:34 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8BB210FDD8
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:16:28 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9308eafb465so60470285a.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796760988; x=1797365788;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=trPmD5OqWDQ/Srv2uJw9tqezC5ntNjtIA5t88JPWx5w=;
 b=RtqtWzLtEeRzvqYLnQQDVVSves8RgY0QwkdKx4u59O38kTuPs52HsgqLdI/fhQE1yz
 1rWU+4xH7cKzBw+L+ddfoAhzVTM7LUkM2mUQB+G5F798Qww3S7LZsXATBo+h46DgLyUw
 VGLkclHHED3Uvg5gVyAIkbVvlpnGtiMFESmGxjG5KJtbv/2VdLN7MFoUemLXjm8WWav3
 PwUBf2b4FjsFb93XAJFxxDtzwwY8vfqSC0FR2C7uIXPW+iVHkgsG7YWcM6tSpEB7dYIW
 ZOTMJPCkTnXPEfmZXuNDuGUorEO0ZOsFpS6MXNRTcQHwBBXoFZw7yh+T7ljbc9QKAb/A
 ovyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796760988; x=1797365788;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=trPmD5OqWDQ/Srv2uJw9tqezC5ntNjtIA5t88JPWx5w=;
 b=Q9tbjXq3l92Ebo4hs4nqz3OwI+Q3uNNrFWZium4zrOvswRxGHe84fo4v+K4zsxzgh0
 iwfMp1HPC3eqyaBXMJjLk5D0tSuEfyRUGV+XqaWYfZfyopqKNuV1zkFy5ibhET+AwNMw
 j5PJz8JKjdWKNnYOSr+6MO0k7bRoqKMQG9+dWeZpDA6B3Fq/fK0UqM7pYMcf0s8Vz8oO
 laPWHePkh8tWtbbxbaql30nIHAbGUZ8oqa+Vh+V3nulMJodAKS3Au0ihkljbwjnQyJw1
 8ljuag3udEkps+6tPdzn8KtQkLxlDVvhguxBFNCEzImrKd/wKc8gOwxg3T91CKPCXTU6
 mFmw==
X-Gm-Message-State: APuU4Z85Kvg03smS/bIq1i3vNu+hhwgFxXBhm+8MdF+JkWRXMGN/DP4p
 ht3fNyfwISkLjyd3UdGvgiGniQH1L1hgvf+pTUrXjCGYuzZfdQal6UKbQ9D+NznCjExRbIyFZ+t
 d+Z4ywaZo9VsSVw==
X-Received: from qkcay2-n2.prod.google.com
 ([2002:a05:620a:6f82:20b0:93e:75af:554d])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2693:b0:93c:a468:2db1 with SMTP id
 af79cd13be357-94ac2e6abdbmr112639485a.58.1796760987444; 
 Tue, 08 Dec 2026 12:16:27 -0800 (PST)
Date: Tue,  8 Dec 2026 15:16:26 -0500
In-Reply-To: <CAC0gqY5JigiCj8HtLRiZW5mX+X7a3n4RJHJUkaKNiz57RJstwA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205040312.350521-1-gildekel@google.com>
 <20261205040312.350521-2-gildekel@google.com>
 <CAC0gqY5JigiCj8HtLRiZW5mX+X7a3n4RJHJUkaKNiz57RJstwA@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208201626.11188-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v4 1/2] lib/igt_kms: Skip non-scanout connectors
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>, 
 Melissa Wen <mwen@igalia.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Alex Hung <alex.hung@amd.com>,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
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

On Tue, Dec 8, 2026 at 12:44 PM Mark Yacoub <markyacoub@google.com> wrote:
>
> One side effect worth mentioning in the commit message:
> for_each_disconnected_output() is just !igt_output_is_connected(), so
> these connectors now show up there too. For example, kms_properties
> connector-properties-atomic now runs on Virtual-1/Virtual-2 as
> disconnected outputs. That passes on our device, and I think it's
> fine, but it's good to call out.
>
> Also, tests that walk the raw drmModeRes connector list with
> kmstest_get_connector_config() (kms_flip, testdisplay, kms_3d) still
> pick these connectors. That doesn't have to be in this series, but
> could you mention it as a known follow-up?

Good catches on both; documented in the commit message for v5.

> > +       if (!display->is_atomic || !mode ||
> nit: igt_output_get_mode() never returns NULL (it returns either the
> override mode or config.default_mode), so the !mode check can go.

Dropped the redundant !mode check.

> > +               orig_ref = primary->ref->ref;
> > +               igt_plane_set_fb(primary, &fb);
> nit: a one-line comment on why orig_ref is saved would help the next
> reader. igt_plane_set_fb() moves the global plane ref to this CRTC,
> and the probe puts it back afterwards.

Added a one-line comment above orig_ref explaining the save/restore.

> Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks for the review; sending v5 with these updates and your
Reviewed-by shortly.

Best,
Gil
