Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C69606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WODygs+1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1390510EAA7;
	Sat, 12 Dec 2026 00:17:48 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 841F610E889
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:10:56 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93909014c85so332861985a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034255; x=1797639055;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=IonyzUbdkjft++/ggwVsYesWOPVuC56DN6kaO5qpSZQ=;
 b=WODygs+1hXU/sjs40NVLifkqnHWJ0F7gWPOHASACt+8GoEXJIVvspJPd5cYotcaPZp
 dh7t6/h16A3vi84/+ORfapD+fw/PFNJHOd2HVwcYUJJQiUEXyWYlbzpldaX9YrQ6+eRm
 ZD0kJqyaY+PInFwrVCU/r+GtVXsBVcfg+/3d9Yms7281/Wv4MN5gHja0LGsh8sEIm2+K
 CYfHWLI5HqZegbXj/Q106Rit1puAWf1n7oZENEckNWsckyAhqSMXOpMsjydHISMUo4Ve
 QmfuLJ8CrcZHhVI0OPv3rBK4cDgtNDnPsGUlKvmMzcjIFZipIbRoxI3oURGZjuY7ckgH
 08Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034255; x=1797639055;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IonyzUbdkjft++/ggwVsYesWOPVuC56DN6kaO5qpSZQ=;
 b=wiS4JjE9bdFHIHXCFVBo3HijkrKtqibC4nlVpLnZuxkg8qJ++wx54/MEpdHWV4xY/s
 SiJZ3H+otUPnBRv27chsmLHmFlEyr1fNQ13Yg7y49V0gd6MiPSrch/p+a3VW1pkj+koB
 lsOzK9BzSsnZZriusYlGEBDmQJaLJ1OhHlWuIrdpCjm/Ogn1ER2S0prPaO3IIbzPrJR/
 kyhbRMEeflTGXZVisBIn/5y6vKNiTHG4x+KrYuz0Bc6fEb98nEpFbbAQ6ifyRqlgJlRc
 uCW8uwP+uU5dZhHsuIbLXzwSdApcW3BUzvAAsi4ifh66dCOi60CM/Aj4DQUV1PdNg2oh
 ti3A==
X-Gm-Message-State: APuU4Z949ut89L8sBrCpbEdG3aH8Ye2dhfSFjyDJyS15MYmhOZ+TjBfT
 5SOiERZHp+a+77jPE3MXFq52d3g2yEVTBmTSj/M4vTwGt6NVcoccBPOWtHQbuK/XJQ+VXjH26x6
 EIk3vr9Ri0oN7yw==
X-Received: from qknuk2.prod.google.com ([2002:a05:620a:6cc2:b0:945:f1d2:bb31])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4015:b0:947:3673:f902 with SMTP id
 af79cd13be357-94ae6e8de97mr683404485a.55.1797034255266; 
 Fri, 11 Dec 2026 16:10:55 -0800 (PST)
Date: Fri, 11 Dec 2026 19:10:54 -0500
In-Reply-To: <20261211190623.2436529-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211190623.2436529-1-markyacoub@google.com>
 <20261211190623.2436529-2-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212001054.1298385-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v2 1/2] tests/kms_plane_lowres: Guard
 intel_display_ver() behind is_intel_device()
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, juhapekka.heikkila@gmail.com, 
 karthik.b.s@intel.com, swati2.sharma@intel.com, 
 kamil.konieczny@linux.intel.com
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

One minor edge case to note: on non-Intel drivers with a YUV-only
overlay (e.g. meson), igt_crtc_count_plane_type(..., OVERLAY) > 0
passes while setup_plane() skips it for XRGB8888/ARGB8888, hitting
igt_assert(tested > 0). Turning that assert into igt_require_f(tested >
0, ...) (or checking format/mod support in the pre-check) would handle
that too, though fine as a follow-up if you prefer not to respin.

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
