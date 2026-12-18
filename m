Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1657D606A334
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=iz52cIa1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC78911395C;
	Fri, 18 Dec 2026 18:14:47 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9DC5113962
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 18:11:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9A9BE4E41A25;
 Fri, 18 Dec 2026 18:11:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 69EDA6044E;
 Fri, 18 Dec 2026 18:11:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 69D6C103C11E9; Fri, 18 Dec 2026 19:11:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797617513; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=0nqudVY7Cc3CEdebl1jZ7o8SurMcJsPj5rPOV1UgDQc=;
 b=iz52cIa1fYTdnU0bYH/AUYd4bseVrK/acw6VV2zhH7MiAGzd75mCIhLKoyPrzk58MednWo
 jhl8/2hWIDDCaCbXCS9CPNV3ayvZUyEu5VOPmP+TnJ+WMwb403haB2hCCNw0Cstu9mO6DO
 MwHS3Tm8LmVVmK1oY+Sn33pKS4Bt26IWU52H8U15FzVWsnWz4TUKaGZufOYZe5rPQlyYPX
 ZcehhBbgaOhBiKA5mQK2DT+m3mE6X3MC9dyZ7tbHL+0cmd5+kGtiZEgleKvWvECqttdkxs
 eQlZF9LQPAURaXK9zibHY97JLz9ZJMLfmYIKZTYvGITlzvi/klMqXYUhzGKT7A==
Message-ID: <095c69a1-e1e7-4842-af4f-29c47bf130db@bootlin.com>
Date: Fri, 18 Dec 2026 19:11:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t 1/2] tests/unigraf: Reject short or truncated EDIDs
 in unigraf-connect-edid
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Kory Maincent <kory.maincent@bootlin.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
References: <20261218180826.3379252-1-markyacoub@google.com>
 <20261218180826.3379252-2-markyacoub@google.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261218180826.3379252-2-markyacoub@google.com>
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



Le 18/12/2026 à 19:08, Mark Yacoub a écrit :
> In unigraf-connect-edid, the EDID comparison uses
> min(edid_blob->length, unigraf_edid_len) as the byte count for memcmp().
> If either side is 0 bytes, memcmp() compares nothing and the test passes
> vacuously. A truncated EDID of 1 to 8 bytes would match any display on
> the shared VESA EDID header alone, and a multi-block EDID truncated to
> 128 bytes would skip comparing extension blocks.
> 
> Assert that unigraf_edid_len is at least EDID_BLOCK_SIZE (128 bytes)
> and at least edid_get_size(unigraf_edid) (from block 0's extension
> count), then require edid_blob->length >= edid_len and compare the full
> EDID across both sides.
> 
> Fixes: c66d08db9177 ("tests/unigraf: Add basic unigraf tests")
> Cc: Louis Chauvet <louis.chauvet@bootlin.com>
> Cc: Kory Maincent <kory.maincent@bootlin.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Signed-off-by: Mark Yacoub <markyacoub@google.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   tests/unigraf/unigraf_connectivity.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/tests/unigraf/unigraf_connectivity.c b/tests/unigraf/unigraf_connectivity.c
> index 8ae9a2593..85ec7864d 100644
> --- a/tests/unigraf/unigraf_connectivity.c
> +++ b/tests/unigraf/unigraf_connectivity.c
> @@ -14,6 +14,7 @@
>   #include "drmtest.h"
>   #include "igt_aux.h"
>   #include "igt_core.h"
> +#include "igt_edid.h"
>   #include "igt_kms.h"
>   #include "unigraf/unigraf.h"
>   
> @@ -48,6 +49,7 @@ int igt_main()
>   		igt_output_t *output;
>   		uint32_t unigraf_edid_len;
>   		void *unigraf_edid;
> +		size_t edid_len;
>   		bool found = false;
>   
>   		/*
> @@ -64,6 +66,12 @@ int igt_main()
>   		sleep(igt_default_display_detect_timeout());
>   
>   		unigraf_edid = unigraf_read_edid(0, &unigraf_edid_len);
> +		igt_assert_f(unigraf_edid_len >= EDID_BLOCK_SIZE,
> +			     "Unigraf returned a short EDID (%u bytes)\n", unigraf_edid_len);
> +		edid_len = edid_get_size(unigraf_edid);
> +		igt_assert_f(unigraf_edid_len >= edid_len,
> +			     "Unigraf returned a truncated EDID (%u of %zu bytes)\n",
> +			     unigraf_edid_len, edid_len);
>   
>   		for_each_connected_output(&display, output) {
>   			if (output->config.connector->connector_type !=
> @@ -77,8 +85,8 @@ int igt_main()
>   			if (!edid_blob)
>   				continue;
>   
> -			if (!memcmp(unigraf_edid, edid_blob->data,
> -				    min(edid_blob->length, unigraf_edid_len)))
> +			if (edid_blob->length >= edid_len &&
> +			    !memcmp(unigraf_edid, edid_blob->data, edid_len))
>   				found = true;
>   
>   			drmModeFreePropertyBlob(edid_blob);

