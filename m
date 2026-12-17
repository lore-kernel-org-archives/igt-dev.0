Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA234606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 21:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f8bYjuTA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 712641133DD;
	Thu, 17 Dec 2026 21:24:54 +0000 (UTC)
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com
 [209.85.160.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9AE010F0B8
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:22:41 +0000 (UTC)
Received: by mail-qt1-f169.google.com with SMTP id
 d75a77b69052e-55df91cf1e0so120121cf.0
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 13:22:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797542561; cv=none;
 d=google.com; s=arc-20260327;
 b=FpBk7rW9AwJuJcBSQGCIl6K6kjz5A92BQZBSDvbNcazQTBLoT7JP7zDyBN9UnKrV6T
 HxK3LUPeDMm7LMoJKBRH15MXIHz1yfDKheLObACysBgUAyFBnGOOHD/RdzErApr9oX7G
 sSyFXgroeq2bRVe6B+LMjyFG61/1zTHi6qWzCPGBn1XRARyyLS2u/Ml1TzrQ2YEmw1Dj
 dPNCEkiluGcps5nighQXQ5vKEIoEUT7fG+oPJjtZApqPNnp8hFGxC1ZVPsgUjwcX5xzY
 Iol3NvlgigXEnlyPEDndBqo87rhUNVLck3P7WTsNNdjuf2dwFit8ZH3d1oUQM8cvuJvJ
 B1rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=qOdGJVIKhLAf3kAl27PdgkUPmrPQlNB+KSK3V1aEQ+Y=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=D7HtK+j6Iz5KZktWpiJJoAhIlDkWgUS1f0gEZKwjO++8pGl6iiVoOxCCsWAMcVSFEG
 8U2TXbVsV35f52okKvEq/nXEFybn5wmjfCK868yUfsj4y/PmKrlGnr4H89vYeeuQhE2j
 zcoVXWNntvhbxoKIVRGk7PtgBsJKLRkogUPbj1SR/QJcMgh7Vk4Msgcc8rR5f1vgAQh8
 UTPwYSinW6fJw/8tLysMbD/GLQPJaqDCVWHsGMT0jSYcEa8Xs6BxJuV+zF89ufERkvc5
 7qWKbGI591sUUt6pEsw1734wQtAaHg9o0aUEIz3MBpYqvvT/MrWBI/fkP0vqTjSUvJ9j
 ldaQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797542561; x=1798147361;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qOdGJVIKhLAf3kAl27PdgkUPmrPQlNB+KSK3V1aEQ+Y=;
 b=f8bYjuTAjr1F1KLcK5fz/z6Pu2ZCxKOvGSChZm3KmCyL+MvjEwKqo95HkYvBHkr+ce
 fhWcT3D5IfVzPjMtbg+CavtwdJR9lW4gCX5OqAbMdebjjgpGCB1OAC6ljoh7lNmxJjDg
 fNtU/HNZryzQkOnLT0Cz2LYr/Clp0TMNwRDMwCqCOAqt3mElFznb1o3vcOEnClXYxAhx
 lJuN5lj2GkRYwrkaOU5oC/M+xSVeugO7RIKAC+9AaAUEBc6xTxK8VbN9QcME8ceQXoji
 Freus4tJryjmMU+O0dhILVWEWyHeCGJcPiK7NqARMAoQ/sVYN9TC96LpMoaf0ghIe2+I
 /qyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797542561; x=1798147361;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qOdGJVIKhLAf3kAl27PdgkUPmrPQlNB+KSK3V1aEQ+Y=;
 b=c7o7/0BN5/n5LGcBd9Cd81yNhivbXdV8mVH5RJJC+kgBu7gYRIbSnZjGoFNN2CqaMU
 S/bOkiyrHug2jqmfz76EXHVCwPMDs9bMWsng4fXt0ggbRoJV+SX4mJpNY/V06bqBlkAa
 N1Iq5GUsoBPw/e/SZPgQ1MWhaUvK79VBDz/WdW0wldeFtP7ZM6qeVBzzq1OEoZ8tl55u
 k+i77/TzmJ1PnFoqmq7hstkBmprxk3yE8MIsFYdRhGyBQWIm7/dZgqtW2hHQnSvkGa3z
 eZd4NaH+Q4FpeVN/CUdePbSEfAe+1bE9EQoZh1l5MsxxXt7Qak37JMRChAdvDMyBis86
 DoRg==
X-Gm-Message-State: AB4q+uG/a2WlJLAEJ9pRVWTNqeqNvPlAmYKRxaGlB+EjoRPYdsdiw65Z
 L1v7P3Bn5tWoJ6NUFAfJ3JMviKhQbWPJc3eZqGuv4eWz4g4Cyh294pYSV1gumB3DSC6Q0xglo3I
 p0c5ZQb/6tHh15iQyN9BHNyxAMW+Tf27hYFUAbf7TR8ZMdIsygfsSmV2k
X-Gm-Gg: AZFdTZcAqoRIGOdoihWmdw7tp6NgopFNmfgbIheXgQnhODNMruOcB+A2PuTP1IFhOWB
 X6yOPjavck993pyAGzUJuERgprPr6kgMpspMEhg1cWL9gPEz7PVXJ0qg9ye7EYRYUdGYiBEwbKH
 zqqbmFGlJQ1Kv4sfqJMfrK4PU49NF7EvarxKzc59Vjer0tK+QHpbygfH3N4xL3ZQ9EsU9wl2ITx
 20+gI9ErH4AIBM45kjsGZd4e2vf+4EXzru1uN/J9P4DyL62tmrYFZqS5VTKB2F9frCcV6cw+cs7
 qHS4cRSlo7QQ4QXQqI33NakpSvl/aRJSFJMu9YStTa1AVPOm+SrNGj2NRbPKJ9jUVfiXN/xVGSV
 GBBGJOn6DWlODZyV/NTcm/toDY5IRUtbEY72MnCcvx79qTCGTZ6Rx2bMIFsLbpR76qQhb0AjB2S
 Jwt4/3/6z3fR868ZNpUISkK/4h4iNOuBbeY90hEPm2dg==
X-Received: by 2002:a05:622a:6849:20b0:560:2907:1a80 with SMTP id
 d75a77b69052e-5605ab85cc7mr3453331cf.8.1797542560260; Thu, 17 Dec 2026
 13:22:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 13:22:39 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 12:13:14 -0800
In-Reply-To: <20261217175110.2726334-3-markyacoub@google.com>
References: <20261217175110.2726334-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 13:22:39 -0800
X-Gm-Features: Aa3M54opsGqocKmYl6UqCszYTtyHGfYoA8N9IIL-Ll4avZuIayJ5u19EvxJ6Mjw
Message-ID: <CAF60Ptzadqk_rAcHqMjcAdFqomRc3F8nVtqNVuaTrXMgMiLnrQ@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/4] lib/igt_fb: Add ARM AFBC and Qualcomm modifier
 names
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

On Thu, Dec 17, 2026 at 9:50 AM Mark Yacoub <markyacoub@google.com> wrote:
>
> +	default:
> +		if (fourcc_mod_is_vendor(modifier, ARM) &&
> +		    ((modifier >> 52) & 0xf) == DRM_FORMAT_MOD_ARM_TYPE_AFBC)
> +			return "arm-afbc";
>  		return "unknown";

nit: Unlike the QCOM cases, all DRM_FORMAT_MOD_ARM_AFBC(...) flag
combinations collapse to "arm-afbc". That is fine for IGT_MODIFIER_FMT
logs (which also print the hex value) and harmless in kms_flip_tiling
while AFBC is unsupported by lib/igt_fb, though if AFBC drawing
support is added later, dynamic subtest names on planes exposing
multiple AFBC variants would collide unless distinguished.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
