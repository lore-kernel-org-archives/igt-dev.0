Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3D0606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 22:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jLIBVK45
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C321110FB77;
	Tue,  8 Dec 2026 22:36:07 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94D4510FB77
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 22:35:02 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-536778a8137so1803851cf.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 14:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796769301; x=1797374101;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=P69BLrFpUM5pnYHzBAfYWUTTzFFJNruIavAFtBbbiYs=;
 b=jLIBVK451I9c4c+0OMgJUYzkd7PXC5ymCC/woayo3R1X3jst0VSIPkmsiujHbsmbNX
 wjPRpyx+eR30Y8RnklJjXql/39l6jJDKx9eOXo+4LGOGWCuHBSfo8fj95DRzbdQCzUIV
 6mCjWgw1ogwEyhlzh//Xyy4lRf0jU1xG95JR9jNgp86MrO0QWpZC2nTfPZWKWNP3k0bv
 B1ql8vxJEIxU06Q9KAR3Oqp5w+xNIZrOAB0Yne/46W4I7QqzxUG2sQLiKpQkPCvMaAvC
 dOImmGMxuY+Ytc0hBYxzcvy9vmBjZQzi5YnTlJeZwZtBkR/5Tez8vHl0PI1mec+zO9mw
 T8Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796769301; x=1797374101;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=P69BLrFpUM5pnYHzBAfYWUTTzFFJNruIavAFtBbbiYs=;
 b=YnCO6AYtvzItpPh74iYe0QKg0NQJpGRcduzsfcp8VIbemsYoJ1MPppsU/wsQnr30zE
 Uu3sFyU1ovA6U7rLMnvd9h4SrYVTRJzYRYOrtBIth3BFlttPPqwYIY4JV6oKZO5br6WZ
 A9eVEFxwyfKKe7VcyYwPlhwWmqOUqc+bX53vWijoJ1w4jmC6NdXWZW6UINOpYEW/E7cH
 WJ2k6XzAWrSXwdemcTk6m1ylQiVTdhY+zTb2VPwF96vQF7Cxzz3xmBpEZOafCZVCz20I
 xfzKB7X8Xvr85b1DiZrica9uXgSRG8EOYKyhx0JSotzu9gOZ/mVkgGo2JbGj82TlU6AO
 VWzA==
X-Gm-Message-State: APuU4Z+K8EfpI9Il+PEsu6WX6N+VEKy1Bb+YCYrGg8mvRsqlSQGYBtBC
 6n3b/+uhhD3rES0jXzu9d+2WrS1nqbTQ4dr6dfKd564xmIqIFRLb678d6/O5hsQ+7b3y4jedeHI
 VyQHOdoR0BkTbeA==
X-Received: from qtcpf18-n2.prod.google.com
 ([2002:a05:622a:e092:20b0:536:6a6b:927c])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:1f1a:b0:55d:3201:308f with SMTP id
 d75a77b69052e-55e7d8cb409mr8326371cf.9.1796769300985; 
 Tue, 08 Dec 2026 14:35:00 -0800 (PST)
Date: Tue,  8 Dec 2026 17:34:59 -0500
In-Reply-To: <20261208214736.2122879-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208214736.2122879-1-markyacoub@google.com>
 <20261208214736.2122879-3-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208223459.618751-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v4 2/3] tests/kms_plane_multiple: Fix FB leaks,
 seed, and latent 2-display bugs
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, ville.syrjala@linux.intel.com, 
 jani.nikula@intel.com, swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com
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

On Tue, Dec 8, 2026 at 4:47 PM Mark Yacoub <markyacoub@google.com> wrote:
>
> v4:
> - Drop redundant igt_pipe_crc_stop() calls before igt_pipe_crc_free()
>   (Gil Dekel).
> - Use igt_display_try_commit2() + igt_warn_on_f() in test_fini() so a
>   cleanup commit failure does not assert outside igt_dynamic_f()
>   (Gil Dekel).
> - Paint background from rect_x[primary->index], rect_y[primary->index]
>   in create_fb_for_mode_position() (Gil Dekel).

LGTM. Re-tested v4 (tiling-none, tiling-4, and 2x-tiling-none with
--seed 1) on a 3-display xe laptop (eDP + 2 DP); all passed.

Reviewed-by: Gil Dekel <gildekel@google.com>
Tested-by: Gil Dekel <gildekel@google.com>

Thanks,
Gil
