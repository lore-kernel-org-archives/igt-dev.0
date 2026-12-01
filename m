Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D7E606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 21:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eE9s2gY3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69BA110E440;
	Tue,  1 Dec 2026 21:51:46 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FF0F10E440
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 21:50:40 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9212d968d19so194550616d6.3
 for <igt-dev@lists.freedesktop.org>; Tue, 01 Dec 2026 13:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796161839; x=1796766639;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S+XE1X+fpXR+ShDAXlaHFkfsg9JHjF8Ps42XSgAjjws=;
 b=eE9s2gY35/bhS2Y3yUs1/Kej7INCnvIDmHzMGTXp8l6y73i1XfdTdERy0dqbTMsGFp
 EcOHARkmZnBij4FJ3idyb/dKODlWzMEShyLjkByDefilshg1K9lCTJu+Xouf7N31k+63
 eBWTuDd59e+mbKv6cikMdR9L7jlCBkn3siVjFbYvzDH2jYUZ63Cc9P6tZMJSN+jAowe+
 qvqvsics4JQPhoSgd4ZWL7Pocal1FG+n+pdkK53B6B8ox5m9DEphGptmPgGg1fiFQzKk
 bQiu7OU4Oi1KSCw8Z+KVX6WF2qHiVcKq0dsdpS+dTwFy770bRfdPmUGZUd3eUhtpOgKe
 fhOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161839; x=1796766639;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S+XE1X+fpXR+ShDAXlaHFkfsg9JHjF8Ps42XSgAjjws=;
 b=qwf981/NO7TPlsHWKlRzt0cD8sF4X9G/JJoaJQNZozbgXZCHC9rmnGaxWZfFOanbgx
 hXeuZsN1VbJdDHfOebpWssr3fDGY+iZRwmdvr+us0W36UOBw7dQcLUR4ZS1e65gjM78r
 EUcX9cCYqbVt9YHURinmazdgS5pIBGKQCpxwSu4sGk9e/E1MazVwXpccD2H8FOVgRdyf
 lCn6Qxgulhpmw1KljEkcnJgkjr+B/FWvcCvKax3cOVcdpXNhi4kV3OC/srAT6spK3dA+
 WCQfCRStHoiIRpAIztaMfX9o4EHqbYJS9+DgbRzMrXW1nHX2SkwWM0iIk01LRCnhO/kO
 LVWw==
X-Gm-Message-State: APuU4Z8cj9HXxR2UUtUOevXeevp/udfgkI67dAGfNSyGziJx73rZ/kgB
 skkRqsUKiakJc7Y5n81BCFSKv/mVbHoN//uFyaXZkz7ii/3ldUPtPCjlrf8PGUbaYFrzhH7n+Rl
 47IzlHCI2mw0TPE/NyIne1PIvHmYLE3qfIvvLNTZhTBOdWp7ptPStmkJJe9rORz1wX5R5L8w1Kx
 aBATk5Jb77xVata03TJEQS8Zb6KQ7fK/TSrw9Oc+nf6f79O1iNajgGqWUd
X-Received: from qvdt9-n1.prod.google.com
 ([2002:a05:6214:6589:10b0:921:a1a:292e])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:8620:b0:921:420e:aa1a with SMTP id
 6a1803df08f44-921420eaa91mr692807176d6.33.1796161838739; 
 Tue, 01 Dec 2026 13:50:38 -0800 (PST)
Date: Tue,  1 Dec 2026 16:50:35 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201215037.3329830-1-gildekel@google.com>
Subject: [PATCH i-g-t v3 0/2] lib/igt_kms: Reset leftover color state
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Gil Dekel <gildekel@google.com>, Melissa Wen <mwen@igalia.com>, 
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, 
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A KMS client that exits without cleaning up can leave plane color
pipelines and connector colorimetry set, and IGT inherits that state
without always being able to see it. Patch 1 resets COLOR_PIPELINE to
Bypass even for tests that never enable the color pipeline client cap.
Patch 2 resets the connector Colorspace property to Default.

v3:
- Patch 1/2: reset leaked planes plane-by-plane directly and stop on
  -EACCES; log leaked resets with igt_info(), non-EACCES failures with
  igt_warn(), and -EACCES with igt_debug(); correct commit message and
  comment on hiding vs. rejecting legacy properties (Melissa Wen).
- Rebased on master and sent as a fresh thread so Patchwork keeps both
  patches together in one series; added Kamil to Cc.
v2:
- Patch 1/2: reuse plane_resources from igt_display_require() without
  helper functions or temporary id arrays.

Cc: Melissa Wen <mwen@igalia.com>
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Mark Yacoub <markyacoub@google.com>

Gil Dekel (2):
  lib/igt_kms: Reset leftover COLOR_PIPELINE
  lib/igt_kms: Reset connector Colorspace

 lib/igt_kms.c | 78 +++++++++++++++++++++++++++++++++++++++++++++++++++
 lib/igt_kms.h |  1 +
 2 files changed, 79 insertions(+)

-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

