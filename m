Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B4E606A32D
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 13:22:09 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0E1B10E3F0;
	Wed,  2 Dec 2026 13:22:09 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87BDA10E41D;
 Wed,  2 Dec 2026 13:21:07 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1479926405573995284=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/intel/gem=5Fuserptr?=
 =?utf-8?q?=5Fblits=3A_Prevent_skips_and_failures_in_the_test?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Krzysztof Karas" <krzysztof.karas@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Wed, 02 Dec 2026 13:21:07 -0000
Message-ID: <179621766754.26015.14014939664765990601@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261202100746.785372-1-krzysztof.karas@intel.com>
In-Reply-To: <20261202100746.785372-1-krzysztof.karas@intel.com>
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

--===============1479926405573995284==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/gem_userptr_blits: Prevent skips and failures in the test
URL   : https://patchwork.freedesktop.org/series/180273/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9221_BAT -> XEIGTPW_16252_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (14 -> 12)
------------------------------

  Missing    (2): bat-bmg-vm bat-ptl-vm 

Known issues
------------

  Here are the changes found in XEIGTPW_16252_BAT that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@core_hotunplug@unbind-rebind:
    - bat-bmg-1:          [PASS][1] -> [ABORT][2] ([Intel XE#9841])
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9221/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16252/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html

  
  [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841


Build changes
-------------

  * IGT: IGT_9221 -> IGTPW_16252
  * Linux: xe-6273-84c2801ba68c91f613802f666010676d07847116 -> xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af

  IGTPW_16252: 16252
  IGT_9221: 9221
  xe-6273-84c2801ba68c91f613802f666010676d07847116: 84c2801ba68c91f613802f666010676d07847116
  xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af: f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16252/index.html

--===============1479926405573995284==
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
<tr><td><b>Series:</b></td><td>tests/intel/gem_userptr_blits: Prevent skips and failures in the test</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180273/">https://patchwork.freedesktop.org/series/180273/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16252/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16252/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9221_BAT -&gt; XEIGTPW_16252_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (14 -&gt; 12)</h2>
<p>Missing    (2): bat-bmg-vm bat-ptl-vm </p>
<h2>Known issues</h2>
<p>Here are the changes found in XEIGTPW_16252_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>igt@core_hotunplug@unbind-rebind:<ul>
<li>bat-bmg-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9221/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16252/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841">Intel XE#9841</a>)</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9221 -&gt; IGTPW_16252</li>
<li>Linux: xe-6273-84c2801ba68c91f613802f666010676d07847116 -&gt; xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af</li>
</ul>
<p>IGTPW_16252: 16252<br />
  IGT_9221: 9221<br />
  xe-6273-84c2801ba68c91f613802f666010676d07847116: 84c2801ba68c91f613802f666010676d07847116<br />
  xe-6278-f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af: f3d42599b0d5ff1026ecf893970c3c7a9aa5a1af</p>

</body>
</html>

--===============1479926405573995284==--
