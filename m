Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C589606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:01:11 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2F0110E7FF;
	Fri, 18 Dec 2026 20:01:10 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29A8310E534;
 Fri, 18 Dec 2026 20:00:04 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4114192687549257792=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/kms=5Fmst=3A_Enable_m?=
 =?utf-8?q?st-suspend-read-crc_on_non-Intel_drivers?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 18 Dec 2026 20:00:04 -0000
Message-ID: <179762400416.33253.8322165790344064943@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218164323.1371258-1-markyacoub@google.com>
In-Reply-To: <20261218164323.1371258-1-markyacoub@google.com>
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

--===============4114192687549257792==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/kms_mst: Enable mst-suspend-read-crc on non-Intel drivers
URL   : https://patchwork.freedesktop.org/series/182196/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9252_BAT -> XEIGTPW_16364_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9252 -> IGTPW_16364

  IGTPW_16364: 16364
  IGT_9252: 9252
  xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16364/index.html

--===============4114192687549257792==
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
<tr><td><b>Series:</b></td><td>tests/kms_mst: Enable mst-suspend-read-crc on non-Intel drivers</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182196/">https://patchwork.freedesktop.org/series/182196/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16364/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16364/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9252_BAT -&gt; XEIGTPW_16364_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9252 -&gt; IGTPW_16364</li>
</ul>
<p>IGTPW_16364: 16364<br />
  IGT_9252: 9252<br />
  xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8</p>

</body>
</html>

--===============4114192687549257792==--
