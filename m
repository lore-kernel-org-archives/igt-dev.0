Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33B9606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 22:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TKeaYUko
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57E8110EB72;
	Thu,  3 Dec 2026 22:21:13 +0000 (UTC)
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D1AD10EB72
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 22:20:07 +0000 (UTC)
Received: by mail-dl1-f50.google.com with SMTP id
 a92af1059eb24-1ae7fc5681dso586c88.1
 for <igt-dev@lists.freedesktop.org>; Thu, 03 Dec 2026 14:20:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336406; cv=none;
 d=google.com; s=arc-20260327;
 b=SJACsHJZ1Okj+D1MzxP7w+lwxTT/BPtzdMPwDo+i0EwPARro07YCX3vzjRuBrOKFXD
 rTYWE5rkWL1yd/HrmlOmlxL3dKOjJMslEih7rKt5BzMh/VcetKIrZ5ztBVXfLeh/OGQm
 b3aflDACUNZtmBkbA1swdObpE2B5oeNYtaK4wD6PBdYpdBQLMotEZjEs+WW4cpk84oHs
 wrTeixWf6Zm25OZbJU0HbQBi7rV5q8jc+DLJp3XXyxXq0ppLdtwKBI63e4OEh+Es3RMS
 QLJINVv0bMR2dC0fhsztOyEnrr/l8MCJ9lxGARVF88JgsNZW2UAqC+U4xRbn6Sb3E9li
 piOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=Wu7+FTj54epHtx7xZIfZ6ITX1jiZF0lEdDY+bZdd+aQ=;
 fh=JyXPOAuNHPP1NCZE778qcMov+/HBZ4ewg42L7rcEtNc=;
 b=PhSWxKxjIVdZGyXiUgAx3rHGxH1lZmydGp5UuktQaz2IoFhN7adx2yvF3FnGXlL7ij
 1mEpCbiqozqX5RPyiAFqeGbBU/d5xz2naLGSM0/AbjEs7+fexAhLBrFfoWnRo9bGKdWn
 MFmPcaCHELSST07rwpyfFvowtTcF2YSWxzRNS1OyapJjKtH9sne9yZINBLRkRx3kfLxC
 tNJDyXze+e4JvXBb9pfB/LLFFEHTnQ2tAnMdxSlVgQh7HQdzaygbDH0/LfID0G76Bpve
 VOVJabRlOK7yl4CW0iqDDvt+nnAZu/zWzp3NB354m+uFxYdm6ksyj0xGMiGYoqkJTOXh
 4iig==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796336406; x=1796941206;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Wu7+FTj54epHtx7xZIfZ6ITX1jiZF0lEdDY+bZdd+aQ=;
 b=TKeaYUkoXmQFIWmt+mjrmuMYlOw9MyBCOjz3D2BdQNYY2YlflANPYnIa1m/xyzU2+o
 tvkzP5k3ttBxTcmPuizCEoX3UEmr7Bm3eUk9nNRUy9HcN/CBhiQUgha5zpv9WZH422KG
 3sM8I0IEitIWnhQywOwFZAAvl5hJtzKXmvOP+lghVqthfrqcOh2XwnJ2xP0QOR5aFFJu
 XdqloYc49MLLjeHIudOJN/RpAIbdpqMwWfomIzoJlxSdV8iQLxfxq4lxYwoTosrQePEx
 E7XrQMUluKVKUUceHulQoHoNGwW3MT9ZXHDEzzSqFdXI74rtlIsS6KQ6iUCo2jr/gtpG
 P2VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796336406; x=1796941206;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Wu7+FTj54epHtx7xZIfZ6ITX1jiZF0lEdDY+bZdd+aQ=;
 b=UotZCgEaIu4zeetelsL5IyokLaVRnJQK58xp3ZKf+uncT/e+LO91V5AfP/BIDrVxpY
 aytZxy3FYExNziKM+3Bo2B0JYPWmwkqLJeCnTlh/LQs7NKcjXjf/kAdNGGx62YB5nR67
 peYkulWrRihZN1YYKYm6ijQlcoxQdTUWNd3If9XVzBnudwmHaQUIi4mdzoXfHoz/hRgv
 O8mHU1hI/oy1hra+zMlisUFhqYXODSuiRCa8mKPSpWGuYWV1O8vthyaq27A0aaFKtXz5
 SJmllgNddPi8+udRU5Dn+vkmITje8yLwwWTxXfhKnEIRflwsFwqBzcJ1uscnhlRt0Nvv
 givQ==
X-Gm-Message-State: APuU4Z/uLN7fJ69asBw0rziyqaviuOdMXjYrNdWxd9ZvztlBaOOWL4sG
 T3t+U9NFtvZKnD9H4wXNmh5ac/lrSE6QSSbNswGcf8mkf/gP1bzxQZajhw2xnV5Fy3paLvdNhNo
 YiQ0UCj+iwMZZss/hCAqGOtc0B4EmaHKJPAyTm/te
X-Gm-Gg: AZFdTZfAIEKqoPmmaPHi9KFQZdcFSUCXg13n1/qGg5KlwOmqw2W9P2nQEZU3C22xL4I
 P8F2kXYorq52xZVPJYErQzi4rR6qi0elsBeErGGyeELhCNQIz1016eSfkuhSz2D1Pyl+3Az9ego
 BgP2jYYPJlzu0UcgZ5SwH5O9xFCqN5iGrcnLAO3/zGL2653jLISrQRcgKKvqxjFKWFtFeCwsatk
 TFZz2I+1PYnfeUIxnsCEkKPKMEcAiKe11i66yQ5OEtIjwDdLN5MLNpqJodOXCVUmZTV85a2EfX/
 3y9CGLlxY0l3ysyMiy0Bvhtg5KHdMJ/puK6RPinu4pUOJlEWv/kb8YC3EyptRUoAqLbd8HfuGHz
 0EzIg0HlJA9lwe+tI/zDQELx7mP/Mbe0t6wj0WePj+5kEGMWGa8vUYfrMzAaPD8M6ApofKa5dY+
 +EoXBmDj7iFGIR
X-Received: by 2002:a05:701b:420b:20b0:1b5:d768:1402 with SMTP id
 a92af1059eb24-1b5d76815e7mr52671c88.11.1796336405836; Thu, 03 Dec 2026
 14:20:05 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 14:20:05 -0800
In-Reply-To: <20261203165233.770085-1-contact@emersion.fr>
References: <20261203165233.770085-1-contact@emersion.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gil Dekel <gildekel@google.com>
Date: Thu, 3 Dec 2026 14:20:05 -0800
X-Gm-Features: Aa3M54oeuDq_tdO8_vo_Uq-3v1wuu4xsTsM5SGONB-xiB-6o0KUPP3KMNfa1AEs
Message-ID: <CA++eeRMJ8R2EQQrPfmPw55iir4xco=ReihNv1goR+WUZTqQf9w@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] lib/igt_hdr: switch to libdisplay-info for EDID
 parsing
To: Simon Ser <contact@emersion.fr>
Cc: igt-dev@lists.freedesktop.org, Jani Nikula <jani.nikula@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>, 
 Mark Yacoub <markyacoub@google.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Ryszard Knop <ryszard.knop@intel.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Simon,

Thanks for fixing the edid_blob leak in v3. This looks good to me.

Reviewed-by: Gil Dekel <gildekel@google.com>

I'll follow up with a Tested-by soon, though no need to wait on that if
it's ready to land.

Thanks,
Gil
