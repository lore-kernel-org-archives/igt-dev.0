Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421D6606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 21:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6a/1PF6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE9F610E80C;
	Fri, 18 Dec 2026 21:06:25 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBF8910E960
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 21:02:13 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921161ab1a2so20679196d6.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 13:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797627733; x=1798232533;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vkKo54tXwJp6OF+nY0A5icFa7JLnG1S7Td2RLcEtKNU=;
 b=H6a/1PF6i7bSYd7YdvtFyTG6K/nqmmpF2BQSMiJK1BpgBTc3X87wVT0KoHYkDuhGOk
 VJrj5yeWvbEJR54VSjtLIWqdevKqfjTWRXK0Qy77N+ZoOxefT8tkru/AVxPeTqLEeIDN
 QwWHKcG1Wtv6AmJFrKEseBDWydXQrQfvBcpL0ivAmDMCICTZRKbz60MS6EQdCKRStlut
 SKU8gTLh4+1LlL/BBaru30yddBrOYzTU3g/ohANhUpDD5X1BC3RtAxQqmirfzj4RdtYG
 bo+bXXgfcjz5u6Nt60RIT3YbZHFl3QZW9YQdXzxOk9aN2pBQP+riPizEfVLR/mheZGYd
 oOjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797627733; x=1798232533;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vkKo54tXwJp6OF+nY0A5icFa7JLnG1S7Td2RLcEtKNU=;
 b=tFTPNJNjE4MRfy6Z8C6hq0kVjR1HnJhVsdbN7YDzI8DBHkliG0bHikO9rk4Hfw8mT/
 F+xDkItWwMLGSl04Eysco4giKISaZPsUNXg7SDgk63vTYLApSANx5eR+xiNytFWFa4eQ
 0yQP7PcmclcBilTXIPTW2yTUFD4SoXYEdl7zkLEp1JjLf/+hTcmX8ntZxQkQxEXWFv5A
 1QiVdoQSGmU/3+4yNLcAzhbWZcnFBFOv2oXKSOwwSjpzCez0nvQXrJBDeK1k4K5B+fDY
 dYIemmVDBLQRCGtsc4sLMghEJyQ3rbILIpU21Ptxj3YGXgF2Evzh6XElAuPxa7oS6wO1
 Jw5w==
X-Gm-Message-State: AB4q+uH9zaIPYZGoYeo90JXKQAQ7qPcNWZ6Ppp6oWGu3cWrd40W/b2vj
 OJfByz0cTKH9xETPDEzIR4/QWOZ9ZDr/09gLTNVJEorxie+dSFdXWgIgCdAbu2riaEz4UPa9IAS
 i/tD/V7KQlIptFUAhk0DVDsxsZy7DYiqPOtupV/gXM3lyBYm3SvOfrfkytHu1Y0wHeTBJoBJ1fY
 WybqYXb9uWMmJn+SF7lrBpWFdEjS3CEuMINbWWSzlqmuKUdBaPivVCn0xs8YX4wmjZOO8=
X-Received: from qvsj5.prod.google.com ([2002:a0c:fd45:0:b0:91f:3f1e:9e4b])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:29eb:b0:921:ed6b:7f4f with SMTP id
 6a1803df08f44-9246999eb13mr25274286d6.25.1797627732386; 
 Fri, 18 Dec 2026 13:02:12 -0800 (PST)
Date: Fri, 18 Dec 2026 16:01:49 -0500
In-Reply-To: <20261218210207.1287859-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218210207.1287859-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218210207.1287859-5-markyacoub@google.com>
Subject: [PATCH i-g-t 4/4] tests/kms_pipe_stress: Move from tests/intel/ to
 tests/
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Jani Nikula <jani.nikula@intel.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Sowmiya S <sowmiya.s@intel.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that kms_pipe_stress opens DRIVER_ANY and runs on non-Intel KMS
drivers, move it from tests/intel/ to the common tests/ directory.

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Sowmiya S <sowmiya.s@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/{intel => }/kms_pipe_stress.c | 0
 tests/meson.build                   | 2 +-
 2 files changed, 1 insertion(+), 1 deletion(-)
 rename tests/{intel => }/kms_pipe_stress.c (100%)

diff --git a/tests/intel/kms_pipe_stress.c b/tests/kms_pipe_stress.c
similarity index 100%
rename from tests/intel/kms_pipe_stress.c
rename to tests/kms_pipe_stress.c
diff --git a/tests/meson.build b/tests/meson.build
index 8cfb7ed2b..66383f1c7 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -49,6 +49,7 @@ test_progs = [
 	'kms_multipipe_modeset',
 	'kms_panel_fitting',
 	'kms_pipe_crc_basic',
+	'kms_pipe_stress',
 	'kms_plane',
 	'kms_plane_alpha_blend',
 	'kms_plane_cursor',
@@ -271,7 +272,6 @@ intel_kms_progs = [
 	'kms_mmap_write_crc',
 	'kms_mst',
 	'kms_pipe_b_c_ivb',
-	'kms_pipe_stress',
 	'kms_pm_dc',
 	'kms_pm_lpsp',
 	'kms_pm_rpm',
-- 
2.98.0.rc1.299.g237ac43ce3-goog

