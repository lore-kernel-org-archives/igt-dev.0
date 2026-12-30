Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4134B606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3hXWLMc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4D4B10E0DC;
	Wed, 30 Dec 2026 10:51:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D62A10E0DC
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 10:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798627803; x=1830163803;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=4gKqtQax6Z6jU9O7QuWWSWn2ksx4COv7kmYa2Phws2A=;
 b=a3hXWLMctIjMsGNxfzVqE01IxZtPWPlAIT3pTGQPeUF6741Ktgij/0KZ
 FMFaa6gyle8dX8ikMeOiIO3DqfbRVRI793DuPrZbzyPv0d48AL7TbBwZd
 yghEqr7tVq+65S26XrEfQEJxXexBjLCKHiHc2n+qG+9zRwnXORI/ee/Rs
 BL147xLqbbDAm7JZPYh/mAl2+aJxnDxSKfz9JHfROysiRS26JKtGiLB9i
 pdeHQiUl8KSCId9u1USiT5k30uQZVA6F60zkF79zTRkaVlMQV+Ef80t4t
 ioqpvBxhLCdwrzLh7En4LDGJU5M8I+0H1hsg/yHrIFD43/8EO+uGkbYNz Q==;
X-CSE-ConnectionGUID: bxLorbFAShGeQbiC8zXqZA==
X-CSE-MsgGUID: 71ZiITlVRai58nFnXzsKjg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7691240"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7691240"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:50:03 -0800
X-CSE-ConnectionGUID: ecnxWoPbRqqjxYZH1AqE1Q==
X-CSE-MsgGUID: dXEOh9cDQl69AIJLUY4ztg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20741332"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:50:03 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:50:02 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 02:50:02 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:50:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I8KAgOxhXj6QL7flT6VLXg63aDi4YzlqPS78VUmeayZ9bI1tYQ5ikX9kFl338L85ux3VfcX5APE0rFHoI81/jm8yEazx5mNpR71/pJGOVjTITFS4/dIhp7JPJlckV9rk1La53yxCpQGjWm3XtAf7STr3tIkIrvmgrhFwTGWu87LpxZuFpN6IqH8zo/Bq5IP/nwhWe5ABh0aNyoM1Mwash0yoo+4x4CKtDwQeowFU1WZt4zjKfog9in/PjCha/yUsanhfZM4v4HLeyoFJXs7NAz73JXkObevE4YUeCV1PYoCiMBDZ2zDELZRG6d1O7wKZToBtEwd7aDIv1Y4Ipfxr9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4gKqtQax6Z6jU9O7QuWWSWn2ksx4COv7kmYa2Phws2A=;
 b=cORhZRlZEhOO8+WY5wqQh71My2Yw2znnCRiArH+os1vZKumQCMiIwc/1GZxAlYWKEaJ+QcrJn6OdjWflXgt7l92tqyXQIL0woQyMAIkOQy6MZordZCLBVs725PNHudc2vVcax/sE1KZq3TaOw0vNNSzuyW1PraKDXfIa7wxsojsLPz/ERWfFbCbfZwXtmK2l6w408SFYjJKcuSfWrHv3hRU+Qv1+FXP+G/et3pUiOONO2T+m5G7eOYONbjjb8YTkZsLUgVNh5xlBnL0sNSFt9Km1w5fcOx5z+SP7ng6p2X/VTIz7pwY4uvrBGZ8W3bppG0sztEpPcEpw7GFfIZfO1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH3PR11MB7818.namprd11.prod.outlook.com (2603:10b6:610:129::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 10:49:52 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 10:49:52 +0000
Date: Wed, 30 Dec 2026 11:49:46 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t v2 8/9] tests/intel/xe_sriov_vgpu_profiles: Add
 profile selection failure tests
Message-ID: <20261230104946.i2disrrzei7cq4ww@intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
 <20261229161920.209569-9-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229161920.209569-9-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: TL0P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH3PR11MB7818:EE_
X-MS-Office365-Filtering-Correlation-Id: d58039ff-6f64-4b0e-ed3e-08df6662a1ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|6133799003|56012099006|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: jaOoAOXLpmOY6v7/6JfXpt5oivy6XvxoyLuMNaG1plorET3bKp5u4bnCUWoPlPfR0qcA2tmPKZ3Q1+QTHhNw/+fXIBKERJXOpPDThhlTFb+poRXRiJ09bvoxxZHzBKsNuLXAeWaMXCasEj9OdT7/hPoFQF3J4KEWeeoQsbgoADVlEJOfOvgxPqw4T7xcekiKbC3e32oOrOjSgCREaeXfdJGMODHM4F8E7qMUKVY8p8V3TMJWpUWP4HE1gKIn+TlkwYNWLfFsx9aqbGV+T2QwgwOD69DtQcE4xx8529k5+QN/gi31HZKkMucKsLCWK3OSVKMq9KK9VqQ3850XQIztvGP+dtH8lhT3TAddjSbyZowRwGcx/TrzQMRpbMJXfCQFJ6GPWhoWSeSveAbkoFu6hGiqEbrQBCdD3hSh4Wf8xPYC3kLxYp0jGGWW7DE+QOKm2NV+ZwqPf76yPc4WcF2HvD6wmBpU2ySV8xpxZhnDim0qfJrlK33h06dvbL04UmTnHDafTryy54nmb3ya5ELCjU0NMacx87Pv+3eCkgxt+BDL6sCjfLx6AZzqE1hwFF9Qx7LTmhnrTsf1bsWdiUSxQWZddCvDA7/buNFDZxtyMOlFdyzfpbvhODRh0WgQJJhe4mcp9FJk9nEzuQRJevstbXZ10gKH0IpHRHA7jD66tMg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THRtenJvZUk4VjFKa0NnbnEvcTFLTzZXRUFyWEo0SWJsNEhiUnlVM1NtSXdk?=
 =?utf-8?B?N0ZPUWY4bHp1VG1nZVRnQUhNcWNWMGFrK3BxOGIvdzl3QWlscHh6UWxhSkgr?=
 =?utf-8?B?cEJ5RXpHRFpUZGF0MS9DY2hZZmtVOHJZYStCWEtib2VpbG9tQnd3NTdQcTZW?=
 =?utf-8?B?d1psK1RuSE5UR2hwcFhIVTF5K3JaU3h1T3JrUjU2Q1NxME1MNU9pdWFiTDVI?=
 =?utf-8?B?d0hUY2VoRHlQNTFFKzlrUkw3YnNXZDcyVm1MMHBwYUxFYm9hdmZheEZkZ3Jq?=
 =?utf-8?B?ZG4zTjAyQ1JvaGpFMGxpNDBUakxlY1Qwd3JmMVB4aWcvd1JiNEp3UzQzdG43?=
 =?utf-8?B?dlZ2Snh0SjdrWkd3ZWVtdVpNK041NDR5eFV5QVoxYjlDMSsxWGFVK09GMlZi?=
 =?utf-8?B?VGovaEhFK3VPcDNkR24rTldGR01HMDNEM1hDNDRWeFhYdVIzWldGd0o4Vlc2?=
 =?utf-8?B?TGlDSTVyaXNjY21GWFpEaktiemJkZFFQLy9VVk9OYVplSkdPZDBXek9hNFFW?=
 =?utf-8?B?N2dURzNLMG4yaGc0Qk9ZWm1EOFhKZGZTYUg1N0ZPQ1pYbzJhUmZOQzRrV0dQ?=
 =?utf-8?B?aHpkQktpcWlLQVc5MEN6U3k1dVVNTlBiK3JqN3lsUXNuc1FOU09XeHNUMUJE?=
 =?utf-8?B?Vm12akcxN0wrYmlSTnRBcWVlRUlYaWwwbXpsRDVsMnkxTFFIcXE5MVNhT0lS?=
 =?utf-8?B?Wjg5WHJWZDRsL2NnWEl0L0h6NTU4Uk5jTVRwNWJnWmMvRFhaRmFrQ0pKVVMy?=
 =?utf-8?B?aHAwc3krcUZZRW95T3RCb3JoVTBRREpxVXJQNnZYL3AyQUZLY05Cdkkzb1V6?=
 =?utf-8?B?VE1DUzJBVXNMK3ZKd2ljb1dEaHFjcDRDR2VmOTdhWVpKN0pyNE5tTGo2YXdk?=
 =?utf-8?B?Vi9ma0pCMnBuTlVWeE5aUEM5TU85cGo5bTJvNUtxeUFKeW1PdUFNV3h1dzlh?=
 =?utf-8?B?NkxIYWgyYlgwa2p3VkhoT25jT2RNQWVHT3kydVdRcWU1K1gwUWs1WGJ6L3dO?=
 =?utf-8?B?UnhpZDJFT0hIQmR1K1hzbEJlOVNjWVFTVG1nWUhOQ3VONVdUT3FacVAxTzN3?=
 =?utf-8?B?eHo0Y0FJNzhxU1MzN3h1ZmtraHhId2VjWWVzcmprV0xoWkZkMGxlNi9wQXVU?=
 =?utf-8?B?TXcwdjd4ZWMyWWY5Wm9NQUl2SzF3YmU2bHc0K2tTWGVjb2ZBL0R0aUJITnR6?=
 =?utf-8?B?VVNRTkF6ZzVTYTlpeUJvYVo3ZCtYKzRDY3JZOGlUbjJINU5EZ2FHcngrMng3?=
 =?utf-8?B?V0o1cmYyUEFMYTRuSFZrai9WY1JGU3BVakkrWHVzNk1PV1hmNmppUHJLK0pC?=
 =?utf-8?B?eEJXT0xPbE92cVlFOGcyZkVHdkNxOTlUNVNuMEJId2FYVSs5N3ZPYjQrUXhn?=
 =?utf-8?B?SVNNd0JaUkRlYW1yYzhnelY1eDNwTXI2UXFZdVFtWFRuUEZVN0FBL0NXVms5?=
 =?utf-8?B?TnJxUUxLTGczc0ZNREVGeHIxRXRLeHpOY2QrT3FNaytpVGJXYmkwaG9sOXhm?=
 =?utf-8?B?R1JIT0VUNFY3S0dFVGRDQ1dObmdMNG9PK21QUnVPOVYrcW4yRXpiOHM5eVht?=
 =?utf-8?B?cjZYQzdPUjA3N0pPbDk5V1RuRVV2VjROQVdqYUo5K0lwcnBoQ1NVNEluS0VN?=
 =?utf-8?B?MmFVWW9vWk1XSHpZQ09NZURCMlFlMnd4OUpxVXVKNWVXT3ZJU2N2WE1UMld6?=
 =?utf-8?B?QmtJK0kyOGhIUlZkWS9rWjdvSW0wRlljblo5SFRqWEk3a1UxOXNnZUJIS01x?=
 =?utf-8?B?N2Y1YThZdE1LWEpUMTlBb29UYU5rMTEySWh0VTloQTJGK0dMeTdyc0NJbFVO?=
 =?utf-8?B?Vk1Rb2RqUTduVFRvTjVCSkNsY05JWXd2TEFTMW9vcTVlZUFCQUJLNTE0bUR0?=
 =?utf-8?B?N0x6dGtDb0M5dk4wUHhKYk9xVUxLdGFMWmk2L2g4UzZmMERkWE9YbHJONlJu?=
 =?utf-8?B?S1ZpN3BGVzUwa3ZRWTNlUkRqeFNyTDUraW1RamIzRXc4MWtTb2hPMmpwWjhR?=
 =?utf-8?B?ejR0TnFGSm1sa2ZHc2dnWFpiSC84RnlGU0ZYR25vcURQY3FFVHB2ZjI0MjFN?=
 =?utf-8?B?eGFHM1dMbWlCM2VOM0NpSlJNN3J2LzJtaXlZRmI4RFo3cTZBdk42TUExL0kw?=
 =?utf-8?B?dEdoUTFORWUzaGE4dTd4VXBlTi9tNlRPakwzcDB6eEVjeXZJU1dMSjRCWG0w?=
 =?utf-8?B?TE5BYTJVcXJkbnNTdHNINHdaVTVkQk8yRXBaZmM1SThLUGk3RGsyVUtMa0dj?=
 =?utf-8?B?TjdMY3ZDcnRjcG5EL0xBZFU1VDBqZ2RFSWM3dGZnbFphcUcwRDJYa2hMalNl?=
 =?utf-8?B?eXFraUhpYmRQb2pmcld0cEoreTFpR09ZNy9VWUxSbnlmMWE0V1hJbWQ0VHZP?=
 =?utf-8?Q?1hggzQsj9KGUw94M=3D?=
X-Exchange-RoutingPolicyChecked: BnLYOIzmm2DulHtAXTuIRPY6EWdEaOQvVcP5Zsza0z/d6REkJcx2rSMP91GAbaOBtttqlCTX8QT1ZorjKkCiSZbL74umqEAELSJcPjam4Ol54TNw9xIPEaSHlRUsRVksxSr2aJcotCdUeqssPHOxjrqgjKlmu4auHlzcWco2NFeIzgzhXFvaW2n5XsnjayHCxwOu2nQBJTxidu4eHgY/q/SsWkmrSGnSb+noO9bFWwnP2b3gbbily8B/9ERaVLg2kCmLQX5yCLn+25NQeLK7bYKzEM1eXLEIgkUmqPasORxS9fNwNLIkzMsH5ZEOqHkv2I8OWi+S3GjGqLB/lA1mHQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d58039ff-6f64-4b0e-ed3e-08df6662a1ef
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:49:52.0554 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TVDLWUxvK97OfT9oKMJB86Dnb1ybeaH8DihIsry9NhMlR79qeY2m8oNkkTUuhZZX3kogq1srL9OppEnHsfG/1NtKFJcKhpUx6R4aPtS4x3c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7818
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-29 17:19:18 +0100]:
> Add tests for the failures of the VGPU profile selection that can only
> be detected when the VFs are provisioned:
> 
>  - a profile that needs more GGTT, VRAM, contexts or doorbells than the
>    device has is rejected and doesn't leave any partial configuration,
>    so the auto-provisioning still works
>  - a profile that passes the size checks, but can't be allocated for all
>    its VFs, is rejected and the resources allocated for some of the VFs
>    are released
>  - a profile that fails while VFs are enabled using another profile
>    leaves the auto mode, without VFs and without any resources
>  - a profile can't be selected while enabling VFs is locked down
> 
> The oversize profiles are valid from the blob point of view, and are
> imported successfully.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
> v2:
>   - Lockdown test: close the fd before asserting, expect -EPERM (Piotr)
>   - Add select-profile-failing-allocation and
>     select-failing-profile-over-active-profile (Piotr)
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 214 +++++++++++++++++++++++++++
>  1 file changed, 214 insertions(+)
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> index b2743b96a..f24e3b052 100644
> --- a/tests/intel/xe_sriov_vgpu_profiles.c
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -1437,6 +1437,186 @@ static void profile_enable_disable_cycles(int pf)
>  	}
>  }
>  
> +/**
> + * SUBTEST: select-oversize-profile
> + * Description: Verify that VGPU profile requiring more resources than
> + *		available is rejected when selected, and leaves clean state
> + */
> +static void select_oversize_profile(int pf, enum xe_sriov_shared_res res)
> +{
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_profile_def good;
> +	const char *name = "igt_oversize";
> +	int ret, expected;
> +
> +	reset_state(pf);
> +
> +	init_provision_def(pf, &good, PROFILE_1VF, 1, false);
> +	init_def(&def, name, 1);
> +	def.vf.ggtt_size = good.vf.ggtt_size;
> +	def.vf.vram_size = good.vf.vram_size;
> +	def.vf.num_ctxs = good.vf.num_ctxs;
> +	def.vf.num_dbs = good.vf.num_dbs;
> +	/* the driver checks GGTT and VRAM sizes upfront, other resources fail later */
> +	expected = ERR_ANY;
> +	switch (res) {
> +	case XE_SRIOV_SHARED_RES_GGTT:
> +		def.vf.ggtt_size = 4ull * SZ_1G;
> +		expected = -E2BIG;
> +		break;
> +	case XE_SRIOV_SHARED_RES_LMEM:
> +		def.vf.vram_size = (uint64_t)SZ_1G << 20; /* 1 PiB */
> +		expected = -E2BIG;
> +		break;
> +	case XE_SRIOV_SHARED_RES_CONTEXTS:
> +		def.vf.num_ctxs = UINT32_MAX;
> +		break;
> +	case XE_SRIOV_SHARED_RES_DOORBELLS:
> +		def.vf.num_dbs = UINT32_MAX;
> +		break;
> +	}
> +	import_def(pf, &def, 1);
> +
> +	ret = __xe_sriov_pf_provisioning_mode_set(pf, name);
> +	if (expected == ERR_ANY)
> +		igt_assert_lt(ret, 0);
> +	else
> +		igt_assert_eq(ret, expected);
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +	igt_assert(xe_sriov_pf_vgpu_profile_exists(pf, name));
> +
> +	/* no leftovers, auto-provisioning still works */
> +	igt_sriov_enable_vfs(pf, 1);
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 1);
> +	igt_sriov_disable_vfs(pf);
> +}


For CONTEXTS and DOORBELLS the driver passes pf_check_profile_sizes(),
allocates GGTT and VRAM, and only then fails and rolls them back with
pf_reset_provisioning(). I think that rollback is the interesting part here,
but nothing checks it. Enabling VFs afterwards doesn't prove there are no
leftovers, and disabling them in the auto mode would release them anyway.
Could you use assert_nothing_provisioned() here (it covers the enabled VFs
and mode checks), moved above this function?


> +
> +/* VFs configuration of the failed profile selection must be released */
> +static void assert_nothing_provisioned(int pf)
> +{
> +	struct xe_sriov_provisioned_range *ranges;
> +	enum xe_sriov_shared_res res;
> +	unsigned int gt;
> +
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +	xe_for_each_gt(pf, gt)
> +		xe_sriov_for_each_provisionable_shared_res(res, pf, gt)
> +			igt_assert_eq(xe_sriov_pf_debugfs_read_check_ranges(pf, res, gt, &ranges,
> +									    0), 0);
> +}
> +
> +/*
> + * The driver rejects upfront profiles with the VF GGTT size over GUC_GGTT_TOP
> + * divided by the number of VFs, see pf_check_profile_sizes().
> + */
> +#define GUC_GGTT_TOP	0xFEE00000ull
> +
> +/**
> + * SUBTEST: select-profile-failing-allocation
> + * Description: Verify that VGPU profile with sizes that pass the upfront check,
> + *		but can't be allocated for all VFs, is rejected and that the
> + *		resources allocated for some of the VFs are released
> + */
> +static void select_profile_failing_allocation(int pf)
> +{
> +	struct xe_vgpu_profile_def def;
> +	const char *name = "igt_nofit";
> +	int ret;
> +
> +	igt_require(igt_sriov_get_total_vfs(pf) >= 2);
> +	reset_state(pf);
> +
> +	/* the PF uses part of the GGTT, so each of 2 VFs can't get the half of all of it */
> +	init_provision_def(pf, &def, name, 2, false);
> +	def.vf.ggtt_size = GUC_GGTT_TOP / 2;
> +	import_def(pf, &def, 1);
> +
> +	ret = __xe_sriov_pf_provisioning_mode_set(pf, name);
> +	igt_debug("selecting %s: %d (%s)\n", name, ret, ret ? strerror(abs(ret)) : "success");
> +	igt_assert_lt(ret, 0);
> +	/* this must come from the allocation, not from the upfront check */
> +	igt_assert_neq(ret, -E2BIG);
> +	assert_nothing_provisioned(pf);
> +	igt_assert(xe_sriov_pf_vgpu_profile_exists(pf, name));
> +
> +	/* auto-provisioning still works */
> +	igt_sriov_enable_vfs(pf, 2);
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 2);
> +	igt_sriov_disable_vfs(pf);
> +}
> +
> +/**
> + * SUBTEST: select-failing-profile-over-active-profile
> + * Description: Verify that failing to select VGPU profile while VFs are enabled
> + *		using another one leaves the auto mode, without VFs and without
> + *		any resources provisioned
> + */
> +static void select_failing_profile_over_active_profile(int pf)
> +{
> +	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI, "igt_oversize" };
> +	struct xe_vgpu_profile_def defs[2], bad;
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&bad, names[2], 1);
> +	bad.vf.ggtt_size = 4ull * SZ_1G;
> +	xe_vgpu_blob_add_profile(&blob, &bad);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* running VFs are disabled first, so there is no way back to the previous profile */
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, names[2]), -E2BIG);
> +	assert_nothing_provisioned(pf);
> +	assert_profile_released(pf, &defs[1]);
> +	assert_profiles(pf, names, ARRAY_SIZE(names));

nit: assert_nothing_provisioned() is redundant here, assert_profile_released()
checks the same and more.

With the above fixed:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>


> +}
> +
> +/**
> + * SUBTEST: select-refused-during-lockdown
> + * Description: Verify that VGPU profile can't be selected while VFs enabling
> + *		is locked down
> + */
> +static void select_refused_during_lockdown(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +	int dirfd, fd, ret, num_vfs;
> +
> +	igt_require(igt_debugfs_exists(pf, "sriov/lockdown_vfs_enabling", O_RDONLY));
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	dirfd = igt_debugfs_dir(pf);
> +	igt_assert_fd(dirfd);
> +	/* the lockdown lasts as long as the file is open */
> +	fd = openat(dirfd, "sriov/lockdown_vfs_enabling", O_RDONLY);
> +	close(dirfd);
> +	igt_assert_fd(fd);
> +
> +	ret = __xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +	num_vfs = igt_sriov_get_enabled_vfs(pf);
> +	/* close it before any assert, as the lockdown would affect all other subtests */
> +	close(fd);
> +
> +	igt_assert_eq(ret, -EPERM);
> +	igt_assert_eq(num_vfs, 0);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +	assert_profile_applied(pf, &defs[0]);
> +	igt_sriov_disable_vfs(pf);
> +}
> +
>  static bool extended_scope;
>  
>  static int opts_handler(int opt, int opt_index, void *data)
> @@ -1642,6 +1822,40 @@ int igt_main_args("", long_opts, help_str, opts_handler, NULL)
>  	igt_subtest("profile-enable-disable-cycles")
>  		profile_enable_disable_cycles(pf);
>  
> +	igt_describe("Verify that VGPU profile requiring more resources than available is "
> +		     "rejected when selected, and leaves clean state");
> +	igt_subtest_with_dynamic("select-oversize-profile") {
> +		enum xe_sriov_shared_res res;
> +		unsigned int done = 0, gt;
> +
> +		/* provisionable depends on the GT, but we want each resource just once */
> +		xe_for_each_gt(pf, gt) {
> +			xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
> +				if (done & BIT(res))
> +					continue;
> +				done |= BIT(res);
> +
> +				igt_dynamic(xe_sriov_shared_res_to_string(res))
> +					select_oversize_profile(pf, res);
> +			}
> +		}
> +	}
> +
> +	igt_describe("Verify that VGPU profile with sizes that can't be allocated for all VFs is "
> +		     "rejected, and that resources allocated for some of VFs are released");
> +	igt_subtest("select-profile-failing-allocation")
> +		select_profile_failing_allocation(pf);
> +
> +	igt_describe("Verify that failing to select VGPU profile while VFs are enabled using "
> +		     "another one leaves the auto mode without VFs and without any resources "
> +		     "provisioned");
> +	igt_subtest("select-failing-profile-over-active-profile")
> +		select_failing_profile_over_active_profile(pf);
> +
> +	igt_describe("Verify that VGPU profile can't be selected while VFs enabling is locked down");
> +	igt_subtest("select-refused-during-lockdown")
> +		select_refused_during_lockdown(pf);
> +
>  	igt_fixture() {
>  		restore_defaults(pf);
>  		if (autoprobe)
> -- 
> 2.53.0
> 

-- 
