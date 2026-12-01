Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8F5606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=niS80csV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4492A10E378;
	Tue,  1 Dec 2026 01:25:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15C4110E0E2
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087677; x=1827623677;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=tu741RUQsLSu8YZ+z7Hi6+OHCUlEs2yQbXpYhcRsZH4=;
 b=niS80csVTFl0uc3UvFUX1InvcoOaBrLko6W4vn3CZxLvgBTx6cRfHAwa
 +A8oFNR9L0XzHt49ii3uavFLNixfmq0qId5BusCIifXrRpxj1ZPeeRXpT
 NCewg3Y7C2IrlS+P/0DB8S9uq54SPeIQgsxAwiKJZniabvTZehhdehnmz
 erNY33nB3NvJyv9ZagyhNrK8t71eQRFYR5LUDJXGpRBAywbsDePXvpxo9
 BwHiCPqYQV45i6d1aybsiyu2OaVxLAMzsSiUgusGdi25BI4TO4IMe3kh3
 PBHxEPUGyx5zfQnmihAI50dertOhqd3jRnp5Gcc65Lz6s8qwlLPJLj9pY g==;
X-CSE-ConnectionGUID: 4SS/q6QYTruSUr0TklKHVA==
X-CSE-MsgGUID: Qe4pa4AZTDyS9qQqRNVXNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5008998"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5008998"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:36 -0800
X-CSE-ConnectionGUID: J9dW1E4ZSQianP1YcN5nbQ==
X-CSE-MsgGUID: +72g6hcnQ4KQckqsnb4lBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13218711"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:35 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:34 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:34 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.62) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oy31BqCuFdF/bnR2iMfs612DmareuZpzxuFlXAbcNZ2E5CuLneh/Rg3IySJUwLRCwdnB3nwggWDwoubXez0tsidjQllTpc0Gg+VjxOurqe2O5wozBhdHaSMc7G1Epmy7mk2EV7VfBqvsPGjIt90pcv3dHl9esSHq6dTEY7Du29Oos1AxZfFw9KPAJsPPImkUnwtYmkBPXs/xrdSaLyZQT+q5uRf4BoAZIT+AluGVI1bCcM6jX0t4/f1zzTEcE2cV/Xaj441CLVmrLr2SogSbf2RstjGO1iYeEdgdKXxI6viel2m193Bg8YObvezt4nWmDqltcnKxnYERtfBVnQnUng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tu741RUQsLSu8YZ+z7Hi6+OHCUlEs2yQbXpYhcRsZH4=;
 b=jl7HqzdsoZxBz6DLkmgRFOy6er0wHcTE5Ke21mxZ0MbTZo9Q+0HJO1Kqlcjg0agONOTnqg4rYqCDLXJuZZxxBo0Mgs7QZBXkq/EtYAR8p767ihzzzhC8mH/60GIyZqwXx5NYbnAQBnJhy0taXyzxfwf8IRWEX1NGmS4GsArFxmFKFcUmQT6WyvTCgL9TEydz++P8bmfYrUxMstOZLCgo7QkTJXEkAnTxPDJKxHKDk47C9JdLTjtbo45BQABsFdUBJw7BPxBhSc9T76Su19p1QTiwa7J77oi4nldfOxtJL+n/hNqe7tqVooR6kWVBRGo4tgY/K7QEBUQYcU0dFmtOXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:30 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:30 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v5 11/11] tests/intel/xe_drm_ras: Test retired pages
Date: Mon, 30 Nov 2026 20:14:06 -0500
Message-ID: <ae71cb490fbeae825c98f11e13d86d3a1de60159.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796078753.git.rodrigo.vivi@intel.com>
References: <cover.1796078753.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0080.namprd03.prod.outlook.com
 (2603:10b6:a03:331::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e4e9c1e-802b-4d32-178b-08df4f48734d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|22082099003|6133799003|261022105027099003|10067099003|5023799004|11063799006|56012099006|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261022113327099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 6wFLsS0MLTbyKinX+7gUAFeFOUEWppPYoRJxps4p/kAAxpiaFUKgubpdwFbYzGf5qcxjSNgyqnpQRJt1uKQlVrbDZeSwDQN5lxj8YDQMqvKLWD8X/XcW3tEZJQolgzzOrwfS0MSdoikvqF3VSYkxX5fuirwlb1ItpdZsA5FSWTLoKx9Wjmcz2dI/+6upZD0vmOjfai5PYKcysDMrkwixwKaxWrBad3okMr2Be0g0uiCKNfqOloZCefUhWIndYClEiq9XThJuov0FyrlTg8kSW49TMhDj6WpIvHj1dEE05ph8uxuNA5JvAoDdaXxLCHcH0yZHB2UswCr49Jt8YCYo4mpJO7dhIfi0eRLveffFS69YtuOQD8wVZZ5De92dCPCzqrJn7vUm0OS603ljAxgTUu9HMa9rDobmXKHpCbn62Y3iHnnJ0IDQIjoGCPdPve/86UKTou9Nn4X3MLScu9sDU/bYjUQaRjAAWU2CHV3RSiHrPj/9Q60w6l8iUm4cPI8j9iZvMBXNs5OuNjyQpn8p0fy/Lm8GJ8IG1g2ZIVBp4glrdlhcDKdSmBMKXkUJdK7JAc2KW+A2hDsdcxRFVqHylMM+ngoukp4L0NLbjKBYkQJaXEZioExSL4TlNVfaPPp7M56rqs2f8VB/b+aWA2fYyr33KsB5LWRO088d1WVexAA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(22082099003)(6133799003)(261022105027099003)(10067099003)(5023799004)(11063799006)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022113327099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MFZVektjbkQwa29EUXpEQnMxU2dOTW1vVW83RmUxeTAwQndMRkhweURWT1Vz?=
 =?utf-8?B?bVRJaTBia25oUDYrSUtRMEVsOUVYclpvQ0VVcVlxN3FBNlg5cFlBTXZaYWNH?=
 =?utf-8?B?Y0tYSHhyYjZWOWhjUkdGRkhmUlB5bSswM3NScGc0QUJTZ0FWYUN0OXJCY1c1?=
 =?utf-8?B?MUpwRmtqZk9GL25LSGw4cENFRHBLMUJPYWtyVVJSOHFOb0h2Z2dSakZnbHNS?=
 =?utf-8?B?SWNqdFlwTm5SbVM5T0V0QTRDbEFCT0xEa1ZObVczUEh6VHQ2VXpPNldEYmg3?=
 =?utf-8?B?OUJFcWFnYjdXcEVnZU9kOWlBdXRKTDI2cGlnY3Q1M3lqZ1k2a2ZtK1g3bUh3?=
 =?utf-8?B?aHVUMVBqcy9SbU9iaUFPZFo0NVB6SkJ5bzZQbitMR1ZvcDBpZVZjY2FxL0JJ?=
 =?utf-8?B?MDJQM2NRaGJiMHladkgzbVdGZjBrZGVhbUJkZmZGT3BrSlZuOTY0dElmTURx?=
 =?utf-8?B?RkJra0V2bzN1NmRWdGJkcytLNGlBNGlQRFM5alp4aW02Q3BzeDhsb05OOXNH?=
 =?utf-8?B?YWZhQ2NZeUxISk5CSmNPV25kWnY0N2ZDakpHVUZQUTlFcmZ4cU1UNVMzeDFo?=
 =?utf-8?B?dFRZVkorWHlvU3dhcm9kekVFemwxNk1lcFgvZS80NzB6M1Q3VHoxL0ZGVTRv?=
 =?utf-8?B?NnJDWmQvZ1JyQm5ONmVVK0FsQ21TNXJIcGw1YzR0LzhkRkV1Zm5BTkxFWTdm?=
 =?utf-8?B?WWtxa0tCRkdyQlpabHVoYS90TGZ1Y1dJVU9FNXZ0dU04SzliQ3IvWkFwbmRE?=
 =?utf-8?B?cnZ4N2F6djRLQ0hSanJ0TUZJRlI2TVZjdzY4c2tYQ052OWxEVjczMmxkSjdL?=
 =?utf-8?B?YWJmZVZsUUpScHF5Y2tYTlBSbzU3M2xQYk1sRDVhdGM4SDFwdHdsbXY0cW4v?=
 =?utf-8?B?amtLckdnS3UxTVNNVDdWSG5IeG01ZzNNLy8yQWpuUmlTVHZkVDRaN3lGY3c0?=
 =?utf-8?B?aE9HOW9peGQ2dFliZGlDWWE3TDV1VUs3K05PUXRhVFN5c2xwZy9mZEY3WXlB?=
 =?utf-8?B?REw5VWUwQ3hrMEVQa3JFaWVNTkh1S3VmTmlyWTJNV2E5WWc3dlZQVmt3Z21X?=
 =?utf-8?B?WXNwUFF4WFBTbjVrWnhQQ01wajlFN296MlorT0svOVhkR29RYk9MTHlWZnho?=
 =?utf-8?B?MGVZbFpsNU9GZjd0SndGYXM3dks3VzRHQVlpdFZWc2g2b1lqbWVUajFVRVlT?=
 =?utf-8?B?cmx0R1VoWmlwaGVBR1BiakduUytsd2VXZWwxNjUyQkxnOERoVnppQ2loakdW?=
 =?utf-8?B?WmxoUVB5bktHYWRKT2xoVXZHZU4rd1I4WkRoUXZScTB5aVZzZ1VKa0tEVW9s?=
 =?utf-8?B?eENNK1RFSkJtV2dCaWlNVmVLUlF0eW5HNnRlMUtTTXhkUklTc2ZoQ0pWNTlP?=
 =?utf-8?B?a1ZZajdzMGtMc3NaZ25aZCtNS2xEYjZmSWxubjQzb2V5NUdNeFhHVExwY2hP?=
 =?utf-8?B?WWdLYUVRajV1YU9SR0F0U2hzSWdUUWNwMlE2azZMdGJDWVEvdWFZdW1OeTdY?=
 =?utf-8?B?K3ZnR1RBZ2swSmpaSFpxQzZLSU1ocWFkM0h0TlF6OUR1aXNHZEY0S0hITk5z?=
 =?utf-8?B?OS9tVmMrRjZlN2NNWWc2dFF6dStaL0R1Q0EvaW40RlR2bDd5TzRFWHI4cllP?=
 =?utf-8?B?WS9GYVhCSm9ldkZBNHprQ09SUkJ4bWkzcm5RZlhsb0JGRlA2VVBLb05QUEtS?=
 =?utf-8?B?SUNoa1BYRXNzNXZkaTR3WkNMbFNWMEg4Uzg5RjlRV0N4SE5EWVU0a0RMNU9r?=
 =?utf-8?B?eFpXK1F4cldDUjQ1ZUFUenRxQVVyOVExWm5JTHdGYkJ4ZG5XMm44YWovVWxx?=
 =?utf-8?B?R0d0bWl0bjlCSlhoUkNhdUZJMnFMVVBrdGkzS2NGUDdJQ2x1ck5mdmtIZkJh?=
 =?utf-8?B?aGtoSmpwcnhDWXUvbTRWRnJDQk9TQWkzRmU2UG0zdGJPRkFuWmNKeWVwczRP?=
 =?utf-8?B?VFptSGpOK2QybGhCeWlwWWJWNHQ4TEFDR2xCNWp4T2JXTGxURnpqUzRBa0x5?=
 =?utf-8?B?QXBkekd1dExrY2M3TTVsOW9oQStGblBmeVo5Sit1b21hSy9CdXFmbW1ISFRZ?=
 =?utf-8?B?UHZEeXZrZG55SmZRaTVHR3REVW9rWTlvL1p4aHJvWlR6S1FKV1BLSU9HVXJm?=
 =?utf-8?B?TDFwdS96YkdqWm51a2t2bk9SME95NHI4V3MxMFp3Vlo2UDIvWEFJZTBMK3I0?=
 =?utf-8?B?SGpuR2RqNTdZN3JzcjMrWG1YNGJwdE9xOTZ6U0VMbHFEbkd6VEg0aHR3ZDhO?=
 =?utf-8?B?YTJHMTRzSEpPVStZTlpZa3lPeVdRSmM2a3l5YUxZN2c5QTFtOEpBZ3NMU204?=
 =?utf-8?B?MWs5WWdxVDdxZ1prSHNwTUlHVnplUEdmbTR4RnI1eUNSTHF6ZWphZz09?=
X-Exchange-RoutingPolicyChecked: I0ytLBet86Aotrr6O27LbNK6Ldd7ch/Dyd394Fnooaim8L3Ze1uNUBzjpJL70qh8wbMAs3c213W7vvWNp3GE2ZawwnT21Z9vAEnJRuDAIPZkDVxtlc32oO1U8alLsWAnWpBFlal9MgeT7UZV4oCMVdU/NuG7weGr/fti9RVOncIblYB/rW+G08nZmNMFgTjvWYey4is0ajODgLQTXA3qdclb6lb0cp1M8kVJKEDDCT6Ed4JQBeUx7sLKdym8F9iidaHu0B7k0fZWQx0hX7WeeTDfdBpBy3f5GDW6eOkUzLputYU2SiyeNPUC50pPKS3zFqeMHJEt0KzYfrJBw/n+0Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e4e9c1e-802b-4d32-178b-08df4f48734d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:30.2860 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4NTZ3L6XUQ3gv0nZVwLGzMNkkt9wPMyXizkavUck4fqURo+qp5KkzuACGSK6+AtXcmawPWWPzRD+R6yr26ZnAg==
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

Check the retired-pages node of the device:
 - retired-pages-info: the node reports a page limit.
 - retired-pages-inject: pages injected through the VRAM page fault
   debugfs interface are listed over netlink, in address order, exactly
   as in vram_bad_pages.
 - retired-pages-invalid-node: requests on an unknown node or on a node
   of another type fail with -ENOENT.

Tested on BMG with simulated retired pages.

v4:
 - Sort the pages before comparing, drm-ras does not sort them anymore.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 tests/intel/xe_drm_ras.c | 217 +++++++++++++++++++++++++++++++++++++++
 tests/meson.build        |   1 +
 2 files changed, 218 insertions(+)
 create mode 100644 tests/intel/xe_drm_ras.c

diff --git a/tests/intel/xe_drm_ras.c b/tests/intel/xe_drm_ras.c
new file mode 100644
index 000000000..3be002040
--- /dev/null
+++ b/tests/intel/xe_drm_ras.c
@@ -0,0 +1,217 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+/**
+ * TEST: DRM RAS netlink interface
+ * Category: Core
+ * Mega feature: RAS
+ * Sub-category: RAS tests
+ * Functionality: drm-ras
+ * Test category: functionality test
+ *
+ * SUBTEST: retired-pages-info
+ * Description: Check that the retired-pages node reports its page limit
+ *
+ * SUBTEST: retired-pages-inject
+ * Description: Inject VRAM page faults and check that the retired pages
+ *	reported over netlink match vram_bad_pages in debugfs
+ *
+ * SUBTEST: retired-pages-invalid-node
+ * Description: Check that retired pages requests fail on other nodes
+ */
+
+#include <fcntl.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "igt.h"
+#include "igt_debugfs.h"
+#include "igt_device.h"
+#include "igt_drm_ras_nl.h"
+#include "igt_sysfs.h"
+
+#define FAULT_INJECT_DIR	"inject_mempage_offline"
+#define TRIGGER_FILE		"inject_mempage_offline_trigger"
+#define VRAM_BAD_PAGES		"vram_bad_pages"
+#define INJECT_PAGES		5
+
+struct nodes {
+	const char *device;
+	int64_t retired_pages;
+	int64_t other;
+	uint32_t max_id;
+};
+
+struct pages {
+	struct igt_drm_ras_retired_page *page;
+	int count;
+};
+
+static void find_nodes(const struct igt_drm_ras_node *node, void *data)
+{
+	struct nodes *nodes = data;
+
+	nodes->max_id = max(nodes->max_id, node->id);
+
+	if (strcmp(node->device_name, nodes->device))
+		return;
+
+	if (node->type == DRM_RAS_NODE_TYPE_RETIRED_PAGES)
+		nodes->retired_pages = node->id;
+	else
+		nodes->other = node->id;
+}
+
+static void add_page(const struct igt_drm_ras_retired_page *page, void *data)
+{
+	struct pages *pages = data;
+
+	pages->page = realloc(pages->page, (pages->count + 1) * sizeof(*page));
+	igt_assert(pages->page);
+	pages->page[pages->count++] = *page;
+}
+
+static void netlink_pages(struct igt_drm_ras_nl_context *ctx, uint32_t node,
+			  struct pages *pages)
+{
+	*pages = (struct pages) {};
+	igt_assert_eq(igt_drm_ras_nl_list_retired_pages(ctx, node, add_page, pages), 0);
+	igt_assert(!ctx->dump_interrupted);
+}
+
+static int cmp_address(const void *a, const void *b)
+{
+	const struct igt_drm_ras_retired_page *pa = a, *pb = b;
+
+	return pa->address < pb->address ? -1 : pa->address > pb->address;
+}
+
+static void debugfs_pages(int fd, struct pages *pages)
+{
+	struct igt_drm_ras_retired_page page;
+	char *buf, *line, *save;
+	uint64_t pfn, size;
+	char flag;
+	int dir;
+
+	dir = igt_debugfs_dir(fd);
+	buf = igt_sysfs_get(dir, VRAM_BAD_PAGES);
+	close(dir);
+	igt_assert(buf);
+
+	*pages = (struct pages) {};
+	for (line = strtok_r(buf, "\n", &save); line; line = strtok_r(NULL, "\n", &save)) {
+		if (sscanf(line, "0x%" SCNx64 " : 0x%" SCNx64 " : %c", &pfn, &size, &flag) != 3)
+			continue;
+
+		page.address = pfn * getpagesize();
+		page.size = size;
+		page.status = flag == 'R' ? DRM_RAS_RETIRED_PAGE_STATUS_RETIRED :
+			      flag == 'P' ? DRM_RAS_RETIRED_PAGE_STATUS_PENDING :
+					    DRM_RAS_RETIRED_PAGE_STATUS_FAILED;
+		add_page(&page, pages);
+	}
+	free(buf);
+
+	qsort(pages->page, pages->count, sizeof(*pages->page), cmp_address);
+}
+
+static void inject_page(int fd)
+{
+	if (igt_debugfs_exists(fd, FAULT_INJECT_DIR "/probability", O_WRONLY)) {
+		igt_debugfs_write(fd, FAULT_INJECT_DIR "/probability", "100");
+		igt_debugfs_write(fd, FAULT_INJECT_DIR "/times", "1");
+	}
+
+	igt_debugfs_write(fd, TRIGGER_FILE, "0");
+}
+
+static void test_info(struct igt_drm_ras_nl_context *ctx, uint32_t node)
+{
+	uint64_t max_pages = 0;
+
+	igt_assert_eq(igt_drm_ras_nl_get_retired_pages_info(ctx, node, &max_pages), 0);
+	igt_assert_lt_u64(0, max_pages);
+}
+
+static void test_inject(int fd, struct igt_drm_ras_nl_context *ctx, uint32_t node)
+{
+	struct pages before, after, debugfs;
+	int i;
+
+	igt_require(igt_debugfs_exists(fd, TRIGGER_FILE, O_WRONLY));
+	igt_require(igt_debugfs_exists(fd, VRAM_BAD_PAGES, O_RDONLY));
+
+	netlink_pages(ctx, node, &before);
+
+	for (i = 0; i < INJECT_PAGES; i++)
+		inject_page(fd);
+
+	netlink_pages(ctx, node, &after);
+	igt_require_f(after.count != before.count, "VRAM page fault injection not active\n");
+	igt_assert_eq(after.count, before.count + INJECT_PAGES);
+
+	qsort(after.page, after.count, sizeof(*after.page), cmp_address);
+
+	debugfs_pages(fd, &debugfs);
+	igt_assert_eq(debugfs.count, after.count);
+	for (i = 0; i < after.count; i++) {
+		igt_assert_eq_u64(after.page[i].address, debugfs.page[i].address);
+		igt_assert_eq_u64(after.page[i].size, debugfs.page[i].size);
+		igt_assert_eq_u32(after.page[i].status, debugfs.page[i].status);
+	}
+
+	free(before.page);
+	free(after.page);
+	free(debugfs.page);
+}
+
+static void test_invalid_node(struct igt_drm_ras_nl_context *ctx, struct nodes *nodes)
+{
+	struct pages pages = {};
+	uint64_t max_pages;
+
+	igt_assert_eq(igt_drm_ras_nl_get_retired_pages_info(ctx, nodes->max_id + 1, &max_pages),
+		      -ENOENT);
+	igt_assert_eq(igt_drm_ras_nl_list_retired_pages(ctx, nodes->max_id + 1, add_page, &pages),
+		      -ENOENT);
+
+	if (nodes->other >= 0)
+		igt_assert_eq(igt_drm_ras_nl_list_retired_pages(ctx, nodes->other, add_page,
+								&pages), -ENOENT);
+
+	igt_assert_eq(pages.count, 0);
+}
+
+int igt_main()
+{
+	struct igt_drm_ras_nl_context ctx;
+	char slot[NAME_MAX];
+	struct nodes nodes = { .device = slot, .retired_pages = -1, .other = -1 };
+	int fd;
+
+	igt_fixture() {
+		fd = drm_open_driver(DRIVER_XE);
+		igt_device_get_pci_slot_name(fd, slot);
+		igt_require_f(!igt_drm_ras_nl_init(&ctx), "drm-ras netlink not available\n");
+		igt_assert_eq(igt_drm_ras_nl_list_nodes(&ctx, find_nodes, &nodes), 0);
+		igt_require_f(nodes.retired_pages >= 0, "No retired-pages node on %s\n", slot);
+	}
+
+	igt_subtest("retired-pages-info")
+		test_info(&ctx, nodes.retired_pages);
+
+	igt_subtest("retired-pages-inject")
+		test_inject(fd, &ctx, nodes.retired_pages);
+
+	igt_subtest("retired-pages-invalid-node")
+		test_invalid_node(&ctx, &nodes);
+
+	igt_fixture() {
+		igt_drm_ras_nl_cleanup(&ctx);
+		drm_close_driver(fd);
+	}
+}
diff --git a/tests/meson.build b/tests/meson.build
index 308ed21b6..91e277039 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -362,6 +362,7 @@ intel_xe_progs = [
 ]
 
 if have_libnl
+        intel_xe_progs += 'xe_drm_ras'
         intel_xe_progs += 'xe_err_injection'
 endif
 
-- 
2.56.0

