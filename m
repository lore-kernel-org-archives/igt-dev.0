Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49646606A33A
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HtiYwQtP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F181410E38F;
	Mon, 30 Nov 2026 09:35:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8653210E38F
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 09:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796031282; x=1827567282;
 h=message-id:date:subject:to:references:from:in-reply-to:
 mime-version; bh=hAfTRG5scRdSPkmak3mPUf9sYhOBuyF0GF5DeW7p8zw=;
 b=HtiYwQtPurBZMPEk6nm6X/U9j9X1ZOfR5rqsI+XhgxqXhmr7qg9EWPWz
 uAKhcpvUmzXK0W7Jmo3t9VWqkU6OsVieFhwImOKP7bG+5/bQ4/maNTt8G
 ZLIvibNAYANgUCZfZYP+zqNIvw765uy+2jV7OlCYlI1iYxEXY/VJ9YX4v
 /gRgsVENuj+3DYZr1bKCyjs6Z7wUtq2VJg9dlpDdar4Gj8XDk+GYQw4Rc
 Kj0eRtLOn9v69OhqDMRLUn1QCJqLhd8FyYu/bTsvY8D554QQN1i7Z1wS/
 7j0Rniv4Y50XyTjuJNhVaiXrXpK8ctkjNoebHzu3jBq/aW+eDWB429HEh Q==;
X-CSE-ConnectionGUID: 3AA9nvhxQ4eISNvrb90efg==
X-CSE-MsgGUID: 2XtvZy2jSxmxgXr67JxYog==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4817148"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208,217";a="4817148"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:34:41 -0800
X-CSE-ConnectionGUID: Nt8wfP2CSGiF5LbxAHLUMw==
X-CSE-MsgGUID: IhyE4/u+R0mGQSTGAVK7LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208,217";a="12755418"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 01:34:41 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:34:40 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:34:40 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.66) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:34:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l8O1hieZQ6U6FjYpdmW3tNY0W3FG8+ydpKjvGQlBTTHApx7Aq1366sgIwINykRy2ojkMSge9A38YpSfbIHYu79zb9BXtMhNJ3WLX7ms/KI6TqVhCoXuOJYFwsqz5sGk3neKLbZhYjyiTIZHobdQhxCrQUr5LqoAVZqat2cL8fwLO0DFKHGbqnfDlz0+o9IfPY5GGtrRo8aXFONCH6Z6j63AdyNsOFK3obJ/LlfMgHmhwKUzSBXq1AlfUcOutezxCYOcimoNWh9cfz31mVlmokdrC+Z6/wXWLzOMGfq+cPtNKv5fFD9IGDyDh71VqCMRrQyCKDbHbpJMLELogVdEx9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hAfTRG5scRdSPkmak3mPUf9sYhOBuyF0GF5DeW7p8zw=;
 b=D3CGbPEQT5MkhBiYR5/dMCL+ANAa/f3isbUW3AdGKvmOALWOZDCSJfAGRKMtVgYDjdQBeMKL1LKAQxxLWBw7ko9mdG/hCqlA2pfqxZGVPwFrsUs9Xqyu9hABF2q7t7zTT3EtrerZ38aEsqSO5+LmgdqNnTObfO0tZLXSj1FRFIArEo71naECdqAuQ7r0So2hk5Ocf0Z8jaQtCNHev/o1sjQkPEw2r6jQ3WhhKPUQt49CnNEcPJlc2l534ZVS/Dro/mprkmM4htZweTeH0hQCzbY9jUw0FQev/fLjp0VltjzDhPzQn9+xVz03dKLsvdHM3k+4VsXFcgQDjAeZT4YjsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by PH7PR11MB5864.namprd11.prod.outlook.com (2603:10b6:510:136::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:34:38 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:34:37 +0000
Content-Type: multipart/alternative;
 boundary="------------Q638MmdUO01LbtXV4T4LQSiK"
Message-ID: <0d7e2a3d-05f7-4d4a-a4ab-0bb0ad16fb71@intel.com>
Date: Mon, 30 Nov 2026 15:04:30 +0530
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?Re=3A_=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_Avoid_leakin?=
 =?UTF-8?Q?g_configfs_device_groups?=
To: <igt-dev@lists.freedesktop.org>
References: <20261127102438.2249575-4-soham.purkait@intel.com>
 <179581258180.2641.5182680110580342826@8b00d9f022d5>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <179581258180.2641.5182680110580342826@8b00d9f022d5>
X-ClientProxiedBy: MA5PR01CA0028.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::6) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|PH7PR11MB5864:EE_
X-MS-Office365-Filtering-Correlation-Id: 4df6104d-7282-4749-0eb6-08df4ec5269b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|261009220027099003|261009221727099003|261009223327099003|261009223027099003|261009221227099003|18002099003|22082099003|13003099007|8096899003|10067099003|56012099006|261026140227099003|261028144727099003|261026135527099003|261026130827099003|261026121527099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261022115727099003|261021123027099003|261021135927099003|261021133027099003|261021130227099003;
X-Microsoft-Antispam-Message-Info: 7O8t0cob9RBcwSsLRfJ5wSA/7pSAYB2YOSnzN15ViPOPiSPJ+P/xmr9avIw3PMpF7x3coACNzg96Sdcs9iOZ2lpdFsR773X+bK+Rww6dDx5EFLBT7U6qNTpL4rliROhfaH1VVkd2kY3J92xkbOLsDSh2jo689lwgYAA8N279uFfPPC19TC6SpN6h4y0e3WG7YP0Y1CPQu6HcdBVgLBX1c+XJMXkxs44rtFNO3F6iaPr7BFRDtyrA5iqXGH0fU9khPJgm8UMBGg55ZZDrfVWhUKRDrDhRVdFD5xYSMGcpQWmkLLW9zCt7jBvpdIEHAPAVQE4M68FHxiEaL0tlwD3Whnw9ISniT2+85YrD7WZ1NnguI2z88AzMWyrjfJafHUmwzJ4y3KGogmoVOivjkwD+jJAwPKuTSSJvHS+tHTovjmyJVDlpB8O1O9EyCqo4Vh8vqQMaWo62rlF87fIApvKTxKZCacvBFlDOEM7cM1O38jWbD8Jk1zXj3o3ME6dYlF3/gEcLJdfBOVSeM4NdVqP/YMjVjrRnfCzTZ9dQ2awxyLGwRkb4fdzYpFYVRk0XiiIcHToQf4u8US2N7p49Y3skF5OdyMNGHbuwoHXXaKWKI/UYs/EjuOfo25ZjSXxlhBpt
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009220027099003)(261009221727099003)(261009223327099003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(13003099007)(8096899003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261026135527099003)(261026130827099003)(261026121527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261022115727099003)(261021123027099003)(261021135927099003)(261021133027099003)(261021130227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGNZMXJvSnJGVWNYRTgzQ2VSUC9PNGpyY1hBV01TVVNRdnZlZHIrb1dGQ1pK?=
 =?utf-8?B?RVBMNHNoZ3NPWlFWeDYvM2lQcGNPSG1meEpQR3hVSmtnY015Rm9aVlpkcENL?=
 =?utf-8?B?OHZPOUx1ZHpEWGpUNHo5UzZsYUZVK0E4YVJDVkY1WFJrR1kxZ2s5eGxVeWM5?=
 =?utf-8?B?ME5mTFdMSXhpV1EzZk5nRnM5enQyUmpLM0RNQytmOUFrWTV3bHpLY210Q2lh?=
 =?utf-8?B?TzBzeEdGWDVkMVN6cWRUODdpZEJsQThid3h5SkNyVnlwQjBIVnU0SWZYUXU5?=
 =?utf-8?B?Wng3cVZjUXhnQWFXeDN6ZndTc1FrdXlHZmVSbG9abkdZZzc2aThaU2Y4NG1j?=
 =?utf-8?B?YkFFYXNPdnVkRVpoV2gvNUl5U1FVKy9raGxXNXptM3RUeHhlL2czK0pHeGI4?=
 =?utf-8?B?OXoraW0vTW5HckRCYlZpcVBhME1kei9DcHpUa1h2UEwyWGFPdUFKR0UyUmtk?=
 =?utf-8?B?eFc5eGdIRjR1QjdjVDBFbFl0emtPL2V5YnY1U2ZDUlY3RzhNNWNFWmdBby90?=
 =?utf-8?B?UjRWWWN0c1pBMFhycWZ3UTJHVzBWcGIzQjJQbHdOMHdRSmU1NzY3STM2OGJ1?=
 =?utf-8?B?MDhka1h0RVhqZDNrWFdGOFdjeklWa2h5dGRvUnpHa1Y4ekNDSzJOd1ZrRlky?=
 =?utf-8?B?WEtxelBYTGxBRDZJdzYxdjNWRjV3MDNrYzVhMGFIOVRXeFZHOTRyTGFudmFx?=
 =?utf-8?B?YU9aZ0tHY2pQalFyTFUxdHUxMnFSNTBMTXBoYk8zTjdTSjROMnV5NFMvcWtD?=
 =?utf-8?B?Z2pKRmllN21ScE9wY1IrVDhoSnFSekJGOTFJb09UREN0SEJHZ2dnQm11ZW9D?=
 =?utf-8?B?MlBlWmVNMk5GcE5mWjlSWGJQU1lBT3YxSGxsOWo4cDd0Q2lmMmF0aElKSjJ6?=
 =?utf-8?B?ZTYxZTFMSG1KUFpyKzUyRCtWei9lSW83M1J5d3hBQm1QTjFsVUxnTkRiYXZa?=
 =?utf-8?B?YjRacmZDVFpzekY4K1ZFK2gxK012RzFNamplNzdGaGxCL1pkc2lmZFJGTzdv?=
 =?utf-8?B?VlAxUWErOG45enovdmpTZ3JxMEpJSjYybWJyLzJsSWZubElpSE85Y2huZnd0?=
 =?utf-8?B?UEV3VnFIckZqMkpWc0dkVmM1UVI0WU81UzU4TXNPV3VVdHpZOEdRVG9RT0ZT?=
 =?utf-8?B?eG0yMWtRV1Rlb3BiSGtzaU15Slh0S1pVaUE2Ym1HcHR2Q2taVm4vNHNCK00v?=
 =?utf-8?B?bUkvd1lvdTU4U2VUeTZnVEFqaDZrY2grL2VXZ01nWEZGQldIWEZMakpCYWQx?=
 =?utf-8?B?YUJrWEpjUjBUUUdSeUY2SWxZWk5vR1RJNlB4V3N3TjZwYktxZVB2YXNrdFY5?=
 =?utf-8?B?ZHJWQ285YzBab3JJaElKSkI1L3VEZ1FQOU1XUVNBU2lNR1R5QWplTHoyYlNq?=
 =?utf-8?B?M082NEZzelRNUUNjVGZwRlAvVnNMZ0x1dkZ6NWl1UE5jY2dESGNrRnVWcWc2?=
 =?utf-8?B?VlZrdkJ0Q2s5eUZEYUVEM2NEMnhkQU05eXZZeEd1dGZTNjBkamsvTHpod0tB?=
 =?utf-8?B?ZWJZRDh4SDg3K0l1djNJQUFyOWE0Q0hmaHF5MGthd0I3K0tUcEZVcHBxTVNO?=
 =?utf-8?B?KzFBSmhZYklQbEZLbU5GK2VnbGxseVlmVGNvSldzNktrQWZrS0lWd3JCczVX?=
 =?utf-8?B?Q2czblYwVjI4VmVWRWhJYUgwelBTUGdQSDdkd1hnUFl1S0IvSXJqVDJEMTd3?=
 =?utf-8?B?bzVPMmxneDM4MzZwbisxMjZyVERUbDFQS2JhdFNMdUVsWWZmYUVoWWYvQmFq?=
 =?utf-8?B?RXhrTDJMUGQzcTNSMHc1RWl5VnVYWmU3dDFRbGw0Ykg2QS84MU85TkJsYzhR?=
 =?utf-8?B?aDJiTUVKOHZ0ZW9Bd2lGY1lWUmc1ZllJYWJPNWJzQkVGYWxkQkpRZ3dhK0JG?=
 =?utf-8?B?ZlNPTENZdnlQL0c4QzM4VmQwZFcwMllpMWdJeUltZnZVekFNZ0VVdmFHRXpH?=
 =?utf-8?B?QkNIVXZVL0YzOUxRZmhaNVFnMVB6NHJnQ0lEQjhXRmlZUllTWFcrZ2V5ZDNw?=
 =?utf-8?B?Q1NONGg0VXk5WDBMNTEvVUxyekxEMkE0YVlMWXlFdUdSOXBnNm1ZcUl3VnB2?=
 =?utf-8?B?RktrdmN2bGJNNWFLS0p2YnMvenFnc0JVNE1SVlFRdUE5TVhET2tVa3pkTzlM?=
 =?utf-8?B?ZWc0QWZtd3NVeWczaGQvdkdDTVlEb2R6VXdjUnE0dXM5UlpQZUlLSDRaWDBy?=
 =?utf-8?B?RGhPcVFyTTZ1R2tpd0drZ1Y4M1Q1cFg4eHY0WFVXZk4wSUl1R1hNbkZ6SXk1?=
 =?utf-8?B?KzdOT0JlNUJZWWJyaVpjcUltcitmb0xadTZaamFwT0E1T0prNkRydnQwak50?=
 =?utf-8?B?djRXZkMwQU9wanZnNE5PMXN3dHAxTFlNZnhhYURHeVQwUll1cVJBdz09?=
X-Exchange-RoutingPolicyChecked: hc+8wN+WsDFrRCrY8VqlQKvaoWpkrRAZkg/ZKnFtEpVi3Q2AhwhIR2UUO+jiZjK+yqpiNIxu9/m8JZSVCzSo4uI82nzkhdyArsW1jpHeoCfmQiiNHlt11CSCpTnd7V7JaEVXbCn1bG7+1+JXa+GXiCG40B7cYwnG2treifBQ2RZTlVUU0hSKIWpG0YXtBGpPKrqtJ8DU2g291oO8tbBT+8GeAj5xxgDhuvemWVXsine7NFQ0f5HHt3cvXM1yGuJu6KgunsFsJHv+H64jl7HB1auLYlR7U5ABz1INYf2hmv4ttf6Jj31m1FJYs+CH41tVlMTkRLe0yKLOxgH0No26/w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4df6104d-7282-4749-0eb6-08df4ec5269b
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:34:37.3755 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5ZiHzdGCUxOYU1iYD6iDnuY2ovjlaI2phR4ybFftgqHxG96qIcNKABxvlRLMJD3oGDjIPY6GiZR3oWhkO+jOyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5864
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------Q638MmdUO01LbtXV4T4LQSiK
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 28-11-2026 02:19, Patchwork wrote:
> Project List - Patchwork *Patch Details*
> *Series:* 	Avoid leaking configfs device groups
> *URL:* 	https://patchwork.freedesktop.org/series/179860/
> *State:* 	success
> *Details:* 
> https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/index.html
>
>
>   CI Bug Log - changes from XEIGT_9209_BAT -> XEIGTPW_16231_BAT
>
>
>     Summary
>
> *SUCCESS*
>
> No regressions found.
>
>
>     Participating hosts (14 -> 15)
>
> Additional (1): bat-bmg-2
>
>
>     Known issues
>
> Here are the changes found in XEIGTPW_16231_BAT that come from known 
> issues:
>
>
>       IGT changes
>
>
>         Issues hit
>
>  *
>
>     igt@core_hotunplug@unbind-rebind:
>
>       o bat-bmg-1: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9209/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html>
>         -> ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html>
>         (Intel XE#9841
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841>)
>  *
>
>     igt@fbdev@write:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@fbdev@write.html>
>         (Intel XE#2134
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2134>) +4
>         other tests skip
>  *
>
>     igt@kms_addfb_basic@addfb25-y-tiled-small-legacy:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html>
>         (Intel XE#2233
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2233>)
>  *
>
>     igt@kms_cursor_legacy@basic-flip-after-cursor-legacy:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html>
>         (Intel XE#2489
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2489> /
>         Intel XE#3419
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/3419>)
>         +13 other tests skip
>  *
>
>     igt@kms_flip@basic-flip-vs-modeset:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_flip@basic-flip-vs-modeset.html>
>         (Intel XE#2482
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2482>) +3
>         other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@basic:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_frontbuffer_tracking@basic.html>
>         (Intel XE#2434
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2434> /
>         Intel XE#2548
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2548> /
>         Intel XE#6314
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6314>)
>  *
>
>     igt@kms_psr@psr-sprite-plane-onoff:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_psr@psr-sprite-plane-onoff.html>
>         (Intel XE#2234
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2234> /
>         Intel XE#2850
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2850>) +2
>         other tests skip
>  *
>
>     igt@xe_exec_multi_queue@priority:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_exec_multi_queue@priority.html>
>         (Intel XE#8364
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364>)
>         +13 other tests skip
>  *
>
>     igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html>
>         (Intel XE#2229
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2229>)
>  *
>
>     igt@xe_pat@pat-index-xehpc:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_pat@pat-index-xehpc.html>
>         (Intel XE#1420
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1420> /
>         Intel XE#7590
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590>)
>  *
>
>     igt@xe_pat@pat-index-xelp:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_pat@pat-index-xelp.html>
>         (Intel XE#2245
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2245> /
>         Intel XE#7590
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590>)
>  *
>
>     igt@xe_pat@pat-index-xelpg:
>
>       o bat-bmg-2: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_pat@pat-index-xelpg.html>
>         (Intel XE#2236
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2236> /
>         Intel XE#7590
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590>)
>
>
>     Build changes
>
>   * IGT: IGT_9209 -> IGTPW_16231
>   * Linux: xe-6250-49d98d4e9c54dfb3650d39a80c2cd95e0a9f1b61 ->
>     xe-6251-994d8de7b77818fa55d1b7fc0a06dfd8eff8a595
>
> IGTPW_16231: 16231
> IGT_9209: 9209
> xe-6250-49d98d4e9c54dfb3650d39a80c2cd95e0a9f1b61: 
> 49d98d4e9c54dfb3650d39a80c2cd95e0a9f1b61
> xe-6251-994d8de7b77818fa55d1b7fc0a06dfd8eff8a595: 
> 994d8de7b77818fa55d1b7fc0a06dfd8eff8a595
>
These failures are not related to the current changes.

Regards,
Soham

--------------Q638MmdUO01LbtXV4T4LQSiK
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <div class="moz-cite-prefix">On 28-11-2026 02:19, Patchwork wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:179581258180.2641.5182680110580342826@8b00d9f022d5">
      
      <title>Project List - Patchwork</title>
      <style id="css-table-select" type="text/css">@scope { td { padding: 2pt; } }</style>
      <b>Patch Details</b>
      <table>
        <tbody>
          <tr>
            <td><b>Series:</b></td>
            <td>Avoid leaking configfs device groups</td>
          </tr>
          <tr>
            <td><b>URL:</b></td>
            <td><a href="https://patchwork.freedesktop.org/series/179860/" moz-do-not-send="true" class="moz-txt-link-freetext">https://patchwork.freedesktop.org/series/179860/</a></td>
          </tr>
          <tr>
            <td><b>State:</b></td>
            <td>success</td>
          </tr>
          <tr>
            <td><b>Details:</b></td>
            <td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/index.html" moz-do-not-send="true" class="moz-txt-link-freetext">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/index.html</a></td>
          </tr>
        </tbody>
      </table>
      <h1>CI Bug Log - changes from XEIGT_9209_BAT -&gt;
        XEIGTPW_16231_BAT</h1>
      <h2>Summary</h2>
      <p><strong>SUCCESS</strong></p>
      <p>No regressions found.</p>
      <h2>Participating hosts (14 -&gt; 15)</h2>
      <p>Additional (1): bat-bmg-2 </p>
      <h2>Known issues</h2>
      <p>Here are the changes found in XEIGTPW_16231_BAT that come from
        known issues:</p>
      <h3>IGT changes</h3>
      <h4>Issues hit</h4>
      <ul>
        <li>
          <p>igt@core_hotunplug@unbind-rebind:</p>
          <ul>
            <li>bat-bmg-1: <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9209/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html" moz-do-not-send="true">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html" moz-do-not-send="true">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841" moz-do-not-send="true">Intel XE#9841</a>)</li>
          </ul>
        </li>
        <li>
          <p>igt@fbdev@write:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@fbdev@write.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2134" moz-do-not-send="true">Intel XE#2134</a>) +4 other tests
              skip</li>
          </ul>
        </li>
        <li>
          <p>igt@kms_addfb_basic@addfb25-y-tiled-small-legacy:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_addfb_basic@addfb25-y-tiled-small-legacy.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2233" moz-do-not-send="true">Intel XE#2233</a>)</li>
          </ul>
        </li>
        <li>
          <p>igt@kms_cursor_legacy@basic-flip-after-cursor-legacy:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_cursor_legacy@basic-flip-after-cursor-legacy.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2489" moz-do-not-send="true">Intel XE#2489</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/3419" moz-do-not-send="true">Intel XE#3419</a>) +13 other
              tests skip</li>
          </ul>
        </li>
        <li>
          <p>igt@kms_flip@basic-flip-vs-modeset:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_flip@basic-flip-vs-modeset.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2482" moz-do-not-send="true">Intel XE#2482</a>) +3 other tests
              skip</li>
          </ul>
        </li>
        <li>
          <p>igt@kms_frontbuffer_tracking@basic:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_frontbuffer_tracking@basic.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2434" moz-do-not-send="true">Intel XE#2434</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2548" moz-do-not-send="true">Intel XE#2548</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/6314" moz-do-not-send="true">Intel XE#6314</a>)</li>
          </ul>
        </li>
        <li>
          <p>igt@kms_psr@psr-sprite-plane-onoff:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@kms_psr@psr-sprite-plane-onoff.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2234" moz-do-not-send="true">Intel XE#2234</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2850" moz-do-not-send="true">Intel XE#2850</a>) +2 other tests
              skip</li>
          </ul>
        </li>
        <li>
          <p>igt@xe_exec_multi_queue@priority:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_exec_multi_queue@priority.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364" moz-do-not-send="true">Intel XE#8364</a>) +13 other
              tests skip</li>
          </ul>
        </li>
        <li>
          <p>igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_live_ktest@xe_bo@xe_ccs_migrate_kunit.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2229" moz-do-not-send="true">Intel XE#2229</a>)</li>
          </ul>
        </li>
        <li>
          <p>igt@xe_pat@pat-index-xehpc:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_pat@pat-index-xehpc.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/1420" moz-do-not-send="true">Intel XE#1420</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590" moz-do-not-send="true">Intel XE#7590</a>)</li>
          </ul>
        </li>
        <li>
          <p>igt@xe_pat@pat-index-xelp:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_pat@pat-index-xelp.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2245" moz-do-not-send="true">Intel XE#2245</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590" moz-do-not-send="true">Intel XE#7590</a>)</li>
          </ul>
        </li>
        <li>
          <p>igt@xe_pat@pat-index-xelpg:</p>
          <ul>
            <li>bat-bmg-2: NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16231/bat-bmg-2/igt@xe_pat@pat-index-xelpg.html" moz-do-not-send="true">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2236" moz-do-not-send="true">Intel XE#2236</a> / <a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/7590" moz-do-not-send="true">Intel XE#7590</a>)</li>
          </ul>
        </li>
      </ul>
      <h2>Build changes</h2>
      <ul>
        <li>IGT: IGT_9209 -&gt; IGTPW_16231</li>
        <li>Linux: xe-6250-49d98d4e9c54dfb3650d39a80c2cd95e0a9f1b61
          -&gt; xe-6251-994d8de7b77818fa55d1b7fc0a06dfd8eff8a595</li>
      </ul>
      <p>IGTPW_16231: 16231<br>
        IGT_9209: 9209<br>
        xe-6250-49d98d4e9c54dfb3650d39a80c2cd95e0a9f1b61:
        49d98d4e9c54dfb3650d39a80c2cd95e0a9f1b61<br>
        xe-6251-994d8de7b77818fa55d1b7fc0a06dfd8eff8a595:
        994d8de7b77818fa55d1b7fc0a06dfd8eff8a595</p>
    </blockquote>
    <p><span data-teams="true">These failures are not related to the
        current changes.</span></p>
    <p><span data-teams="true">Regards,<br>
        Soham</span></p>
  </body>
</html>

--------------Q638MmdUO01LbtXV4T4LQSiK--
