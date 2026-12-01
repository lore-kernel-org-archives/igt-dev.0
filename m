Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738EC606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XrcdVtaU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2143710E354;
	Tue,  1 Dec 2026 01:23:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1865D10E354
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087673; x=1827623673;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=WLasNQrz6BxjKksQy1I59Ckyc3I17aLNl1w6ccDsLRM=;
 b=XrcdVtaUk/oQs1NntaVRbGInaT1d7Bq+FGsCnScoiuE944Y62jMcHBH0
 2tczoR+2wC3iPYxiXUCY8jYvKA+vVl0x5J628P5HbXbhQ56cXQYnkEfWL
 nbY4N8h95qzchy02aBeu+KqoReLKYvPbrxmHO5DTRH5VlDq1PL7DXbhST
 craH3GY3zKbxYCGB0yDTXq3bU2qX7NF276C9Myggy+Ke1suDWZgSwqLtg
 FlUBkZhMxe5tuOU3WWny77p2eqp0LagvXFoZi+kDv38Wt31SMS4QCIGWR
 N4tQqi42AMmmnW9wukvoqTnzdXbkZlWfwaIhgd2Xkuaw1sq1sEvwR2HoD Q==;
X-CSE-ConnectionGUID: 5Sbp3HE+T4mYRM3PmVXebA==
X-CSE-MsgGUID: aUbTTEAxSU6Dl3PZ9J1OIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5008994"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5008994"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:32 -0800
X-CSE-ConnectionGUID: 4D30c3g3QKqiQdBHwWFkNw==
X-CSE-MsgGUID: fvBctTsYQJCtR7p54fprlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13218702"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:31 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:30 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.60) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mp4UV5CyFi6FmPhjCEpFXCV/6VurIHhmjjX9lO3TAcl/OOnDlPhgRnY84fV/IKwo9z3zitMXWpWXCRhj/kHZwCYYB1Eh5r91tnz84dioArRHp69mBOI6NPvd8IAvb8KkgHrH7sbwVyc1kDjWB8kaPcL0zNTy3hVpHtwqN7DvVayO4i+clz15b9M7uDYKuXAynqEY+YhQE1B/4WSv3hsdcr+oPL15/lIRTp4U3gQZ6je0C/wF/fdFkgYAa2BQQhde/hl/BrjEOIBFGagxW5TvSQnQD5CtTDVi3FL7bRCDufBuSv9MDfu8RpLhNBiU7XtlxmwU5CB0eh3l/N6JLaHxtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WLasNQrz6BxjKksQy1I59Ckyc3I17aLNl1w6ccDsLRM=;
 b=jsJXT2BdCNTcqsm3yQy4WAZTU3OstORAoTOpjPehdIIA/xBuDv76y8xdqn7IQXPDxFekkjn2KyIvibnGJphtpAV4W9CTg3aXCngg54qXde/8uCHP342AGFCBrRGK9DeTaMIsPqPs9ouOanQlIazPN1xvsSxSuNrh3o6ZdEEghs5sIAVKxIjHOHHsvOQfW/w9DUk9EWsTrKSgY6wAJvxNbiB0lo40srbvbvu0LCU4X4mGK0UPay5hsoSmGuvRLiUbdLsd4KfAt8ye9uZb9supkXC02svNUctwaArDSgbDK8VRL8cjqanq9XBgnEALJwFM9kIagxCiWTwnrG2rQREibg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:24 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:24 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v5 09/11] lib/igt_drm_ras_nl: Add retired pages helpers
Date: Mon, 30 Nov 2026 20:14:04 -0500
Message-ID: <accaaaf5904b0f00f1fbe67c3801eb80a43b785a.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0077.namprd03.prod.outlook.com
 (2603:10b6:a03:331::22) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 7feeb222-b8f5-4712-2291-08df4f487015
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|10067099003|11063799006|56012099006|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: FzXOag2sjluOEfxjJwlPZyNZ3O4tWr0HV1/bJU1VY4zkc7iAT8V+azfBTDC4Ip3SYQqSCVNu3rAleKb6we8wYTbYA91AaCS7q4vHlFlSRZ2sPCYzbc4LS0QvkROO9V9r62ZSi7TWQFFghw5HGThuZdbTPtEED7gG8Kcay3hrmg9fQhkIMHS1uYYv9U4fgGXtC23ayxSYwV+S5kPrNot/2W9FVwSSUIaTsnhYsd/c+LiGBXm+vyTKRNpFfQApjDySDRWD+xxTnYLT6tyhvxPrfRs4h6PpsNnR9Ee95IGoolFfDw9BAdZVgXZASKo5n+z1P7fSxc4ct54kOLZdE6s6SP24rGFEit4NJc+sRUWkuNlicntCPqD+EK4ghyGvm/rsIgebtzEnOniwen7nysVbSFBb4V6h6kU6+nji1x1plljWsqMArTvkkwIimXbXSnDz6BkRFFJ19DW86v4yEoWqruLyo2qRRI+uo1ufdgbSQ4T2Ie78CSJJB4SBVsPmnNXq40alOGwXsBpUW4btJ5jW+oYFJGz0bHlOlm3CCGJ2k8Lo+iX8fDgPAgNWvXRd02JkwtDxc0EtfScSNZavZE4fhGmBUWZFczSKhmX8mgapwpcbuFXw6ikUqOa0Y+HZRMeesAkKH3vCrbfyKjH1zw8kIAbVdfrnMg6TPwOj+gCFu5A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(10067099003)(11063799006)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2scxx9JvH4WjoYrz4whvOYq3nUuU75k4FJRAK2OJFXDvqNKLwONPJhm/NU3Y?=
 =?us-ascii?Q?QkODQwE7PT/qB4YSFQGNHlyXVjkPA5euTZNHSR7etLdkV8gNnnvmm61tFGQg?=
 =?us-ascii?Q?Dwagd+dOMZF1alMl5WMjs/mxgUTr9N6mLhRe0qtYckGWD6FPwbbCOBLtR9JR?=
 =?us-ascii?Q?lnZMCuq1ypXqK92POiEo6r1qLZDDKHc+ZZ9hGNQmNP1shoZiFPbvgs0AIOxX?=
 =?us-ascii?Q?Vr0kprTYf3BJLDJlbc94kxdrNsnUzdHqDbND2cEs3tEDIwMmBLvAKlqM4hWD?=
 =?us-ascii?Q?Yg9PDiPWNeJqGM2+9at7nAUViHvn5QhAq0AWjrmZAT2VbXJLZ7n4pRWmwX1x?=
 =?us-ascii?Q?q5xMHq9uyil9H5fdhXJ2CNEHjzdyPIfY/g9oTV2C3N6VeSUzEs4I6JzCVnPO?=
 =?us-ascii?Q?NnMpVTxoPKYE7914m85lfv7BRsC65ZWFw2GpgGbVu0kh0pL+pE2omGXa/1CI?=
 =?us-ascii?Q?jjo0czZE5dm4oR+Teul1Lw3rob9HOMQcyR7zMlgtsqrqKrlnQKD+AYuebwHQ?=
 =?us-ascii?Q?jAA44fudqyV1vSYvEjha2sEui9dGjbsBTBBm2uJwH54z6VCHSSe0gcjxpS+2?=
 =?us-ascii?Q?pmO3+jrvkdRrHO8R64pNd+oNOUWvqIxZ+d+o+VXYdGMnM62YvqPHIExSymiR?=
 =?us-ascii?Q?NXv+zGw85WZCQxH/9kV2W8/NZm8aB83NanrxBGJhF1hkCLD1c1j0fVqyjto8?=
 =?us-ascii?Q?7iTocK0aUuza/Ce6uFxfY6D0GhDhB1g+9Q+SKW99kC8kTEzl/k1zyIkcpp4Y?=
 =?us-ascii?Q?kuGTgx9pZPJ+Y543QDuOE7p0gg5q2Kjoqfuc9Qk8JrR2rwEXmE/j1lfnIasY?=
 =?us-ascii?Q?SbY0bBkZuSZoJTo971sGnWUtQDlO+XOB0r6o6qyvh2s0HTeZB0xBmoxTECb+?=
 =?us-ascii?Q?vN6wyMxwZdmvR0hD7YPdoIeamGnnKPsEtCHZlDIiEYg1nMUxNHzpF8noMuG+?=
 =?us-ascii?Q?KTUz+he96cnwLMybCiOueac7pZWOuuee2nqKAiFPwDnyWQbysyVf+/gjCmph?=
 =?us-ascii?Q?GxwWEU1a7ChHlHsAZMcpw/LZiXYPmUaXSEg5I2/TXO+GS3IKh/VOYgKowPh+?=
 =?us-ascii?Q?JPAVwZbcK5jrVpKW/7b+21BzkgxUiFJteWgD+MKuGR/7IgwdiL/oyv5jltue?=
 =?us-ascii?Q?M7qB51YKo/UpBeObRmAtOO6YtSDK8zXUBxYT+cEe/SFdATFVy5jAgcqM1c2O?=
 =?us-ascii?Q?qPl8wTSGmtLDWzxYYg+Ikgi84mth/debF1R6TCjuRzMQsUPU21f5XtRKV0xG?=
 =?us-ascii?Q?7LUUfdwSWwyjmrhL6uq/ShpyOp7IBBoS693Qq+W2gejK37ErGx3QRgx6Ucac?=
 =?us-ascii?Q?kNdLo2VPPrDx9KF7pEQuXtMC/MqRfoxeVYCrA6Add5yi9ZT3dSTquQDyFG5/?=
 =?us-ascii?Q?WyTls8qdPwy15pMrU6YOEy5fXmwP0Zba/gbVrxlwJZJYHFtrBRA+KPmnq0rm?=
 =?us-ascii?Q?nAZML0FNaCQs6AZwIWC+HBYo8zoMh+yzhfwpG0sbRKEJsE2jHmviCdTLLGeR?=
 =?us-ascii?Q?P3zTV9aeWSSYG8ZcvVlQdhTw3XNobZLMpodaXCcn0/XBR2o691E7S8Bsew2I?=
 =?us-ascii?Q?lF4Hrn/CrrdOT4q8nUvicUdKg3KVVB9yhhyhXwsr0PpmwECm2dEMQ3kjvDV+?=
 =?us-ascii?Q?wFVs+FqCfeQu2oDKY47p9Qb8/TsKPUyXjGanZ2x/5sISFWhOOu1B26FQ5Ihc?=
 =?us-ascii?Q?WuLk0JOd/eVQaqQPlBn6vwSjb58/e/9M3ma3VuxabKoY6mqg9wHUMvbUCNBO?=
 =?us-ascii?Q?G2iSQ6/G3A=3D=3D?=
X-Exchange-RoutingPolicyChecked: aqnU9/9PeKCo1rei7C4B+L01K9n4dnUqBM1JKnGJmNO0cz5+ux7mQ5XNs0pmOJ8LYErLoLaOm6eW9Wx4EpmZmdS1KY6WCWD+o4VBjgluQI4NDpZmgLCBZgCNLGudVBSxoXjoiXA95QgaSLLCdjXoz/rRdZkCnbcOhotjbtGO3YBuu0a762csCqHYc46C9iDxeLNUxNnQHmeH/7UXJFkPXL2iVX0gQOg7QSy+mR4E2lRxdiE9s8i8PnAIsKCCWL22D/CYi3ckfOx7s5wp/Gr8uPmI/o7g0tGyXXw8zQkODo98MnUpOWIxZTWGlrVkwRi5ixBMmiCbFE3yPp49BJb/1Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7feeb222-b8f5-4712-2291-08df4f487015
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:24.8665 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8bx5HLUHGrhbbt+OOAc/FJ8FpsujchgmBu6PVtYbforb//DSow9iXqdlyX5CHgA9UTj8tabYl1HFJDPv//2pjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7374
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add igt_drm_ras_nl_get_retired_pages_info() and
igt_drm_ras_nl_list_retired_pages() for retired-pages nodes.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 lib/igt_drm_ras_nl.c | 76 ++++++++++++++++++++++++++++++++++++++++++++
 lib/igt_drm_ras_nl.h | 18 +++++++++++
 2 files changed, 94 insertions(+)

diff --git a/lib/igt_drm_ras_nl.c b/lib/igt_drm_ras_nl.c
index 177d2bc88..45173bfcc 100644
--- a/lib/igt_drm_ras_nl.c
+++ b/lib/igt_drm_ras_nl.c
@@ -1002,3 +1002,79 @@ int igt_drm_ras_nl_telemetry_set(struct igt_drm_ras_nl_context *ctx, uint32_t no
 
 	return telemetry_request(ctx, DRM_RAS_CMD_TELEMETRY_SET, node_id, field, &value, &reply);
 }
+
+static int retired_pages_info_cb(struct nl_msg *msg, void *arg)
+{
+	struct nlattr *tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX + 1];
+	uint64_t *max_pages = arg;
+
+	if (genlmsg_parse(nlmsg_hdr(msg), 0, tb, DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX, NULL) ||
+	    !tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES])
+		return NL_SKIP;
+
+	*max_pages = nla_get_uint_any(tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES]);
+
+	return NL_OK;
+}
+
+/**
+ * igt_drm_ras_nl_get_retired_pages_info - Get the retired page limits of a node
+ * @ctx: initialized DRM RAS netlink context
+ * @node_id: retired-pages node ID
+ * @max_pages: set to the maximum number of pages that can be retired
+ *
+ * Returns: 0 on success, negative errno otherwise.
+ */
+int igt_drm_ras_nl_get_retired_pages_info(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+					  uint64_t *max_pages)
+{
+	return request(ctx, DRM_RAS_CMD_GET_RETIRED_PAGES_INFO, 0,
+		       DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID, node_id,
+		       retired_pages_info_cb, max_pages);
+}
+
+struct retired_page_list {
+	igt_drm_ras_retired_page_fn fn;
+	void *data;
+};
+
+static int retired_page_cb(struct nl_msg *msg, void *arg)
+{
+	struct nlattr *tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX + 1];
+	struct retired_page_list *list = arg;
+	struct igt_drm_ras_retired_page page;
+
+	if (genlmsg_parse(nlmsg_hdr(msg), 0, tb, DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX, NULL) ||
+	    !tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS] ||
+	    !tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE] ||
+	    !tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS])
+		return NL_SKIP;
+
+	page.address = nla_get_uint_any(tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS]);
+	page.size = nla_get_uint_any(tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE]);
+	page.status = nla_get_u32(tb[DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS]);
+
+	list->fn(&page, list->data);
+
+	return NL_OK;
+}
+
+/**
+ * igt_drm_ras_nl_list_retired_pages - Call @fn for each retired page of a node
+ * @ctx: initialized DRM RAS netlink context
+ * @node_id: retired-pages node ID
+ * @fn: called once per page, in increasing address order
+ * @data: passed to @fn
+ *
+ * @ctx->dump_interrupted tells whether the list changed while it was read.
+ *
+ * Returns: 0 on success, negative errno otherwise.
+ */
+int igt_drm_ras_nl_list_retired_pages(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+				      igt_drm_ras_retired_page_fn fn, void *data)
+{
+	struct retired_page_list list = { fn, data };
+
+	return request(ctx, DRM_RAS_CMD_GET_RETIRED_PAGES, NLM_F_DUMP,
+		       DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID, node_id, retired_page_cb, &list);
+}
diff --git a/lib/igt_drm_ras_nl.h b/lib/igt_drm_ras_nl.h
index 1b2a8f164..1abbbcdb4 100644
--- a/lib/igt_drm_ras_nl.h
+++ b/lib/igt_drm_ras_nl.h
@@ -107,11 +107,25 @@ struct igt_drm_ras_telemetry_field {
 	uint64_t mode;
 };
 
+/**
+ * struct igt_drm_ras_retired_page - DRM RAS retired page
+ */
+struct igt_drm_ras_retired_page {
+	/** @address: Device address of the page */
+	uint64_t address;
+	/** @size: Size of the page in bytes */
+	uint64_t size;
+	/** @status: Retirement status (enum drm_ras_retired_page_status) */
+	uint32_t status;
+};
+
 typedef void (*igt_drm_ras_node_fn)(const struct igt_drm_ras_node *node, void *data);
 typedef void (*igt_drm_ras_error_counter_fn)(const struct igt_drm_ras_error_counter *counter,
 					     void *data);
 typedef void (*igt_drm_ras_telemetry_field_fn)(const struct igt_drm_ras_telemetry_field *field,
 					       void *data);
+typedef void (*igt_drm_ras_retired_page_fn)(const struct igt_drm_ras_retired_page *page,
+					    void *data);
 
 void igt_drm_ras_nl_cleanup(struct igt_drm_ras_nl_context *ctx);
 int igt_drm_ras_nl_init(struct igt_drm_ras_nl_context *ctx);
@@ -132,5 +146,9 @@ int igt_drm_ras_nl_telemetry_get(struct igt_drm_ras_nl_context *ctx, uint32_t no
 				 uint64_t field, int64_t *value, int64_t *status);
 int igt_drm_ras_nl_telemetry_set(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
 				 uint64_t field, int64_t value, int64_t *status);
+int igt_drm_ras_nl_get_retired_pages_info(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+					  uint64_t *max_pages);
+int igt_drm_ras_nl_list_retired_pages(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+				      igt_drm_ras_retired_page_fn fn, void *data);
 
 #endif /* IGT_DRM_RAS_NL_H */
-- 
2.56.0

