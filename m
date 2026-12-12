Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311F5606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F9QaHSeD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C7BE10EAAB;
	Sat, 12 Dec 2026 00:16:48 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0806F10E438
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:10:55 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-91256a7b7b3so20888486d6.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034254; x=1797639054;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QM3BL8mrsgjgwnvs0BxFJgkoWv73zMuGfoe53Wig3jw=;
 b=F9QaHSeDI7TE5M7YOlhwRkH47x72M+IziMY9ysWYUSYJ2S+4Cs64trMkOwV3nSbFmc
 y5mfpquWHJH+9GVRzP1IKmTeNpNb4454pquyYrdxCk14Irm9M7RlYdkjrEnLhKDQZ96f
 Y9N40kglfNOp11fXAfyQTxsU1jrBVlJtEIc/TXlt4P2GINmyfCFWmRMArKCN3RWIcqFF
 cexRcSoaqhj94tShfpDKWNGN0mjiVZwL/u/DJSMjX9GgSwcGr+Z6MsCJR7ovHyuD/Q69
 dWzMBMgpIzEaxlOJKdiDUtaDPoeyYd79BWKCYhJymVdbtc6Qj8QpMH5GC1X5RMF3/sVb
 29+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034254; x=1797639054;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QM3BL8mrsgjgwnvs0BxFJgkoWv73zMuGfoe53Wig3jw=;
 b=YyLqkRcTjoPqJwT3MDoqbc2uvrQHb4cpBAAMmnz0kPZNYxMcsOfm39ibX/QF4cW8zR
 B+MZdxEbRB3ZiVE6wErHvq3Fqasdxl62dbyWkD99vqjzRQgb67A5kc6Obb7upOVnBINT
 HD6mqGfzM7H1s64X7/HsSoPkA6xpjoj5zW8TK8tzSvveVZXCzNDJFAK+vopJLd1IZKsn
 XdXk8r1xnboAKyyKNoo4IpLff9z3bGeNaif0jWUC60Sz0ziQhu+IiUTXkY0D213vBejl
 Gmk8RAY38Rjwu9aM72WLOTlFOJ5HW0pWLXj9GvQQ/Daa5ZkWPonm1vOpbKUFJrKjq9Ap
 XmxQ==
X-Gm-Message-State: AB4q+uFHTt0pwPba+dUe91JOYbXv6YsRLTgZsMkKwV0GnwUy8yybHBVG
 1V83i+DJ6J1UrDe1mqLhi6i6OL8THEMV/mVBSPIPcgdIaJzJUMAvSnG3XDGjr/yA4LPbBy7dTO+
 vSrXg0Tmz8uhQ9g==
X-Received: from qvnp16.prod.google.com ([2002:a0c:f690:0:b0:91f:3f1e:9e4b])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:43ca:b0:923:d42d:b778 with SMTP id
 6a1803df08f44-923e57047dfmr64236976d6.35.1797034253737; 
 Fri, 11 Dec 2026 16:10:53 -0800 (PST)
Date: Fri, 11 Dec 2026 19:10:52 -0500
In-Reply-To: <20261211195404.2774667-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211195404.2774667-1-markyacoub@google.com>
 <20261211195404.2774667-3-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212001052.1298110-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v3 2/2] tests/kms_rotation_crc: Remove unused format
 loop in test_plane_rotation
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, ville.syrjala@linux.intel.com, 
 juhapekka.heikkila@gmail.com, swati2.sharma@intel.com, 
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>  static void remove_fbs(data_t *data)
>  {
>  	igt_remove_fb(data->gfx_fd, &data->fb);
>  	igt_remove_fb(data->gfx_fd, &data->fb_reference);
> +	igt_remove_fb(data->gfx_fd, &data->fb_flip);
>  }

Because test_single_case() ends with data->fb_flip scanning out on
plane, calling igt_remove_fb(&data->fb_flip) inside remove_fbs() at the
top of prepare_fbs() (and before igt_display_reset() in cleanup_crtc())
removes an active on-screen FB. The kernel's atomic_remove_fb() then
runs a blocking plane-off commit on each rectangle transition (or a full
CRTC disable on amdgpu between pipes/subtests), reintroducing the extra
delay that last_on_screen was added to avoid.

To fix the leak without removing an on-screen FB: keep fb_flip out of
remove_fbs(), save old_flip = data->fb_flip on entry to prepare_fbs()
and remove it right after the first igt_display_commit2() replaces it
on screen (and remove data->fb_flip in cleanup_crtc() after reset).

Assisted-by: Gemini, Claude
