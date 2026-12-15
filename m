Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E053606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:20:44 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6E5A10E4A8;
	Tue, 15 Dec 2026 11:20:43 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CBD710E4A8;
 Tue, 15 Dec 2026 11:19:42 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============0625731468680908497=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_lib=3A_Add_dependency_free_?=
 =?utf-8?q?igt=5Fmacros=2Eh_for_ARRAY=5FSIZE=28=29_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Tue, 15 Dec 2026 11:19:42 -0000
Message-ID: <179733358230.523.13226015059931843502@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
In-Reply-To: <cover.1797328495.git.sebastian.brzezinka@intel.com>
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

--===============0625731468680908497==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: lib: Add dependency free igt_macros.h for ARRAY_SIZE() (rev2)
URL   : https://patchwork.freedesktop.org/series/181121/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9244_BAT -> XEIGTPW_16326_BAT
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

  * IGT: IGT_9244 -> IGTPW_16326
  * Linux: xe-6370-785c2eab09bda3c2fa6d8c55d757639133f21eac -> xe-6373-2adb902e67553993bad547b974bdb8c868554055

  IGTPW_16326: 16326
  IGT_9244: 9244
  xe-6370-785c2eab09bda3c2fa6d8c55d757639133f21eac: 785c2eab09bda3c2fa6d8c55d757639133f21eac
  xe-6373-2adb902e67553993bad547b974bdb8c868554055: 2adb902e67553993bad547b974bdb8c868554055

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16326/index.html

--===============0625731468680908497==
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
<tr><td><b>Series:</b></td><td>lib: Add dependency free igt_macros.h for ARRAY_SIZE() (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181121/">https://patchwork.freedesktop.org/series/181121/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16326/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16326/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9244_BAT -&gt; XEIGTPW_16326_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 13)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9244 -&gt; IGTPW_16326</li>
<li>Linux: xe-6370-785c2eab09bda3c2fa6d8c55d757639133f21eac -&gt; xe-6373-2adb902e67553993bad547b974bdb8c868554055</li>
</ul>
<p>IGTPW_16326: 16326<br />
  IGT_9244: 9244<br />
  xe-6370-785c2eab09bda3c2fa6d8c55d757639133f21eac: 785c2eab09bda3c2fa6d8c55d757639133f21eac<br />
  xe-6373-2adb902e67553993bad547b974bdb8c868554055: 2adb902e67553993bad547b974bdb8c868554055</p>

</body>
</html>

--===============0625731468680908497==--
