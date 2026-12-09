Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498F0606A338
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 02:45:00 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E216310E0A1;
	Wed,  9 Dec 2026 02:44:59 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DA5210E0A1;
 Wed,  9 Dec 2026 02:43:58 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============0922859772887175620=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_amdgpu_CRIU_igts?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Tvrtko Ursulin" <tvrtko.ursulin@igalia.com>
Cc: igt-dev@lists.freedesktop.org
Date: Wed, 09 Dec 2026 02:43:58 -0000
Message-ID: <179678423863.8027.15084587628118412686@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208151818.40598-1-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261208151818.40598-1-tvrtko.ursulin@igalia.com>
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

--===============0922859772887175620==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: amdgpu CRIU igts
URL   : https://patchwork.freedesktop.org/series/180810/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9230_BAT -> XEIGTPW_16284_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (14 -> 14)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9230 -> IGTPW_16284
  * Linux: xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18 -> xe-6326-9a127e5ca2e96a49838dc1ee8fd35f65976f4a97

  IGTPW_16284: 16284
  IGT_9230: 9230
  xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18: 4facfa2aafd88f63ccce935155178fe247d44e18
  xe-6326-9a127e5ca2e96a49838dc1ee8fd35f65976f4a97: 9a127e5ca2e96a49838dc1ee8fd35f65976f4a97

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16284/index.html

--===============0922859772887175620==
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
<tr><td><b>Series:</b></td><td>amdgpu CRIU igts</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180810/">https://patchwork.freedesktop.org/series/180810/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16284/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16284/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9230_BAT -&gt; XEIGTPW_16284_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (14 -&gt; 14)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9230 -&gt; IGTPW_16284</li>
<li>Linux: xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18 -&gt; xe-6326-9a127e5ca2e96a49838dc1ee8fd35f65976f4a97</li>
</ul>
<p>IGTPW_16284: 16284<br />
  IGT_9230: 9230<br />
  xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18: 4facfa2aafd88f63ccce935155178fe247d44e18<br />
  xe-6326-9a127e5ca2e96a49838dc1ee8fd35f65976f4a97: 9a127e5ca2e96a49838dc1ee8fd35f65976f4a97</p>

</body>
</html>

--===============0922859772887175620==--
