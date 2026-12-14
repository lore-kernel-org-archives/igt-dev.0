Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC719606A32D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E6fER6C2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6005510EC13;
	Mon, 14 Dec 2026 16:29:22 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2226010F7D8
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 16:28:15 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f33438950so758988585a.1
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797265694; x=1797870494;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KViNHeIYaJQrxM8R3onEsAPMlnC8n5t+hYyb01jq/Yw=;
 b=E6fER6C29Tw11ey+CluHaWd8NhsyqaJ1CiKuZVQHAllAppW0AFJvW6JaUe027QKlR9
 oK7t24fACaqeK8unQnJDBjO05EqvHtlbyOJarHcWGHVGBKMn5l9sNbhdrxxu4lgxPHCr
 qGqLTOrYBaRuoEgvBWaQ7RAwHdqv2pt4qsEXsnpEytooxD31MH3fqLCFqSAwQmEK1f8k
 wm97c6EElmmz8wH7Q6MNv20puwYgrjhiMZymhr3J+uN7JSYzNkL65JUvM/tv+ztJt+gw
 NHoceBV7u5M5MwCHDTpBPeKhNFPCoqGWkwTnC2/DBpvF17wVO9kzUAlb3GuwB0XoAoTD
 TzJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265694; x=1797870494;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KViNHeIYaJQrxM8R3onEsAPMlnC8n5t+hYyb01jq/Yw=;
 b=1jkoLA6v9pli1kjHo3V300tfZPzwLpOjlOO9rEQNmZOTjl7PCqBOgSiQIlGBNjh9gw
 vi2mf7gS3NWsaLcDuPkpPUuWLxMNs8XYH3/nx2BjjsC3YHRXqcB7uh+JsUqiUlpuIUU/
 8eb8NmbrXBWOGnTvwH4KDwdOEUFyXT8fXRYXHfrPDI6ceeEA3/JxjXIuJ2N3MdmlemXC
 jmQPvgvLeW3mdluTxT1bBP5u/pfYBX64RS/3tNGeNoYru7vYcEIDe7ltiR6qJUZWRGOB
 1FFHFKC3FtoNA4Z9+vvrAsv69WXUBCsjZyPyvBvU2/89W98aB30AdOSIvWcIGJTt/IBa
 s8SQ==
X-Gm-Message-State: APuU4Z8Zh+reC0P1majIrYam+8dED8icRDd/1+V9rywlhBqpnm0XHBOU
 dRsl0R02Hy3TRf/yc0tvSzkrbX0JIT5s43IuBaPvsgDioyqIq5iNsVPE0HRNg+uDKc/ln7YBME+
 akDU8aY8NBifnxa01QFemQFjt61U0Q7pSP+4GvNNOeWMjwyeXzDIQ7bi9XikAjyN50vyOKcDK5e
 zPbGZwEDbz5iz7daIbnRP0mIH8VI6NkLwaSVMi+7mN6pGnFpeEQDl80xb38VLX1P717Ds=
X-Received: from qkbdv26.prod.google.com
 ([2002:a05:620a:1b9a:b0:93f:1da6:2e49])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2801:b0:93e:920c:c00e with SMTP id
 af79cd13be357-94b0030b0ebmr1339514485a.21.1797265693589; 
 Mon, 14 Dec 2026 08:28:13 -0800 (PST)
Date: Mon, 14 Dec 2026 11:28:13 -0500
In-Reply-To: <20261211190623.2436529-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211190623.2436529-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214162813.1292183-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v2 0/2] tests/kms_plane_lowres: Fix non-Intel plane
 selection and FB leak
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Mark Yacoub <markyacoub@google.com>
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

Thanks for the review! Both patches passed full CI and are now merged to
master:

- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/400f9429e936a9707cf27bb8586bd4283ccaf8ea
- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/15e30106897688380f35f9ee7455e6bc4223cae4
