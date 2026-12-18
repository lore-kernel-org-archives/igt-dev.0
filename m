Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288CD606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nG0cwMUY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE36A10F099;
	Fri, 18 Dec 2026 20:31:14 +0000 (UTC)
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com
 [209.85.160.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D836113AAC
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 20:28:00 +0000 (UTC)
Received: by mail-qt1-f169.google.com with SMTP id
 d75a77b69052e-54492d8a988so90591cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 12:28:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625679; cv=none;
 d=google.com; s=arc-20260327;
 b=AoeWoFcjW2UrvZiOKToh9Hc9M/YXd8hSsjIgmIJUHJKZO+/15EK+mDBvRBVZRrmXUm
 FD1wizRz0ulc8cBOJyfJ5TZz7AP0hRjxqIsc+pnTVy5/jC4KMVMw+As0q1b+jkTetE8g
 9BBbZLGLojUU/bFXG4HnGOCpRJIjwWptfh20UN/Z6xDPnTz1ZB0wJf+zkIvlTchzrXN8
 +Li6QbcGNlVitCTyJ7ARRT7yTN0xx89Di8rLIYVT1VyDm5gWqzFw4PsFz+MjALzsoCnm
 wKXiomPsJGfFw2JNltgBKsh9SQ/OjIu5tWf5hk3UmUJ1b65cmzv8nlWGxL8ckBjXXGE0
 Gn0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=/1zoXTjLt7eeA7LHLDCYISm1WnOOdcvohmTcvrJ7I4A=;
 fh=GNCI3gWh3yfihkj8waiwxCveLLihDtJCDvTBKkEVqfg=;
 b=aMm72O49VWX/1auo1lSWxNcn7rJyR9DyGQE5b7hNuaaazsDpX0xYghp8h5yCiyyvyG
 FMQ0NmjH5h1p8JRdWbKsWcX/xPL8QaMy4MyseOl87O0aMvuAzfe1UOyZiFuqkPPTp/rn
 n/46GQGumh+0YCzWullD8EtxX9CwxdyyDZD+Je4Q8Gk5vHFwfCTVOAp6yTeBM3sAJnVA
 ocJDw/TjWD37iepSEM0wkOC4nf2ht5PdnNx4d12HT1TDR/BGilXC0p+bJa8Vyjd1Io0O
 enyRvQrkvpHEMpEiJGjFjU7+DtafO4k4WseMZumsSsMrVgIb49gzZJezqB2dAESqxBRd
 U9TQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797625679; x=1798230479;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/1zoXTjLt7eeA7LHLDCYISm1WnOOdcvohmTcvrJ7I4A=;
 b=nG0cwMUYgI8aW2uX2OCcCfWbITBYD4xUTMwvwcR+23wFwyuCqZ25mPLKRKKnq7kpr+
 SAATXikdH0Ce2TPgty5+CLf2QTDTcJvDIv3EvXYwpKc0Y/MsJ5+MmmZ7p22g2RNT1VKg
 AwX5jWDDefvyzxnN6s7zFx8LMpWkUAoMpvH+E5eiMtczVBlCGb3Mnqmu2DVNv0zDXzhk
 e0rLu/Ii9M1RqFnQ7c4E6IUMa30OK6yHKy1MzpZgW7cOIL6LEXHzI4dTQaEJhkQW/nPA
 seRmJ4srIQvoCTmuVr7nQkZvnhORIozv/SoJ5zTDSqWAJBSUvuZfLgb6FPOTTFbU0vSP
 pxMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625679; x=1798230479;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/1zoXTjLt7eeA7LHLDCYISm1WnOOdcvohmTcvrJ7I4A=;
 b=1Lyb53NFvgW1yj6ATe/v6BnPyxrpF/ONpFtP1kvICPoTOYRlm5hwFtEAmB+pRWB20B
 WSQR8mJoCihfxT5HQBW5bXCmCUSBueI9QqhVF72G8yvxcO+RHqSemnp1zBI2IJVfTSg3
 yPdaHEz/jx37qj1qZiUwnV2v2662q6pgeb1RR3DWJ1OcyVVXevQd/GykNkenvbSDh4Lj
 IwB/AxK8PGxKgYNGJU13v78idEteVoh/nR1B1H+FrIgpb7eeLU2OED8dfLWVCVZSDhMr
 hNNRsMxX47f9JgfeUtQrsd1/S0FNCOS6Xzg3vO/qebgWtvw1BljdS/27WjFAFpbOPwRb
 hSvw==
X-Gm-Message-State: AB4q+uExCMUF/CG6L3FE/snmLf5RKZVBmq5+Dp39Dcv+Iy2OEajJUYoN
 UnoNTk8G3B908lXU8EmZ6ShFYf3teVh8rUqpXISLZUwPMe9YDaQDRCAj2h5OL5Xs0bOVa2arem4
 eV/juLqqbe1aPfVR4aUknq46cedAsV3EmIlKoP0Ii
X-Gm-Gg: AZFdTZdC5id0R776DUijmDsTA+xV/x55ZwM6ti/MMvH5VPk5vcWUC7QnyRy9iQMembT
 ZZeUmXFijLaKTO3Pu2kH6GfmGQbPwoOiNh8Kw67e+w+SKWIT8t9+Jch2UklNKFRDcmXgshmNWsN
 6wjKgFEQiCpIp9AzB0tLml6KXHvJf+Pj3wbOepOUHLmA5EWxx9JYiIaMLJATwFA7WhPb9PL8CFm
 Mma0hYNdZxJcnZBbeGdDhwDIXHwrID3Vj+9pZCvrTFyvkqrTvBFgnmy+NQdVOrV1+XqT6Ex0lRd
 2edhu3Lz26qbovG1OhDK8TAgY02seBRnvZXZM6gK1zjOncPOUDVyx23a6gT/LbuqbWeMXoKMbWV
 rmMeKh//AZqWttCiL2GgI1c5c1JitqJT7SGCR+TWl9e0gyJqyqDFePG9EEtibtdwqOaRPh8f1/I
 XOQdM9Y5IszRVrdSnW7dFFUoUKYcCpzsKFdoVvklvQZg==
X-Received: by 2002:a05:622a:98e:b0:55b:ab4a:6fad with SMTP id
 d75a77b69052e-560671df19dmr2621551cf.9.1797625678399; Fri, 18 Dec 2026
 12:27:58 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 22:27:57 +0200
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 19:18:48 +0200
In-Reply-To: <20261218164323.1371258-5-markyacoub@google.com>
References: <20261218164323.1371258-5-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Fri, 18 Dec 2026 22:27:57 +0200
X-Gm-Features: Aa3M54qcj1SJelXD-h6BgbfRCWZJQh89ILMWjWaNwE1vi4wRCzxFlMtK-3TzNEE
Message-ID: <CAF60PtzJeLBU+=1cPL8qSd7G0cbbtsMFUiQdEkLFVT7JOemXGQ@mail.gmail.com>
Subject: Re: [PATCH i-g-t 4/5] tests/intel/kms_mst: Skip MST subsets that
 cannot be set up
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Kunal Joshi <kunal1.joshi@intel.com>, 
 Suraj Kandpal <suraj.kandpal@intel.com>, Jani Nikula <jani.nikula@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>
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

On Fri, Dec 18, 2026 at 8:43 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> +	for_each_output(display, output)
> +		igt_output_refresh(output);
> +	require_outputs_connected(active_outputs, num_active);
> ...
> +			igt_require_f(ran_any,
> +				      "No MST output subset could be set up\n");
> +			/* Don't pass on single streams alone when multi-stream had CRTCs. */
> +			igt_require_f(ran_multi || !multi_unfit,
> +				      "No multi-stream MST subset could be set up\n");

Verified igt_output_refresh() after igt_display_reset() clears
config.connector for destroyed dynamic connectors so
igt_atomic_commit() skips them while preserving reset values and
changed flags on surviving outputs. Separating SUBSET_NO_CRTC from
SUBSET_NO_FIT avoids skipping valid partial runs on fewer-CRTC SoCs
without letting single-stream passes mask broken multi-stream fitting.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
