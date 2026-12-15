Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BBC606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TDTph9jS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B24CD10E715;
	Wed, 16 Dec 2026 08:01:47 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5206810E057
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 18:20:48 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-56020306a65so2761cf.1
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:20:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358847; cv=none;
 d=google.com; s=arc-20260327;
 b=YRZSs33vW2thm0ZJJ4onAqx6anmF9NSYrz/VIR0UFbBnh0GoLiZ89RczkMq/y9/3p1
 Pi0wQasHz4erB2mCASmH2jKuzklTgDzS0IbyIzH/77hGms6vA/Zl3Rxo4sH7raBSUDJ9
 09SVQsqx7F8B38FI9nbiVAxrHAFaC5Crbq3X8aeAsfqzQZIq8LKagDMF8ymwNlSGb8GW
 xDnFguxcyJWBYKmFYRyQNsHXoBIkyg+wZwD8bUkt2jOarZvutm2cjoFPm2YV8M12+MKk
 O7aRj9jwQFpHq+fpP8yh+NFlPNTvC/C0QZyLB4mLYHhdWbDv37pffhKT0pNMbOQIP0kf
 toBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=5rEg01XRKoubWaf3IjnKnyIloNXYFAE5LPsmeNfE5jM=;
 fh=heEEXeXjkYkikmMddn+AeRGwT19MrsIfRfo0lL+2dC8=;
 b=WNiS431KFHX+/6z21pRw5KxJURPyCeqvrfm0gx4NesBvjGW34Y29f8MlqVf82etAqF
 sPEJdZSqPumZDTI7ZgryoffHC7nb+TrQSKBbpMqAQ814La8I4hKeSVry3FCv2VlUBG+h
 pzBJXGGtgrpdtWfThpkdNIPabltLtsRg1cO9PL3gbsTvV7KTNQTNvYb00LtsWPIJ+Bs/
 YkiUjArGs3pZkIhYBTCseVZ5xxDKEvc6vj7Twzy7IVUjCNqbChIU/usrLTEEUnERun6P
 VM+USBL7W7nes5q3KUgjkW+lDiQpVRgPbnAwVf8R8qh1/GqebU+L32CZwXIlfVdyZGVq
 MwKg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797358847; x=1797963647;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5rEg01XRKoubWaf3IjnKnyIloNXYFAE5LPsmeNfE5jM=;
 b=TDTph9jS9DdcxQGRg4PJvuBBDwTIxTSicotgkSfZ73r7xx2rzOTyuGBXW71DzBmYMZ
 ggJ0GTJ6bDjt+SWnOVZ9ckjMJoRQQo/6eOsmYD35g9iYFvoBo4hpGlKf0tpUvO1t1h33
 7YLsX7fcqGesubshV2ELn1/BSWAKElRQtIr1QYx4k3cd6+mlnhNmE9kf57e6MPPAF6E4
 JAKe0Y7vQPyV/6v4xTq/5di2jsTzYt2ZMT1fkNdcllTmjj4vEmCItcojF9S/fFFumG2e
 p1keMs4uSyVRs6pLDvTd501bvNaZYeauStkB8Wr5bXG1/eQb+6Keg3fM+CP6i8/3euUb
 mqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358847; x=1797963647;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5rEg01XRKoubWaf3IjnKnyIloNXYFAE5LPsmeNfE5jM=;
 b=Q4nclXKihmhNbdFZP2wIf+6j8SoPNQksNl7UYl/p7VLWVvZpD5cozMWv34vWFJB744
 OdvjpPRn81W2dYEYwEsVy1v/4f/t2n7D3d8557Htr5AwEWXkJ6HUySti/a4R+YcBo7vb
 ynwrRcMktBOG/2H+OA2N3GiKuMpUPNtBfV8SMtturOmM2wArgnWNwonzgvluWu8oQlQk
 gbwAaG6OH3PfJ/SAkgvlX8UJesXYPs+6e/8Iuenw1Ua+K/tKV6d/7epJZWe22s6GrRr8
 yOiQAkQATfu7vrPyvOSM5Dawb48G5onMj+EYGyanVMjVdzxxdvEZIVNhOLX185Qki3/C
 hnKQ==
X-Gm-Message-State: AB4q+uF+8bdDZGZj/ZTNhKK56d9fLeTrJkd6BGfFKr6qcbajlBKERmiD
 28QpiwRaoQZMm1dL1C7mDf8EKklCJCN5hO9+5jkZDOnw4p++Rp0rolP5reRNLIHVpHUsQBWwuyY
 89V/g7FvzGPNT3ETFdEwr6pITFSKUV2mMHfs6Ob8hc6mawiuXM3BL5s7f
X-Gm-Gg: AZFdTZfWt8busHhQehEg2dZlt+9ABug+J6g3ZeO8OF9ag+KqAvNGTwNMkK0AQ1DFahm
 XrN3Xp30pT3AsxLHfLe7iuJIJxu1T8reo1AXPi5OvMUHLZ4h+7Om94rkF3YRj5Hi1k4aiUiOC06
 6CAbyVmpSVDlbwdNTNHUHPeQ9o4zS5ZILbRDNzxRxRp5fkH3xqIGG1fzkt+/MtwkUYAg1mS+2AH
 vDtmAr48Cu8TjmWP2sB74SMut0m3dbXM5PEeQ8puAg9/locjngoph3IUH1lGdQp0SXvSmtRjs/s
 b12LLq2SxJQ8YXu78KgTA2fRv2Ot/4L7JWfwafEJCBrvxh/i2Y3GnJoUYxmhT7dtDGhuJCGJfjJ
 JphWsDhoDYT32n1fNL/l62wS3ECQDWIkxkmlgk+3i4Aq/s0ixutmYoBoFjqidqpw7qtnVZ4ITu9
 IpbbD4NHUxoNoEI0/+eQapgaSpUAZlzrI1I92R/zagR1St
X-Received: by 2002:a05:622a:5815:b0:560:3cdd:d10c with SMTP id
 d75a77b69052e-5603d677c84mr1430681cf.13.1797358846657; Tue, 15 Dec 2026
 10:20:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Tue, 15 Dec 2026 11:20:19 -0700
X-Gm-Features: Aa3M54q_BT8yJmemTYM7pKBHjldxJ6Xd_H2LZzG8gHT3HC3v2tUxdJvsyX7qwSI
Message-ID: <CAF60PtzZd08drxahgn1GNQKU-X6axLnNWFg5wvQ+Jek1Az3JbQ@mail.gmail.com>
Subject: Re: [PATCH i-g-t v4 4/4] tests/kms_multipipe_modeset: Fit
 simultaneous modes within bandwidth
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Gil Dekel <gildekel@google.com>, 
 karthik.b.s@intel.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:00:43 +0000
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +     for (i = 0; i < n_pairs; i++) {
> +             plane = igt_crtc_get_plane_type(crtcs[i],
> +                                             DRM_PLANE_TYPE_PRIMARY);
> +
> +             igt_output_set_crtc(outputs[i], crtcs[i]);
>               mode = igt_output_get_mode(outputs[i]);
>               igt_assert(mode);
>
> -             width = max(width, mode->hdisplay);
> -             height = max(height, mode->vdisplay);
> +             igt_plane_set_fb(plane, &data->fb);
> +             igt_fb_set_size(&data->fb, plane,
> +                             mode->hdisplay, mode->vdisplay);
> +             igt_plane_set_size(plane, mode->hdisplay, mode->vdisplay);
>       }

IIUC igt_override_all_active_output_modes_to_fit_bw() sorts connector
modes by pixel clock descending and only calls
igt_output_override_mode(), without updating plane SRC_W/H or CRTC_W/H.
If a connector has a default mode smaller than another mode in its list
(eg 1920x1080@60 preferred and 3840x2160@30 at a higher clock), the
primary plane stays sized to 1920x1080 while igt_fit_modes_in_bw()
tests 3840x2160.

On drivers where the primary plane can't be windowed (can_position ==
false, eg pre-SKL i915), TEST_ONLY fails with -EINVAL ("Plane must
cover entire CRTC"). On drivers that do allow windowing, TEST_ONLY only
checks bandwidth/DDB for the smaller default rect instead of the full
mode committed later, so TEST_ONLY can pass and the real commit still
fails.

Suggest dropping igt_fb_set_size() and igt_plane_set_size() here.
igt_plane_set_fb() already defaults to full data->fb 1:1 dimensions,
which covers every candidate mode and gets clipped 1:1 by DRM to each
tested mode's active area.

> +     igt_assert_f(igt_fit_modes_in_bw(display),
> +                  "Unable to fit modes in bw\n");
> +     igt_require(intel_pipe_output_combo_valid(display));

igt_assign_crtcs_for_outputs() packs outputs onto consecutive pipes
(Pipe A, Pipe B, ...). If an output only supports modes needing
bigjoiner (or force_joiner is on) and the adjacent pipe is taken by
another output, i915/xe returns -EINVAL on every TEST_ONLY commit.
igt_fit_modes_in_bw() then returns false and hits igt_assert_f() before
igt_require(intel_pipe_output_combo_valid(display)) ever runs.

Suggest capturing the result and checking combo validity before
asserting:

        fitted = igt_fit_modes_in_bw(display);
        igt_require(intel_pipe_output_combo_valid(display));
        igt_assert_f(fitted, "Unable to fit modes in bw\n");

Lower non-joiner modes still get picked if available. If even the
lowest-clock modes left overridden after exhausting -EINVAL/-ENOSPC
still need a conflicting joiner pipe, this skips cleanly while real
failures on valid non-joiner combos still hit the assert.

nit: Note that __override_all_active_output_modes_to_fit_bw() in
lib/igt_kms.c does a full Cartesian search over connector modes
(O(M^N)), which can get slow on 4+ display setups if nothing fits and
every attempt returns -EINVAL/-ENOSPC. Pre-existing in lib/igt_kms.c so
not blocking this patch, just worth keeping in mind for 4-pipe rigs.

Thanks,
Brett
