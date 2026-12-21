Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEED9606A333
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 21:14:56 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 880C010E1A0;
	Mon, 21 Dec 2026 21:14:56 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 668F710E1A0;
 Mon, 21 Dec 2026 21:13:46 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4492408611955244909=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_benchmarks/kms=5Fthroughput?=
 =?utf-8?q?=3A_Add_KMS_atomic_flip_throughput_benchmark_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Mon, 21 Dec 2026 21:13:46 -0000
Message-ID: <179788762641.45737.1399495064985650951@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261221203629.1586565-1-markyacoub@google.com>
In-Reply-To: <20261221203629.1586565-1-markyacoub@google.com>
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

--===============4492408611955244909==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: benchmarks/kms_throughput: Add KMS atomic flip throughput benchmark (rev2)
URL   : https://patchwork.freedesktop.org/series/182055/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9258_BAT -> XEIGTPW_16376_BAT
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

  * IGT: IGT_9258 -> IGTPW_16376

  IGTPW_16376: 16376
  IGT_9258: 9258
  xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a: 5225e9c039454a90a54581bbf9964542b4e8423a

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16376/index.html

--===============4492408611955244909==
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
<tr><td><b>Series:</b></td><td>benchmarks/kms_throughput: Add KMS atomic flip throughput benchmark (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182055/">https://patchwork.freedesktop.org/series/182055/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16376/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16376/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9258_BAT -&gt; XEIGTPW_16376_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9258 -&gt; IGTPW_16376</li>
</ul>
<p>IGTPW_16376: 16376<br />
  IGT_9258: 9258<br />
  xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a: 5225e9c039454a90a54581bbf9964542b4e8423a</p>

</body>
</html>

--===============4492408611955244909==--
