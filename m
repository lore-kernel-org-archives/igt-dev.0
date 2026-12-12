Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41596606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D1qhQVbv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5EFC10EA78;
	Sat, 12 Dec 2026 00:13:50 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD66310E96B
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:10:51 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f2005ce21so226125085a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034251; x=1797639051;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mueTESZk9rrfDiHl6+/NlMT6eJ2/GzcScNUkz7EBG9A=;
 b=D1qhQVbvnFgJZe1UfyY1k7KoXFDX7K3dQAg+9qnodGPKr/KrLzra5OSAkgt4oAxmYB
 sREclfyyUM+HObJEf7Czj8OuB7k7aJ9orWALhJWV5Wxu7g52a+7meQWcMfPrqixfYW1F
 xUvB+CSAQy9Cx65KI5sv70a5rDpYI2idzm6mgVFOoJmbDh+DMACP9gcmZY6YwneD3K8i
 +V1psIA9unVRoLkg0txhB89alPKe5JjKM1sGYgUml9hG4PGFHlHsVFhqmbhiEGt7Qq5r
 vvh3+HHam4OiWChzHYskOUxzFcCstOlaqY/wjn7iM5PYEX3gpUsIEiqvnP521q+b3XMM
 dUng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034251; x=1797639051;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mueTESZk9rrfDiHl6+/NlMT6eJ2/GzcScNUkz7EBG9A=;
 b=etu7aJ1N/xKia8RYT6J6EYq0lY2P3PKKeuxh99fb25nLgGYPErICtAZUOoNDDZaqa8
 EnUg1LWNopwTl9eE1j5ZRs+WOoDYpHIkwCRC/OtXhbouH2t3uRflld1PlsAUad63uj9+
 SQL716X12Uc0YSABdJIreESQFEMR9dSPuH2ox/ivZFNE322XOxKkoOBnrX8QUP3O31oJ
 Gn3ScalAnYlipCljWs7Q1IDb3apG9GIPwHxKpqPG6TL19679U7z5zCkvhNPk1VtHlGRz
 vbfdBgrsiL+cr7tTb1RVRoJqO252QRfOwwznYAYUQAhSYywEQTb53jUB5C1tqFTrMd4x
 ccOg==
X-Gm-Message-State: APuU4Z/8yz/m7ptxxRztt5HqDz36kiAcB6s24fS0dQHIY73gFgrcYIAR
 4y/Bm9rlbwRsnjaonRFP9BV4+eDMD3/f9GZ6bw5685JjeVITpxfRK/r3j0P9Q5DA0gnwNzXUgPN
 skx4ixML1i+XlPw==
X-Received: from qvaa5.prod.google.com ([2002:ad4:5c45:0:b0:921:dcf4:1836])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4488:b0:94a:9c0:c337 with SMTP id
 af79cd13be357-94ae6d6d158mr689258885a.46.1797034250432; 
 Fri, 11 Dec 2026 16:10:50 -0800 (PST)
Date: Fri, 11 Dec 2026 19:10:49 -0500
In-Reply-To: <20261211191227.2494278-5-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191227.2494278-1-markyacoub@google.com>
 <20261211191227.2494278-5-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212001049.1297547-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v3 4/4] tests/kms_multipipe_modeset: Fit
 simultaneous modes within bandwidth
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +	igt_assert_f(igt_fit_modes_in_bw(display),
> +		     "Unable to fit modes in bw\n");
> +	igt_require(intel_pipe_output_combo_valid(display));

If either of these exits early, the igt_output_override_mode(outputs[i],
NULL) reset at the bottom of run_test() is skipped, leaving stale mode
overrides and data->fb active for connected-outputs-crc-check. Calling
igt_display_reset() + removing data->fb at the top of run_test() (noted
on patch 3) will cover this too, since igt_display_reset() clears mode
overrides.

Otherwise the primary-FB sizing/attachment, assert, and combo_valid
ordering look good.

Assisted-by: Gemini, Claude
