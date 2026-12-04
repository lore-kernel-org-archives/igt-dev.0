Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED12606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 00:36:23 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 506E310E133;
	Fri,  4 Dec 2026 00:36:23 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F044D10E133;
 Fri,  4 Dec 2026 00:35:24 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4410208287964438800=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/intel-ci=3A_Update_VF?=
 =?utf-8?q?_and_VM_blocklists_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jakub Kolakowski" <jakub1.kolakowski@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 04 Dec 2026 00:35:24 -0000
Message-ID: <179634452497.38463.13310440873810395766@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261203165759.1289743-1-jakub1.kolakowski@intel.com>
In-Reply-To: <20261203165759.1289743-1-jakub1.kolakowski@intel.com>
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

--===============4410208287964438800==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel-ci: Update VF and VM blocklists (rev3)
URL   : https://patchwork.freedesktop.org/series/166584/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9224_BAT -> XEIGTPW_16262_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (13 -> 12)
------------------------------

  Missing    (1): bat-ptl-1 


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9224 -> IGTPW_16262
  * Linux: xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5 -> xe-6293-f9b8124c80c95744f0510148991dab1a3befffab

  IGTPW_16262: 16262
  IGT_9224: 9224
  xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5: f360b5218783450630793ca7a462fdcff2dfd2e5
  xe-6293-f9b8124c80c95744f0510148991dab1a3befffab: f9b8124c80c95744f0510148991dab1a3befffab

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16262/index.html

--===============4410208287964438800==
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
<tr><td><b>Series:</b></td><td>tests/intel-ci: Update VF and VM blocklists (rev3)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/166584/">https://patchwork.freedesktop.org/series/166584/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16262/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16262/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9224_BAT -&gt; XEIGTPW_16262_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 12)</h2>
<p>Missing    (1): bat-ptl-1 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9224 -&gt; IGTPW_16262</li>
<li>Linux: xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5 -&gt; xe-6293-f9b8124c80c95744f0510148991dab1a3befffab</li>
</ul>
<p>IGTPW_16262: 16262<br />
  IGT_9224: 9224<br />
  xe-6291-f360b5218783450630793ca7a462fdcff2dfd2e5: f360b5218783450630793ca7a462fdcff2dfd2e5<br />
  xe-6293-f9b8124c80c95744f0510148991dab1a3befffab: f9b8124c80c95744f0510148991dab1a3befffab</p>

</body>
</html>

--===============4410208287964438800==--
