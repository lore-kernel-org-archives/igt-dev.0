Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF57606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 20:22:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26DEB10E871;
	Fri, 11 Dec 2026 20:22:16 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29F0910E871;
 Fri, 11 Dec 2026 20:21:14 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4999495579464681334=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/kms=5Fplane=5Flowres?=
 =?utf-8?q?=3A_Fix_non-Intel_plane_selection_and_FB_leak_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 11 Dec 2026 20:21:14 -0000
Message-ID: <179702047416.11152.17577920578680558243@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211190623.2436529-1-markyacoub@google.com>
In-Reply-To: <20261211190623.2436529-1-markyacoub@google.com>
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

--===============4999495579464681334==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/kms_plane_lowres: Fix non-Intel plane selection and FB leak (rev2)
URL   : https://patchwork.freedesktop.org/series/181144/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9238_BAT -> XEIGTPW_16310_BAT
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

  * IGT: IGT_9238 -> IGTPW_16310
  * Linux: xe-6349-45ae4867a164093be3c14b5840f01bb833481f83 -> xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871

  IGTPW_16310: 16310
  IGT_9238: 9238
  xe-6349-45ae4867a164093be3c14b5840f01bb833481f83: 45ae4867a164093be3c14b5840f01bb833481f83
  xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871: 43f76444179af131f4b25b78af49ca8bcc54d871

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16310/index.html

--===============4999495579464681334==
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
<tr><td><b>Series:</b></td><td>tests/kms_plane_lowres: Fix non-Intel plane selection and FB leak (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181144/">https://patchwork.freedesktop.org/series/181144/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16310/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16310/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9238_BAT -&gt; XEIGTPW_16310_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9238 -&gt; IGTPW_16310</li>
<li>Linux: xe-6349-45ae4867a164093be3c14b5840f01bb833481f83 -&gt; xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871</li>
</ul>
<p>IGTPW_16310: 16310<br />
  IGT_9238: 9238<br />
  xe-6349-45ae4867a164093be3c14b5840f01bb833481f83: 45ae4867a164093be3c14b5840f01bb833481f83<br />
  xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871: 43f76444179af131f4b25b78af49ca8bcc54d871</p>

</body>
</html>

--===============4999495579464681334==--
