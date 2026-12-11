Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A4B606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R+PQZ6Nh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A93AD10E6F0;
	Fri, 11 Dec 2026 19:20:35 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D16F710EA10
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:10:27 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921df40991cso14797936d6.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016227; x=1797621027;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9WxxMjGS7WYxhw4UGq+saT8zcXoOcuUq1MvMpfIByfc=;
 b=R+PQZ6NhIScJAqe9OuW1H3j8ZMeUvA5LUwG4gYjjuTf2888pXUywZftO9XEEm9vqQb
 lmolqA8JABaSsH6AZYXQ5KzFtsrqORzl98je4qHo6LIMeK/VSr6NTqK/RD/THXrMWuUb
 WXzSka4fv/3hVMQgCup8dekvDiFZ5tz/nmKrkPOnWEVpcO+lBOXihWDSVgZ8fjsRSdQZ
 ipKcD4T8fG5dMD0fEDyKyCPUA3DNDlLfLKKpVSWBJSsN2QRlDmaNyE1DjpFoq+JpanJo
 G1f2GFczUt9GV2nT9sPx/rQQQv+OjJdVmxqOMkyyHSRz1OU2kIRlQhDddxbzzOlzeDY2
 W8lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016227; x=1797621027;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9WxxMjGS7WYxhw4UGq+saT8zcXoOcuUq1MvMpfIByfc=;
 b=aRjw0jbuN4vtvuywOxlzy79wj47M7VLHEorrC32CvySynQtJHJZ4XbissWFgv6q9lh
 ujeBZAz2BGa4cidrSU9r9qoXciYtlernpLAd4XXfChu15JYUrUmRJBQZFvj1IZ29msKz
 +c8XYrvyH9mcbU8Aby+TGFRQeHayGnrdFiac1K1FAgLyHhHBMdk/pz21YdBL/iVK1/VX
 N3nPGmjUAGaUG9OWNYkzbk+rYXr6IeWqxmlKIh9x6mf7VD7qC9rv2DSKOjjN370KveQ0
 5JprrRR+HTDs6O+9gYK3g5AkCEjALT1Po0h4hq7Ae86ScVqCDrlILD1arnnda/sIbTEP
 O34w==
X-Gm-Message-State: AB4q+uEwoTnOIKga2QU7lCPic2Jn7/93QB6qo0eG4MQ+A1D/5II8J3n5
 sU39aAGp0O62VSDoTXGeUgyBSxjLcVk0LKgAsFuI5TVqSokq1Bfxl9NcFM14DCha81fnaepQpu1
 fEBW8BQu2ZUwDVwuYaobpKA==
X-Received: from qvaa12.prod.google.com ([2002:ad4:5c4c:0:b0:923:f1b2:e7e2])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:5905:b0:923:d205:9bc4 with SMTP id
 6a1803df08f44-923e56eaf28mr51717806d6.16.1797016226512; 
 Fri, 11 Dec 2026 11:10:26 -0800 (PST)
Date: Fri, 11 Dec 2026 14:10:25 -0500
In-Reply-To: <20261210201829.1064187-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210201829.1064187-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191025.2476827-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 2/2] tests/kms_rotation_crc: Remove unused format
 loop in test_plane_rotation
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

Thanks for catching the dead cache machinery, Gil. Sent v2 with both
items addressed:

- Dropped the now-dead crc_rect[], output_crc_in_use, max_crc_in_use,
  MAX_TESTED_MODES, and last_on_screen fields, stored reference CRCs
  directly in data->ref_crc and data->flip_crc, and added
  igt_remove_fb(data->gfx_fd, &data->fb_flip) to remove_fbs().
- Cc'd Ville Syrjala, Juha-Pekka Heikkila, Swati Sharma, and Kamil
  Konieczny on v2, and carried your Reviewed-by.
