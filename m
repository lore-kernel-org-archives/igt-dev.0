Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A911B606A323
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 22:59:21 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E28710E8D5;
	Wed,  9 Dec 2026 22:59:21 +0000 (UTC)
Received: from a7b790ad6564 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F16F910E8D5;
 Wed,  9 Dec 2026 22:58:20 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============5970069320514934860=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_tests/kms=5Fproperties=3A?=
 =?utf-8?q?_Pass_tests=5Bi=5D=2Eatomic_instead_of_tests-=3Eatomic?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Wed, 09 Dec 2026 22:58:20 -0000
Message-ID: <179685710098.4226.13671854431678429483@a7b790ad6564>
X-Patchwork-Hint: ignore
References: <20261208195503.975381-1-markyacoub@google.com>
In-Reply-To: <20261208195503.975381-1-markyacoub@google.com>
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

--===============5970069320514934860==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/kms_properties: Pass tests[i].atomic instead of tests->atomic
URL   : https://patchwork.freedesktop.org/series/180909/
State : success

== Summary ==

CI Bug Log - changes from IGT_9232 -> IGTPW_16287
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16287/index.html

Participating hosts (40 -> 38)
------------------------------

  Missing    (2): bat-dg2-13 bat-adls-6 


Changes
-------

  No changes found


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9232 -> IGTPW_16287
  * Linux: CI_DRM_19704 -> CI_DRM_19705

  CI-20190529: 20190529
  CI_DRM_19704: b841fa3ee2ecdcd28da10327e886c22058464112 @ git://anongit.freedesktop.org/gfx-ci/linux
  CI_DRM_19705: 04d06b37890b6a0d5bd6f77c84c9d6b30c1c99d0 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16287: 16287
  IGT_9232: 9232

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16287/index.html

--===============5970069320514934860==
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
<tr><td><b>Series:</b></td><td>tests/kms_properties: Pass tests[i].atomic instead of tests-&gt;atomic</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180909/">https://patchwork.freedesktop.org/series/180909/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16287/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16287/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9232 -&gt; IGTPW_16287</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16287/index.html</p>
<h2>Participating hosts (40 -&gt; 38)</h2>
<p>Missing    (2): bat-dg2-13 bat-adls-6 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9232 -&gt; IGTPW_16287</li>
<li>Linux: CI_DRM_19704 -&gt; CI_DRM_19705</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19704: b841fa3ee2ecdcd28da10327e886c22058464112 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  CI_DRM_19705: 04d06b37890b6a0d5bd6f77c84c9d6b30c1c99d0 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGTPW_16287: 16287<br />
  IGT_9232: 9232</p>

</body>
</html>

--===============5970069320514934860==--
