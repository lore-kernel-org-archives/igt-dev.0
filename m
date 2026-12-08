Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CEF606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KlNF1dWf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88A2A10E71D;
	Tue,  8 Dec 2026 13:16:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39E3510E118
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735346; x=1828271346;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=1pWgm2nsbB7RHk4reSMgKZw8atNhDnXCOjwdJFg7a74=;
 b=KlNF1dWfgzRh9cTkhKOGIE7SlhhxmRFW4ZKowhrxJw7KIVrOtXi9OjB4
 Hw3khxZW1i0niPx/yCMqvGv/JNXlseN935eiLuR+hdfeu0K+bpH2mHy8f
 9dCLOcLK7AHqXAY0kstH+kk3lWc6uMitp09zLLc15yrKHuIh8cvwaXxcf
 TrYtFPwKnTnUN6ZlFT1SyKuPv1FfDuz5EZTDzcdRZ9vem0D6gkKXyyom+
 HZZa7Q7UQaZrsJWi8dc7dVvBh/9wZMRha79rGcJ2JhFGp7WNAxsPS5evG
 70XZCGrsJQGdRwDMU01INngp2suQEqWAw2sNqZoqS0GKtn0Wyr0Hq8/GV Q==;
X-CSE-ConnectionGUID: O8S0YPs6Q8en2/UjUCKu9Q==
X-CSE-MsgGUID: T6a03iPhRgSfzj7LUMmWlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5754556"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5754556"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:09:06 -0800
X-CSE-ConnectionGUID: uMxzuohsRKOVtfyJbDyvog==
X-CSE-MsgGUID: qCaL6uC+R0mkcFMv4oqGrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15099167"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:09:06 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:09:05 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:09:05 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.44) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HWlOQ9ESi4/U6GPYAi2KQIMieYzOAMEgeGf62H3Fft11OPME3i8u90yegbjkJ6L1Z/qoIaY+jwYiO43ovA+CL5ebu03oJEODhAr5H1Vf2e7Xyk9JOOlWhDBjrvOZHvhNt3DD2p4F0U9Usi0ufChicKzKYKBvZY530JtZ0n7/Ak4Ce3A1pWe/F08J/ckqaSg6mP7dM3MHqW2QN59LDft5+SCE43S1z3EF8IIv2B2V4qMc1+ofI4oBsDmyeTayLalj0sKFciRb9ST6HUlDxuI6ChesRCFMz52UqaU9C8+3Q0TZvRONkBRYjijzG79jhODYo0BEcJtF+4TocWo6gpy2nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1pWgm2nsbB7RHk4reSMgKZw8atNhDnXCOjwdJFg7a74=;
 b=IF39B+bWKObnBctAh58EbQwWEpMWCnmtbftpo+rYzvDuCvSDA3Yg4stNjxXEKyORGB2mA/1tZFWYul07pf9NEWJdbw8hGhIbaa+WUjAIAJ52CMYHC9TCU6geexOVyCBRylegmduUuIJYI5DxlcvkpXSyQwFlL1CyTqq5bsBjAaey6eVJNIkpVyVLKruZdAfKXUV6YcjI/AEpcHDc870qRx1JuLw9ewpPpRVUTr9M2Ex/xE2Eje1yJ5qZTal4Iy5ieNvAf3hrrXNPm+xLYMtlNY6w13DGan81xTAi/pejom+WV5heU7aExiJ93PzRV8iwQzUHyVEJMR64q2KXNfb9Ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:47 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:47 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 09/12] tools/meson: build gputop PMU backends as part
 of gputop
Date: Tue,  8 Dec 2026 14:08:33 +0100
Message-ID: <253bef7c35b2e475ada2a7ff19e02c44e8d9b09f.1796734916.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796734916.git.sebastian.brzezinka@intel.com>
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA2PEPF000008A0.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::64d) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4688:EE_
X-MS-Office365-Filtering-Correlation-Id: ad83de67-7a2f-472d-b6a7-08df552c64fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: LaNq4JrrwweScIFQ9r4gIBrO/mpVvevRlHq2RZ2R5AtFx8DsSIcbJJ77QHcexRwLiXEvGL9TIBaZS+ZJHwL780AHNQOXHLJbUJjQQsxA17Cp502YL90gfpP0EopgOTtUthszHexz9E5H9M4mTpl+ID/+HzGbixIv4kO80t7Ko1jxWN+TdSyp0AvMOwW3nl07VZkamxOOnGa9/apzqGLZWND+aWVPuzxH/VZV4SWHlubFxAeWWK10XraD9dLGLq2zY620t8dRFWSDwJ6kyK8Dm4u/GBTBNAgyywg65GMF5siX8nRJijH2QRi8FfvEqog5LJEsE8yNtphdipvKMgf17IpWSpWbEncTD0pNfVsuhFzsPdtzFitB0rAC6g2jBHuih6ZKzIyyTx257xcunczGnP7Fj4ZozWry5AwdR1MTfxexnlifan3/uJodTxiyVOcqy69UKyfi5sghMh3dix7kS1ZMw4Z9AtAunW2+ImPBb4KXTgY3mv22vTFA0Twm0fVEXhSe/5EfneM7dHDJe4GFZZXRiLJtUn4iDv2z82QWJefQOW7CbJQq+XyVMXDXZ08URX+u+KkmxmWMuMy6eJtH5IeVvSD0iP68VWQiLAE+OS80R4CuM/cN5d0DfTbJkWv/Q/5bVvCKEhKCy8dLA0uZf0FapzflFXl32WOyrI6TL7U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?4cRSGApt5UFPCUaKiHS5l1/QpMAa4NtXeCrAus7nvVbmczcAnfhXDt8JPqMA?=
 =?us-ascii?Q?P+sxDfXaR7Ir+E3b2SPkHuMQ01HamXfGO5g9I5Xw/fzmUYzcK1SrEvAAflC5?=
 =?us-ascii?Q?uQ/t04zQ/XLNKssY7E06VAGLQJzxGBjMvI+m04ymQ5G8bQG+ydXg3UoKIowe?=
 =?us-ascii?Q?QpMi0S8DL4AlW1C4+x8i1dWL6A5haY5tT6mFMyUoDhcLqlgLWUaXjY1omYvO?=
 =?us-ascii?Q?BJOPGCuFDv/PyaqwKCpUlOMnO8D/2dN7K3v+uT4rsJ2H3SemBIMLidWGC/7L?=
 =?us-ascii?Q?CcC8ATimk2R/J80+6GhHySMRhwdcb8pM8Ysu6gLEmgQaXXVTIZ53HtAPkRgH?=
 =?us-ascii?Q?O9+xrkZbH6hSEPp+wHGNyqdgW+4Ih8C7GDu9rkEnnD1djkW6MkUAh+vvmfRM?=
 =?us-ascii?Q?SxI97bhYuSeCoFAlIrDZn29luTuB/GPyl4NWhGm3uxOAvRpkP8WvNZGdr0j0?=
 =?us-ascii?Q?Vh66bTqs+9WolklZBqiS7IJtPbbYKKkVdq09//xAhOFM7iNqkN/oyJTjxZST?=
 =?us-ascii?Q?jGNHJNWU/Gp4TLh3qH5JkzJ02oC/ZngO5ItXRHAu3NOR7yYi7UXQD5t9r+/o?=
 =?us-ascii?Q?yf2tRP4p59c6NpCcbfNgdvZuzZxnoG+A0UqtOmIcPPhOaJBZUCjnSdwb1N4a?=
 =?us-ascii?Q?mVl3yU0Oj8B44S06FYTm7Jxuhajrb7fWCnSy0U0Wcc4saYCNJQpx72tl4BDr?=
 =?us-ascii?Q?BkloG8F5QuXKYOQ/zlOKKUCxq85oG2U7FnJRquw89blUHG+SbFYLpVBzC5G4?=
 =?us-ascii?Q?qK1x84whLPcON2fXnKZAXOEm1+r8jxLO+MHM2ja8IDXLapOtge61Hpp59tLi?=
 =?us-ascii?Q?ghO/lQNI9KSh+0uxoPmf5cfbung6GwQL7AOLWSh3LWHRkev6aY4yTzgALCBD?=
 =?us-ascii?Q?Zq9GRqCjSdNPlQ10+KDBh4jSVL8uKCGL9303uZvg8NjzWDd0bcXXZHg9uilf?=
 =?us-ascii?Q?u0vvdlw69WA2FJJblOzJf1NVxkUDhNUxade35x9t4XxOf6WuKOZHubSRzW1n?=
 =?us-ascii?Q?VpC1oXkTkEIBimY7/3pFPRh7WJYBR9bpUrJ49Rc7G9TmGsk92/yj2vpWoA7B?=
 =?us-ascii?Q?F/jYpU9dQNdvUKQUfbIRK5UUWwq1XG7ltu51ks39MSFgpNfFhbCzk4FVJwi/?=
 =?us-ascii?Q?4ykmvITGuatWObGhTVe+YV0xIxSP8+A3nvVuQxakueXoYm/5rs3Aq7e18vDQ?=
 =?us-ascii?Q?yZ58E+7jRWHzzz+c5GlGW3oJmiyC5R7Trvf8QMP3F4yNU2vC44U9tNxX2rQw?=
 =?us-ascii?Q?qU5YyVA4arF72RSc+FyszsPKzUxNjwowGHucpxDtRAKUBnHGGazZU1UwDfO4?=
 =?us-ascii?Q?1irvk4coVSKU1fH7iIzRyoTEBUSdrmk10X6CKDiI083YifzdFCfuq3Dw3Reb?=
 =?us-ascii?Q?tx5Laz+Zn4EiblwDVb11gjLl6Z38eL0sJ6+853vt5bZCUPQwlidGj3IKdZqg?=
 =?us-ascii?Q?iXD5jDjVFYM8VEDRnNrSA5jPCRzCA/EOd2ODa1qDzX6hiV39XTaZUtDwFqrM?=
 =?us-ascii?Q?3U2EF8CVtEnb/vcbh3ZFGo9Wn7RvzoQA/qm+TRqFT705V3/U3abA/cd4MIM3?=
 =?us-ascii?Q?JbRcwQovqFUISE9IxwAz8fqzdwW4QfLnobqBB2mAGIRbMEYmULX8fpkT6a+Z?=
 =?us-ascii?Q?7tajhoOvlekbGZzbETWxSw096M7LaUdh86kT2JHkqCtGSrZ0hzWszU8v21vf?=
 =?us-ascii?Q?Rhp1aJOu7Fz3dNEW7Px6m4H7NBc8YnkWGiW522dJCVYPLVx+QXhs3wnVkBh9?=
 =?us-ascii?Q?m5QZnCBfGg8e5sciB+d4alzgxnaIBlE=3D?=
X-Exchange-RoutingPolicyChecked: N+5A7lW0b6q6JOO9yPIvCMDGbGMhEsWtLZCgyvUYF3xlQ9/dPVlslqNufPv33AD0Xnmsj1nRvcQl4wdOaRsoNykx+r25EWxQX6kW3eBKH4juJKrIG3a1c5zEYeo14pBa0FMgFRKkUB1HmptXAAsR9sZzzWcy7O9Zq+8dG1OKktSW6opSj0XV4YqG1Gp1dYDsQftx2Xwzl+1LLlpcc6lCrinbJJlMLVpbtLxXraW0mkHfqLTLY6ZW0Wjgcxa4cw5e9aekafnt/cyaA+JRM/JmWUZPBk/3rXH7/RR2yOacKd9COYNhD91uynsJOIZFDMUtmRz6V5v27F8KgE0ulYKWtw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ad83de67-7a2f-472d-b6a7-08df552c64fb
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:47.2303 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v0af8myCyNRjtcYlWmuPG+I8EZgFETxBSD5oRwqx3J0qQ1BOOvYdZFLqM01WMQutVL19rxHhhmrRHO0ibKcJIMo5GorgufcZnXFUFoqI57w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4688
X-OriginatorOrg: intel.com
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
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add gputop/xe_gputop.c and gputop/i915_gputop.c to the gputop
executable sources. Pull in the required dependencies: lib_igt_perf,
lib_igt_gputop, lib_igt_device_scan and glib. Also add
include_directories('gputop') so gputop.c can include the backend
headers directly.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/meson.build | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/tools/meson.build b/tools/meson.build
index 2a6492517..9b742b250 100644
--- a/tools/meson.build
+++ b/tools/meson.build
@@ -147,10 +147,16 @@ if libudev.found()
 		   install : true)
 endif
 
-executable('gputop', 'gputop.c',
+executable('gputop',
+           ['gputop.c',
+            'gputop/xe_gputop.c',
+            'gputop/i915_gputop.c'],
            install : true,
            install_rpath : bindir_rpathdir,
-           dependencies : [lib_igt_drm_clients,lib_igt_drm_fdinfo,lib_igt_profiling,math])
+           include_directories : [include_directories('gputop')],
+           dependencies : [lib_igt_perf,lib_igt_gputop,
+                           lib_igt_device_scan,lib_igt_drm_clients,
+                           lib_igt_drm_fdinfo,lib_igt_profiling,glib,math])
 
 intel_l3_parity_src = [ 'intel_l3_parity.c', 'intel_l3_udev_listener.c' ]
 executable('intel_l3_parity', sources : intel_l3_parity_src,
-- 
2.56.1

