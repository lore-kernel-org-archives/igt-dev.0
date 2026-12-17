Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F786606A329
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 21:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BoKP8Sr0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1589E10F0B6;
	Thu, 17 Dec 2026 21:25:56 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D7A010F0BB
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:22:43 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-560369c1dbbso72371cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 13:22:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797542562; cv=none;
 d=google.com; s=arc-20260327;
 b=RHiBj7N1Mh+DBG20dtpe8w53XR7ta9xO/PzoXsKFYtNVWMJKURUgxrQdQ25cyA9+vE
 DHD7Fcfl3wEz/y1fVMIjdeMcOJvB9Z4Bp0uU30PdAkb/S6IA++389CvIpXDJbx77i/Yx
 AzRm9DiW0tWhB32/DwZTvK9OJwbHGRV27sIPQAt3cY0P9bcD76f0mgupjSWf/Oq7+mrK
 spqtMUVxa7wnszNAJaYe70H6JGb+/5dKX1Imq7JP+05vW6pmnaWYMQDOE1lc7NQ0v70z
 u9QI0IF6f9TL6JDeKEohIB464+m6TeEl6US54W4Tnr6B4XU4mQYu1TcxdaHBdnBaMZ+P
 Bmhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=p4HgGq3C16DfAUAQWX8xtp2b+VbyhD+0HkNECYw75to=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=f61md11b2HNOoHceEW4opp9+sDadZ9CFCwjsoBPFGxxpJQX5hFywEOaG2xrfEsBL5z
 vd3x+ys/Qn+yLZ/kmOh2a6njfqbgTi2lM8wKuQK3H+7TDTw5O42QpI1k3TnNeo/KbRGd
 OXzFv0zzPOnOnjUR+O6RHKSobW0/f23pdPIlWA+N8v976eSZkNVAs7TfTbxOCFxOiQNC
 UCk4SVENlJF+mdgm+iBfQsj1tu9oIQzMawetmt8tnBTTZoqUw3z3DVTrjeRA+CeN8AO4
 Kiqo8uYF0bY74EU+EHWe4FXZKNrfmm4Ixso1SMZYkYNWBD8ohFm4UtlBDdq2X93Z5M07
 mmNg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797542562; x=1798147362;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=p4HgGq3C16DfAUAQWX8xtp2b+VbyhD+0HkNECYw75to=;
 b=BoKP8Sr0csHBbBWmRrSpTIKk/GjzGFi0jP4i92BlRJArJ76fxTinDMeop8/O92M5fP
 KtW9a+LhH765aPgbTh6v6FUTP2xuaBmhj7ZUrU3S4qNIaDH0H8rzL3u1Hg5seEkprcju
 iVdIP/UpEBcfN4tojZd8P1a+uRJqC5WmwveTVkVNOgt8u1K6f5zzo7+b6lPxJZ03gaF2
 0QY40bixKKIZAsBFkudMHWVFVq4B827GIImZk782lQIcthu3s84JQQ19qaz9tVBj8ACn
 gGXBQi1DpPXbqyxfFCiP7fzJYWpqALDNHt53DBMtvk+Ap8k4Jr9uuYZJrFk2Jvmtj6ks
 GMqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797542562; x=1798147362;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=p4HgGq3C16DfAUAQWX8xtp2b+VbyhD+0HkNECYw75to=;
 b=TJK/MfvWrTEYmpxJf0fn4nQ72i9j7V9cTSVnwejoVSPtyDuL5d1WDj/S7sBCEetAa6
 QY+6VIaDj5Onja6j6KAyjjMXiu0u6o+q3ATjZjdJSkSdfoucm7xZ6Ebq7Meq3DQVhyJF
 F0mmYT+Ux3ky0G+VoQo4jHzx7KG4mkaH+ubvJ20NvnDA1j2ld+TwnxTqhUjBj0aZqbix
 Ta4XwFwMhdlluiZcR1IjUzqzRe7JoqqKpwaJOJeRhL5f7a+gFczcSH9fvnIihVDoPn5I
 hk2KlTYVGW1wItjRl8P5eUOuQ0ydCSQrlCmA6YFgV2R6WyPqG4TcRMKjFC1YRNjs5sip
 fy2A==
X-Gm-Message-State: AB4q+uEsttt7Q1rFFAjwQfC6yK+bMmfV8IRxmXqFlbVgJWexKLeS6N8T
 wIQhjccbL3NvP0mt31gCIGnHUpY8BrgUwiF9SEKH5ZQ8gtJRnKdl+CXJe4GvD8avY32LQSPUllW
 +usbGoJNtVWgs5Hc3ONTzC88QOh4yxsAk2t2o66+Xhd2QMA0ec7XIoR64
X-Gm-Gg: AZFdTZfiaJRrb7TtviqTb3Hcb0/mjBbBgRzzrvv0AJwmouNV+PopPlH890ubqmBXm0k
 YgeR5FCgW88ESp+GZO5plroHdPsldcgcERRX33J9zyCLwIuBrTFHzCIY6wI5RC0cZLVQbX6X08Y
 kNXsFI/ARQvvIbVnLpyvqihiIhEpk9QY4vkZ6R/5RuXTqu1bnYM+vxYavdN6MA5hcit0J4K4Cr8
 GRM7ACQqsZQl6vCIQMOTnr5ryblJnpdEoHZD8yXEaKofQIfE/c+gO+Th6nhWBqPteMtEf9Y/Fwa
 6GCeLmUH7G6AwrJww3wO0N/1YZjYmUsFASDJdL71zpMmP+cVY23hueuSxXcZ5pkNrNDHMrozvWB
 8LpttejnbHfeTJRuBEFATnE7zcT+hBnG6M3zs07UsPjERjP2Tsupyref0DDh42gKCIBcF3jZ4FV
 cmoZ1wGvOH/mp+ecfzaJZK94oTz0hhovk9A+FSKlToFQ==
X-Received: by 2002:a05:622a:4813:b0:560:59a8:ea73 with SMTP id
 d75a77b69052e-5605aa5b9b4mr3888671cf.3.1797542561508; Thu, 17 Dec 2026
 13:22:41 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 13:22:41 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 12:13:15 -0800
In-Reply-To: <20261217175110.2726334-5-markyacoub@google.com>
References: <20261217175110.2726334-5-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 13:22:41 -0800
X-Gm-Features: Aa3M54qAuxk9csbpsVwonYtDWN66ANkvniltBeDyF_el74TPf9gei2ICbCJu6y0
Message-ID: <CAF60PtyRW6PduF5Ag50VBMn3ozU1qJNmL6j20xeeXHNJjJ0cHA@mail.gmail.com>
Subject: Re: [PATCH i-g-t 4/4] tests/kms_flip_tiling: Move to tests/ and allow
 non-Intel drivers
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
> +static const char *modifier_str(uint64_t modifier, char *buf, size_t len)
> +{
> +	const char *name = igt_fb_modifier_name(modifier);
> +
> +	if (strcmp(name, "unknown"))
> +		return name;
> +
> +	snprintf(buf, len, "0x%" PRIx64, modifier);
> +	return buf;
> +}

Verified data.gen was unused, intel_pipe_output_combo_valid() returns
early for non-Intel drivers, igt_display_require() keeps the primary
plane at index 0, and igt_subtest_with_dynamic skips cleanly if zero
modifiers pass filtering. The separate 19-byte hex buffers keep
unnamed modifier subtest names unique without changing existing Intel
names.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
