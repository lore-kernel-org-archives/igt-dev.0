Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84E0606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ie9/xyK8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E96410E96B;
	Sat, 12 Dec 2026 00:12:51 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0857010E889
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:10:50 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55e6eed6e76so39800581cf.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034249; x=1797639049;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BAEWLQtL9PV2njiYcZXkA3vLo6SubaWaBPPXLpV5sQM=;
 b=ie9/xyK8nn+RYb+OmPVMkc0KONzNPtIGuT+3E8/LZfg+m8vKbMvmv3RUedbpBrqphZ
 13pLNN6vHkCt1Nl2X5BpMCdw4/4+JZcTydxQpO8ujDmdjrJifb15FvISyb3YmXGzSoju
 ALUkxaxBMeeuXGr6rgD3+EgVF0v6qWaMWwjnQ9LZPZ6D8d0uL2MPl3ifr5XjGkb7rPpV
 aD3OK7iwmtZVHio5rCTXNdF/VB/HhpKL4pG+BX07KIZ8aoUXv02kFDFNIQpYyEk8J85X
 yeiYExn5O5y8kjZ9DxGIQ93NWc+7+bf1Z3VFPrQAwcVJqC/5HLMvyEfb08nIfUyAOiu7
 P86w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034249; x=1797639049;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BAEWLQtL9PV2njiYcZXkA3vLo6SubaWaBPPXLpV5sQM=;
 b=Y7HejlaIamzL2iu7f94vKuGnhbNY222dDmmJGUKTpB4v+2ggjr25C33THSDJNa6e74
 JzaiNNnRI0SerEzkIcBj0QUHmkd3f8jFr1+DSYenDFJsiEyI4imKTI0k9F0EzLPuAYdP
 Th6vw9o84PPYITEEd0A+OAPDdTENWVlmxS8luIxUsGFarsv5CA01OY01YP+SAiWDDVZ8
 LvAAkrZIxseRnlIvQYyaesdG3xSEEd1O6qm7+m3aW5deAkxoCgdzKYSOIuiQyFCnw9FU
 kLUQ2WXLQJFi01bCsmhptC6Qdm+WRn5hHNcxn+L6y2rdnDCSVSy/1r/Kns53nB9BkiZt
 2Whw==
X-Gm-Message-State: APuU4Z9x0ew6TZjNx0KNWjS4InVhwIPq0Q4FdtEWr6/+EXa/CdzCNron
 ToWlT0zynZBB94fZkGWY/4Sm57INew88JTJGzcIEoXUEkMcunMKlvlnFFxD/2LdAM257qE1K2XJ
 5R/Fdb7xJed8//Q==
X-Received: from qtxx2-n2.prod.google.com
 ([2002:a05:622a:aac2:20b0:536:7013:6443])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5d93:0:b0:55e:84b6:bb3 with SMTP id
 d75a77b69052e-55e99135b94mr70107171cf.73.1797034248853; 
 Fri, 11 Dec 2026 16:10:48 -0800 (PST)
Date: Fri, 11 Dec 2026 19:10:47 -0500
In-Reply-To: <20261211191227.2494278-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191227.2494278-1-markyacoub@google.com>
 <20261211191227.2494278-4-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212001047.1297154-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v3 3/4] tests/kms_multipipe_modeset: Use valid CRTC
 routing and add partial-pipe subtest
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

> - * Driver requirement: i915, xe

My fault for suggesting dropping this in v1: 52 of 55 tests/kms_*.c
(including multi-driver tests like kms_rotation_crc and kms_plane_lowres)
keep "Driver requirement: i915, xe" as Intel testplan metadata rather
than a runtime gate. Restoring it avoids testplan churn.

>  static void run_test(data_t *data, igt_output_t **outputs,
>  		     igt_crtc_t **crtcs, int n_pairs)
>  {
> ...
> +	for_each_connected_output(display, output)
>  		igt_output_set_crtc(output, NULL);

Now that there are two subtests sharing data->fb and data->pipe_crcs[],
if basic-max-pipe-crc-check fails or skips inside run_test() (e.g.
during CRC collection, or the fit/combo checks added in patch 4),
teardown is bypassed and connected-outputs-crc-check leaks data->fb and
pipe_crcs[] when overwriting them (and starts with stale overrides from
patch 4).

Resetting state at the top of run_test() via a small helper
(free_pipe_crcs(), igt_display_reset(), plus try_commit2 + igt_remove_fb
if data->fb.fb_id is set) keeps the second subtest isolated cleanly.

Nit: when n_pairs == num_crtcs, connected-outputs-crc-check reruns the
exact same config as basic-max-pipe-crc-check. Fine if you want it
runnable standalone, otherwise requiring n_pairs < num_crtcs avoids
duplicating the run.

Assisted-by: Gemini, Claude
