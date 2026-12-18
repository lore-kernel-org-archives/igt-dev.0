Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DCA606A683
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:35:37 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5047A113887;
	Fri, 18 Dec 2026 16:35:37 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FB4C10E751;
 Fri, 18 Dec 2026 16:27:54 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============9021931411896874285=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/amdgpu=3A_add_amd=5Fd?=
 =?utf-8?q?m=5Fcommit=5Forder_test?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Alan Liu" <haoping.liu@amd.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 18 Dec 2026 16:27:54 -0000
Message-ID: <179761127458.31296.401254534907429262@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218005954.4724-1-haoping.liu@amd.com>
In-Reply-To: <20261218005954.4724-1-haoping.liu@amd.com>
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

--===============9021931411896874285==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/amdgpu: add amd_dm_commit_order test
URL   : https://patchwork.freedesktop.org/series/182115/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9251_BAT -> XEIGTPW_16359_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts

New tests
---------

  New tests have been introduced between XEIGT_9251_BAT and XEIGTPW_16359_BAT:

### New IGT tests (1) ###

  * igt@sriov_basic@enable-vfs-autoprobe-on:
    - Statuses : 10 pass(s) 2 skip(s)
    - Exec time: [0.0, 2.42] s

  


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9251 -> IGTPW_16359
  * Linux: xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e -> xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8

  IGTPW_16359: 16359
  IGT_9251: 9251
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e
  xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16359/index.html

--===============9021931411896874285==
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
<tr><td><b>Series:</b></td><td>tests/amdgpu: add amd_dm_commit_order test</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182115/">https://patchwork.freedesktop.org/series/182115/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16359/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16359/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9251_BAT -&gt; XEIGTPW_16359_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>New tests</h2>
<p>New tests have been introduced between XEIGT_9251_BAT and XEIGTPW_16359_BAT:</p>
<h3>New IGT tests (1)</h3>
<ul>
<li>igt@sriov_basic@enable-vfs-autoprobe-on:<ul>
<li>Statuses : 10 pass(s) 2 skip(s)</li>
<li>Exec time: [0.0, 2.42] s</li>
</ul>
</li>
</ul>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9251 -&gt; IGTPW_16359</li>
<li>Linux: xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e -&gt; xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8</li>
</ul>
<p>IGTPW_16359: 16359<br />
  IGT_9251: 9251<br />
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e<br />
  xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8</p>

</body>
</html>

--===============9021931411896874285==--
