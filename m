Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C12606A31A
	for <igt-dev@archiver.kernel.org>; Sun, 20 Dec 2026 07:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kXGJL+M/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 741B710E356;
	Sun, 20 Dec 2026 07:45:28 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C20310E23F
 for <igt-dev@lists.freedesktop.org>; Sun, 20 Dec 2026 07:44:20 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-56025714867so55656271cf.2
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 23:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797752659; x=1798357459;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lcrXTaUvXB9HIVf3ErgFUsprtPmqpaLmWaG8QUfDH4o=;
 b=kXGJL+M/X1N030sQUDIBQuIRRbhmaN18REOQ4Rn7FE30z6TDwWRFZlHDsp+Bc+KVQH
 QSucMOsNjIyIa7yGVc+UcOkNYlVrj0h0vl8H3pThC1alT/HLnqlgg//hlQxcqPbm64kn
 viscs0S/1HNwOJFNJghFp3s6s9bQKcK5iGTOJOXybzD4pD8IXZq3MtbxsCvzzcwvH+5q
 2U1Pernz0+pqXPmbYzAL4seIMlUFP1CC1yjv9zXIGyKE5QVXwgOrqx5BQx7qxsbspyae
 +3ZaK6WBKzhq3fP4p1c2yaYDDJA6cfXnmLqEvnoS8A/PC8bi3nWKb/KV3Bs2eiZGb8/P
 QGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797752659; x=1798357459;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lcrXTaUvXB9HIVf3ErgFUsprtPmqpaLmWaG8QUfDH4o=;
 b=epg1DHUo6D9HlvqLqBMBm+LAg6ob/OBjiS3YSMjUPDFE/gd/c5vSomhyZsZzn0MB3B
 kKfQmNpULopNf/vUWr5fSI2MO++5kOcTt5zFFBWlTuDxJzWVYi0ZHTeAQPlBDzCPICKy
 rkb1Yrzk+H2kUd5xoQmfTT9XhNIz1jNAEPv8jCozS6EuE55IbCG6c34KuLEfUBgTVyJj
 yFVZj2JDtpwwk6OllDyJb7v8qf7XfH02zE2kCkZgWaBT39PLAb6S9RxBXVGMHD78y6K2
 SHc/sMuqnkl+F0VkhsrIwUqllFk2Ujhmpmneho86K2MV7yi/j1TBffEjC9GdTm4FFf3B
 KfaA==
X-Gm-Message-State: AB4q+uHTKDYpYZZ39fF4+DNGb4nwk1dLs8i/VMb+rV5/goYKX2g3bsgf
 /rbOB9eKN06WzWSYKROXWtN8tTUpotThn869WMSvJQ5XLQ5skTPG7bMElIFTcQTbNI9hovi53d7
 F6Zf+TM+QeOAqiHoWym6d92aQUBYlXIyflhkEb4Zvg9OrMEIOgg8nhSXYiKlbOWdypYEaOxLgLJ
 hlzKjpvT2HkUeAmdJwJigiy3/vFrsvD8VV3oLqys3rcAJgPcibTRkYT6XGxB2lHRg5Gwo=
X-Received: from qtpi21.prod.google.com ([2002:ac8:71d5:0:b0:55e:ae64:863d])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5d90:0:b0:560:2b42:6527 with SMTP id
 d75a77b69052e-5606a524d45mr60699851cf.36.1797752658545; 
 Sat, 19 Dec 2026 23:44:18 -0800 (PST)
Date: Sun, 20 Dec 2026 02:44:17 -0500
In-Reply-To: <20261218164323.1371258-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218164323.1371258-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261220074417.3056022-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 0/5] tests/kms_mst: Enable mst-suspend-read-crc on
 non-Intel drivers
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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

Thanks for the review, Brett!

Both Xe.CI and i915.CI BAT + Full completed with no regressions from
this series (kms_mst@mst-suspend-read-crc remains SKIP on non-MST CI
hosts under its new path tests/kms_mst.c). Pushed all 5 patches to
master:

  934bf53dfd29 lib/igt_kms: Keep fitting modes on -E2BIG and -ENAVAIL
  04137ee121e2 tests/intel/kms_joiner_helper: Support non-Intel pipe assignment
  530da566c733 tests/intel/kms_mst: Fit modes with primary planes attached
  3de2bbeeda9e tests/intel/kms_mst: Skip MST subsets that cannot be set up
  5f58939ec89e tests/kms_mst: Run the MST suspend test on non-Intel drivers

Thanks,
Mark
