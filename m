Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BCA606A32F
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 18:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=PeW9grGV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B9781130F0;
	Fri,  4 Dec 2026 18:06:41 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D46510EC5E
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 18:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
 :From:Date:MIME-Version:From:Reply-To;
 bh=SRMZZ+DjM5kM9l8DnGxd2K2UBbcZI2gIjsJplZUPaKE=; t=1796407536; x=2111767536; 
 b=PeW9grGVYVA4vBAchttGyxwUuFGV3YiXSnxNDuiZRPRKeiLYwnVEGjJv9DdqbUjsZnzq8ClLQG5
 1+SJEm4hoQZPpz8mu+WnzcQJpWk4+snINWVUUephO6N9fNaAIoGtpY8ozBmuqW+gVVNaaVLhPSnDs
 j0UMLHTQVvXuL3O5vhC4kGJHUJyYM5huVMvKcvqvjiUbRYoMlcLPWGb3Y0G52yh1ou/ayUmyXSwH5
 4phehTYG6+jsyvkzrLTnpXx6Xk0IjqdbElO7J5ii+2QY+lOvYJWHZLOIT7rRSUqISQyq/AeTRNE+b
 hIgo3BIyzaKdHMdv/YAmnnBisAAPz5mgZznA==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
 by fanzine2.igalia.com with esmtps 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mwen@igalia.com>) id 1xZXf4-00000002BuV-0jZk;
 Fri, 04 Dec 2026 19:05:34 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
 by mail.igalia.com with esmtp (Exim) id 1xZXf3-000000093jO-3VlB;
 Fri, 04 Dec 2026 19:05:34 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
 by webmail.service.igalia.com with esmtp (Exim 4.98.2)
 (envelope-from <mwen@igalia.com>) id 1xZXf3-00000001CUW-1RSV;
 Fri, 04 Dec 2026 19:05:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 04 Dec 2026 17:05:33 -0100
From: Melissa Wen <mwen@igalia.com>
To: Gil Dekel <gildekel@google.com>
Cc: igt-dev@lists.freedesktop.org, Chaitanya Kumar Borah
 <chaitanya.kumar.borah@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, Mark Yacoub
 <markyacoub@google.com>
Subject: Re: [PATCH i-g-t v3 2/2] lib/igt_kms: Reset connector Colorspace
In-Reply-To: <20261201215037.3329830-3-gildekel@google.com>
References: <20261201215037.3329830-1-gildekel@google.com>
 <20261201215037.3329830-3-gildekel@google.com>
Message-ID: <be3c1b4aa16b7ed41c979427a4590cbb@igalia.com>
X-Sender: mwen@igalia.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Score: -48
X-Spam-Bar: ----
X-Rspamd-Score: -3.0
X-Rspamd-Action: no action
X-Rspamd-Bar: ---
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01-12-2026 20:50, Gil Dekel wrote:
> igt_display_reset() leaves the connector Colorspace property alone, so
> tests inherit whatever the previous KMS client set. After a compositor
> that drove an HDR eDP panel exits, the connector can stay at
> BT2020_RGB. The next test then sends BT.2020 colorimetry to the sink
> while it renders plain sRGB content.
> 
> Track Colorspace as IGT_CONNECTOR_COLORSPACE and set it back to
> "Default" in igt_output_reset(), next to HDR_OUTPUT_METADATA. Use
> igt_output_try_prop_enum() so a driver whose enum lacks "Default" can't
> abort the reset.
> 
> Cc: Melissa Wen <mwen@igalia.com>
> Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> Cc: Swati Sharma <swati2.sharma@intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Mark Yacoub <markyacoub@google.com>
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Gil Dekel <gildekel@google.com>
> ---
> 
> Notes:
>     v3: No code changes; rebased on master and added Kamil to Cc.
>     v2: No changes.
> 
>  lib/igt_kms.c | 6 ++++++
>  lib/igt_kms.h | 1 +
>  2 files changed, 7 insertions(+)
> 
> diff --git a/lib/igt_kms.c b/lib/igt_kms.c
> index b88c33d99..d554d42e9 100644
> --- a/lib/igt_kms.c
> +++ b/lib/igt_kms.c
> @@ -759,6 +759,7 @@ const char * const igt_connector_prop_names[IGT_NUM_CONNECTOR_PROPS] = {
>  	[IGT_CONNECTOR_WRITEBACK_FB_ID] = "WRITEBACK_FB_ID",
>  	[IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR] = "WRITEBACK_OUT_FENCE_PTR",
>  	[IGT_CONNECTOR_DITHERING_MODE] = "dithering mode",
> +	[IGT_CONNECTOR_COLORSPACE] = "Colorspace",
>  };
>  
>  const char * const igt_rotation_names[] = {
> @@ -2779,6 +2780,10 @@ static void igt_output_reset(igt_output_t *output)
>  	if (igt_output_has_prop(output, IGT_CONNECTOR_DITHERING_MODE))
>  		igt_output_set_prop_enum(output, IGT_CONNECTOR_DITHERING_MODE,
>  					 "off");
> +
> +	if (igt_output_has_prop(output, IGT_CONNECTOR_COLORSPACE))
> +		igt_output_try_prop_enum(output, IGT_CONNECTOR_COLORSPACE,
> +					 "Default");
>  }
>  
>  /**
> @@ -2794,6 +2799,7 @@ static void igt_output_reset(igt_output_t *output)
>   *   %IGT_CONNECTOR_CONTENT_PROTECTION (if applicable)
>   *   %IGT_CONNECTOR_HDR_OUTPUT_METADATA (if applicable)
>   * - %IGT_CONNECTOR_DITHERING_MODE (if applicable)
> + * - %IGT_CONNECTOR_COLORSPACE (if applicable)
>   * - igt_output_override_mode() to default.
>   *
>   * For pipes:
> diff --git a/lib/igt_kms.h b/lib/igt_kms.h
> index 29a4e96fc..eee56f21d 100644
> --- a/lib/igt_kms.h
> +++ b/lib/igt_kms.h
> @@ -203,6 +203,7 @@ enum igt_atomic_connector_properties {
>         IGT_CONNECTOR_WRITEBACK_FB_ID,
>         IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR,
>         IGT_CONNECTOR_DITHERING_MODE,
> +	IGT_CONNECTOR_COLORSPACE,

Nit: weird indentation.

Other from that,

Reviewed-by: Melissa Wen <mwen@igalia.com>

Thanks!

>         IGT_NUM_CONNECTOR_PROPS
>  };
