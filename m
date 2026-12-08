Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40590606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 06:33:39 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7DBF10EAB1;
	Tue,  8 Dec 2026 06:33:38 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C62DF10F127;
 Tue,  8 Dec 2026 06:32:37 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============3100633142610137197=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/kms=5Fvrr=3A_Add_full?=
 =?utf-8?q?-range_refresh_rate_testing_=28rev5=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Lee Shawn C" <shawn.c.lee@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Tue, 08 Dec 2026 06:32:37 -0000
Message-ID: <179671155780.1678.5264071389932904803@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208024723.1497959-1-shawn.c.lee@intel.com>
In-Reply-To: <20261208024723.1497959-1-shawn.c.lee@intel.com>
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

--===============3100633142610137197==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/kms_vrr: Add full-range refresh rate testing (rev5)
URL   : https://patchwork.freedesktop.org/series/167747/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9229_BAT -> XEIGTPW_16279_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (13 -> 13)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9229 -> IGTPW_16279
  * Linux: xe-6310-bd69f8650be4b54cabdf96ffd72ed1c3c73d967b -> xe-6314-7564712b474768644ae158b3379cfab6ab376e0e

  IGTPW_16279: 16279
  IGT_9229: 9229
  xe-6310-bd69f8650be4b54cabdf96ffd72ed1c3c73d967b: bd69f8650be4b54cabdf96ffd72ed1c3c73d967b
  xe-6314-7564712b474768644ae158b3379cfab6ab376e0e: 7564712b474768644ae158b3379cfab6ab376e0e

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16279/index.html

--===============3100633142610137197==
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
<tr><td><b>Series:</b></td><td>tests/kms_vrr: Add full-range refresh rate testing (rev5)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/167747/">https://patchwork.freedesktop.org/series/167747/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16279/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16279/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9229_BAT -&gt; XEIGTPW_16279_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 13)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9229 -&gt; IGTPW_16279</li>
<li>Linux: xe-6310-bd69f8650be4b54cabdf96ffd72ed1c3c73d967b -&gt; xe-6314-7564712b474768644ae158b3379cfab6ab376e0e</li>
</ul>
<p>IGTPW_16279: 16279<br />
  IGT_9229: 9229<br />
  xe-6310-bd69f8650be4b54cabdf96ffd72ed1c3c73d967b: bd69f8650be4b54cabdf96ffd72ed1c3c73d967b<br />
  xe-6314-7564712b474768644ae158b3379cfab6ab376e0e: 7564712b474768644ae158b3379cfab6ab376e0e</p>

</body>
</html>

--===============3100633142610137197==--
