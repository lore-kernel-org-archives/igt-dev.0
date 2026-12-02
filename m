Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACF2606A334
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AgdzScQO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E82E1120A0;
	Wed,  2 Dec 2026 10:17:56 +0000 (UTC)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4B6510E435
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 10:16:51 +0000 (UTC)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f0634667aaso51785685ad.0
 for <igt-dev@lists.freedesktop.org>; Wed, 02 Dec 2026 02:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796206611; x=1796811411; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U9npN8yOYsqmR+GLQTF3jKjC2KKc/Lf9kLxvSjieqec=;
 b=AgdzScQOgKUh0abiXAPsGx6uu9AnmOBrrcRmjM+wiNdW9EQUQmGQPHdAxJPDuGbY81
 B+S047st4xIVCx2nA2dCkpaIjT1DJ6LniCH9PeZmzqQbMIRU9VQRsczIv497s1BZCe6r
 94iKUoZGzog9AZ0kcz3/E07qfNCcE2uwpjigryfZ8xzJS6++7eZw6vzeGLY9+qOc1M+c
 vAVkCG9fCyrf1iNQWKjunXN6UfPpumFAVvQCw7dhr3PCyPbDgqZkAZ378Pf0eMs10s7+
 KIEe3hSSlqwFOpEdHzszB3Bsk3hT5MGYALokXLHAvsIdrpkGFZpyTFBVrXZOr8nJBQ6r
 2AOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206611; x=1796811411;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U9npN8yOYsqmR+GLQTF3jKjC2KKc/Lf9kLxvSjieqec=;
 b=Oa9lzyBZkBbvhEqysBW9L2ghl2JTbqp4RnSiuu7ByvM06XxO4uQKj/j30LN6IlTz3q
 je2EwLOCkIzbqDf0ioZ4fpJYwifRYFJYdAq5ps26rl7GvU9UQq3CpJTR7+4psWosnpsD
 cZ5PPg0+IRIT08spWQTqwaGkUXG5kgzjqoRi/0XJjYsoOo0JnIWCp/fZY98qA2Ubxc3h
 fO18bP+XBEwli3Bow27athGEVbP/Htov2OI2X9EXpGokoMPzOqAdaHQuW0J8QoxAOYZ+
 spxsiLuR9czY4awX5VPB44H4d+cdRsObWdGyxsTpEUFU2np7oT9ZaLkYg6EmBzOY+BWR
 Tj7w==
X-Gm-Message-State: APuU4Z8VuJuIIHkg6+I07pxjvzvkF0K0zrPhNb0wuDLMfXA2FqgA7i+6
 /NIH7I3JgLQwkMFS2VfQ9cYdmR8OKqiaBSpTRBfC25+ZgFnv/AAlnkhF5RZd6Fqu
X-Gm-Gg: AZFdTZfHZt48zldge4HY8bn1IUnoBpcqrovIRfMpYVB1mx17vOTrD75IuesKoQN9enT
 7ibBGmutyfG876YVz07M1IATnvHuRJgRxVpVwnReBMqEMOZmF8CaIL9SyHvkNmtSM+MToutgitq
 CN5fIwYDM13fPnISD1o4yC+nstGI4VCptCcfsmMPzy1iukobTCNmYRXDFFRYo02UTjQ6gIhYQgs
 WKygY/3O6WgeiN6Slg8w4Wrmh4rcNpm4xYG1PQTf3fNqLfsUB94U1LFHd2qKkiyKzjRhQuvXJhZ
 HW2ABXqycFqokGmugd9MUT0CTTMiKamQlaKl9S6aV/RvgvL/ifS8T4jVGTksAvaEaOOt/jc6Cdq
 kalSHuyjv0zUvQmlgjcp+q2c5dXbblVD/KJZI5RwYtnk6Oj51wuF+Nc5JC4FEfGgYz/3rUGBXXj
 9PI/iUaEkl1EVx3Cn7uVSzmydc2yL2YcA82ibtH4fJm6IvN+GNYRUfS7JKpHv8JpiNyyDRw3gkv
 GF5eJxeyvlGkszwh9TX/UesXmFe1CcWT3ALsjxQy4G0ixIhOLByC2JlAwvNHJ9MwfY1vPyk7WH4
 wAXQVpt/GZNlTgpy4/PZeQ7k7lzJNuA9zPL7eXn+a5v7/BE2oe1bQf/ZR9wy+HtGN9M+si4X524
 BtClInBI=
X-Received: by 2002:a17:902:cf09:b0:2f0:d976:655a with SMTP id
 d9443c01a7336-2f0d9767e3amr185632795ad.9.1796206610859; 
 Wed, 02 Dec 2026 02:16:50 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net.
 [36.226.254.86]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f120016sm199988505ad.58.2026.12.02.02.16.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:16:50 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>
Subject: [PATCH i-g-t v2 1/2] tests/kms_bw: Check is_atomic, not its address
Date: Wed,  2 Dec 2026 18:16:46 +0800
Message-ID: <20261202101647.945186-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The fixture has igt_require(&data.display.is_atomic), which is always
true, so the test also runs on drivers without atomic modesetting
support. Test the value instead.

Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
v2:
- Move the note about AI use below the --- line, and use my full name
  in the author and Signed-off-by (Kamil).
- Add Kamil's Reviewed-by.

This change was written with the help of an AI coding assistant
(Claude).

 tests/kms_bw.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/kms_bw.c b/tests/kms_bw.c
index ea7cf7b..10bb520 100644
--- a/tests/kms_bw.c
+++ b/tests/kms_bw.c
@@ -334,7 +334,7 @@ int igt_main()
 		kmstest_set_vt_graphics_mode();
 
 		igt_display_require(&data.display, data.fd);
-		igt_require(&data.display.is_atomic);
+		igt_require(data.display.is_atomic);
 		igt_display_require_output(&data.display);
 
 	}
-- 
2.51.1.windows.1

