Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691A2606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gfPbNQx3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25A8D10E6F0;
	Fri, 11 Dec 2026 19:19:35 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 927E710E1A0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:10:26 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d2c5f10ddso25275181cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016225; x=1797621025;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=brOdmcntSjXQDcG54xypEAsswdiKFpFeA29BomXQHJg=;
 b=gfPbNQx3ToZo3SpMGmEC78TfJ5Y/s7cIIWu71mzBgzrlQFI4aPrleGRcU16SlTvOwG
 aCl3YunuU0O1oW9He2iR299vMFm5k4iQvzeKOWWpjyVGJbSt8rr4tHWERODY1eMTCEn+
 UQCzA84tFJsBfJXJ6f5otwLQYNEtPmu/+z4L9bXoGbGlVe1jVMkukS4ySp9xEjzoWUWu
 drr1ggspmkyQ4H9N4xUM9NgcUOohLThVlIU03DY8oirRNUpAF4MvlnAvTdWRKIDA+9Z9
 FKhn4b4IzqUH+5jaHF4MhdO92+nN9NFUutLEfpmMzL6Mib5bWu/VZLV134BcA/Wljpi+
 FXTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016225; x=1797621025;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=brOdmcntSjXQDcG54xypEAsswdiKFpFeA29BomXQHJg=;
 b=G/6xRL++QA4yo8y2LIKF60oau3YFym9x+7T6CbrMjwA4JP39XhnyoOpP6BvqApvwS5
 CQjmnvA6PgmcL09IL/WmLiIotCNX7WM4/zpsdCk9AM9BcnK/3XVASYlHvxjN1Fuw4dsk
 tJ0EZKuX/UwDol6MYFi4VRLPnolvBdJPxhWPXyhnnxwRVRARDToGaO2CI48BCHniVSy1
 hdgEj+R4BB6R9wSlKHbWlXOj77yeWmXv6EV9wVzRBWBMvUYwsKTBjBoJdKvZsKqip6ur
 Uds8fHGLBq+57BJmR0O4V4KxhS9rD3aE2zjMBf30wEd5TNIuwHe84lrBmAaxZG+iih7N
 L7FA==
X-Gm-Message-State: APuU4Z+X4agUI6r4ZHYvrT3pGohUXPbuJ8V/v01ZrofXHqY22vQVWFDj
 2NyZcbTmslc+fMJRGVH5eKwVOFpg/MA72zHIYdJM8lRX874mPWEQrQnSyLXRbeJ8kYevNoAgN8s
 zOxKFCyhmg7iFXUlqdEIjew==
X-Received: from qtbkj9.prod.google.com ([2002:a05:622a:7789:b0:536:6856:f593])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:414:b0:55e:98bb:fd1e with SMTP id
 d75a77b69052e-55e98fa98d5mr60140851cf.8.1797016225374; 
 Fri, 11 Dec 2026 11:10:25 -0800 (PST)
Date: Fri, 11 Dec 2026 14:10:24 -0500
In-Reply-To: <20261210201827.1063793-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210201827.1063793-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191024.2476664-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 1/2] tests/kms_rotation_crc: Scope Intel-only
 requirements to Intel subtests
From: Mark Yacoub <markyacoub@google.com>
To: gildekel@google.com
Cc: igt-dev@lists.freedesktop.org, Mark Yacoub <markyacoub@google.com>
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

Thanks for the review, Gil. Sent v2 with both suggestions applied:

- Added the note in the commit message that non-Intel drivers
  advertising 90/270 rotation only for specific formats or modifiers
  (e.g. msm DPU inline rotation on UBWC NV12) will move from skip to
  fail on XRGB8888/linear.
- Hoisted the DRM_CAP_CURSOR_WIDTH/HEIGHT check and 64x64 skip in
  test_rotation_with_cursor_movement() above prepare_crtc() and FB
  creation so skipping does not leak ref_fb, hw_fb, or pipe_crc.
- Carried your Reviewed-by into v2.
