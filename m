Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E61606A322
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 20:33:11 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 792A410E4DB;
	Wed,  2 Dec 2026 20:33:11 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8719110E092;
 Wed,  2 Dec 2026 20:32:07 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1679246953270526687=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/intel/xe=5Fwedged=3A_?=
 =?utf-8?q?Fix_DEVPATH_check_for_cold-reset_wedge?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Sk Anirban" <sk.anirban@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Wed, 02 Dec 2026 20:32:07 -0000
Message-ID: <179624352754.28603.17581998511454138367@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261202115748.775971-2-sk.anirban@intel.com>
In-Reply-To: <20261202115748.775971-2-sk.anirban@intel.com>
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

--===============1679246953270526687==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/xe_wedged: Fix DEVPATH check for cold-reset wedge
URL   : https://patchwork.freedesktop.org/series/180297/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9223_BAT -> XEIGTPW_16254_BAT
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

  * IGT: IGT_9223 -> IGTPW_16254
  * Linux: xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4 -> xe-6280-af70af59311686edd6a26f0d7c798f7453b014b5

  IGTPW_16254: 16254
  IGT_9223: 9223
  xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4: a334437751e824069fca9dde813b6d0014f9a7a4
  xe-6280-af70af59311686edd6a26f0d7c798f7453b014b5: af70af59311686edd6a26f0d7c798f7453b014b5

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16254/index.html

--===============1679246953270526687==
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
<tr><td><b>Series:</b></td><td>tests/intel/xe_wedged: Fix DEVPATH check for cold-reset wedge</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180297/">https://patchwork.freedesktop.org/series/180297/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16254/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16254/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9223_BAT -&gt; XEIGTPW_16254_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (12 -&gt; 12)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9223 -&gt; IGTPW_16254</li>
<li>Linux: xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4 -&gt; xe-6280-af70af59311686edd6a26f0d7c798f7453b014b5</li>
</ul>
<p>IGTPW_16254: 16254<br />
  IGT_9223: 9223<br />
  xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4: a334437751e824069fca9dde813b6d0014f9a7a4<br />
  xe-6280-af70af59311686edd6a26f0d7c798f7453b014b5: af70af59311686edd6a26f0d7c798f7453b014b5</p>

</body>
</html>

--===============1679246953270526687==--
