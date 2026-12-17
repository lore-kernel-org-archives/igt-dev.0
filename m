Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2601D606A331
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 04:59:15 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE04410E559;
	Thu, 17 Dec 2026 04:59:14 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82BD410FF32;
 Thu, 17 Dec 2026 04:58:11 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4679533547161848457=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_tests/intel/xe=5Fexec=5Fs?=
 =?utf-8?q?ystem=5Fallocator=3A_Fix_mem/file_leakage_in_backed?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Thu, 17 Dec 2026 04:58:11 -0000
Message-ID: <179748349152.16976.14407166026900388608@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261216181712.1447858-2-zbigniew.kempczynski@intel.com>
In-Reply-To: <20261216181712.1447858-2-zbigniew.kempczynski@intel.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4679533547161848457==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/xe_exec_system_allocator: Fix mem/file leakage in backed
URL   : https://patchwork.freedesktop.org/series/181870/
State : success

== Summary ==

CI Bug Log - changes from IGT_9248 -> IGTPW_16343
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16343/index.html

Participating hosts (40 -> 37)
------------------------------

  Missing    (3): bat-dg2-13 fi-kbl-x1275 fi-ivb-3770 


Changes
-------

  No changes found


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9248 -> IGTPW_16343
  * Linux: CI_DRM_19760 -> CI_DRM_19766

  CI-20190529: 20190529
  CI_DRM_19760: 28c99edb8b3f9605c3f094523b09a2b2c20dbcfe @ git://anongit.freedesktop.org/gfx-ci/linux
  CI_DRM_19766: 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16343: 16343
  IGT_9248: 9248

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16343/index.html

--===============4679533547161848457==
Content-Type: text/html; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
 <head>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
  <title>Project List - Patchwork</title>
  <style id="css-table-select" type="text/css">
   td { padding: 2pt; }
  </style>
</head>
<body>


<b>Patch Details</b>
<table>
<tr><td><b>Series:</b></td><td>tests/intel/xe_exec_system_allocator: Fix mem/file leakage in backed</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181870/">https://patchwork.freedesktop.org/series/181870/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16343/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16343/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9248 -&gt; IGTPW_16343</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16343/index.html</p>
<h2>Participating hosts (40 -&gt; 37)</h2>
<p>Missing    (3): bat-dg2-13 fi-kbl-x1275 fi-ivb-3770 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9248 -&gt; IGTPW_16343</li>
<li>Linux: CI_DRM_19760 -&gt; CI_DRM_19766</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19760: 28c99edb8b3f9605c3f094523b09a2b2c20dbcfe @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  CI_DRM_19766: 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGTPW_16343: 16343<br />
  IGT_9248: 9248</p>

</body>
</html>

--===============4679533547161848457==--
