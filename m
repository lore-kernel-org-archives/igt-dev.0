Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38D5606A336
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:46:51 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB3B310FD85;
	Tue, 15 Dec 2026 10:46:51 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F108110FD74;
 Tue, 15 Dec 2026 10:45:46 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7690681767971749791=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/intel/xe=5Fexec=5Fsys?=
 =?utf-8?q?tem=5Fallocator=3A_Split_evict_VRAM_per_tile=2C_not_per_GT?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Nitin Gote" <nitin.r.gote@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Tue, 15 Dec 2026 10:45:46 -0000
Message-ID: <179733154697.147.15121960392878136583@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261215093333.2246868-2-nitin.r.gote@intel.com>
In-Reply-To: <20261215093333.2246868-2-nitin.r.gote@intel.com>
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

--===============7690681767971749791==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/xe_exec_system_allocator: Split evict VRAM per tile, not per GT
URL   : https://patchwork.freedesktop.org/series/181633/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9244_BAT -> XEIGTPW_16325_BAT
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

  * IGT: IGT_9244 -> IGTPW_16325
  * Linux: xe-6370-785c2eab09bda3c2fa6d8c55d757639133f21eac -> xe-6373-2adb902e67553993bad547b974bdb8c868554055

  IGTPW_16325: 16325
  IGT_9244: 9244
  xe-6370-785c2eab09bda3c2fa6d8c55d757639133f21eac: 785c2eab09bda3c2fa6d8c55d757639133f21eac
  xe-6373-2adb902e67553993bad547b974bdb8c868554055: 2adb902e67553993bad547b974bdb8c868554055

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16325/index.html

--===============7690681767971749791==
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
<tr><td><b>Series:</b></td><td>tests/intel/xe_exec_system_allocator: Split evict VRAM per tile, not per GT</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181633/">https://patchwork.freedesktop.org/series/181633/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16325/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16325/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9244_BAT -&gt; XEIGTPW_16325_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 13)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9244 -&gt; IGTPW_16325</li>
<li>Linux: xe-6370-785c2eab09bda3c2fa6d8c55d757639133f21eac -&gt; xe-6373-2adb902e67553993bad547b974bdb8c868554055</li>
</ul>
<p>IGTPW_16325: 16325<br />
  IGT_9244: 9244<br />
  xe-6370-785c2eab09bda3c2fa6d8c55d757639133f21eac: 785c2eab09bda3c2fa6d8c55d757639133f21eac<br />
  xe-6373-2adb902e67553993bad547b974bdb8c868554055: 2adb902e67553993bad547b974bdb8c868554055</p>

</body>
</html>

--===============7690681767971749791==--
