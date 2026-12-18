Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66106606A685
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=o6N7bSUt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17D52113952;
	Fri, 18 Dec 2026 18:13:45 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D02E113949
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 18:11:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 082A21A1B37;
 Fri, 18 Dec 2026 18:11:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CAD216044E;
 Fri, 18 Dec 2026 18:11:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E0D6E103C1AF3; Fri, 18 Dec 2026 19:11:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797617482; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=GNosD4kmNZMLorLIllt6QPOA1pQakrt90vGcb+bgxeQ=;
 b=o6N7bSUtN00soQe1E0sLyS+4Aph/bsi6VJmQryjIFYTPJc8srj/4hN0+z3sl0472jJMTwi
 kGYSNn2xHDUNnr+lm1yRI8z0qavAvNm4vrAr32FqaVMoo67E6zsJyVKz1mRFk1qjJ39Uq/
 +oFCETG/+I9ZEAZxnK9BwJCRbkH6MSGgHh0hhK4pZ6yKxBESpzNqOxEsxCpeiGiy6+XDVW
 p21tnbZPBPM3Jtnfp32PMdvzlywPSk6LStNHp9FwI96Jq8hl4lt+HjW7Hbh8jKBo4pEE2V
 EodX4jZXeBi1Kpx2YkhJMFFUnDGZC/uqLNvNNejFrDtbjSvrDW2+zsgwPSPdPQ==
Message-ID: <a0b49d25-0fbe-4512-9e42-f8414cfecebd@bootlin.com>
Date: Fri, 18 Dec 2026 19:11:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t 2/2] tests/unigraf: Wait after HPD deassert in
 unigraf-connect-mst
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Kory Maincent <kory.maincent@bootlin.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
References: <20261218180826.3379252-1-markyacoub@google.com>
 <20261218180826.3379252-3-markyacoub@google.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261218180826.3379252-3-markyacoub@google.com>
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
> unigraf-connect-mst starts with HPD asserted, either from the reset on
> first open in unigraf_require_device() or left asserted by
> unigraf-connect-edid. It then calls unigraf_hpd_deassert() and
> immediately snapshots connected connectors into already_connected
> without waiting for the DUT to process the disconnect.
> 
> If the Unigraf connector is still reported as connected during that
> snapshot, it gets recorded in already_connected and excluded from the
> connector diff on subsequent reconnect iterations, causing the subtest
> to fail.
> 
> Sleep for igt_default_display_detect_timeout() after
> unigraf_hpd_deassert() before snapshotting already_connected, matching
> the wait already used in unigraf-connect-edid and inside the MST loop.
> Skip the redundant deassert and sleep on iteration i = 0 since HPD was
> just deasserted.
> 
> Fixes: c66d08db9177 ("tests/unigraf: Add basic unigraf tests")
> Cc: Louis Chauvet <louis.chauvet@bootlin.com>
> Cc: Kory Maincent <kory.maincent@bootlin.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Signed-off-by: Mark Yacoub <markyacoub@google.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   tests/unigraf/unigraf_connectivity.c | 11 ++++++++---
>   1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/tests/unigraf/unigraf_connectivity.c b/tests/unigraf/unigraf_connectivity.c
> index 85ec7864d..e247af6b0 100644
> --- a/tests/unigraf/unigraf_connectivity.c
> +++ b/tests/unigraf/unigraf_connectivity.c
> @@ -109,6 +109,8 @@ int igt_main()
>   		max_count = unigraf_get_mst_stream_max_count();
>   
>   		unigraf_hpd_deassert();
> +		/* Let the DUT see the disconnect before listing connected connectors */
> +		sleep(igt_default_display_detect_timeout());
>   
>   		already_connected_count = igt_get_connected_connectors(drm_fd, &already_connected);
>   
> @@ -116,9 +118,12 @@ int igt_main()
>   
>   		/* i = 0 is SST so we need to process max_count + 1 streams */
>   		for (int i = 0; i <= max_count; i++) {
> -			unigraf_hpd_deassert();
> -			/* Let the hardware detect the new state  */
> -			sleep(igt_default_display_detect_timeout());
> +			/* HPD is already deasserted for i = 0 */
> +			if (i) {
> +				unigraf_hpd_deassert();
> +				/* Let the hardware detect the new state  */
> +				sleep(igt_default_display_detect_timeout());
> +			}
>   
>   			unigraf_set_mst_stream_count(max(i, 1));
>   			if (!i)

