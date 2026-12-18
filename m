Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208E3606A6BE
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:13 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A75D10EB64;
	Fri, 18 Dec 2026 23:07:12 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C3FA10F273;
 Fri, 18 Dec 2026 23:06:06 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============3524303301892771235=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_tests/unigraf/unigraf=5Fl?=
 =?utf-8?q?t=3A_Fix_mode_lifetime=2C_init_order=2C_and_output_enable?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 18 Dec 2026 23:06:06 -0000
Message-ID: <179763516602.33553.7825613326817845586@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218182024.3622464-1-markyacoub@google.com>
In-Reply-To: <20261218182024.3622464-1-markyacoub@google.com>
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

--===============3524303301892771235==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/unigraf/unigraf_lt: Fix mode lifetime, init order, and output enable
URL   : https://patchwork.freedesktop.org/series/182212/
State : success

== Summary ==

CI Bug Log - changes from IGT_9252 -> IGTPW_16368
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16368/index.html

Participating hosts (40 -> 37)
------------------------------

  Missing    (3): fi-kbl-7567u bat-dg2-13 bat-adls-6 

Known issues
------------

  Here are the changes found in IGTPW_16368 that come from known issues:

### IGT changes ###

#### Possible fixes ####

  * igt@vgem_basic@unload:
    - bat-rpls-4:         [DMESG-WARN][1] ([i915#13400]) -> [PASS][2]
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9252/bat-rpls-4/igt@vgem_basic@unload.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16368/bat-rpls-4/igt@vgem_basic@unload.html

  
  [i915#13400]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9252 -> IGTPW_16368
  * Linux: CI_DRM_19778 -> CI_DRM_19779

  CI-20190529: 20190529
  CI_DRM_19778: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8 @ git://anongit.freedesktop.org/gfx-ci/linux
  CI_DRM_19779: ae46fdec204ce81db4b9900f782c320dbf833162 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16368: 16368
  IGT_9252: 9252

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16368/index.html

--===============3524303301892771235==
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
<tr><td><b>Series:</b></td><td>tests/unigraf/unigraf_lt: Fix mode lifetime, init order, and output enable</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182212/">https://patchwork.freedesktop.org/series/182212/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16368/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16368/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9252 -&gt; IGTPW_16368</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16368/index.html</p>
<h2>Participating hosts (40 -&gt; 37)</h2>
<p>Missing    (3): fi-kbl-7567u bat-dg2-13 bat-adls-6 </p>
<h2>Known issues</h2>
<p>Here are the changes found in IGTPW_16368 that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Possible fixes</h4>
<ul>
<li>igt@vgem_basic@unload:<ul>
<li>bat-rpls-4:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9252/bat-rpls-4/igt@vgem_basic@unload.html">DMESG-WARN</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400">i915#13400</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16368/bat-rpls-4/igt@vgem_basic@unload.html">PASS</a></li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9252 -&gt; IGTPW_16368</li>
<li>Linux: CI_DRM_19778 -&gt; CI_DRM_19779</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19778: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  CI_DRM_19779: ae46fdec204ce81db4b9900f782c320dbf833162 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGTPW_16368: 16368<br />
  IGT_9252: 9252</p>

</body>
</html>

--===============3524303301892771235==--
