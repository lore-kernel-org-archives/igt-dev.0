Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33ABB606A320
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PrUfIUn2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D706810E33C;
	Tue,  1 Dec 2026 01:17:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 977A510E088
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087669; x=1827623669;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=EcEHB5DWcYjdaeAOVYp1NxOJkEtZ6p82HKXuifL3NOI=;
 b=PrUfIUn2fhmqX5a4h1Cz9dB4M64DBaV6YLJCj352f3MzFdyvoUY7f6vq
 2CTPOAc7oYN9+9RL67HyRVniWF6FxuDU2GnnjKNSS2yDQYhakR3psxsgQ
 dxV+xdrCEK9D1btW9rMSxYlzeJ2iaCP9jzSm8QVg3xFq0ZVwkQo8Bum9O
 /jaMoG6JSeskAx9lRmwJpNdcuj67A2F/sHWZDW6jvEca4jSPKxS8xCgND
 h6NvU6MrQVzbfz3HZII+X6tps58Pd5WF+V7xW0xuPmTLxuvqXFwCjOtPu
 nImdMnKOXcEjPBI8MvLuKwrZVEqSwmW1yClfefMpH8gKpTu6zS4PGWI5d Q==;
X-CSE-ConnectionGUID: 1d/FhvtXRE2xdk1tPxGmuA==
X-CSE-MsgGUID: F3oWay1cR7CIlrVp9089Gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4826951"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4826951"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:28 -0800
X-CSE-ConnectionGUID: 8yCE44DPSo22T8Ce9M6apQ==
X-CSE-MsgGUID: 1VirYNf2Ta2RzPtbNmNUNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12886596"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:27 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:27 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.60) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZAPuhhBEt9xlVnlrAaBtCSV3cQcl34xFc/45158QIVnV38sxQhxMBm4v7/wKlvXBhuv2w/6GNyp7sAs6D8nfoQ7lgST/ydb3/Sl9xkPe32kEyVgneTIgA58cCHBMPQf+S9PNbZlfl5T9Jc3KTr9OrK4zIA6zjDHZAWfL1iMxkmdbair5RwW9N5/61Juj5vm6KvMSyGygEUka1ZC+bHG4Lbm0S4TlTYwrvgg8X8erGEox0GC9nBbtOiSW/qEnUT+9nyJ9TpNbfN0ChInzbw+M+vBk7smQKeRgXJQ5R9lahvOla9ECqPsuEqrDEQAL4q7H9R30/2hD2jujiVmEHfqUXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EcEHB5DWcYjdaeAOVYp1NxOJkEtZ6p82HKXuifL3NOI=;
 b=pdCFdWlaMcQDQo8+nDJ0MdCTLwBrTavkApe9QW9pMx+g1grnqSNPq19SySNInqs4zPGX8qrqzwp7qo/M5Ia1NpVJ5ea2eSAxkkEO1m7b4+jWtPTzfdz+PTa3m12uTMD8fiVXfNmGP56aRFNGr+tygBKjiY6Bpwn8WMXHkGKWeI8wwyBByujcGo6kMq5J/Ql8rybgghJNG0mH3amL/YVfclivtYZwR2N4wuYPZ1ewJJO6sYm1yfEBY+ljwNuOecqndF8Vxl+RxrEFti6lf3AkcYI1Nua5P5zSTDWrzJ9i66vgx2hb6uGDY+lY6AmhiaO1eRSRgMrJWyHjoKtTSjL4JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:17 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:17 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Zack McKevitt
 <zachary.mckevitt@oss.qualcomm.com>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Subject: [PATCH i-g-t v5 06/11] lib/igt_drm_ras_nl: Add telemetry helpers
Date: Mon, 30 Nov 2026 20:14:01 -0500
Message-ID: <cdc5cfc2c882d43127b213138bea7c5d5be0991b.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0007.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::17) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 1044a6be-fd8f-4e4e-2b02-08df4f486b96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|261022105027099003|10067099003|11063799006|56012099006|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: N/wMyecoY8vHHvTPaL34GuC1KbM0MP+W4fPGGEBd9rGQe/WM7Ej7lN26QWPs1rWL1n8Gkj2Vc+i0CjRZlVN+pjBDbnf0uBcdBET96ODcJ6jdOpjyzzczNCgohpBCOqQJl/Fs25LlFT7T5+3Poy04MNq37H6iaKLmzFTJSh7Ir2M39Lk9XFnRpRUEN3joFxOPrWqrqHlvDUnSJAhRgw6+3/gqxBzqTU79E8QHxv+NKzHJz41JcFN8CGZtDuq5EoiMNs6ZznLTh0aRTfg2LCyhMQK0vRoVnEw+mOEifYG5Gfzn8yl+FPAJFZb8jhqlMaTVoDdL3heWGED90hzTTcqM6gooqDq2AxqGikso89CtkAaMvJlAd5q270OmnyrjSOgTx0rZKlA6zUiQ8TWqHLUjsoAY4bUFJeK9YQ/28uPWpOPBjV4Q5HYMgjN/e24dlWLtJmXhNe2kgXNq7IIkJ9JTzTB0Iwsq6yYM7aoi5/MFh9GonnydYtjUvPFyD5AqnEA+hObyTWa/DZDdYpQzqlUh/bmdfzfTzvkuG5r1nJEV2yRksmdeAcO0vTZ/bPlmJ10+xF6/WbLgg45+SvW1a1YeyrqqsRD3V2wcagdfIEtgDcblHxZabG3q8BIvmAaVPY4KGSuRYI/QD6a9Q0cJjJkdiDey9pgrmsyfSg7AbFSwG0g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DraltNq4eOTaP7FyGTk0liI9Qgpx8CzvzHYjN4qxECcynawnxv+0hh+NaIR3?=
 =?us-ascii?Q?PajWJE/VitGk2XpaI9XnX7PkAv7BVTALRbbk+3Hshk97a6iOL/YNSWZzcZo+?=
 =?us-ascii?Q?RTkMHfI3i5+m652/6OVIMOYX1P865XX0DGXZLaPSIcoT2b3n/qbKXLwEvqgu?=
 =?us-ascii?Q?dumeYksQk2IaUlBnyTioqiWpb8IOvKGekeBS+TD0oooSKUAltB8+70S6Zq5n?=
 =?us-ascii?Q?IKxZxQhYESX9m/vj9q+OoTbcsDwEwCnUzmED+SKWP9LJf5OVKQa1yIVC/iTO?=
 =?us-ascii?Q?Zby9aMlRzfeQcQP47A7c7R4wTFu5Q8ZBG4VKiAuos3cMwL61YHN2xHyX1/6b?=
 =?us-ascii?Q?1qqqWs92sbtmfca8+JWdfjZ6EXpoP96ZYrPclZnX6z/kZTAMPDLPpzbty9Sr?=
 =?us-ascii?Q?8wo1vYdW6tK/A8VrAULJo4+P7RHiPht2WBVQ+nw+y7hHqsoeJTPvQYguw2hF?=
 =?us-ascii?Q?tbxT5r01OqD1YbNsECZfrhuXoRXvkmZBYrorCU9MqQPx1GZPbsxXtg1UkcsD?=
 =?us-ascii?Q?lWmHLS37OIJbITewtRXGG0TfhCCYxFcU9f9CRyb0R1wUF1Kr3ycIWzl8H+c0?=
 =?us-ascii?Q?q++0J1KC6zYMoLtlGTMfpj+/5Jy67emNaflgYRL3RUsK0KFXpWlFg+ByGxSl?=
 =?us-ascii?Q?X4WgJU2K28xzwcX/05eRDDsWNwAYm2gOpiKKnbyEWV5aEGiQC6TQdm/Nd1Z7?=
 =?us-ascii?Q?7/nhWAlfqtqXmLKC8vQxIOOUIhLViIe34DgMiaGk4bhQ2/GbMErNNoa5ZRJJ?=
 =?us-ascii?Q?/lsR+bhHol8U41Ha2BuxVqkzUbGYu4NsHvwc5i97/0nvytdf2jRYql82nZe/?=
 =?us-ascii?Q?ObU5eleOFMWsmrgrJCJRwYMYTjdv+vUwTVjqRwfpQJfAaFKYnFtSAzxeM5gD?=
 =?us-ascii?Q?Zr1rtzqcGC/ctgAfc6JzsDDWYiX0V+EibQAxnoWpSt0ewbSUPfN4sMcpEQah?=
 =?us-ascii?Q?xwci/DDyde/5TK6pAbFqVU0RqRvEy0tdrNvXuIcX0WdjQs134ZDBSNtjS/YX?=
 =?us-ascii?Q?7o4IM4XrDFn9Pnpqj6I0Zo/vGZmeUqyQopSmon3bYtGCpVEIWRnYTJ1AZmLn?=
 =?us-ascii?Q?auAY5WEa2rqWvNK4Optv/OujLFA6AiemaZS+PpW934SLRhswUDVvEMh96mjD?=
 =?us-ascii?Q?ZJ3zM7qIALXKYW11yoM765yDwjYv1BN5CljUp8lz1Z5vpVfz2xSvbac3e9F4?=
 =?us-ascii?Q?IQ4N7hQSpazlRINLVH7pPr5pEFvoQRgUXnrNB+AqjrzXd+k/FH1H/89eCJzr?=
 =?us-ascii?Q?eMir9MAvMJC8wC3UoRZzaDFJwApvOqcmSy+54QnXwPmvVphYiCtc5sL4NJ4x?=
 =?us-ascii?Q?Sk8k9sTOd2AcwoFFLDnF2knjmyvBv6OiwajSslZfbBQQBdVWy6LccbOZ1UIC?=
 =?us-ascii?Q?vZcftD3Ej4qxtUlhBG9N3Rma2Rq51AJNgdGp/7CHLEFSWVg/vMmdhQFTL2CL?=
 =?us-ascii?Q?oVilm5lPm06pygHL5n3S3c1uj/3ctfkWeaAp8zrjiUHbtemEYwRmNlGHGFDH?=
 =?us-ascii?Q?oremVCqSijPrLB3YN2E5gdaBH6BeYfYGEOILqDyAZWgufO1I7I1LzRIP9AP+?=
 =?us-ascii?Q?7E2TVJVfXS4g5j1GHdvBT75KY7Us7a7JNG+y2nf0O6febp8v1JP7/H4hwRi5?=
 =?us-ascii?Q?Bfc+k41KWqcHia0j5WEdHKGP6eM423IC9sZN0QypDdA0qKW7HHDmbUcfEdsc?=
 =?us-ascii?Q?JvyHq89qZ/E9IItgx+pufKvQ8fnm371X/smrCqeQU5HWH3t3XMZcDh638/Gl?=
 =?us-ascii?Q?L3pQa1WK7g=3D=3D?=
X-Exchange-RoutingPolicyChecked: alkU0Lj8rqKb6hRNPX+PB2/FF/IYOk5c0Vfdy5aBKxqYXD422Ek3i4Oju6piDsbe9bsxPCN5Pk7j5sXFqDqQbtxXLl70Bh+ZMEFmvbadn1eoM/ZN35b+dE3CWqh4c3oQ1Px+/MzjUYPDv6qBTEcrtwRagIxfeG8kyNZzZjwV+RHn7V26qQay6abYtzh8+64QENIKsfDFd0ve+KMQFmh4yur+x7N3aOubc8i220Lth0ecsboePfnHP5wT93AewU2OIDrdShRJK1YxogMKQoqeYNl+8A+RDWml12Aq4LRNWrN8PoMIXwKJrQ7k1vxwN4uwG817i+rdBJ/r2Th5PDAsRA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1044a6be-fd8f-4e4e-2b02-08df4f486b96
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:17.3637 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 80Ap52W/WSfEA4ugppY8KnXjpW203QExuNEuVv3nP8dIyI7pumUtfiQBNUvNXy9zmK/o+nNEX/IkxUrvIvO40g==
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

Add igt_drm_ras_nl_list_telemetry_fields(), igt_drm_ras_nl_telemetry_get()
and igt_drm_ras_nl_telemetry_set() for telemetry nodes. The request
helper is split so that requests can carry more than the node ID.

v3:
 - Move nla_get_sint_any() next to nla_get_uint_any() (Zack).
 - Initialize the reply value and status before the request (Zack).

Cc: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Reviewed-by: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 lib/igt_drm_ras_nl.c | 199 ++++++++++++++++++++++++++++++++++++++++---
 lib/igt_drm_ras_nl.h |  21 +++++
 2 files changed, 207 insertions(+), 13 deletions(-)

diff --git a/lib/igt_drm_ras_nl.c b/lib/igt_drm_ras_nl.c
index 282648f55..177d2bc88 100644
--- a/lib/igt_drm_ras_nl.c
+++ b/lib/igt_drm_ras_nl.c
@@ -661,6 +661,17 @@ int igt_drm_ras_nl_wait_for_error_report_event(struct igt_drm_ras_nl_context *ct
 	return 0;
 }
 
+static uint64_t nla_get_uint_any(const struct nlattr *attr)
+{
+	return nla_len(attr) == sizeof(uint32_t) ? nla_get_u32(attr) : nla_get_u64(attr);
+}
+
+static int64_t nla_get_sint_any(const struct nlattr *attr)
+{
+	return nla_len(attr) == sizeof(int32_t) ? (int32_t)nla_get_u32(attr) :
+						  (int64_t)nla_get_u64(attr);
+}
+
 struct request_state {
 	struct igt_drm_ras_nl_context *ctx;
 	bool done;
@@ -699,24 +710,35 @@ static int request_dump_intr_cb(struct nl_msg *msg, void *arg)
 	return NL_OK;
 }
 
-/* Send @cmd and feed each reply to @parse until the reply, dump or ACK completes */
-static int request(struct igt_drm_ras_nl_context *ctx, uint8_t cmd, int flags,
-		   int node_attr, uint32_t node_id, nl_recvmsg_msg_cb_t parse, void *arg)
+static int request_alloc(struct igt_drm_ras_nl_context *ctx, uint8_t cmd, int flags,
+			 struct nl_msg **msg)
+{
+	if (!ctx || !ctx->sock || ctx->family_id < 0)
+		return -EINVAL;
+
+	*msg = nlmsg_alloc();
+	if (!*msg)
+		return -ENOMEM;
+
+	if (!genlmsg_put(*msg, NL_AUTO_PORT, NL_AUTO_SEQ, ctx->family_id, 0,
+			 flags | NLM_F_ACK, cmd, DRM_RAS_FAMILY_VERSION)) {
+		nlmsg_free(*msg);
+		return -ENOMEM;
+	}
+
+	return 0;
+}
+
+/* Send @msg and feed each reply to @parse until the reply, dump or ACK completes */
+static int request_send(struct igt_drm_ras_nl_context *ctx, struct nl_msg *msg,
+			nl_recvmsg_msg_cb_t parse, void *arg)
 {
 	struct request_state st = { .ctx = ctx };
-	struct nl_msg *msg;
 	struct nl_cb *cb;
 	int ret;
 
-	if (!ctx || !ctx->sock || ctx->family_id < 0)
-		return -EINVAL;
-
-	msg = nlmsg_alloc();
 	cb = nl_cb_alloc(NL_CB_DEFAULT);
-	if (!msg || !cb ||
-	    !genlmsg_put(msg, NL_AUTO_PORT, NL_AUTO_SEQ, ctx->family_id, 0,
-			 flags | NLM_F_ACK, cmd, DRM_RAS_FAMILY_VERSION) ||
-	    (node_attr && nla_put_u32(msg, node_attr, node_id))) {
+	if (!cb) {
 		ret = -ENOMEM;
 		goto out;
 	}
@@ -734,12 +756,30 @@ static int request(struct igt_drm_ras_nl_context *ctx, uint8_t cmd, int flags,
 		ret = nl_recvmsgs(ctx->sock, cb);
 
 	ret = st.error ?: (ret < 0 ? normalize_nl_error(ret) : 0);
+	nl_cb_put(cb);
 out:
 	nlmsg_free(msg);
-	nl_cb_put(cb);
 	return ret;
 }
 
+static int request(struct igt_drm_ras_nl_context *ctx, uint8_t cmd, int flags,
+		   int node_attr, uint32_t node_id, nl_recvmsg_msg_cb_t parse, void *arg)
+{
+	struct nl_msg *msg;
+	int ret;
+
+	ret = request_alloc(ctx, cmd, flags, &msg);
+	if (ret)
+		return ret;
+
+	if (node_attr && nla_put_u32(msg, node_attr, node_id)) {
+		nlmsg_free(msg);
+		return -ENOMEM;
+	}
+
+	return request_send(ctx, msg, parse, arg);
+}
+
 struct node_list {
 	igt_drm_ras_node_fn fn;
 	void *data;
@@ -829,3 +869,136 @@ int igt_drm_ras_nl_list_error_counters(struct igt_drm_ras_nl_context *ctx, uint3
 	return request(ctx, DRM_RAS_CMD_GET_ERROR_COUNTER, NLM_F_DUMP,
 		       DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID, node_id, error_counter_cb, &list);
 }
+
+struct telemetry_field_list {
+	igt_drm_ras_telemetry_field_fn fn;
+	void *data;
+};
+
+static int telemetry_field_cb(struct nl_msg *msg, void *arg)
+{
+	struct nlattr *tb[DRM_RAS_A_TELEMETRY_ATTRS_MAX + 1];
+	struct telemetry_field_list *list = arg;
+	struct igt_drm_ras_telemetry_field field = {};
+
+	if (genlmsg_parse(nlmsg_hdr(msg), 0, tb, DRM_RAS_A_TELEMETRY_ATTRS_MAX, NULL) ||
+	    !tb[DRM_RAS_A_TELEMETRY_ATTRS_FIELD])
+		return NL_SKIP;
+
+	field.field = nla_get_uint_any(tb[DRM_RAS_A_TELEMETRY_ATTRS_FIELD]);
+	if (tb[DRM_RAS_A_TELEMETRY_ATTRS_FIELD_NAME])
+		nla_strlcpy(field.name, tb[DRM_RAS_A_TELEMETRY_ATTRS_FIELD_NAME],
+			    sizeof(field.name));
+	if (tb[DRM_RAS_A_TELEMETRY_ATTRS_MODE])
+		field.mode = nla_get_uint_any(tb[DRM_RAS_A_TELEMETRY_ATTRS_MODE]);
+
+	list->fn(&field, list->data);
+
+	return NL_OK;
+}
+
+/**
+ * igt_drm_ras_nl_list_telemetry_fields - Call @fn for each telemetry field of a node
+ * @ctx: initialized DRM RAS netlink context
+ * @node_id: telemetry node ID
+ * @fn: called once per field
+ * @data: passed to @fn
+ *
+ * Returns: 0 on success, negative errno otherwise.
+ */
+int igt_drm_ras_nl_list_telemetry_fields(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+					 igt_drm_ras_telemetry_field_fn fn, void *data)
+{
+	struct telemetry_field_list list = { fn, data };
+
+	return request(ctx, DRM_RAS_CMD_TELEMETRY_LIST_FIELDS, NLM_F_DUMP,
+		       DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID, node_id, telemetry_field_cb, &list);
+}
+
+struct telemetry_reply {
+	int64_t *value;
+	int64_t *status;
+};
+
+static int telemetry_reply_cb(struct nl_msg *msg, void *arg)
+{
+	struct nlattr *tb[DRM_RAS_A_TELEMETRY_ATTRS_MAX + 1];
+	struct telemetry_reply *reply = arg;
+
+	if (genlmsg_parse(nlmsg_hdr(msg), 0, tb, DRM_RAS_A_TELEMETRY_ATTRS_MAX, NULL))
+		return NL_SKIP;
+
+	if (reply->value && tb[DRM_RAS_A_TELEMETRY_ATTRS_VALUE])
+		*reply->value = nla_get_sint_any(tb[DRM_RAS_A_TELEMETRY_ATTRS_VALUE]);
+	if (reply->status && tb[DRM_RAS_A_TELEMETRY_ATTRS_STATUS])
+		*reply->status = nla_get_sint_any(tb[DRM_RAS_A_TELEMETRY_ATTRS_STATUS]);
+
+	return NL_OK;
+}
+
+static int telemetry_request(struct igt_drm_ras_nl_context *ctx, uint8_t cmd, uint32_t node_id,
+			     uint64_t field, const int64_t *value, struct telemetry_reply *reply)
+{
+	struct nl_msg *msg;
+	int ret;
+
+	if (reply->value)
+		*reply->value = 0;
+	if (reply->status)
+		*reply->status = -1;
+
+	ret = request_alloc(ctx, cmd, 0, &msg);
+	if (ret)
+		return ret;
+
+	if (nla_put_u32(msg, DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID, node_id))
+		goto err;
+
+	if (nla_put_u64(msg, DRM_RAS_A_TELEMETRY_ATTRS_FIELD, field))
+		goto err;
+
+	if (value && nla_put_u64(msg, DRM_RAS_A_TELEMETRY_ATTRS_VALUE, *value))
+		goto err;
+
+	return request_send(ctx, msg, telemetry_reply_cb, reply);
+
+err:
+	nlmsg_free(msg);
+	return -ENOMEM;
+}
+
+/**
+ * igt_drm_ras_nl_telemetry_get - Read a telemetry field
+ * @ctx: initialized DRM RAS netlink context
+ * @node_id: telemetry node ID
+ * @field: telemetry field to read
+ * @value: set to the value read, only meaningful when @status is 0
+ * @status: set to the status reported by the device, -1 if not reported
+ *
+ * Returns: 0 if the read was performed, negative errno otherwise.
+ */
+int igt_drm_ras_nl_telemetry_get(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+				 uint64_t field, int64_t *value, int64_t *status)
+{
+	struct telemetry_reply reply = { value, status };
+
+	return telemetry_request(ctx, DRM_RAS_CMD_TELEMETRY_GET, node_id, field, NULL, &reply);
+}
+
+/**
+ * igt_drm_ras_nl_telemetry_set - Write a telemetry field
+ * @ctx: initialized DRM RAS netlink context
+ * @node_id: telemetry node ID
+ * @field: telemetry field to write
+ * @value: value to write
+ * @status: set to the status reported by the device, -1 if not reported
+ *
+ * Returns: 0 if the write was performed, negative errno otherwise.
+ */
+int igt_drm_ras_nl_telemetry_set(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+				 uint64_t field, int64_t value, int64_t *status)
+{
+	struct telemetry_reply reply = { NULL, status };
+
+	return telemetry_request(ctx, DRM_RAS_CMD_TELEMETRY_SET, node_id, field, &value, &reply);
+}
diff --git a/lib/igt_drm_ras_nl.h b/lib/igt_drm_ras_nl.h
index 4980904f8..1b2a8f164 100644
--- a/lib/igt_drm_ras_nl.h
+++ b/lib/igt_drm_ras_nl.h
@@ -95,9 +95,23 @@ struct igt_drm_ras_error_counter {
 	uint32_t value;
 };
 
+/**
+ * struct igt_drm_ras_telemetry_field - DRM RAS telemetry field
+ */
+struct igt_drm_ras_telemetry_field {
+	/** @field: Field ID, as defined by the device uAPI */
+	uint64_t field;
+	/** @name: Field name */
+	char name[IGT_DRM_RAS_NAME_LEN];
+	/** @mode: Supported access modes (enum drm_ras_telemetry_field_mode bits) */
+	uint64_t mode;
+};
+
 typedef void (*igt_drm_ras_node_fn)(const struct igt_drm_ras_node *node, void *data);
 typedef void (*igt_drm_ras_error_counter_fn)(const struct igt_drm_ras_error_counter *counter,
 					     void *data);
+typedef void (*igt_drm_ras_telemetry_field_fn)(const struct igt_drm_ras_telemetry_field *field,
+					       void *data);
 
 void igt_drm_ras_nl_cleanup(struct igt_drm_ras_nl_context *ctx);
 int igt_drm_ras_nl_init(struct igt_drm_ras_nl_context *ctx);
@@ -112,4 +126,11 @@ int igt_drm_ras_nl_list_nodes(struct igt_drm_ras_nl_context *ctx,
 int igt_drm_ras_nl_list_error_counters(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
 				       igt_drm_ras_error_counter_fn fn, void *data);
 
+int igt_drm_ras_nl_list_telemetry_fields(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+					 igt_drm_ras_telemetry_field_fn fn, void *data);
+int igt_drm_ras_nl_telemetry_get(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+				 uint64_t field, int64_t *value, int64_t *status);
+int igt_drm_ras_nl_telemetry_set(struct igt_drm_ras_nl_context *ctx, uint32_t node_id,
+				 uint64_t field, int64_t value, int64_t *status);
+
 #endif /* IGT_DRM_RAS_NL_H */
-- 
2.56.0

