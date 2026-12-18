Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3F6606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FafeYMtl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8ABFC1138BD;
	Fri, 18 Dec 2026 17:29:49 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0356C1138DE
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 17:28:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 287151A1B33;
 Fri, 18 Dec 2026 17:28:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F1E3C6044E;
 Fri, 18 Dec 2026 17:28:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A6ECE103C195C; Fri, 18 Dec 2026 18:28:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797614911; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=nRlvszNTtB7hjp5Iw8gtgL+toyGga/dcKXM31irA8Io=;
 b=FafeYMtlZoQ8BEgRUC2w3xI3nfTw/Vc5aly1UTT1+v1UGqgofy45XeqLg1CF+L85CApXXA
 KMAAE/vLQZSA3RPvHWSc/PlpXHfzzCtNnuDivjqNxrscUu4IWIEvHpB5Gm/ejrnSmHmOae
 IZ+Vv+7rVOzXhLNVz1Op+wXUxplldDskM6nAeYCWCMYcsu9Xn8de1oc0FjTQ7hNd/9LX+j
 K1sbRVpo+n3dTh/zNkgJpmlemZm5gicU+qm0/JUiCYUsmZr71Ll/M25H7BgqwLLEZNML8e
 MCsMG8yDGM/lAonOOrp/n9wNw6pp8iSvaKtEV723f1Xtlwua01eXGpiXS6dPvg==
Message-ID: <b7ba1da8-b41b-44a8-9429-70f3e98e704a@bootlin.com>
Date: Fri, 18 Dec 2026 18:28:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t] lib/unigraf: Initialize unigraf_stream_count in
 unigraf_open_device()
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, kory.maincent@bootlin.com,
 luca.ceresoli@bootlin.com
References: <20261218171638.2208460-1-markyacoub@google.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261218171638.2208460-1-markyacoub@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 18/12/2026 à 18:16, Mark Yacoub a écrit :
> unigraf_open_device() only assigns unigraf_stream_count when an .igtrc
> file is loaded, then checks it unconditionally to choose between
> unigraf_set_sst() and unigraf_set_mst_stream_count(). On hosts without
> an .igtrc file, this reads uninitialized stack memory and can pass
> garbage to unigraf_set_mst_stream_count() instead of defaulting to SST.
> 
> Initialize unigraf_stream_count to 0 so hosts without .igtrc default to
> SST, matching the missing-key fallback.
> 
> Fixes: 59c6c3d3d78a ("lib/igt_pipe_crc: Add unigraf crc calculation")
> Cc: Louis Chauvet <louis.chauvet@bootlin.com>
> Cc: Kory Maincent <kory.maincent@bootlin.com>
> Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Cc: Brett Brotherton <bbrotherton@google.com>
> Signed-off-by: Mark Yacoub <markyacoub@google.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   lib/vendor/unigraf/unigraf.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/lib/vendor/unigraf/unigraf.c b/lib/vendor/unigraf/unigraf.c
> index 30ee3c72b..cd88ee2d0 100644
> --- a/lib/vendor/unigraf/unigraf.c
> +++ b/lib/vendor/unigraf/unigraf.c
> @@ -373,7 +373,7 @@ bool unigraf_open_device(int drm_fd)
>   	int chosen_device = 0;
>   	int chosen_role;
>   	int chosen_input;
> -	int unigraf_stream_count;
> +	int unigraf_stream_count = 0;
>   
>   	assert(igt_can_fail());
>   

