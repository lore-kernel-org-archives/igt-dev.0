Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74CE606A32C
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:08:47 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FDD510F797;
	Mon, 14 Dec 2026 16:08:47 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CB2910F796;
 Mon, 14 Dec 2026 16:07:44 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2403390959171763809=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_Add_BO_Allocation_and_VM_Bi?=
 =?utf-8?q?nd_stress_infra?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Sobin Thomas" <sobin.thomas@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Mon, 14 Dec 2026 16:07:44 -0000
Message-ID: <179726446443.8708.631290496549040099@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214081815.801485-1-sobin.thomas@intel.com>
In-Reply-To: <20261214081815.801485-1-sobin.thomas@intel.com>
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

--===============2403390959171763809==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: Add BO Allocation and VM Bind stress infra
URL   : https://patchwork.freedesktop.org/series/181431/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9241_BAT -> XEIGTPW_16322_BAT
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

  * IGT: IGT_9241 -> IGTPW_16322
  * Linux: xe-6362-00d0aa8acb7caedd407e7d6ddcd7981e9c75944a -> xe-6363-5c9cb59de7ead3d210b5670a2bf39e9e81140a18

  IGTPW_16322: 16322
  IGT_9241: 9241
  xe-6362-00d0aa8acb7caedd407e7d6ddcd7981e9c75944a: 00d0aa8acb7caedd407e7d6ddcd7981e9c75944a
  xe-6363-5c9cb59de7ead3d210b5670a2bf39e9e81140a18: 5c9cb59de7ead3d210b5670a2bf39e9e81140a18

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16322/index.html

--===============2403390959171763809==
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
<tr><td><b>Series:</b></td><td>Add BO Allocation and VM Bind stress infra</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181431/">https://patchwork.freedesktop.org/series/181431/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16322/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16322/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9241_BAT -&gt; XEIGTPW_16322_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9241 -&gt; IGTPW_16322</li>
<li>Linux: xe-6362-00d0aa8acb7caedd407e7d6ddcd7981e9c75944a -&gt; xe-6363-5c9cb59de7ead3d210b5670a2bf39e9e81140a18</li>
</ul>
<p>IGTPW_16322: 16322<br />
  IGT_9241: 9241<br />
  xe-6362-00d0aa8acb7caedd407e7d6ddcd7981e9c75944a: 00d0aa8acb7caedd407e7d6ddcd7981e9c75944a<br />
  xe-6363-5c9cb59de7ead3d210b5670a2bf39e9e81140a18: 5c9cb59de7ead3d210b5670a2bf39e9e81140a18</p>

</body>
</html>

--===============2403390959171763809==--
