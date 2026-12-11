Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5318F606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=orbu0BI2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0685F10EE52;
	Fri, 11 Dec 2026 18:11:30 +0000 (UTC)
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com
 [209.85.160.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4805610EE54
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 18:09:23 +0000 (UTC)
Received: by mail-qt1-f177.google.com with SMTP id
 d75a77b69052e-55c38cdd5b7so13801631cf.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 10:09:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012562; cv=none;
 d=google.com; s=arc-20260327;
 b=DrJO11BzDTqi1YcUcDFMKShXrhLwmii0bXvaDdo+9rGuTH6r2+doPiYmeIxaqIByTG
 djFB8yS0gA20tDpEzUCiUPTHbdOZc2BRFvGz40mcOFNwTrOPlSKKVDlS/7WVVrpf6qTJ
 C++rM+fIVPle8sDiu/mXozBU/EeY+CwPVhHm9DUxHtKavLZEyzdeaGeY8T9a+nES/ZiL
 wbV3fALiW+vpGXOR0ariGZzPE+egL3kXZVzLp9CgGdPSJGiHZbr3wV40291Nv3KahdbN
 ZlybV3zGHJ4a+ir54lDvo0K917ar2LmodzoYg2GZUrgoFJRozA0TYHhiWjPXZDEl+n83
 8OmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=mCRiAfzJ1RtvXbOqCBeyRF46qHY9sj0GeSWyFUUDew0=;
 fh=Wiih/Y/g2tcESlunocEKDeSXf62VClccd67cNoTUoS4=;
 b=XE6pS43xiNNKY0HIWuXnDgMvnSn/ak7LzRTqS+/Dzeu7w6SXu/pPHJCBv96mKH6Lwk
 Zc9Cbj4BeCHblKBKUsXqNpAhGzb7OSPMx3mrxX6uukhMZy6Q82zDgU/cUuc7IpZfkWvL
 DmmscQ2r25r/ciaE5oFsqH3r7aBmlXYPEIF9KE5DmTmwmKdaPyQWTazY7Md3XHheDAaC
 4EnBrA/qD3SxEJrK+yF2F3O+rroJEdusd8N6nFfZ0u/sUli4bPYiTWFuMP6qXaoahUNk
 hFSjNKgkeYRPO8eBvOrFZrJ+X8AvjOQQE/wv/M7SwjWwMZhWvPoYMJ/R5kkIDR5rxWoV
 4Pfw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797012562; x=1797617362;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=mCRiAfzJ1RtvXbOqCBeyRF46qHY9sj0GeSWyFUUDew0=;
 b=orbu0BI29jWXa05hG4i1dgVodYmJRZTdRUjG/Dur773o7CAe0DcX6tkMmC0OkgDd6r
 DVvfasD9Oqj7quvpaECk7zqIdi5FyOst1MD6iifyADe0nbLbIGlJQFQQ/EAxTSfAvSFv
 46NwuVSqBFMnIEejJj+uqUQd81FdlG8YA+rtqgKa/N77w7AMybcnW2nZjHo1wIKBdt3F
 IDeQShHL/c5aZqisWDIs5rk322+v0HfNJM0juq8Iil/KZBFjawWnu44vbG97+o8OdEB6
 UTrNwLerP+BVexgXeqONNqVwDLWggDT7Uc06r3H0u/WhNL18u34D6+6lQiqjc+fowA/S
 2CAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797012562; x=1797617362;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mCRiAfzJ1RtvXbOqCBeyRF46qHY9sj0GeSWyFUUDew0=;
 b=IdPiaIQqCUQL69SYCyQ3UkrU6rukFnsIhL10b+Udh20KAHZoTv+/ol3aBGfMwoiN+R
 ktjU1sCQuEtHiFp56wnPobOuBnfBPLlfaGh2NhEFvY2Yu57tA5bKbRijcP8QsAz0Ynmn
 ilkRz5RznTBTmwd9h69VsHOyal+uau7bi5sSARpjxlqqrtgtFoWlSliaXX9AA14eeDK5
 xUgpGc6FAdbEtj3I9Pl08As24WjS1QnFFlA6SUBT7D65yAxIIy/rAe2b4XS9OMTOUe+F
 BVorOclalclx5ZkENaBCb17+62s3NKfZ4+VKsN2Oz7aRwG9waE8oM5VOq4ovCdBrwDL9
 SKig==
X-Gm-Message-State: APuU4Z+GC07/H++C34oyOeWmQU4+xy4DcPRoShcC/tDM1OXKOwe6djP+
 G+2xUv5Y3gQ2JOyh5HwRl6x+CHolncYL2f0jwk4lTH30RkQlDigqQT7jM5VVnOAyWPCVBnO+D/d
 /oyqlCU8mmUVpoIFL0x5JkP8SgCuvD2614gTGR00thuyD+qY9QK3/qA==
X-Gm-Gg: AZFdTZe8ac0st59LBdlJEj4ouRy1Fg57qL72v9XeRx8Ccq4ILvf+cqjTMvvey7qk6WQ
 z34PdI50Qni2rutGDW8rgwy2+dMxVKOTFQoJ8R3ggPQktqQ3MeD3GbTRnXJuXAo0nfpk8ggqAXo
 y/k/cjdzhnzkMT9RcxMkmZq1u8ra6ovtgMU4Ew4nmtgsfSxzvMjHiMS7M0m/KZIzPbGawlC61I4
 WDcZahNu8jrxocl8czNnTmsMuwZwfPvs2CyCIcWCFRNPSXqazABSe5JRrbI9dSjG+v3pU6uu1/x
 lY5bpTxZOjXhqG9EJAqU/tzzD/2TGhJfh81m35Me9/+nCIPOVlNvyZvluLfl3YGjUWB+x1FKbS3
 OzyVHuYV4aQeZd6zsg5Or1Ie3UkF/XWJdC9RAg+DiLdjk5qPCjCHePMNOiJOV8gdLOUfqAAsDrM
 LnzQCr1ghD4A==
X-Received: by 2002:a05:622a:1aa5:b0:55c:6e75:8768 with SMTP id
 d75a77b69052e-55e991069ebmr57917101cf.37.1797012561719; Fri, 11 Dec 2026
 10:09:21 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 12:09:21 -0600
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 12:08:55 -0600
In-Reply-To: <20261210024442.412555-3-gildekel@google.com>
References: <20261210024442.412555-1-gildekel@google.com>
 <20261210024442.412555-3-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 11 Dec 2026 12:09:21 -0600
X-Gm-Features: Aa3M54r4Py9HxUymoSBcnj4cwpWyALOLNa__TrjQ_hoaKDjHxEQ3EYYYt7mIxOc
Message-ID: <CAC0gqY7FeeiL8CS-REEzKhLFxJy-nTapWC-=9X4z9A3z-Ua4Dg@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/2] lib/tests: add connector filter unit tests
To: Gil Dekel <gildekel@google.com>
Cc: igt-dev@lists.freedesktop.org, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>,
 Karthik B S <karthik.b.s@intel.com>, Jani Nikula <jani.nikula@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

On Wed, Dec 9, 2026 at 9:44 PM Gil Dekel <gildekel@google.com> wrote:
> Add lib/tests/igt_connector_filter.c and wire it into meson test to
> verify unset and empty filters, backwards-compatible substring matching,
> wildcard prefixes and character classes, comma-separated lists,
> negation and pattern ordering, malformed patterns, and NULL output
> names.

nit: there's no case for mixed case ("hdmi-*" vs HDMI-A-1, "EDP-*"
vs eDP-1) or for a backslash escape. Not required, but it would lock
down the case behavior I mentioned on patch 1.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
