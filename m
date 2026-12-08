Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C288E606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XRdr0dD9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7133D10FA55;
	Tue,  8 Dec 2026 13:21:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A204510E118
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735341; x=1828271341;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=ilSGGe78YB5d+9USMx+bWx+cadwM7FHKvLVD4ZyWi44=;
 b=XRdr0dD9FaG0eVAaKiUV6UyDuGQv6TCK9uXWAHg7AG6f2h14Yw5JIUaK
 DrHUKZvxTpNF1tHo+fKaiXpDGc1ku0wY675FDvsS+dZsL8QYhHGsr1Ahz
 +5ac7+vC+M5/83awsJaMe8iVFS/c1ryKf5m+E60oIIODdve+5h1Uwo8pY
 wcGwpec/CyrX3T6BQBfBwJRiqgtxLSjHdwqHQRk1sRkrNK3OZHEt2Gg8C
 IaItwEASkes8qpkM58F+KQONsErk/E+gQK3RO67eIuzIxFbF6+s0tWtgJ
 YPRJdBk45OSepqANpaO/Z/rmykJUyhRR6Ai54hj2v4affzFPjxODLYrV5 A==;
X-CSE-ConnectionGUID: q20tMaKbRm6T40wUKohctg==
X-CSE-MsgGUID: r8CBXitKR4CA3i7alZLiDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5754546"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5754546"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:57 -0800
X-CSE-ConnectionGUID: eANiEOYpRSOCOjNlZXjZhA==
X-CSE-MsgGUID: 5c3qN/m1ScOJCOW/L+AzvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15099132"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:57 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:56 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:56 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.44) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BWsk1d9C8UzmCU6HajxDL2iSdrB7Z0dHBcoemH+eZ1uuzaCQ5hOeuBop/kYNfH9AwuS6WJTXTGJf3iZcXohEafFjAPl6f4YfYeIf5jGOUewBi90Sybuj8kh/HZP7vjhHv2rxXFetuB6heJBOPnX8NhAFcR4GhDXz38a2OCulON99gthae6/Ghirx2wf5pCdP1TJutakIrclkCQNbqfTXp+9EYGmb6QA65lNWatbeXa8f2P4axON5P9WkWPpPKwd0mn7TCMr+ChXzfkwHBPIBG1MVs//TZ9rOXjJNTVv884QokzDt15BxLrZi3J7i2PwJAkfEVRRyok8qvWz925oTJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ilSGGe78YB5d+9USMx+bWx+cadwM7FHKvLVD4ZyWi44=;
 b=JW50BaFdaRllI9C0y99J/1NwGTZ5ewxZbikMe2AVVscHxT0qrSSBaaK5PtiHv534W38pIt286CQgT3WKlthVHqwiz2Bj8b0TT+ciz8JYHLHpcIYyb4Tu1J3OORFtFnUWuFU0KzuaLivnH+qsk+81Oj1Y8QsXVApivq1FAzte2/kyQJb/6VVorT7/Vxyu6RBjsWuSniQvCqEq+aesAuFYF/b58bpmzcp6DzVJxz2+AaJBKFGKfi/fbPsvRpYsM3z/+AKq8VK3+JI8t123ABVrXoWo5DbNCoeAB7lRLhidD/TE1k7NjKDGRn9+UC2devdPJPd92Ynu2MMwlVqAq0FamQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:51 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:51 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 11/12] tools/gputop: drive the PMU backends from a
 table
Date: Tue,  8 Dec 2026 14:08:35 +0100
Message-ID: <d6ea23fd19745ac900f565c0b70a303cd9da02dd.1796734916.git.sebastian.brzezinka@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: 5d420e81-743c-44f0-c7b9-08df552c6755
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: K08JlA90YsJgb3vTq89934pCZDsrHIIpbs7VZMGtVVZtc6+KZu0WaOJkuHaIaGsgGbbVEEKp9sYJsKIkzHvlYBkRVQN/+Y0yW/IWOnOEFlIYVJzm3xqBY1wEAL+hYj29k4JJC4gtVkas0imuKtyEbFDLqKseEhjbh1DVpmDpqRWNM5CRF13pT/YTfgE2t6nX8UX3F4CKuOG3pJqx9MkYYj73xndSiCPQvWDdDSIvUPiygHGL9MmYAW99eYY9ETYIoUOi+pDM2tnn3HUEQbTlaMAQvlVPfwoxVlMPbMYzigXvqtSuo7SrX9HuOip9bpu2d27TusEGjAx4MZYrxdEkLRkqrihcwCkcWAvIz4YDQUJWQ950F1wcY0bkcGn5BmbvEbuGho9jpHSCrK5vGxeFZSlYdgQ4MRg9dQQXAS0MSIRoHRwnGgKfALb9Juxur8y3A/kl7vmjsF/9Rw/3ucqrOTR3iA860jqoXLr5QPZZH11USyb9bhcmBLASVv1bx7XD0niOFJVIwhbT3N+HKc1nqrTCmSw6c6Qj5+GzYtlZ1ES35H06J0MpExCkxWzILVUF7m7bVMtu9x6lxU0CUi8002jhpt9+6f8yWZWPkS/FrW4KkK+0DBRng1qFLiH7y8o8E/hr69WBxy/QF6U/2ev5sQaADwfogYi1Xs3KOzPgSLY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9pRMQ3QF1E9Q4PVwwpLIUKY+8sph52kZOgzN2e4HWcVoKsqq2lO1ajWNPYa0?=
 =?us-ascii?Q?jU0vpEspqcN67FqlInOesN9AYXdAmh72Zi4+nz83/HjIH73bL+PkImqSPVEg?=
 =?us-ascii?Q?6RzQI29NHqEky6hcWrEu36DROj5Fo59Q0v9G++OT8saI3cWEghYMnxKfUUDC?=
 =?us-ascii?Q?b0b0bqxJdcDmF72El6z3QnLsx11MnXOWHtR4DRbhkN3ik8m7l8TKj5NG3rZa?=
 =?us-ascii?Q?bX/FK/F7po70+134qgbXyJIDsuW4pcLSt7nUYYIDEIHUPedKZCw3oKbjIpRa?=
 =?us-ascii?Q?mtxPBzXLyXcuhmV+lhR/5TOHXfF0xZtXeVUF7XgpGb/5cCOyLXdK/OXiblcW?=
 =?us-ascii?Q?SDGVBCrb7DXGFIqOO9NmdYVJb7kEKmrwrksVhR/V5PpouiJHI8eeYgF10HR9?=
 =?us-ascii?Q?tcR0kB7/7ynEM+f4JytPbSm1qsBvCN2x98LTgfmHG20XMOnpMt5fO1akJuWB?=
 =?us-ascii?Q?5TXUGj+iJWV2yOZFTPXBcUuoGj6OwWvoNz8YZTq+oaeHufNcSjiDOOT7jupf?=
 =?us-ascii?Q?GEjT2u03VqiepCthcBG1b0igxUMZXGBuzSjGYZaFTLfAOKgBydfaMV+HHA1E?=
 =?us-ascii?Q?LYG+bN0QVKfMsDahy33IySvwvMN632Bf+vn7zlNTrE7ofv9+QlIexQvv0bo+?=
 =?us-ascii?Q?6I3v2Je+VOrgXiqDnRg2q/DrTdXkby4Sg5xX3oFtRnSqI2w9uqkMpVyOkM75?=
 =?us-ascii?Q?ub+F4H3KsHdmP5Vrwsky0BC3Ti8xdpKQpOi4pYv+RRLMPrCHV8DkI++uHmz6?=
 =?us-ascii?Q?UKLPQ4H7clS3OULDMR63rdex+b/9rDVTPS8iBJeUpZVwxvmxnI8Em3GhB5lq?=
 =?us-ascii?Q?nJYbl3Lcv8bE07U6kM2fFB4+5xewlt2n07OqWXvxx1msPMbCpi0bXlUexGaM?=
 =?us-ascii?Q?EibmepzGrlCOcOmUY9OFkh0akfxg4pe0To6t9cCDt/KDcdHrhDd+w7WgPLrF?=
 =?us-ascii?Q?TOFGY0GSNW+IYuZubX7oU5IHeFC9KxtAJuF5HUtTeGXMAbpe/QjtZjtuBBep?=
 =?us-ascii?Q?QFVdl3YNyGBxvKe2WClrrvSHFEy1ZusaI8HetdbBLXcozEhUlWZBMZheLwh7?=
 =?us-ascii?Q?G/Xa3DdzjO1e1gkdMjfatb/utI469pAqKk+ZLA+/o4iY5dopduT6r5wf6SiI?=
 =?us-ascii?Q?eU3CADZWmBsv+HMW3lCfFvVu8pXt5lE9oUuhoJuygqRq1cjKE9mhyE2cwdA3?=
 =?us-ascii?Q?ILV+ML45nuGdW+DMLdYtjY7xZuk9D33i4Njn9vEZiAZE/l0bhtWE9LnB21jp?=
 =?us-ascii?Q?6PiZv62G982q1X1cMVXZeROnF2kXIs1nR5zWXgwObAPlj22hzn3H1JIQz5x7?=
 =?us-ascii?Q?dn2moriROo2NTc2kPJ90+kwcBrm0+G+/S/ljF/YVO6ONtL6dH5yMmpZumpZc?=
 =?us-ascii?Q?OXOKlmfzq7KqDMRIqmlqAtkEU+DofaWzSb7qwSYSwiHEEdLqduc4ZenJY8tx?=
 =?us-ascii?Q?D8f2lPwZ16ouN0BBof4hNdZ73AO6aXEFFdTH2vD5w9E5O51fCT6ycIfvwygZ?=
 =?us-ascii?Q?JyvRAJ49HbbtRjgIN4pS+ZMcGOTXWvKOofUKfCyvG59f0hHl50QNSnLY5owa?=
 =?us-ascii?Q?95L+FSWNBKkp90OiRRn9TQ62sKDPmkW5SsqhkBkOvJJyrJH/hwaD+YXpEPpg?=
 =?us-ascii?Q?Xw4YteFgbutwhLFO/cz5EPrmQ61Q8PxGcixQZei7Rc2HqJLdhE1AAEnNJjnb?=
 =?us-ascii?Q?8Q5HK5vyyeMsQNNYOSejlI0tVko9fb7TKVz0uqQE5ZDrAE8ME3o45tSozckA?=
 =?us-ascii?Q?9kExmEEVNaKCHUNcJEn8zAfpdv8nxVw=3D?=
X-Exchange-RoutingPolicyChecked: befAb5vZlUKSEnwBNRGXECArpqLieHKtUJP7aZGymCGW++25yrldVNkWa1iNS5/Z0Wm1klnWuByDPFIRN+016EHRDNHEpVezV4G6LCj9HcU5hTwEHNVXyZyxhNd6QmfiiuVJTTrNeMbsGaRIc+rq/W6x4c+R+dYTjVSRbZKINAdUGM68iRIlk2fQvj3eTbVg1nT1WE5ENYvnziS+qrWMaC07G0obpteL7dPp/HdQRWFHxvOsiI2SnEefEcXCL7L11WUMxCflQNxvenx5BoGFzd60h0dTJAS+EqEIAj32/guLCrPSF0KacdF6/MzmGOgiYT+8pMZPauMdJ6wHSectMQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d420e81-743c-44f0-c7b9-08df552c6755
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:51.1830 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rYwhpx6MYJ5PGkwOoowcWUo1nr5LiiDThGx0wdBru5cj94VhyQWebIExL7TwGjByCtYIADYJ/gljmSU2S63TbLAISj9k6NLRdC1Tb0lcwgA=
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

main() carried a copy of the init, seed, display and cleanup code for
each of the i915 and xe backends. They differed only in the ops table,
the device filter, the size of the per-device struct, and a peek at
pmu_device_obj, which needs the backend's concrete type.

Add a pmu_active() device operation for the latter and describe the
backends in a table that main() iterates. Supporting another driver
then takes its device_operations and one table entry, without touching
main(). No functional change.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/gputop.c             | 133 +++++++++++++++++++++++--------------
 tools/gputop/i915_gputop.c |   7 ++
 tools/gputop/i915_gputop.h |   1 +
 tools/gputop/utils.h       |   3 +
 tools/gputop/xe_gputop.c   |   7 ++
 tools/gputop/xe_gputop.h   |   1 +
 6 files changed, 101 insertions(+), 51 deletions(-)

diff --git a/tools/gputop.c b/tools/gputop.c
index de7d50488..83e0b1afa 100644
--- a/tools/gputop.c
+++ b/tools/gputop.c
@@ -590,6 +590,7 @@ static const struct device_operations i915_ops = {
 	.gputop_init   = i915_gputop_init,
 	.init_engines  = i915_populate_engines,
 	.pmu_init      = i915_pmu_init,
+	.pmu_active    = i915_pmu_active,
 	.pmu_sample    = i915_pmu_sample,
 	.print_engines = i915_print_engines,
 	.clean_up      = i915_clean_up,
@@ -599,19 +600,45 @@ static const struct device_operations xe_ops = {
 	.gputop_init   = xe_gputop_init,
 	.init_engines  = xe_populate_engines,
 	.pmu_init      = xe_pmu_init,
+	.pmu_active    = xe_pmu_active,
 	.pmu_sample    = xe_pmu_sample,
 	.print_engines = xe_print_engines,
 	.clean_up      = xe_clean_up,
 };
 
-static void pmu_devices_init(struct gputop_driver *drv,
-			     const struct device_operations *ops,
-			     const char *filter, size_t instance_size)
+/*
+ * PMU engine monitoring backends. To support another driver, implement
+ * struct device_operations for it and add an entry here.
+ */
+struct gputop_backend {
+	const char *filter;
+	const struct device_operations *ops;
+	size_t instance_size;
+	struct gputop_driver drv;
+};
+
+static struct gputop_backend backends[] = {
+	{
+		.filter = "device:driver=i915,card=all",
+		.ops = &i915_ops,
+		.instance_size = sizeof(struct i915_gputop),
+	},
+	{
+		.filter = "device:driver=xe,card=all",
+		.ops = &xe_ops,
+		.instance_size = sizeof(struct xe_gputop),
+	},
+};
+
+static void pmu_devices_init(struct gputop_backend *be)
 {
+	const struct device_operations *ops = be->ops;
+	const size_t instance_size = be->instance_size;
+	struct gputop_driver *drv = &be->drv;
 	struct igt_device_card *cards;
 	int n;
 
-	n = igt_device_card_match_all(filter, &cards);
+	n = igt_device_card_match_all(be->filter, &cards);
 	if (n <= 0)
 		return;
 
@@ -657,13 +684,58 @@ static void pmu_devices_init(struct gputop_driver *drv,
 	free(cards);
 }
 
+/* Take an initial sample of every device with a usable PMU. */
+static void pmu_sample_all(void)
+{
+	for (unsigned int b = 0; b < ARRAY_SIZE(backends); b++) {
+		const struct device_operations *ops = backends[b].ops;
+		void *inst = backends[b].drv.instances;
+
+		for (int di = 0; di < backends[b].drv.len; di++)
+			if (ops->pmu_active(inst, di))
+				ops->pmu_sample(inst, di);
+	}
+}
+
+/* Sample and display engine busyness of every device with a usable PMU. */
+static int pmu_print_all(int lines, int con_w, int con_h)
+{
+	for (unsigned int b = 0; b < ARRAY_SIZE(backends); b++) {
+		const struct device_operations *ops = backends[b].ops;
+		void *inst = backends[b].drv.instances;
+
+		for (int di = 0; di < backends[b].drv.len && lines < con_h; di++) {
+			if (!ops->pmu_active(inst, di))
+				continue;
+
+			ops->pmu_sample(inst, di);
+			lines = ops->print_engines(inst, di, lines,
+						   con_w, con_h);
+		}
+	}
+
+	return lines;
+}
+
+static void pmu_devices_cleanup(void)
+{
+	for (unsigned int b = 0; b < ARRAY_SIZE(backends); b++) {
+		struct gputop_driver *drv = &backends[b].drv;
+
+		if (!drv->device_present)
+			continue;
+
+		backends[b].ops->clean_up(drv->instances, drv->len);
+		free(drv->instances);
+	}
+}
+
 int main(int argc, char **argv)
 {
 	struct gputop_args args;
 	unsigned int period_us;
 	struct igt_profiled_device *profiled_devices = NULL;
 	struct igt_drm_clients *clients = NULL;
-	struct gputop_driver i915_drv = {}, xe_drv = {};
 	int con_w = 80, con_h = 50;
 	int ret;
 	long n;
@@ -696,26 +768,11 @@ int main(int argc, char **argv)
 	igt_drm_clients_scan(clients, NULL, NULL, 0, NULL, 0);
 
 	/* Discover and initialise PMU-based per-engine monitoring. */
-	pmu_devices_init(&i915_drv, &i915_ops,
-			 "device:driver=i915,card=all",
-			 sizeof(struct i915_gputop));
-	pmu_devices_init(&xe_drv, &xe_ops,
-			 "device:driver=xe,card=all",
-			 sizeof(struct xe_gputop));
+	for (unsigned int b = 0; b < ARRAY_SIZE(backends); b++)
+		pmu_devices_init(&backends[b]);
 
 	/* Seed initial PMU samples so the first display has valid deltas. */
-	for (int di = 0; di < i915_drv.len; di++) {
-		struct i915_gputop *s = (struct i915_gputop *)i915_drv.instances + di;
-
-		if (s->pmu_device_obj)
-			i915_ops.pmu_sample(i915_drv.instances, di);
-	}
-	for (int di = 0; di < xe_drv.len; di++) {
-		struct xe_gputop *s = (struct xe_gputop *)xe_drv.instances + di;
-
-		if (s->pmu_device_obj)
-			xe_ops.pmu_sample(xe_drv.instances, di);
-	}
+	pmu_sample_all();
 
 	while ((n != 0) && !stop_top) {
 		struct igt_drm_client *c, *prevc = NULL;
@@ -728,26 +785,7 @@ int main(int argc, char **argv)
 		clrscr();
 
 		/* Sample and display PMU engine busyness per device. */
-		for (int di = 0; di < i915_drv.len && lines < con_h; di++) {
-			struct i915_gputop *s =
-				(struct i915_gputop *)i915_drv.instances + di;
-
-			if (!s->pmu_device_obj)
-				continue;
-			i915_ops.pmu_sample(i915_drv.instances, di);
-			lines = i915_ops.print_engines(i915_drv.instances, di,
-						       lines, con_w, con_h);
-		}
-		for (int di = 0; di < xe_drv.len && lines < con_h; di++) {
-			struct xe_gputop *s =
-				(struct xe_gputop *)xe_drv.instances + di;
-
-			if (!s->pmu_device_obj)
-				continue;
-			xe_ops.pmu_sample(xe_drv.instances, di);
-			lines = xe_ops.print_engines(xe_drv.instances, di,
-						     lines, con_w, con_h);
-		}
+		lines = pmu_print_all(lines, con_w, con_h);
 
 		if (!clients->num_clients) {
 			const char *msg = " (No GPU clients yet. Start workload to see stats)";
@@ -781,14 +819,7 @@ int main(int argc, char **argv)
 
 	igt_drm_clients_free(clients);
 
-	if (i915_drv.device_present) {
-		i915_ops.clean_up(i915_drv.instances, i915_drv.len);
-		free(i915_drv.instances);
-	}
-	if (xe_drv.device_present) {
-		xe_ops.clean_up(xe_drv.instances, xe_drv.len);
-		free(xe_drv.instances);
-	}
+	pmu_devices_cleanup();
 
 	if (profiled_devices != NULL) {
 		igt_devices_configure_profiling(profiled_devices, false);
diff --git a/tools/gputop/i915_gputop.c b/tools/gputop/i915_gputop.c
index e44581294..41b995c54 100644
--- a/tools/gputop/i915_gputop.c
+++ b/tools/gputop/i915_gputop.c
@@ -261,6 +261,13 @@ int i915_pmu_init(const void *obj, int index)
 	return 0;
 }
 
+bool i915_pmu_active(const void *obj, int index)
+{
+	const struct i915_gputop *ptr = ((const struct i915_gputop *)obj) + index;
+
+	return ptr->pmu_device_obj != NULL;
+}
+
 void i915_pmu_sample(const void *obj, int index)
 {
 	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
diff --git a/tools/gputop/i915_gputop.h b/tools/gputop/i915_gputop.h
index add105eb7..44be90172 100644
--- a/tools/gputop/i915_gputop.h
+++ b/tools/gputop/i915_gputop.h
@@ -37,6 +37,7 @@ struct i915_gputop {
 void i915_gputop_init(void *ptr, int index, struct igt_device_card *card);
 void *i915_populate_engines(const void *obj, int index);
 int i915_pmu_init(const void *obj, int index);
+bool i915_pmu_active(const void *obj, int index);
 void i915_pmu_sample(const void *obj, int index);
 int i915_print_engines(const void *obj, int index, int lines, int w, int h);
 void i915_clean_up(void *obj, int len);
diff --git a/tools/gputop/utils.h b/tools/gputop/utils.h
index eb0a740f3..ef9f2f425 100644
--- a/tools/gputop/utils.h
+++ b/tools/gputop/utils.h
@@ -38,6 +38,8 @@ struct gputop_driver {
  * @gputop_init: Function to initialize GPUTOP object
  * @init_engines: Function to initialize engines for the respective driver.
  * @pmu_init: Function to initialize the PMU (Performance Monitoring Unit).
+ * @pmu_active: Function to tell whether the device has a usable PMU, i.e.
+ * it is safe to call @pmu_sample and @print_engines on it.
  * @pmu_sample: Function to sample PMU data.
  * @print_engines: Function to print engine business.
  * @clean_up: Function to release resources.
@@ -47,6 +49,7 @@ struct device_operations {
 			    struct igt_device_card *card);
 	void *(*init_engines)(const void *obj, int index);
 	int (*pmu_init)(const void *obj, int index);
+	bool (*pmu_active)(const void *obj, int index);
 	void (*pmu_sample)(const void *obj, int index);
 	int (*print_engines)(const void *obj, int index, int lines,
 			     int w, int h);
diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
index fdd83f778..9b54cc949 100644
--- a/tools/gputop/xe_gputop.c
+++ b/tools/gputop/xe_gputop.c
@@ -242,6 +242,13 @@ out:
 	return engines;
 }
 
+bool xe_pmu_active(const void *obj, int index)
+{
+	const struct xe_gputop *ptr = ((const struct xe_gputop *)obj) + index;
+
+	return ptr->pmu_device_obj != NULL;
+}
+
 void xe_pmu_sample(const void *obj, int index)
 {
 	struct xe_gputop *ptr = ((struct xe_gputop *)obj) + index;
diff --git a/tools/gputop/xe_gputop.h b/tools/gputop/xe_gputop.h
index 3e8a41b26..4eef0e624 100644
--- a/tools/gputop/xe_gputop.h
+++ b/tools/gputop/xe_gputop.h
@@ -39,6 +39,7 @@ struct xe_gputop {
 void xe_gputop_init(void *ptr, int index, struct igt_device_card *card);
 void *xe_populate_engines(const void *obj, int index);
 int xe_pmu_init(const void *obj, int index);
+bool xe_pmu_active(const void *obj, int index);
 void xe_pmu_sample(const void *obj, int index);
 int xe_print_engines(const void *obj, int index, int lines, int w, int h);
 void xe_clean_up(void *obj, int len);
-- 
2.56.1

