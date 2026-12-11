Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A05B606A325
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pA5Xn6io
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F66A10EE99;
	Fri, 11 Dec 2026 19:12:39 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DABB310E908
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:06:27 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-91b937ecbb4so19669006d6.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797015987; x=1797620787;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Fzzh4BfPoMi7cmiD3w67kPyQll/Wcopnp+2tu1LvsFk=;
 b=pA5Xn6ioFj/hMOWForrgauUM3AbW/X+nLWX/Pv5+zmpyjaiNxibuRI3G0wPr5cyuli
 PGgCuOUMv72sVNXEaYiYIoUDrK37hry07PI7egGVqFyuNO3UmVZPtiIaJFcTbPXbDAQf
 1XZe4oH6s3mVVzzzNPpIKerwm25LhQW0aUaVpgEcOi5oHqVFYGDWjoPLfYtxXsj4MSpr
 ebyLNgvKufgxSC1Cr3E9bA7JqYulun7p+h/VrSuu+ux4kWYkgxFBhEzqm4vvE9+v44Qf
 nkcePYA8WRJINhEmEH6gV6aE8F1rTx3Gs6AvEb+6gHB5FbS9Ph+N5geo124nQ2TcS/zZ
 Maqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797015987; x=1797620787;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fzzh4BfPoMi7cmiD3w67kPyQll/Wcopnp+2tu1LvsFk=;
 b=VdydNcvFpm9V9N5iamP2jRzwot3WLVJogNzmkRrGzefL9V4sS0yRKu2JdcyaxUAma2
 Cza2D6ZeLcWx96QfnDa6wbt8jIUSLx/AmOKcyFDCIDvwQ5L2UVSzjhipneV27rNoNIRF
 LbOkMGng2v3n17PqiblvWI29AvXOzNiwFVLcP9ISjDfC+WEl8XOr7aBWuRPeE/HJ/l0h
 a1mMDTCrsyoPg3NtjLcJ8Pa3lIV/rxqjR7o0x0Uw57yNovSSukPFOgjRLRe7zRY8RH1u
 RB1RBog3OIFCGDGNXK3srHw+lrdSmYyFAboCq2Ps+QDNUA0v6XPu81MUpoyq0N8RF5h6
 aebA==
X-Gm-Message-State: APuU4Z99FdfxscyvojGq5gAGdyEVxvaV7wEEKT4DLa68YatpiQcjK5An
 7ZYBTrOyQ29v9HVXSrL/gYOz4HGLE+m1PJq5wboyP4on6swl6yV/Ri3lxTH1uWmmTE/1rz9Gvog
 zlkobnxiA8/PbEXg5vNTsDk7fDQBhZ7KVfby/5xlE3LlSYNyidcznERyrCJnSgnK4IE2xg6G/5G
 yWUUxaGNpI7zMH9rWYPd6x3IZS61rem5vOryvMl34rBMFNw3ESYDJh324WrDNhgq8SPTo=
X-Received: from qkpy16.prod.google.com ([2002:a05:620a:44d0:b0:94a:e58a:8fa3])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2585:b0:949:6ec7:68e2 with SMTP id
 af79cd13be357-94ae6f31739mr556139185a.79.1797015986415; 
 Fri, 11 Dec 2026 11:06:26 -0800 (PST)
Date: Fri, 11 Dec 2026 14:06:23 -0500
In-Reply-To: <20261211190623.2436529-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211190623.2436529-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211190623.2436529-3-markyacoub@google.com>
Subject: [PATCH i-g-t v2 2/2] tests/kms_plane_lowres: Fix framebuffer leak
 when skipping a plane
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_planes_on_pipe_with_output() creates five framebuffers and binds
fb_primary to the main plane before calling setup_plane(). When
setup_plane() returns false (for primary, cursor, first SDR plane, or
unsupported format/modifier), the function returned 0 immediately
without clearing the main plane or removing the five framebuffers.

Jump to the cleanup path instead so the main plane is cleared and all
five framebuffers are removed on every iteration.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Gil Dekel <gildekel@google.com>
---
 tests/kms_plane_lowres.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/kms_plane_lowres.c b/tests/kms_plane_lowres.c
index 0671f398d..24cab295e 100644
--- a/tests/kms_plane_lowres.c
+++ b/tests/kms_plane_lowres.c
@@ -234,7 +234,7 @@ test_planes_on_pipe_with_output(data_t *data, igt_plane_t *plane, uint64_t modif
 
 	/* yellow sprite plane in lower left corner */
 	if (!setup_plane(data, plane))
-		return 0;
+		goto cleanup;
 
 	igt_display_commit2(&data->display, COMMIT_ATOMIC);
 
@@ -259,6 +259,7 @@ test_planes_on_pipe_with_output(data_t *data, igt_plane_t *plane, uint64_t modif
 	igt_plane_set_fb(plane, NULL);
 	tested++;
 
+cleanup:
 	igt_plane_set_fb(primary, NULL);
 
 	igt_remove_fb(data->drm_fd, &data->fb_plane[1]);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

