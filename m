Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992F7606A32F
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 21:40:01 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53DF410EF3E;
	Fri, 11 Dec 2026 21:40:01 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1953910EF39;
 Fri, 11 Dec 2026 21:39:01 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1812962356301836893=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/kms=5Fmultipipe=5Fmod?=
 =?utf-8?q?eset=3A_Cleanup=2C_valid_CRTC_routing=2C_partial-pipe_subtest=2C_?=
 =?utf-8?q?and_BW_fallback?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 11 Dec 2026 21:39:01 -0000
Message-ID: <179702514109.11399.11744622461753187697@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211191227.2494278-1-markyacoub@google.com>
In-Reply-To: <20261211191227.2494278-1-markyacoub@google.com>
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

--===============1812962356301836893==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/kms_multipipe_modeset: Cleanup, valid CRTC routing, partial-pipe subtest, and BW fallback
URL   : https://patchwork.freedesktop.org/series/181283/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9239_BAT -> XEIGTPW_16311_BAT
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

  * IGT: IGT_9239 -> IGTPW_16311
  * Linux: xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871 -> xe-6351-ecc545c7126d1dbdb01f3ff4049ce9045926b668

  IGTPW_16311: 16311
  IGT_9239: 9239
  xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871: 43f76444179af131f4b25b78af49ca8bcc54d871
  xe-6351-ecc545c7126d1dbdb01f3ff4049ce9045926b668: ecc545c7126d1dbdb01f3ff4049ce9045926b668

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16311/index.html

--===============1812962356301836893==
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
<tr><td><b>Series:</b></td><td>tests/kms_multipipe_modeset: Cleanup, valid CRTC routing, partial-pipe subtest, and BW fallback</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181283/">https://patchwork.freedesktop.org/series/181283/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16311/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16311/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9239_BAT -&gt; XEIGTPW_16311_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9239 -&gt; IGTPW_16311</li>
<li>Linux: xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871 -&gt; xe-6351-ecc545c7126d1dbdb01f3ff4049ce9045926b668</li>
</ul>
<p>IGTPW_16311: 16311<br />
  IGT_9239: 9239<br />
  xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871: 43f76444179af131f4b25b78af49ca8bcc54d871<br />
  xe-6351-ecc545c7126d1dbdb01f3ff4049ce9045926b668: ecc545c7126d1dbdb01f3ff4049ce9045926b668</p>

</body>
</html>

--===============1812962356301836893==--
