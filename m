Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D63B606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 08:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XkTRDAp+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43931112852;
	Thu, 10 Dec 2026 08:32:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A3891128B3
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 08:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796891501; x=1828427501;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=W+DbeEC0ji2eRsW7+tCQeurdHev/qNgfKofxoXlIjNQ=;
 b=XkTRDAp+3KXETKRCI4RDkgVxK3fE4CSjBzWu3ulUOjwFaxZqFFUR39BC
 7vJqvZyBfhPuI481KXZ0JJpy5KHGh0kfjQHrq3kOOZstxOcwObOqBUyeS
 yWYM8IcnYNdpE20ZUUvCdrPCn/fYAXM93R6aBAXtjIigVbnSMca5HLwh9
 Bbg6OqSqpMrOcMWoQY+dWp6y/Iq4f2+O2TCf0hVZanjiW8ubJXqDiWRDu
 9KEFZscbD948zb09YXcCTWjgnniX9/ZFGcuNxTSAp/pIcxrQA7F4h3rmV
 OFY4r9MD2YI1XVUX0ZAUCEK2sClM5uUPhS92fP6cjx0fZ/4qeTmAuY+69 Q==;
X-CSE-ConnectionGUID: 2jYV4nwLR8GQGxp1q2KBnA==
X-CSE-MsgGUID: pkuTe0SOSOqtGbage/KUoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5891803"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891803"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:31:41 -0800
X-CSE-ConnectionGUID: wL+/xy0mTnyWA7RTK8ZoxQ==
X-CSE-MsgGUID: vfeIjGERQ62MuGNctCukZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7012894"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:31:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:31:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:31:39 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.12) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:31:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WJpjJbx0GE3ZKkojswGQZ3P371Hqqdpl4bl4c8J+EMZSNXj2Hw3G/+9BCLm2Re7l2cLWenLq97lcVlYUpBRJY7hixNB9DSEJhtwgBgMOAeKdipXzIG5uxN9vIo47IMENtqm+rbccPliwNhkFnWb2IsiqJGXlHPDdpqZhoDUaJp/JNuKVk2j09MeB/RRVMuI9lJiJIteAvs6L8L7pI04pvZzNKMP6nZ0rvj4HXoYlqAuPFylqWlTjhiiRPhDpVNL3EcAIb/WNzGyKiUZ2yrq5qMRB37RL02kr2AiyoV6+Qbg2DGleZsQFvepA4Wx0x3VDPoSl+N3yfc9Zg4bJ18YepQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W+DbeEC0ji2eRsW7+tCQeurdHev/qNgfKofxoXlIjNQ=;
 b=Pf+1Yllj9NA20KHRDL2KL95qHap8yO2qpK75n4y2ZcCP5PSPg/XCkl+3RnjXTPCXdZ6ocwBHBFT1gcJYF/XcWYxDTJ+6+NHQJ07/V0+KoAHYkvES02dMH5JRqjFW3UQAjGIGGZerqqkDHNro7vQG61yli4P8WMOPDJHd6gRY2SpI7NDbky7KByFOBA3iwLO2pM9iLUzwh6rHgMjU6vuRlhkXP784/EdENSN1uNOzVldUmzK0LaYpXJ89XdKve5CRLF/qI8M84Nv51EFIQ1j1NuqlGU2qjey98a5EyUGl78liVlL26s326waDcCYEcQdB5Dp5dKlwzumXWC14qFJFeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 (2603:10b6:208:45e::16) by CHXPR11MB9627.namprd11.prod.outlook.com
 (2603:10b6:610:2f9::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 08:31:37 +0000
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52]) by IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 08:31:37 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>
Subject: [PATCH i-g-t] lib/igt_macros: Add dependency-free header and use it
 for ARRAY_SIZE
Date: Thu, 10 Dec 2026 09:31:33 +0100
Message-ID: <aa178c51354145bff4084b0ed0bc918138764119.1796891287.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA1PEPF00005B82.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::60f) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB787425:EE_|CHXPR11MB9627:EE_
X-MS-Office365-Filtering-Correlation-Id: ea66bd45-2a73-423f-5817-08df5697fabd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|6133799003|261021121427099003|261009223027099003|261021123027099003|3023799007|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info: iQ7EpaVvNPcBKHw/PIrXXBFzb6lckH1G42IczjDMoRC5C5hM83geo6C/hssbtKLO2XYGVk2/ht+urVofT9E24TLH0cm66wYGaBPvpNRprjleF1H3f2ugDV3n57hSh4c83W1w/gr0NiQ/4J1dTQDnDMLYm9EkUOly4/lkCM+g4HrXjGrXfeW31wRIv1MMXCIzX1JQIDKMW/M7pD45Eo5748J7cBDoypjg+3rNdqatd0kxaPxgriRsO0hOl56UUc2wD61zZaZMMWJHls7iDHbIozJNSF0JrOMfrY1lly7x+WA6zzmflgZoQf1m3umGbXXZdCfn5Hv59UGQK0097CQlms28BNg3g+ohMrj9fZDrMJs2quPQwonvcagYiK0WB4Lh2SUsLeGHV1NkNPu0nkw5kOLY+v4Vvn8maEZ7SBBu491jNhl5XGogJxPpxy95eEuEkfUlXN/kO/73NhUwgf/zr5w6ctoRc+Q89yyaDvya+OLQYtnurUoOipgS5IZnuIYhcy3lFScRtmVXBCPHaTKCNOXFJhzrfI4hhe8j18mJehnoRNhno43gXj5Prgeuy+K2QVSNUO/z6mGnHOJd95gYrcM8HcyDwB5Zg6a4txBRpn8p4eEa02IBs9eb1JRUoTRJhne0hdCwppY11emFpXYdLjg90fi7WIe+7DcIkkgLPuE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB787425.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(6133799003)(261021121427099003)(261009223027099003)(261021123027099003)(3023799007)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261022113327099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDByVUNWeHpzVEI0QTQ0Rk9SNzNNcHFWRm9sSXVwQ0pJbkVWYWQvVk55R3Jo?=
 =?utf-8?B?UE5KcEhWZndPM2tqNldqdCsyNXhTbTQ4LzVremQyNEZDZzdQcjRvdWpGTEpj?=
 =?utf-8?B?WkxPaWdEVDJKNlZ3UmZTcStGc0w5M2FENmNzbzY0M0hqdGVZWWtLc0lpVXVM?=
 =?utf-8?B?M282ZEorZ3FKL2QzUFNnL3FaVDlxbHZ1QzZIQXJnWGxLcS9URThXcjBMbFRW?=
 =?utf-8?B?cG11djIxYWNvbG8xekkrZmtrdVJhZ2lLTTFpaEJjd1M3T0Q0N3JrMVF6TUVi?=
 =?utf-8?B?NE9USTNmTE9hQUU2c0tQUEExVXdoZ3pzVnkrMkgwWXNqWW0yNVUyanRXTGhT?=
 =?utf-8?B?Qzh0OTN1RjhlTUhFSGFWUWhYZy9PQ29qcWxLUFNtZTg3aldYZGs4ZXhtSE9I?=
 =?utf-8?B?MGd2aGRSeWYyWU56eTIvcnk2ZzVmeTBZT1V5OG1ZWFVCT3VPVlk0Yk5YZnhW?=
 =?utf-8?B?cTl4bFlNVTRFNTFXazVtVmdjTlV6MWhNVUsrNEZGcUNlV1BES1VZUkNTanYx?=
 =?utf-8?B?d2VYZ3FvYUl4eUJKOFFlVWp3VUtyMlkvaERndTlGVlpDU21LNkxIRTB6UThh?=
 =?utf-8?B?U3hiemcrVUttd2tyQ1c5N1N1TFBVb0M4TnpGNy8wUzRzanJPZnkxTHozbjNV?=
 =?utf-8?B?UnNHaUxaS2ZGMWJuY1VDQmI0dGRWamVrRjdFdWV4QjVKTzhPQkhsYk5DVTdH?=
 =?utf-8?B?ZVVONk1nRldHZDhhaFhLNDR0d21ySm9PTnl6ZE5ZUTZYOGtvWVRoZ3RQb0la?=
 =?utf-8?B?QnpKWEYwaHR2YzdSL245RmtWemhadTUydVlQUGpCTnAxWmxwYUtqUFkzSlRv?=
 =?utf-8?B?R2cwSWpWWGtBSnVRWXZHdGtGR2t2OWpBWDRRVk9Oc01PQnR4Q1NmajZqK093?=
 =?utf-8?B?RzhPU1BERUJoVEMzd09jMmQ0ZXBUU0FXYldzNlJIbmJCK090bmNNVHo1dHh0?=
 =?utf-8?B?eC8raVV0Q0htNFBNUG1kTmtSaDBRelNOLysrSTgrN2Q3YTY4OW1QL1drNVpp?=
 =?utf-8?B?UTRSMTJJYzBDMUViVjloVlhFd3hSVHptbHdpejRrSjVYakM5WkxyRzNqL2xN?=
 =?utf-8?B?RkxGbVlvWmx4YUxUQytlUlRhM0REbW5tSFpMcXAwN3ppUkVIYWw4MGo5MHI1?=
 =?utf-8?B?Zy9XTHNlOWRTOGpQc1R1eFdYY0ovYWJWU1lmNGp5a21VanZPblpHampQRmZo?=
 =?utf-8?B?elM2OS9PVWtEZ1NDZ1Y3M2Q2bW1BK2RjdFk4N21uVHh4eWtvcUZxNFlYOWdo?=
 =?utf-8?B?aDVNbkFMVWtZNnUxWlQ2R1V3ODhpRXU5MXJFS25pb21IeXlYaitZUDRVNmNj?=
 =?utf-8?B?SnZKYnJTekRiRXFnK1BpUCtCSEpsSWNKK1k1ZHYybzEyd3NQQWN0bUQ4ZVM5?=
 =?utf-8?B?d1NEdTF5eCt5dmd6UXFxUGFjY0k1MkZleWV3RnFaa3FjeUpUMVYxOTN3Tktj?=
 =?utf-8?B?bkFlNHBzQlY1elFPYlQvcjdsT24yZFBYNWlOSDBjWkJPTko0M1FIOUFGQWlH?=
 =?utf-8?B?SVJ6M25vQVdDUjN6UXA1dmV3NEdGTEdSZW1Rc1N5bHIzWG9LU0RCU2dvbjZx?=
 =?utf-8?B?MUI4ZTdOM3RLamZUdTF0Q0VNai9YdlRXNFFKSGg4ajdkSG93V0w5NGphMTFK?=
 =?utf-8?B?b2wyQ1RBRVNjb2Z2UktDZ3g5SmdFOXpGUU1vOVpsRjdzNHkzRWt2ZDdOd1FS?=
 =?utf-8?B?Um5rS0VZcWxzTmJqa3NCdW5XUTRUWUNPa09DYmlyd29WeVV4L1VxZHE3VjBB?=
 =?utf-8?B?QmQ2YkpKdHBlNGhoUVlFRVduSTY2SytwS2FnN2NwcDl1eks2OVA1R0lsS0dq?=
 =?utf-8?B?WDZHUDdDNUJqYzJvRXZKem1QZDNmTFVnZXlQb1NsOHNmYnJpeitrNkNCN0Rz?=
 =?utf-8?B?Yk5CSGFSTEhKdUt2eWRUYjF6RGMvVHg3QUIxaVZyUGtKTEdzaSt6eWkrRVN0?=
 =?utf-8?B?OEVrM1lUbXNMWW1Zb0tHMThtZFdReGhEdEhVWHJQdXREenJXR0FVN2pDcU9D?=
 =?utf-8?B?eEVrV1JCR01DRVlUbTVobXdWQ21SU2lnRFp2Y1RNNVlyOGJlbThydDhDV3dP?=
 =?utf-8?B?Ky9HZU8xK1o4cm1GbzcxdzF6RXUyNVBROVFTOU5YcDk1M1g5ZUZ0V2tSNnNz?=
 =?utf-8?B?VlY3NjF5QWtiZzlUM2w4SENMdFZ0b3dkaTVKaXlxQzVaV25tZGQveWliU3RK?=
 =?utf-8?B?YzJxWnJGN2ZhVC96UE1IR09BNnFXUkJoSW5JMUFaaCtJM0wwTWJ6VXBRWFRS?=
 =?utf-8?B?VEhId3FXMkwvenVYVXh2d2p2VmF2VDIwTWJIcFRyZ0cxYnB4QXdDTU9LNEhI?=
 =?utf-8?B?KzBDS1pKMnkvQkJJdkVkMlRvUTdjU3U4N2VjSmgwY2pzMWFiQUI4TlFocGs5?=
 =?utf-8?Q?Qwhkq2EO7mzbg0x4=3D?=
X-Exchange-RoutingPolicyChecked: VFkOV1N0/RixwC0roLgUjIrCS3+PKDq+RV6ELBmHXca6peowPcmZWpzYH0xB8u94rJC/h+334ayfHjXLqcbsxJgYZjQbyI+uaYGKePb0C+j7oNQx6I9kE7mVAxTCfFDggn9BHEExrMN3wB5df5+39b6YSw5O0dznywSBRYufJZVnt5hDRf2CneqTh/XI42LYmPBmDObiTFFXGFMi3+bYyrisbTEDRkq9hNRqF/INesO3C7wAEPqDge8yRMR8aEbolpm7J306j3K3va5+mLRMbjpB2TiJ+Gm0+3F5IRPvzuIgZnvaf6X78uFX6IEX4lR/Ss3/CpWIkOOS1gPMUqSIKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ea66bd45-2a73-423f-5817-08df5697fabd
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:31:37.6247 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KIKBQsSdU4XitLr9vpELhxWhcgyOgdTJQF2qOqnI8tIjJACN6vPxB94OqXLaGIIrjoZf/ALgELcQNli4gd2btCo7dQuOzApMTeYWhm14fc4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHXPR11MB9627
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARRAY_SIZE() lives in drmtest.h, which drags in xf86drm.h and igt_core.h.
Tools and small library objects that only need the macro have worked
around this by defining their own copy.

Add lib/igt_macros.h as a home for pure preprocessor helpers. It has no
Move ARRAY_SIZE() there, keep drmtest.h including it so existing users
are unaffected.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 lib/drmtest.h                        |  9 +--------
 lib/i915/intel_decode.c              |  5 +----
 lib/i915/perf.c                      |  3 +--
 lib/i915/perf_data_reader.c          |  2 +-
 lib/igt_drm_clients.c                |  5 +----
 lib/igt_macros.h                     | 28 ++++++++++++++++++++++++++++
 lib/igt_map.c                        |  3 +--
 lib/tests/igt_stats.c                |  3 +--
 lib/xe/xe_oa_data_reader.c           |  2 +-
 tests/amdgpu/amd_mem.c               |  5 +----
 tools/cnl_compute_wrpll.c            |  3 +--
 tools/gputop.c                       |  3 +--
 tools/i915-perf/i915_perf_recorder.c |  2 +-
 tools/intel_gpu_top.c                |  3 +--
 tools/intel_reg_spec.h               |  6 ++----
 tools/skl_compute_wrpll.c            |  2 +-
 tools/skl_ddb_allocation.c           |  2 +-
 17 files changed, 45 insertions(+), 41 deletions(-)
 create mode 100644 lib/igt_macros.h

diff --git a/lib/drmtest.h b/lib/drmtest.h
index 012de9dee..6e556df45 100644
--- a/lib/drmtest.h
+++ b/lib/drmtest.h
@@ -37,6 +37,7 @@
 #include <xf86drm.h>
 
 #include "igt_core.h"
+#include "igt_macros.h"
 
 int __get_drm_device_name(int fd, char *name, int name_size);
 
@@ -83,14 +84,6 @@ void __set_forced_driver(const char *name);
 
 unsigned int drm_get_chipset(int fd);
 
-/**
- * ARRAY_SIZE:
- * @arr: static array
- *
- * Macro to compute the size of the static array @arr.
- */
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
-
 /**
  * ALIGN:
  * @v: value to be aligned
diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
index 0b404ae53..5cb7f4fd4 100644
--- a/lib/i915/intel_decode.c
+++ b/lib/i915/intel_decode.c
@@ -32,6 +32,7 @@
 
 #include "intel_chipset.h"
 #include "intel_decode.h"
+#include "igt_macros.h"
 
 /* Struct for tracking intel_decode state. */
 struct intel_decode {
@@ -84,10 +85,6 @@ static char saved_s2_set = 0, saved_s4_set = 0;
 static uint32_t head_offset = 0xffffffff;	/* undefined */
 static uint32_t tail_offset = 0xffffffff;	/* undefined */
 
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(A) (sizeof(A)/sizeof(A[0]))
-#endif
-
 #define BUFFER_FAIL(_count, _len, _name) do {			\
     fprintf(out, "Buffer size too small in %s (%d < %d)\n",	\
 	    (_name), (_count), (_len));				\
diff --git a/lib/i915/perf.c b/lib/i915/perf.c
index 9eb1141d4..461501cc5 100644
--- a/lib/i915/perf.c
+++ b/lib/i915/perf.c
@@ -68,8 +68,7 @@
 #include "i915_perf_metrics_acmgt3.h"
 #include "i915_perf_metrics_mtlgt2.h"
 #include "i915_perf_metrics_mtlgt3.h"
-
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
+#include "igt_macros.h"
 
 static int
 perf_ioctl(int fd, unsigned long request, void *arg)
diff --git a/lib/i915/perf_data_reader.c b/lib/i915/perf_data_reader.c
index 2272ae2c6..eed7cf81b 100644
--- a/lib/i915/perf_data_reader.c
+++ b/lib/i915/perf_data_reader.c
@@ -35,9 +35,9 @@
 #include "intel_chipset.h"
 #include "perf.h"
 #include "perf_data_reader.h"
+#include "igt_macros.h"
 
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 static inline bool
 oa_report_ctx_is_valid(const struct intel_perf_devinfo *devinfo,
diff --git a/lib/igt_drm_clients.c b/lib/igt_drm_clients.c
index 94e27f84b..5b7b9ba39 100644
--- a/lib/igt_drm_clients.c
+++ b/lib/igt_drm_clients.c
@@ -19,10 +19,7 @@
 
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
-
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
-#endif
+#include "igt_macros.h"
 
 /**
  * igt_drm_clients_init:
diff --git a/lib/igt_macros.h b/lib/igt_macros.h
new file mode 100644
index 000000000..546fb8d9a
--- /dev/null
+++ b/lib/igt_macros.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef IGT_MACROS_H
+#define IGT_MACROS_H
+
+/*
+ * Dependency-free helper macros.
+ *
+ * This header must stay free of any #include of other IGT or system headers
+ * so that tools and small library objects can use these helpers without
+ * pulling in igt_core.h, drmtest.h and friends. Only pure preprocessor
+ * helpers belong here.
+ */
+
+/**
+ * ARRAY_SIZE:
+ * @arr: static array
+ *
+ * Macro to compute the number of elements of the static array @arr.
+ */
+#ifndef ARRAY_SIZE
+#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
+#endif
+
+#endif /* IGT_MACROS_H */
diff --git a/lib/igt_map.c b/lib/igt_map.c
index ffa1e6bea..c6cdbfce7 100644
--- a/lib/igt_map.c
+++ b/lib/igt_map.c
@@ -36,8 +36,7 @@
 #include <stdlib.h>
 
 #include "igt_map.h"
-
-#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
+#include "igt_macros.h"
 
 /*
  * From Knuth -- a good choice for hash/rehash values is p, p-2 where
diff --git a/lib/tests/igt_stats.c b/lib/tests/igt_stats.c
index f4c09e22f..bc3092030 100644
--- a/lib/tests/igt_stats.c
+++ b/lib/tests/igt_stats.c
@@ -24,8 +24,7 @@
 
 #include "igt_core.h"
 #include "igt_stats.h"
-
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
+#include "igt_macros.h"
 
 static void push_fixture_1(igt_stats_t *stats)
 {
diff --git a/lib/xe/xe_oa_data_reader.c b/lib/xe/xe_oa_data_reader.c
index b463f63c4..3dd5af80a 100644
--- a/lib/xe/xe_oa_data_reader.c
+++ b/lib/xe/xe_oa_data_reader.c
@@ -18,9 +18,9 @@
 #include "intel_chipset.h"
 #include "xe_oa.h"
 #include "xe_oa_data_reader.h"
+#include "igt_macros.h"
 
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 static inline bool
 oa_report_ctx_is_valid(const struct intel_xe_perf_devinfo *devinfo,
diff --git a/tests/amdgpu/amd_mem.c b/tests/amdgpu/amd_mem.c
index 310ddf1a2..9960a7006 100644
--- a/tests/amdgpu/amd_mem.c
+++ b/tests/amdgpu/amd_mem.c
@@ -36,14 +36,11 @@
 #include <sys/ptrace.h>
 #include <sys/prctl.h>
 #include <pthread.h>
+#include "igt_macros.h"
 
 #define GB(x) ((x) * 1024ULL * 1024ULL * 1024ULL)
 #define DRM_GEM_MAP_SHIFT 20
 
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
-#endif
-
 static void test_mmap_large(amdgpu_device_handle dev);
 static void memory_alloc_all(amdgpu_device_handle dev, bool userq);
 static void amdgpu_memory_alloc(amdgpu_device_handle device, bool userq);
diff --git a/tools/cnl_compute_wrpll.c b/tools/cnl_compute_wrpll.c
index 9caf69f13..ba43dcc9a 100644
--- a/tools/cnl_compute_wrpll.c
+++ b/tools/cnl_compute_wrpll.c
@@ -30,8 +30,7 @@
 #include <stdlib.h>
 #include <string.h>
 #include <math.h>
-
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
+#include "igt_macros.h"
 
 static inline uint64_t div_u64(uint64_t dividend, uint32_t divisor)
 {
diff --git a/tools/gputop.c b/tools/gputop.c
index fb1ee0fcf..6c83ee6f6 100644
--- a/tools/gputop.c
+++ b/tools/gputop.c
@@ -30,6 +30,7 @@
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
 #include "igt_profiling.h"
+#include "igt_macros.h"
 
 enum utilization_type {
 	UTILIZATION_TYPE_ENGINE_TIME,
@@ -42,8 +43,6 @@ enum intel_driver_type {
 	INTEL_DRIVER_UNKNOWN,
 };
 
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
-
 static const char *bars[] = { " ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█" };
 
 #define ANSI_HEADER "\033[7m"
diff --git a/tools/i915-perf/i915_perf_recorder.c b/tools/i915-perf/i915_perf_recorder.c
index 3f3692dc8..e8842c5b3 100644
--- a/tools/i915-perf/i915_perf_recorder.c
+++ b/tools/i915-perf/i915_perf_recorder.c
@@ -50,9 +50,9 @@
 #include "i915/perf_data.h"
 
 #include "i915_perf_recorder_commands.h"
+#include "igt_macros.h"
 
 #define ALIGN(v, a) (((v) + (a)-1) & ~((a)-1))
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof((arr)[0]))
 #define MAX(a,b) ((a) > (b) ? (a) : (b))
 #define MIN(a,b) ((a) < (b) ? (a) : (b))
 
diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
index 6155272eb..4b94de998 100644
--- a/tools/intel_gpu_top.c
+++ b/tools/intel_gpu_top.c
@@ -49,8 +49,7 @@
 #include "igt_perf.h"
 #include "igt_drm_clients.h"
 #include "igt_drm_fdinfo.h"
-
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
+#include "igt_macros.h"
 
 struct pmu_pair {
 	uint64_t cur;
diff --git a/tools/intel_reg_spec.h b/tools/intel_reg_spec.h
index af396a294..b8c6d9e99 100644
--- a/tools/intel_reg_spec.h
+++ b/tools/intel_reg_spec.h
@@ -24,6 +24,8 @@
 #ifndef __INTEL_REG_SPEC_H__
 #define __INTEL_REG_SPEC_H__
 
+#include "igt_macros.h"
+
 enum port_addr {
 	/* Negative port numbers are not real sideband ports. */
 	PORT_MMIO_32 = -127,
@@ -77,10 +79,6 @@ struct reg {
 	char *name;
 };
 
-#ifndef ARRAY_SIZE
-#define ARRAY_SIZE(x) (sizeof(x)/sizeof(x[0]))
-#endif
-
 static inline void *recalloc(void *ptr, size_t nmemb, size_t size)
 {
 	return realloc(ptr, nmemb * size);
diff --git a/tools/skl_compute_wrpll.c b/tools/skl_compute_wrpll.c
index 0e5965cf8..25b759515 100644
--- a/tools/skl_compute_wrpll.c
+++ b/tools/skl_compute_wrpll.c
@@ -31,9 +31,9 @@
 #include <string.h>
 
 #include "igt_stats.h"
+#include "igt_macros.h"
 
 #define U64_MAX         ((uint64_t)~0ULL)
-#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
 
 #define WARN(cond, msg)	printf(msg)
 
diff --git a/tools/skl_ddb_allocation.c b/tools/skl_ddb_allocation.c
index ff4c0aaff..c538d2f95 100644
--- a/tools/skl_ddb_allocation.c
+++ b/tools/skl_ddb_allocation.c
@@ -26,6 +26,7 @@
 #include <stdbool.h>
 #include <stddef.h>
 #include <string.h>
+#include "igt_macros.h"
 
 /**
  * container_of - cast a member of a structure out to the containing structure
@@ -46,7 +47,6 @@
 
 #define I915_MAX_PIPES	3
 #define I915_MAX_PLANES	3
-#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
 
 #define for_each_pipe(p) for ((p) = 0; (p) < 3; (p)++)
 #define for_each_plane(pipe, p) for ((p) = 0; (p) < 3; (p)++)
-- 
2.56.1

