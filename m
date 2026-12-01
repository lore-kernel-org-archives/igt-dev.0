Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07596606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 00:52:54 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D60710E078;
	Tue,  1 Dec 2026 00:52:53 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC48E10E088;
 Tue,  1 Dec 2026 00:51:55 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============6358687711604166132=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_kms=5Fwriteback=3A_Synchron?=
 =?utf-8?q?ize_writeback_and_test_CRC_continuity_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Aditya Tipre" <tipreaditya@gmail.com>
Cc: igt-dev@lists.freedesktop.org
Date: Tue, 01 Dec 2026 00:51:55 -0000
Message-ID: <179608631582.14462.236262862416665689@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261129180700.89278-1-tipreaditya@gmail.com>
In-Reply-To: <20261129180700.89278-1-tipreaditya@gmail.com>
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

--===============6358687711604166132==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: kms_writeback: Synchronize writeback and test CRC continuity (rev2)
URL   : https://patchwork.freedesktop.org/series/179961/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9220_BAT -> XEIGTPW_16242_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (14 -> 15)
------------------------------

  Additional (1): bat-bmg-3 

Known issues
------------

  Here are the changes found in XEIGTPW_16242_BAT that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@core_hotunplug@unbind-rebind:
    - bat-bmg-2:          [PASS][1] -> [ABORT][2] ([Intel XE#9841])
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9220/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16242/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html

  * igt@xe_peer2peer@read@read-gpua-vram01-gpub-system-p2p:
    - bat-bmg-3:          NOTRUN -> [SKIP][3] ([Intel XE#6566]) +3 other tests skip
   [3]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16242/bat-bmg-3/igt@xe_peer2peer@read@read-gpua-vram01-gpub-system-p2p.html

  
  [Intel XE#6566]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6566
  [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841


Build changes
-------------

  * IGT: IGT_9220 -> IGTPW_16242
  * Linux: xe-6267-fcf3d055e92824c5a7a05dcd1d063fdf0477da9c -> xe-6268-b1dba423f4b9cff12b57116be25b4fcf182943ec

  IGTPW_16242: 16242
  IGT_9220: 9220
  xe-6267-fcf3d055e92824c5a7a05dcd1d063fdf0477da9c: fcf3d055e92824c5a7a05dcd1d063fdf0477da9c
  xe-6268-b1dba423f4b9cff12b57116be25b4fcf182943ec: b1dba423f4b9cff12b57116be25b4fcf182943ec

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16242/index.html

--===============6358687711604166132==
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
<tr><td><b>Series:</b></td><td>kms_writeback: Synchronize writeback and test CRC continuity (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/179961/">https://patchwork.freedesktop.org/series/179961/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16242/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16242/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9220_BAT -&gt; XEIGTPW_16242_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (14 -&gt; 15)</h2>
<p>Additional (1): bat-bmg-3 </p>
<h2>Known issues</h2>
<p>Here are the changes found in XEIGTPW_16242_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>
<p>igt@core_hotunplug@unbind-rebind:</p>
<ul>
<li>bat-bmg-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9220/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16242/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841">Intel XE#9841</a>)</li>
</ul>
</li>
<li>
<p>igt@xe_peer2peer@read@read-gpua-vram01-gpub-system-p2p:</p>
<ul>
<li>bat-bmg-3:          NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16242/bat-bmg-3/igt@xe_peer2peer@read@read-gpua-vram01-gpub-system-p2p.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/6566">Intel XE#6566</a>) +3 other tests skip</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9220 -&gt; IGTPW_16242</li>
<li>Linux: xe-6267-fcf3d055e92824c5a7a05dcd1d063fdf0477da9c -&gt; xe-6268-b1dba423f4b9cff12b57116be25b4fcf182943ec</li>
</ul>
<p>IGTPW_16242: 16242<br />
  IGT_9220: 9220<br />
  xe-6267-fcf3d055e92824c5a7a05dcd1d063fdf0477da9c: fcf3d055e92824c5a7a05dcd1d063fdf0477da9c<br />
  xe-6268-b1dba423f4b9cff12b57116be25b4fcf182943ec: b1dba423f4b9cff12b57116be25b4fcf182943ec</p>

</body>
</html>

--===============6358687711604166132==--
