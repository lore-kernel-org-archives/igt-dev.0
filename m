Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4EF606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jq5/g/SP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0D5710E3E7;
	Wed, 16 Dec 2026 18:27:36 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1193B10E667
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:26:26 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921e4a71d6cso34249266d6.2
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797445585; x=1798050385;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ndXqTL/QCCAyZZBTRhKLpRmH0w8HuRjLe/+0K4kWqEQ=;
 b=jq5/g/SPcLHe5IPTkRg1CeYFiiYMGLtzxGFCrMomDpRbkradkwOiR3Bznl3+LkMY6Q
 Eto9osAX7FrJGmzdDSANwYL0rjMZoxeC5dyXc+vD+XtGz0Dy0pyLOfU/+m0TyI4SFMfy
 dEg0gffl12I4JD6JLjC4o9KyTMS/FoyFs8lTSKGRt7S5jHFD4nJ0Jxx8U9oUF+tTt9ur
 iUsBqs89gqMSF/4HbTYCbpMklwlKzg+fE4LjVNM6eUmL97KNuRWNpEsgGEe3EofvVVr9
 bkc4TV3uGYA2Z+MBxKVKbNMnnwkxOMmIXmzh8z6dkw9W2YVjaNju5oaVHqR3Ks8efimd
 oxRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445585; x=1798050385;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ndXqTL/QCCAyZZBTRhKLpRmH0w8HuRjLe/+0K4kWqEQ=;
 b=gzbYt0xs5bDzej6/aBdxZgaw2utN87YLEwFgECk1LB9+hRig/PMp0Z9FFhwKg05a/Y
 mqin1fb2bvSn03OFBvLl5SIlAJfkVeSarCUTQpEqF2TAfavNxA48rpvs5f/f3ns2e8IM
 bluIZ7zJ/NU9RJCif3WiDHHnPbv7WUFxIQ5uP2zWcfQLzc943a72tS7LP1b9kILM2xu4
 +VcJ+PU+1y3S/MR2kXzfYz5c53p95NFHboEmXNH7lD7mgh2aD3AcUd0dI6xSJ32qEM8N
 nMO+ZcW2hQH3hyQE0ggCAt2EEhLMQSNw1eiS4K3pd5knZLopPf1imQWSmBUkWZRSERPD
 MqmQ==
X-Gm-Message-State: AB4q+uEFl3JvnsTAwTE4A7v4oNbntkaxxPp1lqklFVURg+glkcVAbxfw
 o3wOV8rG20pG3TJOzh6CrEZmNeR8TbcV4LhFcHKYvsEOiCRiOdF+Tvzc9TxKwsnevaL2Tn/XxLN
 hrIcdPaWs7b/gbtF9JiyRkw==
X-Received: from qvhi2.prod.google.com ([2002:ad4:5c62:0:b0:91b:f268:c71c])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:5d0d:b0:921:8129:4368 with SMTP id
 6a1803df08f44-92436819b9emr56111936d6.42.1797445584497; 
 Wed, 16 Dec 2026 10:26:24 -0800 (PST)
Date: Wed, 16 Dec 2026 13:26:23 -0500
In-Reply-To: <CAF60PtxsHtgwMhJUoU3mNrqktmkmPsCBJr8K2iRkuqLG_L9gFA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <CAF60PtxsHtgwMhJUoU3mNrqktmkmPsCBJr8K2iRkuqLG_L9gFA@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182623.3502368-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 1/3] lib/igt_aux: Restore pm_test on suspend failure
 or exit
From: Mark Yacoub <markyacoub@google.com>
To: bbrotherton@google.com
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brett,

Thanks for the review and the Reviewed-by.

In v2 I applied your exit-handler nit: pm_test is now restored right
after opening /sys/power, and console_suspend and pm_debug_messages
both use non-asserting __igt_sysfs_set_boolean() with igt_warn() so a
failed write cannot abort before pm_test restoration runs. I carried
your Reviewed-by forward on Patch 1 in v2.

Best,
Mark
