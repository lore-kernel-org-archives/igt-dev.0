Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006FE606A32F
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 13:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qk71oMc9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA9A210E797;
	Sat, 19 Dec 2026 13:56:02 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74E2910E774
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 13:52:47 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9308eafb465so806805985a.2
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 05:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797688366; x=1798293166;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SNgoUhX49TAT4POH6+0lun8dhCyYeoZin72Q1/x9AtI=;
 b=Qk71oMc9A2bX/IQFcw0RJktLk3Y+HWrYhY3G0lMgr1qRoTOm9t4mRlEPzA/R2zPgAS
 Q0iOKIcBnRklFBVG5qKGfQyMJ4vLnpE3nAUexDhtIHyw7nFk84sg7OvSTjJoBM6DepHP
 TJRABNikGDx6IMZqNBymNyN4NVLPIvqr9ICsKPjgQSlYo9sGmsSd4C3myoz2wtxPFJpq
 Ef0jGyOczXcMvKqWFyrnSeP9ycjruZtXRzq1EDTXONtfNkXb59yLLlXGNn1BUaXG/5Kn
 ESjqqRFz+PN3avqw8nzBHx0x7XxzdWAWJHQQaplDnQoKhoah2OQ7n/mTRhXRjW8ocajs
 uJjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797688366; x=1798293166;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SNgoUhX49TAT4POH6+0lun8dhCyYeoZin72Q1/x9AtI=;
 b=2aywuK8BoyKihVbnoe39S5omxMdPuML0AcXWouHi/c/RDlrMu4aYFPRIF8EwGv1fmZ
 cOBWKAQzCG/bhlfk4rCXrePZzw15Jq2UOVyh3nuX3BnOxufcvI4LuHvTc2WHNRhNk2LE
 ZMvvUeK9XosGVHwHLpw6dUTRRADqDPIU7dk6GD5HuxZbfXy7p2A35xpJmkLf/JX7bbU6
 KOjmQ2jTGK/y0xAR86/mztVBwEyt5cIyR/hN6hjT3/Y1Fj4ofkR36bI84yDI8tFKEur8
 jwWaOFmWMXLV7+d7J+cVPtFv4a1EmK410jOt1JhlGNtixRej7ngIJQwu/5ipqlovqnvM
 EAwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFBvZFmV66BtXPhQgUudQBFPimwCMeJG8KZFE0CSphqEUm0VW2U3G3Mwff/RoQ2LAr8VPv5kHwp@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHgAbJk/vFEKd4vlqL+3O0hvyWLtRUusBjwXeFvi4j+vlYeyrOo
 OeFbgxA0x5tXg0Vvq+BX0zCRM89Pc29Q8Xf7MHlXWmgl/KUq+8ZtGEbpDAjR9/LWNbUbu5xTte1
 GwZYGLbSst7wwU4iBFssWbA==
X-Received: from qkbbp8.prod.google.com ([2002:a05:620a:4588:b0:94d:a7f3:c56c])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:aa02:b0:949:710e:2ccc with SMTP id
 af79cd13be357-9520c32452emr151345885a.77.1797688366263; 
 Sat, 19 Dec 2026 05:52:46 -0800 (PST)
Date: Sat, 19 Dec 2026 08:52:44 -0500
In-Reply-To: <20260731-b4-unigraf-hdcp-v1-2-495df88ebbbd@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20260731-b4-unigraf-hdcp-v1-0-495df88ebbbd@google.com>
 <20260731-b4-unigraf-hdcp-v1-2-495df88ebbbd@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219135244.1625351-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 2/4] lib/unigraf: Add HDCP management
From: Mark Yacoub <markyacoub@google.com>
To: louis.chauvet@bootlin.com, igt-dev@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>, thomas.petazzoni@bootlin.com, 
 fomys <fomys@google.com>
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Jul 31, 2026 at 08:21:55PM +0200, Louis Chauvet wrote:
> @@ -549,9 +549,10 @@ void unigraf_reset(void)
>  	unigraf_set_mst_stream_count(1);
>  	unigraf_set_sst();
>  	unigraf_load_default_edid();
> -	unigraf_hpd_assert();
>  	unigraf_set_max_lane_count(4);
>  	unigraf_set_max_link_rate(UNIGRAF_RATE_8_10_GHZ);
> +	unigraf_enable_hdcp();
> +	unigraf_hpd_assert();
>  }

Aside from the `From:` / `Signed-off-by:` mismatch you already caught,
enabling HDCP inside `unigraf_reset()` looks risky for other Unigraf users.

`unigraf_reset()` runs during `unigraf_open_device()` (via
`igt_display_require()`) and in `unigraf_lt`, so every Unigraf test would now
load HDCP production keys by default. As your doc comment notes below, loading
production keys disables recording features on the UCD (and on UCD-500 masks
captured frames to solid blue), which breaks capture and potentially Unigraf
CRC reads for non-HDCP tests.

Could we keep `unigraf_reset()` with HDCP disabled (or call
`unigraf_disable_hdcp()` there) and opt into HDCP only in
`kms_content_protection`?

> +void unigraf_enable_hdcp(void)
> +{
> +	unigraf_write_u32(TSI_HDCP_2X_COMMAND_W, H2_SINK_LOAD_PROD_KEYS);
> +	unigraf_write_u32(TSI_HDCP_2X_COMMAND_W, H2_SINK_SET_CAPABLE);
> +}
> +
> +/**
> + * unigraf_disable_hdcp - Disable HDCP support
> + */
> +void unigraf_disable_hdcp(void)
> +{
> +	unigraf_write_u32(TSI_HDCP_2X_COMMAND_W, H2_SINK_CLEAR_CAPABLE);
> +}

In `unigraf_disable_hdcp()`, could you also send `H2_SINK_UNLOAD_KEYS`
(already defined in `TSI_types.h`) after `H2_SINK_CLEAR_CAPABLE`? Otherwise
disabling HDCP leaves production keys loaded and recording stays disabled.
