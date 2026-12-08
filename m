Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91AE606A339
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RVqXN7wc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 718B210E716;
	Tue,  8 Dec 2026 13:14:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4A0310FA4D
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735341; x=1828271341;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=VvX9jCCH6WfeIRZ3HaoTnPFqE08B7vM1HJ1aiFo3BDI=;
 b=RVqXN7wcljgotn1+4xtj6SnqWpkZoVHxBQ7Gz/qv3A/tH1Hf8H70+xZH
 ee3I5QUCxpcUUvlSRb5Wh1h6kbKPLaY8Yxx5e0Rke1K4GnrJuzHVm4pax
 Q8vX2M0KVi5XhAq+KdEw/8j7wvVl6EjQWBM6NRAt9oIWTk1FA+Y7UbKZX
 pIjDQbIe3lGoSIEE/ki/Q50KTKkWy2q+ACR+6sjcAi4wMmodgkdAkSrRx
 ai2xhQ1T+H4xZORa7v4xKd4VO0Ler6hAyiglW/Qe6bwkM/Ue4J9lbSonB
 LThrZKdnI5ZJ9yMMDOtl3sOeQ6d9cbrzTee1rV3ft28wm3m4L2TI7gS2U Q==;
X-CSE-ConnectionGUID: X1TZ2vkyQCSwTXECJ6dLhQ==
X-CSE-MsgGUID: ukVRNaxYQTGtbEV+DMtkcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5602583"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5602583"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:09:00 -0800
X-CSE-ConnectionGUID: xoVL5f1cTfyghIJm2MTe4A==
X-CSE-MsgGUID: TMPy7EXGRI+63eJw0Vrfig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14858595"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:56 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:56 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.17) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fe0KsW3yLxmN3qYbbw9NtrAmKXcCXGoQDTo85tlBTZv2SDT5M/8cSo/IM6r+oGUIWVriar+Sv3G41czXVweD9zsNZtCb4liJZhhFeFNIfhesKeow8JZBZztjfOXAvFbnOTrV5Hlqwe10048YTvNTxjCLkJpG9OZRCndVEwBdrKqZY85nY2sV57D7yLXfb1DxX+BPs/77jlWYix1db1PCaidElnd0f0PjLshjSqjsIg5x129WGiDrAiqv//nwycSL2fQ8TJU4CJjcriM8kiZgtfT0EGOzUms7VJCRP5YKmVptFnYG56OYqZwigStZ9BomOx86qE3xl1gPI539gx0/Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VvX9jCCH6WfeIRZ3HaoTnPFqE08B7vM1HJ1aiFo3BDI=;
 b=zBCPhbj1QJrGaSlbdAdBMe9I6CIDaRnNRONb4vnbgY0zxYDK8mZZqKItIUXM1a5slTiiTwFf8FqhvVItHFgvDuZ8qcEWsAGmUMiyznFkMq1VTTiO17AZp03MUm+BpS6m12slHyVNBIyjSW9UiBYwx3K8ExU00um7ml8jlGgfKlP76VMPGuWm0naQYt0aTJxTAqCx4ifAZ/7vcBHFYILVEKW+wk74Dr/JBygWD/hS1qzuuo3QJCJGSWgp9Y9GiIgA9XvdjELF+jcYVMCUmKr1huJ97OBqiqiD0HnAzKkIM4AJITIv/HXIKCgw1QIjFoVD8Zku6IZ7aDdFSVRnNc9I+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by DS0PR11MB6399.namprd11.prod.outlook.com (2603:10b6:8:c8::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Tue, 8 Dec 2026 13:08:53 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:53 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 12/12] tests/tools_test: add gputop PMU engine
 monitoring subtests
Date: Tue,  8 Dec 2026 14:08:36 +0100
Message-ID: <f73180c7bceec0a40f791f6916177881d6e61246.1796734916.git.sebastian.brzezinka@intel.com>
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
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|DS0PR11MB6399:EE_
X-MS-Office365-Filtering-Correlation-Id: 61d5019f-258f-4d5e-8e3b-08df552c6874
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: H/nRJrIB9Y0smDmKyoYL164SX75d4H9ef8x0hWuBXrLucvOhvvtlxfgH7fGeH7VhtUeeVdkidKacqrDMAm/4gb6Gc+A4ANVajgngzjvExx2t+/4VMwxXeM5+r6yaOxPNB58oR0BRJNmgCKIS1+9ZeZALDxL1OEO5Zw9kSbqSdLbLmXKhh4kL99HJxwlxnww++6Az1ADhl544dhS1+g7auZrRxofkYJ0swTuwa8T1TPNVF635L5I5SMHprpHKyKx9lO1fcRV18IjgS7//XG54EUYxJoC57VwFf3l7Za9XFt+FNcLBLqlpPXNZzKzcV94A42uVpMnXDJw3EPsKHAOUfOiawTZd32VyRSvYFK+WUz2m9HVYbVPrQn2YKRmdwQXWOQ0vcLZzn5BYbyKp1yCb+2L4Kv5R8aQxkpG8Z0t7ssJZXO4QyMstvk/LB/uazZ/XuiacTuSix2p3DcLZHSPCALXPGVu0TnK0cCPsxx66czcDjJeSlBgSMp7FnxuGFdu2mqmZmV/BQQxenbOUwuB+uXT1eDvjONNVxbwNJpqlc8hJKzuMZRKvujX+SjwDudblcDkTLIMRbNr5B5UJHUEi/ePAMR/7tsm9ltKjaDVovq9B1Vpj3Fi1C5vBkNqmDe9JvtkziFGl7qjCs3yYgoRJ/RXU0h0p8rAQRpcNEsBYJ8M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?s9ng1aEyLhQLDKTA7K+5TvQAD3u7XsPrfPLjuJfU/Wk28Q/FPzjcamkHPDnR?=
 =?us-ascii?Q?qBOin5QzHjiNeQZFjU/1Y+/sEzmGV4+MVdcXM+h1mQtw/a1VwXseFaee0suM?=
 =?us-ascii?Q?tOeZH897qDGppXCRyEbL/Rx+JK/5wPqmiJqqj51ckAx6r0TbG8cKUxmbsv6I?=
 =?us-ascii?Q?EIBvrS6KzHs7a113maWJPa5IEJcYqreybut/Tg6/vegxBAVz1v5KoLIsCXlY?=
 =?us-ascii?Q?CgglIJ89Gw3fyy4wMo+JaVmRBcfKGJM5DDi5uv8yYITw2I+X87LAbWTt8NYu?=
 =?us-ascii?Q?WmcMHgh94jjuu0FVEinPTuVD0n9TcyV65Yc73xP/cFtCK7xgtChok3UrQTBf?=
 =?us-ascii?Q?ovqWQKtJAnWqKABSwSTQoao6cABG1ar46gRjkOIQMDQfiYmVEQ69CUQ030e6?=
 =?us-ascii?Q?tt0mXnoUIT+zi8E2MxejWrBhgU/ILzg2iNdhKtNSQ9iUPCOexAQG0p0hDrWk?=
 =?us-ascii?Q?iXJseQrP/ajxujBL6iZ/wnAbbqsXmedxlS2NWjLhNRKbGneg5rN81+9LAMat?=
 =?us-ascii?Q?BuOZePoCIP1afk0ZUuehF+jeNKvaUBFJIfU/BVDqQhb5qRXs8+0dFbM36A8P?=
 =?us-ascii?Q?6SxQb9TXUS91U53TCtfO/ZLTMOnz1Nhijmn9KW+3xO4N4FZWBuIWyREbO2Yc?=
 =?us-ascii?Q?ThYqfhSJmzyAMM2jVPBr6AjroO4hrU8vHJ/fZWAB7VYuQ5JZdcmimVnYDncL?=
 =?us-ascii?Q?9AbpqSet26zGCP4Gh4t48GfhVBcWp4LTFnDTWiNSvbUOpqKx/87azmZ/Kmqn?=
 =?us-ascii?Q?IqSqvoiESosVFRUzGYIiGKWoZw16qiFPOXrB/d1DZUSdUXzV0r9l/XFHeA4k?=
 =?us-ascii?Q?CB/ZYM40XaJ2Pn4I5jgrxmsXxtJszriekcQprDjutcD/0v4Ys1XRxB7IJ8tJ?=
 =?us-ascii?Q?wOHErKQJhgV5+XzT6bTd/cCxv0wW2uENDOnSmet678lvwNZJ7fNrH5jjCI+2?=
 =?us-ascii?Q?UvxXTLPYqCM/fuF34qDCWCAlNyr5mRWeF2wqwjcHwYl2ihKMLafl3XjrfUSN?=
 =?us-ascii?Q?BfHmYlfbM5pdq2U1FvVdqFur4lcSYUWzEInVQxvZgs7Nl1yUO98SVKtGjRy6?=
 =?us-ascii?Q?r/AiZS837hFVBMl+7OrJS+NCdhJqYVdpWjBZfAe5gfcuA5StLIkCPh6XWmoY?=
 =?us-ascii?Q?hDAsqHBHzTQatV+ZNlmxCeCq6T8zmPa7XvcePWsF6vc4sX+ap6bIeIquyogi?=
 =?us-ascii?Q?fMCwtYZTE1Vhf9B2jsOncIphcJbhLI7HKzT/uDuf2DZUXsnUyztjJ6BHTCjU?=
 =?us-ascii?Q?vPkgf1jLOLIxs7gGKV4iaXmH7v/cUMTa/7vfa4+Usb9b8bSACAUSeEtg1J+z?=
 =?us-ascii?Q?hZhRjrzbUg/7HKjuaZ4bhdhDFh9+6iraa3Y5mU0UmCb8qnu75wZEjoODsl4R?=
 =?us-ascii?Q?6nUnFoXoa5qfHyL4fmaN1r10jy/zOWigLD5PkM7ML5L3iXTpnv8UVKmmY7qF?=
 =?us-ascii?Q?+uPoBUI2qwq77r8qI0lWMqN2lGKpMGlj9QArnSA52Em+C2dfejUmcLW9Vajw?=
 =?us-ascii?Q?kBSuaFVtrWI4covmSsRXWDOKuP3B0k8INDXiESYt9ZDHMmZqSyEn9pi4bprZ?=
 =?us-ascii?Q?LUGhL/PXx4jyG7nW/9i24mEbJKF/oPfUucOZy8Obhwqp1QjOH8mt1DtW/qrQ?=
 =?us-ascii?Q?TBot8GiqzPqcSPHHoh0hUYtcpC1qFZ1KZATGIf0zGDh4L+CctyOEQxUlJ7Pr?=
 =?us-ascii?Q?he6tfmvdXTheLzoTisnyu3yTGrQSQUieJSd0hkj/JqVo6iEW2pW9Lq3fjaEh?=
 =?us-ascii?Q?TEPVxopAYN+AYwazaJILgPK4Mxr0QOA=3D?=
X-Exchange-RoutingPolicyChecked: YhTkXf4i1WAjWMXL6TSjtd5CsauI4CBoSxmfuJRXtWPT2xjKfDYkZE5xRdP6E1teF8ll2mf7JTUj0mEpL01N0uMNg6s7J6u56/Qyws6M5m3Ej0zhl1IeTUEtZO23JwLmoLign+3AcqlLkevWWurE7sWtBnkl7cGSr3rcqDl+UxNNPWPj7TOlW/rAyxWGx5QhkNRnVOxuEa6qlYQIUvmdFLGQ7EQnIaB3h0tcH6zn2NiwQNw7eIzDYjzOH/a/k/dw8tVUGih7nV6uTnvmHlWpD5U5vBdH09qlErXy8EBmkt+NxOj43Yu6G0mJalCmdDT14HdfJE4zwfnYJ2IBcoCtCQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 61d5019f-258f-4d5e-8e3b-08df552c6874
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:53.0645 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oj6n7AOqBi6q7n4jE887q4nINcCj/YCz0JJiG8WDxGShTUZ/Ez1YLEJOj54K7TLzRN08YF8b5vLh23K3oMjA20C2kINyGWENxnAeXapULXc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6399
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

gputop_engine_discovery runs 'gputop -n 1' and verifies a DRIVER header,
the engines table header and at least one engine row appear in the
output. It is skipped when no i915 or xe device is present or its PMU
cannot be opened.

gputop_no_crash_unprivileged runs 'gputop -n 1' as an unprivileged
user and asserts the process does not crash, since gputop must exit
gracefully when PMU access is denied by perf_event_paranoid. Dropping
privileges needs root, so the subtest is skipped otherwise.

gputop_pmu_sampling is a root-only subtest that runs 'gputop -n 2' and
checks that an engines table with engine rows is printed for every
iteration, confirming that the sampling loop runs with an active PMU
for both the i915 and xe backends. gputop skips a failed perf read
silently, so this does not validate the sampled values. It is skipped
when no i915 or xe device is present or its PMU cannot be opened.

gputop prints a line per DRM client and iteration, which overflows the
256 entry igt log buffer and silently drops the oldest lines, such as
the PMU init error. Capture its stdout and stderr in temporary files
created with mkstemp() instead of inspecting the log buffer.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tests/tools_test.c | 194 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 194 insertions(+)

diff --git a/tests/tools_test.c b/tests/tools_test.c
index 857f71d14..6e1a0e47b 100644
--- a/tests/tools_test.c
+++ b/tests/tools_test.c
@@ -32,6 +32,8 @@
 #include <linux/limits.h>
 #endif
 
+#include "igt_device_scan.h"
+
 #define TOOLS "../tools/"
 
 struct line_check {
@@ -62,6 +64,114 @@ static void assert_cmd_success(int exec_return)
 	igt_assert_eq(exec_return, IGT_EXIT_SUCCESS);
 }
 
+/* gputop only has PMU engine monitoring for these drivers */
+static bool have_gputop_pmu_device(void)
+{
+	static const char * const filters[] = {
+		"device:driver=i915,card=all",
+		"device:driver=xe,card=all",
+	};
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(filters); i++) {
+		struct igt_device_card *cards = NULL;
+		int n = igt_device_card_match_all(filters[i], &cards);
+
+		free(cards);
+		if (n > 0)
+			return true;
+	}
+
+	return false;
+}
+
+/*
+ * gputop prints a line per DRM client and iteration, which easily overflows
+ * the 256 entry igt log buffer and silently drops the oldest lines, e.g. the
+ * PMU init error. Capture stdout and stderr in files instead.
+ */
+struct gputop_run {
+	char out[32];
+	char err[32];
+};
+
+static int run_gputop(struct gputop_run *run, const char *args)
+{
+	char cmd[128];
+	int fd, ret;
+
+	snprintf(run->out, sizeof(run->out), "/tmp/gputop-outXXXXXX");
+	snprintf(run->err, sizeof(run->err), "/tmp/gputop-errXXXXXX");
+	fd = mkstemp(run->out);
+	igt_assert_fd(fd);
+	close(fd);
+	fd = mkstemp(run->err);
+	igt_assert_fd(fd);
+	close(fd);
+
+	snprintf(cmd, sizeof(cmd), "./gputop %s >%s 2>%s",
+		 args, run->out, run->err);
+	ret = igt_system_quiet(cmd);
+
+	return ret;
+}
+
+static void gputop_run_cleanup(struct gputop_run *run)
+{
+	unlink(run->out);
+	unlink(run->err);
+}
+
+/* Count lines of @path for which @match returns true */
+static int count_lines(const char *path, bool (*match)(const char *line))
+{
+	char *line = NULL;
+	size_t len = 0;
+	int count = 0;
+	FILE *f;
+
+	f = fopen(path, "r");
+	igt_assert(f);
+	while (getline(&line, &len, f) >= 0)
+		count += match(line);
+	free(line);
+	fclose(f);
+
+	return count;
+}
+
+static bool is_driver_header(const char *line)
+{
+	return strstr(line, "DRIVER:");
+}
+
+static bool is_engines_header(const char *line)
+{
+	return strstr(line, "ENGINES");
+}
+
+static bool is_pmu_init_error(const char *line)
+{
+	return strstr(line, "failed to init PMU");
+}
+
+/*
+ * Engine rows start with the class display name, e.g. "Render/3D/0 |"
+ * (or "GT:0 Render/3D/0 |" on xe). Client rows only use lowercase column
+ * names, so the capitalised class names don't match them.
+ */
+static bool is_engine_row(const char *line)
+{
+	static const char * const classes[] = {
+		"Render/3D/", "Blitter/", "Video/", "VideoEnhance/", "Compute/",
+	};
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(classes); i++)
+		if (strstr(line, classes[i]))
+			return true;
+
+	return false;
+}
+
 static bool chdir_to_tools_dir(void)
 {
 	char path[PATH_MAX];
@@ -171,4 +281,88 @@ int igt_main()
 		igt_assert_eq(igt_system_quiet("./intel_reg dump"),
 			      IGT_EXIT_SUCCESS);
 	}
+
+	igt_subtest("gputop_engine_discovery") {
+		int exec_return, pmu_err, drivers, headers, rows;
+		struct gputop_run run;
+
+		igt_require(access("gputop", X_OK) == 0);
+		igt_require_f(have_gputop_pmu_device(),
+			      "no i915/xe device\n");
+
+		exec_return = run_gputop(&run, "-n 1");
+		pmu_err = count_lines(run.err, is_pmu_init_error);
+		drivers = count_lines(run.out, is_driver_header);
+		headers = count_lines(run.out, is_engines_header);
+		rows = count_lines(run.out, is_engine_row);
+
+		gputop_run_cleanup(&run);
+
+		igt_assert_eq(exec_return, IGT_EXIT_SUCCESS);
+
+		/* Engines are only listed for devices with a usable PMU */
+		igt_skip_on_f(pmu_err, "PMU not accessible\n");
+
+		igt_assert_f(drivers, "no DRIVER header in gputop output\n");
+		igt_assert_f(headers, "no engines table in gputop output\n");
+		igt_assert_f(rows, "no engine rows in gputop output\n");
+	}
+
+	igt_subtest("gputop_no_crash_unprivileged") {
+		int exec_return;
+
+		igt_require(access("gputop", X_OK) == 0);
+		igt_require_f(geteuid() == 0,
+			      "dropping privileges requires root\n");
+		igt_require_f(igt_system_quiet("command -v setpriv >/dev/null 2>&1") == 0,
+			      "setpriv not available, cannot drop privileges\n");
+		igt_require_f(have_gputop_pmu_device(),
+			      "no i915/xe device\n");
+
+		/*
+		 * gputop should exit cleanly even when perf_event_paranoid
+		 * prevents PMU access. Run as an unprivileged user (uid/gid
+		 * "nobody" 65534) via setpriv so PMU access is actually
+		 * denied. Any non-signal exit code is acceptable, what we
+		 * must not see is a crash. The shell reports death by a
+		 * signal as 128 + signo, which is mapped to 99 here since
+		 * igt_system_quiet() cannot tell a signal from an exit code.
+		 */
+		exec_return = igt_system_quiet("setpriv --reuid=65534 --regid=65534 "
+					       "--clear-groups ./gputop -n 1; rc=$?; "
+					       "if [ $rc -ge 128 ]; then exit 99; fi; "
+					       "exit $rc");
+		/* 126/127: the unprivileged user cannot exec ./gputop */
+		igt_skip_on_f(exec_return == 126 || exec_return == 127,
+			      "cannot run gputop as an unprivileged user\n");
+		igt_assert_neq(exec_return, 99);
+	}
+
+	igt_subtest("gputop_pmu_sampling") {
+		int exec_return, init_err, headers, rows;
+		struct gputop_run run;
+
+		igt_require(access("gputop", X_OK) == 0);
+		igt_require_f(geteuid() == 0,
+			      "PMU sampling requires root / CAP_PERFMON\n");
+		igt_require_f(have_gputop_pmu_device(),
+			      "no i915/xe device\n");
+
+		exec_return = run_gputop(&run, "-n 2");
+		init_err = count_lines(run.err, is_pmu_init_error);
+		headers = count_lines(run.out, is_engines_header);
+		rows = count_lines(run.out, is_engine_row);
+
+		gputop_run_cleanup(&run);
+
+		igt_assert_eq(exec_return, IGT_EXIT_SUCCESS);
+		igt_skip_on_f(init_err, "PMU not accessible\n");
+
+		/* One engines table per iteration and device */
+		igt_assert_f(headers >= 2,
+			     "expected an engines table per iteration, got %d\n",
+			     headers);
+		igt_assert_f(rows >= headers,
+			     "engine rows missing from gputop output\n");
+	}
 }
-- 
2.56.1

