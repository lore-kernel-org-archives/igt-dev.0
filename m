Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026FE606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 04:10:12 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F5BE10E238;
	Fri, 11 Dec 2026 04:10:11 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A58F210E238;
 Fri, 11 Dec 2026 04:09:10 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2010516948497130309=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_Test_unbinding_PCI_device?=
 =?utf-8?q?_while_OA_stream_is_open_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Umesh Nerlige Ramappa" <umesh.nerlige.ramappa@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 11 Dec 2026 04:09:10 -0000
Message-ID: <179696215067.5649.8697537191789559572@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
In-Reply-To: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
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

--===============2010516948497130309==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: Test unbinding PCI device while OA stream is open (rev3)
URL   : https://patchwork.freedesktop.org/series/177301/
State : success

== Summary ==

CI Bug Log - changes from IGT_9235 -> IGTPW_16304
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16304/index.html

Participating hosts (39 -> 38)
------------------------------

  Missing    (1): bat-dg2-13 


Changes
-------

  No changes found


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9235 -> IGTPW_16304
  * Linux: CI_DRM_19715 -> CI_DRM_19716

  CI-20190529: 20190529
  CI_DRM_19715: 0147b8c90a9488056aa54a6db9f693bb82012cac @ git://anongit.freedesktop.org/gfx-ci/linux
  CI_DRM_19716: c5f4a9fa08351927e96d0fcdec14176891935475 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16304: 16304
  IGT_9235: 9235

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16304/index.html

--===============2010516948497130309==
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
<tr><td><b>Series:</b></td><td>Test unbinding PCI device while OA stream is open (rev3)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/177301/">https://patchwork.freedesktop.org/series/177301/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16304/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16304/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9235 -&gt; IGTPW_16304</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16304/index.html</p>
<h2>Participating hosts (39 -&gt; 38)</h2>
<p>Missing    (1): bat-dg2-13 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9235 -&gt; IGTPW_16304</li>
<li>Linux: CI_DRM_19715 -&gt; CI_DRM_19716</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19715: 0147b8c90a9488056aa54a6db9f693bb82012cac @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  CI_DRM_19716: c5f4a9fa08351927e96d0fcdec14176891935475 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGTPW_16304: 16304<br />
  IGT_9235: 9235</p>

</body>
</html>

--===============2010516948497130309==--
