Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 244A4606A32E
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XiMQx4mL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD32210EC13;
	Mon, 14 Dec 2026 16:28:12 +0000 (UTC)
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17C6310F7C8
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 16:25:02 +0000 (UTC)
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-677c4ca2265so5447881d50.2
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797265501; x=1797870301;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vjHTdA6HobPSm/X5H5l9WIE9kl5AWpc94cMj9Ju3lNI=;
 b=XiMQx4mL2vS00yJRtHLbZrdW3TYCH1B1v0NTQ1psmpaGb68bcH0VkbBI37u63vrDtS
 klTrBTNGtg2R1fBVT3JB9NYMK3qT94kvk/ieTPhUnXaHQfAlDibGwbTS7AFCbj5JMtst
 xAwN5QemVPGJpRWggayse7K/kkcL5hroZ5CA5z3xK/VHiGq9NrQztNnzx13+1iL7ojc5
 Ms4SFgaESdHoz2CGhgI0mF+XXwEtdraCDddM93j2v84wQZ4a8x+OMtIwvQGvk/fBVUuj
 BkmOniVnko9b4M7ajmPRGAeisGmkUuXiHs5+pH7mTsRK7aAl2TgcjRyQ4mNq2F1AMqh1
 0nRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265501; x=1797870301;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vjHTdA6HobPSm/X5H5l9WIE9kl5AWpc94cMj9Ju3lNI=;
 b=RIghHcol7EHmy1dYWJN77CmO6MXJomYsCb4BZpw27iyyGeoIC/v3Cv65SKpJbXWSom
 xWj4EYi54yC6HHDQOOwW4TATzHMeK+MqFMXyQg/mCoSBNpgPM87KBf0aJUl5OA4rxsHL
 H3Dud79f4xrfK+gugAFdY9eFt0Gq/5d8jaRqsvGO/9Id+I0QkhBNEonwtWKhU0shtaxF
 F+LKKsUjzO9b0D6FTpjoD2nKPigZUQM1GQ1NYTiuRSk84KvH6QJoPccCrNgqqKQmeg5n
 xuRl00KQlm90Ooj11Q4m7XQ20d8ZeXyA7HL0LIWOs6BPCJtIRKEmW5/8si2tw9T1Xchf
 uuYw==
X-Gm-Message-State: AB4q+uFtlUguXdJdvVmjwEVzM7uxSnZfawLqG0YmnKCzAb7laufwhGny
 28Mh7z1GeXIXv6HuxZjBnIrEbgausEYMl6GuVq1KJfhnXoeFCQm5CaPaxaKXjJPRtALv4125adA
 eNfGeRVvh29fZS/bcZlLj+1hIwf2wEUK65/0CYDAb/Mc/XtLRsi9K5+qBB/MzPdvbTDT5y3B3Hz
 4Sj93/L5NTaOn1vGC/kEhQLLOGOHxsT3aj2itYt/mGAN8wyVkWjFjBqNTWkCP9E9L4z+M=
X-Received: from yxsy6.prod.google.com ([2002:a53:cc06:0:b0:678:fc00:8b5a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:169f:b0:680:59d5:5029 with SMTP id
 956f58d0204a3-68067e4bff5mr2398138d50.96.1797265500442; 
 Mon, 14 Dec 2026 08:25:00 -0800 (PST)
Date: Mon, 14 Dec 2026 11:24:57 -0500
In-Reply-To: <20261212002043.4118429-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212002043.4118429-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214162457.1268652-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v4 0/2] tests/kms_rotation_crc: Unblock non-Intel
 drivers and drop unused format loop
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, 
 juhapekka.heikkila@gmail.com, swati2.sharma@intel.com, 
 kamil.konieczny@linux.intel.com, santhosh.reddy.guddati@intel.com, 
 jeevan.b@intel.com, Mark Yacoub <markyacoub@google.com>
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

Friendly ping on v4. Both i915.CI.Full and Xe.CI.FULL completed with
zero kms_rotation_crc regressions (BAT is also green on both).

Patch 1 already has Reviewed-by from Gil; Patch 2 (updated with the
old_flip lifetime cleanup from v3 review) is ready for a quick review
and Reviewed-by before merging.
