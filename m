Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2298606A325
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lkDm1+7e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F57F10E04A;
	Sat, 12 Dec 2026 18:04:56 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D371510E07B
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:01:13 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso1485244f8f.3
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:01:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098472; x=1797703272; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LAmtoCwgRWy0w5CRnuk5bvo/rWiCRs1vSvj053/fcPI=;
 b=lkDm1+7et7eQ48hR+Owke5L7NMmR8Ii18nuSERWz4nMCLKsB1v8lHIHqsMCxz6nHXB
 JoCyZFE8xYWO7XW2Pad5nQNQQLaf2andY7VCzgFHBxMwNqkXeCC1gjEg2w5fTlcR8RHv
 7RiEdixQwsPKOj7hqW/gpaym4Bbav2ohArXySCCzTPhyehkHd34Wr9LdV8Wj8+OUYjcl
 1P0b2zFsR07gFPWpP5KLpMCn3i3ULcjDdWLYlamK3mlgdGBP/QndtQ6rrXDpDM2RW1tB
 WbXOnDWBHP7b75nE6C0AzWF+draE26xJRy9UariL0l9vYjiQDbsvrLpbdPyoiDbNSCG3
 viWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098472; x=1797703272;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LAmtoCwgRWy0w5CRnuk5bvo/rWiCRs1vSvj053/fcPI=;
 b=uWYKf5AT/PMQFDEmChNgs5gJofOseZkembnjTz/9DiYQeGCq6ZRW0OMuOhyIW9nZCg
 ST4s5hy9SQeoLwxI7RvMChlnwdBHX7kb7cF3McJYjdFTQHBi1xZSaqUpvAcnBeg5iW2b
 896kz9V9Ba5NPRouWVXqm1DjTdLhFozE2WYOA22Rzlq38BxSbP7YGr2TBDba/kCOM33O
 CNujnarko4C9ECQfxrKOjnybeOJsNtdfwcqhDYF4Qf8MfWrpLsOudhMQp95sTtn3z/C3
 GkNCq82+GYaMMuMry3DPyP3sSwGzATov9QaT0aWhPnElOk54tO+C9yyG/VbRrcBXXyFn
 4yPQ==
X-Gm-Message-State: APuU4Z/ucIxyf4wkgxZo/uxOI6wZjilaSHWOZME9wxGtHsQ4VXbnHtYx
 Ybi12BkiOZtYQXftO43FvReOSZnjShW+IEYrFxwVADGiY4t9hOmq8AV4R02x0URe7mQ=
X-Gm-Gg: AZFdTZemsLqKCR2b9zni3IUCuBeVopqTOF6EMp1Ur7vmyR1YASiMd5maOx75QVwnFYy
 N5z9tzjGqlz6eZ4VFdPt0rLKvQRYxvMq6/0jjF1X1uBDBb3WEkmrjWqNyUGPcfBaFa61HBJBIwp
 JtCf86a9ndAfRkZNPLTRiGJjugwLVvEg0Og8h+AsX+8dw7WnFPQdRKWV1k8J7DFQ4K3FGT4Rl/2
 fM9M3I5FpNcGVTw7hjZgf4rzq9ve+tcQFSWQXUt/SZCdvZTIXUx4MDCVZV+Nt4eSAGWDdhmTUWy
 MkzX7wf5Lz59TrUJ0uIDENzpE9uz/l/9grSV/71FFAeUdptmLRu1ldW2Q+9edJonQNu4QcEU2Y2
 GdTm4bApcUAyJMsbgmiL7j0yRm8BacgrtUFTTmEBOgt//brpjitulypcDtv+TtSqQ2bmh2iBe5m
 z9KbfLcvOkZX2TlEBQuhQhD7KBEJY6Z2jf6CXmQ6HVPg6DWnKRVLuf7+PacPEnc3l6GCoGluOGH
 hH2rAVGN7VHRQop98y/KRpd+kl/GMuooSPuZz/5hTB3nFTwmmlctKbeem4p/kdWFuqQvTl5g2+n
 jJhTn1as/pAWNI9ijrf2ucweY0U1nWB/koVbsTamwFRD+0goyp+1emfkev4PK1tAYdZT2iHCX04
 HcEHh0pU/Fd2c/1wC0VGNiOdJOhVvefmEWg==
X-Received: by 2002:a05:600c:3b0a:b0:4bb:e92c:f0ec with SMTP id
 5b1f17b1804b1-4bc36892298mr31733765e9.19.1797098472033; 
 Sat, 12 Dec 2026 10:01:12 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.01.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:01:11 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 20/20] lib/igt_kmod: Add deprecation guard for gtk-doc
Date: Sat, 12 Dec 2026 17:59:51 +0000
Message-ID: <20261212175952.61212-21-lmamrikishvili01@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
References: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igt_kmod_unbind() and igt_kmod_bind() are marked "Deprecated:" in their
doc comments. Now that the igt_kmod_unbind() comment is parsed, building
docs reports "igt_kmod_unbind is deprecated in the inline comments, but
no deprecation guards were found around the declaration".

Wrap both declarations in igt_kmod.h in #ifndef IGT_DISABLE_DEPRECATED
and pass that name to gtkdoc-scan with --deprecated-guards, so gtk-doc
knows which declarations are deprecated. Nothing defines
IGT_DISABLE_DEPRECATED, so the build doesn't change.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 docs/reference/igt-gpu-tools/meson.build | 2 +-
 lib/igt_kmod.h                           | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/docs/reference/igt-gpu-tools/meson.build b/docs/reference/igt-gpu-tools/meson.build
index f52c2c2e6..ba107b442 100644
--- a/docs/reference/igt-gpu-tools/meson.build
+++ b/docs/reference/igt-gpu-tools/meson.build
@@ -74,7 +74,7 @@ gnome.gtkdoc('igt-gpu-tools',
 	     dependencies : lib_igt,
 	     install : true,
 	     main_xml : 'igt-gpu-tools-docs.xml',
-	     scan_args : '--rebuild-sections',
+	     scan_args : ['--rebuild-sections', '--deprecated-guards=IGT_DISABLE_DEPRECATED'],
 	     mkdb_args : '--output-format=xml',
 	     ignore_headers : ignore_headers,
 	     src_dir : inc_for_gtkdoc)
diff --git a/lib/igt_kmod.h b/lib/igt_kmod.h
index c32690022..350e609ec 100644
--- a/lib/igt_kmod.h
+++ b/lib/igt_kmod.h
@@ -43,9 +43,11 @@ bool igt_kmod_has_param(const char *mod_name, const char *param);
 int igt_kmod_load(const char *mod_name, const char *opts);
 int igt_kmod_unload(const char *mod_name);
 
+#ifndef IGT_DISABLE_DEPRECATED
 int igt_kmod_unbind(const char *mod_name, const char *pci_device);
 __attribute__((nonnull)) int igt_kmod_bind(const char *mod_name,
 					   const char *pci_device);
+#endif
 __attribute__((nonnull)) int igt_kmod_rebind(const char *mod_name,
 					     const char *pci_device);
 
-- 
2.53.0

