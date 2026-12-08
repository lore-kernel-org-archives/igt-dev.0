Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D86606A32F
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 03:45:06 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D7EB10E688;
	Tue,  8 Dec 2026 03:45:06 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A7D410E688;
 Tue,  8 Dec 2026 03:44:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_Fi=2ECI=2EBUILD=3A_failure_for_tests/kms=5Fplane=5Fcurso?=
 =?utf-8?q?r=3A_add_native_cursor_test_with_multiple_overlays_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Li, Yuling" <yuling.li@amd.com>
Cc: igt-dev@lists.freedesktop.org
Date: Tue, 08 Dec 2026 03:44:05 -0000
Message-ID: <179670144549.1027.14868897714547298783@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261120073049.91138-1-Yuling.Li@amd.com>
In-Reply-To: <20261120073049.91138-1-Yuling.Li@amd.com>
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
Reply-To: igt-dev@lists.freedesktop.org
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: tests/kms_plane_cursor: add native cursor test with multiple overlays (rev3)
URL   : https://patchwork.freedesktop.org/series/179205/
State : failure

== Summary ==

Applying: tests/kms_plane_cursor: add native cursor test with multiple overlays
Using index info to reconstruct a base tree...
Patch failed at 0001 tests/kms_plane_cursor: add native cursor test with multiple overlays
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".


