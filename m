Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E3B606A329
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oz51/e2O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED62710E81D;
	Mon, 14 Dec 2026 16:32:29 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49A3B10EC13
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 16:31:20 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-3869f03af6aso274808eec.1
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797265879; x=1797870679; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TxS+uc6Wzy67a9SJ6n1LhBy0Q/90sBlb6hvpQflxXtI=;
 b=oz51/e2OY/1C0FJ1fcffLMXl+WlKIehT5z2chf/+F+BpI/BlGCM7bA+x6mCJkO/PLz
 /TWCuaH5rUDJWTM9FIrXTadITMNXvIrYESuyXs7byNnkGg5thr6gSHmmHXDWvUzEufie
 0+RnA/+YgcpQd5kRUdxFK4kb5m4rPaHw8UxOLNec9jMg1lz7ULgBSEpiOmJUraDuaRXl
 il3IsGQOC6FhaQPfwaOsRlDtZ1h2zfk+8jBqKhtDCHjQUltT/5mpqFQpRDKp8wuC44Xv
 ngL9hFAhD7QX21bNOQMgUycYPw2JxkyUQHSyI7SNjBc83cbdqKyyMIMkEdFifeUP1KdK
 ezYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265879; x=1797870679;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TxS+uc6Wzy67a9SJ6n1LhBy0Q/90sBlb6hvpQflxXtI=;
 b=qCUn71z3rHPWIdSKP5dnaTP3LUd2m9QmD0Giq7PcSTVE7PyK4ZH3jfgNh0V5OHM5aq
 7hzwXAaZehsdfTuRPtg83S/L2XgYUDsd6Ayzti51JGwGRRElFfrykfYP9PGG5E5b5BBJ
 /sZY6PK0yAg4v8rz1HBc6FJ8lGkTZbCGgF3A0x0KaWtS25XB56xb4nKHqSDvHe9UxgUa
 1F20Y3YUQBjsXXksbdcKYZok+GiFPjAI320dp2h4LtdlTTED20pwYjzOBm7NQsNgaMrf
 KSwZZJR+TpioAwFILxgPCAug/aloKEoSYTYsYQghx3e2v5ozBDJS0gxENKjY0t2/Ute+
 XLtw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhUS2xH3pmIPREJQ7rJK4+YgziitIVGNaXt46I5/OzbhtxyDo54RZj4HlOHyO3A5yIW2VfIdot@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH90oz9VDfhiWKqPNXoSEM+bVPNhi5i1vwd30f/2CSa2BcJKyMe
 DqsCgM8Me2sOKnqijAlxbqTNJ1fKmb9+TQTi9V9sjcbelSlTFXGuE36O
X-Gm-Gg: AZFdTZepT2YXkzQPJ4YaWNNsVu0z9lM01TfGycWgCaOP25l+R9n7crK8X8zHyKsYXdZ
 8OSLsmK7N21tht0XkdloCeqsOGTtXR71zE02g5kiw7LG0tf1rq+h3HRjqLXnyZXuECtLbt0LiF4
 /YLxGldXX8cZn084JqAgD1Oa7mU+/vlMHldBVD+3MOlWrNyqyDUu4uqwy367ToHe2LDWQ17T0zH
 oqoD6ROFz2/qjN9obJDLV/mYJIsmS4p1O8n5Ik5FZopDip82fVQ/MN/8FTfhChug/vSVs5eW5XJ
 +GROy3UcBAB4mV79z8dAvUdXNlTxeJ5Nu1it6w5LogFmmw9rEpD4eXmsAd/SM9O4wAizEuBRBmF
 9cpwbWOsxx07Nycbu4vOOYrWTwTaRPnlDoIsoDOIC7rfIdsvM4ZvGjmvbofCIoh9e31e/vWGWS1
 DVy/odTfIgqPPKPrK0/Xa27dYiH1huL1U93Yoq3ef6KmCnudej4d2DxquM1UvJOnLiB7mkd2xIX
 GtaX9BWO/f1XyOLvpMuuQUbQ5lNdmP/Zc0bxowEOKvreCI5dqYKibp6EF8G8/9GxLSQ7pGzH8FJ
 gcp4fPvAvvLmWPybclt6ywVpniRa7veCSUyduwH9O99dwH9PO++CCBu6w5Fy77dMKkkXSFr/Fcq
 xiKKs5cBjRd/O29WWVMzI2wcpreQD5lAf
X-Received: by 2002:a05:693c:88d9:20b0:36a:2f6c:490e with SMTP id
 5a478bee46e88-38a37281bbbmr387137eec.6.1797265879116; 
 Mon, 14 Dec 2026 08:31:19 -0800 (PST)
Received: from [192.55.55.46] ([192.55.55.46])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7288d1csm27775824eec.1.2026.12.14.08.31.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 08:31:18 -0800 (PST)
Message-ID: <f6ef80e1-d3bf-4dea-a9be-e2f7f0204c3e@gmail.com>
Date: Mon, 14 Dec 2026 18:31:12 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t v2 0/2] lib/igt_kms: add wildcards to --connector
To: Gil Dekel <gildekel@google.com>, igt-dev@lists.freedesktop.org
Cc: Karthik B S <karthik.b.s@intel.com>, Jani Nikula <jani.nikula@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Mark Yacoub <markyacoub@google.com>
References: <20261211192406.4039797-1-gildekel@google.com>
Content-Language: en-US
From: =?UTF-8?Q?Juha-Pekka_Heikkil=C3=A4?= <juhapekka.heikkila@gmail.com>
In-Reply-To: <20261211192406.4039797-1-gildekel@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

On 11/12/2026 21.24, Gil Dekel wrote:
> Commit b9d117a86a59 ("lib/igt_kms: add --connector option to filter
> outputs by name") [1] added --connector and IGT_CONNECTOR using a
> single strstr() match. Because of substring matching, "DP" and "DP-1"
> also match "eDP-1" (and "DP-10"), and there is no way to select
> multiple connectors or exclude one.
> 
> This 2-patch series reuses IGT's existing in-tree RFC 3977 uwildmat()
> matcher (the same syntax used by --run-subtest and --dynamic-subtest)
> without adding any new exported symbols:
> 
>    1. Move igt_output_matches_connector_filter() out of line into
>       lib/igt_kms.c and evaluate strstr() || uwildmat() so plain
>       strings keep matching as substrings while wildcard, list, and
>       negation patterns ("DP-*", "DP-1,HDMI-A-1", "*,!eDP-*") match
>       full connector names. Also log an informational note when a filter
>       matches no outputs.
>    2. Add host unit tests in lib/tests/igt_connector_filter.c wired into
>       meson test.
> 
> Changes since v1 [2]:
>    - Keep lib/igt_kms.h's include block intact so standalone callers of
>      for_each_crtc_with_valid_output() / for_each_plane_on_crtc() still
>      get igt_can_fail() from igt_core.h.
>    - Add a brief note in lib/igt_core.c advising exact kernel case for
>      connector names.
>    - Log igt_info() in igt_display_require() when an active filter
>      matches no outputs, and include the filter in
>      igt_display_require_output()'s skip message.
>    - Carry Reviewed-by: Mark Yacoub on both patches.
> 
> One open question for Juha-Pekka: keeping strstr() preserves existing
> plain-string filters ("HDMI", "DP", empty string), at the cost of bare
> "DP-1" still matching "eDP-1" and "DP-10" (exact single-connector
> selection uses "DP-[1]" or "DP-1,"). If you prefer pure uwildmat()
> (making bare strings exact and requiring "HDMI*" for prefixes, with an
> empty-string guard), I am happy to switch to that in v3.

I've been away from keyboard all month hence slow with replying; I'll be 
more online next year again.. changing the behavior for this cli 
parameter should be all ok; I just made this for myself to be able to 
direct the output as I needed when I run tests manually. I don't know if 
anyone else so far has used this option so the filter was left being 
super simple.

/Juha-Pekka


> 
> [1] https://lore.kernel.org/igt-dev/20260603152140.3501317-1-juhapekka.heikkila@gmail.com/
> [2] https://lore.kernel.org/igt-dev/20261210024442.412555-1-gildekel@google.com/
> 
> Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
> Cc: Karthik B S <karthik.b.s@intel.com>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Mark Yacoub <markyacoub@google.com>
> Assisted-by: Gemini, Claude
> 
> Gil Dekel (2):
>    lib/igt_kms: add wildcards to --connector
>    lib/tests: add connector filter unit tests
> 
>   lib/igt_core.c                   |  11 ++-
>   lib/igt_core.h                   |   7 +-
>   lib/igt_kms.c                    |  47 ++++++++++
>   lib/igt_kms.h                    |  21 +----
>   lib/tests/igt_connector_filter.c | 146 +++++++++++++++++++++++++++++++
>   lib/tests/meson.build            |   1 +
>   6 files changed, 209 insertions(+), 24 deletions(-)
>   create mode 100644 lib/tests/igt_connector_filter.c
> 

