Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CE7606A336
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RECSbj5y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9851E1132B7;
	Thu, 17 Dec 2026 17:43:31 +0000 (UTC)
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com
 [209.85.160.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63E921132AB
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:41:23 +0000 (UTC)
Received: by mail-qt1-f179.google.com with SMTP id
 d75a77b69052e-560369c1dbbso48571cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 09:41:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529282; cv=none;
 d=google.com; s=arc-20260327;
 b=Um4l2dDpk9kRbl6B4mxL31YT1OxptXqFCcELCYHAJ7nfa4UGhvxMlDqyFuQGT1il6g
 YrvJ1y6oL6ltAmlzDDqPT8nK9+Kh/kiGgEHZd4AuG+bj0QJp8i+DgcZv0QPvsJaEu2xV
 oFjKtQkkJ/SKOO4qIFIqj1w4MdELgNHhwCDVKtDJClHhJYMES/xea09m9KDmmMKwbIsc
 zx5EW0VIWaWWy/tSL4nm5inFOe5R0FZCNMmCAXOj6gbrBau0kUdFJWnsa1gV/Srns76U
 3haYpODR6UZ+GHwl7oyjbozJ0jXsIdu0P8pJB04o5idkpJjeLAJPFekdcYqBCd7E9gQ+
 MJpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=dHIZbpILvJ3yaUlPZ7DCUEKffKovc3XcSs7PBwmAGO0=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=P7V+KW+gqEqYnVd3VvljpXpDkxfF2sw1prQdkPEj4YRJL/PscVyvhKSsbV64MHGaqx
 XKoSiW3PjMHKpR9ukgGN5x8i17TxL45ePS9EyX9OajPnYRQToLzirVjK0GL9csuihyRY
 heVgd0NcsC5ssg2og2/pxTp9ut4/XSsuEEPdrvP7v8p5+Qnmmt13g3OJ1ujt5AbXV1Ra
 fbEgPmu6Me2dp9yuoVuUhOw0TpUTzpzVUWnRuAH9WjZldk6uGEe7w8pTX4xGhNU6SgKy
 iOB+a973OEg/zmzJz3p6NcSnBRGYKGy1jWewK297IM+r4Q/wiTqkYWGo3jkEI2EHbTyX
 /FIw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797529282; x=1798134082;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dHIZbpILvJ3yaUlPZ7DCUEKffKovc3XcSs7PBwmAGO0=;
 b=RECSbj5y8By9+Stjjea37FvWc5+pBW3PN3OIxpTvnaUD8Ylpsimuw+m8hkV81o33EY
 mPHLKE6IL2kwfAKnsY8L+I0HcskDM75segq9BkzDcRjS+AgPCdttTkIQkkCL+sAyF6kR
 QHzmRe/JCKqWjHlxXRepqBl9X7w9DTPc1XHAJj9SKEhFQfgbdrXnSoAEO6Phz4jlTgwE
 /Nj8kjddlTN+Qh9ithYJDBuHPH3JtA58SjiKWDJFkIhvjFCfCs0fGvkZ7iyan1UkRHhI
 S4S/p+PrgODQMvFAOQl7y5LfSyX8J2zOFNAsjdIKqxIxCtRz10ve4+Hh7tNJEhKGpRiD
 hhyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797529282; x=1798134082;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dHIZbpILvJ3yaUlPZ7DCUEKffKovc3XcSs7PBwmAGO0=;
 b=KSvgS+61aisUnHqIOJVReQqJOgrPTZZfvNXaPaYdoS6ffhnc89PJxEiMQxezg2yz4X
 5i1KSNZ7M/wQankEHhYh/iN8l+Qe1cBs1qfdnoI2zaCmD+UtvU9YHDMNxA9KQB40A71q
 2qLtFpv6bNRk6rrHVHSzjuVjPgImNYjRwtiYW8MOUZHmVTToxZzQSruYyQWXI74VY9va
 51N1Y+EUe9/ksOC8zHrY+Zu5QY2pkLVcBoRLMm4Dbfbvmao6FNuqc+hy8h6tmO9UPeKE
 D++oNX2MlTct26keCZc5IpLFxmftxYBMqZytSIQAiZYRY+SsVt9k6BFrbS+72Lj7c5g/
 OQUQ==
X-Gm-Message-State: AB4q+uEORgDPJMES/nrv+/0AjqfwOKgSu6F1RK4Zk+bLFYeRuILSiLyY
 tmvfzAIjTzWpzOwhfa4fbQq57m2Bq/2yNU5qnT0J8Ub9VZdbfbEZ2JzcRkN7/G0WxVbqyOvJSZr
 XwMuLIjah/vbB/u5S/OuEPkyOEe/Y45qTXgQDOZuUDTkF1zC7ErQZEdeJ
X-Gm-Gg: AZFdTZecaobOdiTMpi9LqsBwkF7V9G33Yg58JkDQVhtMbuql32mgfunUvsgu4o8lcrU
 lMPPybCem3vSdspiAB9qvSVqwd5dqUiFMyaOki6MIXLjWUXamgUEjQIYqR5iOHlwnsrPZGx01KI
 oZ5G+7c0l03WAlGmPmh6tSAs1crKxkpM2TJi3DpOxR5m2VCE/0/7Uo0/4tCQ6IW4hQjEpUUml1B
 r/T5hWoFgwbR4Nq7XTiWedAPJLCJRZ11f3LzdkXFnXnhdiPirKqj6NFSgg1kBCeJwFNQ/VLIl6G
 9uDHeKP1oofPxa+g2ZXD6pEuZS/xqfNjA+fPxp8J0QArcpwBU3ka4Zr7qF4N5xfi909v9x+feqM
 XAzH0LWPx0BtCLXYUVO4fHlnzscYMmF40LHQGi61KetB/JQzwKuD3j6njpxVDxAe9PsBCaYctPy
 YofoGP6hgOnseG3ryuEoHYHdk8BKw69f3OY4cpKvOMlA==
X-Received: by 2002:a05:622a:124f:b0:560:59c4:a831 with SMTP id
 d75a77b69052e-5605aa5c2cbmr1233131cf.13.1797529281699; Thu, 17 Dec 2026
 09:41:21 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:41:20 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 09:30:53 -0800
In-Reply-To: <20261217165116.1236297-1-markyacoub@google.com>
References: <20261217165116.1236297-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 09:41:20 -0800
X-Gm-Features: Aa3M54paVQlppYqASotQlHqumWEYAyGp3Y8NIzRr_9gG77WxrOrMZb7PU590sns
Message-ID: <CAF60PtzCB4+6mMQgBR6N5O6T_4XTLyZfsZg+XJO_5T3uDMKoXg@mail.gmail.com>
Subject: Re: [PATCH i-g-t] benchmarks/kms_throughput: Add KMS atomic flip
 throughput benchmark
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 8:51 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> +static void histogram_update(struct histogram *h)
> +{
> +	struct timespec this_commit;
> +	size_t bucket;
> +
> +	igt_assert_eq(igt_gettime(&this_commit), 0);
> +	bucket = igt_time_elapsed(&h->last_commit, &this_commit) * 1000.0;
> +	/* The last bucket is a catch-all. */
> +	if (bucket >= HISTOGRAM_BUCKETS)
> +		bucket = HISTOGRAM_BUCKETS - 1;

nit: `igt_time_elapsed()` returns `-1.0` if `time_valid()` ever fails,
and converting a negative `double` to `size_t` is UB (wrapping into
the last bucket). Clamping `elapsed_ms < 0` in `double` before casting
to `size_t` would avoid that defensively.

Everything else looks clean: primary plane is always tried first via
`for_each_plane_on_crtc()`, rejected planes clear `IGT_PLANE_ZPOS`
dirty state, and `repeat_flip()` restores `orig_zpos` and tears down
the CRTC even when a flip commit fails.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
