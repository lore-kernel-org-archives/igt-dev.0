Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BD6606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TuEQp6Qs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 620F110ED7B;
	Tue, 15 Dec 2026 19:46:07 +0000 (UTC)
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66873112267
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:42:20 +0000 (UTC)
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-68095460c3cso1543617d50.2
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797363739; x=1797968539;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8uxKS/csBsDL48RhyzmM0rY+s+IO1EmCNBhB72yweWc=;
 b=TuEQp6QsQUd8XlCV25ubMWqNrhilfVhz60KWmuSsVN2oPKtGUSLZ0v8bk3olOdtomU
 f/e3Nb8UqpZfkvQX+okc3LUH0+oHwTi4DVZBL5trDWSw6yx0CQRasu5BoD6H007ScF6w
 a7eMqQmgguUjuIO6s6Oy+mRGX2HJvA+MGFRZGfp0n5nobyHWSSqThCDTGzdQNtSuDREm
 0pohZcYU2lniWI1tkPJDkEIhAC537A9T0rxRbj/UD9ND4aCaHdrGiUkMBkbyBb7y4ryb
 uzWN+OpZkx7CMZWC9F29I1QhZI13E/PbrxRHB3tfSkICwjHgPAGQ9FAljFx7/h4vBY6v
 WOyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363739; x=1797968539;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8uxKS/csBsDL48RhyzmM0rY+s+IO1EmCNBhB72yweWc=;
 b=fCGUIZhin34rPJO1VgYVrxBeDHv9qJrnVY0zJiY+CYRRjmDE7GbXAGTZALl7dOvTii
 D8gdbbVAG+o3dmWZrjIMrgqxTgehFJqHsqVFzcNDzaklPxdPqcU/D4Gh7A3JPtPBfaNC
 K8Ex1sugp4M/KXQVuYDfPYoBqx31wIarHoin0b6TLrK7IAjm/R5ATiC53IH+jEAwbXgX
 vovbjccwdoLqMqRjRYvcPgOn9bbxTyuLDsmpaApa6IFuvFBexYfTuct6h4GgjvC5wto9
 oA/8YDUZ48AftK9FLR+8gDKUwKjCI8Vv1V5ERFl+sENeC3tZlpCO2dAneJUA9drBn0q7
 VoVQ==
X-Gm-Message-State: AB4q+uHkqnIO+mBJ4ksmbYSkrXLILvmWcZyZT8Q+2dB/KoF4hAWyd7Lj
 GIKg8CKN59O5ZDJx4kY64ZZE7eQYqEMZFCbWW2vWTZoIwHxAyml5hY7Xb8EjMtKiNCb+8ymMiU4
 h1XPjQ5CfjrVL5pQaGA2m2Q==
X-Received: from yxiv17.prod.google.com ([2002:a53:b011:0:b0:679:1d65:95e])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:1348:b0:67d:bda2:a517 with SMTP id
 956f58d0204a3-680a4425cbcmr50739d50.90.1797363738860; 
 Tue, 15 Dec 2026 11:42:18 -0800 (PST)
Date: Tue, 15 Dec 2026 14:42:17 -0500
In-Reply-To: <CAF60PtzZd08drxahgn1GNQKU-X6axLnNWFg5wvQ+Jek1Az3JbQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <CAF60PtzZd08drxahgn1GNQKU-X6axLnNWFg5wvQ+Jek1Az3JbQ@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215194218.1037663-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v4 4/4] tests/kms_multipipe_modeset: Fit
 simultaneous modes within bandwidth
From: Mark Yacoub <markyacoub@google.com>
To: bbrotherton@google.com
Cc: igt-dev@lists.freedesktop.org, gildekel@google.com, karthik.b.s@intel.com, 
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brett,

Both catches make total sense. Updated in v5 patch 3/3:

- Dropped igt_fb_set_size() and igt_plane_set_size() before
  igt_fit_modes_in_bw(), leaving igt_plane_set_fb(plane, &data->fb) to
  cover all candidate modes 1:1 (matching kms_debugfs.c) while DRM clips
  each tested mode to its active area.
- Captured fitted = igt_fit_modes_in_bw(display) and moved
  igt_require(intel_pipe_output_combo_valid(display)) ahead of
  igt_assert_f(fitted, ...), so conflicting bigjoiner assignments skip
  cleanly instead of asserting.
- Noted the pre-existing O(M^N) search in
  __override_all_active_output_modes_to_fit_bw() in lib/igt_kms.c; I'll
  keep that in mind for 4-pipe rigs as a separate lib/igt_kms cleanup if
  needed.

Thanks,
Mark
