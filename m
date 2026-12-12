Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF779606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XYKV2fu/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7059B10EF43;
	Sat, 12 Dec 2026 00:21:46 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5B0B10E5B1
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:19:22 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a934be4c7so171128985a.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034762; x=1797639562;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=OdqlukPsMZx5I6d+SRoze+/63CVNc+Nqj58Js1LlzfQ=;
 b=XYKV2fu/7k1CFQrERBldk3V8XqkiClFlnZF4RaGUx4+HfQkal62YOxF8aZ7y36Rjpd
 sNfKb2FqrE8vIiPfxzwpS2FSLVpDXKaCjrZkPc2HZAQUumJ1d1utw2Er6AN8YJWOAj57
 /qcdPmTJrWPio8qOjycLRjdjxtps5Z+pZ3A6vOm7YdExfZJryrvxM58u6b1rZiAgtCIA
 e+jWIYB3izmwxovCcQdJCv/vSq1yJBQG4BBcmKKaef8kJTIln8qsSh/wKUVGcYZI/8XR
 bMxLJoK44k5VeXiAGZ6tF8tBivJDGoWGPZEfR8WFwbiva5ygE26iAdPDZPw9zcw5fiIO
 ZuDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034762; x=1797639562;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OdqlukPsMZx5I6d+SRoze+/63CVNc+Nqj58Js1LlzfQ=;
 b=rIaE2dTGZe+WBb+z/mPRvJeYIi5PJpQVbL2a7EmB8aGyUoAdL5bAPCf569Me2+tnWB
 NQpgEmRIcUDhvvpgVwCUkpaUsSgWLXTeTqR5I+5JP2q7rzp3HANFXCK5MLFLV4klUSkR
 hzc1LOF3RFfNbPi6Ymc42CXlYJQUhSoNMjULvm6YYAOv6bNf8IyKnDB1huLtTvCadr94
 Ip9fv+NsLEF92tL1NKFvOt+J4f8+xiAM7y2Q2Ne5MoVeMI4d096HzGh5EldIuVFo8zoj
 T2DPQv9Z2Cca084vVQEpOII8+Lv+B9bNMQVzQjRcDDLna/5XyeTOR4BDpwntx0kTT/Wi
 IsaA==
X-Gm-Message-State: APuU4Z++Pe+db5dIXiC6y3s56jVzWgRXGqGKgaOd9Vw3Ybun7Hg67F/H
 5VOpI4XyL7SPSbHd9bEa/Wkyg1ahy0phCi/FL+MdpwVIEBRSixOJciU5Lr/hiRVkndW8rbuFa0H
 0Lhvo/l+8V4D6K/a+uRkc+A==
X-Received: from qkay13.prod.google.com ([2002:a05:620a:a08d:b0:949:e5a3:a567])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4041:b0:94a:b842:c0c9 with SMTP id
 af79cd13be357-94ae6b28105mr715159785a.7.1797034761417; 
 Fri, 11 Dec 2026 16:19:21 -0800 (PST)
Date: Fri, 11 Dec 2026 19:19:21 -0500
In-Reply-To: <20261212001045.1296877-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001045.1296877-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212001921.4111590-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v3 2/4] lib/igt_kms: Add
 igt_assign_crtcs_for_outputs() helper
From: Mark Yacoub <markyacoub@google.com>
To: gildekel@google.com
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

Hi Gil,

Good catch on the factorial worst-case when IGT_MAX_PIPES=16.

In v4, I replaced the backtracking search with a ~20-line Kuhn
augmenting-path bipartite matcher (match_output_to_crtc()), which is
polynomial O(V * E) and drops the heap allocation and context struct.
Keeping unit tests under lib/tests/ as a possible follow-up to keep
this series small.

Thanks,
Mark
