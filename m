Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBD4606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 03:40:50 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 049E810E083;
	Thu,  3 Dec 2026 03:40:50 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C62010E6E9;
 Thu,  3 Dec 2026 03:39:51 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2710951745747314476=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/intel/kms=5Ffbcon=5Ff?=
 =?utf-8?q?bt=3A_Fix_Do_not_drop_DRM_master_in_restore=5Ffbcon=28=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Avandhica S R" <avandhica.s.r@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Thu, 03 Dec 2026 03:39:51 -0000
Message-ID: <179626919137.31096.4164070370305832914@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261203031519.998942-1-avandhica.s.r@intel.com>
In-Reply-To: <20261203031519.998942-1-avandhica.s.r@intel.com>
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2710951745747314476==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/kms_fbcon_fbt: Fix Do not drop DRM master in restore_fbcon()
URL   : https://patchwork.freedesktop.org/series/180381/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9223_BAT -> XEIGTPW_16258_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (12 -> 12)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9223 -> IGTPW_16258
  * Linux: xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4 -> xe-6284-acd75be5933b65fbec28b648d318128a8b26593a

  IGTPW_16258: 16258
  IGT_9223: 9223
  xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4: a334437751e824069fca9dde813b6d0014f9a7a4
  xe-6284-acd75be5933b65fbec28b648d318128a8b26593a: acd75be5933b65fbec28b648d318128a8b26593a

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16258/index.html

--===============2710951745747314476==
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
<tr><td><b>Series:</b></td><td>tests/intel/kms_fbcon_fbt: Fix Do not drop DRM master in restore_fbcon()</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180381/">https://patchwork.freedesktop.org/series/180381/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16258/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16258/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9223_BAT -&gt; XEIGTPW_16258_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (12 -&gt; 12)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9223 -&gt; IGTPW_16258</li>
<li>Linux: xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4 -&gt; xe-6284-acd75be5933b65fbec28b648d318128a8b26593a</li>
</ul>
<p>IGTPW_16258: 16258<br />
  IGT_9223: 9223<br />
  xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4: a334437751e824069fca9dde813b6d0014f9a7a4<br />
  xe-6284-acd75be5933b65fbec28b648d318128a8b26593a: acd75be5933b65fbec28b648d318128a8b26593a</p>

</body>
</html>

--===============2710951745747314476==--
